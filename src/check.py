from medic import build_report, Links
def check(disks):
    return build_report("example","Legacy BIOS","Unknown","unseen",4096,[],disks,"unknown")['advice'][0]
d=dict(line='fixture',parts=[],smart='unknown',pt='dos',efi=False,bcd=False,win=True,ntfs=True)
assert 'MBR' in check([d])
assert 'No internal' in check([])
assert 'prioritize' in check([dict(d,smart='FAILED')])
assert 'Windows Boot Manager' in check([dict(d,efi=True,pt='gpt')])
p=Links()
p.feed('<a class="result__a" href="//duckduckgo.com/l/?uddg=https%3A%2F%2Fexample.com">Title</a><a class="result__snippet">Test</a>')
assert p.rows==[['Title','https://example.com','Test']]
print('Checks passed')
