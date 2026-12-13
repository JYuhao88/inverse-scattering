# 第四十三轮　解析薄夹层使双壁辐射差穿过零

[双壁应力检验](round-forty-two-stress.md) · [密度证书与原远场的传递](round-forty-two-normal.md) · [球面薄层构造](round-forty-one-model.md)

同心球壳的完整夹层空间上，双壁应力矩阵的虚部严格负定。本篇给出光滑严格嵌套的真实反例，说明这个符号不能推广到任意夹层。外壁可与单位球任意 \(C^1\) 接近。对每个固定的合格外壁和每个充分大的 \(k\)，改变其内侧约半个波长处的内壁即可得到下列结果。

| 完整夹层重数 | 几何条件 | \(\Im\Delta\) 的可达值 |
|---|---|---|
| \(m=1\) | 解析、星形、存在正负法曲率方向，不要求对称 | 正数、零、负数，对应夹层第一特征值 |
| \(m=2\) | 另取旋转对称，子午法曲率有正负两种符号 | 正定、整个矩阵恰为零、负定，在同一条保持二重的连续路径上实现 |

两例都没有同一束实方向平面波匹配。二重例中 \(\Re\Delta\succ0\) 贯穿全程，而且微分稳定空间维数 \(r=0\)。它检验了用完整重数和外域辐射直接强推虚部定号的思路，未处置 \(m=2,r=1\) 分支。

## 1　物理数据和适用范围

[一重薄层与高频公式，事实 193fccf96474cb07](../../experiments/danus/signed-runs/round43-film/193fccf96474cb07.md) · [核验 887e5c303352d690](../../experiments/danus/signed-runs/round43-film/verification.json) · [回执](../../experiments/danus/signed-runs/round43-film/receipt.json)

设外体 \(O\) 的壁为实解析径向图 \(\Gamma=\{\rho(\omega)\omega\}\)，且
\[
       \|\rho-1\|_\infty+\|\nabla_{S^2}\rho\|_\infty<1/10.
\]
两壁法线 \(\nu_D\) 均为实体外法线，第二基本形式取
\(\mathrm{II}(X,Y)=\langle D_X\nu,Y\rangle\)，故球面为正。内体 \(I\Subset O\)，夹层 \(Q=O\setminus\overline I\) 连通。取 \(Q\) 在 \(k^2\) 处的一组完整实 Dirichlet 模态，以 \(q_D\) 表示它们沿 \(\nu_D\) 的法导行。按[事实 ce2527b46c1ee14c](../../experiments/danus/signed-runs/round42-stress/ce2527b46c1ee14c.md)，置
\[
\begin{aligned}
 H_D&=\operatorname{div}_{\partial D}\nu_D,\qquad
 \mathcal L_D q_D=H_Dq_D+\sum_{\ell=1}^3\nu_{D,\ell}\Lambda_D(\nu_{D,\ell}q_D),\\
 \Delta&=\int_{\partial I}q_I^T\mathcal L_I q_I
              -\int_{\partial O}q_O^T\mathcal L_O q_O .
\end{aligned}                                                         \tag{1}
\]
\(\Lambda_D\) 是 \(\Delta_x+k^2\) 的外部 Sommerfeld 出射 Dirichlet 到同向法导映射。对实模态，式 (1) 虚部就是三分量数据 \(\nu_Dq_D\) 所生远幅平方范数之和乘 \(k\)，再取**内减外**。所有矩阵的实虚部均逐项取。

写 \(\Gamma_s\) 为有向距离 \(s\) 的平行面，坐标为 \(X_s(y)=y+s\nu(y)\)，正向指向 \(O\) 外。令 \(J_s\) 为其面积 Jacobian，以平行面拉回记
\[
 W_s=\frac{(\kappa_1(s)-\kappa_2(s))^2}{4},\qquad
 P(s)=\sqrt{J_s}\,\Delta_{\Gamma_s}J_s^{-1/2}+W_s,\qquad P=P(0).
\]
平方差在脐点也解析。\(P(s)\) 在固定的 \(dS_\Gamma\) 下对称。以下先取任意固定正实解析外法导 \(q\)，将得到真实夹层与渐近式
\[
\begin{aligned}
 \Im\Delta&=-\frac{\pi}{2k^2}\,\mathcal B(q)+O(k^{-3}),\\
 \mathcal B(q)&=\langle q,P'(0)q\rangle
       +\sum_{\ell=1}^3\langle\nu_\ell q,P'(0)(\nu_\ell q)\rangle .
\end{aligned}                                                         \tag{2}
\]
式 (2) 对两个固定正实解析数据之间的整条线段一致。此处固定外壁、固定数据族以后才令 \(k\) 增大。

## 2　给定外壁法导，向内到达第一张零面

置 \(h=1/k,\ t=s/h\)。对 Cauchy 数据 \(w=0,\ \partial_\nu w=q\) 令
\(z(t,y)=h^{-1}\sqrt{J_s(y)}\,w(X_s(y))\)。由
\[
 J_s=(1+s\kappa_1)(1+s\kappa_2),\qquad H_s=\partial_s\log J_s,\qquad
 H_s'=-(\kappa_1(s)^2+\kappa_2(s)^2)
\]
以及 \(\Delta_x=\partial_s^2+H_s\partial_s+\Delta_{\Gamma_s}\)，面积平方根共轭后的零阶修正为 \(-H_s'/2-H_s^2/4=W_s\)。于是
\[
 z_{tt}+z+h^2P(ht)z=0,\qquad z(0)=0,\quad z_t(0)=q.                   \tag{3}
\]

### 解析 Cauchy 解的统一长度

单纯使用局部解析解存在性不足以保证能走完 \(t=-\pi\)。在固定解析图中把系数和数据延入较小复盒，取 \(|t|\le5\) 及 \(|h|\) 充分小。未知量取
\[
 Y=(z,z_t,h\partial_1z,h\partial_2z),\qquad
 Y_t=C Y+h\sum_a A^a\partial_aY.
\]
其系数有界全纯，因为二阶切向导数都乘 \(h^2\)，末两个分量的定义由演化保持。在与外盒相距 \(\delta>0\) 的内盒上对积分方程作 Picard 迭代。含 \(n\) 重积分的一项分配 \(n\) 次等宽的空间缩小，由 Cauchy 估计其模至多
\[
       C_0\big[C_1(1+|h|n/\delta)\big]^n\frac{|t|^n}{n!}.
\]
因 \(n!\ge(n/e)^n\)，缩小 \(h\) 的圆盘后尾部一致按几何级数求和。这同时给出关于 \(h\) 的解析性、由 \(t\) 的 Taylor 展开决定的唯一性及图间相容。有限覆盖后在 \(|t|\le4\) 上得到各固定阶导数的一致余项。

### 根位置与面积平方根加权法导

式 (3) 的积分方程为
\[
 z(t)=q\sin t-h^2\int_0^t\sin(t-v)\,P(hv)z(v)\,dv.
\]
先得 \(z=q\sin t+O(h^2)\)，再代回得
\[
 z(-\pi)=\tfrac\pi2 h^2Pq+O(h^3),\qquad
 z_t(-\pi)=-q+\tfrac\pi4 h^3P'(0)q+O(h^4).
\]
第二式用 \(\cos(-\pi-v)=-\cos v\)，且 \(\int_0^{-\pi}\sin v\cos v\,dv=0\)，
\(\int_0^{-\pi}v\sin v\cos v\,dv=\pi/4\)。因 \(q>0\)，靠近两端用导数定号，中间用严格负性，第一张内侧零面为实解析图
\[
 s=\sigma(y)=h t_*(y),\qquad
 t_*=-\pi+\frac{\pi h^2 Pq}{2q}+O(h^3).
\]
由 \(z_{tt}=O(h^2)\) 在这段 \(O(h^2)\) 的根偏移上成立，\(z_t(t_*)\) 与 \(z_t(-\pi)\) 差 \(O(h^4)\)。这个图给出与外壁相距 \(\pi/k+O(k^{-3})\) 的实体 \(I\)，其径向图在每个固定光滑范数下趋向原外壁。壳内 \(w<0\)，故 \(k^2\) 为连通壳简单首特征值。两壁互不接触，模态延零的方程分别固定全部壁密度，所以完整拼接空间恰好一维。

以 \(\Gamma\) 上的坐标拉回内壁，取 \(B=|\nabla_{\Gamma_s}\sigma|^2\) 在 \(s=\sigma\) 处的值。则 \(B=O(h^6)\)，内图面积 Jacobian 为 \(J_*=J_\sigma\sqrt{1+B}\)，\(\nu_I\cdot\nu=(1+B)^{-1/2}\)。在零面上
\(\partial_s w=(\nu_I\cdot\nu)q_I=J_\sigma^{-1/2}z_t(t_*)\)，故
\[
        \sqrt{J_*}\,q_I=-q+\tfrac\pi4h^3P'(0)q+O(h^4),\qquad
        \nu_I=\nu+O(h^3).                                            \tag{4}
\]
这里用的始终是实体外法向。若误改成夹层外法向，法导的首项符号会反转。

若有单束平面波同测，内体总场由外域唯一性和延拓在外壁也为零，故在壳内是实模态的复倍数。转一常数相位后虚部消失，并在连通内体外域处处消失。这与沿入射轴观察平面波加出射衰减场相矛盾。

## 3　用不返回的法线射线核验出射 DtN

这一节只用于本构造中的两张物理壁。写 \(\Sigma=\partial D\)，每张壁有固定长度的光滑外领圈，各固定阶几何量一致受控。大 \(k\) 时两张壁都满足第 1 节的径向图界放宽至 \(1/5\)。对于**每一条**射线
\(x(u)=y+u\nu_D(y)\)，\(u\ge0\)，令 \(r=|x|,\ \omega=x/r\)。则
\[
    r'(u)\ge r'(0)\ge (1+(1/4)^2)^{-1/2},\qquad
    r\ge4/5,\qquad |\omega'|\le1/r.
\]
于是 \(r-\rho_D(\omega)\) 沿射线严格递增且导数有统一正下界。任意外法线均不会再次碰到该实体。这同时给出 \(x\cdot\nu_D\) 在壁上的严格正下界。这里没有把局部近似套用于可能有返回射线的任意外域。

对各固定阶导数一致有界的实边值 \(b\)，用 \(\Sigma\) 自己的平行面定义 \(P_\Sigma(s)\)，则
\[
 \Im \int_\Sigma b\Lambda_D b
       = k\|b\|_2^2+\tfrac h2\langle b,P_\Sigma(0)b\rangle+O(h^3),
 \qquad \Re\Lambda_D b=-\tfrac{H_D}2 b+O_{L^2}(h^2).                   \tag{5}
\]
在固定短外领圈中取
\[
 v=\chi(s) J_s^{-1/2} e^{iks}\sum_{j=0}^{6}(2ik)^{-j}a_j(y,s),\qquad
 a_0=b,\quad
 \partial_s a_{j+1}=-(\partial_s^2+P_\Sigma(s))a_j,\quad a_{j+1}(0)=0 .
\]
这里 \(a_0\) 沿法距恒定，\(\chi\) 在零附近为一并在领圈末端前消失。所有振幅光滑范数一致有界。源 \(f=(\Delta_x+k^2)v\) 是紧支 \(O(k^{-6})\) 残项加截断项，后者离壁有正距离，去掉 \(e^{iks}\) 后振幅的每个固定阶导数均为 \(O(k)\)。

把 \(f\) 向内补零，令 \(\Phi=e^{ik|x|}/(4\pi|x|)\)。则 \(v+E,\ E=\Phi*f\) 是外域出射齐次解。\(E\) 在壁上的值为 \(O(k^{-6})\)，一阶导数为 \(O(k^{-5})\)。对残项直接用 \(|x|^{-1}\) 和 \(k|x|^{-1}+|x|^{-2}\) 的局部积分界。对截断项，观测点 \(Y\) 在壁上，积分点 \(X\) 的相位为 \(s(X)+|X-Y|\)。若有驻点，\(Y\) 必位于外法线延长方向上，违反前述无返回性。由紧性和内图收敛，相位梯度有统一正下界，故可多次分部，观测点导数也同样处理。

还须把值迹修正传到法导。对外域出射解 \(v_0\)，记 \(Z=x\cdot\nabla v_0+v_0-ik|x|v_0\)。直接求散度得
\[
 \operatorname{div}\left(2\Re(\bar Z\nabla v_0)
           +x(k^2|v_0|^2-|\nabla v_0|^2)\right)
       =|\nabla v_0-ik\widehat x v_0|^2.
\]
由出射展开可知无穷远通量为零，故实体法向的边界通量积分非正。令 \(\beta\) 为 \(v_0\) 的值迹，该通量为
\[
 (x\cdot\nu_D)(|\Lambda_D\beta|^2+k^2|\beta|^2-|\nabla_\Sigma\beta|^2)
  +2\Re\left(\overline{x\cdot\nabla_\Sigma\beta+\beta-ik|x|\beta}\,
                                        \Lambda_D\beta\right).
\]
由严格星形下界和 Cauchy 不等式，
\[
       \|\Lambda_D\beta\|_2\le C(k\|\beta\|_2+\|\nabla_\Sigma\beta\|_2).
\]
这一估计也用于[上轮真实夹层](round-forty-one-model.md)。取 \(\beta=\gamma E\)，可得 \(\Lambda_D b\) 与 \(\partial_\nu v\) 的差
\(\partial_\nu E-\Lambda_D\gamma E=O_{L^2}(k^{-5})\)。最后在 \(s=0\) 读出
\[
 \partial_\nu v=ikb-\tfrac12 H_D b
       -\frac{P_\Sigma(0)b}{2ik}
       +\frac{\partial_s a_2(0)}{(2ik)^2}+O(k^{-3}).
\]
实输入使振幅为实，所列偶次项对虚部无贡献。式 (5) 得证。

## 4　为何曲率能反转两壁差

内壁用面积平方根拉回到 \(\Gamma\) 后，\(P_{\partial I}(0)\) 变为
\[
        P(-\pi h)+O(h^3)=P-\pi h P'(0)+O(h^2).
\]
这是二阶微分算子系数的估计。内图与平行面在每个固定光滑范数下差 \(O(h^3)\)，度量、曲率和面积因子仅用到有限阶导数。把式 (5) 用于三项 \(b_\ell=\nu_{D,\ell}q_D\) 再内减外。

* 首项精确给出
  \(k(\|\sqrt{J_*}q_I\|_2^2-\|q\|_2^2)=-\pi h^2\langle q,P'(0)q\rangle/2+O(h^3)\)，用式 (4)。
* 下一项中内壁输入的拉回为 \(-\nu_\ell q+O(h^3)\)，故贡献
  \(-\pi h^2\sum_\ell\langle\nu_\ell q,P'(0)(\nu_\ell q)\rangle/2+O(h^3)\)。

这证明了式 (2)。为确定主项符号，在 \(\langle v,P'(0)v\rangle\) 中对平行面 Dirichlet 能量求导。逆度量变化为指标抬起后的 \(-2\mathrm{II}\)，而最高阶项中面积因子 \(J_s\) 与两份 \(J_s^{-1/2}\) 抵消。因此梯度平方项为 \(2\int\mathrm{II}(\nabla v,\nabla v)\)。余项只含 \(v^2\) 与 \(v\nabla v\)，在闭壁上分部便可合并为零阶项。又 \(\sum_\ell\nu_\ell^2=1,\ \sum_\ell\nu_\ell\nabla\nu_\ell=0\)，于是某固定光滑实函数 \(V\) 满足
\[
        \mathcal B(q)=4\int_\Gamma\mathrm{II}(\nabla q,\nabla q)
                                 +\int_\Gamma V q^2.                 \tag{6}
\]

在一块小片上取局部坐标 \(t\)，使 \(\mathrm{II}(\nabla t,\nabla t)\) 具有所需的严格符号。取非零光滑截断 \(|\chi|\le1\) 支撑于该片上，\(q=1+\frac12\chi\sin(Mt)\)。当整数 \(M\to\infty\)，由分部求得
\[
     M^{-2}\mathcal B(q)\longrightarrow
                 \tfrac12\int_\Gamma \chi^2\mathrm{II}(\nabla t,\nabla t).
\]
固定足够大的 \(M\) 后，在 \(C^1\) 中把 \(q\) 逼近成严格正的实解析函数，保留所需严格符号。可先在欧氏领圈中作紧支光滑延拓，再用窄 Gaussian 卷积并限制回解析壁。分别在负、正法曲率方向这样选取两个数据，按式 (2)，它们使 \(\Im\Delta\) 严格为正、严格为负。

在这两个固定解析数据间作线性插值。对每个充分大的固定 \(k\)，内壁和数据连续依赖插值参数，外域配对也连续。具体地，截到固定大球，用大球上的精确出射 DtN 条件。零内迹空间上的变分算子加一个充分大的 \(L^2\) 正移位后实部强制，因为球面 DtN 的实部非正，见[径向正系数公式](round-forty-two-normal.md)。去掉的项紧，原算子由出射唯一性可逆。把小的内壁变化拉回固定域且固定外球，可逆算子在算子范数中连续。提升壁值并用 Green 公式计算法导配对即得连续性。故某个中间实体使 \(\Im\Delta=0\) 精确成立。

符合条件的外壁例子为
\[
        \rho(\omega)=1-\frac2M e^{-M(1-\omega_3)}.
\]
其 \(C^1\) 误差为 \(O(M^{-1/2})\)。在北极，\(\rho\) 的球面 Hessian 为单位球度量的两倍，在南极为该度量的 \(-2e^{-2M}\) 倍。临界点处第二基本形式为 \(\rho\) 乘单位球度量减去该 Hessian，故北极严格负、南极严格正。这两个条件在 \(C^2\) 中稳定。第一重构造本身不依赖旋转对称。这里没有断言在 \(C^2\) 中可任意靠近球，也没有与固定频率、固定几何的近球负定邻域矛盾。

## 5　完整二重数下如何保持谱隙

[完整二重路径，事实 9e382979d3eb5693](../../experiments/danus/signed-runs/round43-axis/9e382979d3eb5693.md) · [核验 e5602aae76b9437c](../../experiments/danus/signed-runs/round43-axis/verification.json) · [回执](../../experiments/danus/signed-runs/round43-axis/receipt.json)

两项证明均已通过 Danus 独立文本核验，未作 Lean 内核验证。

本节另取绕第三轴旋转不变的外壁，并要求子午法曲率在极点外有正、负两种值。第 4 节例子满足此条件。以 \(s\in(0,L)\) 表示自北而南的子午弧长，\(\varphi\) 为方位角，度量为 \(ds^2+r(s)^2d\varphi^2\)，其中 \(r\) 是到旋转轴的距离。以下改用 \(u\) 表示外法距。令 \(\theta\) 为球面参数 \(\omega\) 的极角，用严格正的 \(p(\cos\theta)\) 取
\[
 g(s)=\sin\theta\,p(\cos\theta),\qquad
 q_1=g\cos\varphi,\qquad q_2=g\sin\varphi .
\]
这两项分别是 \(\omega_1p,\omega_2p\)。\(g\) 在两极有简单零点，中间恒正。引入曲面算子
\[
 L_g=-\Delta_\Gamma+V_g,\qquad
 V_g=\frac{g''+(r'/r)g'}g-\frac1{r^2}
            =\frac{\Delta_\Gamma q_j}{q_j}.
\]
最右端按光滑除法理解。\(q_j\) 和其 Laplace 均对相应坐标反射为奇，方位次数均为一，在整条零圆上都可除以局部坐标 \(\omega_j\)，而 \(q_j/\omega_j=p>0\)。

### 5.1　消去方位零阶共振

在每个方位阶 \(|m_\varphi|\ge1\) 中，光滑本征函数的子午系数 \(f\) 在两极为零。分部后 \(L_g\) 的二次型除去方位归一因子为
\[
 \int_0^L r g^2 |(f/g)'|^2\,ds+
            (m_\varphi^2-1)\int_0^L |f|^2/r\,ds.
\]
端点项 \(r(g'/g)|f|^2\) 为零，故这些阶次中的核只有 \(q_1,q_2\)。

从 \(p=1\) 起步。如果方位零阶有核，那么对应零本征值在该阶为简单。事实上，光滑轴对称核元 \(v\) 满足 \((rv')'=rV_gv\)，故北极附近 \(|v'(s)|\le Cs\sup_{[0,s]}|v|\)。由一个极点的值即可唯一决定解。南极同理。非零实核元在两极均非零。

以 \(g e^{\epsilon\psi}\) 扰动，\(\psi\) 为支撑在 \((0,L)\) 内的光滑实函数。零本征值的一阶变化乘一个正的归一因子为
\[
 \int_0^L r v^2[\psi''+(r'/r+2g'/g)\psi']\,ds
       =2\int_0^L r(v^2g'/g-vv')\psi'\,ds .                          \tag{7}
\]
也可直接在 \(v\) 及其正交补上消去可逆块，混合项在零扰动处为零，故标量 Schur 补的一阶项就是式 (7)。因 \(r\) 在两极渐近于到极点的弧长，\(r(v^2g'/g-vv')\) 的两端极限分别为 \(v(0)^2\) 与 \(-v(L)^2\)。它不是常数，某个 \(\psi\) 一定让导数非零。一次小扰动即可去掉零阶核。

将所得正因子在 \(C^2[-1,1]\) 中按 \(\cos\theta\) 变量作多项式逼近，保持正性与零阶谱隙。这依靠
\[
         V_{g b}=V_g+\frac{\Delta_\Gamma b}{b}
                         +2\frac{g'}g\frac{b'}b,                     \tag{8}
\]
其中 \(b=b(\cos\theta)\) 的弧长导数在两极线性趋零。因此势在此逼近下按一致范数连续。此后先固定这样一个解析 \(g\)。

### 5.2　使梯度很大仍能保谱隙

在子午开区间内选一个紧集，包含子午曲率严格异号的两个小区间。对紧集外恒为 1 的正因子 \(b\) 设 \(a_{gb}\) 为 \(L_{gb}\) 的实双线性型。把两个试函数同时乘 \(b\)，用式 (8) 分部得
\[
 a_{gb}(bu,bv)
   =\int_\Gamma b^2(\nabla u\cdot\nabla v+V_g uv)
            +\int_\Gamma (g'/g)(b^2)'uv .
\]
末项把 \((b^2-1)'\) 的导数分部移走。所有相关系数在紧支处光滑，故
\[
 |a_{gb}(bu,bv)-a_g(u,v)|
   \le C\|b^2-1\|_\infty\|u\|_{H^1}\|v\|_{H^1}.
\]
该常数不依赖于 \(b\) 的导数。在轴对称子空间，原算子 \(H^1\to H^{-1}\) 由强制移位、紧嵌入及核为零而可逆。取一致范数足够小的扰动后，上述变换型由 Neumann 级数仍可逆。每个光滑正 \(b\) 都给出 \(H^1\) 上的乘法同构，此处不要求其算子范数一致有界。

在两小区间内分别取
\(b=1+\delta\chi(s)\sin(Ms)\)，其中 \(|\chi|\le1\) 光滑紧支非零。固定足以保持谱隙的 \(\delta>0\)，再增大 \(M\)。式 (6) 给出
\[
 \frac{\mathcal B(g b\cos\varphi)}{M^2}
    \ \longrightarrow\
     2\delta^2\int_\Gamma
      \mathrm{II}(\partial_s,\partial_s)\,g^2\chi^2\cos^2\varphi .
\]
取两端相反符号的数据，并保持整个插值段的零阶谱隙。固定这些振荡次数以后，最后再用 \(\cos\theta\) 的多项式在 \(C^2[-1,1]\) 中逼近两个端点。由紧参数段上势的连续性，逼近后的整段仍保持零阶无核和端点严格异号。吸收因子 \(b\) 到 \(p\) 中，以下用 \(g\) 指这样得到的解析族。全程
\[
                   \ker L_g=\operatorname{span}\{q_1,q_2\}.           \tag{9}
\]

## 6　二维有效核确实给出完整二重夹层

### 6.1　共享同一张内壁

对 \(q_1,q_2\) 分别用式 (3) 作解析演化，仍取 \(t=u/h\)。该方程在取根之前不要求初速度为正。旋转、反射等变性与解析唯一性给出 \(z_1,z_2\) 分别是 \(\omega_1,\omega_2\) 乘同一个轴对称解析因子。在零圆上可按奇性除以坐标，余项只多用一阶导数。因子首项为 \(p\sin t\)，由 \(p>0\) 可同时取第一张内侧因子零面。它是
\[
 u=-\pi\lambda_h(y),\qquad
 \lambda_h=h\big(1-\tfrac12h^2 C_g+O(h^3)\big),\qquad C_g=V_g+W_0 .
\]
这里用 \(P(0)q_j=C_g q_j\)。这一步给出两个实线性无关的夹层模态 \(w_j\)，但二者均变号，还须检验是否存在额外模态。

### 6.2　压缩到第一横向模态

在整个壳上改用 \(u=-\lambda_h(y)t,\ 0<t<\pi\)。把任意零迹试函数 \(w\) 酉映到固定空间 \(L^2(\Gamma\times(0,\pi),dS\,dt)\)，
\[
             Z(y,t)=\sqrt{\lambda_h(y)J_u(y)}\,w(y+u\nu).
\]
则 \(-\Delta_x-k^2\) 的二次型变为
\[
 \begin{aligned}
 h^{-2}(\|Z_t\|^2-\|Z\|^2)
    +\|\nabla_\Gamma Z\|^2
    +\int_{\Gamma\times(0,\pi)}
                 (C_g|Z_t|^2-W_0|Z|^2)\,dS\,dt
    +O(h)\|Z\|_{H^1}^2 .                                              \tag{10}
 \end{aligned}
\]
余项为算子范数 \(O(h)\) 的有界双线性型。法向部分用第 2 节的面积平方根变换，端点值为零，恰好给出
\(\lambda_h^{-2}|Z_t|^2-(h^{-2}+W_u)|Z|^2\) 的积分，且 \(\lambda_h^{-2}=h^{-2}+C_g+O(h)\)。切向部分要在**固定法距 \(u\)** 时微分。消掉测度因子后，在平行面的逆度量下求以下余切向量的平方，
\[
 d_y Z-t Z_t d\log\lambda_h
             -\tfrac12 Z(d\log\lambda_h+d_y\log J_u).
\]
其中 \(d_y\log J_u\) 固定 \(u\) 计算。由 \(d\log\lambda_h=O(h^2)\)、\(d_y\log J_u=O(h)\) 及逆度量的 \(O(h)\) 扰动，得式 (10)。

若不能对整个参数段一致排除第三模态，则取 \(h\to0\)、参数收敛的一列额外归一化本征函数，使之与两个 \(w_j\) 都正交。变换后 \(\|Z\|=1\)。设 \(D=\|Z_t\|^2-1\)，由一维 Dirichlet 不等式 \(D\ge0\)。式 (10) 在本征函数上为零，因而
\[
     h^{-2}D+\|\nabla_\Gamma Z\|^2
        \le C(1+D)+Ch\|\nabla_\Gamma Z\|^2 .
\]
所以 \(D=O(h^2)\) 且 \(H^1\) 范数有界。取子列在 \(L^2\) 中强收敛、在 \(H^1\) 中弱收敛，由一维不等式取等条件，单位范数极限为 \(\psi(y)\sin t\)。

将式 (10) 极化后对 \(\phi(y)\sin t\) 测试。乘 \(h^{-2}\) 的奇异项由 \(t\) 分部精确消掉。用势的光滑收敛及 \(\int_0^\pi\sin^2t\,dt=\int_0^\pi\cos^2t\,dt\) 得
\[
                 (-\Delta_\Gamma+C_g-W_0)\psi=L_g\psi=0 .
\]
变换后的两份 \(w_j\) 除以 \(h^{3/2}\) 又分别强收敛到 \(-q_j\sin t\)。所以 \(\psi\) 与极限的两份 \(q_j\) 正交，违反式 (9)。这证明了对每个充分大的 \(k\)，整个插值路径上的完整夹层重数都恰为二。

### 6.3　虚部过零与实部严格性

在这组实基中，坐标反射消去应力矩阵的非对角元，四分之一转角使两个对角元相等。第 2 节的式 (4) 对两列都成立，因为已知共同图的根偏移为 \(O(h^2)\)，不需要在节线上除以 \(q_j\)。由式 (5) 的虚部，
\[
             (\Im\Delta)_{jj}
                =-\tfrac\pi2 h^2\mathcal B(q_j)+O(h^3).
\]
故整段两端的严格符号相反。由第 4 节的固定波数连续性，某个中间位置使**整个二阶虚部矩阵精确为零**。

实部则由式 (5) 得到每壁的 \(\frac12\int H_D q_{D,j}^2+O(h^2)\)。用 \(H'_0=-(\kappa_1^2+\kappa_2^2)\)、内图相对平行面的 \(O(h^3)\) 误差和式 (4)，得
\[
       (\Re\Delta)_{jj}
         =\frac{\pi h}{2}\int_\Gamma
                   (\kappa_1^2+\kappa_2^2)q_j^2+O(h^2)>0.
\]
由于 \(p\) 一致正且存在严格曲率片，实部在整条路径上均为正定。故上一轮的实部应力检验仍排除实际匹配。

另一个独立限制来自[完整拼接](round-thirty-eight-assembly.md)。拼接场等于外单层 \(S_O^+q_j\) 在 \(O\) 内的限制。绕轴转 \(\pi\) 使两列都变号，故整个空间在轴上为零。若有非零有限维子空间在三个偏导下不变，则交换的复线性算子有联合特征向量，在连通 \(O\) 内必为处处非零的单指数。这与轴上消失矛盾。由此 \(r=0\)，也再次排除给定实平面波。
