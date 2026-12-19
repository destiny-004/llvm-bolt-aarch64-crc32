"""Sanity check perf duration, preserve all raw rows and issue paired retests."""
import csv,json,math,os,random,statistics as st,sys,subprocess as sp,time
from pathlib import Path
from collections import defaultdict
def write(path,rows):
    with path.open('w') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)
def read(d,stage):
    with (d/(stage+'.csv')).open() as f:return list(csv.DictReader(f))
def scan(root):
    flags=[]; stats=[]
    for file in sorted(root.glob('*.csv')):
        with file.open() as f:
            r=csv.DictReader(f)
            if 'duration_time' not in r.fieldnames:continue
            stage=file.stem
            errors=0; count=0
            for x in r:
                count+=1
                ratio=int(x['cycles:u'])/max(int(x['duration_time']),1)
                if ratio>float(os.getenv('MAX_GHZ','2.9'))*1.03:
                    flags.append(dict(stage=stage,observed_GHz=ratio,**x))
                    errors+=1
            stats.append(dict(stage=stage,samples=count,flagged=errors))
    return flags,stats
def trial(plan,dest):
    # Run from the same lab/study as the timed workload. Reuse exactly its files.
    sys.path.insert(0,os.getcwd())
    from bench import env,exe,modes,events
    cpu=int(os.getenv('CPU','289'))
    os.sched_setaffinity(0,{cpu})
    rng=random.Random(50078)
    jobs=json.loads(plan.read_text())
    details=[]
    def run(k,m,counters):
        n,tag=k.split('/')
        p=Path('results/extra')/tag
        if n.startswith('gzip'):args=['-dc',str(p)+'.gz']
        elif n=='objcopy':args=['--add-gnu-debuglink='+str(p),'inputs/python.stripped','scratch/obj-extra']
        else:args=(['-a','crc32b'] if n=='cksum' else [])+[str(p)]
        cmd=[exe(n,m),*args]
        stat=Path('scratch/qc-perf')
        if counters:cmd=['perf','stat','-x,','-o',stat,'-e',','.join(events),*cmd]
        start=time.perf_counter_ns()
        p=sp.run(cmd,stdout=sp.DEVNULL,stderr=sp.PIPE,env=env,check=True)
        elapsed=time.perf_counter_ns()-start
        if not counters:return dict(elapsed_ns=elapsed,status=p.returncode)
        values={}
        for line in stat.read_text().splitlines():
            z=line.split(',')
            if len(z)>4 and z[2] in events:
                assert float(z[4])>=99.9
                values[z[2]]=int(z[0])
        assert len(values)==len(events)
        return dict(status=p.returncode,**values)
    for job in jobs:
        k=job['app']
        for m in modes(k.split('/')[0]):run(k,m,False)
        for attempt in range(1,6):
            group=[]
            variants=['off','on'] if job['stage']=='small-repeat' else modes(k.split('/')[0])
            for m in rng.sample(variants,len(variants)):
                data=run(k,m,True)
                group.append(dict(**job,attempt=attempt,mode=m,**data))
            ok=all(r['cycles:u']<=r['duration_time']*float(os.getenv('MAX_GHZ','2.9'))*1.03 for r in group)
            for r in group:r['accepted']=ok
            details.extend(group)
            if ok:break
        assert ok
    if details:write(dest/'qc-perf.csv',details)
    selected=sorted({job['app'] for job in jobs}|{'cksum/16MiB','cksum/sqlite-elf','cksfv/4KiB','cksum/4KiB','gzip14/sqlite-elf','cksum/1MiB','gzip/1MiB','cksfv/1MiB','gzip/4KiB','gzip14/4KiB'})
    rows=[]
    for i in range(-1,100):
        for n in rng.sample(selected,len(selected)):
            for m in rng.sample(['off','on'],2):
                data=run(n,m,False)
                if i>=0:rows.append(dict(app=n,round=i,mode=m,cpu=cpu,**data))
    write(dest/'qc-direct.csv',rows)
def plan(work,archive,dest):
    dest.mkdir(exist_ok=True,parents=True)
    issues=[]; summary=[];jobs=set()
    for side,path in [('native',work/'native/lab/study/results'),('docker',work/'docker/lab/study/results'),('historical',archive)]:
        flags,counts=scan(path)
        issues.extend(dict(environment=side,**f) for f in flags)
        summary.extend(dict(environment=side,**v) for v in counts)
        for f in flags:
            if side!='historical' and f['stage'] in ('extra-formal','extra-screen','small-repeat'):jobs.add((f['stage'],f['app'],f['round']))
    if issues:write(dest/'flags.csv',issues)
    write(dest/'screening.csv',summary)
    (dest/'plan.json').write_text(json.dumps([dict(stage=s,app=k,round=r) for s,k,r in sorted(jobs)],indent=2))
def summarize(work,dest):
    rng=random.Random(1142)
    rows=[]
    dest=dest.resolve()
    work=work.resolve()
    os.chdir(work/'native/lab/study')
    sys.path.insert(0,str(work/'native/lab/study'))
    from summarize import derive
    metric=[]
    for side in ('native','docker'):
        p=work/side
        replace={(x['stage'],x['app'],x['round'],x['mode']):x for x in (read(p,'qc-perf') if (p/'qc-perf.csv').exists() else []) if x['accepted']=='True'}
        for stage in ['extra-formal','extra-screen','small-repeat','qc-direct']:
            direct=stage=='qc-direct'
            data=read(p if direct else p/'lab/study/results',stage)
            by=defaultdict(dict)
            samples=defaultdict(list)
            for r in data:
                k,m,i=r['app'],r['mode'],r['round']
                if not direct:
                    r.update(replace.get((stage,k,i,m),{}))
                    assert int(r['cycles:u'])<=int(r['duration_time'])*float(os.getenv('MAX_GHZ','2.9'))*1.03
                    samples[k,m].append(derive(r))
                by[k,m][i]=int(r['elapsed_ns' if direct else 'duration_time'])
            for (k,m),series in sorted(samples.items()):
                metric.append(dict(environment=side,stage=stage,app=k,mode=m,N=len(series),
                    **{key:st.median(r[key] for r in series) for key in series[0]}))
            for k in sorted(set(k for k,m in by)):
                a,b=by[k,'off'],by[k,'on']
                assert a.keys()==b.keys()
                z=[math.log(a[i]/b[i]) for i in a]
                boot=sorted(math.exp(sum(rng.choices(z,k=len(z)))/len(z)) for _ in range(10000))
                rows.append(dict(environment=side,stage=stage,app=k,N=len(z),off_ms=st.median(a.values())/1e6,on_ms=st.median(b.values())/1e6,speedup=math.exp(st.mean(z)),low95=boot[250],high95=boot[9749]))
    write(dest/'verified-scale.csv',rows)
    write(dest/'verified-metrics.csv',metric)
    diff=[]
    for samples in (rows,metric):
        host={(r['stage'],r['app'],r.get('mode','off/on')):r for r in samples if r['environment']=='native'}
        for r in samples:
            if r['environment']!='docker':continue
            key=(r['stage'],r['app'],r.get('mode','off/on'))
            for k,y in r.items():
                if not isinstance(y,(float,int)) or k=='N':continue
                x=host[key][k]
                diff.append(dict(stage=key[0],app=key[1],mode=key[2],metric=k,native=x,docker=y,delta=y-x,delta_pct=100*(y/x-1) if x else ''))
    write(dest/'verified-comparison.csv',diff)
if __name__=='__main__':
    {'plan':plan,'trial':trial,'summarize':summarize}[sys.argv[1]](*map(Path,sys.argv[2:]))
