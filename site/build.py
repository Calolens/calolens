#!/usr/bin/env python3
"""Builds the website into site/out: one page in English and one in Hindi.

    python3 site/build.py            build with the newest release from GitHub
    python3 site/build.py --offline  build without asking GitHub
    python3 site/build.py --check    build, then check the result

Needs only Python. The example meals are worked out from the app's own food table,
so the page can never show a number that the app would not show.
"""
import hashlib
import html
import json
import os
import re
import shutil
import sqlite3
import sys
import urllib.request
from pathlib import Path

SITE = Path(__file__).resolve().parent
ROOT = SITE.parent
OUT = SITE / 'out'
ADDRESS = 'https://calolens.github.io/'
REPO = 'https://github.com/Calolens/calolens'
LANGUAGES = {'en': '', 'hi': 'hi/'}
UNITS = {
    'en': {'piece': 'piece', 'pieces': 'pieces', 'katori': 'katori', 'bowl': 'bowl', 'cup': 'cup', 'glass': 'glass'},
    'hi': {'piece': 'पीस', 'pieces': 'पीस', 'katori': 'कटोरी', 'bowl': 'बाउल', 'cup': 'कप', 'glass': 'गिलास'},
}
LATER = ' loading="lazy" decoding="async"'
PLATES = ['dhokla', 'chicken_biryani', 'samosa', 'dal_tadka', 'rajma', 'medu_vada']


def esc(text):
    return html.escape(str(text), quote=True)


def icon(name):
    return f'<svg class="icon {name}" aria-hidden="true"><use href="#i-{name}"/></svg>'


def newest():
    """Version, size in MB and address of the newest APK, or None."""
    ask = urllib.request.Request(
        'https://api.github.com/repos/Calolens/calolens/releases?per_page=10',
        headers={'Accept': 'application/vnd.github+json', 'User-Agent': 'website-build'})
    if token := os.environ.get('GITHUB_TOKEN'):
        ask.add_header('Authorization', f'Bearer {token}')
    try:
        with urllib.request.urlopen(ask, timeout=20) as answer:
            releases = json.load(answer)
    except OSError as problem:
        print(f'GitHub did not answer ({problem}). The buttons lead to the list of releases.')
        return None
    # Every version so far is marked as an early one, so GitHub's own "latest" finds none.
    for release in releases:
        if release['draft']:
            continue
        for file in release['assets']:
            if file['name'].endswith('-arm64.apk'):
                return release['tag_name'].lstrip('v'), round(file['size'] / 1e6), file['browser_download_url']
    return None


def ask(question):
    db = sqlite3.connect(f'file:{ROOT}/app/assets/food/core.sqlite?mode=ro', uri=True)
    try:
        return db.execute(question).fetchall()
    finally:
        db.close()


def foods():
    rows = ask("select id, kcal, servings from foods where id like 'recipe:%'")
    return {key.split(':', 1)[1]: (kcal, {s['unit']: s['grams'] for s in json.loads(servings or '[]')})
            for key, kcal, servings in rows}


def picture(root, lang, name, alt):
    return (f'<img src="{root}images/{lang}/{name}.webp" width="360" height="800" '
            f'alt="{esc(alt)}"{LATER}>')


def page(lang, table, catalog, release):
    path = LANGUAGES[lang]
    root = '../' if path else ''
    text = json.loads((SITE / f'{lang}.json').read_text('utf-8'))
    meals = json.loads((SITE / 'meals.json').read_text('utf-8'))
    used = []

    def food(root, key, later=''):
        if key not in used:
            used.append(key)
        return f'<img src="{root}images/food/{key}.webp" width="160" height="160" alt=""{later}>'

    cards, chips = [], []
    # Each page starts with the example in its own language, so that everyone can read the first one.
    meals.sort(key=lambda meal: meal['lang'] != lang)
    for n, meal in enumerate(meals):
        total, rows = 0, []
        for key, count, unit, name in meal['foods']:
            per100, servings = table[key]
            kcal = per100 * servings[unit] * count / 100
            total += kcal
            word = UNITS[lang]['pieces' if unit == 'piece' and count > 1 else unit]
            rows.append(f'<li>{food(root, key)}<span><b lang="{meal["lang"]}">{esc(name)}</b>'
                        f'<small>{count} {esc(word)}</small></span><em>{round(kcal)}</em></li>')
        words = ' '.join(f'<span>{esc(w)}</span>' for w in meal['say'].split())
        cards.append(
            f'<div class="meal{" on" if n == 0 else ""}" data-lang="{meal["lang"]}">'
            f'<p class="say">{icon("mic")}<q lang="{meal["lang"]}">{words}</q></p>'
            f'<ul class="foods">{"".join(rows)}</ul>'
            f'<p class="total"><b data-kcal="{round(total)}">{round(total)}</b> {text["kcal"]}</p></div>')
        chips.append(f'<button type="button" lang="{meal["lang"]}" data-lang="{meal["lang"]}" '
                     f'aria-pressed="{"true" if n == 0 else "false"}">{esc(meal["language"])}</button>')

    steps = ''.join(
        f'<li><div><h3>{esc(title)}</h3><p>{esc(what)}</p></div>{picture(root, lang, name, alt)}</li>'
        for title, what, name, alt in text['how'])
    look = ''.join(
        f'<li>{picture(root, lang, name, alt)}<h3>{esc(title)}</h3><p>{esc(what)}</p></li>'
        for name, title, what, alt in text['look'])
    plates = ''.join(f'<li>{food(root, key, LATER)}</li>' for key in PLATES)
    # Old entries have the http address of a licence. The site itself uses https.
    licence = lambda k: (catalog[k]['licence_url'] or catalog[k]['page']).replace('http://', 'https://')
    credits = ''.join(
        f'<li>{esc(catalog[k]["name"])}: {esc(catalog[k]["author"])}, '
        f'<a href="{esc(licence(k))}">{esc(catalog[k]["licence"])}</a>, '
        f'<a href="{esc(catalog[k]["page"])}">Wikimedia Commons</a></li>' for k in used)

    if release:
        version, size, apk = release
        line = text['get_version'].format(version=version, size=size)
    else:
        apk, line = f'{REPO}/releases', text['get_version_unknown']

    other = 'hi' if lang == 'en' else 'en'
    stamp = hashlib.sha256((SITE / 'style.css').read_bytes() + (SITE / 'page.js').read_bytes()).hexdigest()[:8]
    values = {
        'lang': lang, 'path': path, 'root': root, 'address': ADDRESS, 'stamp': stamp, 'apk': esc(apk),
        'other': (root + LANGUAGES[other]) or './', 'other_lang': other,
        'icons': (SITE / 'icons.svg').read_text('utf-8').strip(),
        'meals': ''.join(cards), 'chips': ''.join(chips), 'steps': steps, 'look': look, 'plates': plates,
        'prism_options': ''.join(f'<span>{esc(o)}</span>' for o in text['prism_options']),
        'facts': ''.join(f'<div><dt>{esc(n)}</dt><dd>{esc(what)}</dd></div>' for n, what in text['facts']),
        'yours': ''.join(f'<li>{icon(i)}<h3>{esc(a)}</h3><p>{esc(b)}</p></li>' for i, a, b in text['yours']),
        'jobs': ''.join(f'<li>{icon(i)}{esc(name)}</li>' for i, name in text['jobs']),
        'others': ''.join(f'<li>{icon(i)}<b>{esc(a)}</b><span>{esc(b)}</span></li>' for i, a, b in text['others']),
        'get_steps': ''.join(f'<li>{esc(s)}</li>' for s in text['get_steps']),
        'foot_links': ''.join(f'<li><a href="{esc(a)}">{esc(name)}</a></li>' for name, a in text['foot_links']),
        'version': esc(line), 'credits': credits,
    }

    def fill(match):
        key = match[1]
        if key.startswith('t.'):
            return esc(text[key[2:]]).replace('&lt;br&gt;', '<br>')
        if key.startswith('icon.'):
            return icon(key[5:])
        return values[key]

    return re.sub(r'\{\{([\w.]+)\}\}', fill, (SITE / 'page.html').read_text('utf-8'))


def build(offline=False):
    release = None if offline else newest()
    table = foods()
    catalog = json.loads((ROOT / 'pictures/catalog.json').read_text('utf-8'))
    shutil.rmtree(OUT, ignore_errors=True)
    OUT.mkdir()
    for name in ('images', 'fonts'):
        shutil.copytree(SITE / name, OUT / name)
    for name in ('style.css', 'page.js'):
        shutil.copy(SITE / name, OUT / name)
    for lang, path in LANGUAGES.items():
        (OUT / path).mkdir(exist_ok=True)
        (OUT / path / 'index.html').write_text(page(lang, table, catalog, release), 'utf-8')
    return release


def problems():
    """What is wrong with the finished pages. An empty list is good."""
    found = []
    english, hindi = (json.loads((SITE / f'{x}.json').read_text('utf-8')) for x in ('en', 'hi'))

    def same(a, b, where):
        if type(a) is not type(b) or (isinstance(a, list) and len(a) != len(b)):
            found.append(f'{where}: English and Hindi have a different shape')
        elif isinstance(a, list):
            for n, pair in enumerate(zip(a, b)):
                same(*pair, f'{where}[{n}]')
        elif not str(b).strip():
            found.append(f'{where}: empty')
    for key in english.keys() | hindi.keys():
        if key not in english or key not in hindi:
            found.append(f'{key}: only in one language')
        else:
            same(english[key], hindi[key], key)

    template = (SITE / 'page.html').read_text('utf-8')
    source = template + (SITE / 'build.py').read_text('utf-8')
    for key in english:
        if f't.{key}}}' not in template and f"text['{key}']" not in source and f'text["{key}"]' not in source:
            found.append(f'{key}: never used')

    # What the page says about the size of the food table: "15,000+" and "15,772".
    count = ask('select count(*) from foods')[0][0]
    for lang in LANGUAGES:
        for said, more in re.findall(r'(\d{2},\d{3})(\+?)', (SITE / f'{lang}.json').read_text('utf-8')):
            number = int(said.replace(',', ''))
            if number > count or (not more and number != count):
                found.append(f'{lang}.json: says {said}{more} foods, but the table has {count:,}')

    css = (OUT / 'style.css').read_text('utf-8')
    for name in re.findall(r'url\(["\']?([^"\')]+)', css):
        if not name.startswith('data:') and not (OUT / name).is_file():
            found.append(f'style.css: {name} is missing')
    if '//' in re.sub(r'/\*.*?\*/', '', css, flags=re.S):
        found.append('style.css: loads something from elsewhere')

    for lang, path in LANGUAGES.items():
        where, text = f'{path}index.html', (OUT / path / 'index.html').read_text('utf-8')
        if '{{' in text or '{version}' in text:
            found.append(f'{where}: something was not filled in')
        ids = re.findall(r'\sid="([^"]+)"', text)
        found += [f'{where}: the id {i} is used twice' for i in {i for i in ids if ids.count(i) > 1}]
        for tag, name in re.findall(r'<(\w+)[^>]*?\s(?:src|href)="([^"]+)"', text):
            if name.startswith('#'):
                if name[1:] not in ids:
                    found.append(f'{where}: nothing has the id {name}')
            elif name.startswith('https://'):
                # A link may lead away. Nothing else may be loaded from another address.
                if tag not in ('a', 'link') or (tag == 'link' and not name.startswith(ADDRESS)):
                    found.append(f'{where}: <{tag}> loads {name}')
            else:
                target = OUT / path / name.split('?')[0]
                if not (target / 'index.html' if target.is_dir() else target).is_file():
                    found.append(f'{where}: {name} is missing')
        for image in re.findall(r'<img[^>]*>', text):
            if any(f' {need}=' not in image for need in ('alt', 'width', 'height')):
                found.append(f'{where}: {image[:80]} has no size or no description')
        for meal in re.findall(r'<div class="meal.*?data-kcal="\d+"', text, re.S):
            parts = [int(n) for n in re.findall(r'<em>(\d+)</em>', meal)]
            total = int(re.search(r'data-kcal="(\d+)"', meal)[1])
            if sum(parts) != total:
                found.append(f'{where}: {parts} do not add up to {total}')
        for word in ('hackathon', 'हैकथॉन', '\u2014', '\u2013'):
            if word in text.lower():
                found.append(f'{where}: contains "{word}"')
    return found


if __name__ == '__main__':
    release = build('--offline' in sys.argv)
    print('Built site/out', f'with version {release[0]}' if release else 'without a version')
    if '--check' in sys.argv:
        wrong = problems()
        print('\n'.join(wrong) or 'Nothing wrong found')
        sys.exit(1 if wrong else 0)
