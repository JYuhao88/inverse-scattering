# 第二十八轮　任意球面多项式关系迫使壁面有解析曲线

[上轮的固定水平截线](round-twenty-seven-wall.md) · [局部形变与有限维偏置](round-twenty-eight-rigid.md) · [总报告](round-twenty-eight.md)

设三维光滑声软障碍物非空、有界、连通且外域连通。固定 \(k>0,d\in S^2\)，令 \(U=e^{ikd\cdot x}+s\) 是物理总场，\(s\) 出射，\(A\) 为其 \(e^{ikr}/r\) 系数，\(A^\#(\omega)=\overline{A(-\omega)}\)，\(g=\partial_\nu U\) 指向外域。

**结论。** 若存在球面上不同时为零函数的复多项式限制 \(p,q\)，使
\[
                        p A+q A^\#=0,
\]
则每张开壁片都有子片，可由正则实解析弧局部填满，且 \(g\) 沿这些弧实解析。前两轮要求两多项式都在固定的两个相反方位模式中，本轮允许任意次数混合。存在一张没有任何解析弧的开片即可对全部频率、实方向和次数排除这种关系。

## 1　由法导比决定的流

[独立审查](../../experiments/danus/signed-runs/round28-flow/verification.json) · [证明及事实 512fe2fddaae51a1](../../experiments/danus/signed-runs/round28-flow/512fe2fddaae51a1.md)

设 \(u,v\) 为两实 Helmholtz 解，在光滑壁上同时为零，\(\partial_\nu u\ne0\)，\(R=\partial_\nu v/\partial_\nu u\)。若实解析向量函数 \(b(X,s)\) 满足 \(b(X,R(X))\cdot\nu(X)=0\)，那么
\[
                        X'=b(X,R(X))
\]
的壁面轨道及其上的两法导对时间实解析。这个结论允许运动方向随相位改变。

按[上一轮第 3–5 节](round-twenty-seven-wall.md)把 \(R\) 调和延拓为 \(r\)，取 \(B=\nabla v-r\nabla u\)。有
\[
 (\Delta+k^2)u=0,\quad(\Delta+k^2)B=-2D^2u\,\nabla r,\quad\Delta r=0,
 \qquad u=B=0,\quad
 \partial_\nu r=-\frac{\nu\cdot\partial_\nu B}{\partial_\nu u}.
\]
边界式利用两相二阶法导的曲率项相消。取固定半盒图 \(\Phi_0=X_0(y)+te\)，其中 \(e\) 横截壁。设 \(\chi_0(y),\chi_1(t)\) 为避开侧面及顶部、中心附近为一的光滑截断。以标签速度 \(\chi_0(y)\) 乘流方程，得底面轨道 \(X_\lambda(y)\)。把**位移**沿横截方向延拓，
\[
 \Phi_\lambda=\Phi_0+\chi_1(t)(X_\lambda-X_0),\quad
 W_\lambda=(u,B,r)\circ\Phi_\lambda .
\]
小时间下底面重参数化，其他面不动，图为同一局部区域的微分同胚。以竖线表示取底面再沿 \(t\) 常值延拓，
\[
 \partial_\lambda\Phi_\lambda=\chi_0\chi_1 b(\Phi_\lambda|_0,r_\lambda|_0),
 \qquad \partial_\lambda W_\lambda=DW_\lambda(D\Phi_\lambda)^{-1}
                                    \partial_\lambda\Phi_\lambda .
\]
前一式不含空间导数，后一式只需一阶空间导数。这使得运动方向变化时没有多消耗一阶壁面正则性。

在任一小时间取除以阶乘的 Taylor 系数，\(\|\cdot\|_j=C^{j,\alpha}\) 范数，\(|\cdot|_0\) 为上确界。拉回方程残差从图和场的 \(C^{2,\alpha}\) 解析映入内部 \(C^{0,\alpha}\) 及 Neumann 边界 \(C^{1,\alpha}\)。扣除对第 \(n\) 项的线性化，残差余项范数和记为 \(E_n\)。记 \(D_n=E_n+\|\Phi_n\|_2+|W_n|_0\)。固定图的标量估计依次控制
\[
 \|u_n\|_2\le C D_n,\quad
 \|B_n\|_2\le C(D_n+\|u_n\|_2+\|r_n\|_1),\quad
 \|r_n\|_2\le C(D_n+\|u_n\|_2+\|B_n\|_2).
\]
由插值吸收 \(\|r_n\|_1\)。正阶系数在侧面与顶部附近为零，延零到固定光滑子域后即用上轮直接证明的边界估计。上述常数对小时间一致。

令 \(a(T)\) 的正阶系数是 \(\|\Phi_n\|_2+\|W_n\|_2\)，常数项零。由两条时间方程，\(n(\|\Phi_n\|_2+|W_n|_0)\) 受 \(C/(1-L a(T))\) 的第 \(n-1\) 项控制，\(E_n\) 受 \(C(La(T))^2/(1-La(T))\) 的第 \(n\) 项控制。用解析隐函数
\[
                A=C\{T+(LA)^2\}/(1-LA),\quad A(0)=0
\]
逐项控制，得一致阶乘界。Taylor 余项给解析性。法导由一阶坐标公式及比值还原。

## 2　主符号的复零点决定切向方向

[独立审查](../../experiments/danus/signed-runs/round28-poly/verification.json) · [证明及事实 2d9dfa07a22dbb1e](../../experiments/danus/signed-runs/round28-poly/2d9dfa07a22dbb1e.md)

令 \(T=\nabla/(ik)\)。将 \(\bar s\) 的入射型单层核替换成出射型，按 \(p(T),q(T)\) 合成的出射远场为零。由 Rellich 引理，原来的组合 \(p(T)U+q(T)\bar U\) 在外域等于整场，因为核差为解析的正弦核。写 \(U=e^{i\theta}(u+iv)\)，取一条实方程
\[
                   P(\partial)u+Q(\partial)v=W
\]
使 \(P,Q\) 不同时在 \(\zeta\cdot\zeta+k^2\) 的理想中，否则在 \(\zeta=ik\omega\) 上可逆换基后原始两多项式同时为零。逐次减去 Helmholtz 因子，令最高次 \(P_m,Q_m\) 在复零锥上不同时恒零。理由是按第三变量除以 \(\zeta\cdot\zeta\)，在一般的前两个变量处代入两个根，余式若在锥上消失便为零。若 \(m=0\)，非平凡实组合等于解析场且在壁上为零。取开片中最小消失阶 \(l\)，某个 \(l-1\) 阶导数在整片为零且在一点梯度非零，得解析子片及解析 Dirichlet 延拓。

对 \(m>0\) 缩小开片并作常相位旋转以保证 \(\partial_\nu u\ne0\)。\(R\) 不能在任何开片为常数，否则一实相零 Cauchy 延拓到外域与无穷远矛盾。记 \(S=P_m+R Q_m\)。

* 某点若对所有实单位切向量 \(\xi\) 都有 \(S(\xi+i\nu)\ne0\)，用[第二十六轮的解析边界定理及原书页码](round-twenty-six-sections.md)即可。具体把法向坐标换为 \(\tau=u/a\)，\(a\) 为该点的 \(\partial_\nu u\)，反解物理高度 \(h\)，以 \(f\) 为拉回的 \(v\)。在该点物理位置固定时两场变分为 \((-aH,J-aRH)\)。内主矩阵为此可逆矩阵乘 \(\zeta\cdot\zeta\)，两边界主行是 \((0,1),(-aS,Q_m)\)。行列式在上半平面有二重根，伴随矩阵先消去一个一次因子，剩下的补条件即上述非零检验。低阶项和解析右边不改变检验。
* 若整片都失败，使用零锥的射影参数
\[
                   Z(s,t)=(s^2-t^2,i(s^2+t^2),2st).
\]
二元式 \(S(Z(s,t))\) 最多对一个 \(R\) 恒零。避开该值并换射影坐标使无穷点不为根。在 \(\mathbb C(R)\) 上取无重因子部分，避开分母、首项和非零判别式的有限个例外值，解析隐函数给出全部根的有限个局部解析标号。原式与无重部分互相整除到某个幂，所以持续重根没有被遗漏。每个非零代表 \(Z_j(R)\) 的实虚部垂直、等长且都非零。取二者叉积 \(b_j(R)\)。若根与 \(\xi+i\nu\) 同射影点，其实平面包含 \(\nu\)，故 \(b_j(R)\) 切于壁。有限个闭的切向条件覆盖开片，至少一个在子片恒成立。第 1 节给出该方向的解析轨道。

因此无弧小片排除全部阶数。对固定次数上界与正下端紧频带，球面多项式限制空间有限维，单位系数对紧。利用正问题在光滑壁 \(C^1\) 扰动下的连续性即得 \(\|pA+qA^\#\|_2\) 在归一化下的一致正下界。没有宣称对次数趋于无穷仍一致。

这排除了两实壁源在任何有限阶常系数平移微分后的精确角向抵消。没有证明同测一定迫使这种抵消。真实同测仍可能处在所有有限阶都独立的分支。
