import itertools
import sys

model = {}
for red in open(sys.argv[1], encoding='utf-8'):
    if ':' in red:
        ime, vrednosti = red.split(':', 1)
        model[ime.strip()] = [v.strip() for v in vrednosti.split(',')]

redovi = [r.rstrip('\n').split('\t') for r in open(sys.argv[2], encoding='utf-8')]
zaglavlje, konfiguracije = redovi[0], redovi[1:]
imena = list(model)
assert zaglavlje == imena, zaglavlje
snaga = int(sys.argv[3]) if len(sys.argv) > 3 else 2

pun = 1
for v in model.values():
    pun *= len(v)

nepokriveno = 0
ukupno = 0
for kolone in itertools.combinations(range(len(imena)), snaga):
    for vrednosti in itertools.product(*(model[imena[k]] for k in kolone)):
        ukupno += 1
        if not any(all(k_red[k] == v for k, v in zip(kolone, vrednosti)) for k_red in konfiguracije):
            nepokriveno += 1

print(f'pun proizvod: {pun} konfiguracija')
print(f'PICT, snaga {snaga}: {len(konfiguracije)} konfiguracija')
print(f'kombinacija od po {snaga} vrednosti: {ukupno}, nepokrivenih: {nepokriveno}')
