# 第 1312 轮　单件 Pauli 次解的奇异测度恰落在正则零面上

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [本轮 Pauli 估计](pauli-1312.md) · [815 小值闭线](loops-815.md) · [816 闭壁代价](cost-816.md) · [822 体积分](bulk-822.md)

## 一　正测度判据

固定一个原题真件 \(I\)，外域 \(X=\mathbb R^3\setminus\bar I\)，总场 \(U=e^{ikd\cdot x}+U^s\)。令 S 为 X 中所有满足下列条件的点组成的集合：零集在当地恰为一张光滑二维面，且 \(\nabla U\ne0\)。下文不把已知真壁计入 S。沿片任选法向 n，令
\[
    q=\partial_nU,\qquad G_q=\Im(\bar q\nabla_S q),\qquad
    b_*=\frac{|G_q|}{|q|^2}=|\nabla_S\arg q| .
\]
量 \(|q|,G_q,b_*\) 不随法向选择改变。用三维实向量和实标量定义
\[
\begin{split}
 j&=\Im(\bar U\nabla U),\qquad
 L=|\nabla U|^2+k^2|U|^2,\qquad N=-\operatorname{curl}j-2k j,\\
 Z&=L+|N|,\qquad v=Z^{1/4},\qquad \mu=k^2/3,\qquad
 \nu=(\Delta+\mu)v\quad\text{于 }X .
\end{split}
\]
这个分布只在开外域取，不对 v 向实体补零。按[本轮 Pauli 稿第二、三节](pauli-1312.md)，\(Z=\|\sigma\cdot\nabla U-ikU I_2\|_{\rm op}^2\)，\(v\in C^0\cap H^1_{\rm loc}(X)\)，\(\nu\) 为非负 Radon 测度。这里也可直接以 L、N 算 v。

**定理。** 对三维体积的 Lebesgue 分解恰为
\[
 \boxed{\quad \nu=f\,dx+\nu_s,\qquad
              \nu_s=|q|^{1/2}\,b_*\,dS|_S .\quad}                                  \tag{1}
\]
其中 f 在 \(N\ne0\) 处按普通微分计算，第五节给出二阶导数公式。集合 \(\{N=0\}\) 为体积零集。奇异部分的总质量有限，且
\[
 \operatorname{supp}_X\nu_s=\overline S\cap X .
\]
所以 \(\nu\) 对体积绝对连续当且仅当外域无正则零面开片。若绝对连续，则每个同测对手都包含在 \(\bar I\) 内。另有
\[
                 v^3\,d\nu_s=|G_q|\,dS|_S=d|\mathcal T|                              \tag{2}
\]
对应 [815](loops-815.md) 的复向量测度 \(\mathcal T\)。单独 (1) 没有给出该复向量的方向或相位。和 [822](bulk-822.md) 一样，这里是真实场的内部检验，未证明从有噪声的远幅稳定确定它。

## 二　为何非零场上的降秩不会产生额外面积

写 \(U=u+iw\)，则
\[
    j=u\nabla w-w\nabla u,\qquad
    \operatorname{curl} j=2\nabla u\times\nabla w,\qquad
    |N|^2=4|\nabla u\times\nabla w|^2+4k^2|j|^2 .                                    \tag{3}
\]
这利用了 \(j\cdot\operatorname{curl}j=0\)。在 \(U\ne0\) 的小球取局部实解析相位 \(\phi\)，则 \(j=|U|^2\nabla\phi\)。在此处 \(N=0\) 等价于 \(\nabla\phi=0\)，因为后一条件也使两实梯度平行。方程给
\[
                    \operatorname{div}(|U|^2\nabla\phi)=0 .
\]
相位不能在任何体开集恒定。否则某个常实投影在该处恒零，唯一延拓至无穷远，与平面波加衰减项矛盾。

在临界点减去相位常数，取首阶 \(m\ge2\)。该阶非零齐次多项式是调和的，因最高阶系数 \(|U|^2\) 为正。它的 \(m-1\) 阶导的梯度至少有两个独立。若全都平行于一条轴，按该轴取第一坐标，由对称性所有含其它指标的 m 阶系数皆为零，首项便是纯单变量幂，不调和。故按 m 分层后，在每个相应点附近，该层包含于两个 \(m-1\) 阶导的共同正则零曲线中。此处 \(m-1\ge1\)，减掉的相位常数不改变这两份导数。以可数坐标图覆盖，得 \(\{U\ne0,\ N=0\}\) 落在可数条光滑曲线片的并中。

在 \(U=0,\ \nabla U=0\) 处，对任一非平凡实投影用同一消失阶论证。在 \(U=0,\ \nabla U\ne0\) 处，某个实分量的零集是正则解析面。另一分量在这张面上要么局部恒零，得到 S，要么其零点在可数条光滑曲线片的并中。后一断言用二维图上实解析函数的有限消失阶，取低一阶且微分非零的导数作隐函数，再按阶覆盖。上述各层都可用可数子覆盖，因为所在空间第二可数。

最后，S 上的 \(q\) 在有向局部图内实解析，且 \(G_q\) 不能在任一非空开片恒零。否则 q 的相位局部恒定，一份常实投影在该片有零 Cauchy 数据。它在一个邻域中为零，再传至连通外域，同样与行波矛盾。故 S 中的 \(G_q=0\) 部分也落在可数光滑曲线片的并中。

综上，除了 \(S\cap\{G_q\ne0\}\)，\(\{N=0\}\) 只余上述可数曲线覆盖的集合。特别地，仅用 \(\nabla u\times\nabla w\) 的零集会多计非零场上的降秩面，(3) 中的电流项使这里能用相位临界集的维数。

## 三　曲线零容量与零面上的两侧导数

不能只由三维零体积断言 \(\nu\) 不给曲线质量。这里使用 \(v\in H^1_{\rm loc}\)。取任一紧含于 X 的闭光滑小曲线段 C，长度有限，缩到有规则法管的图内。距 C 的距离记为 t。在 \(t\le\epsilon\) 为一，在 \(t\ge\sqrt\epsilon\) 为零，中间取
\[
             \eta_\epsilon(t)=\frac{\log(\sqrt\epsilon/t)}
                                      {\log(1/\sqrt\epsilon)} .
\]
两端的小帽计入管体积，有 \(|\{t<r\}|\le C_0 r^2\) 对小 r 成立。对 \(\epsilon<t<\sqrt\epsilon\) 作二进分环，每环 \(\int t^{-2}dx\) 一致有界，共 \(O(|\log\epsilon|)\) 环。于是 \(\|\nabla\eta_\epsilon\|_2^2=O(1/|\log\epsilon|)\)，\(\|\eta_\epsilon\|_2\to0\)。以支撑半径小于 \(\epsilon/2\) 的非负光滑单位质量核磨光，得到 \(\xi_\epsilon\)，它在 C 仍为一，留在同一紧邻域，以上范数不增。因此
\[
     0\le\nu(C)\le\int \xi_\epsilon\,d\nu
        =-\int\nabla v\cdot\nabla\xi_\epsilon+\mu\int v\xi_\epsilon
        \longrightarrow0 .
\]
任一上述曲线片以可数紧子段覆盖。这一步同时排除可能叠在零面片中的临界子集和低维交线的额外质量。

在 \(S\cap\{G_q\ne0\}\) 取有号法距 t，沿 n 增大，令 \(H=\operatorname{div}_S n\)。零迹给
\[
   \partial_nL=-2H|q|^2,\qquad
   N|_S=0,\qquad \partial_nN=-2n\times G_q .
\]
可从 \(\nabla U=q n,\ \partial_{nn}U=-Hq\) 代入 (3) 前两式直接得到。此时 \(N=tB\) 且 B 光滑不为零，v 在每侧光滑至面。于是
\[
 v(y+tn)=|q(y)|^{1/2}
       \left[1-\tfrac12 H(y)t+\tfrac12 b_*(y)|t|\right]+O(t^2).
\]
分布 Laplacian 的面项为 \(\partial_t v(0+)-\partial_t v(0-)=\sqrt{|q|}\,b_*\)，正好是 (1) 的密度。第二节已列全可能的其余奇异点，容量论证排除了它们。相位切导不为零的点在 S 中稠密，故支撑正是所述相对闭包。

局部符号可用 \(U=e^{i\alpha x_1}\sin(\beta x_3)\) 检查，其中 \(\beta>0,\ \alpha^2+\beta^2=k^2\)。在 \(x_3=0\) 附近 \(L=\beta^2+O(x_3^2)\)，由 (3) 得 \(|N|=2|\alpha|\beta^2|x_3|+O(x_3^2)\)。故导数跳为 \(|\alpha|\sqrt{\beta}\)，正好是 \(\sqrt{|q|}\,b_*\)。这个局部模型没有原题的单束出射条件。

若有同测对手伸出 \(\bar I\)，可从其在 X 内的实体点沿 X 中路径走向无穷，进入无界公共流体。由对手壁的光滑性，在 X 内有该壁的一张开片邻接无界公共流体。确实取路径从无穷远端第一次抵达对手壁的点，在当地的小图盒中自由侧连通，故属于同一无界分支。Rellich 与唯一延拓、零迹连续性给出 U 在该片为零。法导不能在整片为零，故有正则零面开片。于是 \(\nu_s=0\) 足以排除此类对手。这个方向没有把任意零片当成闭合声软壁。

## 四　靠近已知真壁时的可积性

这里说明 \(\nu_s(X)<\infty\)，并处理积分至真壁的单侧项。以下 \(n_I\) 从 I 指向 X，\(H_I=\operatorname{div}_{\partial I}n_I,\ q_I=\partial_{n_I}U\)，\(G_I=\Im(\bar q_I\nabla_{\partial I}q_I)\)，\(b_I=|G_I|/|q_I|^2\) 于 \(q_I\ne0\)。含零压的乘积在零处取零。

先有
\[
 \int_{\partial I\cap\{q_I\ne0\}}\frac{|\nabla_{\partial I} q_I|}{\sqrt{|q_I|}}\,dS
      <\infty .                                                                    \tag{4}
\]
只需在固定坐标矩形对实、虚分量沿各坐标线估计。对实 \(C^2\) 函数 p，在 \(\{p'\ne0\}\) 的每个分量区间 D 上单调，
\(\int_{D\cap\{p\ne0\}}|p'|/\sqrt{|p|}\le4\sqrt{\operatorname{osc}_D p}\)。
若有端点满足 \(p'=0\)，振幅至多 \(\|p''\|_\infty |D|^2\)。其余至多一个区间，用 \(\|p\|_\infty\) 即可。因此求和对各平行线一致有界。实、虚分量可用自身模平方根作分母，因为其绝对值不超过 \(|q_I|\)，且分量在其零集上导数几乎处处为零。用有限图和 Fubini 得 (4)。

令 t 为从真壁向外的法距。对几乎每个 \(y\in\partial I\)，
\[
 \lim_{t\downarrow0}\frac{v(y+t n_I)-v(y)}{t}
        =\tfrac12(-H_I+b_I)\sqrt{|q_I|}.                                            \tag{5}
\]
在非零压处由第三节展开取正侧。零压处，\(q_I\) 的一、二阶切导在其零集几乎处处为零，因每个实光滑函数在其零集的一阶导几乎处处为零，再对导数应用一次即可。令 \(A=\sigma\cdot\nabla U-ikU I_2\)。由 [Pauli 稿第三节](pauli-1312.md) 的壁上表达式，在这些点 \(A=\partial_n A=0\)，且 A 的壁迹 \(q_I\sigma_{n_I}\) 的二阶切导也为零。由 A 的 Helmholtz 方程得 \(\partial_{nn} A=0\)，故 \(v(y+t n_I)=o(t)\)。

差商有与 t 无关的可积上界。确实 \(A(t)=A(0)+tA'(0)+O(t^2)\) 的末项对 \(\sqrt{\|A(t)\|_{\rm op}}\) 的影响为 \(O(t)\)，因为范数为 Lipschitz，平方根为半阶 Hölder。对前两项的平方根作差，分母至少 \(\sqrt{|q_I|}\) 于非零压处，且 \(\|A'(0)\|\le C(|q_I|+|\nabla_{\partial I} q_I|)\)。结合 (4) 及零压集上几乎处处 \(A'(0)=0\)，得证。

取非负 \(\chi\in C_c^\infty(\mathbb R^3)\)，在真件和全部零点的邻域为一。可直接取大球截断，因为远端 \(U-P=O(1/r)\)。有
\[
       \int_X\chi\,d\nu
       =\int_X v(\Delta+\mu)\chi
          +\frac12\int_{\partial I}(H_I-b_I)\sqrt{|q_I|}.                           \tag{6}
\]
证明时先将 \(\chi\) 乘 \(\eta(t/\epsilon)\)，其中 \(\eta\) 光滑不减，在 \([0,1]\) 为零、\([2,\infty)\) 为一，外领以外取一。法管体积元为 \(J(y,t)\,dS_y\,dt,\ J(y,0)=1\)。额外项为
\[
       \int_{\partial I}\int
          v(y+t n_I)\,\partial_t\big(J(y,t)\partial_t\eta(t/\epsilon)\big)
                    \,dt\,dS_y .
\]
这里 \(\partial_t\eta(t/\epsilon)\) 指复合函数的导数。去掉常项 \(v(y)\) 后以 \(t=\epsilon s\) 换元，用 (5) 的差商支配和 \(\int s\eta''(s)\,ds=-1\) 得 (6) 的壁项。左侧单调收敛，故有限。由 S 在 \(\chi=1\) 处即得奇异部分的全局有限性。没有声称整个无界 X 中的连续密度可积。

## 五　二阶体积分和 [815](loops-815.md)、[822](bulk-822.md) 的关系

在 \(N\ne0\) 处 \(Z>0\)，
\[
\begin{split}
 f&=\mu Z^{1/4}+\tfrac14 Z^{-3/4}\Delta Z
                         -\tfrac3{16}Z^{-7/4}|\nabla Z|^2\ge0,\\
 \Delta Z&=\Delta L+\frac{N}{|N|}\cdot\Delta N
                  +\frac{|\nabla N|^2-|\nabla |N||^2}{|N|}.
\end{split}                                                                       \tag{7}
\]
其中 \(\Delta L,\Delta N\) 按 (3) 只展开二次乘积。例如 U 的任一分量或其一阶导数 \(w_i\) 都满足 Helmholtz 方程，故
\(\Delta(w_1 w_2)=2\nabla w_1\cdot\nabla w_2-2k^2 w_1 w_2\)。
所以只用到 U 的二阶导数。可在 \(N=0\) 处将 f 取零。若用 \(\alpha_\delta(s)=\alpha(s/\delta)\)，其中 \(\alpha\) 光滑非减，在 \([0,1]\) 为零，在 \([2,\infty)\) 为一，则
\[
 \nu_s(X)=\lim_{\delta\downarrow0}
    \left[\int_X v(\Delta+\mu)\chi
      +\tfrac12\int_{\partial I}(H_I-b_I)\sqrt{|q_I|}
      -\int_X\chi\alpha_\delta(|N|)f\right] .
\]
每个括号都是上界，可再把壁上被减的 \(b_I\sqrt{|q_I|}\) 换成连续下界 \(|G_I|/(|q_I|^2+\delta^2)^{3/4}\)，仍单调回落至同一极限。

[815](loops-815.md) 的小值闭线给复测度
\(\mathcal T=(q/|q|)\,n\times G_q\,dS|_S\)，其中方向与复相位合用能恢复正则面压力。本稿 (1) 的密度为 \(|G_q|/|q|^{3/2}\)，而 \(v=\sqrt{|q|}\) 于 S，因此 (2) 成立。正测度的支撑与该复测度一致。[822](bulk-822.md) 对 \((\lambda\Re U,\lambda\Im U,\nabla\Re U\times\nabla\Im U)\) 的模长取分布 Laplacian，再让 \(\lambda\) 下降，读得 \(\mathcal B=|\mathcal T|(X)\)。本稿的正测度来自 Pauli 矩阵的算子范数，电流项排除了非零场上的临界面，且给出不同的低压权。没有从 (1) 断言该正标量能恢复复测度的全部信息。

为直接使用 [816](cost-816.md) 的严格下界，再给 \(\mathcal B\) 的单参数上界。记
\[
\begin{split}
 \mathcal V_\delta={}&
    \tfrac14\int_X Z(\Delta+4\mu)\chi
       +\tfrac12\int_{\partial I}\big(H_I|q_I|^2-|G_I|\big)\\
  &-\int_X\chi\alpha_\delta(|N|)
                      \left(3v^2|\nabla v|^2+v^3 f\right).
\end{split}                                                                       \tag{8}
\]
最后一项在截断为零处直接取零。则
\[
                 \mathcal V_\delta\ge\mathcal B,\qquad
                   \lim_{\delta\downarrow0}\mathcal V_\delta=\mathcal B .
\]
事实上在 X 中有测度恒等式
\[
      \tfrac14(\Delta+4\mu)Z=v^3\nu+3v^2|\nabla v|^2\,dx .
\]
以局部磨光 v 的三次幂乘紧支光滑函数测试次解方程 \((\Delta+\mu)v=\nu\) 即得，使用局部一致和强 \(H^1\) 收敛。对这个非负测度按 (6) 的截断处理，\(Z=v^4\) 在闭外领 Lipschitz，沿 \(n_I\) 向 X 的导数是 \(2(-H_I|q_I|^2+|G_I|)\)。这给出 (8) 的前两项。奇异部分由 (2) 恰为 \(\mathcal B\)，对其余非负密度用单调收敛即可。

若某个 \(\delta>0\) 给出
\[
     \mathcal V_\delta\le
       2\left|\lambda_{\min}\left(k^3
          \int_{S^2}(\omega\omega^\top-dd^\top)|A_\infty(\omega)|^2\,d\omega
                   \right)\right|
\]
其中 \(A_\infty\) 按 \(e^{ikr}/r\) 归一，则 [816 式 (1)](cost-816.md) 排除一切严格外包同测件。这个阈值沿用已有闭壁代价，(8) 是计算上界的另一条途径。没有证明它对所有真实件自动通过。全文为纸笔推导，未作外部审查。
