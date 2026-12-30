import os
from pathlib import Path
Path("build").mkdir(exist_ok=True)
from playwright.sync_api import sync_playwright
from pathlib import Path
import base64
with sync_playwright() as pw:
 b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM'),args=['--no-sandbox'])
 p=b.new_page(viewport={'width':360,'height':780},has_touch=True)
 p.set_default_timeout(4500);p.on('pageerror',lambda e: print('ERROR',e))
 p.add_init_script("window.Wink={live:v=>v&&statusCam('ready'),shoot:()=>photo(window.front),pick:()=>photo(window.front),analyze:(k,j)=>{matches(k,catalog.concat(brands).map(x=>x==='Škoda Kodiaq'?1:0),[1,0])}}")
 p.goto(Path('assets/index.html').resolve().as_uri())
 p.evaluate("a=>window.front=a","data:image/jpeg;base64,"+base64.b64encode(Path("assets/p0.jpg").read_bytes()).decode())
 p.evaluate("page(0)");p.tap('.shoot');p.tap('#applyCrop');p.locator('#pred .choice').first.tap()
 assert '46820' in ''.join(p.inner_text('.cost').split());p.select_option('[aria-label=Motorisation]',index=3);assert '62190' in ''.join(p.inner_text('.cost').split());p.select_option('[aria-label=Motorisation]',index=2);p.wait_for_timeout(400);p.screenshot(path='build/test.png')
 p.tap('header [aria-label=Retour]');assert not p.locator('.cost').count();p.fill('#model','clio 4');p.locator('#types .choice').first.tap();print(p.inner_text('#details')[:180]);p.select_option('[aria-label=Motorisation]',index=2)
 assert '18550' in ''.join(p.inner_text('.cost').split());p.tap('.action .cta');assert 'ch' in p.inner_text('.card small');p.tap('.card');print(p.inner_text('#details')[:180]);assert p.input_value('[aria-label=Motorisation]')=='2'
 p.evaluate("page(2)");p.check('#techOnly');assert '2282' in p.inner_text('#found');p.fill('#queryCar','GT3 RS');p.locator('.entry').first.tap();print(p.inner_text('#details')[:280]);assert '525 ch' in p.inner_text('#details')
 assert '253454' in ''.join(p.inner_text('.cost').split());p.evaluate('back()');p.tap('#clearSearch');p.tap('.card');assert '500 ch' in p.inner_text('#details')
 assert '162500' in ''.join(p.inner_text('.cost').split())
 p.screenshot(path='build/price.png');p.tap('header [aria-label=Retour]');assert p.locator('#catalogue').count()
 p.evaluate("openFacts('Renault Clio Williams',true)");assert 'Indisponible' in p.inner_text('.cost')
 b.close()
