import re,sys
for line in sys.stdin:
    m=re.search(r'cycles=(\d+) retired=(\d+) stalls=(\d+) flushes=(\d+)',line)
    if m:
        c,r,s,f=map(int,m.groups())
        print(f'cycles={c} retired={r} CPI={c/r:.3f} IPC={r/c:.3f} stalls={s} flushes={f}' if r and c else 'CPI/IPC undefined: no retired instructions')
