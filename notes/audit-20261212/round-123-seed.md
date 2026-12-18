# 第 123 轮　单室泄漏的充分条件及固定有限束相干入射的失紧例

[第 122 轮细管和正点源](round-122-seed.md) · [第 121 轮首模方向和正交条件](round-121-seed.md) · [第 120 轮单室分支](round-120-stability.md)

## 1　从局部例子到真实出射问题

取 \(k=1\)。本稿证明一条可直接以**固定参考总场**检验的充分条件。它适用于给定的一束平面波，也适用于有限束的固定相干叠加。§6 验证后者有实例。没有证明单束有实例，也没有构造不同实体的精确相同远幅。

取原题光滑实体 \(D\)，以及
\[
 \bar D\subset G=B_R,\qquad \Gamma=\partial G,\qquad
                    \lambda_2(G\setminus\bar D)>1 .
\]
外法向一律指 \(G\) 的外法向。固定整入射场 \(P\)，以 \(U_D=P+s_D=\phi+i\psi\) 记其声软总场，\(s_D\) 出射。允许先对入射乘一个固定单位复数。假设

1. \(\phi\) 在 \(X_D\) 有一个完整正室
\[
 B=B_*\setminus\bar D,\qquad
 B_*=\{r<r_*(\omega)\},\qquad \bar D\subset B_*\Subset G ,
\]
其中 \(r_*\) 为严格正的光滑图。令 \(S=G\setminus\overline{B_*}\)。则 \(\lambda_1(B)=1,\ \lambda_1(S)>1\)，后者由第二谱隙及两室补零即得。又由严格域单调性 \(\lambda_1(G\setminus\bar D)<1\)，故一不是该域的 Dirichlet 谱。
2. 记 \(g=\phi|_\Gamma,\ p=\psi|_\Gamma\)，\(Y_f\) 是 \(S\) 中内壁零迹、外迹 \(f\) 的 Helmholtz 解。满足
\[
        \ell=-\partial_\nu(\psi-Y_p)>0\quad\text{于整个 }\Gamma .     \tag{1}
\]

**结论。** 存在固定 \(\overline{B_*}\subset K\Subset G\) 的球 \(K\) 和一列光滑内外连通的实体 \(\bar D\subset C_j,\ \bar C_j\subset K\)，对上述同一个入射场有
\[
 \begin{split}
 A_{C_j}&\longrightarrow A_D &&\text{在球面上各阶光滑收敛},\\
 \Re U_{C_j}&\longrightarrow\phi &&\text{在 }G\text{ 中补零后强 }H^1,\\
 m_j&=\|\Im U_{C_j}\|_{L^2(G)}\longrightarrow\infty,\qquad
 \Im U_{C_j}/m_j\longrightarrow e=1_B\phi/\|\phi\|_{L^2(B)}
                    &&\text{在 }G\text{ 中补零后强 }H^1 .            \tag{2}
 \end{split}
\]
实相不随 \(j\) 转动。实体的体积趋于 \(|D|\)，其余材料在 \(B,S\) 中各紧集上的容量趋零。外场在 \(X_K\) 上局部光滑趋于 \(U_D\)。对
\[
  \Omega_j=G\setminus\bar C_j,\qquad
  \tau_j=\lambda_1(\Omega_j)-1,\quad e_j\ \text{为正的二范数单位首模}
\]
还成立
\[
 \begin{split}
   m_j(-\partial_\nu e_j)&\longrightarrow\ell\quad\text{在 }\Gamma\text{ 上光滑收敛},\\
   m_j^2\tau_j&\longrightarrow \int_\Gamma p\,\ell>0,\qquad
            \int_\Gamma g\,\ell=0 .                               \tag{3}
 \end{split}
\]
因此即使把第 122 轮局部例子缺少的两个相的配对、全局 Dirichlet 条件和真实出射都加回，也得保留对入射场本身的限制。例中多束只作**一次相干叠加**，没有声称每个入射分量的远幅都分别趋同。

下文按通常 \(e^{ir}/r\) 约定证明 (1)–(3)。

## 2　为什么只需要一个秩一修正

记 \(T_D,T_S\) 分别为 \(G\setminus\bar D,S\) 上内壁零迹的 Helmholtz 外壁 Dirichlet 到 Neumann 映射。二者实对称，作用在 \(H^{1/2}(\Gamma)\to H^{-1/2}(\Gamma)\)，对复数据作复线性延伸。记
\[
       A=T_S-T_D,\qquad Q(w)=\int_{G\setminus\bar D}(|\nabla w|^2-|w|^2).
\]
配对记作 \(\langle l,f\rangle=\int_\Gamma l f\)，复线性公式用双线性配对。能量取实函数或加共轭。

由第一实相在 \(B\) 外壁为零以及 (1)，
\[
                Ag=0,\qquad Ap=\ell,\qquad \langle\ell,g\rangle=0 .
\]
且 \(\langle\ell,p\rangle=Q(Y_p)-Q(\psi)=Q(Y_p-\psi)>0\)。这里 \(Y_p\) 补零到 \(B\)，交叉项用参考方程。差向量两壁零迹并与 \(e\) 关于 \(Q\) 正交，故能量若非正，只能为 \(e\) 的倍数，否则违反第二谱隙。若为倍数则两解在 \(S\) 相同，矛盾。

令
\[
       q=\int_\Gamma\ell,\qquad l=\ell/q,\qquad
       \gamma=\langle\ell,p\rangle/q^2>0 .
\]
于是对 \(f_0=g+i p\)，
\[
                 (T_S-l\otimes l/\gamma) f_0=T_D f_0,\qquad
                  \langle l,f_0\rangle=i\gamma q .                  \tag{4}
\]
其中 \((l\otimes l)f=l\langle l,f\rangle\)。目标是用真实实体在 \(G\) 内的边界响应实现左边的算子极限。还要控制实部首模系数，单有算子收敛并不够。

## 3　实现指定正法导分布

**先把 (1) 变成正面源。** 设 \(Z=\psi-Y_p\) 于 \(S\)。由 (1) 及 \(Z|_\Gamma=0\)，\(Z\) 在外壁内侧一整圈严格正。取充分靠近 \(R\) 的固定 \(c<R\)，使 \(\max r_*<c\)。在 \(c\le r<R\) 保留 \(Z\)，在 \(r_*<r<c\) 用内壁零迹、外迹 \(Z|_{r=c}\) 的解代替，记拼接解为 \(\widetilde Z\)。内段解为正，在 \(r=c\) 的内侧径向导数为 \(O(R-c)\)；这是因为迹在每个固定光滑范数为 \(O(R-c)\)，而把该环域光滑拉回 \(S\) 后有统一谱隙及边界估计。于是
\[
             (-\Delta-1)\widetilde Z=\sigma\,dS_{\{r=c\}},
       \qquad \sigma=\partial_r\widetilde Z|_{c-}-\partial_r Z|_{c+}>0.
                                                                    \tag{5}
\]
令 \(K=B_{(c+R)/2}\)。对 \(S\) 上 \(-\Delta-1\) 的 Dirichlet Green 函数 \(G_S(x,y)\)，写 \(l_y=-\partial_{\nu_x}G_S(x,y)|_\Gamma,\ q_y=\int_\Gamma l_y>0\)。则
\[
                        l=\frac1q\int_{|y|=c}\sigma(y)l_y\,dS_y .
\]
在 \(\{r=c\}\) 上以正离散测度 \(\sum_i M_i\delta_{P_i}\) 逼近 \(\sigma\,dS\)。记
\[
                   p_i=\frac{M_i q_{P_i}}{\sum_k M_k q_{P_k}}>0 .
\]
则 \(\sum_i p_i l_{P_i}/q_{P_i}\to l\) 在 \(\Gamma\) 上各阶光滑收敛。此处 \(p_i\) 为管口的目标相对泄漏量，和外迹 \(p\) 无关。

**几何和两个调节量。** 对固定的有限个点 \(P_i=c\omega_i\)，用[第 122 轮 §§3–4](round-122-seed.md)的管域。明确这次的改动。仍用 \(\omega_0\) 作相异的连接柱方向，\(\theta_i\) 为到 \(\omega_i\) 的球面距离。取 \(h\downarrow0\)，再取远小于 \(h\) 的 \(\epsilon>0\)。令 \(s\in[-h,h]\)，\(t=(t_i)\) 在概率单纯形中。开流体域由以下三部分并成。

* 内腔为 \(r<r_*(\omega)+s\) 扣去 \(\bar D\) 的闭 \(\epsilon\) 邻域及一根连接柱。选 \(\omega_0\) 在 \(\bar D\) 最远点的方向附近，使该邻域在小角帽中的最外径向交点形成光滑图 \(r=a_\epsilon(\omega)\)。连接柱在 \(\theta_0\le\epsilon\) 上从此图到隔层。最远点的径向横截性和紧性给出这样的开方向集，可避开有限个 \(\omega_i\)。不要求 \(D\) 本身为径向图。
* 外环域 \(r_*(\omega)+2h<r<R\)，扣除 \(r\le c,\ \theta_i\le2\epsilon\) 的各闭凸出部分，\(1\le i\le n\)。
* 穿过隔层的管内 \(r_*(\omega)+s\le r\le c,\ \theta_i<\epsilon t_i\)，含两端开口。\(t_i=0\) 时该管关闭，凸出部分不变。

这些部分的并集与被挖去的实体都连通。内腔去柱后仍连通，经过柱的路径可在柱的略粗管邻域内绕行，管壁环向连通。隔层上是有限个互不接触的小孔，至少一根流体管开放，实体通过连接柱接到内体。边界的图与管侧横截，所得域为 Lipschitz。记此域为 \(\Omega\)，正单位首模为 \(e_\Omega\)，首值为 \(1+\tau\)。固定 \(h\) 后 \(\epsilon\to0,\ s\to s_0\) 时，首模补零强收敛到外半径图为 \(r_*+s_0\) 的内腔首模，首值收敛到其首值。照上轮 (1) 的紧支试验和开隔层分离证明，外环域的首值一致高于一，内腔只作小形变。于是 \(s=-h\) 和 \(s=h\) 时 \(\tau\) 分别严格正、严格负，由严格域单调性得出。同时
\[
       \mathcal L=\int_\Gamma-\partial_\nu e_\Omega>0,\qquad
       l_\Omega=(-\partial_\nu e_\Omega)/\mathcal L
\]
中 \(\mathcal L\) 一致趋零。将首模在外环域按管口 Dirichlet 数据分解，定义上轮的 \(w_i\) 及 \(q_i'=w_i/\mathcal L\)。\(q'\) 连续且 \(q_i'>0\) 当且仅当 \(t_i>0\)，\(\sum q_i'=1\)。在固定 \(h,\epsilon\) 下各谱量连续，包括有管关闭的端点，因为紧支测试能保留，补零弱极限在极限域外为零且极限域 Lipschitz。

当 \(h\to0\) 并逐项取充分小的 \(\epsilon\)，只要 \(q'= (p_i)\)，就有
\[
                e_\Omega\to e\ \text{强 }H^1,\qquad
                l_\Omega\longrightarrow \sum_i p_i l_{P_i}/q_{P_i}
                       \quad\text{光滑于 }\Gamma .                  \tag{6}
\]
同时有
\[
          e_\Omega/\mathcal L\ \longrightarrow\
                 \sum_i p_i G_S(\cdot,P_i)/q_{P_i}
          \quad\text{在 }c<r\le R\text{ 的每个紧集上各阶光滑收敛。}
\]
这里对给定有限族先取极限。核对上轮 (3) 的适用性：在 \(r>c\) 的归一球面均值不变。内壁图只改变管身附近的球链常数，距内壁可比 \(r-r_*(\omega)-2h\)。向外离开某管时同时增加 \(\theta_i\) 和 \(r\)，径向速度取大于 \(1+\|\nabla_{S^2}r_*\|_\infty\)，则离图壁和管侧的距离均至少线性增大；若在端面上方可只增 \(r\)。仍有上轮 (4) 的距离负幂界。有限个管和光滑图的边界邻域体积为 \(O(\delta)\)，故得到小指数积分界、避开管口的局部有界性和能量界。管身容量趋零，穿点极限和两壁零迹给同一个 Green 识别。没有对管内作此估计。

以下选越来越细的离散化，逐项令 \(h,\epsilon\) 足够小。可同时要求，在 \(q'=(p_i)\) 时 (6) 及其下的场收敛（取 \(c+(R-c)/(j+1)\le r\le R\)）的误差在前 \(j\) 阶小于 \(1/j\)，连接柱和各管的容量和、开口总面积及新增材料体积趋零，且两端的 \(\tau\) 符号对下文全部调谐值都有余量。所需一致性由上述对任意 \(s,t\) 子列的论证得到，有限族的常数无需对离散化一致。

## 4　移动内问题的算子极限

此节暂取满足 \(q'=(p_i)\) 及
\[
               \tau=(\gamma+\eta)\mathcal L^2,\qquad
                       -\gamma/2\le\eta\le\gamma/2                 \tag{7}
\]
的任意上述序列。先不要求特定的 \(\eta\)。记 \(T_\Omega\) 为外壁上的实际内域映射，实体上取零迹。沿 \(\eta\to\eta_0\) 有算子范数收敛
\[
         T_\Omega\longrightarrow T_S-\frac{l\otimes l}{\gamma+\eta_0}
          \quad\text{从 }H^{1/2}(\Gamma)\text{ 到 }H^{-1/2}(\Gamma).  \tag{8}
\]

事实上对任意有界的外迹列 \(f_j\rightharpoonup f\) 于 \(H^{1/2}\)，相应解分解为
\[
 \begin{split}
 U_{\Omega,f_j}&=\frac{\langle l_\Omega,f_j\rangle}
                            {(\gamma+\eta)\mathcal L}\,e_\Omega+Y_{\Omega,f_j},
                  \qquad \int_\Omega e_\Omega Y_{\Omega,f_j}=0,\\
 Q(Y_{\Omega,f_j},w)&=-\mathcal L\langle l_\Omega,f_j\rangle
                              \int_\Omega e_\Omega w
                       \qquad(w\in H^1_0(\Omega)).                  \tag{9}
 \end{split}
\]
这里 \(Q(\cdot,\cdot)\) 为双线性极化。系数由首模方程和边界 Green 公式得到。扣去固定外领的有界迹提升，再去掉首模投影，用固定第二谱隙测试其余部分，即得 \(Y_{\Omega,f_j}\) 的统一 \(H^1\) 界。

其补零弱极限在 \(r=r_*\) 的迹为零。隔层中图 \(r=r_*+3h/2\) 除开口外有零值，径向积分把迹移回固定图，固定迹的二范数紧性及开口面积趋零即得。在 \(B,S\) 内用小容量截断作测试，故极限在两边各自解方程。内腔正交于 \(e\)，故为零。外环域极限为 \(Y_f\)。若迹强收敛，令 \(F_j\) 为强收敛的固定外领提升，用 \(\overline{Y_{\Omega,f_j}-F_j}\) 作 (9) 的测试就得能量收敛，因而补零强 \(H^1\) 收敛。

为验算子范数，\(Y_{\Omega,f_j}-Y_{f_j}\) 在固定外领弱趋零、强 \(L^2\) 趋零，外迹恰为零且方程右端在 \(L^2\) 趋零。固定边界的局部 \(H^2\) 估计给其外法导强趋零。再把 (9) 首项的真实外法导 \(-\mathcal L l_\Omega\) 乘回，即得 (8)。这个论证对任意有界迹列取子列成立，未对变动的孔壁要求统一正则性。

## 5　同一入射下锁定固定实相

设 \(\Lambda\) 是 \(G\) 外的出射 Dirichlet 到 Neumann 映射，沿 \(\nu\) 正向取导，置
\[
    H=\partial_\nu P-\Lambda(P|_\Gamma),\qquad
    \mathcal A_\eta=T_S-\Lambda-l\otimes l/(\gamma+\eta).
\]
\(T_S-\Lambda\) 可逆，由 \(B_*\) 的外域正问题或边界强制性加紧扰动。再减有限秩项仍为 Fredholm 指数零。对任何非零复迹 \(f\)，
\(\Im\int_\Gamma\bar f\Lambda f>0\)，由出射通量与 Rellich 即得。其余算子实自伴，故 \(\mathcal A_\eta\) 无核，可逆。由 (8)，实际出射问题的迹
\[
        f_\Omega=U_{C}|_\Gamma=(T_\Omega-\Lambda)^{-1}H
                   \longrightarrow f_\eta=\mathcal A_{\eta}^{-1}H
\]
意为 \(\eta\) 有极限时用其极限值计算右边。特别由 (4)，\(f_0=g+i p\)。

写 \(z=\langle l,\mathcal A_0^{-1}l\rangle\)。以 \(\overline{\mathcal A_0^{-1}l}\) 作测试，由上述严格通量知 \(\Im z>0\)。令
\[
       d_\eta=1/\gamma-1/(\gamma+\eta),\qquad
       \langle l,f_\eta\rangle=\frac{i\gamma q}{1+d_\eta z}.
\]
后一式直接由秩一更新得到。因此 \(\Re\langle l,f_\eta\rangle\) 的符号严格等于 \(\eta\) 的符号，且只在零处消失。

现在同时选几何和调谐值。在 §3 的参数乘积
\(\Delta\times[-h,h]\times[-\gamma/2,\gamma/2]\) 上定义连续量
\[
 \begin{split}
 F&=\tau-(\gamma+\eta)\mathcal L^2,\\
 J&=\Re\langle l_\Omega,f_\Omega\rangle
                  -\|\phi\|_{L^2(B)}(\gamma+\eta)\mathcal L .
 \end{split}
\]
即使 \(F\ne0\) 且恰好内域共振，\(f_\Omega\) 也按物理外散射定义。其对固定 \(h,\epsilon\) 的几何连续性可在 \(G\) 内用外壁条件 \(\partial_\nu-\Lambda\) 证明。弱空间只在实体上要求零迹，极限弱约束由补零及 Lipschitz 性给出；强逼近可先扣外领提升再用紧支测试。若解无界，按 \(H^1\) 范数归一，取弱极限，极限齐次解由真外部唯一性为零。实部能量加上 \(-\Re\Lambda\) 的非负性再给强趋零矛盾。球上这项非负由出射球 Hankel 模径向递减即知。定界后同样的弱极限识别足以给 \(J\) 连续。

作映射
\[
  (t,s,\eta)\longmapsto
   \left(\Pi_\Delta(t+(p_i)-q'),\
     \Pi_{[-h,h]}(s+F),\
     \Pi_{[-\gamma/2,\gamma/2]}(\eta-J)\right).
\]
投影为欧氏投影。Brouwer 不动点的第一、二坐标必有 \(q'=(p_i),F=0\)。第一项用单纯形保持各面，若有非活跃坐标则其差严格正，活跃坐标的差为同一且更大的常数，与和为零矛盾。第二项用 §3 的两端符号。因而可用 (8) 和出射极限。充分晚的任何此种不动点均不在第三坐标的端点，否则取端点子列，\(J\) 极限有该端点的严格符号，投影不可能固定。故 \(J=0\)，并且 \(\eta\to0\)。

此时 (9) 中实部首模系数精确为 \(\|\phi\|_{L^2(B)}\)，虚部首模系数乘 \(\mathcal L\) 趋于 \(q\)。余项强趋于 \(Y_g+iY_p\)，且 \(Y_g=\phi\) 于 \(S\)。结合 (6) 得 (2)–(3)。外部固定紧集上的场收敛由迹收敛和外域表示给出；在 \(X_K\) 中球内的固定外领，首模除以 \(\mathcal L\) 的极限由 §3 的 Green 势公式等于 \(\widetilde Z/q=Z/q\)，故第二相也正好恢复 \(\psi\)。以 \(G\) 上 Cauchy 数据或外场连续性得到远幅各阶收敛。

最后按[上轮 §5 的光滑化](round-122-seed.md)逐项把固定 Lipschitz 实体光滑化，保留拓扑和严格包含。每一项的物理场强 \(H^1(G)\) 连续性可用上面的弱约束、强逼近、唯一性和实部能量，首值首模亦连续。选择光滑化足够精细，使实际物理场的未归一误差趋零，并使 \(\mathcal L,\tau\) 的相对误差和归一法导的指定有限阶误差趋零即可。不要求光滑化后仍精确满足三个调谐等式。

## 6　有固定有限束的真实例子

取
\[
 a=1/10,\qquad b=a+\pi,\qquad R=b+1/2,\qquad D=B_a .
\]
\(R<4\) 给 \(\lambda_2(G)>1\)，而 \(G\setminus\bar D\) 的首值是 \(\pi^2/(R-a)^2<1\)。先造两份真实的环域 Helmholtz 解，内壁在 \(r=a\) 都有零迹。使它们同为有限个球谐阶，然后实现成同一声软总场的实虚部。

**第一相。** 取大整数 \(n\)，令
\[
 w_n''+(1-n(n+1)/r^2)w_n=0,\qquad w_n(a)=0,\quad w_n'(a)=1 ,
\]
\[
           r\phi=\sin(r-a)+\frac{w_n(r)}{w_n(R)}P_n(\omega_3)
\]
其中 \(P_n(1)=1\) 为 Legendre 多项式。\(w_n\) 正且递增，且在 \([a,R]\) 上 \(w_n''\ge c_0^2 n^2 w_n\) 对大 \(n\) 成立。因此 \(w_n(r)/w_n(R)\le1/\cosh(c_0 n(R-r))\)，由从 \(r\) 向右的常系数比较即得。离 \(R\) 固定距离时各阶导数也趋零，由凸性先控一阶，再用方程；球面导数的多项式增长也被指数吸收。故在 \(a\le r\le b+1/4\) 内首室正是 §1 的形状，零图 \(r_*\) 任意接近 \(b\)，内壁和外零图的法导均不消失。可是 \(g=\phi|_\Gamma\) 变号，因为 \(R\phi=-\sin(1/2)+P_n(\omega_3)\)，北极为正而球面均值负。

**第二相。** 对此固定第一相，有
\[
      \ker A=\mathbb R g\quad\text{在实光滑外迹上}.                \tag{10}
\]
若 \(Af=0\)，两个提升同 Cauchy 数据，在 \(S\) 中相同。参考环域的提升在 \(B\) 中是零迹本征函数，故为 \(\phi\) 的倍数，延至整个环域，得 (10)。

事实上 \(A\) 作用于有限实球谐和的像中含有一个严格正函数。若不含，在 \(C(\Gamma;\mathbb R)\) 中分离该线性子空间和严格正开锥，得非零正测度 \(\mu\)，对每个有限实球谐和 \(f\) 有 \(\int Af\,d\mu=0\)。说明这里怎样把 (10) 延到该测度，避免假定逆算子有界。令 \(D_f\) 是 \(G\setminus\bar D\) 的参考提升，则 \(D_f-Y_f\) 在 \(S\) 有外迹零及内迹 \(D_f|_{\partial B_*}\)，且
\[
                     Af=-\partial_\nu(D_f-Y_f)|_\Gamma .
\]
因此 \(A\) 有光滑实对称核，离开 \(\Gamma\) 的参考提升用环域 Dirichlet Green 核的法导即可。由对称性及球谐稠密性，\(A\mu=0\)。用同一公式定义 \(D_\mu\)，它在内部光滑。以 \(D_\mu|_{\partial B_*}\) 作内迹、外迹零的 \(S\) 解在 \(\Gamma\) 法导也为零，故该解为零。于是 \(D_\mu\) 在 \(B\) 内为 \(\phi\) 的倍数，延至参考环域。逐阶取实球谐，\(D_\mu\) 的各系数正是相应外壁测度系数乘上在 \(a\) 为零、\(R\) 为一的径向解，因而 \(\mu\) 是 \(g\,dS\) 的倍数。与正性及 \(g\) 变号矛盾。取所得有限实球谐和 \(p\)，令 \(\psi=D_p\)，即有 (1)。

**固定入射。** 在 \(D\) 外 \(\phi+i\psi\) 已由有限个球谐阶给出。每阶径向解可唯一写成
\[
                          a_{lm}j_l(r)+b_{lm}h_l^{(1)}(r).
\]
第一项之和为整入射场，第二项之和为出射场，零迹给出真正的 \(U_D\)。第一项由平面波球谐展开等于光滑密度的 Herglotz 入射。对其角积分取充分精细的有限求积，得一次固定的
\[
                  P(x)=\sum_{k=1}^{N} c_k e^{i d_k\cdot x},
                  \qquad |d_k|=1 .
\]
确实可在任意固定大球的任意固定有限阶范数下逼近；声软球 \(D\) 的正问题在相应光滑范数下连续，故总场在闭环域光滑逼近。第一相正室的两壁法导非零，内壁仍为零迹，因而正室和其外零图在充分小扰动下保留并光滑接近。外环域 Dirichlet 提升拉回同一固定域后，因谱隙而在外壁法导范数下连续，故 (1) 仍严格成立。固定这一组有限和，以扰动后的实际 \(U_D\) 重新确定所有几何和算子，后续不再让束数或入射随 \(j\) 改变。

## 7　原题还缺什么

(1) 对给定单束只需在参考场上检查。在有此形状的正室时，它等价于：只把室包成实体 \(B_*\)，用固定外迹 \(p\) 解外环域问题，其外法导在整个探测球上严格大于参考相的外法导。§2 说明由它产生的泄漏自动满足上轮的正交性及能量恒等式。这是充分条件，未证明所有小容量孔的失紧都必须有此形式。尤其额外零片上还可能有其他极限壁作用。

§6 通过自由选择第一相，再在第二相空间分离正锥，使用了有限多角阶的独立入射自由度。单一实方向的平面波并不允许这种选择。例子只得到极限远幅相同，不说明任何一项精确相同，也不改变 \(\lambda_2(K\setminus\bar D)>1\) 对精确不同外包同测体的排除。
