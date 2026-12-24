# 第 1508 轮　三实列外加衰减行的整波刚性与横向极限

[三实列与时间反演](three-1505.md) · [柱积分和螺旋](eigen-1506.md) · [复位移](eigen-1507.md) · [避点自相关](intensity-1504.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**纸笔候选定理，须独立逆审。** 设 \(f=(a,b):\mathbb R^3\to\mathbb R^{3+m}\) 为实向量，\(m\) 有限，\((\Delta+k^2)f=0,\ |f|=1,\ k>0\)。其中 a 取值于前三维，余下的 b 满足
\[
                         |b(x)|\le C/(1+|x|).                       \tag{1}
\]
则 b 恒零，且有实正交单位向量 \(A,E\in\mathbb R^3\) 及实单位方向 \(\alpha\)，使
\[
               a(x)=A\cos(k\alpha\cdot x)+E\sin(k\alpha\cdot x).
\]
不要求任何分量的角谱为测度。直接推论是[第 1505 轮三实列定理](three-1505.md)中两项附加条件均可删去。余下单一纯束能否对原题合法异对真命中仍无结论。

以下取 \(k=1\)。证明沿用[第 1507 轮](eigen-1507.md)的三实球值定理及复位移估计。额外工作有三步。先把复位移下的横导传播保留到远处的 \(r t\gg1\) 区域。再在这些区域作空间放大，得到一份定义于整个平面的局部保角映射，其微分具有完备提升所需的下界，因而不可能存在。最后从 \(t=O(1/r)\) 提取固定传播方向并应用避点自相关。

## 一　大奇异方向及小量

令 \(M=(df)^t df\)，用 \(s^2=\lambda_{\max}(M)\)，定义
\[
 t=(1-s^2)^{1/2},\qquad r=|p|\quad\text{在基点 p 处}.
\]
t 是余下两个奇异值的平方和开方。用 \(H_{ij}=f_{ij}+M_{ij}f\) 记球的协变 Hessian。由恒模逐次取 Laplace 有 \(|\nabla^l f|^2=1\)（对所有有序偏导求和），且
\[
  \operatorname{tr}M=1,\qquad
  |H|^2=1-\operatorname{tr}M^2=2|\wedge^2df|^2=2t^2+O(t^4).
\]
任一点 t 为零，则整个解为圆周波。确实取全部三向量 \(f\wedge f_i\wedge f_j\)，总范数为 \(|\wedge^2df|\)（取 \(i<j\)），导数受常数乘该范数控制，因 Hessian 只有 H 部分有贡献，三份一阶导相楔亦有此界。沿线传播零值得 H 恒零，M 为恒定秩一正交投影，结论由一维方程与 (1) 得到。下文可假设 \(t>0\)。

由于所有向无穷平移都有局部 \(C^\infty\) 收敛子列，且极限的 b 恒零，[三实球值定理](eigen-1507.md)给
\[
                         t(p)\longrightarrow0\quad(r\to\infty).     \tag{2}
\]
故在远球外大奇异值有统一间隙。取大奇异单位方向 u，置
\[
     A=f(p),\quad E=D_u f(p)/s,\quad
     N=\frac{A_a\times E_a}{|A_a\times E_a|},\quad
     \ell=|(df)^tN|,\quad v=(df)^tN/\ell,\quad n=u\times v .
\]
下标 a、b 为两块投影，N 视为后 m 维补零。由 (1) 及 Helmholtz 内估计，b 的任意固定阶导数为 \(O(1/r)\)。故 \(A_b,E_b=O(1/r)\)，A、E、N 为正交单位三列。对正交于这三列的实或复向量 W 有 \(|W|\le C|W_b|\)，因为 \(A_a,E_a,N\) 的基矩阵有统一有界逆。于是 \(\ell^2=t^2+O(r^{-2})\)。只在 \(rt\to\infty\) 时需要 v 和 n，此时 \(\ell/t\to1\)。

## 二　任意 \(rt\to\infty\) 序列的一阶极限

写 \(X\) 为 u 坐标，\(Y\in u^\perp\)，\(f_0=A\cos X+E\sin X\)。[第 1506 轮第二节](eigen-1506.md)的柱积分与实空间内估计照常成立，
\[
 \begin{split}
 \int_{-L}^L |f(p+X u+Y)-f_0(X)|^2\,dX&\le C L^2t^2
                   &&(L\ge1,\ |Y|\le\sqrt L),\\
 |\nabla^j(f-f_0)(p+Xu+Y)|&\le C_j t(1+|X|+|Y|^2).
 \end{split}                                                       \tag{3}
\]
第二行的 \(f_0\) 取本坐标。该推导只用
\(G=e^{-iX}(A+iE)\cdot f\) 在下半平面有界，实轴 \(1-\Re G=|f-f_0|^2/2\)，以及 \(1-s\le t^2\)，与目标维数无关。

当 \(rt\to\infty\)，(1) 给 \((f-f_0)_b/t\to0\) 于一切固定实紧集。故[第 1506 轮第三节](eigen-1506.md)的归一极限仍只有三个实分量。具体在 \(Y=yv+zn\) 下，取子列得
\[
            (f-f_0)/t\longrightarrow N(y\cos X+\sigma z\sin X),
                       \qquad \sigma=\pm1 .                         \tag{4}
\]
复核其输入。极限在 \(f_0^\perp\)，随圆周的切向分量由 Helmholtz 方程独立于 X、横向调和，柱积分给至多线性增长，原点值和横导为零故此项为零。剩余 N 分量记 q。因
\(|f-f_0|^2=2-2 f_0\cdot f\)，得 \((\Delta^2+4\partial_X^2)q^2=0\)。按上轮的复位移支集证明，q 谱限于 \(\pm e_X\)。柱积分给 \(q=(y,z)\cdot w(X)\)，\(w(0)=(1,0)\)。在横坐标零处把 \(|H|^2=2|\wedge^2df|^2\) 除以基点 \(t^2\)，得 \(|w'|^2=|w|^2\)，即 (4)。固定复位移下的收敛由 (3) 的一致多项式增长与紧频支得到。

这里有一项后续需要的微分结论。把 u、E、N 在基点附近光滑选取，在 \(rt\to\infty\) 的区域中有
\[
 \begin{split}
 |\nabla u|&=o(t),\\
 D_u N&=o(t),\qquad D_v N=-t A_a+o(t),\qquad
 D_n N=-\sigma t E_a+o(t).
 \end{split}                                                       \tag{5}
\]
确实 (4) 的首阶扰动垂直于整个圆周平面，给 \(\nabla M=o(t)\)。由大特征值间隙得第一式。再由
\(\langle D N,A\rangle=-\ell v^\flat\)、
\(\langle DN,E\rangle=-\langle N,D E\rangle\) 及
\(H(u,\cdot)=\sigma t\,n^\flat N+o(t)\) 得后两式。所有小量按序列意义一致，因为任何违反序列均可取 (4) 的子列。在满足这些小量估计的连通区域若标架连续，则符号由 \(\langle H(u,n),N\rangle/t\) 决定，不会改变。

## 三　复位移下衰减行的代价

**局部比较引理。** 存在固定 \(c_0>0,K>0\)，当 \(r\) 充分大且 \(rt>K\) 时，
\[
      \tfrac12 t(p)\le t(q)\le 2t(p)
                  \qquad (|q-p|\le c_0/t(p)).                       \tag{6}
\]
本节和下节证明该引理。所有估计均沿 \(rt\to\infty\)，此时 (2) 自动给 \(t\to0\)。

复用[第 1507 轮第二、三节](eigen-1507.md)的尺度。取 \(1\le R\le1/t\)，令
\[
 \epsilon=Rt,\quad X=R^2T,\quad Y=R Z,\quad
 B(T,Z)=e^{-iX}(f(p+Xu+Y)-f_0(X))/\epsilon,\quad Q=N\cdot B,\quad
 \mathcal L_R=2i\partial_T+\Delta_Z+R^{-2}\partial_T^2.
\]
实柱积分 (3) 给 B 及 \(B\cdot B\) 的一致缓增分布界。所有复点积均双线性。置 \(P=(A-iE)/2\)，有
\[
 \mathcal L_R B=0,\qquad P\cdot B+e^{-2iX}\bar P\cdot B
                                =-\epsilon(B\cdot B)/2.
\]
因此 \(\widehat B\) 支于 \(\tau\le-|\xi|^2/2\)，而 \(\widehat{\mathcal L_R(B\cdot B)}\) 还支于 \(\tau\le-2R^2\)。同[第 1507 轮 (7)](eigen-1507.md)，在 \((-i,0)\) 的固定小复多圆盘内连同任意固定阶导数有
\[
 B=O(1),\quad \mathcal L_R(B\cdot B)=O(e^{-cR^2}),\quad
 P\cdot B=O(\epsilon+e^{-cR^2}).                                    \tag{7}
\]

要补的是 \(B_b\) 在这个复盘的估计。不能把实空间的 \(O(1/r)\) 直接移到取虚部 \(R^2\) 的复点。令
\[
 H_b(T,Z)=e^{-iR^2T}b(p+R^2T u+R Z).
\]
与 B 同样，\(\widehat H_b\) 支于 \(\tau\le-|\xi|^2/2\)。在复盘内对相位乘 \(\chi(\tau+|\xi|^2/8)\)，其中 \(\chi=1\) 于 \((-\infty,1/2]\)，\(\chi=0\) 于 \([1,\infty)\)。所得测试函数具有统一 Schwartz 半范数，连同复盘的任意固定阶求导。故复盘上 \(H_b\) 及这些导数的模至多为
\[
    C_M\int_{\mathbb R\times\mathbb R^2}
         \frac{(1+|T|)^{-M}(1+|Z|)^{-M}}{1+|p+R^2T u+RZ|}\,dT\,dZ
             \le \frac{C\log(2+R)}{r+R^2}.                         \tag{8}
\]
最后一步的细节如下。对固定 Z，记 \(r'=|p+RZ|,\ L=R^2\)。当 \(r'\le 2L\)，在 \(|T|\le4\) 用轴向分量作下界，一维积分为 \(O(\log(2+L)/L)\)，外部直接由 \(L|T|-r'\) 估。当 \(r'>2L\)，在 \(|T|\le r'/(2L)\) 用分母至少 \(r'/2\)。中段 \(r'/(2L)<|T|\le2r'/L\) 用轴向分量，至多为 \(C(L/r')^M\log(2+r')/L\)，尾段直接用 \(L|T|/2\)。合并至多 \(C\log(2+L)/(r'+L)\)。因 \(r+L\le(r'+L)(1+|Z|)\)，取 M 充分大即得 (8)。

\(e^{-iX}(f_0)_b=P_b+e^{-2iX}\bar P_b=O(1/r)\) 亦含固定阶导数。故复盘内
\[
             B_b=O\left(\frac{\log(2+R)}{R\,rt}\right).
\]
令 W 为 B 正交到 \(\operatorname{span}(A,E,N)^\perp\) 的部分。由第一节的基比较与 (7)，
\[
 |W|\le C\big(|B_b|+1/r\big)=O(R^{-1/2})\qquad (rt\ge1,\ Rt\le1).
\]
同界适用于所需导数。于是
\[
   B\cdot B=4(P\cdot B)(\bar P\cdot B)+Q^2+W\cdot W,\qquad
   |\mathcal L_R(Q^2)|\le C(Rt+R^{-1}).
\]
由 \(\mathcal L_R Q=0\) 得
\[
  |(\partial_{Z_1}Q+i\partial_{Z_2}Q)
    (\partial_{Z_1}Q-i\partial_{Z_2}Q)|\le C(Rt+R^{-1}).
\]
相比纯三列稿，只把 \(R^{-2}\) 换成 \(R^{-1}\)。[第 1507 轮第三节](eigen-1507.md)的全纯乘积估计和 Cauchy 求导仍给某个 \(\delta>0\)，使
\[
 |\partial_T\nabla_ZQ(-i,0)|\le C\big((Rt)^\delta+R^{-\delta}\big).
\]

## 四　横导传播与两柱比较

记 \(\Pi_u=I-u\otimes u\)，
\[
 S_p(R)=\nabla_Z Q(-i,0)
           =\frac{e^{-R^2}}{t}\Pi_u\nabla(N\cdot f)(p-iR^2u).
\]
固定 p 对 \(\log R\) 微分得 \(-2i\partial_T\nabla_ZQ(-i,0)\)。从大固定 \(R_0\) 积分到 R，误差为 \(O((Rt)^\delta+R_0^{-\delta})\)。由 (4) 在固定复位移的极限，再令 \(R_0\to\infty\)，得到
\[
 |S_p(R)|\longrightarrow 1/\sqrt2
 \quad\text{当}\quad rt\to\infty,\quad R\to\infty,\quad Rt\to0 .    \tag{9}
\]

反设 (6) 不成立，取 \(rt\to\infty\) 和从 p 出发长度 \(o(1/t)\) 的线段，终点 q 第一次使 \(t(q)/t=2\) 或 \(1/2\)。整个子段均有 \(|w|t(w)\to\infty\) 一致，因 \(|q-p|=o(1/t)=o(r)\)。取 \(R=\sqrt{(1+|q-p|)/t}\)，则 \(R\to\infty,\ Rt\to0,\ |q-p|=o(R)\)。连续选择该段的大奇异方向 \(u_w\)。

[第 1507 轮第四节](eigen-1507.md)的两柱比较给
\[
             R|u_q-u|=o(1),\qquad |N_q-N|=O(Rt).                   \tag{10}
\]
第一式仅用相交柱上两份圆周波在归一化二范数均近 f，若 \(R\Pi_u u_w\to h\ne0\)，两圆周的相位差含 \(h\cdot Z\)，在同一固定小柱不可能相合。连续性排除先达到 \(R|u_w-u|=1\)。第二式需核对新增目标维数。向 N 投影得 \(N\cdot A_w,N\cdot E_w=O(Rt)\)，因不同实正余弦在柱上 Gram 矩阵一致趋于 \(I/2\)。N 在前三维，且 \((A_w)_a,(E_w)_a\) 的 Gram 矩阵一致近单位阵，故其在该平面上的投影已为 \(O(Rt)\)。连续选向给 \(N_w-N=O(Rt)\)。

在 \(q-iR^2u_q\) 用 p 的坐标，\(T=-i+o(1),\ Z=o(1),\ |e^{iX-R^2}|=1+o(1)\)。微分 \(f=f_0+Rt\,e^{iX}B\) 后投到 \(u_q^\perp\)，如[第 1507 轮 (15)](eigen-1507.md) 得
\[
                  \frac{t(q)}t |S_q(R)|=|S_p(R)|+o(1).
\]
纵项的误差用 \(R|\Pi_{u_q}u|=o(1)\)，圆周波项用 \(|N_q-N|=O(Rt)\) 及 \(N\cdot f_0'=0\)。两点都满足 (9)，与 \(t(q)/t=2\) 或 \(1/2\) 矛盾。(6) 得证。

## 五　若 \(rt\) 无界，横向极限是有完备提升的平面浸没

反设存在 \(x_j\) 使 \(r_j t(x_j)\to\infty,\ r_j=|x_j|\)。先选点，使小量在放大后的所有固定球上有统一上界。取 \(L_j=\sqrt{r_j t(x_j)}\)，从 \(x_j\) 出发，若当前点 x 的 \(L_j/t(x)\) 球内有点的 t 超过 \(2t(x)\)，就移到这样的点。因 t 有界，有限步停止。总位移至多 \(2L_j/t(x_j)=o(r_j)\)。记终点 \(p_j,\ \tau_j=t(p_j)\)。有
\[
 \tau_j\to0,\quad |p_j|\tau_j\to\infty,\qquad
             t(p_j+y/\tau_j)\le2\tau_j\quad (|y|\le L_j).           \tag{11}
\]
这里 \(\tau_j\to0\) 用 (2)。

还需要不会在某处坍缩的下界。任取固定 \(M\ge1\)，置
\(\delta_M=\min(1/4,c_0/(2M))\)。于 \(|y|\le M\) 最终有
\[
                   t(p_j+y/\tau_j)\ge\delta_M\tau_j .              \tag{12}
\]
否则连线中有 w 使 \(t(w)=\delta_M\tau_j\)。因 M 固定，\(|w|t(w)\to\infty\)，且 \(|p_j-w|\le M/\tau_j\le c_0/t(w)\)。以 w 为中心反用 (6)，得 \(\tau_j\le2\delta_M\tau_j\)，不可能。这一步只对每个固定 M 取极限，\(\delta_M\) 至少为 \(c/(1+M)\)，常数 c 与 M 无关。

在空间变量 y 上写 \(u_j(y)=u(p_j+y/\tau_j)\)、\(N_j(y)=N(p_j+y/\tau_j)\)。在每个固定球可连续定向，取相容的中心定向。由 (5)、(11)、(12)，\(\nabla_y u_j=o(1)\)，N 的缩放梯度有局部统一界。取子列有
\[
         u_j\to u_*\ \text{常向量},\qquad N_j\to N_*
                        \quad\text{局部一致},
\]
且 N 的梯度弱收敛。由 (5) 取一致符号 \(\sigma\)，对任意固定正交基 \(v_*,n_*=u_*\times v_*\) 于 \(u_*^\perp\) 内有
\[
 D_{u_*}N_j=o(1),\qquad
       D_{n_*}N_j-\sigma N_j\times D_{v_*}N_j=o(1),\qquad
 |D_{v_*}N_j|=\frac{t(p_j+y/\tau_j)}{\tau_j}+o(1) .                 \tag{13}
\]
这里先用小转动把固定基对到 \(u_j^\perp\)，再用横向等距或反等距关系在源平面旋转下的不变性。\(N\times A_a=E_a+o(1)\)，因此 (5) 足够。符号在各固定球由连通性确定，在球嵌套下相合。

极限沿 \(u_*\) 独立，且在横平面上弱满足球面 Cauchy–Riemann 方程。由局部球面共形坐标和一阶弱方程，极限光滑。下面核查梯度强收敛，以免丢失 (12)。在任意小球内，因局部一致收敛，可取同一个定向球面立体投影图 \(\psi\)，覆盖全部 \(N_j,N_*\) 的值，导数及逆导有固定界。令 \(U_j=\psi(N_j), U=\psi(N_*)\)，记平面正转九十度为 J。则
\[
 D_{u_*}(U_j-U)\to0,\qquad
 (D_{n_*}-\sigma J D_{v_*})(U_j-U)\to0
\]
在局部二范数成立。对紧支平面值 W 有
\[
 \int|\nabla W|^2=\int|D_{u_*}W|^2+
                  \int|(D_{n_*}-\sigma J D_{v_*})W|^2
\]
由交项分部积分即知。取截断后的 \(U_j-U\)，截断导数项由一致收敛控制，得到局部强 \(H^1\) 收敛，再经光滑逆图恢复 N 的同样结论。

于是 \(N_*\) 给出定义于整个 \(u_*^\perp\simeq\mathbb R^2\) 的光滑保角或反保角映射到 \(S^2\)。由 (12)、(13) 及强收敛，在横向半径 M 的圆盘中两奇异值均至少 \(\delta_M\)，先几乎处处成立，再由光滑性处处成立。故其逆微分范数至多 \(C(1+|y|)\)。这使每条有限长光滑路的局部逆提升由 Gronwall 完备。小测地盘径向往返提升给出覆盖映射，因球单连通而源平面连通，它必须是微分同胚，与紧性矛盾。综上
\[
                            t(x)\le C/(1+|x|).                     \tag{14}
\]

## 六　用散度和旋度恢复固定方向

在远球外连续取向 u，因大特征值有间隙且球外单连通。写
\[
       V_i=E\cdot f_i=s u_i,\qquad Z_i=f_i-V_i E,\qquad
       G_i=\partial_i E+V_i f .
\]
这里不再需要 \(\ell>0\)。有 \(\sum |Z_i|^2=t^2\)，以及 \(|G|\le Ct\)。后一式由 \(|H|\le Ct\) 得 \(\nabla M=O(t),\ \nabla u=O(t),\ \nabla s=O(t)\)，再微分 \(E=df(u)/s\)，法向部分正好是 \(-V_i f\)。又 \(G_i\perp E\)，故
\[
 \operatorname{div}V=\sum_i G_i\cdot Z_i,\qquad
           \partial_i V_j-\partial_j V_i=G_i\cdot Z_j-G_j\cdot Z_i .
\]
将 V 截断平滑延至球内，(14) 给散度及旋度均为 \(O((1+|x|)^{-2})\)。定义
\[
 W=\nabla\Delta^{-1}\operatorname{div}V
       -\operatorname{curl}\Delta^{-1}\operatorname{curl}V ,
\]
仅用一阶导数核作卷积。绝对值由
\[
 C\int_{\mathbb R^3}\frac{dy}{|x-y|^2(1+|y|)^2}
                      \le \frac{C'}{1+|x|}
\]
控制，按 \(|y|<|x|/2,\ |x|/2\le |y|\le2|x|,\ |y|>2|x|\) 直接估计。分布意义 \(\Delta(V-W)=0\)，故 \(V-W=\alpha\) 为常向量，由 \(|V|=s\to1\) 得 \(|\alpha|=1\)。于是对任意 \(d\perp\alpha\)，
\[
                   |D_d f(x)|\le C|d|/(1+|x|).                     \tag{15}
\]

每个这样的导数仍为整 Helmholtz 解，球内平方积分至多线性增长，故由[第 1504 轮第三节](intensity-1504.md)的球 Bessel 展开有平方可积角密度。取两条独立横向 d，得到 f 的角分布在 \(\pm\alpha\) 以外局部平方可积。再由该稿第四节的避点自相关引理，恒模使其角谱仅支于两点。各行有界排除点导数，故 f 为两份实正余弦的线性组合。(1) 迫 b 恒零，恒模给余下两幅正交且单位。定理得证。

## 七　对固定室三实列的含义

[第 1505 轮第一节](three-1505.md)的投影产生全空间实整波 \(f=(a,b)\)，其中 \(\dim a\le3\)，不足三维可补零。其 b 为光滑角密度整波，满足 (1)。故全部原候选入射只用同一对反足频率。若复张成维数一，强度恒定迫生成行只有一个方向。若复张成维数二，两反足行都能装配，由该稿第四节的真实时间反演又给两个独立光滑角谱行，至少需要四实维，矛盾。因此三实列正混合的精确命中只可能是一份纯单束的常数倍族。没有从这里得到纯单束一定不命中，也没有处理四实维及以上的一般正混合。
