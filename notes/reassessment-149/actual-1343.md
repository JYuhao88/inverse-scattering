# 第 1343 轮　两种旋量标架的整列读数和公开壁的曲率检验

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1341 逐矩流](transfer-1341.md) · [1342 两端投影的限制](kerr-1342.md) · [642 任意参考体的远球界](scale-642.md)

## 一　只在一张辅助球上读取第一件

取任意原题真件 I，平移后 \(\bar I\subset B_R\)。写
\[
        P=e^{ikd\cdot x},\quad U=P+V,\quad r=|x|,\quad n=x/r,\qquad
        \Pi_w=1_3-ww^t\quad (|w|=1).
\]
U 是 I 的真实总场。只在 \(r\ge R\) 使用出射散射场 V。定义向量及复对称矩阵
\[
 \begin{split}
    Z&=\nabla V-iknV,\\
    H&=\nabla^2 V-ik(n\otimes\nabla V+\nabla V\otimes n)
                                      -k^2(n\otimes n)V .
 \end{split}
\]
在任一点以 n 为末轴，另两轴任取切平面正交标架。写
\[
 \begin{split}
    E_1&=|Z|^2,\\
    E_2&=|H_{33}|^2+2(|H_{13}|^2+|H_{23}|^2)
                            +|H_{11}-H_{22}|^2+4|H_{12}|^2,\\
    S_m(R)&=\frac{R^{2m}}{k^{2m}}\int_{\partial B_R}E_m\,dS,
                                  \qquad m=1,2 .                      \tag{1}
 \end{split}
\]
这两项与所取切标架无关。球上 Cauchy 数据给出这些读数，二阶径导可用方程取回。也可由完整复远幅按阶延到该球。

取另一件 O 和任一辅助闭面 \(\Sigma\)，它是 Lipschitz 正径向图，外法向 \(\nu\) 几乎处处满足
\[
                    x\cdot\nu\ \ge\ 2R/\sqrt3 .                     \tag{2}
\]
在 \(\Sigma\) 上取任意可测部分 \(\Gamma\)，那里几乎每点都属于 O 的公开壁，法向与 \(\nu_O\) 一致。公开指可由无界公共外域逼近。特别可取
\[
 \Sigma=\partial\operatorname{conv}\big(\overline B_{2R/\sqrt3}
                                            \cup\bar O\big),
                    \qquad \Gamma=\Sigma\cap\partial O .
\]
确实支撑高度给 (2)，在接触点的支撑法向也是光滑 O 的外法向，沿它立即进入无界公共外域。此处不需要凸包的边界光滑。I 和 O 均可有任意亏格，允许两件互不包含，其他壁上可有遮挡和口袋。

在 \(\Gamma\) 上下列量都按 O 自身的光滑壁取值，特别不用凸包曲率。置
\[
 \begin{gathered}
    \gamma=n\cdot\nu,\quad \sigma^2=1-\gamma^2,\quad
    Q=3r^2/R^2-2,\quad \tau=\sigma/\gamma,\\
    \delta=1-\frac{2\tau^2}{Q-1+\sqrt{(Q-1)^2-4Q\tau^2}},\\
    h=n-d,\quad v=\Pi_\nu h,\quad w=1-n\cdot d,\qquad
    C=\Pi_n|_{\nu^\perp\times\nu^\perp},\quad
    B=D_{\rm tan}\nu_O,\\
    A=v\otimes v-w C,\qquad D=-\gamma C+i B/k .
 \end{gathered}                                                       \tag{3}
\]
最后四个矩阵均按切平面上的双线性型理解，范数用 Frobenius 范数。曲率约定是球的 B 为正。第二节将给 \(\delta\ge1/2\)。

**必要条件。** 假设该次实验同测。任意实数 \(\alpha\ge0\) 都须满足
\[
 \boxed{\quad
 \int_\Gamma \delta\gamma\,
    \min_{g\in\mathbb C}\left\{\alpha r^2|h+g\nu|^2+
                      \frac23 r^4\|A+g D\|^2\right\}dS
                    \ \le\ \alpha S_1(R)+S_2(R).\quad}              \tag{4}
\]
这是单个复数的正定最小二乘。若用物理单位，\(\alpha\) 的量纲为长度平方。两个阶数用**同一**未知压力。另有两条分离后的界
\[
 \begin{split}
    \int_\Gamma \delta\gamma\,r^2|v|^2\,dS&\le S_1(R),\\
    \frac23\int_\Gamma\delta\gamma\,r^4
            \operatorname{dist}(A,\mathbb C D)^2\,dS&\le S_2(R).
 \end{split}                                                        \tag{5}
\]
即使第一项中不可控的压力恰好消去法向误差，第二项还要求给定的真实曲率和同一束入射通过另一项比较。第四节给出只需固定参考体一次上界的全频版本。

## 二　从球到任意正向辅助壁

这里对 V 自身取 [1341 逐矩稿](transfer-1341.md) 的 \(m=1,2\) 行，不要求第一输入消去入射。逐矩式对一般 I 的 \(r\ge R\) 成立。可直接用支撑于 \(\partial I\) 的 Green 源，全部方向与立体投影南极有严格间隙。也可在一张严格内于 \(B_R\) 且包围 I 的球上重取 Green 源。设一份固定输入张量的全正行第 j 矩为 \(a_j\)，\(K_j=(2a_{j+1}\bar a_j,|a_j|^2-|a_{j+1}|^2)\)，切向量在当前标架以复数编码。该稿 (3) 给
\[
       -\frac r2\operatorname{div} K_j
                =(m+j)|a_j|^2+(j+1)|a_{j+1}|^2 .
\]
置 \(t=r^2/R^2,\ Q=3t-2,\ w_j=t^m Q^j\)，
 \(\mathcal J=\sum_{j\ge0}w_j K_j\)。在任何 \(r\ge R\) 的紧带级数及所需微分均合法。事实上源严格在半径 R 内，其立体坐标平方模小于
\((\sqrt t+\sqrt{t-1})^{-2}\)，而
\[
       3t-2\le(\sqrt t+\sqrt{t-1})^2 .
\]
由紧性有收敛余量，见该稿第三节。\(w_{-1}=0\)，在 \(-(r/2)\operatorname{div}\mathcal J\) 中 \(|a_j|^2\) 的系数是
\[
    (m+j)w_j-tw'_j+jw_{j-1}+tw'_{j-1}
       =\begin{cases}
        0,&j=0,\\
        t^m Q^{j-2}\{(m-1)Q+2(j-1)\},&j\ge1 .
       \end{cases}
\]
故散度非正。这里取 \(Q(R)=1\)，在辅助球上内端通量恰好望远镜相消成 \(|a_0|^2\)。

在外壁，(2) 保证
\[
     3t\gamma^2\ge4\ge 2\gamma^2+(1+\sigma)^2,\qquad
                       Q\ge (1+\sigma)/(1-\sigma).
\]
所以 \(Q>1\)，(3) 中的根号有意义，记 \(M=1-\delta\)，则
\(\tau^2=M(Q-1-QM)\)，\(0\le M\le(Q-1)/(2Q)\)。把
\[
    2\tau |a_j||a_{j+1}|
                 \le M|a_j|^2+(Q-1-QM)|a_{j+1}|^2
\]
按 \(Q^j\) 求和，即得 \(\mathcal J\cdot\nu\ge t^m\gamma\delta |a_0|^2\)。对 Lipschitz 环域用散度定理。

现在对所有 \(2^m\) 份正交输入求和。可在计算点才将每个输入指标改到 n 标架，因平方和酉不变。此时全正行的每个指标对应 \(L=\partial_n-ik\) 或 \(M_+=\partial_1+i\partial_2\)，求导时系数冻结，见 [1341 单壁稿](spinor-1341.md)。再把**实验整体**经一个固定反向正交变换重写，用同一证明拉回，得到 \(L\) 与 \(M_-=\partial_1-i\partial_2\) 的平方和。不需要共轭出射场，也没有换一束入射收集数据。在每点取两种平方和的平均。对一阶就是 \(E_1\)。对二阶，\(L^2V=H_{33},\ LM_\pm V=H_{13}\pm iH_{23},\ M_\pm^2V=H_{11}-H_{22}\pm2iH_{12}\)，中间项各计两次，故恰为 \(E_2\)。这给出
\[
             \int_\Sigma \delta\gamma\,\frac{r^{2m}}{k^{2m}}E_m\,dS
                             \le S_m(R),\qquad m=1,2 .               \tag{6}
\]
在整个辅助面上只用 (3) 的 \(\delta,\gamma\)，故此处无需定义其曲率。

## 三　切向二阶导与压力消去

在 \(\Gamma\) 上 \(U=0\)，且该等式在每个公开点的 O 壁小片成立。确实该点与内件严格分离，足够小的壁图外侧连通且遇无界公共外域。由 Rellich 和唯一延拓，U 在这一侧是 O 的总场。令 \(q=\partial_\nu U,\ g=q/(ikP)\)。由真零迹
\[
   \nabla U=q\nu,\qquad
   \nabla^2 U|_{\nu^\perp\times\nu^\perp}=q B .
\]
第二式由对 \(\nabla U=q\nu\) 作切向微分得到。直接代入定义可见
\[
   Z/(ikP)=h+g\nu,\qquad
   H|_{\nu^\perp\times\nu^\perp}/(k^2P)=v\otimes v+i g B/k .
\]
由于所用两种全正行看不见切平面上的标量矩阵，须额外使用方程。按三维迹有
\[
      \operatorname{tr}H=-2ik\,n\cdot Z,\qquad
      \frac{\operatorname{tr}H}{2k^2 P}=w+\gamma g .
\]
定义 \(H'=H-\frac12(\operatorname{tr}H)\Pi_n\)，则
\[
  \|H'\|^2=\tfrac32|H_{33}|^2+2(|H_{13}|^2+|H_{23}|^2)
                     +\tfrac12(|H_{11}-H_{22}|^2+4|H_{12}|^2)
                 \le \tfrac32 E_2.
\]
因此 \(H'|_{\nu^\perp\times\nu^\perp}/(k^2P)=A+gD\)。把 (6) 限制到 \(\Gamma\)，先用实际 g 再取逐点最小值，就得到 (4)(5)。在 (4) 中也可以保留一份由实测压力给出的已知 g。

## 四　曲率下界和全频尺度

在第二式只需实平面的矩阵运算。记 \(b_C=\operatorname{dist}(A,\mathbb R C)\)，\(b_B=\operatorname{dist}(A,\mathbb R B)\)，\(B=0\) 时约定 \(b_B=\|A\|\)。因 A、B、C 都为实矩阵，
\[
 \operatorname{dist}(A,\mathbb C D)^2=
      \frac{\gamma^2\|C\|^2 b_C^2+k^{-2}\|B\|^2 b_B^2}
           {\gamma^2\|C\|^2+k^{-2}\|B\|^2}
                       \ge \min(b_C^2,b_B^2).                       \tag{7}
\]
特别 \(C\) 的两个特征值是 \(1,\gamma^2\)，
\[
          b_C^2=\operatorname{dist}(v\otimes v,\mathbb R C)^2
                       \ge \frac{\gamma^4}{1+\gamma^4}|v|^4 .
\]
在任一不正好配平的开片，(7) 可以计入严格正量。例如 \(v\ne0\) 且 B 不与 A 共线时，右端严格正。若 v 为零，第一阶检验不给该点代价，第二阶精确式仍可非零。当 \(w\ne0,\ B\notin\mathbb R C\) 时，此点的 (7) 左侧严格正。不能在这种情形下把与 k 无关的最小值也当成正数。

给出把 (5) 变成全频检验的一个具体版本。固定球心及 I，设某个 \(R>0,\ M<\infty\) 满足
\[
      \bar I\subset B_{R/2},\qquad
      \int_{\partial B_{R/2}}|V|^2\,dS\le M
           \quad\text{对全部 } k>0,\ d\in S^2.                     \tag{8}
\]
这样的球与界对任意固定光滑 I 都存在，由 [642 §二三](scale-642.md) 可取球心在 I 中、\(R=4B_I\operatorname{diam}I,\ M=12\pi B_I^2(\operatorname{diam}I)^2\)。也允许以更近球面的直接上界代替，以下论证只需待测频率和方向上的 (8)。

令 \(L\ge R\) 使两闭体都严格包含在 \(B_L\)。若 \(\Gamma\) 有正面积且同测，则 \(k>\pi/L\)。确实 \(U\) 在无界公共外域的补集内、I 以外限制成一份非零 Dirichlet 模，因 \(\Gamma\) 附近有开内侧，边界零值可由可达性和 I 壁值取得。小值截断给零延拓属于 \(H^1_0(B_L)\)，Rayleigh 商为 \(k^2\)，而漏掉内体使首根比较严格。详见 [646 §二](volume-646.md)。于是有绝对常数 \(C_*\) 使
\[
 \boxed{\begin{split}
  \int_\Gamma \delta\gamma\,r^2 |v|^2\,dS
                         &\le C_* M(R+L/\pi)^2,\\
  \int_\Gamma \delta\gamma\,r^4 \min(b_C^2,b_B^2)\,dS
                         &\le C_* M(R+L/\pi)^4 .
 \end{split}}                                                        \tag{9}
\]
如另知低频排除至 \(k_0>0\)，两式中的 \(L/\pi\) 可换成 \(1/k_0\)。**用 (8) 后给出的参考体半径 \(R=4B_I a,\ a=\operatorname{diam} I,\ B_I\ge160\) 时，两式均可把 \(L/\pi\) 换成 \(2a\)，完全不读对手直径。** 事实上 \(ka\le1/2\) 时，[646 §四](volume-646.md) 在 \(r\ge4a\) 已给 \(|V|\le 9\cdot42 a/r\)，于 \(r\ge R\) 严格小于一，不可能有非空的 \(\Gamma\)。其余频率用 \(k^{-1}<2a\)。这些界可同时用于任意高亏格的两件。它们只需 \(\Gamma\) 及该处实际壁的法向和曲率，无需对手的其余片有任何正向投影。

核对常数可取性。记 \(t=kR\)，远幅球谐 l 阶投影为 \(f_l\)，\(G_l(t)=t^2|h_l^{(1)}(t)|^2\)。则
\[
       \int_{\partial B_R}|V_l|^2\,dS=G_l(t)\|f_l\|_2^2 .
\]
对 \(m=1,2\)，球上导数给
\[
 R^{2m}\int_{\partial B_R} E_m\,dS
       \le C\sum_l (1+t+l)^{2m}G_l(t)\|f_l\|_2^2.                   \tag{10}
\]
说明细节。令 \(u_l=rV_l\)，其各分量满足
\(u_l''+(k^2-l(l+1)/r^2)u_l=0\)，模平方与 \(G_l(kr)\) 成正比。由 [640](angles-640.md) 的非负展开，\(G_l\) 是 \(t^{-2}\) 的 l 次非负系数多项式。因此在 \(r=R\)
\[
   R^2|u_l'|^2\le\{t^2+l(2l+1)\}|u_l|^2
\]
由模平方二阶导及方程即得，二阶径导直接用方程。单位球角梯度的平方积分乘子为 \(l(l+1)\)，角 Hessian 平方积分乘子为 \(l(l+1)(l(l+1)-1)\)，后者由球面两次分部积分及 Ricci 张量为单位阵得到。笛卡尔 Hessian 的法法分量为 \(V_{rr}\)，法切分量为 \(r^{-1}\nabla_S(V_r-V/r)\)，切切部分为 \(r^{-2}\nabla_S^2 V+(V_r/r)g_{S^2}\)。这些式子、正交性和平方和上界给 (10)。

当 \(l\le2t\) 用 \(G_l(t)\le G_l(t/2)\)。当 \(l>2t\) 按 [642 §二](scale-642.md) 的最高次项倒推，
\[
      G_l(t)/G_l(t/2)
             \le 4^{-l}e^{2t^2/(l+1)}
             \le \exp[-(\log4-1/2)l].
\]
故 (10) 右侧至多 \(C'(1+t)^{2m}M\)。除以 \(k^{2m}\) 得 (9)。

若不取粗常数，令 \(H_l=h_l^{(1)}(t),\ \lambda=l(l+1)\)，撇号是球 Hankel 函数的自变量微分，定义
\[
 \begin{split}
   T_1(l,t)|H_l|^2&=|t(H_l'-iH_l)|^2+\lambda |H_l|^2,\\
   T_2(l,t)|H_l|^2&=|t^2(H_l''-2i H_l'-H_l)|^2
        +2\lambda|t(H_l'-iH_l)-H_l|^2+\lambda(\lambda-2)|H_l|^2 .
 \end{split}
\]
则
\[
     S_m(R)= k^{-2m}\sum_l T_m(l,t)G_l(t)\|f_l\|_2^2
          \le M k^{-2m}\sup_{l\ge0}
                     \frac{T_m(l,t)G_l(t)}{G_l(t/2)} .              \tag{11}
\]
确实 \(E_2\) 中的末两项为两倍切切无迹部分的平方，角 Hessian 的二倍平方积分乘子减去角 Laplacian 的平方积分乘子恰是 \(\lambda(\lambda-2)\)。其余项由 (10) 下方的分量公式直接得到。因此可对给定波段直接用 (11) 的上确界和 (5)(7)，也可把 (1) 的实际读数用于 (4)(5)。

## 五　适用边界

这里把两套标架的全部输入合并，内端用真实出射场的球面读数，外端还用物理纯束在壁上的二阶相容。所用径向通量仍是 [1341](transfer-1341.md) 的一类，辅助面有 (2) 的限制。并没有在两张真壁之间构造 [1342](kerr-1342.md) 排除的秩一端点核。若两件相近而无这样的公开部分，或者实际远球上的代价很大，(4) 未必能排除。远球常数依赖形状的粗尺度界不能替代一般固定对的判决，亦不把已有的[固定形状统一包围球](../audit-20261212/round-112-tilt.md)计作新结果。
