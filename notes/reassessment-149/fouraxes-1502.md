# 第 1502 轮　任一室模实二平面的一阶通量至多留下四条入射轴

[一阶切向矩](transfer-1502.md) · [压力动量](pressure-198.md) · [全位移读数](inertia-589.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**纸笔候选。** 给定固定严格夹层的任一实二平面。只使用一端的两列压力、一次切向导数以及这两列的辐射远幅的二阶矩。任取入射方向，能通过以下必要条件的无向轴至多四条。无需事先保证两条方向二次曲线无公共分支。更高重时逐二平面使用，未给出所有二平面并集的四轴上界。

## 一　消去一阶动量

沿用[一阶切向矩](transfer-1502.md)第一节的真总场与记号。有
\[
 F=2k^2\int_{S^2}(\omega-d)|a|^2,\qquad
 B=k^3\int_{S^2}(\omega\omega^t-dd^t)|a|^2 .                      \tag{1}
\]
为核查首式，把
\[
 {\cal C}(u,w)=\frac1{2i}\int_{\partial D}
                 (\bar u\partial_\nu w-w\partial_\nu\bar u)
\]
用于 \(U,W_e=(\partial_e-ikd\cdot e)U\)。由壁值，\({\cal C}(U,W_e)=i F\cdot e/2\)。又 \({\cal C}(p_d,W_e)=0\)，因出射表示将此式化为常数乘 \(W_e\) 的远幅在 d 处之值，该值为零。故 \({\cal C}(U,W_e)={\cal C}(V,W_e)\)，移到大球得 \(ik^2\int (\omega-d)\cdot e\,|a|^2\)。代入切向矩稿 (1) 得此处第二式。

取任一有序实基 \(u_1,u_2\) 及其两列壁荷的辐射远幅 \(a_1,a_2\)。下文 B 专指此基定义的切向矩。若 B 不可逆即由前稿排除。否则颠倒顺序使 B 有二正一负，由前稿换基定向的结论，纯束可行时 \(\tau>0\)。对实对称二阶矩阵 H 定义线性映射
\[
 {\cal A}(H)= k^3\int_{S^2}\omega\omega^t
                          \sum_{i,j} H_{ij}\bar a_i a_j,\qquad
 T(H)=\operatorname{tr}{\cal A}(H).
\]
两实列全不辐射则直接排除，以下至少有一列非零。此时对每个 \(H>0\) 有 \({\cal A}(H)>0\)。反足共轭与偶权保证实组合，实际上积分中 \(\bar a_i a_j\) 可直接换成其实部。以 \(L=CC^t/\tau\) 代入 (1) 并除以 \(\tau\)，得到以下必要条件
\[
       {\cal A}(L)-B=T(L)dd^t,\qquad L>0,\quad\det L=1 .            \tag{2}
\]
这里 B 已知，d、L 为未知。下面证明**仅 (2)** 就给至多四条无向轴。

## 二　两条齐次二次曲线

令 \(\mathcal W=\operatorname{im}{\cal A}+\mathbb R B\subset\operatorname{Sym}_3\)，维数至多四，含正定矩阵。正交补中取任意两独立矩阵 P,Q，用迹配对。于是
\[
                    d^t P d=d^t Q d=0.                              \tag{3}
\]
P,Q 都不定，因为与一个正定阵正交。若 P 可逆，经实线性换元及倍乘，它的射影零集为 \(xz=y^2\)，即 \((x,y,z)=(s^2,st,t^2)\)。代入 Q 得非零四次齐次式，恒零只可能 Q 与 P 成比例。若 P 不可逆，其零集为两条射影直线，各上至多二根，除非有公共直线。因此只须处理 (3) 共享整条直线的情形。

设这条线来自过原点的二维平面 E，单位法向 n。所有 \(dd^t,\ d\in E\) 张成
\(\operatorname{Sym}(E)=\{Y\in\operatorname{Sym}_3:Yn=0\}\)，维数三。P,Q 的共同正交空间 \(\mathcal W'\) 维数四，且含 \(\mathcal W\) 和 \(\operatorname{Sym}(E)\)。取 \(R={\cal A}(I)>0\)，于是
\[
 \mathcal W'=\operatorname{Sym}(E)\oplus\mathbb R R .
\]
任意 \(Y\in\mathcal W'\) 满足 \(Yn\parallel Rn\)。故 E 外的候选轴至多一条，即 \(Rn\) 所生成的轴。

若 \(\mathcal W\) 真包含于 \(\mathcal W'\)，则与 \(\operatorname{Sym}(E)\) 之交维数至多二，由 R 不在后者可见。在 E 上有一个非零二次型消去该交中所有 \(dd^t\)，故 E 上再添至多两轴。以下只考虑 \(\mathcal W=\mathcal W'\)。此时 \({\cal A}\) 单射、\(B\notin\operatorname{im}{\cal A}\)。两实辐射列必实线性独立，否则 \({\cal A}\) 秩至多一。

## 三　公共直线上的椭圆

若 E 内没有候选轴，已经得证。否则 (2) 给
\[
             n^t{\cal A}(L)n=n^t Bn=b>0 .                           \tag{4}
\]
E 外唯一可能的轴 \(Rn\) 此时已不可行。确实 \(Bn\) 非零且平行于 \(Rn\)，而在 \((Bn)^\perp\) 上 B 仍有一个负方向。因为该平面与 n 按 B 正交，且 n 的 B 值为正。与 (2) 要求 \(B|_{d^\perp}>0\) 矛盾。

左端为 \(\operatorname{tr}(G(n)L)\)，其中前稿的 \(G(n)>0\) 由两实辐射列独立给出。故 (4) 与 \(L>0,\ \det L=1\) 的交集为空、单点或非退化椭圆。将 L 变为 \(G(n)^{1/2}L G(n)^{1/2}\)，即为二阶正定对称阵的定迹、定行列式圆。

在非退化椭圆情形，对整条椭圆令 \(Y={\cal A}(L)-B\)。由 \(Yn\parallel Rn\) 和 \(n^t Yn=0\)，可知 \(Yn=0\)。Y 落在 \(\operatorname{Sym}(E)\) 内一张不经过零的仿射平面上，因 \({\cal A}\) 单射且 B 不在其像中。Y 的迹为 \(T(L)>0\)，故 (2) 等价于 \(Y|_E\) 的行列式为零。这个二次式限制到椭圆上至多四根，除非恒零，直接以正弦、余弦参数化可见。

若恒零，则 \(Y/\operatorname{tr}Y=dd^t\) 给出从椭圆到 E 内无向轴圆的连续单射。同向的两 Y 相互成比例，而不经过零的仿射平面与每根径向射线至多交一次，故确实单射。圆到圆的连续单射必满射，因为若遗漏一点就把圆嵌入实直线。此时 E 内所有 d 都要求 \(B|_{d^\perp}>0\)。取 B 的负方向 v 再在 E 中取非零 \(d\perp v\) 即矛盾。因此恒零退化不可能。证毕。

**边界。** 上界针对未用完整 Cauchy 匹配的一阶读数，不主张有四条真实同测轴，也没有声称四最优。即使只余一条轴仍需处理沿轴的两种单束和完整物理性。
