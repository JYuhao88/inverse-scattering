# 第 183 轮　任意一个截断球上的有限谱判别，允许正好共振

[弱面源](compression-175.md) · [两辅助模](nested-182.md) · [公壁拼接](glue-183.md) · [谱流](flow-183.md)

## 1　避免先选谐振球或无极点区间

固定原题一对及 \(k>0\)，\(\lambda=k^2\)。N 与公开横交 X 均可，按第 175 轮对两侧分别算。任取球 \(B_R\supset H\)，\(\delta=\operatorname{dist}(H,\Sigma)>0,\ \Sigma=\partial B_R\)。一侧记
\[
 D=X_i\cap B_R,\quad A=-\Delta^D_D,\quad
 \sigma=q_i(d),\quad m=\|\sigma\|_{\rm TV}.
\]
\(\sigma\) 为公壁面上取向从 \(H\) 入 \(G\) 的复法导乘面元。在严格嵌套的非空一侧就是外件物理法导。X 上只取在该件外域内的公壁开面，弱式及有限质量见[同轮拼接稿](glue-183.md)。两份口袋不合并。令 \((\mu_j,\phi_j)\) 为实正交规范 Dirichlet 本征对，\(b_j=\sigma(\phi_j)\)，\(g_j=\partial_\nu\phi_j|_\Sigma\)。指定任意截止值 \(L>\lambda\)，取 \(t>0\) 满足 \(t\le\delta^2/10\)。计算
\[
 \mathcal D_{L,t}=
 \min_{a_j\in\mathbb C,\ \mu_j\le L}
 \left(\sum_{\mu_j\le L}
    |e^{-t(\mu_j-\lambda)} b_j-(\mu_j-\lambda)a_j|^2+
              \left\|\sum_{\mu_j\le L}a_j g_j\right\|_{L^2(\Sigma)}^2
 \right)^{1/2}.                                                     \tag{1}
\]
只有有限个实谱数、源系数和外球法导的 Gram 矩阵，未知量为本级复系数。重根整层计入。列线性独立，因为首项的核只可能来自 \(\lambda\) 本征空间，次项再用零 Cauchy 数据唯一性。没有逆谱距因子。

**单次严格排除。** 该侧若匹配，必有
\[
 \begin{split}
 \mathcal D_{L,t}&\le \sqrt{|\Sigma|}\,m\, E(\delta,L,t),\\
 E(\delta,L,t)&=
      2R(4\pi t)^{-3/2}\exp(t\lambda-\delta^2/(4t))
      +\frac{(4\pi)^{-3/2}(t/2)^{-2}}{L-\lambda}
                         \exp(t\lambda-tL/2).                        \tag{2}
 \end{split}
\]
任一侧违反即可排除同测。取 \(t=\delta/\sqrt{2L}\)，两指数都为 \(t\lambda-\delta\sqrt{L/8}\)，对大 \(L\) 可用。此尾界只需外球半径、净空、源总变差的上界与波数，完全允许 \(\lambda\) 自身有任意重数。没有把计算有限谱数据的数值误差包括在内。

**反向及相对控制。** 令 \(F(d)=\|A_1(d)-A_2(d)\|_{L^2(\mathcal O)}\)，\(\mathcal O\) 任意固定非空观测开集。两侧指标相加，用上面的 \(t\)，对所有充分大的 \(L\) 和全部方向同时有
\[
 c F(d)-C(1+L)e^{-\delta\sqrt{L/8}}
 \ \le\ \sum_i\mathcal D^{(i)}_{L,t}\
 \le\ C F(d)+C(1+L)e^{-\delta\sqrt{L/8}} .                           \tag{3}
\]
右侧采用 §4 对辅助解的精确处理。常数可依赖固定对。因而各级均通过 (2) 的方向恰为同测方向，且通过单级的方向必在指数小的近同测区。若第 180 轮的 \(p\ge1\)，可把 (3) 左侧容差与 (2) 上界之和乘固定常数代入该轮 (6) 得面积界。没有推出所有不同对都在某一级排尽方向。

## 2　分离支撑的显式估计

记 \(K_D(s,x,y)\) 为 Dirichlet 热核。当 \(x\in\Sigma,\ y\in D\)，以 \(x\) 处内侧切半空间比较，由最大值原理及两个热核在 \(x\) 都为零，
\[
 0\le-\partial_{\nu_x}K_D(s,x,y)
 \le\frac{(x-y)\cdot\nu_x}{s}(4\pi s)^{-3/2}
                                   e^{-|x-y|^2/(4s)} .               \tag{4}
\]
右端直接微分镜像热核。可先对非负光滑源比较再趋点源。从对角线上同一比较还得
\[
 \sum e^{-s\mu_j}|g_j(x)|^2\le s^{-1}(4\pi s)^{-3/2},\qquad
 \sum e^{-s\mu_j}|\phi_j(y)|^2\le(4\pi s)^{-3/2}.
\]
第一式取 \(x-\epsilon\nu_x\) 的对角热核除以 \(\epsilon^2\) 再取极限，用 \(1-e^{-\epsilon^2/s}\le\epsilon^2/s\) 和 Fatou 即可。第二式积分用 Minkowski 得 \((\sum e^{-s\mu_j}|b_j|^2)^{1/2}\le m(4\pi s)^{-3/4}\)。

因 \(s^{-5/2}e^{-\delta^2/(4s)}\) 在 \(0<s\le t\) 上递增，(4) 给
\[
 \left\|\int_0^t e^{s\lambda}\partial_\nu e^{-sA}\sigma\,ds
       \right\|_{L^\infty(\Sigma)}\le m E_1
\]
其中 \(E_1,E_2\) 为 (2) 中两项。对高于 \(L\) 的部分，取出 \(e^{t\lambda-tL/2}/(L-\lambda)\)，另半指数用上述两式在 \(s=t/2\) 作 Cauchy，得
\[
 \left\|\sum_{\mu_j>L}\frac{e^{-t(\mu_j-\lambda)} b_j}{\mu_j-\lambda}
                         g_j\right\|_\infty\le m E_2 .                \tag{5}
\]


## 3　完整迹配平与下界

若该侧匹配，夹层或诸差室中的真场补零给 \(V\in H_0^1(D)\)，\((A-\lambda)V=\sigma\) 于形式对偶，且在 \(\Sigma\) 附近恒零。故 \(b_j=(\mu_j-\lambda)\int_D V\phi_j\)。取 \(a_j=e^{-t(\mu_j-\lambda)}\int_D V\phi_j\)，第一项为零。全列的边界和是
\[
 \partial_\nu e^{-t(A-\lambda)}V
     =-\int_0^t e^{s\lambda}\partial_\nu e^{-sA}\sigma\,ds .
\]
先在正时刻积分，初值项由 (4) 和 \(V\) 的正距支撑趋零。截去高阶用 (5)，得 (2)。本征值恰为 \(\lambda\) 时保留 \(V\) 的真实投影，不必由 \(b_j\) 恢复该投影。

反向测试用真实总场 \(U=U_i(-\omega)\)，其在物理内壁零迹，在 \(\Sigma\) 不要求零。写 \(u_j=\int_D U\phi_j\)，Green 公式给
\[
               (\mu_j-\lambda)u_j=-\int_\Sigma U g_j.
\]
另有
\[
  \sum_j e^{-t(\mu_j-\lambda)} b_j u_j
       =\sigma(U)+\int_0^t\int_\Sigma U e^{s\lambda}
                                     \partial_\nu e^{-sA}\sigma\,dS\,ds .
\]
后一式正时刻求导即得，初值由紧内部的热核逼近及 \(|e^{-sA}U|\le\|U\|_\infty\) 对有限测度作支配收敛。删去 \(\mu_j>L\) 的项用上式第一行及 (5)。对留下项插入任意 \(a_j\)，用 Cauchy 后取最小，得到
\[
 |\sigma(U)|\le
 (\|U\|_{L^2(D)}^2+\|U\|_{L^2(\Sigma)}^2)^{1/2}\mathcal D_{L,t}
             +\|U\|_{L^1(\Sigma)}m E(\delta,L,t).                    \tag{6}
\]
由互易，左边正是 \(4\pi|A_i(\omega,d)-A_G(\omega,d)|\)。可直接将真实差场 \(U_i-\mathbf1_G U_G\) 与 \(U_i(-\omega)\) 配对，在外球只留下平面波和出射波的配对，物理壁两项都零。对固定件，\(U_i(-\omega)\) 的所用范数在方向球上一致有界。取任意观测开集的二范数，两侧相加得 (3) 左式。


## 4　任意固定截断球上的上界

记 \(\Pi\) 为 \(A\) 在 \(\lambda\) 的投影，允许为零，用实基对 \(\sigma\) 定义。取去核逆 \(Z=(A-\lambda)^\dagger\sigma\)，即解
\[
 (A-\lambda)Z=\sigma-\Pi\sigma,\qquad \Pi Z=0 .
\]
它在外球领光滑。可以加一核元得到 \(Z'\)，使 \(\partial_\nu Z'\) 在 \(\Sigma\) 上正交于全部核法导。核法导独立，故此选择是连续线性的。定义
\[
          Y(d)=(\Pi\sigma,\partial_\nu Z'|_\Sigma).
\]
任一有限方向 Taylor 组合满足 \(Y=0\) 当且仅当该侧匹配。正向以 \(\Pi\sigma=0\) 及外球零 Cauchy 数据将 \(Z'\) 向外补零，源支撑以外的无界公共外域由唯一延拓给零，按第 175 轮 §1 拼接。逆向取 §3 的 \(V\)，和 \(Z\) 之差为核元。故由[第 180 轮 §§3–4](single-180.md)的有限阶分解，\(\sum_i\|Y_i(d)\|\le C F(d)\)。这里 \(Y_i\) 关于真实方向解析，源用形式对偶处理，法导在外球领由固定阶估计取得。只有比较常数允许依赖于非核谱距。

在 (1) 取 \(a_j=e^{-t(\mu_j-\lambda)}\int_D Z'\phi_j\)。第一项平方根为 \(\|\Pi\sigma\|_2\)。全列边界和等于
\[
       \partial_\nu Z'
        -\int_0^t e^{s\lambda}\partial_\nu e^{-sA}\sigma\,ds
        +t\partial_\nu\Pi\sigma .
\]
初值可将 \(Z'\) 在外领取光滑截断，其余用 (4)。该截断及其 \(A\) 像都光滑且零值于外球，因为 \((A-\lambda)Z'=-\Pi\sigma\) 在外领，故截断属 \(D(A^2)\)。由椭圆估计有 \(C^1\) 收敛。尾项仍用 (5)，核空间上法导连续，得 (3) 右式。整个方向球的比较只为解释检验力度，实际单向拒绝只用 (2)。

**局限。** 对同测方向任意截断都通过。要由此证明原题，仍需对任意一对不同真空体排除所有级同时通过。第 181 轮的退化列也提醒，固定对的常数不能用跨几何的可辨识性代替。

