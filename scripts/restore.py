"""Restaurer le modèle exact du build 14 depuis son APK vérifiée."""
import hashlib, pathlib, zipfile, shutil, tempfile
root = pathlib.Path(__file__).resolve().parents[1]
apk = root / 'release/WAiNK.apk'
targets = ['assets/cars.onnx', 'lib/arm64-v8a/libonnxruntime.so', 'lib/arm64-v8a/libonnxruntime4j_jni.so']
expected = (root/'SHA256SUMS').read_text().split()[0]
def check(file):
    with file.open('rb') as f:
        if hashlib.file_digest(f, 'sha256').hexdigest() != expected:
            raise SystemExit('Empreinte de l’APK inattendue.')
if not apk.is_file():
    parts = [root/'packages'/f'WAiNK.apk.part-{i:02d}' for i in range(31)]
    if not all(p.is_file() for p in parts):
        raise SystemExit('Téléchargez les 31 parties du dépôt ou placez WAiNK.apk dans release/.')
    apk.parent.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=apk.parent) as tmp:
        assembled = pathlib.Path(tmp)/'WAiNK.apk'
        with assembled.open('wb') as out:
            for part in parts:
                with part.open('rb') as src:
                    shutil.copyfileobj(src, out)
        check(assembled)
        assembled.replace(apk)
check(apk)
with zipfile.ZipFile(apk) as z:
    for name in targets:
        target = root / name
        content = z.read(name)
        if target.exists() and target.read_bytes() != content:
            raise SystemExit(f'Fichier local différent, conservé : {name}')
        if not target.exists():
            target.parent.mkdir(exist_ok=True, parents=True)
            target.write_bytes(content)
print('APK vérifiée, modèle et bibliothèques ARM64 prêts.')
