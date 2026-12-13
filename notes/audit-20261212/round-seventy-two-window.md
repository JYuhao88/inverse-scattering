# 第七十二轮　只控制夹层外伸体积时的两体谱检验

[总报告](round-seventy-two.md) · [上轮符号估计](round-seventy-one-amplify.md) · [真实近同测反模型](round-seventy-two-cross.md)

## 1　移动双壁与固定参考体

本篇所有实体均为三维非空有界连通光滑域，外域连通。\(U_X\) 是障碍物 \(X\) 的物理总场，向实体内补零。入射为 \(p=e^{ikd\cdot x}\)，\(k>0,\ d\in S^2\)。总场零 Dirichlet 迹，Sommerfeld 出射修正按 \(e^{ikr}A(\omega)/r\) 归一，\(q_X=\partial_\nu U_X\) 的法向从实体指向外域。匹配要求同一束入射下全角复远场相同。

给定 \(D\Subset B_L,\ T>L,\ \lambda=\lambda_2(D)\)，谱按重数从一计。设 \(\overline J_n\subset I_n\Subset B_L,\ Q_n=I_n\setminus\overline J_n\)。每对在 \((k_n,d_n)\) 精确匹配。假设

\[
 |Q_n\setminus D|\to0,\qquad \limsup k_n^2\le\lambda,\qquad d_n\to d .
 \tag{1}
\]

这允许两体都伸出 \(D\) 很远。共同伸出的实心部分不计入 (1)。下文不要求整个 \(I_n\) 的静态测度收敛，也不要求容量小、开孔正则或法导预先有界。

另取一项方向条件。在 \((\sqrt\lambda,d)\) 下，对 \(D\) 的每对独立实 \(\lambda\) 模态 \(u_i\) 以及不全为零的复数 \(a_i\)，下列两向量不在整壁处处平行。

\[
 (\Re(a_i q_D))_{i=1,2},\qquad(\partial_\nu u_i)_{i=1,2}.
 \tag{2}
\]

球满足全部方向，由一次球谐在非极非赤道纬圈的秩得到。任意固定光滑中心至多有有限个例外方向，见[相位分离](round-seventy-one-phase.md)。秩一系数时取垂直于像的内模态组合，在一个开片零 Cauchy 的矛盾已足够。秩二时对实线性映射求逆，得到 \(\Im(\overline{\partial_\nu u}\,q_D)=0\) 的复组合。使用第 41 轮全方向证书时，须排除每个可行方向。不能把有限例外略去。

省略 \(n\)，置

\[
\begin{split}
 H&=1+\|U_I\|_{L^2(B_T)},\qquad B=\|A_I\|_{L^2(S^2)},\\
 S_1&\le S_2\quad\text{为}\quad \mathbb C_{\mathbb R}\ni z\mapsto\Re(zU_J)|_Q
                    \in L^2(Q;\mathbb R)\quad\text{的奇异值},\\
 f_i&=\Re(z_i U_J)|_Q/S_i,\qquad
 h=|Q\setminus D|+\sum_i\left(\|f_i-P_Df_i\|_{H^1(\mathbb R^3)}^2+
                                      \int_{\partial D}|f_i|\right),\qquad N=h^{-1/2}.
\end{split}
\]

\(z_i\) 是实正交单位右奇异向量，\(f_i\) 在夹层外补零，\(P_D\) 投影到补零的整个实 \(\lambda\) 模态空间。\(h\) 包含未知真实场，下文第 6 节另说明如何用几何给出上界。

## 2　强相相对外场的指数下界

[事实 b766c7bb1d6fc476](../../experiments/danus/signed-runs/round72-relative/b766c7bb1d6fc476.md) · [核验](../../experiments/danus/signed-runs/round72-relative/verification.json)

有 \(k_n^2\to\lambda=\lambda_3(D)\)，\(|D\setminus Q_n|\to0,\ 0<h_n\to0\)，并有

\[
                        S_2/H\ \ge C e^{cN}.                         \tag{3}
\]

先说明紧性。两实相在连通夹层独立，否则续至无穷远与单束入射矛盾。由 Rellich 和延拓，在外壁上有
\(\partial_{\nu_Q}f_i=\Re(z_i q_I)/S_i\)。加入正的夹层规范基态。三列有强 \(L^2\)、弱 \(H^1\) 收敛子列，极限支撑在 \(\overline D\)，这里 Sobolev 和 (1) 已足够。三维极限空间的最大 Rayleigh 商不超过极限能量，故极限必为 \(\lambda=\lambda_3(D)\)。

夹层基态不能也趋于 \(\lambda\)。否则在三维极限中取正交于 \(D\) 基态的非零组合 \(u\)，即第二本征函数。对其逼近 \(u_n\) 和任一列 \(v_n\)，以 \(\sqrt{u_n^2+v_n^2}\) 作基态测试，能量亏损给
\[
 \int\frac{|u_n\nabla v_n-v_n\nabla u_n|^2}{u_n^2+v_n^2}\to0
\]
（同零处置零）。故 \(u\nabla v=v\nabla u\)，所有极限在 \(u\) 的两个节域上分别正比于它，容不下三维。若有第三个节域，取两个节域上的截断组合正交基态即可达到第二特征值，在第三个上消失，违背延拓。故基态有严格下隙。三列极限中正交于 \(D\) 基态的组合于是不能含夹层基态列，故 \(f_i\) 强 \(H^1\) 收敛到独立第二模态。迹连续性和模态几乎处处非零给出 \(h\to0\) 和充满。若 \(h=0\)，则夹层和 \(D\) 作为光滑正则开集相同，与 \(D\) 的外域连通矛盾。

反设沿子列 \(S_2/H\le e^{o(N)}\)。在 \(\overline D\) 外任意固定小立方体内，各列两符号支撑体积均不超过 \(h\)。[薄层衰减定理](../../experiments/danus/signed-runs/round71-small/d55c355bb676aa0f.md)使内部较小立方体上两列外法导测度的全变差均为 \(O(e^{-cN})\)。所以 \(q_I dS/H\) 在该处趋零。\(U_I/H\) 由局部能量截断和 \(L,T\) 间球面的出射表示在 \(B_T\) 强 \(L^2\) 预紧，弱 \(H^1\) 有界。极限在 \(D\) 内为零，外部由分布方程自由传播，入射系数为 \(b=\lim 1/H\)，故等于 \(bU_D\)。若 \(b=0\)，其范数应为一，矛盾。故 \(H\) 有界且 \(q_I dS\to q_DdS\) 于分布。

取 \(a_i=\lim (S_1/S_i)z_i\)，\(|a_1|=1\)。由 (2) 取实单位组合，使某一小片上外压强组合严格正而内模态组合外法导严格负。相应 \(f\) 的投影沿内法线深度 \(s\) 至少为 \(b_0s\)，\(b_0>0\)。在 \(f<0\) 的位置，
\[
 b_0s\le |f(p)|+\sqrt{s}\,\|\nabla(f-P_D f)\|_{L^2(\text{法线段})}.
\]
沿法线积分和 (1) 给出跨壁小立方体内负区体积 \(O(h)\)。薄层定理迫 \(f\) 的正外法导指数小，乘 \(S_1\le S_2\) 后仍趋零，与截断测试的严格正极限矛盾。各次抽列可重新选小片，若没有正的指数常数，先抽取对数比值不超过 \(o(N)\) 的反例列即可。

## 3　弱相不放大时的角谱

[事实 3e43e2848dac6a32](../../experiments/danus/signed-runs/round72-angular/3e43e2848dac6a32.md) · [核验](../../experiments/danus/signed-runs/round72-angular/verification.json)

若 \(\log(2+S_1+B)=o(N)\)，记 \(z=z_1\)，则 \(g=\Re(z U_I)\) 在 \(B_L\) 外任意固定闭环带上 \(C^1\) 指数小。取实正交规范球谐，所有 \(\ell\le c_0 N/\log N\) 同时满足
\[
 A_{\ell m}=\frac{2\pi i}{k}
              (1+(-1)^\ell\bar z^2)Y_{\ell m}(d_n)+O(e^{-c_1N}).
 \tag{4}
\]
至少一种奇偶性的括号模长不小于一。加法公式的各阶平方和为 \((2\ell+1)/(4\pi)\)。因此，无须预设次指数上界也有逐项二择
\[
                  S_1\ge e^{cN}\quad\text{或}\quad B\ge cN/\log N .      \tag{5}
\]
否则对 \(c\downarrow0\) 抽列会满足 (4) 的前提，同时违反它的范数下界。

**跨过参考壁。** 令 \(\sigma=\Re(zq_I)dS,\ \tau=\Im(zq_I)dS\)。正负部的 \((\Delta+k^2)\) 正测度分别控制反号外法导。在 \(f_1\) 上用固定截断得 \(\|\sigma\|_{\rm TV}\le CS_1\)。在外场两实相上同理得 \(\|q_I dS\|_{\rm TV}\le CH\)，法向反转不影响两符号之和。故 \(\partial_\nu f_2\) 在移动外壁的总变差至多 \(CH/S_2\)。取极限第二列法导非零的小片，必要时改号。取固定大 \(a\)，使 \(P_D(f_1+af_2),P_D(f_1-af_2)\) 内斜率分别严格正、负。上节单边衰减分别控制前者正外法导和后者负外法导。由 (3) 两者合用给出 \(f_1\) 的双边估计。乘 \(S_1\) 后，\(\sigma\) 在这一跨壁小立方体仍指数小。在 \(\overline D\) 外紧集直接用 \(f_1\) 两个符号。

**另一实相的巨大近场可以消去。** 令 \(\Phi=e^{ik|x|}/(4\pi|x|)\)，由全空间跳跃公式
\[
 g=\Re(zp)-\Re\Phi*\sigma+\Im\Phi*\tau .
\]
中间项局部 \(L^2\) 为 \(O(S_1)\)，因 \(|x|^{-2}\) 在三维局部可积。末项只需球上傅里叶限制，
\[
 \Im\Phi(x)=\frac{k}{16\pi^2}\int_{S^2}e^{ik\omega\cdot x}d\omega,\qquad
 \widehat\tau(k\omega)=\frac{-4\pi}{2i}
         \left(z A(\omega)-\overline{zA(-\omega)}\right).
\]
所以 \(g\) 局部 \(L^2\) 至多 \(C(1+S_1+B)\)，允许 \(H\) 远大于这个量。

在跨壁小立方体内侧选 \(|P_D f_2|\) 有固定正下界的小方块，\(L^6\) 嵌入使其中漏出 \(Q\) 的体积为 \(O(h^3)\)。\(g\) 在 \(I\) 内补零。按局部 \(L^2\) 范数加一归一后，对正负部作上轮薄层迭代，得更小内块上的指数衰减。此步只用局部 Caccioppoli、零迹截断和支撑体积。沿小立方体与 \(\overline D\) 外部的连通并，在每个紧含的球中减去 \(-\Re\Phi\) 与该球内 \(\sigma\) 的卷积，其局部 \(L^2\) 指数小。余项齐次，提升为四维调和函数 \(e^{kt}u(x)\)，由球内齐次展开得球 \(L^2\) 范数对数凸。三维输入控制同半径四维球，四维输出控制稍小的三维球。经过有限球链，次指数上界下的指数小量仍有正指数。抵达外环后用内点正则性。

在 \(r>L\) 上，\(g\) 的径向读数为
\[
 4\pi\Re(z i^\ell)Y_{\ell m}(d_n)j_\ell(kr)
 +\Re\!\left(z k i^{\ell+1} A_{\ell m}(j_\ell+i y_\ell)(kr)\right).
\]
值和径向导数同时指数小。Wronskian 为 \(1/(kr^2)\)，三项递推给系数及导数上界 \(C\exp(C\ell\log(\ell+2))\)。故在 (4) 的阶数内，取 \(c_0\) 足够小后，两个径向系数仍指数小。解线性方程组即得 (4)。

## 4　任意单体的双符号估计

[事实 9bb9cca061de658e](../../experiments/danus/signed-runs/round72-twosign/9bb9cca061de658e.md) · [核验](../../experiments/danus/signed-runs/round72-twosign/verification.json)

本节不需要匹配、第二体或 (2)。固定 \(L<T\) 和正紧频段，令
\[
 M=\max_{z=1,i}\ \min_{s=\pm1}
            \|(s\Re(z U_I))_+\|_{L^2(B_T)}.
\]
有与几何无关的常数使
\[
                   B\log(2+B)\le C\log(2+M).                         \tag{6}
\]
这给出比只控制整个场的范数更强的限制。若某个实部的单一符号在小孔腔内任意大，另一符号仍小，仅靠此前者无法产生任意大的散射截面。

对两个实相各取一固定环带 \(L<r<T\)。有符号均值由零阶读数控制为 \(O(1+B)\)，较小符号的 \(L^1\) 至多 \(CM\)，故总 \(L^1\) 为 \(O(1+B+M)\)。调和提升的内估计给内部球面相同阶的迹界。球面上散射部分的乘子为 \(k i^{\ell+1}h_\ell^{(1)}(kr)\)。由[固定正参数的大阶展开](https://dlmf.nist.gov/10.53)，\(1/|h_\ell^{(1)}|\le C(C'/\ell)^\ell\)。分开前 \(m\) 阶与余尾，球谐加法公式给
\[
 |A(d_n)|\le C(m+1) B+C(1+B+M)(C'/m)^m .
\]
由光学定理 \(kB^2=4\pi\Im A(d_n)\)，当 \(B\) 大时取 \(m=\lfloor\varepsilon B\rfloor\)，固定小 \(\varepsilon>0\) 吸收前项，得到 (6)。

若 \(M\to\infty\)，在任一固定内环带 \(U_I/M\to0\) 光滑成立。因为局部 \(L^1\) 给内点预紧，而由 (6) 每个固定阶系数趋零。出射表示把该结论延伸到 \(T\) 之外的领圈。选达到 \(M\) 的实相 \(w\) 并抽列固定，两个符号分别除以**自己的**范数。若 \(|D\setminus I|\to0\)，\(k\to k_*\)，则有两个 \(H^1\) 弱、\(L^2\) 强极限 \(v_\pm\)，均非负、互不相交、范数一、在 \(D\) 及 \(B_L\) 外为零。正部截断的能量恒等式给
\[
       v_\pm\in H^1_0(B_L\setminus\overline D),\qquad
       \int|\nabla v_\pm|^2\le k_*^2 .
\]
只用弱下半连续性，不主张能量相等。梯度交叉项几乎处处为零。故 \(\lambda_2(B_L\setminus\overline D)\le k_*^2\)。在 (1) 下，若余区第二特征值大于 \(\lambda\)，则 \(M,B\) 均有界。余区第一特征值仍可低于 \(\lambda\)，\(H\) 也没有被证明有界。

## 5　可用两体截断 Dirichlet 谱排除的情形

[事实 1d137e470e793203](../../experiments/danus/signed-runs/round72-window/1d137e470e793203.md) · [核验](../../experiments/danus/signed-runs/round72-window/verification.json)

取任意固定 \(R>L\)，记 \(E_X(R)=B_R\setminus\overline X\)，两端都取 Dirichlet 条件，记 \(n_X(\rho)\) 为其落在 \([k^2-\rho,k^2+\rho]\) 中的特征值重数和。设
\[
             \alpha=e^{-cN},\qquad\beta=e^{-cN/\log N}.
\]
在 (1)、(2) 下，对某个统一 \(c>0\)，充分大时必须 \(n_J(\alpha)\ge1\)，且以下两行至少一行成立。

| 分支 | 必要条件 |
|---|---|
| 内体 | \(S_1\ge e^{cN},\quad n_J(\alpha)\ge2\) |
| 外体 | \(\lambda_2(E_I(R))\le k^2+\beta,\quad n_I(\beta)\ge1\) |

若 \(\lambda_2(B_L\setminus\overline D)>\lambda\)，内体行必成立。这里是任给固定截断半径的自伴谱。真实出射极点须另证，见[严格二重的偏移](round-seventy-two-pole.md)。

**证明。** 在 \(L<r<\min(T,R)\) 选固定光滑过渡环带，径向截断 \(\chi\) 内侧为一、外侧为零。对 \(\chi\Re(z_2U_J)\) 的残差仅来自过渡环带，那里 \(U_J=U_I\)，故残差至多 \(CH\)，质量范数至少 \(S_2\)。由 (3) 及谱定理得第一项。若 \(M<e^{\delta N}\)，取 \(\delta>0\) 足够小，由 (6) 和 (5) 得 \(S_1\ge e^{bN}\)，\(b>2\delta\)。任意实单位组合的截断范数至少 \(S_1\)，残差至多 \(C(1+M)\)，故谱投影在两维平面上单射。

若 \(M\ge e^{\delta N}\)，在固定过渡环带有
\[
             \|U_I\|_{C^1}\le CM\exp(-c'\log M/\log\log M).
\]
取稍宽的环带，在更靠内的固定半径 \(r_1>L\) 处用第 4 节的迹界。前 \(m\) 阶在宽环带上 \(L^2\) 至多 \(C\exp(Cm\log(m+2))B\)。高阶则由 \(|h_\ell^{(1)}(kr)/h_\ell^{(1)}(kr_1)|\le C\rho^\ell\)，\(\rho<1\)，界为 \(C\rho^m(1+B+M)\)。取 \(m=\lfloor\varepsilon\log M/\log\log M\rfloor\)，应用 (6) 及内点估计即得。由更靠内固定球面的出射表示，直到 \(T\) 都保留此界。

取达到 \(M\) 的 \(w\)。截断后两个符号的质量范数仍各至少 \(M/2\)。\(\chi w\) 的相对残差至多 \(C\exp(-c'\log M/\log\log M)\)，得外体谱窗命中。分别测试两符号有
\[
 \int \big(|\nabla(\chi w_\pm)|^2-k^2|\chi w_\pm|^2\big)=\int |\nabla\chi|^2 w_\pm^2 .
\]
二者张成的平面给第二特征值上界。这里只得到一个近谱值加一个第二谱上界，不能据此宣称外体两枚近谱值。

## 6　几何尺度与严格证书

第 2 节已经验证夹层基态的固定下隙。[第 71 轮第 2 节](round-seventy-one-amplify.md)中投影余项估计的实际体积变量是 \(m=|Q\setminus D|\)。直接沿用该节直到最后一步，保持 \(m\) 不放大，得到
\[
 h\le C e,\qquad e=(k^2-\lambda)_++|Q\setminus D|.
\]
因此谱窗中可用 \(e^{-1/2}\) 替换 \(N\)，同时减小指数常数。这里的 \(e\) 是误差变量。[上轮谱估计稿](../../experiments/danus/signed-runs/round71-spectral/receipt.json)有肯定文字意见但网关未入图。本节的纯几何版本保留纸笔证明级别，前五节的签收版使用 \(h\)。

例如在余区第二谱严格大于 \(\lambda\) 时，若内体截断谱在 \(k^2\) 的任意某个固定幂次 \(e^p\) 窗中至多一个特征值，则这样的匹配序列不存在。若两体的包络更大，内体仍只有一枚可用的临界谱值，就必须额外验证外体行。若 (2) 对全部方向成立且这些谱排除在几何列上最终成立，则任何无穷多个零成本实例都可抽方向收敛子列，推出矛盾。由[第 41 轮二择](round-forty-one-cross.md)，对最终每对具有非零拼接空间的实例存在严格正定证书。这个推论没有构造统一裕量，亦未处理方向例外或两行可同时满足的极窄共振。

## 7　为什么不能把外体陷获相直接算作内体的第三列

若 \(H\) 发散而 \(M\) 有界，外体归一化极限可留在 \(B_L\setminus\overline D\)。把它向 \(I\) 补零再放入 \(J\) 的变分空间，会留下 \(q_I/H\) 与测试函数在 \(\partial I\) 上的配对。薄的 \(Q\setminus D\) 可以携带正容量，体积收敛未给出该配对小。

独立反驳得到一个有限维检验。以正交基 \((s_1,s_2,u,w,c)\) 表示大空间，小空间取 \(u\) 轴，实对称矩阵 \(K\) 的非零元为
\[
 K_{s_1 w}=K_{s_2 c}=\varepsilon,\quad K_{uw}=K_{cc}=1
\]
及对称项。令 \(W=(\eta e_u,e_c),\ A=K-iWW^t\)，源为 \(W(1,1)^t\)。在小空间压缩求解得 \(i e_u/\eta\)。大空间解为
\[
             i e_u/\eta-i e_{s_1}/(\eta\varepsilon)+e_{s_2}/\varepsilon.
\]
代回可见两者 \(W^t\) 输出相同。余区 \((u,w,c)\) 上 \(K\) 的谱为 \(-1,1,1\)。当 \(\eta,\varepsilon\downarrow0\)，\(A\) 的极限零特征值只有两维，余块可逆，故小盘内仅两维。此例只测试压缩、对称性和耗散的推论，没有实现声软壁、入射平面波或球面传播。要证明第三维，仍需在内体测试空间上控制上述真实法导，或给出外区的额外下谱界。
