# 第二轮反驳　真实单壁为什么不能给出普遍严格性

[第二轮报告](round-two.md) · [内点检验](round-two-sites.md) · [偶阶通量](round-two-moments.md) · [奇阶通量](round-two-challenge.md)

这里构造一个**满足真实出射条件的对照**。它对任意光滑声软单壁、任意频率和方向都有效。它复现了最小难例的维数、DtN 关系、所有单壁奇偶通量以及局部秩退化。它缺少第二张壁上的共同 Dirichlet 条件与全部夹层本征空间要求，不能作为原题反例。

## 1　构造

令 \(O\subset\mathbb R^3\) 为非空有界连通光滑障碍物，外域连通。取 \(k>0,\ d\in S^2\) 和真实外部总场 \(U=p_d+s,\ p_d=e^{ikd\cdot x}\)，零 Dirichlet 迹，\(s\) 出射。只在外域取 \(w_1=\Re U,\ w_2=\Im U\)，令 \(q_j=\partial_\nu w_j\)，\(\nu\) 向外流体。此时
\[
 q_1+iq_2=\partial_\nu p_d-\Lambda^+(p_d|_{\partial O}).
\]
若两密度实线性相关，对应实相位组合的 Cauchy 迹全零，补零与唯一延拓使它在外域恒零，与沿 \(rd\) 非衰减的正弦振荡矛盾。

把 \(U\) 向 \(O\) 内补零记作 \(\widetilde U\)。分布作用给
\[
 (-\Delta-k^2)\widetilde U=-(q_1+iq_2)dS,\qquad
 p_d-\widetilde U=S^+(q_1+iq_2).
\]
第二式因两边同源、外域出射，差为出射整解。令 \(F_j=S^+q_j|_O\)。于是
\[
 F_1+iF_2=p_d,\qquad
 g=F_1-iF_2=\bar p_d+h,\qquad h=2i(\Im F_1-i\Im F_2).
\]
正弦核使 \(h\) 整延拓且连同一阶导数在远区为 \(O(|x|^{-1})\)。若 \(h=0\)，两个实源出射层势均在远区实值，故两项无辐射，将使 \(s\) 远场 \(A=0\)。Rellich 与平面波的非零壁迹排除此事。

## 2　稳定空间恰为一维

两场 \(p_d,g\) 线性无关。否则整延拓后沿 \(rd\) 的两相反频率振荡能被衰减项抵消，取不同固定相位的无穷远序列即得系数全零。若 \(E=\operatorname{span}\{p_d,g\}\) 整体不变，可写
\(\partial_dg=a p_d+b g\)。同样在 \(rd\) 上比较，得到 \(a=0,\ b=-ik\)。于是 \(\partial_d h=-ik h\)，沿每条平行线模恒定，衰减使 \(h=0\)，矛盾。故
\[
 \dim E=2,\qquad E_\infty=\mathbb C p_d.
\]
换基成 \((p_d,g)\) 后点值矩阵由 \(g/p_d\) 的实虚部决定，微分秩至多二。任意零和对角组合在 \(p_d\) 的系数上为零，任何 Hermitian 微分对偶也在其上为零。

## 3　所有阶的单壁检验都能通过

令 \(B(f,g)=\int_{\partial O}(f\partial_\nu g-g\partial_\nu f)\)，取外侧迹。实齐次 \(p\) 次数为 \(n\)，实奇多项式 \(h_1\) 对应常系数实奇算子 \(P_{h_1}\) 满足 \(P_{h_1}(ik\omega)=ih_1(\omega)\)。记 \(t=\int_{S^2}|A|^2\)。有
\[
 k^{-2n-1}B(p(\partial)w_1,p(\partial)w_2)
 =\int p^2|A|^2-tp(d)^2 ,
\]
\[
 \big[B(w_i,P_{h_1}w_j)\big]_{i,j}
 =h_1(d)\left(kt I+4\pi
 \begin{pmatrix}-\Im A(-d)&\Re A(-d)\\
                 \Re A(-d)&\Im A(-d)\end{pmatrix}\right)
 -kI\int h_1|A|^2 .
\]
证明只用单壁到包围球的 Green 公式。对出射场 \(v\) 及其远场 \(V\)，球上 \(B(\bar p_d,v)=-4\pi V(d)\)，\(B(p_d,v)=-4\pi V(-d)\)，\(B(\bar s,v)=2ik\int\bar A V\)。整场两两、出射场两两的双线性通量为零。第一式由微分后虚部通量得到，零阶给 \(4\pi\Im A(d)=kt\)。同时平移包围球的通量不变，微分得到 \(B(\partial_j f,g)=-B(f,\partial_j g)\)，故奇阶矩阵对称。\(B(U,P_{h_1}U)=8\pi i h_1(d) A(-d)\) 给出对角差与非对角项，\(B(\bar U,P_{h_1}U)=2k(t h_1(d)-\int h_1|A|^2)\) 给出迹。

这里的实模态只是外场的两个相位，所有导数在外侧取。若有第二张共零壁且中间确为二重完整本征空间，光滑拼接将使这些数据变成真实双壁数据。**从外侧单独计算更多阶的守恒通量，仍然没有提供这样的跨壁条件。** 本对照并未反驳同时使用内壁位置、夹层谱及外部出射算子的论证。

[Danus 事实 669a3985142efb76](../../experiments/danus/signed-runs/round2-one-wall-control/669a3985142efb76.md) · [审稿回执 5714e99afb1da259](../../experiments/danus/signed-runs/round2-one-wall-control/receipt.json)。这份书面推导未由 Lean 验证。
