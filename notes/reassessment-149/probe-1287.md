# 第 1287 轮　任意非负壁迹的截断估计与全复试波的相位恒等式

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1069 公开相切](front-1069.md) · [1032 差室法向](moment-1032.md) · [1141 两壁读数](transfer-1141.md) · [1142 固定室损失](check-1142.md)

设同一正波数 \(k\)、实单位方向 d 的单平面波下，两件不同的原题障碍物有相同的完整复远幅 \(A(\omega)\)，按出射项 \(e^{ikr}/r\) 的系数归一化。本文给出两组固定对的必要条件。第一组可在各壁独立指定非负权，第二组保留复试波及其模长所耗的能量。两组都可用于严格嵌套 N 及互不包含 X。没有证明每个不同对都会违反其中一条。

## 一　差室和两次完整的远幅读数

以 \(X_i=\mathbb R^3\setminus\overline{D_i}\) 表示本件外域，\(U_i\) 表示真实总场，\(\nu_i\) 指向本件流体，\(q_i=\partial_{\nu_i}U_i\)。令 G 为 \(X_1\cap X_2\) 的无界分支。由 Rellich 与唯一延拓，两场在 G 相等。用带编号的不交并
\[
 Q_i=X_i\setminus\overline G,\qquad \Omega=\bigsqcup_i Q_i,\qquad
 u|_{Q_i}=U_i,\qquad v=|u|.
\]
空集略去。若同一空间点属于两份有界流体，则用各自的场分别积分。下文内积、范数及积分均按此约定，涉及实量时用实双线性配对。沿用 [1069 §一](front-1069.md) 已证的几何输入。相异连通同测件无公开重片或公开相切，公开接缝至多为有限条光滑横交闭曲线。因此各室局部为光滑半空间或横截楔，有界 Lipschitz，分支有限。隐藏接触处本份室只见本件光滑壁。

在每个 \(Q_i\) 的边界，除去零面积的棱，分别记
\[
 A_i=\partial D_i\setminus\partial G,\qquad
 E_i=(\partial D_{3-i}\cap\partial G)\setminus\partial D_i .
\]
用 n 表示室的外法向。两部分的 \((n,\partial_n u)\) 分别为
\[
           (-\nu_i,-q_i),\qquad (\nu_{3-i},q_{3-i}).
\]
后一处可从 G 经光滑壁片取迹。故 u 在室内满足 \((\Delta+k^2)u=0\)，零迹，属 \(H^1_0(\Omega)\)，在每份室直到边界有界且一阶导数有界。置
\[
 p=|\partial_n u|,\quad N(g)=\int_{\partial\Omega}g p\,dS,\quad
 M=\|u\|_2^2,\quad G_0=\|\nabla v\|_2^2 .
\]
严格 N 时 \(\Omega=O\setminus\bar I\)，唯一本件场为内件总场，A 部是整张内壁，E 部是整张外壁。X 时 \(\partial D_i\) 恰由 \(A_i,E_{3-i}\) 计一次，不能把一份 \(Q_i\) 的两端各自算作一件整壁。

对有限复平面波和 \(H(x)=\sum_j c_j e^{-ik\omega_j\cdot x}\) 记 \(\mathcal F(H)=\sum_j c_j A(\omega_j)\)。由对单件的补零和出射表示，\(\int_{\partial D_i}Hq_i=-4\pi\mathcal F(H)\)。具体地，补零场受 \(\Delta+k^2\) 作用得到 \(q_i\,dS\)，故真实散射项是出射单层的负值。另一方面在各室用 Green 公式，\(\int_{\partial Q_i}H\partial_n u=0\)。所以
\[
 \sum_i\int_{A_i}Hq_i
    =\sum_i\int_{E_i}Hq_{3-i}=-4\pi\mathcal F(H).                    \tag{1}
\]
第一个等号是任意室模的恒等式，第二个等号还用了两件整壁恰计一次和共同远幅。取任意两份这样的 \(H_1,H_2\)，在 A、E 两组分别置 \(g=|H_1|,|H_2|\)，或者在两件整壁上分别如此置 g，均有
\[
           N(g)\ \ge\ 4\pi\big(|\mathcal F(H_1)|+|\mathcal F(H_2)|\big).
                                                                         \tag{2}
\]
这只是用已知完整复远幅作两次测试，不增加照射。特别地两份相同给 \(8\pi|\mathcal F(H)|\)。若允许共同分离件，整壁计数会失效，见 [1006](screen-1006.md)。

## 二　模长的正测度及壁项

对实 \(H^1(\Omega)\) 函数 \(\psi\) 定义连续线性泛函
\[
 \mathcal B(\psi)=k^2\int_\Omega v\psi-\int_\Omega\nabla v\cdot\nabla\psi
                         -\int_{\partial\Omega}p\psi .
\]
它对非负函数非负，内部等于正测度 \(m_v=(\Delta+k^2)v\)。在 \(u\ne0\) 上其密度为
\[
 m_v=v|\nabla\arg u|^2,\qquad
 \nabla\arg u=\Im(\nabla u/u).
\]
这里只在非零处局部取相位。证明时先取 \(z_\epsilon=\sqrt{|u|^2+\epsilon^2}\)，则
\[
 z_\epsilon(\Delta+k^2)z_\epsilon
          =|\nabla u|^2-|\nabla z_\epsilon|^2+k^2\epsilon^2\ge0,
 \qquad \partial_n z_\epsilon=0 .
\]
闭室上的正测度 \((\Delta+k^2)z_\epsilon\,dx\) 总量为 \(k^2\int z_\epsilon\)。因 \(z_\epsilon\to v\) 在 \(H^1\) 强收敛，任何弱极限在光滑测试上等于 \(\mathcal B(\psi)+\int_{\partial\Omega}p\psi\)。其边界部分恰为 \(p\,dS\)。确实以 \((1-\operatorname{dist}(x,\partial\Omega)/h)_+\psi\) 测该极限，再令 \(h\downarrow0\)。这一 Lipschitz 测试也可直接由正则化分部公式传极限。只余宽 h 的内领上 \(\psi\nabla v\cdot\nabla\operatorname{dist}\) 的积分除以 h。在光滑片上内法导趋于 p，零压点用 \(|\nabla v|\le|\nabla u|\) 和零迹。棱的 \(O(h)\) 管体积 \(O(h^2)\)，故不贡献。取非负光滑近似即将 \(\mathcal B\ge0\) 推到非负 \(H^1\) 测试。

在任一非空室分支内，\(m_v\) 在稠密开集有正密度。否则某个非零开球上局部相位恒定，转相后一实投影在本件连通外域处处为零，沿 \(x=sd,\ s\to+\infty\) 与 \(e^{iks}+O(1/s)\) 矛盾。故
\[
 G_0=k^2M-\int_{\{u\ne0\}}v^2|\nabla\arg u|^2<k^2 M .               \tag{3}
\]
这个严格性使用真实单束。下面的截断本身也允许实本征函数。

## 三　任意非负壁迹，只须一次截断

设 \(\lambda_1\) 为 \(\Omega\) 上 Dirichlet 首值，取任意实数 \(\sigma<\lambda_1\)。令
\[
 D_\sigma(f,h)=\int_\Omega(\nabla f\cdot\nabla h-\sigma f h),\quad
 G_\sigma=G_0-\sigma M,\qquad a=k^2-\sigma>0 .
\]
因 u 是非零 Dirichlet 模，\(k^2\ge\lambda_1\)。给定任意非负 \(H^{1/2}\) 壁迹 g，令 \(r=P_\sigma g\) 解 \((\Delta+\sigma)r=0\)，壁迹为 g。零迹上的强制性给唯一性及存在性，负部测试给 \(r\ge0\)。

取 \(T>0\)，令
\[
         \phi=(r-v/T)_+,\qquad w=(v-Tr)_+ .
\]
则 \(\phi\) 的迹是 g，\(w\in H^1_0\)。由 \(\phi=r-v/T+w/T\) 和 \(D_\sigma(w,v)=D_\sigma(w,w)\)，得
\[
 \begin{split}
 N(g)+\mathcal B(\phi)
    &=a\int\phi v-D_\sigma(\phi,v)\\
    &=a\int\phi v+\frac{G_\sigma-D_\sigma(w,w)}{T}
      \le\frac{aT}4\|r\|_2^2+\frac{G_\sigma}{T}.
 \end{split}                                                        \tag{4}
\]
末步只用 \(\phi v\le Tr^2/4\)。最优化 T 给
\[
                   N(g)^2\le a\,\|P_\sigma g\|_2^2 G_\sigma .        \tag{5}
\]

还可保留一个对同室全部测试有效的严格损失。令
\[
 b=\lambda_1-\sigma,\quad c=ab/(a+b),\qquad
 \mathcal H_\sigma=\{h\in L^2(\Omega;\mathbb R):(\Delta+\sigma)h=0
                                      \text{ 于室内分布意义}\}.
\]
从 (4) 最后右边再扣 \(c\|v-Tr/2\|_2^2/T\) 仍成立。事实上在 \(v\le Tr\) 用平方差，另一侧用 \(D_\sigma(w,w)\ge b\|w\|_2^2\) 及
\(bw^2+a(Tr/2)^2\ge c(w+Tr/2)^2\)。因此
\[
 \boxed{\quad
 N(g)^2\le a\|P_\sigma g\|_2^2
       \left[G_\sigma-c\,\operatorname{dist}_{L^2}(v,\mathcal H_\sigma)^2\right].
 \quad}                                                             \tag{6}
\]
该距离严格正，因子空间闭，非零 v 属于 \(H^1_0\)，不可能解此齐次方程。在固定室的整个 \(k^2\) 本征空间上，距离除以 \(\|u\|_2\) 有统一正下界，取有限维单位球面上连续函数的最小值即可。故 \(g\not\equiv0\) 时 (5) 严格。这里未得到跨几何的统一损失。

X 中 (2) 的 g 在棱上可能跳跃。将它乘以随编号递增、在收缩棱管内为零并在管外渐取一的 Lipschitz 截断。所得各迹属 \(H^{1/2}\)，延拓单调且受 \(\|g\|_\infty P_\sigma1\) 控制。取 \(L^2\) 极限定义这里的 \(P_\sigma g\)，(6) 由支配收敛仍成立。可用固定同一距离的缩放截断，任何两种在内管为零、外管为一的此类截断序列可彼此逐项支配到较晚项，所得定义相同。没有对跳跃数据假定有限 Dirichlet 能量。

## 四　全复试波的精确相位式

在各室任取 \(H\in H^1(\Omega;\mathbb C)\)，满足 \((\Delta+k^2)H=0\)。若给定复迹，需该迹确能由这样的 H 实现。本节也可直接取整平面波和，或加任意复 Dirichlet 壳模。以下重新记
\[
 r=|H|,\quad g=r|_{\partial\Omega},\quad \lambda>0,\quad
 R=\sqrt{r^2+\lambda^2v^2},\quad
 \alpha=\arctan\frac r{\lambda v}\in[0,\pi/2],\quad
 e_H=|\nabla H|^2-|\nabla r|^2\ge0 .
\]
在 \(v=0,r>0\) 取 \(\alpha=\pi/2\)，双零处 \(\alpha r=\alpha v=0\)。含 \(e_H\) 的乘积在 \(r=0\) 定为零，因 \(e_H=0\) 在该集几乎处处成立。则
\[
 \boxed{\begin{split}
 \|\nabla H\|_2^2+\lambda^2G_0-\|\nabla R\|_2^2
     &=\frac{\pi\lambda}{2}N(g)+\lambda\,\mathcal B(\alpha r)\\
     &\quad+\int_\Omega\left(1-\frac{\lambda v\alpha}{r}\right)e_H .
 \end{split}}                                                       \tag{7}
\]
末项非负，因为 \(\arctan s\le s\)。在 \(r>0\) 可写成 \((r-\lambda v\alpha)|H||\nabla\arg H|^2\) 的积分。即使 H 是实变号解，也无须规定它的节点面如何相交。对真场及任一非零 H，\(\mathcal B(\alpha r)>0\)。在 H 非零的一个分支可取小球使 \(v,r\) 及 \(m_v\) 的密度同时正，以支在此球内的非负函数从下测试即可。

**证明。** 置
\[
 v_\epsilon=\sqrt{|u|^2+\epsilon^2}-\epsilon,\qquad
 r_\epsilon=\sqrt{|H|^2+\epsilon^2}
\]
并相应定义 \(\alpha_\epsilon,R_\epsilon\)。这里 \(v_\epsilon\) 及其法导都在壁上为零。记 \(L=\Delta+k^2\)。用
\(\nabla\alpha_\epsilon=-\lambda(r_\epsilon\nabla v_\epsilon-
 v_\epsilon\nabla r_\epsilon)/R_\epsilon^2\)，得到
\[
 \begin{split}
 &\|\nabla r_\epsilon\|_2^2+\lambda^2\|\nabla v_\epsilon\|_2^2
                   -\|\nabla R_\epsilon\|_2^2\\
 &=\lambda^2\int\frac{|r_\epsilon\nabla v_\epsilon
                      -v_\epsilon\nabla r_\epsilon|^2}{R_\epsilon^2}\\
 &=\lambda\int\alpha_\epsilon r_\epsilon L v_\epsilon
                   -\lambda\int\alpha_\epsilon v_\epsilon L r_\epsilon .
 \end{split}                                                        \tag{8}
\]
最后一行是分部积分。第一项的测试 \(\alpha_\epsilon r_\epsilon\in H^1\)，法导项消失。第二项的测试 \(\alpha_\epsilon v_\epsilon\in H^1_0\cap L^\infty\)。对一般 \(H^1\) 试波，\(Lr_\epsilon\) 的弱式可在 H 方程中用 \((\alpha_\epsilon v_\epsilon)H/r_\epsilon\) 作测试取实部得到，其中
\[
          r_\epsilon Lr_\epsilon
          =|\nabla H|^2-|\nabla r_\epsilon|^2+k^2\epsilon^2 .
\]
这些测试合法，因为 \((r,v)\mapsto r\alpha,v\alpha\) 在第一象限均为 Lipschitz 函数，且 \(v_\epsilon\) 有界。这里也可先对内部作链式微分，再用上述零迹测试验证没有额外边项。

在 (8) 两侧加 \(\int r_\epsilon Lr_\epsilon\)。左侧趋于 (7) 左侧。确实模长的梯度几乎处处收敛且受原两场梯度的常数倍控制，零集上用 Sobolev 函数的梯度在常值集几乎处处为零。右侧合并后的 \(Lr_\epsilon\) 项乘子介于零与一，乘 \(r_\epsilon Lr_\epsilon\) 后可用支配收敛。另一个积分中 \(\alpha_\epsilon r_\epsilon\) 在 \(H^1\) 弱收敛到 \(\alpha r\)，\(v_\epsilon\) 在 \(H^1\) 强收敛到 v。由零法导分部，
\[
 \int\alpha_\epsilon r_\epsilon L v_\epsilon
           \longrightarrow\mathcal B(\alpha r)+\tfrac\pi2 N(g).
\]
壁系数来自 \(\alpha r\) 在壁上的迹为 \(\pi g/2\)。这就证明 (7)，无需删掉真零集或假设其处处正则。

## 五　模长所耗的能量及可直接计算的版本

定义
\[
 E_{\rm maj}(r)=\inf\{\|\nabla h\|_2^2:
      h\in H^1(\Omega;\mathbb R),\ h\ge r,\ h-r\in H^1_0(\Omega)\}.
\]
有 \(\|\nabla P_0g\|_2^2\le E_{\rm maj}(r)\le\|\nabla r\|_2^2\)。因 \(R\ge r\) 且两者同迹，(7) 给出
\[
 \boxed{\qquad
 \frac{\pi^2}{16}N(g)^2
 <G_0\big[\|\nabla H\|_2^2-E_{\rm maj}(r)\big] .
 \qquad}                                                            \tag{9}
\]
这里要求真场且 g 作为壁迹不等于零。此时 \(N(g)>0\)，下段证明这一点。在 (7) 取 \(\lambda=\pi N(g)/(4G_0)\) 即得 (9)，\(G_0>0\) 由零迹及非平凡性保证。若 g 为零则只取非严格号。对一般实或复零迹壳模，在第二节所用的壁侧正则性下同样有非严格号。

**真压力的零集面测度为零。** 在每张本件真壁上取 \(\Re U_i\)。由[边界有限阶证明](../single-wave-finite-fiber.md)及 [631 的复核](pair-631.md)，任一壁点处有有限阶 \(m\ge1\) 的非零首项 \(P_m\)，它是调和齐次多项式，在切平面为零。故 \(\partial_{\nu_i}P_m\) 在切平面上不恒为零，否则调和方程从零 Cauchy 数据逐阶给出 \(P_m=0\)。把壁写成切平面上的图，图高为二阶小量，法向改变为一阶小量，因而 \(\Re q_i\) 的切向首项恰为该法导的限制，阶数为 \(m-1\)。在其零点按切向首阶 \(l\ge1\) 分层。各层上某个 \(l-1\) 阶切坐标导数为零而梯度非零，在该点附近这层含于一条光滑曲线。按坐标图、阶数、导数指标及可数邻域覆盖，可知整个零集面积为零。因此 \(|q_i|>0\) 几乎处处，第一节的计数给 \(p>0\) 面积几乎处处。这保证对任意非零非负 Sobolev 迹 g 均有 \(N(g)>0\)，无需 g 连续。

令 \(\Pi\) 为 \(L^2\) 到 \(k^2\) 的 Dirichlet 本征空间的正交投影。用 \(H-\Pi H\) 替换 H，保持壁迹。由弱方程测试 \(\Pi H\)，梯度能量恰扣除 \(k^2\|\Pi H\|_2^2\)。再用调和延拓能量作下界，得到可单独计算的检验。特别地，H 为有限平面波和且 \(\mathcal F(H)\ne0\) 时，(2) 取同一 H 给
\[
 4\pi^4|\mathcal F(H)|^2
      < G_0\left[\|\nabla H\|_2^2-k^2\|\Pi H\|_2^2
                          -\|\nabla P_0(|H|_{\partial\Omega})\|_2^2\right]. \tag{10}
\]
相较于 [1141 式 (3)](transfer-1141.md)，右边可明确扣两项，且 (9) 还允许保留整壁绝对压力和内障碍约束。两项扣除未必都非零。式 (6) 的优点是可用不同壁迹，而且全程不必试解共振频率上的非齐次 Dirichlet 问题。

## 六　固定对如何否定及范围

若不使用室内的 v，可将 (6)、(9)、(10) 中 \(G_\sigma\) 用 \((k^2-\sigma)M\) 从上控制，在后两式取 \(\sigma=0\)。特别地，(2) 两种分组的任一种，只要两读数不同时为零，均须满足
\[
    16\pi^2\big(|\mathcal F(H_1)|+|\mathcal F(H_2)|\big)^2
        < (k^2-\sigma)^2\,\|P_\sigma g\|_2^2 M .
\]
M 本身可由真实压力得到
\[
 2k^2 M=\sum_i\left(\int_{E_i}(x\cdot\nu_{3-i})|q_{3-i}|^2
                  -\int_{A_i}(x\cdot\nu_i)|q_i|^2\right).
\]
这是将方程乘 \(2x\cdot\nabla\bar u\) 取实部分部所得的零迹 Rellich 式。棱管上面积 \(O(\epsilon)\)，各一阶量有界，不留棱项。X 中有界公共口袋仍须按两份实际场计入。若固定候选具有上述几何而真实压力、几何及共同远幅读数违反任何一条必要不等式，即不可能同测。

截断和相位分部可检验壳模，但这些内部运算不识别入射束。真实单束保证室中不可能有恒实相开球，完整共同数据和连通性使 (1) 同时给出两份未经删减的远幅读数。尚无对所有几何的反向估计把这些条件变为矛盾，亦未构造满足它们并有完整同测的合法不同对。
