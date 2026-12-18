# 第 630 轮　严格嵌套的任意两凸体，全频率排除

[凸壁负号](convex-630.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [逆审](strategy-630.md)

**定理。** \(I\Subset O\) 为光滑有界凸域。不存在 \(k>0\) 的出射 Helmholtz 解 \(V\) 于 \(\mathbb R^3\setminus\bar I\)，光滑至壁，满足
\[
                 |V|=1\quad\text{于 }\partial I\cup\partial O .      \tag{1}
\]
特别地原题任意指定一束在此对上远幅不同。否则 Rellich 使内件散射波在外壁也等于 \(-e^{ikd\cdot x}\)，恰给 (1)。不要求严格正曲率、同轴、解析、相似或小扰动。

## 1　调和层

在 \(A=O\setminus\bar I\) 解内零外一的调和 Dirichlet 问题，记解为 \(h\)，向内补零。把原点放在内件内部。两壁上 \(x\cdot\nabla h>0\)，由 Hopf 引理及内球到支撑平面的距离下界。该量本身调和，故全环无临界点，所有中间层 \(\Sigma_t=\{h=t\}\) 光滑且包住 \(\bar I\)。


下水平集凸是经典调和环结论，参见 [Theorem 1.1](https://arxiv.org/pdf/1710.00280#page=1)。给出直接证明。若有中点违例，则取足够小的 \(\epsilon>0\)，
\[
 h(z)+\epsilon|z|^2-\max(h(x),h(y)),\qquad z=(x+y)/2
\]
在 \(\bar O^2\) 的最大值大于 \(\epsilon\max_{\bar O}|x|^2\)。故两端不在外壁，\(z\in A\)。由环闭包上的正下界可取 \(\epsilon\) 使 \(P=\nabla h(z)+2\epsilon z\ne0\)。若两端不等值，移动较低端给矛盾。两端同为零则中点在 \(\bar I\)。故两端都在环内且等值。

在约束 \(h(x)=h(y)\) 下，乘子法给 \(P/2=\lambda\nabla h(x)=(1-\lambda)\nabla h(y)\)。在原最大式中沿一端梯度正负方向各试一次，得 \(0\le\lambda\le1\)，因 \(P\ne0\) 实际严格。令 \(a=|\nabla h(x)|^{-1}, b=|\nabla h(y)|^{-1}\)，则每个 \((a e_j,b e_j)\) 都是约束切向量。对
\(h(z)+\epsilon|z|^2-\lambda h(x)-(1-\lambda)h(y)\)
取这些向量的 Hessian 和，受限极大给非正，调和性却给 \(6\epsilon((a+b)/2)^2>0\)。中点凸性和连续性即给结论。


## 2　同一出射场沿所有层积分

设 \(g=|V|^2\)。若 (1) 成立，Green 公式和余面积公式给
\[
 0=\int_A \nabla h\cdot\nabla(g-1)
   =\int_0^1\int_{\Sigma_t}\partial_{n_t}g\,dS\,dt,\qquad
                    n_t=\nabla h/|\nabla h|.                         \tag{2}
\]
这里没有额外的层速度因子。对每个 \(0<t<1\)，取光滑截断 \(\chi\) 在 \(\bar I\) 邻域为零，在该层的双侧邻域及外侧为一，令 \(\mu=(-\Delta-k^2)(\chi V)\)。这是紧含于该层内部的光滑体源，出射唯一性给 \(\chi V=\Phi*\mu\)。因此 [凸壁公式](convex-630.md) 给内积分非正。

当 \(t\) 充分小时，整层 \(|V|\ge1/2\)，由 (1) 和紧性。每张光滑闭凸壁都有一块双主曲率严格正的开片，取外包球的接触点作二阶比较即可。故这一整段 \(t\) 的内积分严格负，与 (2) 矛盾。证毕。

只有一件凸时第 1 节不再保证所有层凸。一般 Herglotz 波也不给 (1)。若两件横交，则每个差室的层有边界，需要先把两侧拼成闭凸层，再验证交线不带额外项。本证明为纸笔推导及内部 AI 核查，尚无外部同行评审、形式化或优先权结论。

