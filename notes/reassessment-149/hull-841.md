# 第 841 轮附证　直接沿最后出口积分时出现的侧面通量

沿用[径向体积分稿](radial-841.md)的 \(I,X,u,p,V,q,R,A,\Omega\)。假设 \(0\in I\)，允许 \(I\) 任意光滑。下面只用 \(F=F_0\) 或 \(F=A+C-r\)，其中 \(C\) 是该稿 §五的任一可用常数，后一权只在 \(r\le A\) 用。两种处理非星形的方法各给一条完整不等式，侧面项与原稿 (11) 不要重复加在同一式中。

## 一　最后出口围出的集合有有限周长

定义
\[
 K=\bigcup_{0\le t\le1}t\bar I,\qquad
 a_*(\omega)=\max\{s:s\omega\in\bar I\},\qquad
 K=\{r\omega:0\le r\le a_*(\omega)\}.
\]
这是紧集。取 \(\overline B_b\subset I\)，在每个 \(x\in\partial K\) 选 \(x=t y\)，其中 \(y\in\partial I\) 且 \(t\ge b/A\)。因 \(tI\subset K\)，原壁统一内切球给 \(\partial K\) 每点一个半径 \(\rho>0\) 的统一内切球。

这里直接验证所需正则性。记球心 \(x+\rho v_x\)。用有限组按位置直径小于 \(\rho/2\)、方向距同一单位向量 \(v_0\) 小于 \(1/4\) 划分边界。对同组的 \(x,y\)，由各自内切球不含另一边界点，
\[
 |(y-x)\cdot v_0|\le |y-x|^2/(2\rho)+|y-x|/4\le |y-x|/2 .
\]
故每组是平面子集上的 Lipschitz 图，能延成整平面上的图。边界面积有限，管邻域体积为 \(O(\epsilon)\)。由指示函数卷积梯度仅在这条管内且为 \(O(1/\epsilon)\)，即得 \(K\) 有限周长。以下用有限周长集的 Gauss–Green 公式，只计约化边界 \(\partial^*K\)。

写
\[
 \Gamma=\partial^*K\cap\partial I,\qquad
 \Sigma=\partial^*K\setminus\bar I .
\]
在 \(\Gamma\) 上几乎处处，半空间吹起和 \(I\subset K\) 给 \(\nu_K=\nu_I\)，且 \(\nu_r=n\cdot\nu_I\ge0\)。负号会使同一射线往外进入 \(I\)，故该点会在 \(K\) 内部。在 \(\Sigma\) 上几乎处处，有
\[
                         n\cdot\nu_K=0 .
\]
确实上面的表示 \(x=t y\) 这时有 \(0<t<1\)。由 \(tI\subset K\) 的半空间吹起给 \(\nu_K(x)=\nu_I(y)\)。若 \(y\cdot\nu_I(y)\ne0\)，稍增或稍减 \(t\) 便使 \(x/t\) 进入 \(I\)，矛盾。

## 二　侧面项和影区质量

在 \(Y=\mathbb R^3\setminus K\) 用射线原函数 \(L\) 及 \(J\)。取 \(x\in\partial K\) 时整条前向射线均在 \(\bar X\)，否则 \(x\) 在 \(K\) 内部。因此 \(L\) 的外侧边界值始终用真实外侧的 \(\nabla_S V\) 积分，碰到与射线重合的原壁段也如此。把 \(V\) 从闭外域光滑延进实体，再按射线公式定义辅助 \(L\)，得到邻近 \(\partial K\) 的光滑延拓。只在 \(Y\) 内使用 Helmholtz 方程。故不需假设 \(L\) 从阴影侧也有同一极限。

令
\[
 \begin{aligned}
 P_F={}&\int_\Gamma F(r)
     [\nu_r(1-|L|^2)+2\Re(\bar p\,L\cdot\nu_I)]\,d\mathcal H^2,\\
 S_F={}&2\int_\Sigma F(r)\Re(\bar V L\cdot\nu_K)\,d\mathcal H^2 .
 \end{aligned}
\]
原稿 (3) 在 \(Y\) 用 Gauss–Green 积分，照 (4) 或 (8) 保留远球项，并用 §五球面引理，得到
\[
 \int_{B_R\setminus K}|V|^2\le P_F+S_F .
\]
于是非空同测差室必须有
\[
 \boxed{\qquad |\Omega|/2<
       P_F+S_F+\int_{\Omega\cap K}|V|^2\,dx .\qquad}                 \tag{12}
\]
可将最后一项扩大到整个 \(K\setminus\bar I\)。\(P_F\) 在 \(\nu_r>0\) 可依 (5) 配方。在 \(\nu_r=0\) 保留未经除法的表达式。出射场与其原函数来自同一压力 \(V=S_k q\)。未对阴影区域额外施加零迹。

若在球面光滑弧 \(\gamma\) 两侧最后出口图有不同极限 \(a_-<a_+\)，侧面中由跳跃形成的规则部分可写作 \(x=r\omega\)，\(\omega\in\gamma\)，\(a_-<r<a_+\)。若该部分不在原壁上，则其贡献正是
\[
 2\int_\gamma\int_{a_-}^{a_+}
       F(r)\,r\,\Re(\bar V L\cdot n_\gamma)\,dr\,d\ell(\omega).
\]
\(n_\gamma\) 是球上从高侧指向低侧的单位余法向。面积元 \(r\,dr\,d\ell\) 来自径向与角向两条正交切向。一般式 (12) 不要求跳跃分成有限条光滑弧，也不要求把所有径向切面预先分类。

## 三　避免掠射奇异的粗界

令 \(\delta\) 为每条射线上 \(K\setminus\bar I\) 径向开段长度的上确界，空集取零。每段两端均在 \(\partial I\)，因为原点在 \(I\) 内，最远端来自真实壁。取
\[
 U=\sup_{\bar X\cap\overline B_A}|\partial_r u|,\quad
 W=\sup_{\bar X\cap\overline B_A}|\nabla_T V|,\quad
 B(r)=\sup_{\omega}|L(A,\omega)|+(A-r)W,\quad
 E=1+U\delta/2 .
\]
由最近端估计，\(K\setminus\bar I\) 上 \(|V|\le E\)。在 \(\partial K\) 的外侧射线有 \(|L|\le B(r)\)。于是 (12) 右侧可控于
\[
 \int_\Gamma F\min\{\nu_r^{-1},\,\nu_r+2B\sqrt{1-\nu_r^2}\}
  +2E\int_\Sigma FB+E^2|\Omega\cap K| .                             \tag{13}
\]
前两项均按面积积分，\(\nu_r=0\) 时第一候选记为 \(+\infty\)。无需给最后出口的斜率平方单独作可积假设。若 \(I\) 严格星形，\(\Sigma\) 和影区均空，(12) 恰回原稿 (5) 形式。在一般几何上两项均可能大，尚无统一消元。

