# 第四十二轮　用一张物理壁的法向数据构造严格证书

[完整拼接](round-thirty-eight-assembly.md) · [一阶半正定二择](round-forty-one-cross.md) · [近零提取](round-forty-one-dual.md) · [壁面微分算子](differential-core.md)

第 1 至 4 节由 Danus 文本审稿通过。[事实 85645dee9fe29552](../../experiments/danus/signed-runs/round42-normal/85645dee9fe29552.md) · [核验 018a74821d62513e](../../experiments/danus/signed-runs/round42-normal/verification.json) · [入图回执](../../experiments/danus/signed-runs/round42-normal/receipt.json)。第 5 至 6 节为未另送审的书面推论。下列 PDE 论证未经 Lean 内核验证。

**结论。** 对固定的两个候选障碍和固定频率，在任一张原壁上都可以测试一个实二次型。只要第 3 节有界区域的能量不等式成立，所有实方向都不可能同测。该不等式允许等号，严格性由外部出射解只能在球面零阶模式取等给出。第 4 节进一步用壁面几何及完整拼接空间的法向密度直接检验，不求外部散射解。第 2 节把密度上得到的严格证书转成上一轮原远场矩阵的严格证书，允许内 Dirichlet 共振。

这些是**充分条件**。尚未证明对每一对不同的光滑障碍都能满足其中一条。检验使用候选几何确定的完整拼接空间，实测的一束远场本身没有给出该空间。

## 1　固定候选和法向压力检验

设 \(k>0\)，两个有界、非空、连通、光滑的三维声软域 \(D_1,D_2\) 不同，外域各自连通。同测仍指同一束 \(e^{ikd\cdot x}\) 入射，\(d\) 为实单位向量，总场零 Dirichlet 迹，散射场满足 Sommerfeld 条件，按 \(e^{ikr}/r\) 归一的全方向复远场相同。令 \(G\) 为公共外域的无界分支，\(K=\mathbb R^3\setminus\overline G\)。前驱已经排除 \(K\) 不连通、存在暴露共同开片及完整拼接维数为零的情形。

取[事实 d2bdc43b5f38550b](../../experiments/danus/signed-runs/round38-joint/d2bdc43b5f38550b.md)中的完整复拼接空间 \(E\simeq\mathbb C^m\)，\(m>0\)。具体地，令 \(X_i\) 为外域，\(W_i\) 是 \(K\cap X_i\) 上 \(H^1_0\) 弱 Dirichlet 核元的零延拓，\(q_i\) 是整张原壁 \(\Gamma_i=\partial D_i\) 上的光滑密度，\(P=-\Delta-k^2\)。要求
\[
 PW_i=-q_i\delta_{\Gamma_i}\quad\text{在 }K,\qquad
 P(W_1-W_2)=-q_1\delta_{\Gamma_1}+q_2\delta_{\Gamma_2}
 \quad\text{在 }\mathbb R^3 .
\]
不需要两体嵌套、交线规则或指定室重数。任选一体 \(D\)，记 \(\Gamma=\partial D\)，\(\nu\) 指向实体外部，\(H=\operatorname{div}_\Gamma\nu\) 为主曲率之和。用行函数记对应密度 \(q\)，使 \(qz\) 表示坐标 \(z\in\mathbb C^m\) 的密度。记
\[
 f=S_D^+q|_D,\quad p_j=\partial_jf/(ik),\quad
 u=\gamma f,\quad v_j=\gamma p_j,\quad n=\sum_j\nu_jv_j .
\]
这里 \(S_D^+\) 的核为 \(e^{ik|x-y|}/(4\pi|x-y|)\)，\(\gamma\) 从有界内侧取值。前驱给出 \(z\mapsto fz\) 单射，特别地 \(z\mapsto qz\) 单射。令 \(\Lambda\) 为外域出射 Dirichlet 到法导算子，法导仍沿 \(\nu\)。

定义
\[
 \mathcal L q=Hq+\sum_j\nu_j\Lambda(\nu_jq),\qquad
 P_h=\operatorname{Herm}\int_\Gamma h q^*\mathcal L q ,
 \qquad \operatorname{Herm}A=(A+A^*)/2 .
\]
**若存在实光滑 \(h\) 使 \(P_h\succ0\)，则任何实方向都不匹配。** 直接的物理原因是匹配总场 \(U\) 的法导 \(qz\) 满足
\[
                  \mathcal L(qz)=-ik(d\cdot\nu)qz.
\]
事实上 \((\partial_j-ikd_j)U\) 纯出射，边界值为 \(\nu_jqz\)。沿法线微分、乘 \(\nu_j\) 并求和，利用 \(\partial_{\nu\nu}U=-H\partial_\nu U\) 即得。实部逐点为零给出矛盾。

[早期微分核](differential-core.md)已导出一阶微分在密度上的精确表达，[第三十七轮](round-thirty-seven-skew.md)使用两个不同方向之间的反对称差。本轮取法向收缩的实部，保留变权 \(h\)，并把它转成原矩阵的正定余量。

## 2　共振时也能把密度证书送回远场矩阵

按[事实 aa5b8f07c45e8026](../../experiments/danus/signed-runs/round41-cross/aa5b8f07c45e8026.md)写 \(B=-G_Du,\ T_j=-G_Dv_j\)，其中 \(G_D\) 取出射外 Dirichlet 解的远幅。置
\[
 R=[B,-T_1,-T_2,-T_3],\qquad R_b=[f,-p_1,-p_2,-p_3] .
\]
函数列的伴随使用球面、壁面或体积 \(L^2\) 内积。对任意厄米 \(m\) 阶矩阵 \(X,Y_1,Y_2,Y_3\) 记
\[
 \mathcal A=\begin{pmatrix}
 X&Y_1&Y_2&Y_3\\Y_1&X&0&0\\Y_2&0&X&0\\Y_3&0&0&X
 \end{pmatrix}.
\]
所求为 \(Z\succ0\)，对全部 \(\mathcal A\) 都有
\(\operatorname{tr}(Z\mathcal A)=\operatorname{tr}(R^*R\mathcal A)\)。
同测时 \(T_jz=d_j Bz\)，取 \(X=zz^*,Y_j=d_jX\) 就给出非零半正定 \(\mathcal A\) 且成本为零，与严格性冲突。

### 2.1　从法向压力得到密度证书

在 \(f,p_j\) 各列张成的有限维体内场空间上定义
\[
 \mathcal U w=\partial_\nu w-\Lambda\gamma w .
\]
这在内共振时依然有定义，输入是整个内场。由单层法导内减外的跳量，
\[
 \mathcal U f=q,\qquad
 t_j=\mathcal U p_j=
 \frac{\nabla_{\Gamma,j}q-H\nu_jq-\Lambda(\nu_jq)}{ik},
 \qquad \sum_j\nu_j t_j=\frac{i}{k}\mathcal Lq .
\]
混合 Hessian 的跳量是 \(q\) 的切导，双法向跳量为 \(-Hq\)。导数的值迹内减外为 \(\nu_jq\)，故须从导数的法导跳量中减去 \(\Lambda(\nu_jq)\)。

令 \(R_q=[q,-t_1,-t_2,-t_3]\)。在此行中用
\(t'_j=t_j-i\tau h\nu_j q\) 代替 \(t_j\)，得到 \(R'_q\)。各交叉项 \(q^*t_j+t_j^*q\) 保持不变，四个列块的 Gram 矩阵之和减少了
\[
 D_\tau=\frac{2\tau}{k}P_h-\tau^2\int_\Gamma h^2 q^*q .
\]
取足够小的 \(\tau>0\)，使 \(D_\tau\succ0\)。记 \(\operatorname{diag}_4\) 为相同矩阵的四个对角副本，则
\[
 Z_q=(R'_q)^*R'_q+\tfrac14\operatorname{diag}_4(D_\tau),\qquad
 Z_b=R_b^*(I-\alpha\mathcal U^*\mathcal U)R_b+\alpha Z_q
\]
分别是 \(R_q\) 和 \(R_b\) 的严格证书，其中 \(\alpha>0,\ \alpha\|\mathcal U\|^2\le1\)。第二个等式只用 \(\mathcal U R_b=R_q\)。

### 2.2　由体积成本构造远场证书

由 Rellich 和外 Dirichlet 唯一性，在 \(B,T_1,T_2,T_3\) 的联合列空间上有一个线性算子 \(C\)，把这四列分别读成 \(u,v_1,v_2,v_3\)。该空间有限维，在正交补上把 \(C\) 定义为零。此处不以值迹反求内场。

设 \(\lambda=x\cdot\nu\)，令 \((e_0,e_1,e_2,e_3)=CR\mathcal A\)。精确恒等式为
\[
 \operatorname{tr}(R_b^*R_b\mathcal A)
  =\Re\int_\Gamma\left[
  e_0\lambda u^*+\sum_j e_j\left(
   \lambda v_j^*-2x_jn^*-\frac{2i}{k}\nu_j u^*\right)\right].             \tag{1}
\]
为核对符号，写 \(V=\sum p_jXp_j^*,\ F=fXf^*\)。Green、应力张量和三条守恒流分别给
\[
\begin{aligned}
 \int_D(V-F)&=\Re\int_\Gamma(i/k)nXu^*,\\
 \int_D(-V+3F)&=\int_\Gamma\left[
  2\Re\sum_jx_j nXv_j^*-\lambda(\sum_j v_jXv_j^*-uXu^*)\right],\\
 \int_D\Re(p_jY_jf^*)&=\Re\int_\Gamma x_jnY_ju^* .
\end{aligned}
\]
第二式使用散度为零的张量 \(2\Re(p_\ell Xp_j^*)-\delta_{\ell j}(V-F)\)，第三式使用散度为零的流 \(\Re(p_\ell Y_jf^*)\)。第二式加第一式的两倍，再减第三式求和的两倍。代入 \(e_0=uX-\sum v_jY_j,\ e_j=uY_j-v_jX\)，便是 (1)。这里 \(\mathcal A\) 不必半正定。

把 (1) 右侧写成 \(\Re\operatorname{tr}(V_0^*R\mathcal A)\)，即用 \(C^*\) 作用到括号中各乘子的伴随所组成的行。最后取
\[
 \boxed{\quad Z=(R-\epsilon V_0)^*(R-\epsilon V_0)
                    +2\epsilon Z_b-\epsilon^2 V_0^*V_0 .\quad}
\]
只需 \(\epsilon>0\) 足够小使后两项之和严格正定。按 (1) 展开，所有箭形矩阵上的成本精确不变。这一步同样适用于以后构造的任意严格密度证书。

## 3　只在有界区域验证非严格实能量不等式

任取严格包住所选实体 \(D\) 的球 \(B_{R_0}\)。不要求它包住另一个实体。记 \(\Omega=B_{R_0}\setminus\overline D\)，\(S_{R_0}=\partial B_{R_0}\)。若对全部 \(z\in\mathbb C^m\) 和所有在 \(\Gamma\) 上有迹 \(\nu qz\) 的 \(b\in H^1(\Omega;\mathbb C^3)\) 成立
\[
 \boxed{\quad
 \int_\Omega(|\nabla b|^2-k^2|b|^2)
       +\frac1{R_0}\int_{S_{R_0}}|b|^2
       \ \ge\ \int_\Gamma H|qz|^2 ,
 \quad}                                                               \tag{2}
\]
则 \(P_{-1}\succ0\)。拼接方程为实线性方程的复化，选实基后 (2) 只需检验实数据。注意 (2) 也包括 \(z=0\) 的全部零内迹扰动。有负能量的这种扰动时本检验无效。

**严格性。** 取 \(b_j\) 为边值 \(\nu_j qz\) 的真实出射解。在外球上，出射 DtN 实部至多为 \(-1/R_0\) 乘恒等，取等只可能是球谐零阶。直接核对如下。角阶 \(N\) 的径向出射解写成 \(w(r)/r\)，令 \(\mu=N(N+1)\)。由
\[
 w''+(k^2-\mu/r^2)w=0
\]
得到 \(w=e^{ikr}\sum_{j=0}^N b_jr^{-j}\)，相邻系数比为 \((j(j+1)-\mu)/(2ik(j+1))\)。故 \(|w|^2=\sum_{j=0}^N c_jr^{-2j}\)。令 \(F=|w|^2\)，则
\[
 F'''+4(k^2-\mu/r^2)F'+4\mu F/r^3=0,\qquad
 \frac{c_{j+1}}{c_j}=\frac{(2j+1)(\mu-j(j+1))}{2(j+1)k^2}.
\]
于是所有系数为正，\(N>0\) 时 \(F'<0\)，故 \(\Re(w'/w-1/r)<-1/r\)。

对 \(z\ne0\)，三分量不可能同时取等。否则三者在球外都是同一单极子的常数倍，由外域去掉球心后仍连通及唯一延拓，这一公式在整个去心外域成立。至少一分量非零。除至多一个球心点外，该向量在整壁上不消失，又恒在同一复直线上。由 \(\gamma b=\nu qz\) 和连续性，整壁法线都在同一直线上，与各方向都有支撑点矛盾。因此，对这组三分量的 Green 公式给
\[
 -\Re\sum_j\int_\Gamma\overline{\nu_j qz}\Lambda(\nu_jqz)
 >
 \int_\Omega(|\nabla b|^2-k^2|b|^2)
 +\frac1{R_0}\int_{S_{R_0}}|b|^2 .
\]
内壁相对于 \(\Omega\) 的外法向为 \(-\nu\)，这给出左边的负号。与 (2) 合并即得 \(P_{-1}\succ0\)。

## 4　用壁面角频率直接保证条件 (2)

以球心为原点。只在本节及后面的角频率推论中，假定所选壁是正径向图 \(\rho(\omega)\omega\)，且 \(R_0-s\le\rho\le R_0-a\)，其中 \(0<a\le s<R_0\)。令
\[
 J=(\nu\cdot\omega)^{-1},\quad g=\rho\nu qz,\quad
 \eta=1-\tfrac12(1+\theta^{-1})k^2s^2>0,\quad
 c=\sup_\Gamma(HJ-\rho^{-1})+(1+\theta)k^2s
\]
其中 \(\theta>0\)。令 \(\Pi_{\ge l}\) 为单位球各分量的 \(l\) 阶及以上球谐投影，\(l\ge1,\ \sigma=l(l+1)/R_0^2\)。若全部 \(z\) 都满足
\[
 \boxed{\quad
 \|\Pi_{\ge l}g\|_2^2
 \ \ge\ c\left(\frac{s}{\eta}+\frac1{a\sigma}\right)\|g\|_2^2 ,
 \quad}                                                              \tag{3}
\]
则 (2) 成立。这里测试的是三分量向量 \(\rho\nu qz\)，球谐变量在**物理壁的径向参数球**上，与远幅的观测角不同。

证明取 \(w=rb\)，则 \(w(\rho(\omega),\omega)=g(\omega)\)。因 \(dS=\rho^2J\,d\omega\)，式 (2) 右边为 \(\int_{S^2}HJ|g|^2\,d\omega\)。左边径向分部后恰为
\[
 \int_{S^2}\left[\frac{|g|^2}{\rho}+
 \int_{\rho}^{R_0}
  (|\partial_r w|^2+r^{-2}|\nabla_\omega w|^2-k^2|w|^2)\,dr\right]d\omega .
\]
记 \(E_r=\int|\partial_r w|^2\,dr\,d\omega\)。沿每条半径从 \(\rho\) 出发，用 Cauchy 和 Young 不等式得
\[
 \int |w|^2\,dr\,d\omega\le
    (1+\theta)s\|g\|_2^2+(1+\theta^{-1})s^2 E_r/2 .
\]
只保留共同外层 \(R_0-a<r<R_0\) 的角能量。若
\(E_t=\int_{R_0-a}^{R_0}\|\Pi_{\ge l}w(r)\|_2^2\,dr\)，
则 (2) 左减右至少为 \(\eta E_r+\sigma E_t-c\|g\|_2^2\)。外层每个半径有 \(\|w(r)-g\|_2\le\sqrt{s E_r}\)。平均后
\[
 \|\Pi_{\ge l}g\|_2\le\sqrt{sE_r}+\sqrt{E_t/a},
 \qquad
 \eta E_r+\sigma E_t\ge
       \frac{\|\Pi_{\ge l}g\|_2^2}{s/\eta+1/(a\sigma)} .
\]
这就证明充分性。对 \(H^1\) 场可用光滑逼近或几乎处处径向切片的绝对连续性。

## 5　全谱加权和与小面积集合上的密度上界

本节为第 4 节推论。令 \(\Pi_n\) 投影到恰好 \(n\) 阶，写
\(\bar w=a^{-1}\int_{R_0-a}^{R_0} w(r)\,dr\)。
同样的估计把 (2) 左减右下界改写成
\[
 \frac{\eta}{s}\|\bar w-g\|_2^2
  +\frac a{R_0^2}\|\nabla_\omega \bar w\|_2^2-c\|g\|_2^2 .
\]
逐个球谐系数对 \(\bar w\) 配方。若全部 \(z\) 满足
\[
 \sum_{n\ge1}
 \frac{\|\Pi_n g\|_2^2}{s/\eta+R_0^2/[a n(n+1)]}\ \ge\ c\|g\|_2^2 ,
                                                                    \tag{4}
\]
则 (2) 依然成立。权重单调，故 (3) 蕴含 (4)。

反过来，取任意一张这种物理壁上的真实平面波总场法导 \(q_{\rm phys}\)，令 \(g=\rho\nu q_{\rm phys}\)。即使没有另一张壁，仍有 \(\Re\int \overline{q_{\rm phys}}\mathcal L q_{\rm phys}=0\)。于是第 3 节严格不等式应用于真实的三个出射解，给
\[
 \frac{\eta}{s}\|\bar w-g\|_2^2
   +\frac a{R_0^2}\|\nabla_\omega \bar w\|_2^2<c\|g\|_2^2 .             \tag{5}
\]
特别地，(4) 对此单个 \(g\) 必严格反向。

考虑一列壁和频率，允许入射方向逐项变化。假设存在参考半径 \(R_*\)，满足
\[
 kR_*\to\infty,\qquad
 k\|\rho-R_*\|_\infty\to0,\qquad k^{-1}\sup_\Gamma(HJ)^+\to0 .
\]
取 \(\delta\downarrow0\) 足够慢，使后两项都是 \(o(\delta)\)，置 \(R_0=R_*+\delta/k\)，令 \(a=R_0-\max\rho,\ s=R_0-\min\rho,\ \theta=\delta\)。则 \(a,s\sim\delta/k,\ \eta\to1,\ c\le(1+o(1))k\delta\)。令 \(K_*=kR_*\)，将 \(g\) 归一到单位范数，(5) 给
\[
 \|g-\bar w\|_2\le(1+o(1))\delta,\qquad
 \|\nabla_\omega\bar w\|_2\le(1+o(1))K_* .
\]
于是任意 \(\kappa>1\) 时，\(l\sim\kappa K_*\) 以上的能量分数至多为 \(\kappa^{-2}+o(1)\)。另对任意可测集合 \(A\subset S^2\)，当 \(0<t=K_*^2|A|/(4\pi)\le1\) 时，有绝对常数 \(C\) 使
\[
 \int_A |g|^2\le C\,t(1+|\log t|)+O(\delta^2).                         \tag{6}
\]
事实上取 \(N=\lceil K_*/\sqrt t\rceil\)，则 \(\|\Pi_{>N}\bar w\|_2^2\le C t\)。低阶用球谐加法公式和 Cauchy 不等式，
\[
 \|\Pi_{\le N}\bar w\|_\infty^2
 \le
 \left(\|\bar w\|_2^2+K_*^{-2}\|\nabla_\omega\bar w\|_2^2\right)
 \sum_{n=0}^N\frac{2n+1}{4\pi(1+n(n+1)/K_*^2)}
 \le C K_*^2(1+|\log t|).
\]
最后一步在 \(K_*\) 处分段，后半段按调和级数估计。乘以面积、加回高阶和误差即得 (6)。该推论不需要统一的高阶曲率导数界。它控制的是 \(d\omega\) 下的 \(|\rho q_{\rm phys}|^2\)，换成壁面面积时须保留 \(J\)。

特别地，若某列候选对在上述一张壁上，每个非零拼接组合都在面积 \(o(K_*^{-2})\) 的角集合上保有固定正能量分数，则这列候选从某项起全部排除。角集合可随组合改变，只需面积上界和正分数下界一致。

## 6　严格高重数例及与旧排除的比较

本节是非空性例证，未另送审。下述例子在原问题的真实完整拼接空间上满足 (3)，允许任意大的重数。它们也能由旧的内部常模必要条件排除，故不据此宣称扩大了所有已知结果的并集。

### 6.1　单一高角阶的整个球壳谱簇

取 \(k=1\)，内体为半径 \(r\in(3,4)\) 的球。固定任意整数 \(L\ge13\)。对角阶 \(j\)，径向解乘半径后记为 \(y\)，从内壁出发解
\[
 y''(x)+\left(1-\frac{j(j+1)}{x^2}\right)y(x)=0,\qquad
 y(r)=0,\quad y'(r)=1 .
\]
令 \(b_{j,p}(r)\) 为 \(r\) 之后第 \(p\) 个零点。零点存在且简单，前者由远处系数趋于 1 及 Sturm 比较，后者由 ODE 唯一性。零点随 \(r\) 实解析。取外体半径为 \(b=b_{L,1}(r)\)。

可以选择 \(r\) 令全夹层本征空间恰是这个角阶的 \(2L+1\) 个模态。事实上，\(b_{j,1}\) 随 \(j\) 严格递增，由严格 Sturm 比较即得。对任何固定 \(j,p\)，平移 \(x=r+t\) 后方程系数在每个固定 \(t\) 区间上一致趋于 1，故 \(b_{j,p}(r)-r\to p\pi\) 当 \(r\to\infty\)。所以 \(p>1\) 各支都不与 \(b_{L,1}\) 恒同。在 \((3,4)\) 去掉可数个离散集即可。

严格嵌套时只有一个非空夹层。其两壁法导及零延拓自动满足拼接分布式，反之每个拼接元都由夹层解唯一决定。内壁的 \(qz\) 因而恰好遍历 \(L\) 阶球谐空间，非零比例由径向初值保证。取
\[
 R_0=r+\tfrac15,\quad s=a=\tfrac15,\quad\theta=1,\quad l=12 .
\]
则 \(\eta=24/25,\ c=1/r+2/5,\ \sigma\ge156/(4.2)^2\)，因此
\[
 c\left(\frac{s}{\eta}+\frac1{a\sigma}\right)
 \ \le\ \left(\tfrac13+\tfrac25\right)
     \left(\tfrac{5}{24}+\frac{5(4.2)^2}{156}\right)<0.57.
\]
而 \(g=r\omega qz\) 只有 \(L-1,L+1\) 两阶，故 (3) 左边恰为 \(\|g\|_2^2\)。这给出了严格余量，且 \(m=2L+1\) 无上界。

### 6.2　允许失去球对称，同时保持完整重数

对每个固定的种子，(3) 带正余量这一结论在两张壁的充分小光滑图扰动下保持。这里 \(s,a\) 按新的最小、最大半径重取。若否，将违反 (3) 的夹层模态用体积 \(L^2\) 范数归一并拉回原夹层。固定域的 Dirichlet 估计对收敛到原算子的光滑系数扰动给一致高阶 Sobolev 界，紧嵌入得一子列连同法导收敛到种子上的单位模态。其内壁法导不为零，违反种子的严格余量。此论证也允许重数下降。

若希望频率和重数都保持，可把内壁沿任意给定光滑函数作一参数扰动，同时在外壁用有限个实参数校正。下面说明为什么这里有足够的参数。取 \(L\) 阶实球谐正交基 \(Y_\alpha\)。各实乘积
\(\{Y_\alpha Y_\beta:\alpha\le\beta\}\)
线性无关。它们的张成空间旋转不变，包含
\[
 |(\omega_1+i\omega_2)^L|^2=(1-\omega_3^2)^L
\]
的全部旋转。记 \(I_{m,n}=\int_{-1}^1 (1-t^2)^m P_n(t)\,dt\)，这里 \(P_n\) 表示 Legendre 多项式。由 Legendre 方程分部，
\[
 [2m(2m+1)-n(n+1)]I_{m,n}=4m^2I_{m-1,n}.
\]
对 \(n=2j,\ j\le L\)，\(I_{j,2j}\ne0\) 由次数与最高项决定，递推得 \(I_{L,2j}\ne0\)。对上述旋转按其轴方向球谐积分，由球谐加法公式可逐个取出 \(0,2,\ldots,2L\) 阶全部球谐。维数为 \((L+1)(2L+1)\)，恰为无序乘积个数，故乘积线性无关。

在固定拉回域上对 \(-\Delta-1\) 的实 Dirichlet 双线性型作核与核补分解。核补块在种子处可逆，因谱离散并在 1 附近有其余谱的间隙，充分小扰动后仍可逆。消去核补得到 \(m\times m\) 实对称 Schur 补。零矩阵等价于在原频率仍有完整 \(m\) 维核。因非对角块在种子处为零，Schur 补的一阶变化就是原型限制在核上的一阶变化。对外壁法向速度 \(h\)，按 Dirichlet 形状微分，它是
\[
  -C\left(\int_{S^2}hY_\alpha Y_\beta\,d\omega\right)_{\alpha,\beta},
 \qquad C>0 .
\]
该式也可将两解的拉回能量微分后分部得到，体内项由两解都满足特征方程消失，边界梯度沿法线，\(C\) 为外壁径向导数平方乘面积缩放及归一化常数。取各乘积作外壁速度基，上述微分是可逆的 Gram 矩阵乘非零常数。有限维隐函数定理给出所需的外壁补偿。因此连内壁取任意非球形光滑变形时，也能沿曲线保留固定 \(k\) 和完整高重数。小扰动保留严格嵌套与光滑连通性。

### 6.3　这个例子原先能否排除

能。按[内部常模条件](pure-wave.md)，只需固定小球 \(B_*\Subset D\) 以原点为心。球壳种子上，内壁的单层势 \(fz\) 在球心为零，因为核在那里恒定，而 \(L>0\) 阶球谐均值为零。但每个非零列在 \(B_*\) 的 \(L^2\) 范数都严格为正，由内场单射及唯一延拓即得。因此
\[
               \|fz\|_{L^2(B_*)}^2-|B_*|\,|f(0)z|^2>0
               \quad (z\ne0) .
\]
用第 6.2 节的归一化紧性，这个严格不等式也在充分小扰动下保持。纯实方向的平面波在这里必须取等。这说明本例早已可由常模法排除。

本轮额外得到的是只用一张壁上的法向数据就能保证 (2)，以及从这种能量证据到**原远场严格证书**的显式构造。例子证明整簇和任意高重数时检验非空，未证明新准则在一般几何上比常模检验更强。
