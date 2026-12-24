# 第 1470 轮　把静态响应的二次余项做到端点，不用对数能量界

[二次型](quadratic-1470.md) · [中圈配准](checkquadratic-1470.md) · [人工界面](traceform-1470.md) · [极限伴随](limit-1469.md)

**内部纸笔候选。** 在二次型稿的几何、伴随及增广逆条件下，不加静态测度的非集中性，沿归一压力失配有非零弱极限 v 且 \(\sigma\to0\) 的子列，必须
\[
                         \sqrt E\le C_v\sigma^2 .                    \tag{1}
\]
因此当 \(\sigma=o(E^{1/4})\)，所有弱极限为零。这里没有将某一非零弱极限的常数统一到所有极小列。零弱极限仍容许二范数质量向高频逃逸。

关键是**只在宽 \(O(\sqrt\sigma)\) 的薄带里**把静态标量解乘以给定解的壁乘子。离开这条带立即改解齐次方程。在两个人工界面上，交换乘子的代价由一维核控制。本稿无须加强单个静态解的全域二范数。

## 一　尺度和截面迹

沿用[二次型稿](quadratic-1470.md)的 \(b,\mathfrak a,\tau,\phi,r,f=r-\phi\) 及 \(\mathcal V\)。暂只取充分小的正 \(\sigma\)，零项直接用该稿。写
\[
           D=C_0\sqrt\sigma,\quad S=\{|\tau|<D\},
           \quad \Sigma_\pm=\{\tau=\pm D\},\qquad
           B_\pm=\{\pm\tau>D\}\cap B.
\]
C₀ 固定充分大，故按该稿的子午连通性估计，逐项材料不达 \(\tau>D/2\)。所有量轴对称，面范数可换成带有界正权的一维弧长范数。记 \(\eta\in\mathcal V,\ \|\eta\|_{H^1(B)}\le1\)，有
\[
 \begin{array}{cc}
 \|f\|_{2,S}\le C\sigma, &\quad \|\eta\|_{2,S}\le C\sqrt\sigma,\\
 \|f|_{\Sigma_\pm}\|_2\le C\sigma^{3/4},
             &\quad \|\eta|_{\Sigma_\pm}\|_2\le C\sigma^{1/4},\\
 \|f|_{\Sigma_\pm}\|_1\le C\sigma . &
 \end{array}                                                         \tag{2}
\]
前两行先在 \(\Sigma\) 用 \(\int |r|\le2\sigma,\ \int|\eta|\le2\sqrt\sigma\)。圆上一维 \(\|u\|_2^2\le C\|u\|_1\|u\|_{H^{1/2}}\) 可将 Fourier 和拆在 \(N\sim \|u\|_{H^{1/2}}/\|u\|_1\) 证明。用迹界后沿法线积分，移到任一平行层的二范数误差不超过 \(C\sqrt D\|\nabla u\|_{2,S}\)（此处 u 指体函数）。再积过带宽即得。

最后一行需要利用方程。先在固定 \(B\setminus\bar K\) 上取 \(-\Delta+1\) 零 Dirichlet 解 v，源为 \(\Sigma_+\) 上的单位面源。则 \(\|\nabla v\|_\infty\le C\) 在固定内领两侧一致成立。一个直接证明是取法向折线 \(\min(\tau,D)\) 乘固定截断，法导跳跃恰好，体源逐片一致有界，余解用固定域 \(W^{2,p}, p>3\)。于是 \(\rho=v/\tau\) 在外领截断后有 \(|\rho|+|\tau\nabla\rho|\le C\)。同[二次型稿第一节](quadratic-1470.md)，用 Hardy 不等式及 \(\phi\ge0\) 得
\[
           \int_{\Sigma_+}\phi=b(\phi,\rho\phi)\le C\sigma.
\]
此处 \(\rho\) 在 \(\Sigma_+\) 虽只有分段光滑，每个固定 D 仍 Lipschitz。对支在远离 \(\Sigma\) 的外侧固定球领中的任意有界体源同样估计，故 \(\phi\) 在该领一范数为 \(O(\sigma)\)。齐次方程、零球迹和局部估计给 \(\|\partial_\nu\phi\|_{\infty,\partial B}\le C\sigma\)。

再用二次型稿中支配 \(|r|\) 的非负解，其内壁数据为 \(|r|_\Sigma\)，球面 Neumann 数据为 \(|\partial_\nu\phi|\)。对 \(\Sigma_\pm\) 面源各用相应域上 \(\Sigma\) 零迹、球上自然条件的固定域解作对偶。用 \(\min(|\tau|,D)\) 同上得内壁法导和球上值一致有界。于是 \(\int_{\Sigma_\pm}|r|\le C\sigma\)，证 (2)。
## 二　两侧的自由延拓与交换子

在每一侧 \(B_\pm\) 记 \({\cal P}\) 为给定人工界面迹的 b 最小延拓，内侧保留逐项材料零条件，外侧球面用自然条件。记 \(\mathcal B\) 为相应的迹能量型。下面 \(F=f|_{\Sigma_\pm},\ G=\eta|_{\Sigma_\pm}\)。由 f 的变分式 \(b(f,\eta)=\int_\Sigma\eta\)，f 在每一侧即为 \({\cal P}F\)，哪怕人工面切过内件也成立。确实在内侧 f 就是 r，零界面变分补零后属 \(\mathcal V\)。见[迹型稿](traceform-1470.md)。于是
\[
          \|F\|_\mathcal B\le C\sqrt\sigma,\qquad \|G\|_\mathcal B\le 1.
\]
取实或复光滑乘子 A,C 有一致二阶界。由该稿的一维核估计及 (2)
\[
 \begin{split}
 |\mathcal B(AF,G)-\mathcal B(F,AG)|
 &\le C_1\left[\sqrt D(\|F\|_2\|G\|_\mathcal B+\|G\|_2\|F\|_\mathcal B)
                  +D^{-1/2}\|F\|_1\|G\|_2\right]\le C_2\sigma,\\
 |\mathcal B(AF,CF)-\mathcal B(F,ACF)|
 &\le C_1\|F\|_1^2\le C_2\sigma^2 .                                  \tag{3}
 \end{split}
\]
第二式使用两个可能不同的乘子和相同实迹 F，不是由第一式和一次能量界直接得到。

为比较 b 与 \(\mathfrak a\)，还用下列体内界。写 \(\ell(x)\) 为到本侧人工面的距离，则
\[
 \|{\cal P}(AF)\|_{6/5}+\|\ell\, {\cal P}F\|_\infty
       +\|{\cal P}(AF)-A{\cal P}F\|_\infty\le C\sigma.                \tag{4}
\]
外侧的球面任意固定阶迹同阶。证明如下。对可行非负迹，最小延拓非负，且由**去掉逐项材料**后的同迹正解支配。只需对正部差测试，两侧共用相同外条件。取绝对值仍是可行迹，复值逐实相使用。自由域的轴对称 Poisson 核相对于子午弧长满足
\[
     0\le P(x,y)\le C\left(1+\frac{\ell(x)}
                               {\ell(x)^2+|y-y_x|^2}\right)
\]
在靠面固定领成立，外面有常数界。\(y_x\) 为投影，弧长取短弧。
可先在三维用 Green 核的 \(C/|x-y|\) 界，在两变量分别于半径 \(|x-y|/4\) 用零迹边界梯度估计，得到法导核 \(C\ell(x)/|x-y|^3\)，再积方位角。Green 界在靠人工面处也可用基本解作比较，远球的 Neumann 误差用一固定光滑正屏障吸收。各自由域是固定光滑面的平行族，离另一边界有固定正距，故常数一致。此核对 x 的 \(6/5\) 范数一致有界。乘 \(\ell(x)\) 或 \(|A(y)-A(x)|\) 后一致有界，后者用轴对称乘子。故 (4) 来自 (2)，差的估计对迹 \((A-c)F\) 先取稠密常数 c 再在几乎处处取 \(c=A(x)\)。球面高阶界由远离内面的齐次性给出。

## 三　估计新的临界值

现在取 \(A=\rho_u,\ C=\rho_v\) 对应二次型稿的两真实解，光滑截断。试函数 \(W_A\) 在带 S 内为 \(Af\)，在两侧各为 \({\cal P}(AF)\)。有 \(W_A+A\phi\in\mathcal V\)，因为与 \(Af\) 的差只在两侧，那里具有零人工面迹，内侧还满足逐项材料零条件。真实响应 \(w_u\) 与 \(W_A\) 之差满足
\[
                         \|w_u-W_A\|_{H^1}\le C\sigma .              \tag{5}
\]
确实对第一节的 \(\eta\)，从 \(b(W_A,\eta)-b(f,A\eta)\) 出发。两侧为 (3) 第一行，带上为
\[
                  \int_S(f\nabla\eta-\eta\nabla f)\cdot\nabla A
\]
由 (2) 控制到 \(O(\sigma)\)。换成 \(\mathfrak a(W_A,\eta)\) 的误差在带上用 (2)，两侧用 (4) 与 \(H^1\to L^6\)，球 DtN 项也由 (4) 控制。用统一逆即得 (5)。

由[二次型稿 (4)](quadratic-1470.md)相同的临界值展开（\(W_A\) 和 \(Af\) 在旧壁迹相同）
\[
                L(u,v)=2\int_\Sigma q_u q_v f
                         -\mathfrak a(W_A,W_C)+O(\sigma^2).          \tag{6}
\]
若 \(\Re(q_u q_v)=0\)，则 \(\Re(AC)=O(\tau^2)\)，其梯度为 \(O(|\tau|)\)，由外法二阶系数。带上直接展开 \(b(Af,Cf)\)，取实部后依次由
\[
        D^2\|\nabla f\|_2^2,\quad D\|f\|_{2,S}\|\nabla f\|_2,\quad
        \|f\|_{2,S}^2
\]
控制，均是 \(O(\sigma^2)\)。
每侧 b 实部用 (3) 第二行，余下只需估计 \(\mathcal B(F,\Re(AC)F)\)。把界面 \(\Re(AC)\) 沿平行法线常值延拓再固定截断，所得 \(C^1\) 范数为 \(O(D^2)\)，因切向求导不损失 \(\tau^2\)。用该乘子乘 \({\cal P}F\) 作比较延拓，故迹型实部至多 \(CD^2\sigma+C\sigma^2\)。最后两侧的质量项满足
\[
 \left|\Re\int_{B_\pm} W_A W_C\right|
       \le C\int_{B_\pm} \big((\ell^2+D^2)|f|^2+\sigma |f|+\sigma^2\big)
       \le C'\sigma^2.
\]
这里用 \(W_A=Af+O_{L^\infty}(\sigma)\)、(4) 以及粗界 \(\|f\|_2^2\le C\sigma\)。球面项由两份 (4) 得 \(O(\sigma^2)\)。合并得
\[
                \boxed{|\Re L(u,v)|\le C\sigma^2.}                  \tag{7}
\]
在这一步分别估计全域的静态二范数或分别估计两份近似误差到原先乘积 \(Af\) 的一阶距离，都可能损失对数。

用[中圈配准第三节](checkquadratic-1470.md)的 \(h=O_{H^1}(\sigma)\) 及其末式，固定内壁正交测试的 (7) 取代该稿 (3)。其余误差仍是 \(O(\sigma^2+a\sqrt\sigma)\)。左边除以 \(a=\sqrt E\) 的极限为 \(4\pi\int m W|v|^2>0\)，从而证 (1)。这里 v 已恢复为失配弱极限的记号。

**仍需警惕。** 没有得出 \(a/\sigma^2\) 必有正下界，尤其该比值趋零不触犯本稿。未用未知反例存在性作为结论。
