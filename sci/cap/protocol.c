#include "cap.h"
/* Framing: CAP1 + command + reserved + seq LE16 + length LE32 + floats + CRC32 LE.
   Stop-and-wait: host sends exactly one request, then reads reply before continuing.
   Resynchronization: magic scan; reset both ends after an incomplete frame or timeout. */
static union {float f[CAP_MAX_FLOATS];uint8_t b[CAP_MAX_FLOATS*4];} payload;
static float reply[CAP_MAX_FLOATS];
static uint32_t step(uint32_t c,uint8_t b){c^=b;for(unsigned i=0;i<8;i++)c=(c>>1)^(0xedb88320u & (0u-(c&1u)));return c;}
static uint32_t le(const uint8_t*x,unsigned n){uint32_t a=0;for(unsigned i=0;i<n;i++)a|=(uint32_t)x[i]<<(8*i);return a;}
static int readn(uint8_t*p,unsigned n){while(n--){int v=cap_get_byte();if(v<0)return 0;*p++=(uint8_t)v;}return 1;}
static void send(uint8_t cmd,uint16_t seq,size_t n){uint32_t bytes=(uint32_t)n*4,c=0xffffffffu;uint8_t h[12]={'C','A','P','1',(uint8_t)(cmd|128),0,(uint8_t)seq,(uint8_t)(seq>>8),(uint8_t)bytes,(uint8_t)(bytes>>8),(uint8_t)(bytes>>16),(uint8_t)(bytes>>24)};
 for(unsigned i=0;i<12;i++){cap_put_byte(h[i]);c=step(c,h[i]);}
 for(size_t i=0;i<n;i++){union{float f;uint32_t u;}v;v.f=reply[i];for(unsigned j=0;j<4;j++){uint8_t b=(uint8_t)(v.u>>(8*j));cap_put_byte(b);c=step(c,b);}}
 c=~c;for(unsigned j=0;j<4;j++)cap_put_byte((uint8_t)(c>>(8*j)));
}
void cap_serve(void){const uint8_t magic[4]={'C','A','P','1'};unsigned pos=0;int v;while((v=cap_get_byte())>=0){uint8_t b=(uint8_t)v;if(b==magic[pos])pos++;else pos=(b==magic[0]);if(pos!=4)continue;pos=0;
 uint8_t h[8],crcbytes[4];if(!readn(h,8))return;uint8_t cmd=h[0];uint16_t seq=(uint16_t)le(h+2,2);uint32_t len=le(h+4,4);
 if(len>CAP_MAX_FLOATS*4u||len%4||h[1]||cmd>=128){reply[0]=1;send(cmd,seq,1);continue;}
 if(!readn(payload.b,len)||!readn(crcbytes,4))return;
 uint32_t c=0xffffffffu;for(unsigned j=0;j<4;j++)c=step(c,magic[j]);for(unsigned j=0;j<8;j++)c=step(c,h[j]);for(unsigned j=0;j<len;j++)c=step(c,payload.b[j]);
 if(~c!=le(crcbytes,4)){reply[0]=1;send(cmd,seq,1);continue;}
 size_t n=cap_dispatch(cmd,payload.f,len/4,reply);send(cmd,seq,n);
 }}
