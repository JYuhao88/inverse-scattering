import json
import sys
from pathlib import Path

from danus.gateway.server import fact_submit

directory = Path(sys.argv[1])
statement = """Let I=[k_-,k_+] be any compact interval of positive wavenumbers. For epsilon>0 let D_epsilon be the bounded smooth sound-soft solid in R³ with radial function R_epsilon(omega)=1+epsilon/(1+epsilon-omega_3), omega in S². There exists epsilon_0(I)>0 such that, for every 0<epsilon<epsilon_0(I), every k in I, and every real unit incidence direction d, the complete complex far field of D_epsilon for the single traveling wave exp(ik d·x) determines D_epsilon among all nonempty bounded connected smooth sound-soft solids C with connected exterior. Equality is for the same k and d, and the outgoing convention is exp(ikr)A(omega)/r. The competitor has no prescribed symmetry, size or geometry."""
proposal = dict(statement=statement, proof=(directory/'proof.md').read_text(),
                source_id="cfa126fb70b62000", predecessors=['741297a820991d79','bc4270826eed634a','ab0ea043b782b390',
                              'abc74555ae2c77e3','63a027711898835a','99289cbc8fafac4b'])
(directory/'proposal.json').write_text(json.dumps(proposal,ensure_ascii=False,indent=2)+'\n')
result = fact_submit(**proposal)
payload = json.dumps(result,ensure_ascii=False,indent=2)+'\n'
(directory/'native-result.json').write_text(payload)
print(payload,flush=True)
