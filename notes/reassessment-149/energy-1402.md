# 第 1402 轮　由一个内点的平移读数恢复最小额外入射能量

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [全室重构](trace-1401.md) · [混合列反查](n-1401.md) · [旧的临界增长](growth-759.md)

## 一　固定两件的真实极值

令 \(k>0,\ d\in S^2,\ p_d(x)=e^{ikd\cdot x}\)。球面积总量为 \(4\pi\)，写
\(\mathcal H f(x)=\int_{S^2}e^{ik\omega\cdot x}f(\omega)\,dS_\omega\)。
对同一对原题真几何定义
\[
 \mathcal C(d)=\inf\{\|f\|_2^2:
    (F_1-F_2)(\delta_d+f)=0,\ f\in L^2(S^2)\}.                     \tag{1}
\]
空集取无穷。这是**额外入射**的能量，原题纯束精确命中当且仅当它为零。可行集闭，非空时有唯一最小范数元。只用一个解元组通过全部平移通量及若干复矩不能给出 (1) 为零。[1401 的例子](n-1401.md)中 (1) 严格正且有限。

取严格嵌套或有公开横截交棱且全部公开交点横截的不同对，公共外域无界分支为 G，\(\Omega=(\mathbb R^3\setminus G)^\circ\) 连通。把每一侧 \(X_i\cap\Omega\) 的所有室零迹本征空间作直和，取 \(k^2\) 的全部模。每个室只保留其外法导在公开面上的部分，相加作出射单层，在 \(\Omega\) 中的全部值构成空间 Y。由[重构式 (3)](trace-1401.md)，
\[
               (F_1-F_2)(\delta_d+f)=0
         \quad\Longleftrightarrow\quad (p_d+\mathcal H f)|_\Omega\in Y.  \tag{2}
\]
嵌套时同样由壳模补零和单层表示得，内外真壁正距，无奇棱。故下文不必预选室模中的两个相位，也没有假设它们已经延拓到全空间。含不规则接触的任意对仍有 (1)，此处只在上述情形使用 Y。

固定 \(c\in\Omega\)，\(D=\nabla/(ik)\)，\(L_d=(1+d\cdot D)/2\)。对 \(h\in Y\) 定义实数
\[
 \begin{split}
 B_n(h;d)={n+1\over4\pi}\bigg[
   \Big(1+{\Delta\over4k^2}\Big)^n|h|^2(c)+1
                  -2\Re\{\overline{p_d(c)}(L_d^n h)(c)\}\bigg],\\
 b_n(d)=\min_{h\in Y} B_n(h;d).
 \end{split}                                                        \tag{3}
\]
算子幂先作用于函数再取值。第一项只需以 c 为中心的强度球平均的偶阶导数，第二个场读数只用过 c 的 d 轴。前者由球平均的 Taylor 系数
\(\Delta^j|h|^2(c)/(2j+1)!\) 给出。

**定理。** 有
\[
 0\le b_n(d)\ \uparrow\ \mathcal C(d),\qquad
   \min_{d\in S^2} b_n(d)\ \uparrow\ \min_{d\in S^2}\mathcal C(d).     \tag{4}
\]
每阶允许重新选择实方向及完全不同的室模组合。没有任何方向命中就存在一个有限阶，在该阶所有方向有共同严格正下界。无混合解时极限为正无穷。若某方向存在有限能量混合解，则其代价在 (3) 保留为确切的有限值。仍需证明每个合法异对都有这种正下界才能推出一般唯一性。

## 二　一个点的双线性恒等式

任取 c 邻域 Helmholtz 解 u。对 \(\alpha\in\mathbb N^3,\ |\alpha|\le n\) 置
\[
 w_{n\alpha}=2^{-n}{n!\over(n-|\alpha|)!\,\alpha!},\qquad
       X_n(u)=\sum_{|\alpha|\le n} w_{n\alpha}|D^\alpha u(c)|^2 .
\]
由乘积法则，对两个解的乘积 \(\bar u v\) 作用 \(1+\Delta/(4k^2)\)，得到
\((\bar u v+\sum_{j=1}^3\overline{D_j u}D_jv)/2\)。迭代即有
\[
  B_n(h;d)={n+1\over4\pi}X_n(h-p_d).
\]
一个局部解已经定义球面多项式上的线性泛函
\[
                 \Lambda_u(P)=(P(D)u)(c).
\]
因 \(D\cdot D=1\) 在解上成立，此定义不依赖代表多项式。确实被实球消去的多项式除以 \(\omega_3^2+\omega_1^2+\omega_2^2-1\)，余项至多对第三变量一次，取两个相反实根即得两系数皆零。

用实正交归一球谐 \(Y_{\ell m}\)。展开 \(((1+\omega\cdot\theta)/2)^n\) 的单项式，分别作用 \(\Lambda_u\) 和其系数共轭，所得为 \(X_n(u)\)。另按球谐加法定理展开同一多项式，得
\[
 {n+1\over4\pi}X_n(u)=
 \sum_{\ell=0}^n \left(\prod_{j=0}^{\ell-1}{n-j\over n+2+j}\right)
                \sum_{m=-\ell}^\ell|\Lambda_u(Y_{\ell m})|^2 .       \tag{5}
\]
常数核对如下。第 \(\ell\) 阶乘子为
\(2\pi\int_{-1}^1 ((1+t)/2)^n P_\ell(t)\,dt\)。用 Legendre 的 Rodrigues 式，分部 \(\ell\) 次，各端项因 \((t^2-1)^\ell\) 消失，余下 Beta 积分给 \(4\pi(n!)^2/[(n-\ell)!(n+\ell+1)!]\)。\(\ell>n\) 则零。特别每一权由下趋于一。

若极限有限，由球谐 Parseval 得唯一 \(g\in L^2\) 使
\(\Lambda_u(P)=\int P g\) 对所有球面多项式成立。故 \(f(\omega)=e^{-ik\omega\cdot c}g(\omega)\) 给出 \(\mathcal H f\) 和 u 在 c 的全部相同射流，由解析性在共同连通域相同，且极限恰为 \(\|f\|_2^2\)。反向直接由 (5) 和 Parseval。非整解、无界增长整解及只有奇异球谱的整解均不必预先排除。

## 三　不能交换极限的地方

对有限维 Y，某个有限 \(n_0\) 使 \(X_{n_0}^{1/2}\) 已是范数。否则递降的射流核留有非零公共元，与解析性矛盾。因此若沿无穷子列 \(B_n(h_n;d_n)\) 有界，(5) 控制 \(X_{n_0}(h_n-p_{d_n})\)，从而 \(h_n\) 有界，存在 \(h_n\to h,\ d_n\to d\) 的子列。固定 m 作
\[
     \liminf_n B_n(h_n;d_n)\ \ge\ B_m(h;d).
\]
对原列的下极限先取实现子列即可。再令 m 趋无穷得真实混合解及其代价下界。反向把任一真实混合解代入各 n 即得。每级极小值存在，因为 (5) 是固定有限维像到连续目标的最小平方距离，且方向球紧。完成 (4)。不能把固定 Y 上的 \(n_0\) 当作对变化几何的统一截断。

还有一个不经室或几何分类的对照。写 \(F=F_1-F_2\)，则对任意原题对
\[
 \mathcal C(d)=\sup_b
       \frac{|(F^* b)(d)|^2}{\|F^* b\|_2^2},                       \tag{6}
\]
略去零分母，无项取零。因为 \(F^*b\) 连续，取值与二范数等价类相容。若上确界有限，点值在 \(\operatorname{ran}F^*\) 连续，延到闭包，由 Riesz 表示得到唯一最小范数的补偿密度，符号取负。反向为 Cauchy 不等式。因而 (4) 也确切求出了这个点值范数，虽未给出对任意合法异对它必非零的证明。

## 四　强度平均与轴读数可以取自不同位置

取有界连通 Lipschitz 域 U，\(H=H^1(U)\)，\(\|\cdot\|\) 为该范数，\(\mathcal N=\|p_d\|^2=(1+k^2)|U|\)。令 \(\ell\) 为 H 上任一连续复线性泛函，满足 \(\ell(p_d)=\mathcal N\)。可以只取一张边界开片上的面密度。h 是 U 上的 Helmholtz 解，所有偏导都在 H 中。置
\[
 T_n(h)=\frac{n+1}{4\pi\mathcal N}
 \left[\sum_\alpha w_{n\alpha}\|D^\alpha h\|^2+\mathcal N
                    -2\Re\ell(L_d^n h)\right].                      \tag{7}
\]
则不论 h 能否延拓，
\[
   \lim_n T_n(h)=
   \begin{cases}
    \|f\|_2^2,& h=p_d+\mathcal H f\ \text{于 U},\quad f\in L^2,\\
    +\infty,&\text{其余情形}.
   \end{cases}                                                      \tag{8}
\]
所以即使有限阶的量不再非负，只要求某个无穷子列有上界趋零，已强迫真实纯束。范数改成 \(L^2(U)\) 也成立，相应地换 \(\ell,\mathcal N\)。若取 U 为内件，h 由外壁单层给出，内外分离自动给出偏导条件。对一般 \(\Omega\) 可先取内部测试域。

证明。写 \(r=h-p_d\)，\(X_n^H(r)=\sum w_{n\alpha}\|D^\alpha r\|^2\)。除去 (7) 外因子，括号等于
\[
 X_n^H(r)-2\Re b(L_d^n r),\qquad b(g)=\ell(g)-\langle p_d,g\rangle_H .
\]
令 \(A=(1,D_1,D_2,D_3)/\sqrt2,\ e=(1,d)/\sqrt2\)。则 \(A^{\otimes n}r\) 作为对称张量的范数平方为 \(X_n^H\)，\(e\cdot A=L_d\)。将第一槽与某个实 \(v\perp e\) 收缩、其余槽与 e 收缩，所得范数至多 \(|v|\sqrt{X_n^H/n}\)。因为把单位化的 v 放在 n 个不同槽所得的单位张量互相正交，配对相同。取 \(v=\sqrt2(-d_j,e_j)\) 得
\[
 \sum_j\|(D_j-d_j)L_d^{n-1}r\|\le C\sqrt{X_n^H(r)/n}.
\]
由此也控制 \(L_d^n r-L_d^{n-1}r\)。对 \(p_d^{-1} L_d^{n-1}r\) 用普通 Poincaré 控制减均值后的二范数，上式同时给它的一阶导数控制。因 \(b(p_d)=0\)，故
\[
                   |b(L_d^n r)|\le C_b\sqrt{X_n^H(r)/n}.            \tag{9}
\]

若 (7) 沿某子列有上界，解二次不等式得 \(n X_n^H(r)\) 沿该子列有界。用固定内点的 Helmholtz 内估计，每个 \(D^\alpha r\) 的点值均以同一常数乘体积二范数控制，故第二节给 \(r=\mathcal H f\) 且 \(f\in L^2\)。这也证明当 r 没有这种表示时 (7) 趋正无穷。

若有表示，将 (5) 对 U 积分，并对每个一阶导数作同样操作，单调收敛得 \((n+1)X_n^H/(4\pi)\to\mathcal N\|f\|_2^2\)。另一方面
\[
 b(L_d^n r)=\int_{S^2}\left({1+d\cdot\omega\over2}\right)^n
                              b(p_\omega) f(\omega)\,dS_\omega .
\]
\(b(p_\omega)=O(|\omega-d|)\)。该乘子连同此一阶零点的二范数为 \(O(1/n)\)，由 \(s=(1+d\cdot\omega)/2\) 直接积分。远离 d 指数小，在任意小帽用 f 二范数的绝对连续性即得整个积分为 \(o(1/n)\)。证毕。

## 五　由局部球均直接恢复

例如 \(h\) 在 \(\bar U\) 邻域齐次，v 是 H 中任一固定向量，满足 \(\langle v,p_d\rangle_H=\mathcal N\)。若对充分小的每个 \(\rho\) 都有
\[
  \fint_{S^2}\|h(\cdot+\rho\theta)-p_d(\rho\theta)v\|_H^2\,dS_\theta
                                      =\|p_d-v\|_H^2,               \tag{10}
\]
则 \(h=p_d\)。确实左方是平移变量的径向平均，故所有正阶迭代 Laplace 在零点作用后为零。对平均前的函数施 \((1+\Delta_t/(4k^2))^n\) 再取零点，由第二节的乘积法则，取 \(\ell=\langle v,\cdot\rangle_H\) 恰得 \(T_n(h)=0\)。右端也可从已知 \(\|v\|\) 与 \(\mathcal N\) 算出。更灵活的两种实读数与另一条全空间证明见[空间积分法](rax-1402.md)。取 v 为 p 本身会把 (10) 变成零阶的直接检验，意义在于允许用不同的测试泛函。

**对抗性检查。** [上一轮](n-1401.md)那一列额外 h 的所有平移通量均精确，但 (7) 的极限是其严格正的二范数平方，量级 \(1/n\) 的未放大误差不能删去。单个驻波与指定行波之差若有不消失的点质量，则极限无穷大。以上把低阶完全匹配与真正的能量代价分开，没有证明给任意原题对都能构造使 (7) 被迫非零的取样。
