# 第 1327 轮　严格嵌套时两壁压力频谱的相位差与高频尾部的代价

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [415 跨壁与自动项](shift-415.md) · [421 单壁自作用](self-421.md) · [589 全位移](inertia-589.md) · [1322 补零核](displace-1322.md) · [1323 刚体运动](motions-1323.md)

固定同一波数 k、入射方向 d、真实严格嵌套对 \(I\Subset O\)。下文 t 是壁荷的空间 Fourier 频率，原场和压力不随 t 改变。给出三个相联的约束。第一，内外压力交叉项虚部的一个正弦变换，在净距以内有完全指定的剖面。第二，任意删去一段低频后，剩余交叉项仍有严格正的定量下界。第三，将它与室场梯度能量配对，得到两壁共同满足的矩阵不等式，允许逐频率、逐方向对两壁荷作实仿射组合。未假设压力无零、曲率符号或存在同测变形。

## 一　记号与结论

入射 \(P=e^{ikd\cdot x}\)，\(k>0,\ |d|=1\)。设两件有同一完整复远幅 A，采用 \(e^{ikr}/r\) 的约定，球面面积记为 \(d\omega\)。令 w 为内件总场限制到 \(O\setminus\bar I\) 后向两侧补零。记
\[
 \delta=\operatorname{dist}(\partial I,\partial O),\qquad
 D=\max_{x\in\partial I,\ y\in\partial O}|x-y|,\qquad 0<\delta<D.
\]
两壁荷 \(\rho_j=q_j\,dS_{\partial j}\)，\(j=I,O\)，取实体外法向，\(q_j\) 是相应真实总场的外法导，也是 w 从室内取的同向导数。设
\[
 Q_j(\xi)=\widehat{\rho_j}(\xi),\quad
 \widehat f(\xi)=\int e^{-i\xi\cdot x}f(x)\,dx,\qquad
 {\bf J}=k^2\int_{S^2}(d-\omega)|A(\omega)|^2\,d\omega .
\]
有 \(d\cdot{\bf J}>0\)，否则由连续性、Rellich 及外域连通性，入射本身须在真壁为零。

对任意实向量 e，设
\[
 B_e(t)=\frac{t^2}{(2\pi)^3}\int_{S^2}(e\cdot\omega)
  \frac{\Im\{\overline{Q_I(t\omega)}Q_O(t\omega)\}}{t^2-k^2}\,d\omega,
 \qquad H_e(s)=\int_0^\infty B_e(t)\sin(st)\,dt .                      \tag{1}
\]
分母在 \(t=k\) 处可消。则 \(B_e\in L^1(0,\infty)\)，并有
\[
 \boxed{\quad H_e(s)=\frac{e\cdot{\bf J}}k\sin(ks)\ (0\le s\le\delta),
 \quad H_e(s)=0\ (s\ge D),\qquad \int_0^D sH_e(s)\,ds=0 .\quad}        \tag{2}
\]
以下给出只需一维有限区间算子的常数。固定任意 \(T\ge0\)，在 \(L^2(0,D)\) 取积分算子
\[
 A_T(s,r)=\frac2\pi\int_0^T\sin(st)\sin(rt)\,dt,\qquad
 \lambda_T=\|A_T\|<1 .
\]
令
\[
 \begin{split}
 c_*&=\max\left\{\sin(\min\{k\delta,\pi/2\}),
        \frac{2|\sin(k\delta)-k\delta\cos(k\delta)|}{k^2(D^2-\delta^2)}\right\},
 \\
 c_T&=\frac{c_*}{1+\sqrt{2DT/\pi}/(1-\lambda_T)} .
 \end{split}
\]
则
\[
             \boxed{\qquad \int_T^\infty |B_e(t)|\,dt
                       \ \ge\ \frac{c_T}{k}|e\cdot{\bf J}| .\qquad}    \tag{3}
\]

进一步定义
\[
 \begin{split}
 \mathcal E(T)&=(2\pi)^{-3}\int_{|\xi|>T}|\xi|^2|\widehat w(\xi)|^2\,d\xi,\\
 m(\xi)&=\inf_{a\in\mathbb R}
                      |(1-a)Q_I(\xi)+aQ_O(\xi)|^2 ,\\
 \mathcal C(T)&=(2\pi)^{-3}\int_T^\infty\!\int_{S^2}
                         \omega\omega^{\mathsf t}m(t\omega)\,d\omega\,dt .
 \end{split}
\]
则按实对称矩阵的半正定序，
\[
 \boxed{\qquad \mathcal E(T)\mathcal C(T)
            \succeq \frac{c_T^2}{k^2}{\bf J}{\bf J}^{\mathsf t}.\qquad} \tag{4}
\]
在 \(Q_O\ne Q_I\) 处，\(m=|\Im(\overline{Q_I}Q_O)|^2/|Q_O-Q_I|^2\)。两者相等处按定义取 \(|Q_I|^2\)。故式 (4) 约束内外两荷在每个实频率处能同时留下多少正交于其差的分量。将 m 换成任一单壁的 \(|Q_j|^2\) 也成立。

## 二　频谱分解及绝对收敛

等远场给两真场在外件外域相同。记补零内件总场为 U，补零外件总场为 V，于是 \(w=U-V\)。由零迹和分部积分，
\[
 (-\Delta-k^2)w=\rho_O-\rho_I,\qquad
 Q_O-Q_I=(|\xi|^2-k^2)\widehat w,\qquad
 \mathcal E(0)=\|\nabla w\|_2^2=k^2\|w\|_2^2 .                       \tag{5}
\]
因此 (1) 的分式在所有实频率处可用
\[
  \Im(\overline{Q_I}\widehat w)
     =\Im(\overline{Q_O}\widehat w)
     =\Im\!\left(\overline{(1-a)Q_I+aQ_O}\,\widehat w\right)
                  \quad(a\in\mathbb R)                                \tag{6}
\]
代替。式 (5) 的差荷关系对一般夹层模自动成立，尚未用入射相位。

设 \(\mathcal C_j(T)\) 为把 m 换成 \(|Q_j|^2\) 的矩阵。令 \(n_{xy}=(x-y)/|x-y|\)。有
\[
 e^{\mathsf t}\mathcal C_j(0)e
  =\iint_{\partial j\times\partial j}
    \frac{|e|^2-(e\cdot n_{xy})^2}{8\pi|x-y|}
                     \,d\bar\rho_j(x)\,d\rho_j(y).                    \tag{7}
\]
确实先在 t 积分中乘 \(e^{-\epsilon t}\)，球面偶性把指数换成余弦。令 \(r=|x-y|\)，\(v=\omega\cdot n_{xy}\)，t 积分给 \(\epsilon/(\epsilon^2+r^2v^2)\)。按 \(d\omega=dv\,d\varphi\) 积分，其总量至多 \(C/r\)，沿 v 弱趋于 \((\pi/r)\delta_0\)。赤道上 \((e\cdot\omega)^2\) 的方位积分为 \(\pi(|e|^2-(e\cdot n_{xy})^2)\)。光滑壁及有界压力使 \(1/r\) 对两份变差乘积可积，故支配收敛给出右端，左端用单调收敛。特别是 \(\operatorname{tr}\mathcal C_j(0)\) 为核 \(1/(4\pi r)\) 的 Coulomb 能量。

由 (6) 先对 a 逐点取下确界，再在 \(dt\,d\omega\) 上用 Cauchy–Schwarz，
\[
   \int_T^\infty |B_e(t)|\,dt\le
       \sqrt{\mathcal E(T)}\sqrt{e^{\mathsf t}\mathcal C(T)e},\qquad
             0\preceq\mathcal C(T)\preceq\mathcal C_j(T).              \tag{8}
\]
这既给出绝对收敛，也说明 (3) 蕴含 (4)。

## 三　由净距内的读数得到 (2)

对平移 h 定义
\[
 M(h)=\int w(x+h)\,d\bar\rho_I(x),\qquad
 K(h)=\frac{M(h)-\overline{M(-h)}}{2i}.
\]
K 连续且支在 \(\bar B_D\)，因为 w 支在 \(\bar O\)，任一 \(x\in\partial I\) 到 \(\bar O\) 的最大距离在外壁达到。按上述 Fourier 约定，
\[
                      \widehat K=\Im(\overline{Q_I}\widehat w).
\]
若 \(|h|<\delta\)，则内壁两种平移都在 O 中，可在 M 内将 w 换成 U。于是 [1322 §一](displace-1322.md) 的公式在此给
\[
        K(h)=k\int_{S^2}|A(\omega)|^2
                      (e^{ikd\cdot h}-e^{ik\omega\cdot h})\,d\omega. \tag{9}
\]
为核对常数，\(U=P-\Phi*\rho_I\)，其中 \(\Phi=e^{ik|x|}/(4\pi|x|)\)，\(Q_I(k\omega)=-4\pi A(\omega)\)。在 K 的双积分中交换两变量，实核恰好消掉。用
\(\Im\Phi(h)=k(16\pi^2)^{-1}\int_{S^2} e^{ik\omega\cdot h}d\omega\)
得到 (9) 中的负项。平面波给常数乘 \(e^{ikd\cdot h}\)，由 \(K(0)=0\) 固定该常数。此步使用了纯束。

写 \(D_e=-i e\cdot\nabla_h\)。由 (9)，\(D_eK(0)=e\cdot{\bf J}\)。对 s 正且小于 \(\delta\)，或大于 D，有
\[
                   H_e(s)=\frac{s}{4\pi}
                               \int_{S^2}(D_eK)(s\omega)\,d\omega .   \tag{10}
\]
验证时以光滑紧支非负单位积分的径向核在 h 中磨光 K。先对磨光函数作 Fourier 反演，使用球均值
\((4\pi)^{-1}\int_{S^2} e^{is\omega\cdot\xi}d\omega
   =\sin(s|\xi|)/(s|\xi|)\)。
导数乘子为 \(e\cdot\xi\)，故右边恰为 (1) 的正弦积分再乘入磨光核的径向 Fourier 因子。令磨光半径趋零，左边用 (8) 支配收敛，右边在所述球面邻域的 K 已光滑。式 (9) 中每个频率的模都为 k，故 (10) 给出 (2) 前两式，端点用连续性。没有在中间球面上要求经典导数迹。

最后 \(B_e\) 按 (6) 延为 t 的奇函数，在零点为 \(O(t^3)\)。这是因为球面上一阶因子 \(e\cdot\omega\) 的平均为零，余项由紧支撑的 Fourier 变换光滑性给出。其正弦变换已知连续且紧支，故由奇延拓的一维 Fourier 反演，
\[
                B_e(t)=\frac2\pi\int_0^D H_e(s)\sin(st)\,ds .
\]
两边连续，处处成立。对 t 在零点求导即得 (2) 的末式。

## 四　删去任意低频带

由 (2)，
\[
 \|H_e\|_\infty\ge \frac{|e\cdot{\bf J}|}{k}\,c_* .
\]
最大值中的第一项是 \([0,\delta]\) 上的直接读数。第二项来自
\[
 \int_\delta^D sH_e(s)\,ds
 =-\frac{e\cdot{\bf J}}{k}\,
           \frac{\sin(k\delta)-k\delta\cos(k\delta)}{k^2}.
\]
算子 \(A_T\) 是把函数从 \((0,D)\) 补零、取酉正弦变换、在 \((0,T)\) 截断、再逆变换并限制回原区间。故它正且范数至多一。核连续，所以紧。若范数等于一，存在对应单位特征函数，其补零正弦变换在 T 之外为零，但该变换为整函数，因而恒零，矛盾。此证明包括任意有限的 T，\(T=0\) 时算子为零。

由反演式，在 \([0,D]\) 有
\[
 H_e-A_T H_e=\int_T^\infty B_e(t)\sin(st)\,dt=:h_T(s),\qquad
 \|H_e\|_{2,(0,D)}\le\frac{\sqrt D}{1-\lambda_T}\|h_T\|_{\infty,(0,D)} .
\]
再用正弦变换的酉性及 Cauchy–Schwarz，
\(\|A_T H_e\|_\infty\le\sqrt{2T/\pi}\|H_e\|_{2,(0,D)}\)。
代回 \(H_e=h_T+A_T H_e\) 即得 (3)，再用 (8) 得 (4)。

**适用范围。** 例如取 \(e=d\)，式 (3) 对任意有限 T 都右端严格正。仅知道两荷在物理球面上的 Fourier 值一致，不能据此忽略高空间频率处的相位差。若一对指定夹层模压力在某个有限 T 后违反 (3) 或 (4)，就不能匹配所给纯束。式 (7) 在 T 为零时只需单壁弱奇核积分，正 T 时再扣除有限频段。若只求单壁上界，也可始终用 \(\mathcal C_j(0)\)。不声称 \(c_T\) 在 \(T\to\infty\) 时有统一正下界，亦未证明任何真实候选必违反这些检验。交叉几何缺少净距内的整球恒等式 (9)，不在本稿结论内。
