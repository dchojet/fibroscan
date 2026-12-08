#include "cap.h"
#include "fft_tables.h"
/* All estimator arithmetic uses double; the transport and FFT arrays use float. */
static double absd(double x){return x<0?-x:x;}
static double maxd(double a,double b){return a>b?a:b;}
static double mind(double a,double b){return a<b?a:b;}
static double clamp(double a,double l,double h){return mind(maxd(a,l),h);}
static int good(double a){return a==a && absd(a)<=1e30;}
static int integer(float a,int l,int h){return good(a)&&a>=l&&a<=h&&a==(int)a;}
static double sq(double x){return x*x;}
/* Freestanding arithmetic, no target libm dependency. */
static double root(double x){if(x<=0)return 0; double scale=1;while(x>4){x*=.25;scale*=2;}while(x<1){x*=4;scale*=.5;}double a=1;for(int i=0;i<10;i++)a=.5*(a+x/a);return a*scale;}
static double expd(double x){x=clamp(x,-10,10);int k=0;while(x>.5){x-=.6931471805599453;k++;}while(x<-.5){x+=.6931471805599453;k--;}double s=1,t=1;for(int i=1;i<=15;i++){t*=x/i;s+=t;}while(k>0){s*=2;k--;}while(k<0){s*=.5;k++;}return s;}
static size_t fail(float*out,int code){out[0]=(float)code;return 1;}
static size_t result(float*out,size_t n){for(size_t i=1;i<n;i++)if(!good(out[i]))return fail(out,2);out[0]=0;return n;}
static int all_good(const float*x,size_t n){for(size_t i=0;i<n;i++)if(!good(x[i]))return 0;return 1;}
/* 256-point in-place radix-2 FFT. Each gate is independently normalized. */
static float re[256],im[256];
static void fft(void){
 unsigned j=0;for(unsigned i=1;i<256;i++){unsigned b=128;while(j&b){j^=b;b>>=1;}j^=b;if(i<j){float t=re[i];re[i]=re[j];re[j]=t;t=im[i];im[i]=im[j];im[j]=t;}}
 for(unsigned len=2;len<=256;len*=2){unsigned half=len/2,step=256/len;for(unsigned i=0;i<256;i+=len)for(unsigned j2=0;j2<half;j2++){unsigned a=i+j2,b=a+half,k=j2*step;float u=twre[k]*re[b]-twim[k]*im[b],v=twre[k]*im[b]+twim[k]*re[b];re[b]=re[a]-u;im[b]=im[a]-v;re[a]+=u;im[a]+=v;}}
}
static double P[3][CAP_GATES*CAP_MAX_F],sr[CAP_GATES*CAP_MAX_F],si[CAP_GATES*CAP_MAX_F];
static int expected[3],count[3],first,nb,win,active;
static size_t config(const float*x,size_t n,float*y){
 if(n!=6||!integer(x[0],120,160)||!(x[0]==120||x[0]==160)||!integer(x[1],1,160)||!integer(x[2],0,160)||x[2]==1||!integer(x[3],1,127)||!integer(x[4],1,127)||x[4]<x[3]||x[4]-x[3]+1>CAP_MAX_F||!integer(x[5],0,1))return fail(y,2);
 for(int i=0;i<3;i++){expected[i]=(int)x[i];count[i]=0;for(int k=0;k<CAP_GATES*CAP_MAX_F;k++)P[i][k]=0;}
 for(int k=0;k<CAP_GATES*CAP_MAX_F;k++)sr[k]=si[k]=0;
 first=(int)x[3];nb=(int)x[4]-first+1;win=(int)x[5];active=1;return result(y,1);
}
static size_t line(const float*x,size_t n,float*y){
 if(!active)return fail(y,4);
 if(n!=2050||!integer(x[0],0,2)||!integer(x[1],0,159))return fail(y,2);
 int kind=(int)x[0];if(x[1]!=count[kind]||count[kind]>=expected[kind])return fail(y,4);
 for(int i=2;i<2050;i++)if(absd(x[i])>1e10)return fail(y,2);
 double norm=0;for(int i=0;i<256;i++)norm+=win?sq(hann256[i]):1;
 double inv=1/root(norm);
 for(int g=0;g<CAP_GATES;g++){
  for(int i=0;i<256;i++){re[i]=x[2+256*g+i]*(win?hann256[i]:1);im[i]=0;}fft();
  for(int k=0;k<nb;k++){int j=k*CAP_GATES+g;double a=re[k+first]*inv,b=im[k+first]*inv;P[kind][j]+=a*a+b*b;if(kind==2){sr[j]+=a;si[j]+=b;}}
 }
 count[kind]++;y[1]=(float)count[kind];return result(y,2);
}
static size_t finish(size_t n,float*y){
 if(n!=0||!active)return fail(y,4);
 for(int j=0;j<3;j++)if(count[j]!=expected[j])return fail(y,4);
 int m=nb*CAP_GATES;y[1]=(float)nb;y[2]=(float)count[2];
 for(int k=0;k<m;k++){y[3+k]=(float)(P[0][k]/count[0]);y[3+m+k]=(float)(P[1][k]/count[1]);y[3+2*m+k]=(count[2]&&P[2][k]>0)?(float)((sq(sr[k])+sq(si[k]))/(count[2]*P[2][k])):0;}
 active=0;return result(y,3+3*m);
}
static double mean(const float*x,int n){double s=0;for(int i=0;i<n;i++)s+=x[i];return s/n;}
static size_t p1(const float*x,size_t len,float*y){
 if(len<4||!integer(x[0],4,CAP_MAX_N)||!integer(x[1],1,CAP_MAX_F)||x[3]<0)return fail(y,2);
 int n=(int)x[0],f=(int)x[1];if(len!=(size_t)(4+n+2*f+n*f))return fail(y,1);
 const float*z=x+4,*r=z+n,*w=r+f,*Y=w+f;double zm=mean(z,n),raw=0,num=0,rr=0;
 for(int i=0;i<n;i++)raw+=sq(z[i]-zm);
 for(int j=0;j<f;j++){if(r[j]<=0||w[j]<=0)return fail(y,2);rr+=w[j]*sq(r[j]);double a=mean(Y+j*n,n);for(int i=0;i<n;i++)num+=(z[i]-zm)*(Y[j*n+i]-a)*w[j]*r[j];}
 if(raw<=0||rr<=0)return fail(y,3);
 double corr=raw-(n-1)*x[3];y[1]=(float)(x[2]-num/(2*rr*raw));y[2]=(float)(corr/raw);
 if(corr<=.25*raw){y[0]=3;return 3;}y[3]=(float)(x[2]-num/(2*rr*corr));return result(y,4);
}
/* Projection kernel: Q is orthonormal, centered beam template basis from MATLAB. */
static double hbuf[CAP_MAX_N*CAP_MAX_J],vbuf[CAP_MAX_N*CAP_MAX_J];
static size_t p2(const float*x,size_t len,float*y){
 if(len<5||!integer(x[0],3,CAP_MAX_N)||!integer(x[1],1,CAP_MAX_J)||!integer(x[2],0,CAP_MAX_Q)||x[4]<=0||x[4]>1)return fail(y,2);
 int n=(int)x[0],J=(int)x[1],k=(int)x[2],m=n*J;if(len!=(size_t)(5+n+m+m*k))return fail(y,1);
 const float*z=x+5,*Y=z+n,*Q=Y+m;double zm=mean(z,n),hh=0,hv=0;
 for(int j=0;j<J;j++){double ym=mean(Y+j*n,n);for(int i=0;i<n;i++){int a=j*n+i;hbuf[a]=-2*(z[i]-zm);vbuf[a]=Y[a]-ym;hh+=sq(hbuf[a]);hv+=hbuf[a]*vbuf[a];}}
 if(hh<=0)return fail(y,3);
 for(int j=0;j<k;j++){const float*q=Q+j*m;double qh=0,qv=0;for(int l=0;l<=j;l++){double d=0;for(int i=0;i<m;i++)d+=q[i]*Q[l*m+i];if(absd(d-(l==j?1:0))>1e-4)return fail(y,2);}for(int b=0;b<J;b++)if(absd(mean(q+b*n,n))>1e-5)return fail(y,2);for(int i=0;i<m;i++){qh+=q[i]*hbuf[i];qv+=q[i]*vbuf[i];}for(int i=0;i<m;i++){hbuf[i]-=q[i]*qh;vbuf[i]-=q[i]*qv;}}
 double hp=0,vp=0;for(int i=0;i<m;i++){hp+=sq(hbuf[i]);vp+=hbuf[i]*vbuf[i];}double fraction=root(hp/hh);y[1]=(float)(x[3]+hv/hh);y[2]=(float)fraction;
 if(fraction<x[4]||hp<=0){y[0]=3;return 3;}y[3]=(float)(x[3]+vp/hp);return result(y,4);
}
/* Weighted within-frequency centering, equivalent to fitting per-band intercepts. */
static double weights[CAP_MAX_N*CAP_MAX_F],intercepts[CAP_MAX_F];
static int pooled(const float*z,const float*r,const float*Y,const float*valid,const float*Q,int n,int f,double thresh,int robust,double*out){
 double zm=mean(z,n),b=0;int m=n*f;
 for(int j=0;j<f;j++){int ct=0;if(r[j]<=0)return 0;for(int i=0;i<n;i++){int a=j*n+i;weights[a]=(valid[a]>0.5&&(!Q||Q[a]<=thresh))?1:0;ct+=weights[a]>0;}if(ct<3)return 0;}
 int maxiter=robust?26:1;for(int iter=0;iter<maxiter;iter++){
  double den=0,num=0;
  for(int j=0;j<f;j++){double sx=0,sy=0,sw=0;for(int i=0;i<n;i++){int a=j*n+i;double h=-2*(z[i]-zm)*r[j];sw+=weights[a];sx+=weights[a]*h;sy+=weights[a]*Y[a];}if(sw<=0)return 0;sx/=sw;sy/=sw;intercepts[j]=sy;for(int i=0;i<n;i++){int a=j*n+i;double h=-2*(z[i]-zm)*r[j]-sx;den+=weights[a]*h*h;num+=weights[a]*h*(Y[a]-sy);}intercepts[j]-=sx*b;}
  if(den<=1e-20)return 0;
  double bn=num/den;if(!good(bn))return 0;b=bn;
  for(int j=0;j<f;j++){double sw=0,s=0;for(int i=0;i<n;i++){int a=j*n+i;sw+=weights[a];s+=weights[a]*(Y[a]+2*(z[i]-zm)*r[j]*b);}intercepts[j]=s/sw;}
  if(iter+1<maxiter){for(int a=0;a<m;a++)if(valid[a]>.5&&(!Q||Q[a]<=thresh)){int j=a/n,i=a%n;double e=Y[a]-intercepts[j]+2*(z[i]-zm)*r[j]*b;weights[a]=mind(1,1.5/maxd(absd(e),1e-12));} }
 }*out=b;return 1;
}
static size_t p3(const float*x,size_t len,float*y){
 if(len<4||!integer(x[0],3,CAP_MAX_N)||!integer(x[1],1,CAP_MAX_F)||x[3]<0||x[3]>1)return fail(y,2);
 int n=(int)x[0],f=(int)x[1],m=n*f;if(len!=(size_t)(4+n+f+3*m))return fail(y,1);
 const float*z=x+4,*r=z+n,*Y=r+f,*v=Y+m,*Q=v+m;double a,b,c;int kept=0;
 for(int i=0;i<m;i++){if((v[i]!=0&&v[i]!=1)||Q[i]<0||Q[i]>1.00001)return fail(y,2);kept+=(v[i]>.5&&Q[i]<=x[3]);}
 if(!pooled(z,r,Y,v,0,n,f,0,0,&a)||!pooled(z,r,Y,v,0,n,f,0,1,&b))return fail(y,3);
 y[1]=(float)(x[2]+a);y[2]=(float)(x[2]+b);y[3]=(float)kept/m;
 if(!pooled(z,r,Y,v,Q,n,f,x[3],1,&c)){y[0]=3;return 4;}y[4]=(float)(x[2]+c);return result(y,5);
}
static size_t p4(const float*x,size_t len,float*y){
 if(len<4||!integer(x[0],1,32)||!integer(x[1],1,16)||x[2]<0||x[3]<0)return fail(y,2);
 int p=(int)x[0],R=(int)x[1];if(len!=(size_t)(4+2*p+R))return fail(y,1);
 double s=0;for(int j=0;j<p;j++)s+=x[4+j]*x[4+p+j];double h=x[3]*maxd(expd(s),1);y[1]=(float)(2*x[2]);y[2]=(float)(2*h);
 for(int j=0;j<R;j++){double e=x[4+2*p+j];y[3+j]=(float)(e-h);y[3+R+j]=(float)(e+h);}return result(y,3+2*R);
}
static size_t p5(const float*x,size_t len,float*y){
 if(len!=16||x[0]<=0||x[0]>1)return fail(y,2);
 const float*H=x+1,*b=H+6,*sd=b+3,*v=sd+3;double g=0,h=0,k=0,a=0,d=0;
 if(absd(H[0])<1e-20)return fail(y,3);
 for(int j=0;j<3;j++){if(sd[j]<=0)return fail(y,2);double q=H[j]/(double)sd[j],u=H[j+3]/(double)sd[j],e=(v[j]-b[j])/(double)sd[j];g+=q*q;h+=q*u;k+=u*u;a+=q*e;d+=u*e;}
 double det=g*k-h*h,high=.5*(g+k+root(sq(g-k)+4*h*h));double ratio=high>0&&det>0?root(det)/high:0;
 y[1]=(float)clamp((v[0]-b[0])/H[0],0,.35);y[2]=(float)ratio;
 if(ratio<x[0]||det<=0){y[0]=3;return 3;}y[3]=(float)clamp((k*a-h*d)/det,0,.35);y[4]=(float)((g*d-h*a)/det);return result(y,5);
}
size_t cap_dispatch(uint8_t command,const float*in,size_t n,float*out){
 if(n>CAP_MAX_FLOATS||!all_good(in,n))return fail(out,2);
 switch(command){case 1:return config(in,n,out);case 2:return line(in,n,out);case 3:return finish(n,out);case 11:return p1(in,n,out);case 12:return p2(in,n,out);case 13:return p3(in,n,out);case 14:return p4(in,n,out);case 15:return p5(in,n,out);default:return fail(out,1);}
}
