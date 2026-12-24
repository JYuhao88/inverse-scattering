# 第 822 轮　任意内件的二阶体积分上界，直接检验指定单束

[816 变差下界](cost-816.md) · [815 小值线](loops-815.md) · [197 有限面积](upper-197.md) · [旧模长 Kato 检验](../audit-20261212/round-126-optical.md)

## 一　不用寻找第二闭壁或追踪闭线

取原题任意固定真件 \(I\)，外域 \(X\)，总场 \(U=u+iv\) 及其远幅 \(A\)。写
\[
 C=\nabla u\times\nabla v,\quad
 Y=(\lambda u,\lambda v,C),\quad H=|Y|,\qquad \lambda>0.
\]
在已知壁 \(\partial I\) 和外域中各正则复零片 \(S\) 上，取法向 \(n\)，置
\(q=\partial_n U,\ G=\Im(\bar q\nabla_S q)\)，在真壁上切向梯度沿真壁取。定义
\[
 B_\lambda^I=\int_{\partial I}\sqrt{\lambda^2|q|^2+|G|^2}\,dS,\quad
 B_\lambda=\int_S\sqrt{\lambda^2|q|^2+|G|^2}\,dS .
\]
有 \(B_\lambda\downarrow {\cal B}=|{\cal T}|(X)\) 当 \(\lambda\downarrow0\)。注意 \(\lambda\) 始终正，直接置零会让非零场的降秩处参与零集。

令 \(\eta\) 为非负光滑函数，在零附近等于一，支于 \((-1/2,1/2)\)，取 \(\chi=\eta(|U|^2)\)。其外域支撑有界。定义仅使用到场二阶导数的量
\[
 Z=\big(0,0,\ 2\sum_{j=1}^3 \partial_j\nabla u\times\partial_j\nabla v-k^2 C\big),
 \qquad E=\sum_{j=1}^3 \{|Y|^2|\partial_jY|^2-(Y\cdot\partial_jY)^2\}\ge0 .
\]
括号中最后一块为三维向量。对任意 \(\delta>0\) 写
\[
 \mathcal U_{\lambda,\delta}=\frac12\left[
 \int_X\left\{(\Delta\chi+k^2\chi)H+
      \chi\frac{-Y\cdot Z+\delta|Z|}{H+\delta}
        -\chi\frac{E}{(H+\delta)^3}\right\}dx - B_\lambda^I\right].    \tag{1}
\]
所有分母均远离零，积函数连续到已知壁。无须测量别的入射或找未知面。这里给的是对有严格余量者的单件检验，数值实施仍须该件真实总场的可靠误差包络。

**定理。**
\[
 \mathcal U_{\lambda,\delta}\ge B_\lambda\ge{\cal B},\qquad
 \lim_{\lambda\downarrow0}\lim_{\delta\downarrow0}
                    \mathcal U_{\lambda,\delta}={\cal B}.            \tag{2}
\]
于是若有任一对正参数使
\[
 \mathcal U_{\lambda,\delta}
 \ \le\ 2\left|\lambda_{\min}\!\left(
 k^3\int_{S^2}(\omega\omega^t-dd^t)|A(\omega)|^2\,d\omega\right)\right|, \tag{3}
\]
则指定的单一入射下无任何同测严格外包件。所有 \(\mathcal B\) 严格低于右端的单件均会在某对有限正参数通过。这个上界同时允许存在正则复零片。

## 二　为何恰好得到真实压力的变差

在 \(X\) 内，\(\Delta Y=-k^2Y+Z\)，因为对两个梯度叉积用乘积公式，两项纯 Laplace 各贡献 \(-k^2 C\)。故在 \(H>0\)
\[
                  \Delta H=-k^2H+Y\cdot Z/H+E/H^3.                  \tag{4}
\]
把 \(H\) 向 \(I\) 延零。此函数局部 Lipschitz。其分布 Laplacian 为测度，局部加有界密度后非负。确实先在外域取 \(\sqrt{H^2+\epsilon^2}-\epsilon\) 延零。壁上 \(U=C=0\)，该表达式和一阶导均为零，不产生壁项，凸性给 Laplace 下界 \(-|\Delta Y|\)，局部一致有界。取极限得断言。因此在每个固定紧集内，\(|\Delta H|(B_r(x))\le C r^2\) 对小半径成立。用支于两倍球、梯度 \(O(1/r)\) 的截断测试，再加回有界密度即可。这同时排除任何二维 Hausdorff 零测集上的额外测度。

在外域内部，\(H=0\) 恰为 \(U=0,\ C=0\)。正则零片以外的 \(U=0\) 部分二维零测。具体地，某实投影梯度非零时，其正则解析零图上另一个实投影要么恒零，要么零点落在可数光滑曲线并中，按局部有限消失阶取低一阶的导数作隐函数即可。若场的最小阶为 \(m\ge2\)，取非零实投影首项 \(P_m\)，为调和齐次多项式。其 \(m-1\) 阶导的梯度至少跨二维，否则对称性迫使 \(P_m\) 是单个实线性式的 \(m\) 次幂，不调和。相应两个导数在该阶层同时为零，局部隐函数再次给曲线。按阶、实投影及可数图覆盖。真壁的 \(q=0\) 部分面积零用 197 的光滑壁有限阶论证。因此只须算光滑非临界片。

以有号法距 \(t\) 写 \(u=t\Re q+O(t^2),\ v=t\Im q+O(t^2)\)。当对空间求梯度时，一阶的切向项分别是 \(t\nabla_S\Re q,\ t\nabla_S\Im q\)，法向的一阶改变量对首叉积无贡献。故
\[
                  C=t\,n\times G+O(t^2),\quad
                  H=|t|\sqrt{\lambda^2|q|^2+|G|^2}+O(t^2).
\]
在非临界片上实际可将 \(H\) 写成 \(|t|\) 乘光滑正函数。两侧零片给 (4) 外另加两份所示根式的面密度，真壁只有外侧，给一份。由测度增长界，不会遗留交线或更低阶奇异质量。由 (4) 和局部有限变差，\(E/H^3\) 在 \(X\) 的有界部分可积。

## 三　精确积分和上近似

在 \(I\) 中把 \(\chi\) 取一，得到全空间光滑紧支测试。以上测度公式给
\[
 2B_\lambda+B_\lambda^I=
   \int_X\{(\Delta\chi+k^2\chi)H
                     -\chi Y\cdot Z/H-\chi E/H^3\}\,dx .             \tag{5}
\]
零分母处取零。注意真壁项移至右边时为负，系数一。由 \(-Y\cdot Z\le H|Z|\)，把中项换成 (1) 的连续表达式只会增大。末项同理，且当 \(\delta\downarrow0\) 两项单调回落，由有界控制和单调收敛得极限。197 的总面积有限及 \(|G|\le|\nabla U||\nabla^2 U|\) 给 \(\lambda\downarrow0\) 的极限。结合 816 严格号得 (3)。

若 (3) 严格满足，保持同一测试和两个参数时的小光滑形变也满足。由外域解的标准光滑依赖，在映到同一紧集的 \(C^2\) 范数和远幅连续，外球表示给一致的远端非零下界使积分落在共同有界区。故这一判据无需追踪形变中可能断裂的共同零片。

**反向检查。** 仅用 \(|U|\) 的 Kato 公式会读到 \(|q|\)，仅用 \(|C|\) 会计入其他临界面。这里同时放入两实相和叉积。若 \({\cal B}\) 已经超过或等于门槛，减小两个参数没有理由给出 (3)。还没有证明一般真实单件的 \({\cal B}\) 必小，也没有从单个不等式失败推断同测。
