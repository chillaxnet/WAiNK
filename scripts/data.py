import csv,json,re,unicodedata as u
from collections import defaultdict
def norm(x):return re.sub('[^a-z0-9]','',u.normalize('NFKD',x.lower()))
names=open('assets/labels.txt').read().splitlines()
gens=json.JSONDecoder().raw_decode(open('assets/index.html').read().split('const gens=')[1])[0]
by={norm(x):x for x in names if x not in gens}
gen={(x,y):n for n,(x,y,z) in gens.items()}
f=defaultdict(list);info={}
def num(s,m=1,M=3000):
 try:
  x=float(s)
  if m<=x<=M:return int(x) if int(x)==x else x
 except:pass
 return None
def tr(s):return {'gasoline':'Essence','petrol':'Essence','electric':'Électrique','hybrid':'Hybride','automatic':'Automatique','manual':'Manuelle','robot':'Robotisée','variator':'CVT','wagon':'Break','sedan':'Berline','hatchback':'Berline à hayon','coupe':'Coupé','minivan':'Monospace','roadster':'Roadster','convertible':'Cabriolet'}.get(s.lower(),s)
for b in json.load(open('specs/world.json')):
 for m in b['models']:
  n=by.get(norm(b['name']+' '+m['name']))
  if n and m['year_from']:info[n]=str(m['year_from'])+(' – '+str(m['year_to']) if m['year_to'] and m['year_to']!=m['year_from'] else '')
for r in csv.DictReader(open('specs/base.csv',errors='replace')):
 n=by.get(norm(r['Make']+' '+r['Modle']))
 if not n:continue
 y=num(r['Year_from'],1880,2026)
 a=[y,r['Trim'],num(r['engine_hp'],5,2000),num(r['acceleration_0_100_km/h_s'],1.5,60),num(r['max_speed_km_per_h'],40,500),tr(r['engine_type']),tr(r['Body_type']),tr(r['transmission']),num(r['maximum_torque_n_m']),num(r['number_of_seats'],1,15),0]
 if not y or not a[2] or '�' in str(a):continue
 f[n].append(a)
 g=re.match(r'(\d+) generation',r['Generation'])
 if g and (n,g[1]) in gen:
  t=gen[n,g[1]]
  if abs(int(gens[t][2])-y)<=7:f[t].append(a)
for r in csv.DictReader(open('specs/ev.csv')):
 p=(r['brand']+' '+r['model']).split()
 while len(p)>1:
  n=by.get(norm(' '.join(p)))
  if n:
   f[n].append([None,r['model'],None,num(r['acceleration_0_100_s']),num(r['top_speed_kmh']),"Électrique",tr(r['car_body_type']),r['drivetrain'],num(r['torque_nm']),num(r['seats']),1,num(r['battery_capacity_kWh'])]);break
  p.pop()
for n in f:f[n]=sorted(set(map(tuple,f[n])),key=lambda a:(a[0] or 2025,bool(a[3] and a[4])),reverse=True)
def add(ns,*rows):
 for n in ns.split('|'):
  if n in names:f[n][:0]=rows
add('Porsche 911 GT3 RS',[2023,'992 · Flat-six 4,0 L',525,3.2,296,'Essence','Coupé','PDK 7',None,2,'Porsche Newsroom France · WSupercars 2023'])
add('Porsche 718 Cayman GT4 RS',[2022,'Flat-six 4,0 L',500,3.4,315,'Essence','Coupé','PDK 7',None,2,'Porsche · WSupercars'])
rs=[2024,'RS 2.0 TSI 4×4',265,6.3,231,'Essence','SUV','DSG',None,5,'Škoda Auto · Kodiaq 11/2024']
add('Škoda Kodiaq|Škoda Kodiaq II',[2024,'1.5 TSI ACT',150,9.7,207,'Micro-hybride','SUV','DSG',None,5,rs[-1]],[2024,'2.0 TSI 4×4',204,7.4,226,'Essence','SUV','DSG',None,5,rs[-1]],rs)
add('Škoda Kodiaq RS',rs)
add('Peugeot e-208|Peugeot 208 II|Peugeot 208',*[ [2023,'E-208 · Sport',hp,a,150,'Électrique','Berline à hayon',None,None,5,'Peugeot · E-208 2023'] for hp,a in [(156,8.2),(136,9)]])
add('Renault Clio|Renault Clio V',[None,'E-Tech 145',145,9.3,180,'Hybride','Berline à hayon','Automatique',None,5,'Renault UK · 0–62 mph et vitesse convertie'])
add('Dacia Duster|Dacia Duster III',[None,'Mild hybrid 140',140,9.4,180,'Micro-hybride','SUV','Manuelle',None,5,'Dacia UK · 0–62 mph et vitesse convertie'])
print(len(f),len(info),len(set(info)|set(f)),sum(len(v) for v in f.values()))
for n in ['Renault Clio IV','Renault Mégane','Škoda Kodiaq I','Peugeot 208']:print(n,f.get(n,[])[:2])
open('assets/specs.js','w').write('const facts='+json.dumps(f,ensure_ascii=False,separators=(',',':'))+',modelInfo='+json.dumps(info,ensure_ascii=False)+';')
