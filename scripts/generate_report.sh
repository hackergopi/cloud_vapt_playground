#!/bin/bash
SCAN_DIR=$1
OUT=reports/vapt-report-$(date +%F_%T).md
python3 - <<'PY'
import sys,os
scan_dir=sys.argv[1]
out=sys.argv[2]
with open(out,'w') as f:
  f.write('# VAPT Report\n\n')
  f.write('## Scan Summary\n')
  for fn in os.listdir(scan_dir):
    f.write('- '+fn+'\n')
  f.write('\n\n## Findings (raw)\n')
  for fn in os.listdir(scan_dir):
    path=os.path.join(scan_dir,fn)
    f.write('\n### '+fn+'\n')
    with open(path,'r',errors='replace') as r:
      content=r.read()[:2000]
      f.write('```\n'+content+'\n```\n')
PY
