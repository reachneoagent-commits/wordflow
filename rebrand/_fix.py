import sys
p = sys.argv[1]
L = open(p).read().split('\n')
a = next(i for i, l in enumerate(L) if l.startswith('<<<<<<<'))
b = next(i for i, l in enumerate(L) if l.startswith('>>>>>>>'))
sys.stderr.write("dropping %d..%d of %d\n" % (a + 1, b + 1, len(L)))
del L[a:b + 1]
open(p, 'w').write('\n'.join(L))
