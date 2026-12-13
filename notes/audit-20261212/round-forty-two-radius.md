# 第四十二轮　从双角球谐块检验真实实体的外接半径

[Danus 事实 88872845c87448c2](../../experiments/danus/signed-runs/round42-radius/88872845c87448c2.md) · [核验 1fa768991d07a4d2](../../experiments/danus/signed-runs/round42-radius/verification.json) · [入图回执](../../experiments/danus/signed-runs/round42-radius/receipt.json) · 本文为独立文本核验通过的数学证明，未经 Lean 内核验证。

[上一轮抽象反模型](round-forty-one-abstract.md) · [两壁完整拼接](round-thirty-eight-assembly.md) · [半正定二择](round-forty-one-cross.md) · [真实夹层的有限接收点风险](round-forty-one-model.md)

上一轮构造了互易、酉、相对谱同号且有一个共同平面波列的抽象算子对。这里给出一个能排除它的物理条件。条件用到两实体的**完整双角远场差**，即把所有入射方向和所有观测方向都保留的辅助算子。它可以用来审查给定候选或反模型。仅凭一束入射的测量，不能按下文直接算出这个指标。

## 1　结论

设 \(D_1,D_2\subset\mathbb R^3\) 为光滑、有界、非空、连通的声软域，各自外域连通，\(k>0\)。入射为 \(e^{ik\theta\cdot x}\)，总场 Dirichlet 迹为零，出射修正按 \(e^{ikr}/r\) 取复远幅。令 \(F_i\) 为以球面面积积分的远场算子，\(A=F_2-F_1\)。中心 \(c\in\mathbb R^3\) 可任取。写
\[
 A_c(\omega,\theta)=e^{ik(\omega-\theta)\cdot c}A(\omega,\theta),
 \qquad R_c=\max_{x\in\overline D_1\cup\overline D_2}|x-c|.
\]
这里 \(\omega\) 是观测方向，\(\theta\) 是入射方向。移动坐标原点至 \(c\) 时，入射平面波多出相位 \(e^{-ik\theta\cdot c}\)，相对新原点读取出射幅度多出 \(e^{ik\omega\cdot c}\)。

用 \(P_\ell\) 投影到**恰好第 \(\ell\) 阶**球谐，令 \(b_\ell=(2\ell-1)!!,\ b_0=1\)。取双指标上极限
\[
 \boxed{\displaystyle
 \beta_c(A)=\limsup_{h+\ell\to\infty}
   \left(b_h b_\ell\|P_h A_c P_\ell\|_{2\to2}\right)^{1/(h+\ell)} .}       \tag{1}
\]
这包括一个指标固定、另一个趋于无穷的序列。

1. 对任意物理对，\(\beta_c(A)\le kR_c\)。若两张壁与公共无界外域闭包的交集不含任一壁的相对开片，则每个中心都取等号。
2. 若两个**不同**的实体在同一束某实单位方向的平面波下有相同的全方向复散射远场，则对每个 \(c\) 都有
   \[
                    \beta_c(A)=kR_c>\pi .                              \tag{2}
   \]
3. [上一轮的具体算子差](../../experiments/danus/signed-runs/round41-abstract/568447b5b9dafa77.md)满足 \(\beta_0=2/e\)。因此，固定第一体为上一轮的球时，第二算子不可能来自真实声软实体。即使允许替换两体，也无法使其物理远场算子之差等于这个抽象差。

式 (1) 同时保留球谐次数、角空间中的位置以及双阶乘尺度。只看差算子奇异值的对数主阶会遗漏这些信息。

## 2　点源散射差的两个出射因子

以下移到以 \(c\) 为原点的坐标，记 \(R=R_c\)。选实标准正交球谐 \(Y_{\ell b}\)。令 \(H_\ell\) 为第一类球 Hankel 函数，\(j_\ell=\Re H_\ell\)。在 \(t>0\) 的每个紧子区间上，一致有
\[
             H_\ell(t)=-i b_\ell t^{-\ell-1}(1+o(1)).                    \tag{3}
\]
事实上，由 \(z=tH_\ell(t)\) 的径向方程 \(z''+(1-\ell(\ell+1)/t^2)z=0\) 和出射归一化，逐项代入得
\[
 H_\ell(t)=\frac{(-i)^{\ell+1}e^{it}}t
       \sum_{s=0}^{\ell}\frac{i^s(\ell+s)!}{s!(\ell-s)!(2t)^s}.
\]
用末项除这个多项式，第 \(\ell-a\) 项变为
\[
      \frac{i^{-a}(2t)^a}{a!}
           \prod_{j=0}^{a-1}\frac{\ell-j}{2\ell-j}.
\]
其模至多 \(t^a/a!\)，逐项趋于 \((-it)^a/a!\)，故总和趋于 \(e^{-it}\)。这给出式 (3)。由 Wronskian \(j_\ell H_\ell'-j_\ell'H_\ell=i/t^2\)，任意有限阶也没有正实零点。

令 \(\Phi(x,y)=e^{ik|x-y|}/(4\pi|x-y|)\)，用 \(s_i(x,y)\) 表示点源位于 \(y\) 时的**散射修正**。它在 \(x\) 变量中为出射齐次解，壁值为 \(-\Phi(\cdot,y)\)。当 \(y\) 在实体外域的紧子集内移动，壁数据关于 \(y\) 光滑并满足 Helmholtz。由光滑外域 Dirichlet 解对壁值的线性连续依赖，可对 \(y\) 微分。故 \(s_i\) 在外域中对两个变量分别满足齐次方程，在 \(x=y\) 也成立。若 \(p\) 位于该体开外域，则 \(s_i\) 在 \((p,p)\) 附近有界。

写 \(s=s_2-s_1\)。当 \(r,t>R\) 时，球面函数 \(s(r\omega,t\eta)\) 的 \((h,\ell)\) 系数矩阵为
\[
 \boxed{\displaystyle
   \frac{i k^2}{4\pi}\,i^{h+1-\ell}
      H_h(kr) H_\ell(kt)\,P_h A_cP_\ell .}                              \tag{4}
\]
可按如下次序验证，避免直接交换两串增长的 Hankel 级数。

* 先在 \(\eta\) 上对入射点源 \(\Phi(z,t\eta)\) 取 \(Y_{\ell b}\) 投影。在 \(|z|<t\) 得
  \[
               ik H_\ell(kt)j_\ell(k|z|)Y_{\ell b}(\widehat z).
  \]
  径向解内取正则 \(j_\ell\)，外取出射 \(H_\ell\)。源点球上径向导数外减内为 \(-1/t^2\)，由 Wronskian 得因子 \(ik\)。
* 球面密度 \(Y_{\ell b}\) 对应的入射波为 \(4\pi i^\ell j_\ell(k|z|)Y_{\ell b}(\widehat z)\)，可由 Legendre 的 Rodrigues 公式积分得到。因此两张壁上的投影点源数据与这个入射之比为 \(ikH_\ell(kt)/(4\pi i^\ell)\)。用解算子的线性连续性传至远场。
* 若出射解有第 \(h\) 阶远幅 \(v_h\)，则其第 \(h\) 阶径向值是 \(k i^{h+1}H_h(kr)v_h\)。与上一步相乘即为式 (4)。

## 3　等号由靠近裸壁点的点源奇性强制

固定 \(r=t>R\)。式 (4) 每个块的算子范数都不超过左侧光滑函数的 \(L^2(S^2\times S^2)\) 范数。由式 (3) 及有限阶非消失性，\(\beta_c(A)\le kr\)。令 \(r\downarrow R\) 得上界。

反过来，若 \(r_0>\beta_c(A)/k\)，则式 (4) 的双球谐展开在 \(|x|,|y|>r_0\) 处局部一致收敛。选 \(\beta_c(A)<\sigma<kr_0\)，当 \(h+\ell\) 足够大就有
\[
             b_h b_\ell\|P_h A_c P_\ell\|\le\sigma^{h+\ell}.
\]
在每个紧环上，两个 Hankel 因子除以对应双阶乘后，至多为常数乘 \((kr_0)^{-h-\ell}\)。由球谐加法公式，对两端球谐向量点评价只再付出 \(\sqrt{(2h+1)(2\ell+1)}/(4\pi)\)。几何级数控制全部块及其求和。所得延拓 \(s_{\rm ext}\) 局部有界，分布意义下对两变量分别满足 Helmholtz，因而分别光滑。

取 \(U\) 为 \(\{|x|>r_0\}\) 与两体公共外域之交的无界分支。先固定远处的 \(y\) 延拓 \(x\)，再对每个这样的 \(x\in U\) 延拓 \(y\)，得到
\[
                         s=s_{\rm ext}\quad\text{于 }U\times U .         \tag{5}
\]
这里没有假定去掉半径 \(r_0\) 的球以后公共外域仍连通。

假定 \(\beta_c(A)<kR\)，选 \(\beta_c(A)/k<r_0<R\)。取并集最远点 \(p\)，令 \(n=p/R\)。由于两体都在闭球内，任何经过 \(p\) 的壁均以 \(n\) 为实体外法向。在 \(p+z+u n\) 坐标中，\(z\perp n\)，把经过 \(p\) 的壁写成光滑图 \(u=f_i(z)\)，实体位于图的下侧。若某实体的闭包不含 \(p\)，则它不进入充分小的邻域。

在小图上方取 \(u>\max_i f_i(z)\)。从此处沿 \(n\) 可直达无穷远且不离开 \(|x|>r_0\)。到 \(u=0\) 之前留在小图内的共同外侧，之后由 \(u>0\) 已在半径 \(R\) 的球外。因此这些上图面对的就是式 (5) 中的 \(U\)。如果两图在邻域内恒相等，便有暴露共壁开片。否则总能取到一个可从 \(U\) 到达、位于另一体闭包外的壁点 \(x_0\)。只有一张图时直接取其点。交换编号后设 \(x_0\) 在第一张壁上。

取 \(y_a=x_0+a n\in U\)，\(a>0\) 足够小。固定 \(a\)，从 \(U\) 让 \(x\to x_0\)。由第一体的 Dirichlet 边值和式 (5)，
\[
         s_{\rm ext}(x_0,y_a)=s_2(x_0,y_a)+\Phi(x_0,y_a).
\]
让 \(a\downarrow0\)，右端第一项有界，末项模为 \(1/(4\pi a)\)，与左端局部有界矛盾。故没有暴露共壁开片时，每个中心都必须取等号。

## 4　只需一个共同平面波列就有严格尺寸下界

假设两体不同且在同一个实方向有全角复远场相等。[完整物理壁拼接定理 d2bdc43b5f38550b](../../experiments/danus/signed-runs/round38-joint/d2bdc43b5f38550b.md)排除了暴露共壁开片，因而第 3 节的等号适用。

还要独立用一次尺寸限制。设 \(G\) 是两外域交的无界分支，
\(K=\mathbb R^3\setminus\overline G\)，\(Q_i=K\setminus\overline D_i\)。由同一拼接定理，匹配元组到两份差室模态的投影单射，故至少一个 \(Q_i\) 上有非零 \(H^1_0\) Dirichlet 模态，特征值为 \(k^2\)。由于 \(K\subset B_R\)，将模态延零到 \(B_R\)，Rayleigh 商仍为 \(k^2\)。球的第一 Dirichlet 特征值由正径向基态 \(\sin(\pi r/R)/r\) 给出，为 \(\pi^2/R^2\)。等号不可能成立，因为延零的模态在非空开集 \(D_i\) 上为零。因此 \(kR>\pi\)。这里用的是**两体同在一个球内**，与[只限制一个实体的低频判据](round-twelve-double.md)所用假设不同。

令 \(a\) 为任意实单位向量。移动中心到 \(-ta\) 并让 \(t\to+\infty\)，由 \(|x+ta|=t+a\cdot x+O(t^{-1})\) 在并集上一致，得
\[
    \max_{x\in\overline D_1\cup\overline D_2} a\cdot x
        =\lim_{t\to\infty}\big(\beta_{-ta}(A)/k-t\big).
\]
这给出了闭凸包的支撑函数。

## 5　上一轮抽象差的精确数值

只考察[事实 568447b5b9dafa77](../../experiments/danus/signed-runs/round41-abstract/568447b5b9dafa77.md)中**具体构造**的算子，取原点为中心。令
\[
 \tau=\frac{ik}{2\pi},\qquad A=\tau^{-1}S_1(U-I),\qquad
 U e_j=e^{i\theta_j}e_j,\qquad
 \theta_j=\epsilon \exp\big(-\sqrt j\log(j+1)\big),\quad 0<\epsilon<1 .
\]
第一体为半径 \(1/k\) 的球，\(S_1\) 在每阶球谐空间上是模一标量。标准正交基 \(e_j\) 按嵌套空间 \(V_m\) 的正交差排序，\(V_m\) 来自次数至多 \(m\) 的多项式空间加两条标量约束。充分大的 \(m\) 有 \(\dim V_m=(m+1)^2-2\)。上一轮还给出了 \(A\ne0,\ A\delta_d=0\)。

取 \(m=\max(h,\ell)\) 充分大。前 \(m^2-2\) 个 \(e_j\) 与对应 \(S_1e_j\) 的次数都小于 \(m\)，故其秩一项不贡献 \((h,\ell)\) 块。其余部分直接用两侧正交基的算子范数得
\[
   \|P_h A P_\ell\|
       \le|\tau|^{-1}\theta_{m^2-1}
       \le C m^{-2m}.
\]
由 Stirling 公式，\(b_m=(2m)!/(2^m m!)=(\sqrt2+o(1))(2m/e)^m\)。故
\[
             b_hb_\ell\|P_h A P_\ell\|\le C'(2/e)^{2m}.
\]
由于 \(2/e<1,\ h+\ell\le2m\)，得 \(\beta_0(A)\le2/e\)。

反向取一个纯 \(m\) 阶单位向量 \(v\)，满足 \(V_m\) 的两条定义约束，这在 \(2m+1\) 维空间内一定可行。它属于 \(V_m\ominus V_{m-1}\)。利用 \(S_1\) 在该阶是模一标量，且正相位单调、全都小于 1，得
\[
 \|P_m A P_m\|
 \ge |\tau|^{-1}\left|\langle v,(U-I)v\rangle\right|
 \ge |\tau|^{-1}\sin\theta_{(m+1)^2-2}.
\]
末项的对数为 \(-2m\log m+O(\log m)\)。再对对角块使用 Stirling，得到 \(\beta_0(A)\ge2/e\)。两界都不依赖如何选择每个正交差中的标准正交基。

**固定第一体。** 若第二个算子来自真实实体，由 \(A\ne0,\ A\delta_d=0\)，两体不同且有一共同平面波列。仅用无暴露共壁开片和第 3 节的等号，便有 \(\beta_0=kR_0\ge1\)，因为第一体半径为 \(1/k\)。这与 \(2/e\) 矛盾。

**允许替换两体。** 如果同一个抽象差等于另两个实际算子之差，球面核光滑性保证仍有共同列且两体不同。这次没有预给任何实体半径，须再用第 4 节的 Rayleigh 商下界 \(\beta_0>\pi\)，仍然矛盾。

这个排除利用了完整的角向分块及其与物理空间点源奇性的联系。它没有证明所有真实候选的块证书都严格正定，也没有单凭角向酉性排除其余抽象零成本解。
