"""Slice all current print projects, reusing checks only for unchanged archives."""
import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
import hashlib
import json
from pathlib import Path

import yaml
from working_3mf import ROOT, slice_print_projects


def validate(index):
    data=yaml.safe_load(index.read_bytes())
    files=data['files']; prior=data.get('slice_validation',[])
    actual={v['file']:hashlib.sha256((index.parent/v['file']).read_bytes()).hexdigest() for v in files}
    expected={v['file']:v['sha256'] for v in files}
    checked={v['file']:v['sha256'] for v in prior}
    if actual!=expected:raise ValueError('Archive hash differs from '+str(index))
    if checked==expected and all(not plate['warnings'] for entry in prior for plate in entry['plates']):
        return 'already validated'
    slice_print_projects([index])
    return 'sliced'


def main(workers=2):
    indexes=sorted((ROOT/'parts').glob('*/plates.yaml'))+[ROOT/'output/main/plates.yaml']
    failures=[];results=[]
    with ThreadPoolExecutor(max_workers=workers) as pool:
        futures={pool.submit(validate,index):index for index in indexes}
        for future in as_completed(futures):
            index=futures[future]
            try:
                status=future.result();results.append(dict(index=str(index.relative_to(ROOT)),status=status))
                print('OK',index.parent.name,status,flush=True)
            except Exception as error:
                failures.append(dict(index=str(index.relative_to(ROOT)),error=str(error)))
                print('FAILED',index.parent.name,str(error)[:350].replace('\n',' '),flush=True)
    report=ROOT/'build/print_validation.json';report.parent.mkdir(parents=True,exist_ok=True)
    report.write_text(json.dumps(dict(results=results,failures=failures),indent=2)+'\n',encoding='utf-8')
    print('Checked',len(results),'indexes;',len(failures),'failures',flush=True)
    if failures:raise SystemExit(1)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--workers',type=int,choices=[1,2],default=2);main(**vars(p.parse_args()))
