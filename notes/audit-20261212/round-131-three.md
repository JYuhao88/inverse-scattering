# 第 131 轮　相容迹的单侧谱窗及只剩一维时的反向约束

[第 130 轮余差稿 §5](round-130-moments.md) · [微球稿 §§8–9](round-130-window.md) · [球 Hankel 估计](round-119-ball.md) · [内界面计数的前例](../interface-spectral-budget.md)

## 1　结论与量词

按 \(x\mapsto kx\) 缩放到波数一。令 \(I\Subset O\) 为原题严格嵌套体，\(T\) 是一个固定光滑有界域，外域连通，\(O\subseteq T\)，允许 \(T=O\)。写
\[
 \Omega=O\setminus\bar I,\qquad D=T\setminus\bar I,\qquad
 n=\#\{\lambda_j^D(\Omega)\le1\},
\]
其中上标 \(D\) 表示 Dirichlet，特征值计重，下文省略上标。设
\[
 B=A_I-A_O,\qquad H=\int_{S^2}\overline{A_O}B\,dS .
\]
前向为 \(d\)，反向为 \(-d\)。\(J_\theta^J\) 表示固定方向 \(\theta\) 的全部至 \(J\) 阶角导数及函数值。下文 \(0<s\le1\)。

**单侧谱窗。** 若 \(\lambda_{n+1}(D)\ge1+s\)，则有只依赖 \(T,s\) 的有限 \(J\)，使
\[
 B(d)=0,\qquad \Im H\le0,\qquad J_\theta^J B=0
                         \quad\Longrightarrow\quad B\equiv0.           \tag{1}
\]
同一 \(J\) 可用于所有 \(d,\theta\)。当 \(T=O\) 时，内体可以任意变，不需统一曲率、正壁距、拓扑或阈下谱隙，允许从下方趋近一的重谱。同样适用于两件都变而满足上面容器计数的情形。第 130 轮余差稿 §5 用紧的两壁族和两侧谱隙。

**球容器。** 若 \(T=B_R(0)\)，可取
\[
 J=\left\lceil C(1+R+R^2/s)\right\rceil .                            \tag{2}
\]
若再有 \(I\subset B_{(1-\delta)R}\)，\(0<\delta\le1/2\)，也可取
\[
 J=\left\lceil C\left[1+R+\delta^{-1}
       \log\!\left(2+\frac{R^{-2}\delta^{-4}+R^2}{s}\right)\right]\right\rceil .
                                                                         \tag{3}
\]
\(C\) 为充分大的绝对常数。可以用全部次数小于 \(J\) 的观测球谐矩为零替代角喷射。式 (3) 要求内体离容器球有距离，未要求两真实壁之间有同样距离。

**只剩一维。** 仍取球容器，改为 \(\lambda_{n+2}(D)\ge1+s\)。设 \(L\) 为不小于 (2) 或适用时 (3) 右端的整数，并要求
\[
  B(d)=B(-d)=0,\qquad \Im H\le0,\qquad \Pi_{<L}B=0.                   \tag{4}
\]
这里用完整的低阶球谐矩，\(\Pi\) 为角投影。若 \(B\ne0\)，则某个 \(|c|=1\) 满足
\[
 \boxed{\quad
   0\le\frac{-\Im H}{\|B\|_2^2}\le \epsilon_L,\qquad
   \frac{\|B-c\overline{B(-\,\cdot\,)}\|_2}{\|B\|_2}\le\epsilon_L,
       \qquad \epsilon_L=(C_1 R/L)^{2L} .\quad}                       \tag{5}
\]
常数 \(C\) 可取得大于 \(2C_1\)。因此沿 \(L\to\infty\) 的这类列，归一化余差能量的任何弱极限必须对反足映射不变，若它不对称，就必须再有一维容器低谱。这个结论另有 (4) 和谱计数假设，与[任意方向分布](round-130-moments.md)的构造不冲突。

## 2　把低谱先从夹层搬到容器

令 \(g\) 为 \(\partial O\) 上任意复 \(H^{1/2}\) 迹，双线性正交于 \(\Omega\) 在特征值 \(1\) 的全部外壁本征法导。内壳取零内壁、外壁值 \(g\) 的任一解，在 \(O\) 外接迹 \(g\) 的纯出射解，所得 \(V\) 在 \(I\) 内补零，记 \(f=V|_{\partial T}\)。外解的远幅亦记为 \(B\)。所有法向取各实体或容器向外，\(D_T^+\) 表示 \(T\) 外纯出射 DtN。定义
\[
 q_T(V)=\int_D(|\nabla V|^2-|V|^2)
                   -\Re\langle\bar f,D_T^+ f\rangle.
\]
这里括号双线性。分部积分得
\[
 q_T(V)=\Re\langle\bar g,(L_i-L_e)g\rangle,                            \tag{6}
\]
\(L_i,L_e\) 在 \(\partial O\) 上，内解取正交代表不影响右边。也可直接在 \(T\) 中对 \(\tilde U_I-\tilde U_O\) 用分布 Green 公式，波浪号为零延拓。两实体源中只有 \(\partial O\) 的 \(Q=\partial_{\nu_O}U_O\) 配对保留。故物理 \(V=\tilde U_I-\tilde U_O\) 满足
\[
 \begin{split}
 \int_D((\nabla V)^2-V^2)-\langle f,D_T^+ f\rangle
      &=\langle g,Q\rangle=4\pi B(-d),\\
 q_T(V)&=\Re\big(4\pi\overline{B(d)}+2i\bar H\big).                  \tag{7}
 \end{split}
\]
这也适用于容器和外壁部分接触，因为截断球面可先放在两者外，再扣除纯出射外环。时间反演系数按[上轮 (3)](round-130-moments.md)取 \(1/(2\pi i)\)。对核 \(e^{-i\omega\cdot x}\) 的光滑密度，入射球波系数正是 \(2\pi i\) 乘该密度，故第二行在前向相等时为 \(2\Im H\)。

以 \(\Sigma\) 记夹层的前 \(n\) 个 Dirichlet 模在 \(D\) 中的零延拓。记 \(Q_D\) 为体积项的 Hermitian 型。对任意 \(e\in\Sigma\) 有
\[
 Q_D(V,e)=0,\qquad Q_D(e,e)\le0,\qquad q_T(V-e)\le q_T(V).           \tag{8}
\]
第一式只用夹层方程。实相也满足相应的体积正交。令 \(E_m\) 为 \(D\) 的前 \(m\) 个 Dirichlet 模空间，\(P_m\) 为 \(L^2(D)\) 正交投影。若 \(m\ge n,\ \lambda_{m+1}(D)\ge1+s\)，则 \(P_m|_\Sigma\) 单射，因为在投影核中 \(Q_D(e,e)\ge s\|e\|_2^2\)。当 \(m=n\)，每个 \(V\) 都可减一项 \(e\in\Sigma\) 来消去 \(P_m V\)。当 \(m=n+1\)，只有一个实条件，在两实相中总可取一单位组合来消去这一个条件。以下也会把一个由边值线性给出的提升先从 \(V\) 中减掉，再作投影。这里不需要该投影逆的一致范数。

## 3　显式剔除危险极点

令 \(h\) 为 \(D\) 中内壁为零、外壁值 \(f\) 的调和提升。对 \(m=n\) 或 \(n+1\)，先要求
\[
                       P_m(V-h)\in P_m\Sigma .                       \tag{9}
\]
由上节可减 \(e\in\Sigma\)，使 \(z=V-h-e\in H^1_0(D)\) 与 \(E_m\) 正交。取 \(D\) 的实标准正交本征基 \(\psi_j\)。展开 \(Q_D(h+z,h+z)\)，梯度交叉项为零，对 \(j>m\) 逐项配方得
\[
 \begin{split}
 q_T(V)\ &\ge -\Re\langle\bar f,D_T^+ f\rangle+\|\nabla h\|_2^2
   -\|h\|_2^2-\sum_{j>m}\frac{|(h,\psi_j)|^2}{\lambda_j(D)-1},\\
 (h,\psi_j)&=-\lambda_j(D)^{-1}\int_{\partial T} f\partial_\nu\psi_j .
                                                                        \tag{10}
 \end{split}
\]
若 \(T=O\) 且 \(m=n\)，还可对原解直接展开得到精确式。对 \(\lambda_j\ne1\) 有
\((V-h,\psi_j)=(h,\psi_j)/(\lambda_j-1)\)，在 \(\lambda_j=1\) 有 \((h,\psi_j)=0\)。于是精确式只需将 (10) 的求和改为所有 \(\lambda_j\ne1\)，并取等号。低于一的极点给非负贡献。这也说明极点趋近的方向为何重要。

调和提升满足与孔形无关的
\[
 \|h\|_{L^2(D)}^2\le C_T\|f\|_{L^2(\partial T)}^2,\qquad
                  C_{B_R}=R/3.                                      \tag{11}
\]
事实上取 \(-\Delta w=1\) 于 \(T\)、零边值的 \(w\ge0\)。在 \(D\) 中对 \(|h|^2\) 分部积分，内壁上其值和法导均零，体积余项为 \(-2\int_D w|\nabla h|^2\)，故可取 \(C_T=\max_{\partial T}|\partial_\nu w|\)。一般数据由光滑逼近。特别地
\[
 q_T(V)\ge-\Re\langle\bar f,D_T^+ f\rangle
                        -(1+1/s) C_T\|f\|_{L^2(\partial T)}^2 .        \tag{12}
\]

这已证明 (1)。否则取非零差场，将对应的 \(f_j\) 按 \(H^{1/2}(\partial T)\) 归一到一，喷射消失阶趋无穷，方向取收敛子列。\(T\) 固定，出射映射紧到每一固定阶的远幅，由固定截断球变分解的有界性及外环内点正则性即得。弱极限迹对应的远幅在极限方向全阶消失，实解析性、Rellich 和唯一延拓使弱极限为零。于是 \(f_j\) 在 \(L^2\) 强趋零。由 (12) 及 \(q_T\le0\)，外域的 \(-\Re\langle\bar f_j,D_T^+ f_j\rangle\) 上极限至多零。在固定大球内的外解弱趋零，质量趋零，大球通量趋零。外环 Green 公式迫使梯度也强趋零，与迹归一矛盾。证明只用一个固定外部解算子，内孔和外件均无需取极限。

## 4　球面截断与角喷射的代价

以下取 \(T=B_R\)，边界范数用 \(\partial B_R\) 的面积元。设 \(f_l=\Pi_l f\)，写作单位球角变量函数时其 \(L^2\) 范数要除以 \(R\)。令 \(h_l=j_l+i y_l\) 为球 Hankel 函数，与上节的提升 \(h\) 区别。实球谐基下
\[
 B_l=i^{-l-1} f_l/h_l(R),\qquad
 D_T^+|_l=h_l'(R)/h_l(R)=-b_l+i a_l,\qquad
                a_l=1/(R^2|h_l(R)|^2)>0.                             \tag{13}
\]
用[第 119 轮 §5](round-119-ball.md)的正系数展开
\(R^2|h_l(R)|^2=\sum_{j=0}^l p_j,\ p_j=c_jR^{-2j}\)，有
\[
 b_l=R^{-1}\left(1+\frac{\sum j p_j}{\sum p_j}\right),\qquad
 \frac{p_{j+1}}{p_j}
  =\frac{(2j+1)(l-j)(l+j+1)}{2(j+1)R^2}.
\]
当 \(l\ge4R,\ l\ge2\) 时，直到 \(j<l/2\) 比值至少四，故 \(b_l\ge c l/R\)。所有阶均有 \(b_l\ge1/R\)。下文 \(c,C\) 可为不同绝对常数。

若 \(L\ge C(1+R)\) 且在一个方向有 \(J_\theta^{2L} B=0\)，则
\[
               \|\Pi_{<L/2} f\|_2\le (CR/L)^{L/2}\|f\|_2 .            \tag{14}
\]
证明将 \(\|f\|_2\) 归一到一。令 \(D_l=(2l-1)!!\)，\(D_0=1\)。由 Hankel 最高倒幂和有限式从末项往回求和，
\[
 D_l R^{-l}\le R|h_l(R)|\le e^R D_l R^{-l},
 \qquad \|B_l\|_{L^2(S^2)}\le R^l/D_l\le(eR/l)^l\quad(l\ge1).
\]
过 \(\theta\) 取任一大圆，以 \(\alpha=0\) 对应 \(\theta\)，令 \(t=\tan(\alpha/2)\)。每个 \(B_l\) 沿圆为次数至多 \(l\) 的三角多项式，实轴上模至多 \(C\sqrt{l+1}\|B_l\|_2\)，这里用球谐加法公式。在复圆 \(|t|=1/2\) 上，\(e^{i\alpha}=(1+it)/(1-it)\) 的模在 \(1/3\) 与三之间，故三角和模至多 \(C(l+1)^{3/2}3^l\|B_l\|_2\)。高于 \(L\) 的尾列乘 \((1+t^2)^L\) 后在该盘内一致收敛，模至多 \((CR/L)^L\)。低至 \(L\) 阶之和乘同因子后是次数至多 \(2L\) 的多项式。它的全部系数都是高尾对应 Taylor 系数的负值，故各自模至多 \(2^{2L}(CR/L)^L\)。对全实轴有 \(|t|^j\le(1+t^2)^L\) 当 \(0\le j\le2L\)，从而 \(\|\Pi_{\le L} B\|_\infty\le(CR/L)^L\)。用 \(l<L/2\) 时 \(R|h_l(R)|\le e^R(L/R)^{L/2}\) 即得 (14)。

因此在 (14) 或直接 \(\Pi_{<L}B=0\) 时，均有
\[
                 -\Re\langle\bar f,D_T^+ f\rangle
                               \ge c(L/R)\|f\|_2^2.                   \tag{15}
\]
与 (12) 合用，\(L\ge C(1+R+R^2/s)\) 足使 \(q_T(V)\ge c(L/R)\|f\|_2^2\)。取角喷射时把阶数所需的因子二吸收入 (2)。这里 \(m=n\) 时 (9) 自动成立。

## 5　有外环时，极点损失改为对数

取 \(\bar I\subset\bar B_{(1-\delta)R}\)，将 \(f=f^{\rm lo}+f^{\rm hi}\) 按 \(l<L/2\) 和余下部分分开。假设 \(L\ge C(1+R)\)。低部取 §3 的调和提升 \(h^{\rm lo}\)，高部用
\[
 h^{\rm hi}(r,\omega)=\chi(r)\sum_{l\ge L/2}
                       \frac{j_l(r)}{j_l(R)}f_l(\omega).
\]
\(\chi\) 在 \(r\le(1-\delta)R\) 为零，在 \(r\ge(1-\delta/2)R\) 为一，头两阶导数有界于 \(C(\delta R)^{-j}\)。由[第 119 轮 §5](round-119-ball.md)的对数导数屏障，对 \(l\ge2R\) 和 \(0<r\le R\) 有
\[
       \frac l{2r}\le\frac{j_l'(r)}{j_l(r)}\le\frac l r,\qquad
             0<j_l(r)/j_l(R)\le(r/R)^{l/2}.
\]
于是对 \(h=h^{\rm lo}+h^{\rm hi}\) 有
\[
 \begin{split}
 \|h\|_{L^2(D)}^2
    &\le C R(L^{-1}+e^{-cL})\|f\|_2^2,\\
 \|(-\Delta-1)h\|_{L^2(D)}^2
    &\le C\big(R^{-3}\delta^{-4}e^{-c\delta L}+R e^{-cL}\big)\|f\|_2^2 .
                                                                         \tag{16}
 \end{split}
\]
确实低部用 (11)、(14)。高部的质量逐阶径积至多 \(R/(l+3)\) 乘边界质量。交换子只在过渡环上，每个角阶的体范数至多
\(CR^{-3/2}(\delta^{-2}+l/\delta)e^{-\delta l/4}\|f_l\|_2\)，多项式因子用一部分指数吸收。高部属于 \(H^1\)，可先对有限和证明，再用上述导数界和 \(\sum(l+1)\|f_l\|_2^2<\infty\) 取极限。

将 (9) 的提升换为本节的 \(h\)。对 \(z=V-h-e\perp E_m\)，有 \(Q_D(z,z)\ge s\|z\|_2^2\)，而 \(Q_D(h,z)=((-\Delta-1)h,z)\)。由 (8) 配方，
\[
 q_T(V)\ge-\Re\langle\bar f,D_T^+ f\rangle
                  -\|h\|_2^2-s^{-1}\|(-\Delta-1)h\|_2^2 .             \tag{17}
\]
(15)–(17) 给出 (3) 所需的 \(q_T(V)\ge c(L/R)\|f\|_2^2\)。确实将误差除以 \(L/R\)，首项至多 \(C R^2/L^2+C R^2e^{-cL}/L\)，余项至多 \(C(R^{-2}\delta^{-4}+R^2)e^{-c\delta L}/(sL)\)。只用球容器到内体间的净空，外件几何没有参与提升。

## 6　两个实相共同遇到一个额外低模

证明 (5)。取 \(m=n+1\)，用 (2) 时取 §3 的调和提升，用 (3) 时取 §5 的提升。这两个提升都是实线性的复化。对 \(\Im(e^{-i\phi}V)\) 要求 (9)，是单位相上的一个实齐次线性条件，总可选到。记
\[
 e^{-i\phi}V=x+i y,\qquad e^{-i\phi}f=X+iY.
\]
由 (4) 的矩约束，\(X,Y\) 均无 \(L\) 以下的角阶，故适用于这一相的下界为
\[
                         q_T(y)\ge \Lambda\|Y\|_2^2,\qquad
                               \Lambda=c L/R .                       \tag{18}
\]
这里对实函数 \(y\) 仍按体积项减 \(D_T^+\) 的实部定义 \(q_T\)，未把 \(y\) 当纯出射场。只给 \(y\) 一相作了投影。

置 \(a=\Im D_T^+\) 为 (13) 的正乘子，\(M=\|B\|_2^2\)，\(\sigma=\sup_{l\ge L}a_l\)。由 (7)、(4) 及 (13)，有
\[
 \begin{split}
 q_T(x)+q_T(y)&=2\Im H,\qquad
 q_T(x)-q_T(y)=-2\langle X,aY\rangle ,\\
 M&=\langle X,aX\rangle+\langle Y,aY\rangle .
 \end{split}
\]
第二式是反向双线性等式取实部，右边来自 \(i\langle X+iY,a(X+iY)\rangle\) 的实部。于是
\[
 -\Im H+\Lambda\|Y\|_2^2\le\langle X,aY\rangle
                   \le\sqrt{M\sigma}\|Y\|_2 ,
 \qquad
 -\Im H\le\frac{\sigma M}{4\Lambda},\qquad
 \langle Y,aY\rangle\le(\sigma/\Lambda)^2 M .                        \tag{19}
\]
\(\Im H\le0\) 用在最后一步。这里即便 \(Y=0\) 也无需相除。

球面实迹 \(X\) 的纯出射远幅 \(B_X\) 依 (13) 逐阶满足
\[
       \overline{B_X(-\,\cdot\,)}_l=-\frac{h_l(R)}{\overline{h_l(R)}}(B_X)_l .
\]
而 \(e^{-i\phi}B=B_X+i B_Y\)，\(\|B_Y\|_2^2=\langle Y,aY\rangle\)。由 \(D_l\) 的下界及 \(j_l(R)\le R^l/(2l+1)!!\)，
\[
 \sigma\le(eR/L)^{2L},\qquad
  \sup_{l\ge L}\left|1+\frac{h_l(R)}{\overline{h_l(R)}}\right|
    \le\sup_{l\ge L}\frac{2R^{2l+1}}{D_l(2l+1)!!}
    \le C(eR/L)^{2L}.
\]
合并 (19)，取 \(c=e^{2i\phi}\) 即得 (5)。能量归一化后的反足差总变差范数至多 \(2\epsilon_L\)，由平方差及 Cauchy 不等式直接得到。若容器球心不在原点，先平移坐标并改入射常相。球谐矩条件在新坐标检验，喷射全零与能量分布不受平移影响。

## 7　核验范围

[上轮余差稿 §5](round-130-moments.md)的时间反演常数、正交解的两侧谱隙紧性与本稿推导相容。本稿单侧判据不需要对变动的内解先取有界子列。[上轮横交稿 §§2–4](round-130-cross.md)中 (1) 给出 \(C\) 外局部单一物理解，(4)–(6) 使梯度核项在壁测度下的代价为 \(O(Mq)\)，低谱的热核界配合局部能量再给一个 \(\sqrt q\)。未见其主要估计需要额外的口袋正则性。

本稿只给真空有限检验和低谱不足时的余差限制。不能从 (1) 的结论推出两体相同，也未在一般 \(T\) 上把单相喷射升级成 (5) 的反足约束。特别是 (14) 只相对整个迹控制低阶，投影所选的单一实相可能远小于整个迹，故 §6 没有用喷射替代精确球谐消失。常数未数值化。以上为书面证明。
