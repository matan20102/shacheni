"""Builds lib/l10n/app_he.arb and app_en.arb from lib/l10n/parts/*_he.json and *_en.json.

Temporary helper for the screen-by-screen conversion: each group of screens keeps
its texts in its own pair of part files, so several people can work at once.
Run from the app folder:  python tool/l10n_merge.py && flutter gen-l10n
Fails on a key defined twice, a key missing in one language, or different placeholders.
"""
import collections, glob, io, json, os, re, sys

parts = os.path.join('lib', 'l10n', 'parts')
problems = []


def load(lang):
    merged = collections.OrderedDict([('@@locale', lang)])
    owner = {}
    for path in sorted(glob.glob(os.path.join(parts, '*_%s.json' % lang))):
        data = json.load(io.open(path, encoding='utf-8'), object_pairs_hook=collections.OrderedDict)
        for key, value in data.items():
            if key in merged:
                problems.append('%s: %s is already defined in %s' % (path, key, owner[key]))
            merged[key] = value
            owner[key] = path
    return merged


def names(text):
    # Placeholder names: {name} and the first word of {name, plural, ...}.
    return set(re.findall(r'\{\s*([A-Za-z_][A-Za-z0-9_]*)\s*[,}]', text))


he, en = load('he'), load('en')
texts = lambda d: {k: v for k, v in d.items() if not k.startswith('@')}
for key in texts(he):
    if key not in en:
        problems.append('%s has no English text' % key)
    elif names(he[key]) != names(en[key]):
        problems.append('%s: placeholders differ between Hebrew and English' % key)
for key in texts(en):
    if key not in he:
        problems.append('%s has no Hebrew text' % key)
for key in en:
    if key.startswith('@') and key != '@@locale':
        problems.append('%s: descriptions and placeholders belong in the Hebrew part only' % key)
if problems:
    sys.exit('\n'.join(problems))
for lang, data in (('he', he), ('en', en)):
    with io.open(os.path.join('lib', 'l10n', 'app_%s.arb' % lang), 'w', encoding='utf-8', newline='\n') as out:
        out.write(json.dumps(data, ensure_ascii=False, indent=2) + '\n')
print('%d texts in each language' % len(texts(he)))
