"""Recheck every stored row using both projection tests and explicit guards."""
import certify_corner_path as first
import certify_corner_two as second

assert first.data == second.data
rows=[r.split(' ',2) for r in first.data.read_text().splitlines() if r.startswith(('fine ', 'coarse '))]
assert len(rows)==15
assert {int(j) for _,j,_ in rows}==set(range(-5,6))
for mesh,j,body in rows:
    verify=second.verify if j=='0' else first.verify
    assert verify(first.json.loads(body,parse_int=first.A,parse_float=first.A)) is not None
print('both endpoint and mirror height guards verified on applicable rows; all 15 verified')
