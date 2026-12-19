from pathlib import Path
import os,hashlib,time,random,csv,subprocess
os.sched_setaffinity(0,{int(os.environ['CPU'])})
p=Path('inputs/rocksdb.tar')
assert hashlib.sha256(p.read_bytes()).hexdigest()=='344293999a3a45f0c35227d1f10d2add8f067a71dcdd1edceebb3c2f58666ec3'
rng=random.Random(669)
with open('/output/direct-cksum.csv','w') as f:
 w=csv.writer(f)
 w.writerow(['app','round','mode','cpu','elapsed_ns','status'])
 for i in range(-2,100):
  for m in rng.sample(['off','on'],2):
   args=[Path('results/cksum')/m,'-a','crc32b',p]
   start=time.perf_counter_ns()
   s=subprocess.run(args,stdout=subprocess.PIPE,check=True)
   dt=time.perf_counter_ns()-start
   assert s.stdout.split()[:2]==[b'2755074872',b'42670080']
   if i>=0:w.writerow(['cksum',i,m,os.environ['CPU'],dt,s.returncode])
