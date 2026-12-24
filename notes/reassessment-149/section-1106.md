# 第 1106 轮　固定障碍物对的截面检验与两壁压力算子的谱半径

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1069 可达相切](front-1069.md) · [174 正常管](tube-174.md) · [1091 补零与压力](volume-1091.md) · [1092 局部压力](pressure-1092.md)

**纸笔候选定理，待独立逆审。** 固定原题的 \(k>0,d\in S^2\) 和两件几何。下列必要条件只使用几何、入射和辅助有界域的实 Dirichlet 问题，可以在不知道真实压力时检验。严格嵌套 N 的每个允许截面均须通过 (4)、(5)，正常管还有显式的 (7)。互不包含 X 在两张带编号的真壁上须通过 (10)。都允许夹室很厚、深处有大腔、低谱重数任意。辅助截面的选择不改变障碍物或实验。

## 一　单平面波提供的核

记 \(p=e^{ikd\cdot x}\)，\(L=\Delta+k^2\)，\(\Phi_k(x,z)=e^{ik|x-z|}/(4\pi|x-z|)\)。对原题任一件 D 写 \(X_D=\mathbb R^3\setminus\bar D\)，\(\Gamma=\partial D\)，\(U=U_D\) 为真实总场，\(q=\partial_{\nu_D}U\) 用材料外法向，\(Q=|q|\)。将 U 在 D 内补零，有
\[
 LU=q\,dS_\Gamma,\qquad U=p-S_kq,\qquad
 S_kq(y)=\int_\Gamma \Phi_k(y,z)q(z)\,dS_z.
\]
第一式由零迹分部积分，第二式用 \(L\Phi_k=-\delta\) 以及全空间无源出射解为零。特别地材料内 \(S_k q=p\)，无需单层边界算子可逆。任取固定 \(z_0\in D\)，于是
\[
 M_D(y,z)=e^{ikd\cdot(y-z_0)}\Phi_k(z_0,z)-\Phi_k(y,z),\qquad
 U(y)=\int_\Gamma M_D(y,z)q(z)\,dS_z \quad(y\in X_D).                 \tag{1}
\]
这里使用同一纯行波在两个点的精确比值。每件可独立选 \(z_0\)。在任意与 \(\Gamma\) 正距的紧光滑截面 \(\Sigma\subset X_D\) 上定义
\[
      (\mathcal M_{D,\Sigma} f)(y)
                   =\int_\Gamma |M_D(y,z)|f(z)\,dS_z .
\]
它由 \(L^1(\Gamma)\) 紧映入 \(C(\Sigma)\)，因核连续且一致连续。对固定 z，核为零必须同时有
\[
             |y-z|=|z_0-z|,\qquad kd\cdot(y-z_0)\in2\pi\mathbb Z .
\]
这只给出至多可数条圆或点，故对任一 \(0\le f\not\equiv0\)，\(\mathcal M_{D,\Sigma}f>0\) 在 \(\Sigma\) 上面积几乎处处成立，直接用 Fubini 即可。

还要用到 U 不能在任一流体开球内取值于过原点的固定实直线。否则实投影唯一延拓和 \(X_D\) 连通给出全外域同一限制，沿 \(x=rd\) 用 \(U(rd)=e^{ikr}+O(r^{-1})\) 矛盾。尤其 \(Q\not\equiv0\)，也可直接由材料内的表示式看出。

## 二　低于辅助层首根时如何严格传递压力

取有界 Lipschitz 开集 W，可有多分量，\(\partial W=F\sqcup\Sigma\)。两部正距，\(\Sigma\) 光滑，F 除去面积为零的缝外局部光滑。把 \(\lambda_1(W)\) 理解为 \(H^1_0(W)\) 的最低 Rayleigh 商。若 \(\lambda_1(W)>k^2\)，令 \(H_g\) 解
\[
               LH_g=0,\qquad H_g|_F=0,\quad H_g|_\Sigma=g,
 \qquad P_Wg=\partial_{\mathrm{in},W}H_g\big|_{F_{\rm reg}} .          \tag{2}
\]
先取实光滑 g。变分解唯一，因 \(\int(|\nabla v|^2-k^2v^2)\) 在 \(H^1_0(W)\) 上强制。对 \(Lv\le0\)、非负边值的实 \(H^1\) 函数，用负部测试即得 \(v\ge0\)。所以 \(P_W\) 保序。非负数据若在某分量的截面部非零，则该分量内 \(H_g>0\)，其光滑零壁上 \(P_Wg>0\)。这里先得非负，再用 \(\Delta H_g=-k^2H_g\le0\) 的强极小值原理和 Hopf 引理。其余分量可能输出零。

**缝处的范数。** 有 \(|P_Wg|\le\|g\|_\infty P_W1\)，且 \(P_W1\in L^1(F)\)。确实，在避开 \(\Sigma\) 的 F 邻域将 \(H_1\) 向 W 外补零。此延拓局部 \(H^1\)，其 L 为正分布。为核对这一步，取非负紧支光滑试函数 \(\eta\)，支集在该邻域，取非减光滑截断 \(0\le\theta_\epsilon\le1\) 在 \(s\le\epsilon\) 为零、在 \(s\ge2\epsilon\) 为一。用 \(\eta\theta_\epsilon(H_1)\in H^1_0(W)\) 测试，得
\[
 \int_W\big[-\theta_\epsilon(H_1)\nabla H_1\cdot\nabla\eta
       +k^2H_1\eta\theta_\epsilon(H_1)\big]
 =\int_W\eta\theta_\epsilon'(H_1)|\nabla H_1|^2\ge0 .
\]
左侧用支配收敛，零值处梯度几乎处处为零。正分布是局部有限的正测度，在光滑面上由分部积分其密度为 \(P_W1\)。F 紧，故这些光滑面上的密度总积分有限。无需假定法导在缝上连续，也不需证明该测度在缝上为零。

由此 \(P_W:C(\Sigma)\to L^1(F)\) 有唯一有界正延拓。若非负连续数据在某分量的截面部非零，可在其下放置非零非负光滑小函数，故该分量光滑面上的严格正性也保留至面积几乎处处。对 Lipschitz 数据，此延拓与变分解的光滑面法导一致。可在 \(\Sigma\) 上磨光使数据同时一致和在 \(H^1(\Sigma)\) 中收敛，迹提升与强制性给解在 \(H^1(W)\) 中收敛，在每个光滑零面内片再用齐次边界局部正则性。特别地可以用 \(g=|u|_\Sigma\)，此处 \(|u|_\Sigma\) 约定表示模函数在截面上的限制，u 在截面附近光滑。

**严格性。** 若 u 在 W 内满足 \(Lu=0\)，为 \(H^1\) 函数，在 F 零迹，光滑到每个正则面，且在每个内球都没有固定实直线值域，则
\[
                 |\partial_{\mathrm{in},W}u(x)|
                      < (P_W|u|_\Sigma)(x),\qquad x\in F_{\rm reg}.      \tag{3}
\]
这里及下文只对截面上光滑的 u 使用。对每个常相位 \(\alpha\)，\(H_{|u|_\Sigma}-\Re(e^{-i\alpha}u)\) 边值非负，故在 W 内非负。对所有相位即得 \(H_{|u|_\Sigma}\ge |u|\)。若有某个相位达到内点相等，则在该分量恒等，从而 u 在那里值于一条实直线。故差在内部严格正。固定面点 x，选相位使相应实法导为模，差在 x 取零，Hopf 引理即得 (3)。若某分量完全不触及截面，则首根条件与零迹已迫该分量的 u 为零，在使用 (3) 的假设下不会出现。

## 三　N 的截面可以穿过外件

设 \(D\Subset T\)，\(Y=T\setminus\bar D\)。同测时由 Rellich 与唯一延拓，\(U_D=U_T\) 在 \(X_T\)，故 \(U_D=0\) 于 \(\partial T\)。取任一有界连通光滑层 \(\Omega\subset X_D\)，边界为 \(\Gamma\) 与正距的光滑截面 \(\Sigma\)，含 \(\Gamma\) 的整张外领。仅要求 \(\lambda_1(\Omega)>k^2\)。记 \(A=\Sigma\cap Y\)，允许 \(\Sigma\) 与 \(\partial T\) 相切、重合或有很多交线。

层的传递 \(P_\Omega\) 有光滑核 \(P_\Omega(x,y)>0\)，\(x\in\Gamma,y\in\Sigma\)。例如取 \(-L\) 的 Dirichlet Green 核，两端各取向内法导。两张边界彼此正距，离开对角线的局部光滑性给出该表示。Green 核由正源逼近与极小值原理非负，在去极点的连通层内严格正。先在 y 端用 Hopf 得正 Poisson 核，再在 x 端用 Hopf 得上述严格正性。

若同测，则对所有上述选择，
\[
 \begin{split}
 (Bf)(x)&=\int_A P_\Omega(x,y)
                 (\mathcal M_{D,\Sigma}f)(y)\,dS_y,\\
                       &\boxed{\rho(B)>1.}                             \tag{4}
 \end{split}
\]
可取 \(C(\Gamma)\) 或 \(L^1(\Gamma)\) 上的谱半径。若 \(A=\varnothing\)，已由条件排除。否则该核连续，由第一节的圆交集说明对每个 \((x,z)\) 积分核严格正。

证明须注意 \(U_D\) 在 \(\Sigma\setminus Y\) 上未必为零。取 \(V=1_YU_D\) 于层内。它在 \(\partial T\) 两侧以零迹相接，属 \(H^1\)，且 \(|V|_\Sigma\) 为 Lipschitz 数据，等于 \(1_A |U_D|_\Sigma\)。令 \(H=H_{|V|_\Sigma}\)。在 \(\Omega\cap Y\) 内 \(H\ge |U_D|\)。具体可将 \((\Re(e^{-i\alpha}U_D)-H)_+\) 限于 \(\Omega\cap Y\) 测试。它在 \(\Gamma,\partial T,\Sigma\) 的相应部分均为零，H 在闭层连续，故先减 \(\epsilon>0\) 再取正部得到内紧支函数，令 \(\epsilon\downarrow0\) 即得 \(H^1_0(\Omega\cap Y)\) 测试，首根由零延拓控制。这里未对 \(\Sigma\cap\partial T\) 用横截假设。也可直接用 [1091 §二](volume-1091.md) 的 \(L|V|\ge0\) 与层内比较。

上面 H 的连续性可将其拆为同边值的调和延拓与零迹的 Poisson 解。前者在光滑闭层连续，后者的负拉普拉斯为 \(k^2H\in L^2\)，故属 \(H^2(\Omega)\)，在三维连续。在 \(\Gamma\) 附近的整领，V 就是 \(U_D\)。按 (3) 的严格性论证和 (1)，
\[
                   Q(x)<\partial_{\mathrm{in},\Omega}H(x)
                         \le (BQ)(x) \quad (x\in\Gamma).
\]
连续差在紧壁有正最小值，故 \(BQ\ge(1+\epsilon)Q\) 对某个 \(\epsilon>0\) 成立。迭代和谱半径公式给 (4)，不要求真实 q 处处非零。

令 h 满足 \(Lh=0\) 于 \(\Omega\)，在 \(\Gamma\) 取 1、在 \(\Sigma\) 取 0。写 \(\Lambda=-\partial_{\nu_\Omega} h|_\Sigma>0\)，此处用层的外法向。Green 恒等式给 \(\int_\Gamma P_\Omega(x,y)\,dS_x=\Lambda(y)\)。积分上面的严格压力不等式并除以 \(\|Q\|_1>0\)，得
\[
          \boxed{\quad 1<\sup_{z\in\Gamma}\int_A
                          \Lambda(y)|M_D(y,z)|\,dS_y .\quad}            \tag{5}
\]
可将几张合格截面的 B 作逐行凸组合。权重为 \(\Gamma\) 上连续非负函数，逐点相加为一，所得算子仍满足 (4)，因为每行压住同一个 Q。此时各截面可用不同的材料内点。

## 四　正常管上无未知压力的截面积下界

取 \(\Sigma_t=\{x+t\nu_D(x):x\in\Gamma\}\)，要求 \(0\le t\le a\) 闭正常管单射、无焦点且 t 为到 \(\bar D\) 的距离。记 \(dS_t=J(x,t)dS_0\)，\(\kappa_i(t)\) 为当前面主曲率。取
\[
 b^2=k^2+\sup_{x,t}
   \left[\frac{(\kappa_1(t)-\kappa_2(t))^2}{4}
                   +\sqrt J\,\Delta_{\Sigma_t}(J^{-1/2})\right]_+ .
\]
若 \(ba<\pi\)，则在开管 \(\Omega\) 取
\[
        \chi=J^{-1/2} f(t),\qquad f(t)=\frac{\sin(b(a-t))}{b}.
\]
记 \(m=\partial_t\log J\)，有 \(m'=-(\kappa_1^2+\kappa_2^2)\)，且 \(\Delta=\partial_t^2+m\partial_t+\Delta_{\Sigma_t}\)。代入得
\[
 L\chi=J^{-1/2}
 \left[f''+\left(k^2+\frac{(\kappa_1-\kappa_2)^2}{4}
               +\sqrt J\,\Delta_{\Sigma_t}(J^{-1/2})\right) f\right]
 \le0 .                                                                \tag{6}
\]
这里切向 Laplace 作用在当前面上的 Jacobian 因子，不能把它当常数略去。以层内正首模 \(\phi\) 测试，
\[
 (\lambda_1-k^2)\int_\Omega \phi\chi
       =\int_\Omega\phi(-L\chi)-\int_{\partial\Omega}\chi\partial_{\nu_\Omega}\phi
       >0 ,
\]
因内壁 \(\chi=f(0)>0\)、首模外法导负。故此层满足第三节条件。由比较 \(\chi\ge f(0)h\)，二者在 \(\Sigma_a\) 都为零，于是
\[
             f(0)\Lambda\le -\partial_{\nu_\Omega}\chi|_{\Sigma_a}
                             =J(\cdot,a)^{-1/2}.
\]
令 \(r_0=\operatorname{dist}(z_0,\Gamma)\)。在末面 \(|M_D|\le(a^{-1}+r_0^{-1})/(4\pi)\)，代入 (5) 给出
\[
 \boxed{\quad \int_{\Sigma_a\cap Y}J^{-1/2}\,dS_a
       > \frac{4\pi a r_0}{a+r_0}\,\frac{\sin(ba)}b .\quad}              \tag{7}
\]
可选最大内切球球心为 \(z_0\)。这约束每张合格的**实际截面**，不要求通往它的同一条法线始终在 Y 中。若只有未加权面积，可再乘 \(\min_{\Sigma_a}\sqrt J\) 得下界。一般曲面的 (5) 保留了 d 和复核抵消，(7) 为舍去这些信息的简化式。

## 五　X 的两张真壁必须带编号

设 \(D_1,D_2\) 互不包含，\(j=3-i\)，\(\Gamma_i=\partial D_i\)，\(X_i=X_{D_i}\)，\(U_i=U_{D_i}\)，\(q_i=\partial_{\nu_{D_i}}U_i\)。记 G 为 \(X_1\cap X_2\) 的无界连通分量，
\[
 Y_i=X_i\setminus\bar G,\qquad
 C=\Gamma_1\cap\Gamma_2\cap\bar G,\qquad
 H_i=\Gamma_i\setminus\bar G,\qquad
 P_i=(\Gamma_i\cap\bar G)\setminus\Gamma_j .
\]
这里 \(P_i\) 是公开面，算子 \(P_W\) 仍用开集下标。\(Y_i\) 有界且非空，因 \(D_j\setminus\bar D_i\ne\varnothing\)。假设同测，则 \(U_1=U_2\) 于 G。下文使用 [1069 §一](front-1069.md) 的**可达**相切排除，故 C 至多为有限条光滑横交闭曲线，面积为零。若几何已有可达相切，则相异同测已在该步排除。

作为各自空间中的分解，有
\[
        \Gamma_i=H_i\sqcup P_i\sqcup C,\qquad
        \partial Y_i=H_i\sqcup P_j\sqcup C.                              \tag{8}
\]
逐点理由如下。

* 在 \(H_i\) 处有整球避开 \(\bar G\)，因此 \(Y_i\) 在该球恰等于 \(X_i\)，无论另一壁如何进入此球。在 \(P_i\) 处另一实体有正距，因为材料内部不能碰 \(\bar G\)。局部 \(X_i\) 半盒连通且遇 G，故全在 G。这里 \(Y_i\) 不出现，而 \(Y_j\) 在盒内就是 \(D_i\) 的那一侧。
* 在 C 处以两壁的光滑定义函数为两个坐标，流体侧取正。正正象限局部连通且遇 G，故全在 G。\(Y_i\) 对应第 i 坐标正、第 j 坐标负的象限。因此 C 落在两份边界上，两份均为 Lipschitz 角域。没有其他边界点，因为 \(\partial G\subset\Gamma_1\cup\Gamma_2\)，而在 \(X_i\) 内 \(Y_i\) 的相对边界只能来自 \(\partial G\)。

**隐藏重合不删去。** 在空间里 \(H_1\cap H_2=(\Gamma_1\cap\Gamma_2)\setminus\bar G\) 未被上述可达定理控制。无需假定它为零面积、有限条线，甚至无需区分重合开片与更一般的闭接触集。若 \(x\in H_1\cap H_2\)，行 \((1,x)\) 属于第一份边界，行 \((2,x)\) 属于第二份边界，各按本壁面积计量。每一行只计算本件的隐藏法导，不把它们相等、相消或只留一份。同样，\(Y_1\cap Y_2\) 中可以有整个隐藏流体口袋，两份解在其中分别保留。

在 \(H_i\) 上 \(U_i\) 从 \(Y_i\) 取零迹，向域内法导为 \(q_i\)。在 \(P_j\) 上 \(U_i\) 在整球内光滑，从 G 侧与 \(U_j\) 相同，故在此零迹且向 \(Y_i\) 内的法导为 \(-q_j\)。在 C 处由本壁零迹即可。综上 \(U_i|_{Y_i}\in H^1_0(Y_i)\)，且
\[
 |\partial_{\mathrm{in},Y_i}U_i|=
 \begin{cases}
 |q_i| &\text{在 }H_i,\\
 |q_j| &\text{在 }P_j .
 \end{cases}                                                           \tag{9}
\]
这一步只在 G 使用两场相同。

## 六　X 的联合谱半径

在各个 \(Y_i\) 内任选光滑紧内核 \(K_i\Subset Y_i\)，为有界光滑开集的闭包，允许多分量。令
\[
 \Sigma_i=\partial K_i,\qquad W_i=Y_i\setminus K_i,\qquad
                           \lambda_1(W_i)>k^2 .
\]
这种选择总存在。先取紧集使余下体积足够小，再取支于 \(Y_i\) 且在该紧集上为一的光滑截断，在 \((0,1)\) 中取正则水平作内核边界。Faber–Krahn 给余域的首根条件。此存在性论证不对原件取任何极限。任意满足条件的内核均可用，不限定余域薄厚。

令
\[
 \mathscr E=L^1(\Gamma_1,dS_1)\oplus L^1(\Gamma_2,dS_2),\qquad
 R_i f_i=P_{W_i}\mathcal M_{D_i,\Sigma_i}f_i
           \quad\text{在 }\partial Y_i\setminus C .
\]
两个材料内点各自固定。依据 (8) 在带编号的行上定义正算子
\[
  (\mathcal B f)_i(x)=
   \begin{cases}
      (R_i f_i)(x) &x\in H_i,\\
      (R_j f_j)(x) &x\in P_i .
   \end{cases}
 \qquad\qquad \boxed{\rho_{\mathscr E}(\mathcal B)>1\quad\text{若同测}.}  \tag{10}
\]
不对 C 赋予任何面质量。输出的重排保 \(L^1\) 范数，因为各 \(R_i\) 的两块光滑面恰用一次，隐藏重合也按两个标签各用一次。第一、二节给紧性和非负性。对每个给定的输入块，非零非负输入在它的截面上给出几乎处处严格正的连续数据。于是所有连到该截面的余域分量都给出严格正的正则面输出。若同测，每个余域分量均需连到截面，否则零迹和首根条件使 \(U_i\) 在该分量为零。这里不宣称 \(\mathcal B\) 对只在一张壁上非零的输入就使全部行严格正。

令 \(\mathbf Q=(|q_1|,|q_2|)\)。由 (3)、(9)、(1) 和保序性，在对应的每个正则面上
\[
 \big|\partial_{\mathrm{in},W_i}U_i\big|
         <P_{W_i}|U_i|_{\Sigma_i}
         \le R_i|q_i| .
\]
故 \(\mathcal B\mathbf Q>\mathbf Q\) 在两份面积测度下几乎处处。这里不能用紧壁上差的正最小值，因缝附近未给一致间隙。

**严格谱半径的直接证明。** 若 \(\rho(\mathcal B)\le1\)，则对 \(0<t<1\)，在对偶 \(L^\infty\) 直和上有范数收敛的正列和
\[
        g_t=\sum_{n=0}^\infty t^n(\mathcal B^*)^n\mathbf 1,
        \qquad
        \langle g_t,\mathbf Q\rangle
                    \ge\|\mathbf Q\|_1/(1-t).
\]
收敛由谱半径公式，右式由迭代保序。故 \(\|g_t\|_\infty\to\infty\)。写 \(w_t=g_t/\|g_t\|_\infty\)，则
\[
       w_t=\mathbf 1/\|g_t\|_\infty+t\mathcal B^*w_t .
\]
紧算子的伴随紧，亦可由第一节连续核一致逼近为有限秩核、再复合有界算子直接得到。沿 \(t\uparrow1\) 的子列右侧范数收敛，得到非负、范数一、\(\mathcal B^*w=w\) 的 w。于是
\[
         0=\langle w,\mathcal B\mathbf Q-\mathbf Q\rangle>0,
\]
矛盾。此证无需不可约性或缝上法导的连续性。对有限多个 (10) 按行取非负可测权重、逐行相加为一，仍为正紧算子并满足同一严格不等式。

## 七　判据的边界

对固定几何找到任一合格的选择使谱半径至多一，或在 N 中违反 (5)、(7)，即排除同测。证明的两个关键输入分别是每个真实场在任何开球都没有固定实相，以及整个入射项可用同一真实压力和一个材料内点消去。任意夹层本征函数一般不满足后一个输入。X 必须让公开压力进入另一份余域的估计，若只估计一件的隐藏压力，右边仍需其整壁压力，不能直接约掉。

尚未证明任意候选几何总有一个能排除它的截面或内核。特别是辅助层的首根靠近 \(k^2\) 时正传递可能很大，取模也舍去了相位抵消。以上为固定对的必要条件，未给出全称唯一性或连通反例。没有使用数值证据或局部形式化替代任何一步。
