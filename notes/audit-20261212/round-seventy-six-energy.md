# 第 76 轮 两相分离与任意尺度中心的统一唯一性

本文处理同一实方向、同一正波数、同一束平面波下的全复远场。设 \(X,Y\) 是三维非空有界光滑连通开体，各自外域连通，声软边界，散射波出射。选择顺序使 \(\overline Y\not\subset\overline X\)。这一选择对任意不等的两个光滑体可行。\(D\) 是另一个满足同样几何条件的中心，可随比较体变化。无需假定 \(D\) 夹在两体之间。

**阅读提示。** 第 1 至 5 节给出静态数据的统一阈值及其证明。第 7 节直接检查两个障碍物的局部可达球，无需第三参考体或静态数据接近。第 8 节说明中心只有外滚动球时如何取得统一阈值。

## 1. 结论与适用范围

波数上界为 \(K>0\) 时，先在 \(KX,KY,KD\) 上做以下计算，将波数换成 \(k/K\)。下文在缩放后直接记 \(0<k\le1\)。对任一实体 \(Z\) 写

\[
 V_Z=1\ \text{于 }\overline Z,\qquad
 (-\Delta+1)V_Z=0\ \text{于外域},\qquad V_Z(\infty)=0,\qquad
 w_Z=1-V_Z,\quad \mu_Z=(-\Delta+1)V_Z.
\]

\(\mu_Z\) 取全空间分布，包括实体内部的体积项。设 \(E\) 为两外域交的无界分量，
\(Q=\mathbb R^3\setminus(\overline X\cup\overline E)\)。
对 \(0<\tau\le1/8\)，记

\[
 T=T(D,\tau)=\{w_D>\tau\}\ \text{的全部有界连通分量的并},\qquad
 T^r=\{x:\operatorname{dist}(x,T)<r\}.
\]

空集的增厚仍为空。以下本征值一律按重数从 \(j=1\) 排列，开集上用 \(H^1_0\) 定义 Dirichlet 形式，缺项记 \(+\infty\)，\(\rho_j(A)=(1+\lambda_j(A))^{-1}\)。

**局部静态数据结论。** 以下两种距离任选其一，均对所有平移取上确界。

\[
 \begin{split}
 \delta_1&=\max_{Z=X,Y}\ \sup_{z\in\mathbb R^3}
                  \fint_{B_1(z)}|V_Z-V_D|,\\
 \delta_2&=\max_{Z=X,Y}\ \sup_{z\in\mathbb R^3}
  \sup_{\substack{\phi\in C^\infty_c(B_1(z);\mathbb R)\\
       \|\phi\|_\infty+\|\nabla\phi\|_\infty\le1}}
        |\langle\mu_Z-\mu_D,\phi\rangle|.
 \end{split}
\]

存在绝对常数 \(0<a<1\) 以及仅依赖 \(\tau\) 的 \(b(\tau)>0\)，使得 \(\delta_1\) 或 \(\delta_2\) 不超过 \(b(\tau)\) 时，同时对所有 \(j\) 有

\[
 \rho_j(T^{a\tau^4})\ge\rho_j(Q)-2\tau .
 \tag{1}
\]

若 \(D=X\)，可把左端的增厚体换为 \(T\)，右端只损失 \(\tau\)。阈值由紧性给出，未计算数值。

**能量距离结论。** 当
\[
 e=\|(V_Y-V_X)_+\|_{H^1}+\|V_X-V_D\|_{H^1}\le c\tau^2,\qquad
 0<\tau\le\tau_0,
\]
有无需增厚的
\[
 \lambda_j(T)\le\lambda_j(Q)+C\tau\qquad(\lambda_j(Q)\le1),
 \tag{2}
\]
其中 \(c,C,\tau_0>0\) 绝对。若 \(D=X\) 仍有全部 \(j\) 的 \(\rho_j(T)\ge\rho_j(Q)-\tau\)。

**物理含义。** 由[第 74 轮的差室结论](../../experiments/danus/signed-runs/round74-work/a6247b687b954fa5.md)，真实匹配要求 \(Q\) 每一分量上都有两个线性无关的实 Dirichlet 模态，取自 \(X\) 总场的两相。公共外域中两场相同使各室边值为零，若两相在一个开室线性相关，唯一延拓会把这种关系传播到整个 \(X\) 的连通外域，与无穷远的单平面波矛盾。有限体积中的低谱维数有限，故分量数 \(M\) 有限且至少为一。每个分量的首本征值简单，从而

\[
 \lambda_{3M}(Q)\le k^2,\qquad
 \rho_{3M}(T^{a\tau^4})\ge (1+k^2)^{-1}-2\tau
\]
在式 (1) 的条件下成立，式 (2) 下则有 \(\lambda_{3M}(T)\le k^2+C\tau\)。

只要中心 \(D\) 星形，或在某坐标系中 \(\overline D\) 的每条非空竖直截线都是以高度零为中点的闭区间，所有 \(T\) 为空。取 \(\tau=1/8\) 即得**绝对的局部静态距离阈值**，对两侧形状、直径、孔洞数、曲率、相交方式和入射方向均无额外要求。后一个中心条件称为 Steiner 对称，允许实心环面等非星形体。两比较体本身可以均不具有上述结构。

验证 \(T\) 为空时，星形中心移至原点，比较 \(V_D(tx)\) 和 \(V_D(x)\)，\(t\ge1\)。前者在原外域满足 \((-\Delta+1)V_D(tx)=(1-t^2)V_D(tx)\le0\)，边界值至多为一，两者在无穷远都衰减，故 \(w_D\) 沿向外射线不减。Steiner 情形则对 \(z>\ell\ge0\) 反射为 \(2\ell-z\)。反射点在外域时原点也在外域。在此比较区域，原点势不超过反射点势，边界上或两值相同，或反射值为一。由对称性，沿竖直远离中面的方向 \(w_D\) 不减。因此每个超水平点都能沿该超水平集到无穷远。

## 2. 两个不相交次解在同一球中的平均值

对 \(0\le u,v\le1\) 属于 \(H^1_{\rm loc}(\mathbb R^3)\)，设 \(uv=0\) 几乎处处，且全空间分布意义下 \(-\Delta u,-\Delta v\le1\)。任意半径 \(0<r\le1\) 的球上有

\[
   \left(\fint_{B_r}u\right)\left(\fint_{B_r}v\right)\le C r.
   \tag{3}
\]

以下给出只用球面前三个特征值的证明。移动球心为零，记
\[
 I_u(r)=\int_{B_r}|\nabla u|^2/|x|,\qquad
 A_u(r)^2=r^{-2}\int_{\partial B_r}u^2.
\]
暂略下标。以 \(u\min(1/s,1/|x|)\) 乘以球截断测试次解，沿好半径 \(s\downarrow0\) 得几乎每个 \(r\) 上
\[
 I(r)\le r^{-1}\int_{\partial B_r}u\partial_r u+
          \tfrac12 A(r)^2+\int_{B_r}u/|x|.
 \tag{4}
\]
球截断由外逼近，权梯度移到右端后在 \(s<|x|<r\) 给出 \((A(r)^2-A(s)^2)/2\)，丢弃内端非正项。所有紧支非负 \(H^1\) 测试可由磨光逼近。以 \(u\eta^2\) 在 \(B_3\) 内测试给出 \(B_2\) 的一致能量界，取 \(1<r<2\) 的好截面代入式 (4)，得 \(I(1)\le C\)。沿每条好射线以权 \(t\) 对径向导数做 Cauchy–Schwarz，损失 \(\sqrt{\log(r/s)}\)，再积分角变量和 \(s\,ds\)，得
\[
 \int_{B_r}u/|x|\le Cr^2(A+\sqrt I).
\]

令 \(\sigma\) 为半径 \(r\) 球面上 \(u>0\) 的面积占比，\(p=1-\sigma\)。在单位球面上，常数投影所占平方范数比例至多 \(\sigma\)，常数和一次球谐联合投影至多 \(4\sigma\)，因为这四个标准正交函数的平方和为 \(4/(4\pi)\)。由特征值 \(0,2,6\) 得
\[
 \int_{\partial B_r}|\nabla_{\tan}u|^2
 \ge [2p+4(1-4\sigma)_+]A^2
 \ge [\gamma(1+\gamma)+p/20]A^2,\quad \gamma=51p/50.
\]
在 \(\sigma\ge1/8\) 时用 \(1.02+1.02^2(7/8)<1.95\)，另一段额外项至少为二。将式 (4) 乘 \(2\gamma\)，通量由球面上径向导数平方积分加 \(\gamma^2 A^2\) 控制。于是
\[
 rI'\ge 2\gamma I+(p/20)A^2-Cpr^2(A+\sqrt I)\ge 2pI-Cr^4.
\]
最后用 \(2(\gamma-p)=p/25\) 吸收。取大绝对常数 \(C_0\)，\(J=I+C_0r^4\) 满足 \(rJ'\ge2pJ\)。两个正区不交，故 \(p_u+p_v\ge1\)，积分乘积的对数导数得 \(I_u I_v\le Cr^2\)。

若 \(\theta\) 是球体中 \(u>0\) 的体积分数，\(m_u\) 是球均值，则
\[
 C I_u(r)\ge\fint_{B_r}|u-m_u|^2\ge m_u^2(1-\theta)/\theta.
\]
第一步是球上 Poincaré 不等式，第二步是 Cauchy–Schwarz。两分数之和至多一，两个比值的乘积至少一，零分数情形直接成立。故式 (3) 得证。

## 3. 由局部弱距离得到统一阈值

每个 \(w_Z\) 在全空间都满足 \(-\Delta w_Z\le1\)。事实上，在外域以非负紧支测试乘 \(\min(1,w_Z/s)\) 测试，丢弃截断导数带来的非负项，令 \(s\downarrow0\)，用零集上梯度几乎处处为零即可。这也给出任意固定大小球上与球心、几何无关的局部 \(H^1\) 界。

若 \(\delta_2\to0\) 而 \(\delta_1\) 不趋零，平移一列见证球到原点，取 \(H^1_{\rm loc}\) 弱收敛和 \(L^2_{\rm loc}\) 强收敛子列。相应势差的极限是有界函数 \(h\)，且 \((-\Delta+1)h=0\)，因为固定紧支测试可分片到有限个单位球。对温和分布作傅里叶变换得 \(h=0\)，矛盾。所以只需处理 \(\delta_1\)。

取 \(P=w_Xw_Y\)，令 \(A=P\mathbf1_{\mathbb R^3\setminus E}\)，\(B=P\mathbf1_E\)。\(P\) 连续并在 \(\partial E\) 为零，故可先取 \((P-s)_+\) 再分别限制并延零，令 \(s\downarrow0\) 得 \(A,B\) 的一致局部 \(H^1\) 界。\(A\) 紧支，\(B\) 对应无界外域。**不能直接断言 \(A,B\) 是有统一源项上界的次解**，因为乘积中有两个梯度的交叉项。

固定 \(\tau\)，取 \(r=a\tau^4\)，\(a\) 为充分小的绝对常数。断言只要 \(\delta_1\) 足够小，每个半径 \(r\) 的球上都有
\[
 \min(\fint A,\fint B)\le\tau^2/128 .
 \tag{5}
\]
否则取 \(\delta_1\to0\)，将坏球心移至原点。子列上三个 \(w\) 强局部 \(L^2\) 收敛到同一个 \(w\)，\(A,B\) 亦强收敛到 \(A_0,B_0\)，均可取几乎处处收敛，且梯度弱收敛。于是 \(A_0+B_0=w^2,\ A_0 B_0=0\)。因 \(-\Delta w\le1\)，以 \(2w\) 乘非负测试得 \(-\Delta(w^2)\le2\)。再用非负测试乘 \(\min(1,A_0/s)\)，在 \(A_0>0\) 处 \(\nabla B_0=0\) 几乎处处，故极限中单独有 \(-\Delta A_0\le2\)，同理 \(-\Delta B_0\le2\)。式 (3) 应用于两者除以二，较小平均值至多 \(C\sqrt r\)。先取 \(a\) 使此值至多 \(\tau^2/256\) 且 \(r^2/6\le\tau/16\)，与强收敛及坏球矛盾。

再减小阈值使 \(16\delta_1/r^3\le\tau^2/128\)。所有半径 \(r\) 或 \(r/2\) 的球上，\(|P-w_D^2|\) 与 \(|w_X-w_Y|\) 的平均值均不超过 \(\tau^2/128\)。若 \(w_D(x)>\tau\)，次调和函数 \(w_D+|\cdot-x|^2/6\) 给出球均值下界 \(\tau-r^2/6\)。所以半径 \(r\) 的球上 \(A,B\) 均值之和超过 \(3\tau^2/4\)。由式 (5) 和球均值对球心的连续性，较大平均值属于哪一相在每个分支上恒定。无界分支必属于 \(B\)。

写 \(G=(-\Delta_Q+1)^{-1}1\)，延零。由比较 \(0\le G\le w_X\)，且 \(-\Delta G\le1\) 在全空间成立，截断证明与 \(w_Z\) 相同。特别有
\[
 G^2\le A+|w_X-w_Y| .
\]
若 \(x\in Q\) 且 \(G(x)>2\tau\)，则 \(B_{r/2}(x)\) 上 \(G\) 的均值至少为 \(2\tau-r^2/6\)，故 \(G^2\) 均值大于 \(3\tau^2\)。其中必有 \(y\) 满足 \(w_D(y)>\tau\)，且 \(B_r(y)\) 包含前球，\(A\) 的均值至少为 \((3\tau^2-\tau^2/128)/8\)。这迫使 \(y\in T\)，从而 \(x\in T^r\)。若 \(D=X\) 且 \(G(x)>\tau\)，直接 \(w_D(x)>\tau\)，以 \(x\) 为球心同样得 \(x\in T\)。

## 4. 能量距离与从 \(Q\) 向 \(T\) 的谱转移

先记录两种距离证明共用的截断。令 \(R_U\) 为开集 \(U\) 的 Dirichlet 屏蔽预解算子，按零延拓到较大空间。写
\(S_t=\{x\in Q:G(x)>t\}\)，在 \(Q\) 内 \(G\) 光滑。任意 \(t>0\) 有
\[
 0\le(R_Q-R_{S_t})1\le t,\quad
 \|R_Q-R_{S_t}\|_{L^2(Q)\to L^2(Q)}\le t,\quad
 \rho_j(S_t)\ge\rho_j(Q)-t .
 \tag{6}
\]
比较原理给正源时的解次序。在两方程中以 \((G-R_{S_t}1-t')_+\) 测试，\(t'>t\)。该函数受 \(G\) 控制，属于 \(H^1_0(Q)\)，在 \(Q\) 内的相对支撑位于 \(\{G\ge t'\}\)。将其与紧支光滑逼近列的绝对值取较小者，再磨光，可见它属于 \(H^1_0(S_t)\)，无需 \(Q\) 边界正则。令 \(t'\downarrow t\) 得第一个上界。算子差保正，故有 \(L^\infty\) 范数界 \(t\)，再由自伴、对偶和插值得 \(L^2\) 界。最后用极小极大原理。第 3 节已证明 \(S_{2\tau}\subset T^r\)，若 \(D=X\) 则 \(S_\tau\subset T\)，代入式 (6) 即得式 (1)。

下面另证式 (2)。令 \(V\) 为所有在 \(X\cup Y\) 上几乎处处等于一的 \(H^1\) 函数中能量最小者。由截断、比较和正交投影，
\[
  V_X,V_Y\le V\le1,\qquad
  \|V-V_X\|_{H^1}\le\|(V_Y-V_X)_+\|_{H^1}.
\]
确实，右边函数在两实体上取与 \(V-V_X\) 一致的值，而后者正交于在两实体上均为零的空间。

写 \(W=1-V\)，\(H=W\mathbf1_E\)。因 \(W\le\min(w_X,w_Y)\)，它在两壁都连续取零。将 \((W-s)_+\) 分区限制再取极限可知 \(H\in H^1_{\rm loc}\)，在 \(\partial E\) 有局部零 Dirichlet 迹。在有界公共外域分量之并上，\(W\) 等于该开集的屏蔽扭转函数，故不超过 \(G\)。于是
\[
  0\le w_X-G-H\le V-V_X,\qquad
  \|w_D-G-H\|_{L^6}\le C e.
\]
这回 \(G,H\) 各自在全空间满足 \(-\Delta u\le1\)，且 \(GH=0\)。取 \(r=a_0\tau^2\)，使式 (3) 保证两个平均值中较小者至多 \(\tau/16\)，并令 \(r^2/6\le\tau/16\)。在 \(w_D>\tau\) 处，利用
\(\fint_{B_r}|w_D-G-H|\le C r^{-1/2} e\le\tau/16\)
得两均值之和至少为 \(7\tau/8\)。由同样的连通分量论证，无界分支由 \(H\) 占优，因此 \(G\le\tau/4\) 在其内部与 \(Q\) 的交中处处成立。若 \(D=X\)，同样有 \(S_\tau\subset T\)。

一般取 \(S=S_{2\tau}\)。对 \(\lambda_j(Q)\le1\)，式 (6) 给出 \(\lambda_j(S)\le \lambda_j(Q)+C\tau\le3\)，这里取充分小的绝对 \(\tau_0\)。若 \(f=\sum_{i\le j}a_i f_i\) 为 \(S\) 的前 \(j\) 个正交归一实本征函数的任一单位组合，则 \(\|f\|_\infty\le C\) 一致成立。将其提升为
\[
 F(x,t)=\sum_{i\le j}a_i\cosh(\sqrt{\lambda_i(S)}\,t) f_i(x)
\]
可见 \(F\) 调和，平方延零后在四维空间次调和，这由以 \(F\) 乘非负测试函数测试调和方程得到。单位球平均值界以及 \(\|F(\cdot,t)\|_2\le\cosh(\sqrt3 t)\) 即给所需界。

令 \(z=w_X-w_D\)，\(\phi=\min(1,(4z/\tau-2)_+)\)。在 \(S\setminus T\) 上必有 \(w_D\le\tau\)，故 \(z>\tau\)。从而 \(g=(1-\phi)f\in H^1_0(T)\)。具体地，用有一致上界的紧支光滑函数在 \(S\) 中逼近 \(f\)，通过截断、磨光可以做到。乘上 \(1-\phi\) 后各自支撑紧含于 \(T\)，因其位于 \(S\cap\{z\le3\tau/4\}\)。对含 \(\nabla\phi\) 的项用几乎处处收敛子列和控制收敛。

由 \(|\{\phi>0\}|+\|\nabla\phi\|_2^2\le C e^2/\tau^2\)，有
\[
 \begin{split}
 \|g\|_2^2&\ge1-Ce^2/\tau^2,\\
 \|\nabla g\|_2^2&=\langle-\Delta_S f,(1-\phi)^2f\rangle+
                    \int f^2|\nabla\phi|^2
               \le\lambda_j(S)+Ce^2/\tau^2 .
 \end{split}
\]
这是在整个试探子空间上的单射，且 \(e\le c\tau^2\)，故由极小极大原理得式 (2)。

## 5. 两种距离的区别与实际边界

[第 73 轮凸中心结果](../../experiments/danus/signed-runs/round73-uniform/proposal.json)使用实体内部积分与单边能量价格。本轮给出星形和 Steiner 对称中心的统一阈值，并对一般中心指出低谱必须转入的具体区域。式 (1) 允许不同位置的小误差累积，式 (2) 则可去掉目标区域增厚。两套量不作逐项优劣比较。式 (1) 的应用不需先找到窄通道或浅缝，也不假定两侧总场放大倍数有界。

以下为未另送审的距离对照。取 \(X=D=B_1\)，在北极附近给 \(Y\supset X\) 加一条长度约 \(L=n^2\)、半径约 \(s=e^{-n}\) 的细长突起，所有新增部分位于圆柱 \(\rho\le s,\,0\le z\le L\)，且 \(Y\) 包含 \(\rho\le s/4,\,2\le z\le L-2\)。可写成旋转体 \(\rho^2<F(z)\)，在 \(z\le1/2\) 取 \(F=1-z^2\)，上段用 \(1-z^2\) 与 \(s^2/4\) 的光滑最大值，最后在 \(L-1<z<L\) 光滑接到线性消失的正函数。光滑最大值可将正部用半径 \(s^2/16\) 的偶磨光核卷积，故支撑和包含关系可保持。两端 \(F\) 单根保证光滑，实体与外域连通。

势差 \(v=V_Y-V_X\ge0\)，在 \(Y\) 外与下列正上解比较，在 \(Y\) 内由新增部分的位置直接比较，
\[
 v(x)\le \frac{C}{\log(1/s)}\int_{-1}^{L+1}
         \frac{e^{-R_t}}{R_t}\,dt,\qquad
 R_t=\sqrt{\rho^2+(z-t)^2+s^2}.
\]
确实，对 \(f(R)=e^{-R}/R\)，该积分核的 \((-\Delta+1)\) 等于
\(s^2R^{-2}(f''-f'/R)\ge0\)，在新增圆柱上取 \(s\le t-z\le1\) 即给积分下界 \(c\log(1/s)\)。任意单位球上的积分由 Fubini 给出上界 \(C/\log(1/s)\)，其中邻近的 \(t\) 用三维 \(1/|x|\) 局部可积，远处用指数衰减。因此 \(\delta_1\to0\)。

反过来，在 \(2\le z\le L-2\) 的每条径线有 \(v(s/4,z)\ge1/2\)。把它与半径 \(1\) 至 \(2\) 的函数值比较，以权 \(\rho\) 对径向导数使用 Cauchy–Schwarz 并平均末端半径，得
\[
 1/4\le C\log(8/s)\int_{s/4}^2(v^2+|\partial_\rho v|^2)\rho\,d\rho .
\]
积分方位角和 \(z\) 得 \(\|v\|_{H^1}^2\ge c L/\log(8/s)\to\infty\)。这个例子说明局部距离可在全局能量发散、几何距离无界时触发。它不是远场相等的反例。

在一般中心具有大体积有界超水平分支时，式 (1) 与式 (2) 并未排除这些分支容纳所需的室谱。在没有静态接近条件时，本轮也未证明严格证书对每对障碍物成立。

## 6. 证据

本篇四份原生 Danus 审稿均获接收。它们属于独立 AI 文字审核，未作 Lean 内核验证。第 5 节的长突起对照及第 8 节的合用推论没有单独送审。

| 内容 | 事实 | 审核回执 |
|---|---|---|
| 球均值乘积及连通分相 | [ff6177d2cfb8adb9](../../experiments/danus/signed-runs/round76-energy/ff6177d2cfb8adb9.md) | [9ce883f131afbad5](../../experiments/danus/signed-runs/round76-energy/receipt.json) |
| 能量距离，无增厚谱转移 | [8c8771135bcb05ca](../../experiments/danus/signed-runs/round76-energy-center/8c8771135bcb05ca.md) | [629015121ef95461](../../experiments/danus/signed-runs/round76-energy-center/receipt.json) |
| 单位球平均、源弱距离及绝对半径 | [c99ca68df3818325](../../experiments/danus/signed-runs/round76-energy-local/c99ca68df3818325.md) | [267e31963ebe7428](../../experiments/danus/signed-runs/round76-energy-local/receipt.json) |
| 双体可达球、容量与单侧外滚动球 | [2eb1fb1e94711160](../../experiments/danus/signed-runs/round76-clearance/2eb1fb1e94711160.md) | [861fb6164ec989d0](../../experiments/danus/signed-runs/round76-clearance/receipt.json) |

引文校正。第四份英文稿第 3 节提到同类调和提升时写了局部弱距离的事实号。相应的四维提升详式在本篇第 4 节和事实 8c8771135bcb05ca 中。第四份稿本身给出了提升、测试及平均值步骤，局部弱距离事实 c99ca68df3818325 用于其第 2 节的截断预解比较。归档保留原稿。

## 7. 无第三参考体的双体几何排除

本节无需任何屏蔽势接近假设。保留 \(X,Y,E,Q\) 的取法与 \(\overline Y\not\subset\overline X\)。令 \(\Omega=\mathbb R^3\setminus\overline X\)，给定 \(0<s\le1/2\)，记
\[
 U_s=\{\operatorname{dist}(x,\overline X)>s\}\ \text{的无界分量},
 \qquad W=\operatorname{int}(\Omega\setminus U_s).
\]
\(U_s\) 包含充分远处的全部点，\(W\) 有界，允许有任意多的分量。采用牛顿容量
\[
 \operatorname{cap}(K)=\frac1{4\pi}\inf_{\phi\in C_c^\infty,\ \phi\ge1\ \text{于 }K\text{ 的邻域}}
 \int_{\mathbb R^3}|\nabla\phi|^2,\qquad
 \operatorname{cap}(\overline B_t)=t .
\]

在每个 \(x\in U_s\) 上，对 \(\Sigma=\partial Y\) 或仅用 \(\Sigma=\partial E\)，检查以下两条中的任意一条，允许不同球选择不同条件：
\[
 \operatorname{cap}(\overline B_s(x)\cap\Sigma)\le s/1024,\qquad
 \mathcal H^2(B_s(x)\cap\Sigma)\le s^2/16 .
 \tag{7}
\]
若每球都通过，则
\[
  \rho_j(W)\ge\rho_j(Q)-1/8\quad(j\ge1).
 \tag{8}
\]
真实匹配从而要求
\[
 \lambda_{3M}(W)\le5/3,\qquad
 \exists x\in\overline W\quad\forall \ell>0,\qquad
 \operatorname{cap}(\overline B_\ell(x)\setminus W)\le(15/8)\ell^3.
 \tag{9}
\]
特别地，若 \(s\le1/32\)，又在 \(X\) 的每个边界点有半径 \(4s\) 的外切开球与 \(\overline X\) 不交，则式 (7) **排除所有 \(0<k\le1\)、所有实单位方向的单波匹配**。可以对任意上界 \(K\) 使用第 1 节的缩放。这里的球半径是缩放后的长度。只约束 \(U_s\) 中的球心，无需 \(X\) 内滚动球或 \(Y\) 曲率控制，也未要求 \(Y\) 包含 \(X\)。若 \(Y\) 完全在 \(X\) 之内，须先换序再检查。

### 7.1 局部壁面量控制可达球中的外域体积

写 \(B=B_s(x)\)、\(\theta=|B\cap E|/|B|\)。闭球在 \(\Omega\) 中，故其附近出现的 \(\partial E\) 都是 \(\partial Y\) 的光滑片。局部外侧半图连通，只要接触 \(E\) 就全属 \(E\)。我们证明式 (7) 任一条均给
\(\theta(1-\theta)<15/256\)。

球上有如下具体常数的 Poincaré 不等式：
\[
 \int_B|f-f_B|^2\le6s^2\int_B|\nabla f|^2,\qquad
 \fint_B\fint_B|f(z)-f(y)|\,dz\,dy\le6s\fint_B|\nabla f|.
\]
沿 \(y,z\) 间线段积分，线段长度至多 \(2s\)，插值点在固定参数 \(t\) 下的概率密度至多 \(\min(t^{-3},(1-t)^{-3})/|B|\)。该最小值在 \(0<t<1\) 上积分为三。第一式再用 Cauchy–Schwarz 以及方差等于两点平方差期望的一半。将第二式用于 \(\mathbf1_E\)，先在略小球中磨光，再用局部散度定理及半径递增，得
\[
 \theta(1-\theta)\le\frac{9}{4\pi s^2}\mathcal H^2(\partial E\cap B)
 \le 9/(64\pi)<15/256
\]
在面积条件下成立。

在容量条件下，取 \(\overline B\cap\Sigma\) 的任一可行函数 \(\phi\)，截到 \([0,1]\)。\(f=(1-\phi)\mathbf1_E\) 在球中属于 \(H^1\)，且 \(|\nabla f|\le|\nabla\phi|\)。沿球心向无穷远的射线，用 \(t^2\) 权做 Cauchy–Schwarz 再积分，得
\(\int_B\phi^2\le(s^2/2)\int_{\mathbb R^3}|\nabla\phi|^2\)。
用 \(f_B\) 逼近 \(\mathbf1_E\) 并应用平方差估计，得
\[
 |B|\theta(1-\theta)
 \le 13s^2\int_{\mathbb R^3}|\nabla\phi|^2,\qquad
 \theta(1-\theta)\le39\,\operatorname{cap}(\overline B\cap\Sigma)/s
 \le39/1024<15/256 .
\]

故每个球的 \(\theta\) 都小于 \(1/16\) 或大于 \(15/16\)。它随球心连续，在充分远处为一，因此在整个 \(U_s\) 均大于 \(15/16\)。取 \(G=R_Q1\)，在 \(Q\) 外作零延拓。对任意 \(x\in U_s\cap Q\)，
\[
 G(x)\le\fint_{B_s(x)}G+s^2/6
 \le1-\theta+s^2/6<1/8 .
\]
开集 \(S_{1/8}\) 从而包含于 \(W\)。式 (6) 立即给出式 (8)，再用 \(1/(1+k^2)-1/8\ge3/8\) 即得式 (9) 的谱约束。

### 7.2 共同球心与所有半径的容量限制

对任意非空有界开集 \(W\)，写 \(\lambda=\lambda_1(W)\)，则总存在同一个 \(x\in\overline W\) 满足
\[
 \operatorname{cap}(\overline B_\ell(x)\setminus W)
 \le \tfrac98\lambda\ell^3\qquad(\ell>0).
 \tag{10}
\]
取非负第一本征函数 \(u\) 延零，归一化 \(\sup u=1\)。有界性由第 4 节的四维调和提升及平均值界给出，且通过第 3 节同样的截断测试有全域 \(-\Delta u\le\lambda u\)。

取内点 \(z\in W\)，给定 \(\ell>0\)，置 \(R=3\ell/2\)，\(K_0=\overline B_\ell(z)\setminus W\)。在 \(B_R(z)\) 上，
\[
 h=1-u+\lambda(R^2-|\cdot-z|^2)/6
\]
非负且超调和。令 \(P\) 为 \(K_0\) 在该球内的相对容量势。下述比较不需 \(W\) 边界正则性。将球中紧支且在 \(K_0\) 邻域至少为一的光滑函数集取 \(H^1_0(B_R)\) 闭包，最小化梯度能量，得到 \(P\)。由向上变分及远离 \(K_0\) 处的任意变分，\(\nu=-\Delta P\) 是支于 \(K_0\) 的正测度，\(P\ge0\)。以在 \(K_0\) 邻域恒一的紧支光滑函数为竞争者得
\[
 \nu(K_0)\ge\int_{B_R}|\nabla P|^2\ge 4\pi\operatorname{cap}(K_0).
\]
\(\min(P,h)\) 也是竞争者。为此，用可行光滑函数逼近 \(P\)，用支于 \(W\) 且介于零和一之间的光滑函数逼近 \(u\)。相应的最小值在球内紧支，在 \(K_0\) 邻域至少为一，可在保持该性质下磨光，再用截断的 \(H^1\) 连续性。由最小性，\(\int\nabla P\cdot\nabla(P-h)_+\le0\)，而用 \(h\) 的超调和性则给相反不等号，故 \(P\le h\)。

中心处 \(P\) 调和且
\[
 P(z)=\frac1{4\pi}\int_{K_0}
     \Big(\frac1{|y-z|}-\frac1R\Big)\,d\nu(y).
\]
可用在不碰 \(K_0\) 的小中心球内截成常数的径向 Green 函数测试，径向积分给该小球的球面平均值。于是
\[
 (1/\ell-1/R)\operatorname{cap}(K_0)
 \le 1-u(z)+\lambda R^2/6 .
\]
令同一列 \(z_n\) 趋近上确界，抽子列收敛到 \(x\in\overline W\)。对任意 \(\ell\) 先用略大的半径以确保球的包含关系，再将半径降到 \(\ell\)。由 \(R/\ell=3/2\) 得式 (10)。代入 \(\lambda\le5/3\) 即有式 (9)。

### 7.3 单侧外滚动球与非对称排除

若 \(X\) 每点都有半径 \(4s\) 的外切球，则对外法向 \(n\) 和 \(0<t\le4s\) 有
\(\operatorname{dist}(p+tn,\overline X)=t\)。
任一外点距实体 \(t<4s\) 时最近点唯一。否则从另一个最近点到外切球心的三角不等式取等强制该点还是 \(p\)。最近点投影在此层连续。将外域中距实体不足 \(2s\) 的点连续外推到 \(p+2s n\)，其余不动，把外域中去往无穷远的路径外推并补上端点法线段，即知所有距实体大于 \(s\) 的点均在 \(U_s\)。故 \(\overline W\) 每个点 \(x\) 距壁至多 \(s\)。取最近点 \(p\)，
\(\overline B_s(p+4s n)\subset\overline B_{6s}(x)\setminus W\)。
式 (9) 将给 \(s\le(15/8)(6s)^3\)，与 \(s\le1/32\) 矛盾。

更一般地，无需滚动球。如果每个 \(x\in\overline W\) 都有一个尺度 \(\ell>0\)，使得 \(\overline B_\ell(x)\) 中的内体或可达外区含有半径大于 \((15/8)\ell^3\) 的闭球，就由式 (9) 排除匹配。这里允许不同点用不同的尺度，也可直接下界容量而不内接球。

## 8. 参考体无对称时的统一静态阈值

本节是第 1、7 节和[同轮显式率证明](../../experiments/danus/signed-runs/round76-rate/cf088a7b71658afe.md)的书面合用推论，未单独送审。此处不假设式 (7)，也不需要 \(X\) 或 \(Y\) 有外滚动球。

给定 \(0<s\le1/40\)，令 \(U_s^D\) 为 \(\{\operatorname{dist}(\cdot,\overline D)>s\}\) 的无界分量，\(\Omega_D\) 为 \(D\) 的外域。取
\[
 \tau=s^2/16,\qquad
 W_*=\big(\Omega_D\setminus U_s^D\big)^r .
\]
任意距 \(\overline D\) 超过 \(s\) 的点，比较以该点为心的 \(s\) 球内屏蔽扭转函数，得
\[
 w_D(x)\ge 1-s/\sinh s\ge s^2/(6+s^2)>\tau.
\]
第一步用径向解 \(1-(s/\sinh s)\sinh t/t\) 的中心值。因此 \(U_s^D\) 在 \(\{w_D>\tau\}\) 的无界分支内，\(T^r\subset W_*\)。

在第 1 节阈值下可取 \(r=a\tau^4\)。若要求明确的充分尺度，依赖上述显式率事实 \(\mathtt{cf088a7b71658afe}\)，取其中的 \(r=a'\tau^2\)，并要求任一局部距离
\[
 \delta_i\le\exp[-C s^{-4}\log(2/s)],\qquad i=1\ \text{或}\ 2 .
\]
\(C\) 是绝对常数，未给数值。两取法均有 \(r<s\)。若匹配，式 (1) 的相应版本给 \(\lambda_1(W_*)\le3\)。式 (10) 迫使某 \(x\in\overline W_*\) 满足所有尺度下
\[
 \operatorname{cap}(\overline B_\ell(x)\setminus W_*)\le (27/8)\ell^3.
\]
故若每个候选位置在某尺度下都违反这个容量上界，即可排除。这里容许 \(U_s^D\) 以外的深口袋存在。

特别地，若中心 \(D\) 每个边界点有半径 \(4s\) 的外切球，由第 7.3 节的法线外推，\(\overline W_*\) 距 \(\partial D\) 至多 \(s+r<2s\)。每个候选中心 \(x\) 的最近壁点 \(p\) 给出
\(\overline B_s(p+4s n)\subset\overline B_{7s}(x)\setminus W_*\)。
这将要求 \(s\le(27/8)(7s)^3\)，与 \(s\le1/40\) 矛盾。若只给统一外滚动半径 \(R_0>0\)，取 \(s=\min(R_0/4,1/40)\) 即可。这个阈值不依赖中心直径、属、内侧厚度或两比较体的曲率。
