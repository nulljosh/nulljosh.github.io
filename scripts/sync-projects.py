#!/usr/bin/env python3
"""Sync projects.json with GitHub, then rebuild index.html. Run before deploying: python3 scripts/sync-projects.py [--dry]

Sources are nulljosh's public repos plus the folders of the labs monorepo. Each row is keyed to its
source, so a renamed subdomain can never add a second row. Rows whose source is archived, gone, or
quiet for STALE_DAYS are dropped, unless the app is on the App Store. Public repos with a jaybulb.com
homepage that the list doesn't have yet join the last shelf; move them, and give them an icon, by hand. Curated blurbs are left alone; a renamed repo renames its row in place."""
import datetime, json, os, re, subprocess, sys

STALE_DAYS = 120
SKIP = {'nulljosh.github.io', 'homebrew-tap', 'labs', 'dotfiles', 'scripts', 'runs', 'launch', 'journal', '.github', 'brain'}  # brain sits behind a login
# live projects with no GitHub remote yet (see ~/Documents/Code/CLAUDE.md); drop one once it gets a repo
LOCAL = set()
# subdomain -> source, where they differ
ALIAS = {'swing': ('irisa', 'marmoset')}  # swing is mid-rename; rename the row once the new host serves
FOLD = re.compile(r'^(Fold |Point links|Move |Merge )')  # monorepo bookkeeping, not real work

def gh(*args):
    return json.loads(subprocess.run(['gh', 'api', *args], capture_output=True, text=True, check=True).stdout)

def sources():
    out = {}
    for r in gh('user/repos?per_page=100&affiliation=owner&visibility=all'):
        if r['fork']: continue
        sub = re.search(r'//([a-z0-9-]+)\.jaybulb\.com', r['homepage'] or '')
        out[r['name']] = {'date': r['pushed_at'][:10], 'archived': r['archived'],
                          'home': f'https://{sub.group(1)}.jaybulb.com' if sub else None, 'about': r['description'] or '',
                          'private': r['private']}
    for n in LOCAL:
        out[n] = {'date': None, 'archived': False, 'home': f'https://{n}.jaybulb.com', 'about': '', 'private': True}
    for d in gh('repos/nulljosh/labs/contents'):
        if d['type'] != 'dir' or d['name'] in SKIP: continue
        date = None
        for c in gh(f'repos/nulljosh/labs/commits?path={d["name"]}&per_page=20'):
            if not FOLD.match(c['commit']['message']):
                date = c['commit']['committer']['date'][:10]; break
            if len(c['parents']) > 1:  # folded with history kept: the second parent is the old repo
                date = gh(f'repos/nulljosh/labs/commits/{c["parents"][1]["sha"]}')['commit']['committer']['date'][:10]; break
        out.setdefault(d['name'], {'date': date, 'archived': False, 'home': f'https://{d["name"]}.jaybulb.com', 'about': '', 'private': False})
    return out

def key(href, src):
    m = re.search(r'//([a-z0-9-]+)\.jaybulb\.com', href) or re.search(r'github\.com/nulljosh/([^/"]+)', href)
    sub = m.group(1) if m else ''
    sub = next((a for a in ALIAS.get(sub, ()) if a in src), sub)
    if sub in src: return sub
    return next((n for n, s in src.items() if s['home'] == href.rstrip('/')), None)

def renamed(href, src):
    """A row whose repo was renamed: GitHub still answers the old name with the new repo."""
    m = re.search(r'//([a-z0-9-]+)\.jaybulb\.com', href) or re.search(r'github\.com/nulljosh/([^/"]+)', href)
    if not m: return None
    try: new = gh(f'repos/nulljosh/{m.group(1)}')['name']
    except subprocess.CalledProcessError: return None
    return new if new != m.group(1) and new in src else None

def main(dry):
    path = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'projects.json')
    shelves = json.load(open(path))
    src, today, seen, log = sources(), datetime.date.today(), set(), []
    stale = lambda s: s['date'] and (today - datetime.date.fromisoformat(s['date'])).days > STALE_DAYS
    for sh in shelves:
        kept = []
        for it in sh['items']:
            name, href, store = it['name'], it['url'], it.get('store')
            k = key(href, src)
            if not k and (k := renamed(href, src)) and src[k]['home']:
                # keep the curated blurb and icon; only the name and the link follow the rename
                it['name'], it['url'] = k[:1].upper() + k[1:], src[k]['home']
                for p in sh['items']:
                    if p.get('with') == name: p['with'] = it['name']
                log.append(f'~ {name}: renamed to {it["name"]}'); name = it['name']
            if k and k in seen: log.append(f'- {name}: duplicate of {k}'); continue
            s = src.get(k) if k else None
            if k: seen.add(k)
            if not store:
                if not s: log.append(f'- {name}: no repo or labs folder'); continue
                if s['archived']: log.append(f'- {name}: archived'); continue
                if stale(s): log.append(f'- {name}: quiet since {s["date"]}'); continue
            kept.append(it)
        names = {it['name'] for it in kept}
        for it in kept:
            if it.get('with') not in names: it.pop('with', None)  # its main project was dropped, so it gets its own card
        sh['items'] = kept
    for n, s in sorted(src.items()):
        if n in seen or n in SKIP or not s['home'] or s['archived'] or s['private'] or not s['about'] or stale(s): continue
        title = n[:1].upper() + n[1:]
        shelves[-1]['items'].append({'name': title, 'url': s['home'], 'blurb': s['about'].split('. ')[0].rstrip('.')})
        log.append(f'+ {title}: new repo')
    print('\n'.join(log) or 'in sync', f'\n{sum(len(s["items"]) for s in shelves)} projects')
    if not dry:
        json.dump(shelves, open(path, 'w'), indent=1, ensure_ascii=False)
        subprocess.run([sys.executable, os.path.join(os.path.dirname(os.path.abspath(__file__)), 'build.py')], check=True)

if __name__ == '__main__':
    main('--dry' in sys.argv)
