# 第 543 轮　紧源校正的驻波壁与每张平移零锥横截

[345 整除](division-345.md) · [488](algebraic-488.md) · [509 投影](quotient-509.md) · [446](false-446.md) · [542 局部测试](patches-542.md)

## 1　结论

设在合法原壁 \(\Gamma\) 上有
\[
 R(X)=\cos(\ell d\cdot X+\alpha)+H(X)=0,\quad
 H(X)=\left\langle \mu(y),
    \frac{\sin(\ell\sqrt{(X-y)^2})}{4\pi\sqrt{(X-y)^2}}\right\rangle .
\]
平方双线性，\(\ell>0\)，\(d\) 为实单位向量，\(\alpha\) 实，\(\mu\) 为实紧支分布。\(H\) 实值且其球谱为实解析密度，不能恒零。这个条件覆盖真实 P1 和 509 取 \(V_0\) 的投影秩一情形。若用更大的 \(V_{\rm an}\)，需要另验下文的零锥增长。未将 446 中指定的校正视为夹层的辐射列。

令 \(Y\) 为 \(R=0\) 经过一张真实正则壁片的全局不可约复解析分量。则对**每个** \(c\in\mathbb C^3\)，在射影零锥 \(\eta^2=0\) 的一个稠密开集上，令 \(\ell d\cdot\eta=1\)，直线 \(X=c+t\eta\) 上有无穷多个 \(t\) 使

* \(R(X)=0,\ \partial_t R(c+t\eta)\ne0\)，点在 \(Y_{\rm reg}\) 且 \(Q_c(X)=(X-c)^2\) 在 \(Y\) 上为局部坐标之一。
* 可同时避开预定的有限组不包含整张 \(Q_c=0\) 的代数超曲面。

故横截点在每张锥上 Zariski 稠密。没有假定实际外场能延拓到每张锥。

## 2　全部落在同一分量

由 488 §2，\(\Gamma\) 连通实解析，且有 \(R\) 的正则实壁片。任何在 \(Y\) 上消失的整函数都在整壁上消失，故由 345 在 \(R\) 的全部零点上消失，至多除去一个固定高度平面。若其中一点不在 \(Y\)，用 [Cartan A，定理 7.10](https://math.stanford.edu/~eliash/Public/269A/Stein-notes.pdf#page=94) 可取在该点不为零而在 \(Y\) 上为零的整函数，矛盾。这里 \(Y\) 是闭解析超曲面，局部由约化方程主生成，理想层凝聚，底空间 \(\mathbb C^3\) 为 Stein。[不可约分量与正则部，Remark 2.1](https://www.math.uwo.ca/faculty/adamus/adamus_publications/inf_type.pdf#page=4) 给出 \(Y_{\rm reg}\) 连通。删去有限个真解析子集后仍道路连通，可在局部坐标球内沿复直线绕开离散交点，串接重叠球。345 仅用于**整函数**。

## 3　纯束的增长与所有中心

对固定 \(c,\eta\)，\(h(t)=H(c+t\eta)\) 满足 \(\log^+ M_h(r)=O(1+\sqrt r)\)，因为被开方的式子关于 \(t\) 仿射，关于 \(y\) 的有限阶导数可在固定复邻域作 Cauchy 估计。令 \(f=\cos(t+\beta)+h,\ \beta=\ell d\cdot c+\alpha\)。若 \(h\not\equiv\pm1\)，则 \(g=h^2+(h')^2-1\) 非零，否则求导给非常数解满足 \(h''+h=0\)，违反增长界。由
\[
       g=f^2+(f')^2-2(f\cos(t+\beta)-f'\sin(t+\beta))
\]
可知 \(f\) 的每个 \(m\) 重零贡献 \(g\) 的至少 \(m-1\) 重零。若简单零只有有限个，Jensen 公式（先除原点零幂，在 \(2r\) 上用上界）给 \(n_f(r)=O(1+\sqrt r)\)，含重数。由 [Hadamard 分解](https://people.math.harvard.edu/~siu/math213a/weierstrass_and_hadamard_factorization_of_entire_function.pdf#page=4)，\(f=e^{at+b}P\)，其中 \(P\) 可取零亏格积并计入原点幂。确有 \(\sum |t_j|^{-1}<\infty\) 对非零根成立，且
\(\log^+ M_P(r)\le O(\log(2+r))+\int_0^\infty n_{f,{\ne0}}(s)r/(s(s+r))\,ds=O(1+\sqrt r)\)。
但 \(\log|f(ir)|+\log|f(-ir)|=2r+O(1)\)，矛盾。

若一固定中心对一般方向例外，常数由 \(H(c)\) 决定，解析性迫使 \(H\) 在整锥为同一常数 \(\sigma=\pm1\)。于是
\[
                  H(X)=\sigma j_0(\ell\sqrt{(X-c)^2}).
\]
相减的非零首齐次项须调和且被平方和整除，不可能。对 \((X^2)^m A_l\) 取 Laplace，\(A_l\) 齐次 \(l\) 次而不被平方和整除，最低幂系数为 \(2m(2m+1+2l)A_l\)。球谱单射和实值性给 \(c\) 实，因为球密度正比于 \(\sigma e^{-i\ell\omega\cdot c}\)，须满足反足共轭。此时在每个实 \(x\ne c\)
\[
                 H(x)^2+(\partial_d H(x)/\ell)^2<1 .
\]
事实上左侧是实二向量 \(\sigma(\cos s,-(\omega\cdot d)\sin s)\) 在均匀概率球面上的平均的模平方，\(s=\ell\omega\cdot(x-c)\)。向量模至多一，开集上严格小于一。故零壁上除 \(c\) 外不能有 \(\partial_dR=0\) 的点。任取实 \(e\perp d\) 单位，\(e\cdot x\) 在壁上极大与极小点不同，两点的切面都含 \(d\)，矛盾。由此没有例外中心。

其余坏射线由某个非恒零 Taylor 系数排除，代数障碍各只排除有限条整线，在线上余下有限个坏点。\(t\ne0\) 处 \(\eta\) 切于锥却不切于 \(Y\)，即得横截。

## 4　审查和取舍

该结论对任意固定满足上述驻波条件的壁成立，尚不排除驻波壁本身。下一项要用横截点排除同一份补相在端点处的非整数幂。旧稿 [代数尖点](../algebraic-cusp-resonance.md) 已包含可达非特征重切面的排除，故不把该局部思路重复计入。

独立检查 541–542 的局部测试未见实质漏洞。严格夹层连通用连通内壁的薄领及沿外件内路径首次抵壁。542 在大球上精确的弱式为 \(a_R(V_i,\phi)=\int_{\partial B_R}\partial_r u_i\,\bar\phi\)，\(\phi\in H^1(B_R)\) 在 \(K\) 零，故在每张本件壁零迹且在 \(K\) 梯度为零。纯入射差的净通量为 \(-4\pi^2\|g_1-g_2\|^2/k\)。有限分量数只作原题预筛选，取可数多片的并也可，每份紧支测试仅需有限个片覆盖。541 从复整余弦列返回实列可用 \(F^\#(X)=\overline{F(\bar X)}\) 取两实分量。未从上述测试独立取得一般严格余量。本轮为纸笔证明和 AI 交叉复核，未作全链 Lean 或外审。
