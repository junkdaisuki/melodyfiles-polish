#!/usr/bin/env python3
"""Generate detailed GitHub release notes from VERSIONS.md / CHANGELOG.md.

Usage: release_notes.py <version>   -> prints notes for that version
       release_notes.py --all <dir> -> writes <version>.md for every version
"""
import os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

def parse_versions():
    text = open(os.path.join(ROOT, 'VERSIONS.md'), encoding='utf-8').read()
    entries = {}
    parts = re.split(r'\n### (v[\d.]+)（(実行\d+)、([\d-]+)）\n', text)
    # parts: [pre, ver, run, date, body, ver, run, date, body, ...]
    for i in range(1, len(parts), 4):
        ver, run, date, body = parts[i:i+4]
        fields = {}
        cur = None
        for line in body.splitlines():
            m = re.match(r'- ([^:]+): ?(.*)', line)
            if m and not line.startswith('  '):
                cur = m.group(1)
                fields[cur] = m.group(2)
            elif cur and line.strip():
                fields[cur] += '\n' + line.rstrip()
        entries[ver] = {'run': run, 'date': date, 'fields': fields}
    return entries

def parse_changelog():
    rows = {}
    for line in open(os.path.join(ROOT, 'CHANGELOG.md'), encoding='utf-8'):
        m = re.match(r'\| (v[\d.]+) \| ([\d-]+) \| (.+?) \| (.+?) \| (.+?) \|', line)
        if m:
            rows[m.group(1)] = m.groups()
    return rows

def vkey(v):
    return [int(x) for x in v[1:].split('.')]

def notes(ver, entries, rows, ordered):
    e = entries.get(ver, {'run': '未記録', 'date': '', 'fields': {}})
    f = e['fields']
    row = rows.get(ver)
    date = row[1] if row else e['date']
    kind = row[2] if row else '変更'
    summary = row[3] if row else f.get('変更内容', '')
    conf = row[4] if row else '未確認'
    idx = ordered.index(ver) if ver in ordered else -1
    prev = ordered[idx-1] if idx > 0 else None
    out = []
    out.append('## 概要')
    out.append(f'{summary}。' if not summary.endswith('。') else summary)
    out.append(f'（内部対応バージョン: {ver} / {e["run"]} / ベース: MelodyFiles 3.2）')
    out.append('')
    out.append('## 主な変更・修正内容')
    out.append(f'### {kind}')
    change = f.get('変更内容', '').strip()
    if change and change != summary:
        out.append(change)
    diff = f.get('差分・変更点', '').strip()
    if diff:
        out.append('')
        out.append('#### 差分・影響範囲')
        out.append(diff)
    newfiles = f.get('新規追加ファイル', '').strip()
    if newfiles and '未記録' not in newfiles:
        out.append('')
        out.append(f'- 新規追加ファイル: {newfiles}')
    out.append('')
    out.append('## 検証・導入情報')
    # Status label only; no device narrative.
    label = conf.strip()
    for known in ('報告あり（起動しない）', '報告あり', '確認あり', '未確認'):
        if label.startswith(known):
            label = known
            break
    out.append(f'- 実機確認: {label}。')
    overwrite = f.get('上書きインストール', '').strip()
    if overwrite:
        out.append(f'- アップデート方法: {overwrite}')
    else:
        out.append('- アップデート方法: そのまま上書きインストール可能（署名は従来と同一）')
    out.append('')
    out.append('## ビルド・パッケージ情報')
    out.append(f'- リリースバージョン: {ver}（ベース: MelodyFiles 3.2）')
    out.append(f'- ビルド日: {date}')
    build = f.get('ビルド', '').strip()
    if build:
        out.append(f'- ビルド: {build}')
    commit = f.get('GitHubコミット', '').strip()
    if commit and '未記録' not in commit:
        out.append(f'- 対象コミット: {commit}')
    out.append('')
    out.append('## 詳細ドキュメント・差分')
    out.append(f'- 全変更履歴: [CHANGELOG.md](../blob/{ver}/CHANGELOG.md)')
    out.append(f'- バージョン別記録・ビルド詳細: [VERSIONS.md](../blob/{ver}/VERSIONS.md)')
    if prev:
        out.append(f'- 前回リリースとの差分: [{prev}...{ver}](../compare/{prev}...{ver})')
    if ver == 'v129':
        out.append('')
        out.append('注意: この版は起動しない。実機確認済みの最新は v128。')
    return '\n'.join(out) + '\n'

def main():
    entries = parse_versions()
    rows = parse_changelog()
    ordered = sorted(set(list(entries) + list(rows)), key=vkey)
    if len(sys.argv) >= 3 and sys.argv[1] == '--all':
        os.makedirs(sys.argv[2], exist_ok=True)
        for ver in ordered:
            open(os.path.join(sys.argv[2], ver + '.md'), 'w', encoding='utf-8').write(notes(ver, entries, rows, ordered))
        print(len(ordered))
    else:
        print(notes(sys.argv[1], entries, rows, ordered))

if __name__ == '__main__':
    main()
