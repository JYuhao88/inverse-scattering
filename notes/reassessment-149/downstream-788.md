# 第 788 轮　每张下游平面上的总场及离轴矩

[787 独立证明](../../papers/coaxial/plane-sections.tex) · [785](sections-785.md) · [784](planes-784.md)

## 命题及量词

沿用 787 的假设。固定任意同测光滑对 \(I,O\)，包括横交。\(G\) 是无界公共外域，\(H=\mathbb R^3\setminus G\) 包括所有口袋。任选 \(\bar I\subset B_R\)，\(kR\ge1\)。只在 \(I\) 外用其真实总场 \(u=p+V,\ p=e^{ikd\cdot x}\)，令 \(M=\int_{\partial B_R}|V|^2\)。在每张 \(z=d\cdot x=t\ge8R\) 上，\(E=H\cap\{z=t\}\)，\(A=|E|\)，\(r=|x|,\ \mu=t/r\)。则
\[
  A\le11M,\qquad
  T=\int_E(\mu |u|^2+1-\mu)\le211 (R/t)^2 M .                 \tag{1}
\]
不对 \(O\) 的直径、几何常数、滚动球或频率乘其直径加界。同一个 \(I\) 用于每张平面。若 \(E\) 包含平片边界也按闭集计面积。

## 分部和符号

先同时处理 \(e=\pm d,\ e\cdot x=t,\ m=d\cdot e=\pm1\)，仍取 \(\mu=t/r\)。令
\[
 n=x/r,\quad X=\frac{n-\mu e}{1+\mu},\quad B=e^{-ikr}V,\quad
 \phi=r-d\cdot x,\quad f=\bar p u=1+e^{ik\phi}B .
\]
由 787 球面到平面的证明，整张平面 \(\Pi\) 上
\[
 \int_\Pi\mu |V|^2\le2M,\qquad
 \int_\Pi\mu^{-1}|\nabla B|^2/k^2\le124(R/t)^2M .
\]
由同稿最后一节，\(\int_E\Im(\bar u\partial_e u)=0\)，在所有这些平面成立。\(u\) 从 \(G\) 一侧连续至 \(\partial H\) 且为零。限制 \(\Im f\) 到 \(E\) 后在平面上补零得紧支 Lipschitz 函数。其弱梯度几乎处处为 \(\mathbf1_E\nabla_\Pi\Im f\)，包括零集上梯度几乎处处为零的情形。因
\[
 X\cdot\nabla_\Pi\phi=1-\mu,\qquad \operatorname{div}_\Pi X=1/r,\qquad
 |X|^2=(1-\mu)/(1+\mu),
\]
平面分部正好给出
\[
 J:=\int_E(1-\mu)\Re(f-1)
   =-\int_E\frac{\Im f}{kr}
     -\frac1k\int_E X\cdot\Im(e^{ik\phi}\nabla_\Pi B).
\]
令 \(N=k^{-1}\int_E\Im(\bar f e^{ik\phi}\partial_e B)\)。总场法向流展开为
\[
 0=\int_E\{\mu |f|^2+(m-\mu)\Re f\}+N.
\]
故下游 \(0=T+J+N\)。法向、切向导数正交，可对两项一次使用 Cauchy 不等式。利用 \(\mu|X|^2\le1-\mu,\ 1/r=\mu/t\) 有
\[
 T\le\sqrt T\,\left(\sqrt{124M}\,R/t+\sqrt A/(kt)\right).
\]
即使 \(T=0\)，随后的根号不等式仍成立。将常数函数的两个分量写成
\((\sqrt\mu,\sqrt{1-\mu})=(\sqrt\mu f,\sqrt{1-\mu})-(\sqrt\mu\bar p V,0)\)
得 \(\sqrt A\le\sqrt T+\sqrt{2M}\)。于是
\[
 \sqrt A\le\frac{\sqrt{124}/8+\sqrt2}{1-1/8}\sqrt M<\sqrt{11M}
 \quad(M>0).
\]
代回即得 (1)，因 \((\sqrt{124}+\sqrt{11})^2<211\)。

## 几何推论及反查

写 \(y=x-td\)。在 \(|y|\le t\) 时 \(1-\mu=|y|^2/[r(r+t)]\ge |y|^2/(4t^2)\)，其余点 \(1-\mu\ge1/4\)。故
\[
 \int_{E\cap\{|y|\le t\}}|y|^2\le844 R^2 M,\qquad
 |E\cap\{|y|>t\}|\le844 (R/t)^2 M .
\]
同面积的中心圆盘最小化离轴二阶矩（用内外差集置换即得），故
\(A\le\sqrt{8\pi\cdot211}\,R\sqrt M+844(R/t)^2M\)。
若离轴角至少 \(\theta\in(0,\pi/2)\)，该部分的面积至多 \(211(R/t)^2M/(1-\cos\theta)\)。

上游同一展开给 \(0=-A+\int_E\mu|V|^2-J+N\)。特别地
\[
 \left|A-\int_E\mu|V|^2\right|
 \le\sqrt{124M}\,(R/t)\left(\int_E\mu(|f|^2+|X|^2)\right)^{1/2}
   +\frac{\sqrt A}{kt}\left(\int_E\mu|f|^2\right)^{1/2}.
\]
先用 787 的 \(A\le64M\) 得到右端为 \(O(MR/t)\)。可以有入射与反射平衡。禁止把下游正项直接反向套用。共轭同时改变辐射条件。

增量是逐片和单侧的正量控制，区别于 647–648 在远尾累积的估计。仍容许近场和足够细的远端，无任何全称结论。下一步将 (1) 转成真实外件的压力限制，检查向量抵消的代价。
