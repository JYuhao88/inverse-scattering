# 第三轮　共振夹层的跨壁传递与严格正性

[第三轮报告](round-three.md) · [第二轮三点定理](round-two-sites.md) · [偶阶矩与稳定谱](round-two-moments.md) · [有限维检验](round-three-gap.md) · [高阶试验的代价](round-three-cost.md)

## 1　问题与记号

取 \(k>0\) 和两个非空有界连通光滑声软域 \(I,O\subset\mathbb R^3\)，外域均连通，\(\overline I\subset O\)，\(Q=O\setminus\overline I\) 连通。夹层在 \(k^2\) 处完整的实 Dirichlet 本征空间恰为二维，取任意实基 \(w_1,w_2\)。两壁都用从各自实体指向外部的法向。用外壁的两列实法向迹 \(q_j\) 作密度，取出射核 \(e^{ik|x-y|}/(4\pi|x-y|)\) 的内层势行 \(F\)。它们在 \(O\) 内的复张成空间 \(E_0\) 的微分稳定核 \(E_\infty=\bigcap E_n\) 假设一维，其中
\(E_{n+1}=\{f\in E_n:\partial_i f\in E_n,\ i=1,2,3\}\)。

按[上轮的拼接](round-two-moments.md)，存在 \(z=X+iY,\ z\cdot z=1\)，\(Fc=e^{ikz\cdot x}\)。记
\[
 w=c_1w_1+c_2w_2,\quad \delta=\det[\Re c,\Im c]\ne0 .
\]
外场 \(U\) 在 \(Q\) 为 \(w\)，在 \(O\) 外为入射指数加出射修正，后者远场记为 \(A\)。记
\[
 C=4\pi A(\bar z)/k=u+it,\qquad t=\int_{S^2}|A|^2>0 .
\]
\(A(\bar z)\) 用表面积分在复二次曲面上的延拓，面积测度总量取 \(4\pi\)。仅在 \(z\) 实时这才是原题的真实单平面波。

## 2　让两张壁独立给定 Dirichlet 数据

对球面上的实偶多项式限制 \(p\)，记 \(P_p=p(\partial/(ik))\)，先在场上微分再取值。因 \(p\) 为偶，算子实系数。球面上为零的多项式被 \(\omega\cdot\omega-1\) 整除，故对 Helmholtz 解作用与代表元无关。设
\[
 \begin{split}
 B_\Gamma(f,g)&=\int_\Gamma(f\partial_\nu g-g\partial_\nu f),\\
 L(p)&= B_{\partial O}(w_1,P_p w_2),\quad D=\ker L,\\
 x_j(p)&=(P_p w_j)|_{\partial I},\qquad y_j(p)=(P_p w_j)|_{\partial O}.
 \end{split}
\]
Green 公式给出两壁的 \(B_\Gamma\) 有相同值。把外壁先略向内挪，平移这张仍完整包住内壁的曲面，通量不变，微分再移回得 \(B(\partial_a f,g)=-B(f,\partial_a g)\)。偶算子移到另一槽无负号，故 \([B(w_i,P_p w_j)]_{ij}\) 是二阶反对称阵。恰在 \(L(p)=0\) 时，四项数据各自与相应壁的两列本征模态法向导数正交。

给内壁相容数据 \(x\)，外壁给零，取解 \(v_x\) 满足
\[
 (-\Delta-k^2)v_x=0\quad\text{于 }Q,\qquad
 v_x|_{\partial I}=x,\quad v_x|_{\partial O}=0,\qquad
 v_x\perp\operatorname{span}\{w_1,w_2\}\text{ 于 }L^2(Q).
\]
这一步不能直接使用共振处的普通 Dirichlet 逆。先光滑提升数据，提升函数经 \(-\Delta-k^2\) 作用后由正交条件落在本征空间的正交补，减去该补空间上的 Dirichlet 逆像，再减去本征空间投影。由此定义
\[
 Tx=\partial_{\nu_O}v_x|_{\partial O}.
\]
对外壁给 \(y\)、内壁给零，类似定义外壁法向响应 \(S y\)。由 Green 公式 \(S\) 在相容数据配对下对称。

当 \(p\in D\) 时，\(P_pw_j\) 与两项单独提升之和只差本征模态，对相容外壁值配对无影响。故
\[
 \begin{split}
 \mathcal C_Q(p)&=\int_{\partial O}\{y_1(p)\,T x_2(p)-y_2(p)\,T x_1(p)\}\\
 &= B_{\partial O}(P_pw_1,P_pw_2)=L(p^2). \tag{1}
 \end{split}
\]
这里同壁块的两项由对称性抵消。因 \(L(1)=L(p)=0\)，\(\mathcal C_Q\) 可在 \(D\) 模掉常数后使用。

**反驳检查。** \(T\) 的定义确实需要内壁、夹层和全部本征模态。可是把它压缩到上述成对数据后，所得数值就是一个单壁通量。将等式两边作为两份独立矛盾证据会重复计数。[真实单壁对照](round-two-control.md)说明，只要完全消去内壁、仅保留右端和外侧通量，结论可以被任意光滑单壁仿造。

## 3　跨壁项与角向方差

由[偶阶通量](round-two-moments.md)对平方极化可得
\[
 \frac{\delta}{k} L(p)=\int_{S^2}p|A|^2-\Im(Cp(\bar z)).             \tag{2}
\]
具体地，把 \(p\) 在球面及复二次曲面上齐次化到偶数阶，算子移项后先得 \(L(p^2)\) 的公式，再对 \(p\) 和常数 1 极化。令
\[
 \mu(p)=t^{-1}\int p|A|^2,\qquad a=\Re p(\bar z),\quad b=\Im p(\bar z).
\]
当 \(p\in D\)，式 (2) 成为 \(t\mu=ta+ub\)。将它代入 \(L(p^2)\) 即得
\[
 \boxed{\frac{\delta}{k}\mathcal C_Q(p)
 =\int_{S^2}(p-\mu)^2|A|^2
  +\frac{|C|^2}{t}\,[\Im p(\bar z)]^2 .}                      \tag{3}
\]
前一项在非常数多项式上严格正，因为 \(A\) 在某个开片非零。因此**跨壁项严格正（取定向后）对两类谱都成立**。目标是第二项在某个方向上严格正。单纯的非零能量传递还不能说明 \(\mathcal J\not\equiv0\)。

## 4　有界性的精确分界

取偶数 \(N\ge2\)，令 \(D_N\) 为 \(D\) 中次数不超过 \(N\) 的球面多项式，定义
\[
 b_N=\sup\{|\mathcal C_Q(p)|:p\in D_N,\ \|p\|_{L^2(S^2)}\le1\}.
\]
若 \(Y=0\)，(3) 给 \(b_N\le k\|A\|_\infty^2/|\delta|\)，所有阶一致。若 \(Y\ne0\)，设
\[
 \sigma=\operatorname{arsinh}|Y|,\quad e=X/|X|,\quad f=Y/|Y| .
\]
则 \(|X|=\cosh\sigma,\ |Y|=\sinh\sigma,\ e\perp f\)。沿大圆 \(e\cos s+f\sin s\) 限制是次数至多 \(N\) 的三角多项式。在 \(s=-i\sigma\) 处求值得
\[
 |p(\bar z)|\le(2N+1)e^{N\sigma}\|p\|_\infty .
\]
球面多项式的正交归一基平方和因旋转不变而恒定，积分后等于维数除以 \(4\pi\)。故无穷范数与 \(L^2\) 范数之比至多按 \(N\) 多项式增长。

反向取 \(((e+if)\cdot\omega)^N\) 的系数实部和虚部所得的两个实多项式 \(r_N,s_N\)。它们在实球上模至多一，在 \(\bar z\) 处分别等于 \(\cosh(N\sigma)\) 和 \(-i\sinh(N\sigma)\)。据 (2)，
\[
 \delta L(r_N)/k=O(1)-t\cosh(N\sigma),\qquad
 \delta L(s_N)/k=O(1)+u\sinh(N\sigma).
\]
充分大 \(N\) 时取 \(p_N=s_N-L(s_N)r_N/L(r_N)\)。它属于 \(D_N\)，\(L^2\) 范数一致有界，虚部评价仍为 \(-\sinh(N\sigma)\)。于是
\[
 \lim_{\substack{N\to\infty\\N\text{ 偶}}} N^{-1}\log b_N=2\sigma>0.
\]
因此在本页前提下，\(\sup b_N<\infty\) 当且仅当存在某个实方向匹配，也当且仅当第二轮的 \(\mathcal J\equiv0\)。这是谱分界。还没有得到从真实几何直接推出 \(b_N\) 无界的下界。第 4 节的试验方向只用于证明指数，\(D_N\) 和 \(b_N\) 的定义不需知道 \(z\)。

## 5　核验

[Danus 事实 c8a42caa5b624e1e](../../experiments/danus/signed-runs/round3-transfer/c8a42caa5b624e1e.md) · [独立审稿 0c481d7ccd40fcf1](../../experiments/danus/signed-runs/round3-transfer/receipt.json)。

[TwoWallFluxTransfer.lean](../../InverseScattering/TwoWallFluxTransfer.lean) 验证同壁块消去及带正通量的跨壁配对给出的单射与秩约束。[TwoWallFluxVariance.lean](../../InverseScattering/TwoWallFluxVariance.lean) 验证式 (3) 的代数配方、下界与等号条件，以及对 \(s_N\) 的校正保持虚部评价。物理拼接、相容性、通量等式和无穷阶增长没有被这些 Lean 模块验证。
