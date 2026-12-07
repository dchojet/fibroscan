import os; os.environ["OPENBLAS_NUM_THREADS"]="1"
import numpy as np, core, forward as fw, comparators as cmp
from multiprocessing import Pool
z,t = fw.export_grid()
CG = np.exp(np.linspace(np.log(0.5),np.log(6),20))
BANKS = {"full": dict(step_frac=1.0), "s15": dict(step_frac=1.5)}
def one(args):
    seed, c, snr = args
    rng=np.random.default_rng(seed)
    nm = fw.NoiseModel(z,t,sigma_z=2.0,sigma_t=4.0,depth_ratio=3.0)
    u = fw.plane_elastic(z,t,c); zm=(z>=25)&(z<=65); tm=(t>=0)&(t<=90)
    pk=np.abs(u[np.ix_(zm,tm)]).max(); lev=fw.level_for_snr(pk,nm.s_shape[zm],snr)
    U = u+nm.sample(rng,lev,pk); Ub=U[:,t<0]; U = U-np.median(Ub,axis=1,keepdims=True)
    cr,_,okr = cmp.ransac_tof(U,z,t,(25,65),(0,90),rng)
    out={'RANSAC':cr}
    for bn,kw in BANKS.items():
        bank = core.build_bank(z,t,(25,65),(0,90),(4.,7.,12.),(3.,6.,10.),time_shift=0,**kw)
        A,B = core.moments(U,bank,'wave1')
        out[f'M-{bn}']=bank.M
        for cm in ('separable','nonparametric'):
          Cz,Ct = core.estimate_noise_cov(Ub,t.size,model=cm)
          cov = core.propagate_cov(bank,Cz,Ct,'wave1')
          for lam in (0.02,0.1):
            out[f'{bn}-{cm[:4]}-lam{lam}-grid'] = core.gmm_cue(A,B,cov,-CG,lam,want_var=False,form='wave1').c
    return out
if __name__=="__main__":
    tasks=[(900+i,c,snr) for i in range(12) for c in (1.0,2.0,4.0) for snr in (10,20)]
    with Pool(28) as p: res=p.map(one,tasks)
    print({k:v for k,v in res[0].items() if k.startswith('M-')})
    for k in res[0]:
        if k.startswith('M-'): continue
        line=f'{k:22s}'
        for snr in (10,20):
            for c in (1.0,2.0,4.0):
                v=np.array([r[k] for r,tk in zip(res,tasks) if tk[1]==c and tk[2]==snr])
                line+=f' {100*np.sqrt(np.nanmean((v/c-1)**2)):6.1f}'
        print(line)
