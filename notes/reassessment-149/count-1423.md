# 第 1423 轮　大球场强、任意聚簇纬圈与线性支数下界

[球内展开](escape-1422.md) · [有限延拓半径费用](cost-1422.md) · [早期单次消因](count-1420.md)

## 一　结论

取 \(k=1\)，\(d\sigma\) 为归一球面积，\(d\lambda=dt/2\) 在 \([-1,1]\) 上。固定非退化闭区间 \(J=[a,b]\Subset(-1,1)\)。令 \(L\to\infty\)，\(\mu_L\) 为 J 上复测度，支数 \(m_L\) 按不同纬度计。写
\[
 h_L=\int_J e^{itz}J_0(\rho\sqrt{1-t^2})\,d\mu_L(t),\qquad
 Q_L=\frac1{4\pi L}\int_{|X|<L}|h_L|^2\,dX .
\]
假定 \(Q_L=O(1)\)。不限制总变差，不要求节点分离，不要求低阶矩强收敛。任意子列可再取子列，使 \(h_L\) 在固定实球上逐阶收敛到某 \(g\,d\lambda\) 的整入射，\(g\in L^2([-1,1],d\lambda)\)。以下均在已取到该极限的序列上陈述。

1. 若 \(m_L=o(L)\)，则 g 在 J 外为零。更定量地，若 g 在 J 外某开区间非零，则有 \(m_L\ge c L\) 最终成立，c 可按该区间与 J 的间距选取。
2. 若 \(g\not\equiv0\) 在整个实区间实解析（更弱地，若 g 在两端的每个邻域均不恒为零），且 \(0\le a<b\)，则
\[
  \boxed{\displaystyle
    \liminf_{L\to\infty}m_L/L\ \ge\
       C(a):=\inf_{\rho>0}\frac{\sinh\rho}
                           {\log((\cosh\rho+a)/(1+a))}.}             \tag{1}
\]
实际上这里只要求南端的每个邻域有质量。对负半球作反射。特别 \(C(a)\ge C(0)>2\)，因 \(\log(1+y^2)<y\) 对 \(y>0\) 成立，且最小比值在有限正点取得。最小值 \(C(0)\) 约为 \(2.49\)，精确定义为 (1)。
3. 若 \(J\subset[-b_0,b_0]\)，\(0<b_0\le1/\sqrt2\)，且 g 在两端每个邻域均有质量，则
\[
                     \liminf m_L/L\ge C(0)\sqrt{1-b_0^2}.           \tag{2}
\]
4. 对任意 J，若另有低阶矩的强收敛而 g 几乎处处非零，则通用投影界为 \(\liminf m_L/L\ge1/2\)，见第五节。本稿未证明 (1)、(2) 的常数最优。尤其不能仅把一阶矩预算截止在 \(n=L\) 后，就当作已控制真实 \(Q_L\)；(1)、(2) 实质利用了大于 L 的角阶。

如有无限支的项，下界只需在有限支子列验证。一般固定 k 时以 \(kL\) 替换线性尺度 L，按变量伸缩常数改入预算。

## 二　大球权的直接估计

用 \(Y_n(t)=\sqrt{2n+1}P_n(t)\)，\(u_{L,n}=\mu_L(Y_n)\)，\(w_n(L)=\int_0^L r^2j_n(r)^2dr\)。球谐展开给
\[
             Q_L=\sum_{n\ge0}|u_{L,n}|^2 w_n(L)/L .
\]
对任意固定 \(0<\alpha<1\) 有 \(w_n(L)\ge c_\alpha L\)（\(n\le\alpha L\)）。另外对 \(0<\alpha<D<\infty,\ \alpha L\le n\le D L\)，有
\[
       \sqrt{L/w_n(L)}\le L^{C_{\alpha,D}}
                   \exp\{L\Psi(n/L)\},\quad
 \Psi(s)=
 \begin{cases}
 0,&0\le s\le1,\\
 s\,{\rm arcosh}\,s-\sqrt{s^2-1},&s>1 .
 \end{cases}                                                       \tag{3}
\]
只需充分大的 L。

证明置 \(v=r j_n(r),\ \nu=\sqrt{n(n+1)}\)，则
\(v''+Qv=0,\ Q=1-\nu^2/r^2\)。在 \(r>\nu\)，\(E=v'^2+Qv^2\) 满足
\(0\le E'=Q'v^2\le Q'E/Q\)。对每个固定 n 有 \(E(\infty)=1\)，故 \(Q\le E\le1\)。在 \(n\le\alpha L\) 的球末段 \(r\in[(1+\alpha)L/2,L]\) 上 Q 有正下界，\(|vv'|\) 有共同上界。积分 \(E=(vv')'+2Qv^2\) 得第一项结论。

在 \(0<r<\nu\)，初始正解 v 正且递增；\(v'/v\ge\sqrt{\nu^2/r^2-1}\)，因近零严格大，首次相等时前者导数为零而后者严格负。用 \(v(1)\asymp1/(2n+1)!!\)，积分至 \(R=\min(L,\nu)-1\)：
\[
 \log v(R)\ge-\log((2n+1)!!)
       +[\nu\,{\rm arcosh}\,\nu-\sqrt{\nu^2-1}]
       -[\nu\,{\rm arcosh}(\nu/R)-\sqrt{\nu^2-R^2}]-O(1).
\]
前两项之和为 \(O(\log n)\)，第三项的方括号是 \(R\Psi(\nu/R)\)，在所述比例范围与 \(L\Psi(n/L)\) 差 \(O_{\alpha,D}(1)\)。在 \([R,R+1]\) 用递增性得 (3)。

第一项给 \(\sum_{n\le\alpha L}|u_{L,n}|^2=O_\alpha(1)\)。逐项取子列，得到 \(g\in L^2(d\lambda)\) 的系数，低阶截断密度
\[
            g_{L,\alpha}=\sum_{n\le\alpha L}u_{L,n}Y_n
                           \rightharpoonup g .
\]
任意固定实球的整场收敛也成立。事实上对 \(n>\alpha L\)，取 \(R'=\alpha L/3\)，以上对数导下界和
\(\sqrt{\nu^2/r^2-1}\ge \nu/r-r/\nu\)
给 \(v(R')\ge (R')^{n} e^{-C_\alpha n}/(2n+1)!!\)。故固定 \(B>0\) 时
\(w_n(B)/w_n(L)\le(C_{\alpha,B}/L)^{2n}\)，其中 \(w_n(B)\) 上界直接用 Bessel 幂级数。和式尾按 \(L Q_L\) 倍这份权比上确界估计，低阶部分用固定小球 Bessel 的阶乘尾，再用内估计。

## 三　少于线性条时，任何角隙都保留

只证南端。若存在 \(x_0<a\) 使 g 在 \([-1,x_0]\) 不恒为零，在 \(x_0<a\) 之间取 \(x_1\)，再取 \(x_0<x_2<x_1\)。线性换到 \(y=(1+t)/2\in[0,1]\)，令 \(\theta=(1+x_2)/2\)。置
\[
       B_N(t)=\sum_{j\le\theta N}{N\choose j}y^j(1-y)^{N-j}.
\]
在实段 \(0\le B_N\le1\)，在 \([-1,x_0]\) 一致趋一。取有界简单闭曲线 \(\Gamma\) 严格包围 J，离 J 正距且在充分小的复邻域内。存在 \(\kappa>0\) 使
\[
           \sup_\Gamma|B_N|\le e^{-\kappa N}.
\]
具体取充分小的 \(s>0\)，令
\(\kappa=-\log\sup_\Gamma[e^{s\theta}(|1-y|+e^{-s}|y|)]>0\)，由实 J 上的严格差及连续性保证。另一侧趋一用相反的指数矩估计。

在全部 \(m=m_L\) 个互异节点作插值 \(I_m B_N\)。由轮廓公式以零点多项式 \(q(t)=\prod (t-t_j)\) 写
\[
 I_m B_N(t)=\frac1{2\pi\mathrm i}\int_\Gamma
       B_N(z)\frac{q(z)-q(t)}{(z-t)q(z)}\,dz .
\]
差商在 \(z=t\) 可去，逐因子展开给
\(\|I_mB_N\|_{[-1,1]}\le C m\, H^m e^{-\kappa N}\)，例如取
\[
       H=2+\frac{\max(2,\sup_{z\in\Gamma}|z|+1)}
                                  {{\rm dist}(\Gamma,J)} .
\]
没有用到节点间最小距离。取 \(N=\lfloor L/2\rfloor\)，若有子列
\(m/L<\min(1/4,\kappa/(4\log H))\)，则
\(T_L=B_N-I_mB_N\) 在全段一致有界，在 \([-1,x_0]\) 一致趋一且逐个节点为零。空表取零插值。对每个固定多项式 P，\(T_L P\) 次数不超过 \(3L/4\)（L 足够大），故
\(\int g_{L,3/4}\,T_L P\,d\lambda=0\)。由一致二范数界，可先把 P 一致逼近改为任意固定连续函数，再取支于南端小区间的测试。弱极限遂迫使 g 在该区间为零，矛盾。北端同理。这也给出第一节第 1 项的显式常数。

## 四　借助真实高阶尾消去更多节点

证明 (1)、(2)。反设在一列 L 上 \(m/L\le c\)，c 严格小于相应右端。取节点多项式 \(q_L\)，在两端中选择模较大的一端，归一使该端值为一，必要时反射，把它称为南端。可取子列固定端。单侧 \(J\subset[0,1]\) 时总可选南端。

令 \(E_\rho\) 为焦点 \(\pm1\)、半轴 \(\cosh\rho,\sinh\rho\) 的椭圆，包含内部。我们有
\[
 \sup_{E_\rho}|q_L|\le G(\rho)^m,\qquad
 G(\rho)=
 \begin{cases}
 (\cosh\rho+a)/(1+a),&\text{单侧},\\
 (1+\sinh^2\rho/(1-b_0^2))^{1/2},&\text{对称包络}.
 \end{cases}                                                       \tag{4}
\]
特别 \(G(0)=1\)。单侧直接用到节点 \(s\ge a\) 的最大距离 \(\cosh\rho+s\)。

对称包络的证明如下。置 \(U=\log((1+b_0)/(1-b_0))\)，\(u_s=\log((1-s)/(1+s))\in[-U,U]\)。南端最大给 \(\sum u_{t_j}\le0\)。对任意 \(z\in E_\rho\)，记
\[
            R_s(z)=|z-s|/(1+s)
                 =\tfrac12|(z-1)+(z+1)e^{u_s}|.
\]
任取 \(\theta\in[0,1]\)，则 \(R_s e^{-\theta u_s}\) 的最大值在两个端点之一。其平方对 \(u_s\) 求导后，提出正因子，余下关于 \(e^{u_s}\) 的二次式首系数非负、常数项非正，故无内部严格极大（端点退化由连续性）。所以
\[
 |q_L(z)|^{1/m}\le\inf_{0\le\theta\le1}
             \max(R_{-b_0}e^{-\theta U},R_{b_0}e^{\theta U})
  =\max\left(\frac{|z+b_0|}{1+b_0},\frac{|z-b_0|}{1+b_0},
             \sqrt{\frac{|z^2-b_0^2|}{1-b_0^2}}\right).
\]
前两项不超过 \(\cosh\rho\)。写 \(z=\cosh\rho\cos\varphi+\mathrm i\sinh\rho\sin\varphi\)，则
\[
 |z^2-b_0^2|^2
   =(\cos^2\varphi+\sinh^2\rho+b_0^2)^2
             -4b_0^2\cosh^2\rho\cos^2\varphi .
\]
这是 \(\cos^2\varphi\) 的凸函数。由 \(b_0^2\le1/2\)，两端的较大模为 \(\cosh^2\rho-b_0^2\)。最大模原理给 (4)。空表时 (4) 直接成立。

按 c 的选择有 \(c\log G(\rho)<\sinh\rho\) 对每个 \(\rho>0\) 成立，因对称情形令 \(y=\sinh\rho/\sqrt{1-b_0^2}\) 即得 (2)。我们接着构造同时满足下列要求的多项式 \(T_L\)。

* 在全部节点为零，在 \([-1,1]\) 一致有界，且在南端某个与 L 无关的小区间一致趋一。
* 存在 \(\alpha<1\)，使每个固定多项式 P 都有
\[
          \sum_{n>\alpha L}
           |u_{L,n}|\,\left|\int T_L P Y_n\,d\lambda\right|=o(1).   \tag{5}
\]
由此即可按第三节末尾推知 g 在南端一小区间为零，矛盾。这里用低阶密度 \(g_{L,\alpha}\) 的一致二范数和全段 \(T_L\) 的一致上界延拓到任意固定连续测试，无需让高阶尾对全部连续测试统一。

构造时记 \(y=(1+t)/2,\ y_j=(1+t_j)/2\ge l_0>0\)，取 D 为 \(\lfloor\delta L\rfloor\)，d 为 \(\lfloor\epsilon L\rfloor\)，先取 \(\delta>0\) 充分小，再取 \(\epsilon>0\) 更小。置
\[
 Q(y)=q_L(2y-1)(1-y)^D
       =\prod_j(1-y/y_j)(1-y)^D,\quad
 T_L(t)=Q(y)\sum_{j=0}^d A_j y^j,\qquad
                Q(y)^{-1}=\sum_{j\ge0}A_j y^j .
\]
各 \(A_j\ge0\)，故在 \(0\le y<l_0\) 有 \(0\le T_L\le1\)。在 \(y\ge l_0\) 用 (4) 的实段界和 \((1-y)^D\)。截断和在固定复紧集 \(|y|\le H_0\) 上的对数上界为 \(o_{\epsilon\to0}(1)L\)，对 L 一致。确实在 \(r=\sqrt\epsilon<l_0/2\) 取
\(A_j\le r^{-j}(1-r/l_0)^{-(m+D)}\)，再求和即可。因此实段余下部分指数小。对固定的小 \(\epsilon>0\)，在 \(0\le y\le r'\) 用同一估计和 \(|Q|\le1\) 给误差至多
\((1-r/l_0)^{-(m+D)}(r'/r)^{d+1}/(1-r'/r)\)，取 \(r'>0\) 足够小即一致趋零。

最后证 (5)。取 \(D_0>c+2\)，则 \(T_L P\) 次数最终小于 \(D_0L\)。在任意固定闭区间 \(0<\rho_0\le\rho\le\rho_1\)，有
\[
             \sup_{E_\rho}|T_L P|
            \le C_P\exp\{L(c\log G(\rho)+O(\delta)+o_\epsilon(1))\}.
\]
度数 n 的 Legendre 系数至多为此上界乘
\(C_{\rho_0}e^{-\rho n}\)。事实上把函数与 \((w+w^{-1})/2\) 复合，在 \(|w|=e^{\pm\rho}\) 估计 Laurent 系数，以 n 以下的截断得到次数 \(<n\) 的实变量多项式，再用 \(Y_n\) 的正交性与单位二范数。

对 \(s=n/L>1\)，选 \(\rho={\rm arcosh}\,s\) 给
\[
            \rho s-\Psi(s)-c\log G(\rho)
                       =\sinh\rho-c\log G(\rho)>0 .
\]
在 \(s=1\) 另选充分小的固定正 \(\rho\)，因 \(\log G(\rho)=O(\rho^2)\) 仍严格成立；由连续性含某些 \(s<1\)。紧性给 \([\alpha,D_0]\) 上有限个固定正 \(\rho\)，每个 s 至少有一份具有统一正余量。先固定这些 \(\rho\)，再选 \(\delta,\epsilon\) 使扰动不及余量一半。由 (3) 和 \(Q_L\) 有界，(5) 逐项指数小，合计仍趋零。证毕。

## 五　全区间的半阶投影复核

若对每个固定 \(0<\alpha<1\)，\(g_{L,\alpha}\to g\) 在二范数强收敛，取 \(0<\alpha'<\alpha,\ N=\lfloor\alpha'L\rfloor\)。令
\(e(\theta)=(1,e^{i\theta},\ldots,e^{iN\theta})^t\)，P 是到所有
\(e(\pm\arccos t_j)\) 的张成空间的 Hermitian 正交投影。则
\[
 T(\cos\theta)=\frac{\|Pe(\theta)\|^2}{N+1}
\]
取值于 \([0,1]\)，在所有节点为一。子空间在共轭下不变，T 为余弦多项式，次数至多 N。其归一角平均为
\(\operatorname{rank}(P)/(N+1)\le 2m_L/(N+1)\)。令 T 沿子列作 \(L^\infty([-1,1])\) 的弱星极限 \(T_0\)。对固定多项式 f 有
\[
 0=\int(1-T)f\,g_{L,\alpha}d\lambda\longrightarrow
                     \int (1-T_0)f g\,d\lambda .
\]
故当 g 几乎处处非零时 \(T_0=1\)。角平均的推前为可积的反正弦密度，故平均亦趋一。让 \(\alpha',\alpha\uparrow1\)，即得 \(\liminf m_L/L\ge1/2\)。仅弱收敛时这一步含两个随 L 变化的因子，不能直接照搬。第四节用固定南端区间的一致趋一解决了单侧和上述对称包络的情形。

## 六　任何严格 J 下，强收敛的半阶界都有统一正改进

在第五节的假设下，对**每一个** \(J\Subset(-1,1)\) 均有
\[
                    \liminf m_L/L\ \ge\ (1+\delta_J)/2             \tag{6}
\]
其中 \(\delta_J>0\) 可显式选取。节点可任意聚簇。这里的改进利用真实 \(Q_L\) 的大阶尾，不能只用 \(n<L\) 的矩控制。

取均值为零的实三角多项式 \(\varphi\)，在
\(E_J=\{\theta:\cos\theta\in J\}\) 上 \(\varphi\ge1\)。例如令
\(f=((1-\cos\theta)/2)^l\)，\(\varphi=2(1-f/\langle f\rangle)\)，其中尖括号表示整圆归一平均。\(E_J\) 上 f 指数衰减，而平均只按 \(l^{-1/2}\) 衰减，取固定充分大 l 即可。令
\(M=\|\varphi\|_\infty,\ H=\||D|\varphi\|_\infty\)，\(|D|\) 为圆上绝对频率乘子。选择 \(0<\delta=\delta_J<1/20\)，使
\[
 (1+2M)\delta<1/2,\qquad
  3\delta\log(2e/(3\delta))<1/(16H),\qquad
                      \Psi(1+2\delta)<1/(16H).
                                                               \tag{7}
\]
若 (6) 失败，取子列及固定 \(\epsilon>0\) 使
\(2m_L\le(1+\delta-\epsilon)L\)。由第五节可同时假设
\(2m_L\ge(1-\delta)L\)。

采用第五节投影，此时改取 \(N=\lfloor(1+\delta)L\rfloor\)，正交补有维数 \(N+1-2m_L\)。其中任意单位向量对应多项式
\(Q(w)=\sum_{j=0}^N a_j w^j\)，\(\sum |a_j|^2=1\)，在所有 \(w=e^{\pm i\arccos t_j}\) 处为零。取内积时若需将系数共轭，因节点集共轭不变，零点集无差别。

**两端系数同时指数小。** 记 \(\widetilde\varphi\) 为 \(\varphi\) 的单位闭盘调和延拓。若 \(z_j\) 为 Q 的全部根含重数，令 \(\zeta_j=z_j\) 当 \(|z_j|\le1\)，其余令 \(\zeta_j=1/\bar z_j\)。有
\[
 -2\left\langle (|D|\varphi)\log|Q(e^{i\theta})|\right\rangle
       =\sum_j\widetilde\varphi(\zeta_j)
       \ge2m_L-M(N-2m_L)\ge L/2 .
\]
恒等式逐根由
\(\log|1-r e^{i\theta}|=-\sum_{n\ge1}r^n\cos(n\theta)/n\)
验证，\(r\uparrow1\) 在一范数成立，可用常数与 \(|\log|\theta||\) 控制。其余至多 \(N-2m_L\) 个根的每项由最大模界控制。又 \(\langle\log^+|Q|\rangle\le\langle|Q|^2\rangle=1\)，故 Mahler 测度满足
\[
       \log{\mathcal M}(Q):=\langle\log|Q|\rangle\le2-L/(4H).
\]
逐根看常数项平均即得 \({\mathcal M}(Q)\) 等于实际首项系数模乘 \(\prod_j\max(1,|z_j|)\)。展开初等对称式给
\(|a_j|\le {N\choose j}{\mathcal M}(Q)\)，次数不足 N 时缺失项取零。由 (7)，若 \(j\le3\delta L\) 或 \(N-j\le3\delta L\)，则
\[
                         |a_j|\le e^{-L/(8H)}
\]
对充分大 L 一致成立。

取正交补的任一组正交归一基 \(Q_r\)。第五节的
\(1-T=(N+1)^{-1}\sum_r |Q_r(e^{i\theta})|^2\)。
频率 \(n\ge N-3\delta L\) 的每个系数都是两端系数乘积之和，故模至多 \((N+1)e^{-L/(4H)}\)。乘以任何固定多项式 \(P(\cos\theta)\) 后，频率 \(n>(1-\delta)L\) 依旧至多 \(C_P(N+1)e^{-L/(4H)}\)，因预留了 \(\delta L\) 的差。余弦低段与同次数低段的代数多项式空间相同，正交性及一致范数给其上方所有 Legendre 系数至多 \(C_P(N+1)^2e^{-L/(4H)}\)。由 (3)、(7)，直到最高阶 \(N+\deg P\) 的这些尾项与 \(u_{L,n}\) 配对仍指数小。

因此 \(\mu_L((1-T)P)=0\) 的极限仍是 \(\int(1-T_0)Pg\,d\lambda=0\)，只需对 \(n\le(1-\delta)L\) 使用强收敛。第五节余下推理给 \(\liminf 2m_L/(N+1)\ge1\)，与所取严格亏量矛盾。这就证明 (6)，包括跨过赤道且接近整个纬度区间的 J。

## 七　变差指数也能严格提高，且无需矩强收敛

令 \(c_J=(a+b)/2,\ r_J=(b-a)/2\)，记
\[
 \Theta(\rho)={\rm arcosh}\frac{\cosh\rho+|c_J|}{r_J},\qquad
                 A_J=\inf_{\rho>0}
                         \frac{\sinh\rho}{\Theta(\rho)-\Theta(0)} .
\]
因 \(\Theta'(\rho)<1\)，且比值在零和无穷两端都趋于无穷，故 \(A_J>1\)。若 g 在离 \(c_J\) 最远的端点每个邻域都有质量，则
\[
            \boxed{\displaystyle
                \liminf_{L\to\infty}\frac{\log\|\mu_L\|_{\rm TV}}{L}
                         \ge A_J\Theta(0).}                          \tag{8}
\]
这严格改进只用 \(n<L\) 的 Chebyshev 估计。无需有限支。

反射后可取最远端为南端。任选 \(0<c<A_J\)，令 \(m=\lfloor cL\rfloor\)，在第四节改用节点多项式
\[
 q_L(t)=\frac{T_m((t-c_J)/r_J)}{T_m((-1-c_J)/r_J)}
\]
其中 \(T_m\) 是第一类 Chebyshev 多项式。所有根都在 J 中，故第四节倒数正系数的构造完全适用，根无需等于 \(\mu_L\) 的支点。实段全局模不超过一，J 上至多 \(2e^{-m\Theta(0)}\)。在 \(E_\rho\) 上，
\[
 |z-a|+|z-b|\le |z+r_J|+|z-r_J|+2|c_J|
               \le 2\cosh\rho+2|c_J| ,
\]
第二步用 \(|z+r|+|z-r|\) 关于实 r 凸且偶。故 \((z-c_J)/r_J\) 落在 \(E_{\Theta(\rho)}\)，多项式的模至多
\(2\exp\{m(\Theta(\rho)-\Theta(0))\}\)。于是 (4) 中可换
\(G(\rho)=\exp(\Theta(\rho)-\Theta(0))\) 并允许常数 2，仍有 \(c\log G(\rho)<\sinh\rho\)。第四节构造的 \(T_L\) 因而仍满足 (5) 和南端一致趋一，J 上则有
\[
       \sup_J |T_L|\le2\exp\{-m\Theta(0)+o_{\epsilon\to0}(1)L\}.
\]
若变差指数下极限小于 \(c\Theta(0)\)，先取严格小于的子列，再取 \(\epsilon\) 足够小，对任一固定多项式 P 有 \(\mu_L(T_L P)\to0\)。如第四节即迫使南端一小区间中 g 为零，矛盾。令 \(c\uparrow A_J\) 即得 (8)。

## 八　线性支数的显式恢复上界

令 \(a_0={\rm dist}(0,J)\in[0,1)\)，反射后可令 \(a_0\in J\)。定义
\[
 D_\rho=
 \begin{cases}
    \sqrt{1-a_0^2}\sinh\rho,&a_0\cosh\rho\le1,\\
    \cosh\rho-a_0,&a_0\cosh\rho>1,
 \end{cases}
 \qquad
        C_+(a_0)=\inf_{D_\rho>1+a_0}
                      \frac{\sinh\rho}{\log(D_\rho/(1+a_0))}.
\]
给定任意 g 的全角二范数密度、\(c>C_+(a_0)\)，可用 \(\lceil cL\rceil\) 个 J 内纬圈使 \(Q_L^{1/2}\) 的场误差为 \(O(e^{-\eta L})\)，变差至多 \(e^{C L}\)。对[扩球稿](aperture-1423.md)的合法正则极限根，再加固定有限表即可恢复到原分支上的精确根，故上界也适用于那里的恢复问题。特别 \(J=[0,b]\) 时 \(C_+(0)=e\)，和 (1) 对同一半球起点给出的 \(C(0)\) 之间仍有差距。

证明固定一条使 c 严格大于该比值的椭圆边界 \(\partial E_\rho\)。在上面 \(p_z(X)\) 对复纬度 z 的模不超过 \(\exp(L\sinh\rho)\) 于 \(|X|\le L\)，因为写 \(z=\cos(\theta+\mathrm i\rho)\) 后平面方向的虚部模恰为 \(\sinh\rho\)，再作方位平均。点 \(a_0\) 至该椭圆边界的最短距离为 \(D_\rho\)，对 \(\cos\theta\) 的二次式求最小即可。选一固定小区间 \(J'\subset J\cap[a_0-\delta,a_0+\delta]\)，取 m 个等距点，其中 \(m=\lceil cL\rceil\)。插值余项的围道积分给全实段一致误差至多
\[
       C_\rho e^{L\sinh\rho}
                \left(\frac{1+a_0+\delta}{D_\rho-\delta}\right)^m .
\]
取固定正 \(\delta\) 足够小即指数小。以 g 配对各插值基得到所需权重，等距分母给变差至多 \(e^{C L}\)，如扩球稿第三节。对球内积分只损失 L 的幂，固定实紧集的各阶误差由内估计得到。按该稿同一有限表右逆校正和分支连接，额外误差仍指数小。本段只给足够的线性系数，未证最佳值。
