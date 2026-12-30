import json,csv,re,unicodedata as u
def norm(x):return re.sub('[^a-z0-9]','',u.normalize('NFKD',x.lower()))
names=open('assets/labels.txt').read().splitlines()
by={norm(x):x for x in names}
p={}
for r in list(csv.reader(open('specs/prices.csv',encoding='utf-8-sig'),delimiter=';'))[1:]:
 b,m=r[:2]
 b={'MERCEDES':'Mercedes-Benz','LAMBORGHIN':'Lamborghini','ROLLS ROYC':'Rolls-Royce'}.get(b,b)
 if b=='B.M.W.':m=re.sub('SERIE ([0-9])',r'\1 Series',m)
 if b=='Mercedes-Benz':m=m.replace('CLASSE EQA','EQA').replace('CLASSE EQB','EQB').replace('CLASSE E','E-Class')
 if b=='DS' and not m.startswith('DS'):m='DS '+m
 if b=='PEUGEOT' and r[4].lower().startswith(('e-208','e-2008','e-308')):m='e-'+m
 n=by.get(norm(b+' '+m))
 if n and int(r[-1])<p.get(n,[1e9])[0]:p[n]=[int(r[-1]),'ADEME · Car Labelling',r[4]]
for n,v,source,desc in [
 ('Porsche 911 GT3 RS',253454,'Porsche France','911 GT3 RS (992)'),
 ('Porsche 718 Cayman GT4 RS',162500,'Porsche France','718 Cayman GT4 RS'),
 ('Dacia Duster',22300,'Dacia France','Duster'),
 ('Volkswagen Golf',31000,'Volkswagen France','Golf'),
 ('Škoda Kodiaq',46820,'Škoda France','1.5 TSI 150 mHEV DSG7 Clever · 5 places'),
 ('Škoda Kodiaq II',46820,'Škoda France','1.5 TSI 150 mHEV DSG7 Clever · 5 places'),
 ('Škoda Kodiaq RS',62190,'Škoda France','RS 2.0 TSI 265 DSG7 4×4 · 5 places')]:
 assert n in names
 p[n]=[v,source,desc]
print(len(p),[(n,p.get(n)) for n in ('Renault Clio','Renault Mégane','Peugeot 208','Peugeot e-208')])
open('assets/prices.js','w').write('const prices='+json.dumps(p,ensure_ascii=False)+';')
