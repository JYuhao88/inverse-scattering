# 第二十六轮　双模同阶平移迹的抵消与边界集中

[上轮混合微分迹](round-twenty-five-mixed.md) · [第九轮正谱投影](round-nine-double.md) · [第五轮辐射矩阵](round-five-words.md)

## 1　同阶两列同时变化

固定 \(k>0\) 及实单位方向 \(d\)。设 \(I,O\subset\mathbb R^3\) 是非空有界连通光滑声软域，各自外域连通，\(\bar I\subset O\)，\(Q=O\setminus\bar I\) 连通，且 \(k^2\) 处**完整**夹层 Dirichlet 实重数为二。假定两体对同一束 \(P=e^{ikd\cdot x}\) 的复散射远场在全观测球相同，总场零迹，散射修正出射。内体总场 \(U\) 在 \(X=\mathbb R^3\setminus\bar I\) 上有定义，\(U,\bar U\) 在夹层张满复本征空间。记散射项的 \(e^{ikr}/r\) 系数为 \(A\)，\(A^\#(\omega)=\overline{A(-\omega)}\)。

球面面积 \(L^2\) 归一化的复球谐空间 \(\mathcal H_N\) 只取**恰好** \(N\) 阶，按齐次调和多项式取代表。\(T=\nabla/(ik)\)，\(\gamma\) 取内外两壁 Dirichlet 迹，像空间用两壁面积 \(L^2\) 直和范数。对 \(N\ge1\) 和 \(\xi=(p,q)\in\mathcal H_N^2\)，令
\[
 M_N\xi=pA+qA^\#,\quad K_N=\ker M_N,\quad
 W_\xi=p(T)U+q(T)\bar U,\quad L_N\xi=\gamma W_\xi .
\]

[上轮定理](../../experiments/danus/signed-runs/round25-mixed/d5caf61756e49900.md)给出了固定一个场后取同阶微分的估计。本轮允许 \(p,q\) 随 \(N\) **独立变化**。一个角向抵消方向足以改变最小奇异值的量级，哪怕每个固定的非零模态都有辐射。[第九轮](round-nine-double.md)使用各方向辅助 Herglotz 入射的正向计算，对带惩罚的球面算子取正谱投影。下文直接研究双模微分迹像空间在两壁上的投影，两种投影的定义域、极限参数和观测量均有区别。

先设 \(A,A^\#\) 线性无关，即两实模态的辐射 Gram 矩阵正定。则以下两种情形恰居其一。

* **一般情形。** 充分大 \(N\) 时 \(K_N=0\)，全部 \(4N+2\) 个奇异值至少 \(N!e^{-CN}\)。
* **例外情形。** 存在一个实正交标架、整数 \(m\ge1\)、常可逆矩阵 \(S\) 与开极坐标柱上不恒零的实解析函数 \(H\)，满足
\[
 (A,A^\#)=H(\theta,\varphi)
       (e^{im\varphi},e^{-im\varphi})S .                              \tag{1}
\]
  此处 \(m\) 指方位阶。两极的 \(A\) 皆零。设 \(Y_N^{\pm m}\) 采用相同的实纬向因子，分别乘以 \(e^{\pm im\varphi}\)，均归一化为单位范数。\(N<m\) 时 \(K_N=0\)，\(N\ge m\) 时它由 \(S^{-1}(Y_N^{-m},-Y_N^m)^t\) 张成。充分大 \(N\) 时至少 \(4N+1\) 个奇异值仍满足上述阶乘下界。最小值 \(s_N\) 满足
\[
 \frac{C^{-N}}{N!}\le s_N,\qquad
 c|r_N|-\frac{C^N}{N!}\le s_N\le C|r_N|+\frac{C^N}{N!},
 \quad r_N=Y_N^m(d),\qquad c\le s_N+s_{N+1}\le C .                 \tag{2}
\]

共同的估计为
\[
 \boxed{\ \|M_N\xi\|_2\ge e^{-CN}\operatorname{dist}(\xi,K_N),\qquad
 \|L_N\xi\|_2\ge N!e^{-CN}\operatorname{dist}(\xi,K_N).\ }          \tag{3}
\]
\(L_N\) 本身在每个 \(N\ge1\) 都单射。任意固定实模态基的替换保留这些量级，核随输入坐标作相应变换。常数只对固定数据有效。第 6、7 节进一步确定去掉 \(K_N\) 后的输出集中、投影极限，以及在 \(U,\bar U\) 这组基下 \(s_N\) 的精确首项。本文未证明存在任一物理匹配，也未证明一般唯一性。

## 2　局部抵消迫使球面度量可分

先独立处理角问题。这里只需 \(A\) 在实球面实解析，且 \(A,A^\#\) 线性无关。任意固定非空开片 \(D\) 上都有
\[
 \|p\|_{L^2(D)}\ge e^{-C_D N}\|p\|_2,\qquad p\in\mathcal H_N .       \tag{4}
\]
在双倍帽仍位于 \(D\) 内的球帽上，过帽心任取大圆，限制 \(p\) 到此圆后乘 \(e^{iNt}\) 即为 \(e^{it}\) 的次数不超过 \(2N\) 的多项式。取帽内长度小于 \(\pi\) 的固定弧上 \(2N+1\) 个等距插值点，弦长下界为 \(c|i-j|/N\)。Lagrange 插值从帽内到整个圆的放大因子不超过
\((CN)^{2N}\sum_{j=0}^{2N}1/(j!(2N-j)!)\le e^{C'N}\)。
加法公式给 \(\|p\|_\infty\le\sqrt{(2N+1)/(4\pi)}\|p\|_2\)。各坐标旋转导数保持 \(\mathcal H_N\)，由球面能量恒等式其 \(L^2\) 算子范数至多 \(\sqrt{N(N+1)}\)。逐次使用并在局部用它们张成切空间，任意固定阶导数的上界只多一个固定次数多项式。故归一化的 \(p\) 在帽内某点至少有指数小的下界，并保持在半径 \(e^{-C''N}\) 的邻域，得 (4)。

令 \(\|\xi\|=1,\ e=M_N\xi,\ \lambda=N(N+1)\)。若 \(|A(\omega)|^2-|A(-\omega)|^2\) 不恒零，在行列式远离零的小片上用 \(e(\omega),(-1)^N e(-\omega)\) 联立解 \(p,q\)，由 (4) 立即得一般情形。余下设两模长处处相等。在不为零处，比值 \(A/A^\#\) 为模长一的偶函数。由独立性与解析性，可选开片使该比为 \(e^{2i\psi}\)，\(\psi\) 实解析且 \(d\psi\ne0\)。

置 \(u=e^{i\psi}p\)，则 \(q=-e^{i\psi}u+e/A^\#\)。下文 \(\mathcal E\) 表示 \(e\) 的固定有限阶导数的线性组合，系数为固定光滑函数乘以 \(\lambda\) 的固定多项式，各处可以不同。由 \(p,q\) 各自的球谐方程共轭并加减，
\[
 2\nabla\psi\cdot\nabla u+(\Delta\psi)u=\mathcal E,\qquad
 (\Delta+\lambda-|\nabla\psi|^2)u=\mathcal E .
\]
取 \(s=\psi\)，\(t\) 沿梯度流不变，以横截弧构造坐标。度量为 \(\sigma^2ds^2+\tau^2dt^2\)，\(\sigma,\tau>0\)。由
\(\Delta=(\sigma\tau)^{-1}[\partial_s(\tau\sigma^{-1}\partial_s)+\partial_t(\sigma\tau^{-1}\partial_t)]\)，输运方程化为 \(2u_s+(\partial_s\log(\tau/\sigma))u=\mathcal E\)。代入 \(u=\sqrt{\sigma/\tau}\,F\) 并去掉含 \(s\) 导数的项，得到
\[
 F_s=\mathcal E,\qquad F_{tt}+B F_t+(\lambda\tau^2+C)F=\mathcal E . \tag{5}
\]
其中 \(B,C\) 是固定实光滑系数。令 \(h=(\tau^2)_s,\ l=B_s,\ v=C_s,\ M=\lambda h+v\)。第二式对 \(s\) 微分，再对所得式对 \(t\) 微分，并以 (5) 消掉 \(F_{tt}\)，得到关于 \((F,F_t)\) 的两行
\[
 (M,l),\quad (M_t-l(\lambda\tau^2+C),M+l_t-lB).
\]
每行的右端都是 \(\mathcal E\)。行列式为
\[
 D=M^2+M(l_t-lB)-lM_t+l^2(\lambda\tau^2+C).
\]
只要 \(h,l,v\) 未全部恒为零，依次考虑首个非零者，在更小的固定开片上，\(D\) 的主项分别是 \(\lambda^2h^2,\lambda l^2\tau^2,v^2\)，故大 \(N\) 时 \(D\ge c>0\)。将 \(DF=\mathcal E\) 乘紧支非负截断和 \(\bar F\)，分部积分把导数移离 \(e\)。由前述固定阶导数的多项式界，在截断恒一的更小球帽上有
\(\|p\|_{L^2(\mathrm{cap})}^2\le C(1+N)^J\|e\|_2\)。
\(q\) 由表达式及 \(\|e\|_2\le C\) 也有同类界。应用 (4) 即得一般情形。这里未假定近抵消序列的导数与其小 \(L^2\) 误差同量级。

## 3　剩余的极坐标情形

若 \(h=l=v=0\)，则 \(\tau\) 仅随 \(t\) 变化。改用 \(t\) 弧长令 \(\tau=1\)，这只将 \(F\) 乘以 \(t\) 的函数并对 (5) 的系数作仅依赖 \(t\) 的变换，故 \(B_s=C_s=0\) 仍成立。此时 \(B=2\partial_t\log\sigma\)，故 \(\sigma=a(s)b(t)\)。球面曲率为一，而 \(dt^2+\sigma^2ds^2\) 的高斯曲率为 \(-\sigma_{tt}/\sigma\)，故 \(b''+b=0\)。调整常数与 \(t\) 的起点后取 \(t=\theta,\ b=\sin\theta,\ d\varphi=a(s)ds\)。这正是某个实标架的局部极坐标，因为同一点同正交标架对应的局部等距映射由测地线唯一确定。

现在 \(p=\sqrt{\sin\theta}\,Z(\varphi)F\)，\(Z=\sqrt{a(s)}e^{-is}\)，满足 \(\Im(\bar Z Z')=-1\)，从而 \(Z''/Z\) 为实。直接代入球谐方程并用 \(F_s=\mathcal E\)，得 (5) 的 \(C\) 等于只含 \(\theta\) 的项加 \((Z''/Z)/\sin^2\theta\)。故 \(C_s=0\) 使 \(Z''/Z\) 为实常数。将 \(Z,\bar Z\) 作为常系数方程的解延拓至全实轴，非零 Wronskian 保证它们处处不为零。

局部的 \(AZ=A^\#\bar Z\) 作为乘积恒等式延拓到 \(0<\theta<\pi,\ \varphi\in\mathbb R\)，无须跨零点作除法。偶性先在一段开区间、继而在整条直线上给出 \(\bar Z/Z\) 以 \(\pi\) 为周期。平移 \(\pi\) 在二维解空间上的矩阵固定无穷多个射影点，故为标量。若 \(Z''=c_0Z\)，\(c_0>0\) 有两个不同实指数乘子，\(c_0=0\) 有非平凡剪切，均不可能。于是 \(c_0=-m^2\) 且 \(m\) 为正整数。\(Z,\bar Z\) 是 \(e^{\pm im\varphi}\) 的可逆常系数组合，\(H=A/\bar Z=A^\#/Z\)，得 (1)。两极若有非零值，则不同比值的子午线极限矛盾，故均为零。

将输入坐标按 \(S\) 变换，仍记为 \(p,q\)。在 \(|H|\ge c\) 的开片，令 \(e_0=e^{2im\varphi}p+q\)，它与原误差只差固定光滑非零因子。直接交换微分得
\[
 \begin{aligned}
 \sin^2\theta\,e^{-2im\varphi}(\Delta+\lambda)e_0
   &=4im(\partial_\varphi+im)p,\\
 \sin^2\theta\,e^{2im\varphi}(\Delta+\lambda)(e^{-2im\varphi}e_0)
   &=-4im(\partial_\varphi-im)q .
 \end{aligned}
\]
零误差时两右端由解析性全局为零。方位导数在 \(\mathcal H_N\) 上的谱 \(ij,\ -N\le j\le N\) 皆单，代回即得核的精确维数与向量。定量时，逐式乘截断和右端共轭并分部积分，较小开片上两右端的平方范数至多 \(C(1+N)^J\|e\|_2\)。对这两个同阶球谐用 (4)，再用非零方位频差至少为一，得 \(p,q\) 分别离 \(\alpha Y_N^{-m},\beta Y_N^m\) 至多 \(e^{CN}\|e\|_2^{1/2}\)。代回 \(e_0\)，再用 (4) 得 \(|\alpha+\beta|\le e^{C'N}\|e\|_2^{1/2}\)。取与核正交的单位输入，再以齐次性和固定坐标变换的范数等价返回原变量，得 (3) 的第一式。

## 4　从角误差转到两壁

取 \(Q\) 内靠近 \(\partial O\) 的内平行曲面 \(\Sigma\)，法向为所围有界域外法向。记
\[
 \begin{aligned}
 B_w(\omega)&=\int_\Sigma(e^{-ik\omega\cdot y}\partial_\nu w
                      -w\partial_{\nu_y}e^{-ik\omega\cdot y})\,dS_y,\\
 C_\pm w(x)&=\int_\Sigma(\Phi^\pm(x-y)\partial_\nu w
                      -w\partial_{\nu_y}\Phi^\pm(x-y))\,dS_y,\\
 \Phi^\pm(x)&=e^{\pm ik|x|}/(4\pi|x|),\qquad
 \mathcal H h(x)=\int_{S^2}e^{ik\omega\cdot x}h(\omega)\,dS_\omega .
 \end{aligned}
\]
由[上轮 Green 公式](round-twenty-five-mixed.md)，\(B_U=-4\pi A,\ B_{\bar U}=-4\pi A^\#,\ B_{W_\xi}=-4\pi M_N\xi\)。对实基的 \(B_w\) 有 \(B_w^\#=B_w\)，其 Hermitian Gram 是实矩阵，因此非奇异等价于 \(A,A^\#\) 线性无关。

取夹层正交分解 \(W_\xi=W_0+aU+b\bar U\)，其中 \(W_0\) 正交于整个 Dirichlet 本征空间。记 \(g=\|\gamma W_\xi\|_2,\ \delta=\operatorname{dist}(\xi,K_N)\)。投影后的 Dirichlet 估计与内部正则性给出
\[
 \|W_0\|_{L^2(Q)}+\|W_0\|_{C^1(\Sigma)}\le Cg .
\]
从 \(M_N\xi\) 减掉核分量，得 \(\|B_{W_\xi}\|_2\le C\delta\)。再用 \(B_U,B_{\bar U}\) 的独立性，\(|a|+|b|\le C(\delta+g)\)。

令 \(l=\lceil L N/\log(N+2)\rceil\)，其中 \(L\) 为足够大的固定数。Green 积分中的指数及其法导在球面上作 \(l\) 次多项式逼近，统一误差至多 \(C_0^l/l!=\exp(-LN+o(N))\)。精确 \(N\) 阶球谐乘以至多 \(l\) 次多项式不含低于 \(N-l\) 的球谐，此点可直接与低次多项式配对验证。故对去核后的输入，在 (3) 第一式中吸收上述误差有
\[
 \|\operatorname{pr}_{\ge N-l} B_{W_\xi}\|_2\ge e^{-C_1N}\delta .
\]
反过来对 \(B_{W_0},B_U,B_{\bar U}\) 作 \(N-l-1\) 次逼近，右侧高阶部分的上界为
\[
 (C_2^N/N!)(g+\delta),
\]
这里用 \(N!/(N-l-1)!\le N^{l+1}\le e^{C_3N}\)。比较并吸收即得 (3) 第二式。极小极大原理与 \(\dim K_N\le1\) 给出相应奇异值个数。[上轮全部平移下界](../../experiments/danus/signed-runs/round25-mixed/d5caf61756e49900.md)给 \(L_N\) 的单射性及 (2) 中的倒阶乘下界。

## 5　最小通道与相邻阶

令
\[
 E_\xi=p(d)P+q(-d)\bar P+\frac{ik}{8\pi^2}\mathcal H[qB_{\bar U}] .
\]
对整平面波，\(C_+\) 在 \(\Sigma\) 内等于原场，外侧等于零。对出射场，\(C_+\) 在内侧等于零，外侧等于原场的负值。对入射球波用 \(C_-\) 有同样的后一个结论。由 \(C_+-C_-=(ik/(8\pi^2))\mathcal H B\) 得
\[
 C_+ W_\xi=E_\xi \ \text{于 }\Sigma\text{ 内},\qquad
 W_\xi=E_\xi-C_+ W_\xi \ \text{于 }\Sigma\text{ 外}.                  \tag{6}
\]
内式只对层势求值，无需在 \(I\) 内给 \(W_\xi\) 下定义。若 \(\xi\in K_N\)，外层的远场为零，Rellich 使外层恒零，故 \(W_\xi=E_\xi\) 在夹层中一片开环带成立，继而在整个 \(Q\) 成立。

设 \(\|\xi\|=1\)。在固定有界集上，将 \(B_{\bar U}(\omega)e^{ik\omega\cdot x}\) 作为球面函数逼近至 \(N-1\) 次。由有界曲面上的源表示，误差至多 \(C^N/N!\)，故 \(\mathcal H[qB_{\bar U}]\) 有同样界。固定小球 \(B\Subset I\)，对 \(W_0\) 用 (6) 的内式得
\[
 C_+ W_0=(p(d)-a)P+(q(-d)-b)\bar P+
                 \frac{ik}{8\pi^2}\mathcal H[(q-b)B_{\bar U}] .
\]
左侧在 \(B\) 上受 \(Cg\) 控制，由 (3) 知 \(\delta\le C^Ng/N!\)，故 \(|a|+|b|\le Cg\)。两平面波在 \(B\) 上独立，于是
\[
 |p(d)|+|q(-d)|\le Cg+C^N/N!.
\]
在 (1) 的例外中，单位核向量的左侧与 \(|Y_N^m(d)|\) 可比。任意单位输入离某个单位核向量至多 \(2\delta\)，点评价代价 \(O(\sqrt N)\) 可吸收，遂得 (2) 的第二个下界。单位核向量代入 \(W_\xi=E_\xi\) 则得上界。

光学定理 \(4\pi\Im A(d)=k\int|A|^2\) 保证 \(d\) 不在 (1) 的两极。取 \(x=\cos\theta_d\in(-1,1)\)，归一化连带 Legendre 递推为
\[
 x r_N=\alpha_{N+1}r_{N+1}+\alpha_N r_{N-1},\qquad
 \alpha_j=\sqrt{\frac{j^2-m^2}{4j^2-1}}.
\]
传递矩阵与行向量为 \((2x,-1),(1,0)\) 的常矩阵之差为 \(O(N^{-2})\)。常矩阵有不同的单位模特征值，在其对角化范数下，从充分大下标开始的传递乘积及其逆都由 \(\prod(1+C N^{-2})\) 控制。\(r_m\ne0\)，以后无连续两个零，故 \(c\le |r_N|+|r_{N+1}|\le C\)。代入即得 (2) 的相邻阶结论，不能据此给每个 \(r_N\) 一致正下界。

若放弃 Gram 正定，且确有非零不辐射实模态 \(w\)，则 \(B_w=0\)。用 (6) 的零矩情形，\(w\) 由两个相反平面波及紧源密度的 Herglotz 波组成。只作用于 \(w\) 的 \(2N+1\) 维输入子空间上，迹算子范数至多 \(C\sqrt N\)。再加 \(p(d)=0\) 一个条件，奇偶性使两个原子一同消失，在至少 \(2N\) 维子空间上范数至多 \(C^N/N!\)。这是条件推论，未给出 Gram 奇异的真实双壁。

第 1 至 5 节和第 8 节的三源角模型见 [Danus 事实 37d9d24eefeade40](../../experiments/danus/signed-runs/round26-coherent/37d9d24eefeade40.md) 与[文字核验 ce04bfd9cfd40764](../../experiments/danus/signed-runs/round26-coherent/verification.json)。

## 6　非核输出在哪里集中

恢复 Gram 正定。记 \(\Pi_N\) 为 \(L_N(K_N^\perp)\) 上的两壁 \(L^2\) 正交投影，\(P_N\) 为 \(L_N\) 全像上的正交投影。对每个固定 \(E\Subset X\) 和每个固定整数 \(j\ge0\) 都有
\[
 \|W_\xi\|_{C^j(E)}\le Ce^{-cN}\|L_N\xi\|_2\quad(\xi\perp K_N).     \tag{7}
\]
这包括光滑外壁 \(\partial O\)。对每个整数 \(r\ge1\) 存在有限的 \(j_r\)，使
\[
 \boxed{\ \|\Pi_N f\|_2\le C_r N^{-r}\|f\|_{C^{j_r}(\partial Q)} .\ } \tag{8}
\]
故 \(\Pi_N\) 在整个两壁 \(L^2\) 上强收敛到零。对每个非零像空间投影，其算子范数仍为一。

**远区与传播。** 取 \(\xi\perp K_N,\ \|L_N\xi\|=1\)。由 (3) 知 \(\|\xi\|\le C_1^N/N!\)，第 4 节的投影估计给出
\[
 \|W_\xi\|_{L^2(Q)}+\|W_\xi\|_{C^1(\Sigma)}\le C .                  \tag{9}
\]
在任意固定有界集，\(E_\xi\) 连同固定阶导数至多 \(C_2^N/N!\)。结合 (6) 的**外式**和 (9)，则 \(X\) 的每个固定紧子集上 \(W_\xi\) 一致有界，包含跨外壁的邻域。这里同时掌握整个 \(E_\xi\)，没有从层势在内侧为零推断其外侧为零。

任取大的固定 \(R\)。在某个充分远的实球上，\(U,\bar U\) 各自存在半径 \(R\) 的一致有界全纯多圆盘延拓。用包围内体的固定球面 Green 表示，令观测实球充分远，则对任意源点和圆盘内的复位移，双线性距离平方的实部均正，选择相应平方根即可。上界可依赖 \(R\)。齐次多项式 \(p\) 的各项系数绝对值之和至多 \(C_3^N\|p\|_2\)，其中 \(C_3\) 与 \(R\) 无关。事实上对坐标单位向量用实极化公式，每个对称张量分量至多 \((N^N/N!)\|p\|_\infty\)，求和至多 \(3^N\) 项再用加法公式。Cauchy 估计给远球上
\[
 |W_\xi|\le C_R(C_3/(kR))^N N!\|\xi\|\le C_R(C_1C_3/(kR))^N.
\]
固定足够大的 \(R\) 即得该球上指数小。

四维调和提升 \(h(x,b)=e^{kb}W_\xi(x)\) 的同心球范数满足
\[
 \|h\|_{B(2r)}\le\|h\|_{B(r)}^{1/2}\|h\|_{B(4r)}^{1/2}.
\]
由齐次调和展开和球谐正交，平方积分是非负系数的半径幂级数，对其应用 Cauchy–Schwarz 即可。从远球沿 \(X\times\mathbb R\) 内固定有限球链传播，令相邻球心距不超过半径，并让各四倍球位于固定紧集。每步只把指数减半，故用有限覆盖和内部导数估计得 (7)。有限个小 \(N\) 用单射性吸收。

**内壁的边界层。** 取固定小 \(t_0>0\)，使 \(x(p,t)=p+t\nu_I(p),\ p\in\partial I,\ 0<t\le2t_0\) 为位于 \(Q\) 的法向领，\(t\) 为到内壁的距离。对以 \((x(p,t),0)\) 为心、半径 \(t/16\) 的四维球应用同一估计。四倍球的 \(L^2\) 范数由 (9) 统一控制。令 \(\alpha=15/16\)，每个 \(t'\in[\alpha t,t]\) 的相应球都位于 \(t\) 的双倍球中。从 \(t_0\) 开始逐层迭代，最后允许一次中间步，得到球范数至多 \(C\exp(-cNt^a)\)，其中 \(a=\log2/\log(16/15)\)。四维均值估计给
\[
 |W_\xi(x(p,t))|\le C t^{-2}\exp(-cNt^a).
\]
因此除去 \(t<\delta_N=N^{-1/(2a)}\) 外，整个夹层的上确界至多 \(CN^{1/a}e^{-c\sqrt N}\)，远离内壁的部分用 (7)。

对内壁光滑测试函数 \(f\)，给定整数 \(M\ge1\)，取支于闭内领的 \(\psi\)，使 \(\psi|_{\partial Q}=0,\ \partial_{\nu_Q}\psi|_{\partial I}=f\)，且
\[
 |(\Delta+k^2)\psi|\le C_M t^M\|f\|_{C^{J_M}} .
\]
在法向坐标中，二阶法向项系数为一，其余项至多含一次法向导数。以常数项零、一次项 \(-tf\) 开始，递推选择直至 \(M+1\) 次的 Taylor 系数，消去余项的前 \(M\) 个系数，再乘近零恒一的光滑截断。每一步只需有限次切向导数，得某个有限的 \(J_M\)。

由 Green 恒等式，内壁配对等于 \(W_\xi\) 与上述余项的体积配对。在薄层用 (9) 和领的有界 Jacobian 得上界 \(C\delta_N^{M+1/2}\|f\|_{C^{J_M}}\)，其余处用前述含 \(e^{-c\sqrt N}\) 的界。外壁配对直接由 (7) 控制。选 \(M\) 足够大，再对单位输出取上确界即得 (8)。光滑函数稠密与投影范数有界给出强收敛。

## 7　例外奇异值的首项和全像投影

令 \(\epsilon=\pm1\)，在 (1) 的极坐标下记
\[
 (c_1,c_2)^t=\frac{S^{-1}(e^{-2im\varphi_d},-1)^t}{\|S^{-1}\|_F},
 \qquad v_\epsilon=\gamma(c_1P+\epsilon c_2\bar P).
\]
\(\|\cdot\|_F\) 是 Frobenius 范数。两向量 \(v_\epsilon\) 均非零，因为两个平面波迹若相关，则 \(e^{2ikd\cdot x}\) 在整张连通闭壁上恒定，其在 \(d\) 上的正交投影却含非退化区间。对每个整数 \(r\ge1\)，
\[
 \boxed{\ \big|s_N-\|v_{(-1)^N}\|_2 |r_N|\big|
        \le C_r N^{-r}|r_N|+C^N/N! .\ }                           \tag{10}
\]
这条首项使用原始输入基 \(U,\bar U\) 及指定范数。

确实，取单位核向量 \(\kappa_N=S^{-1}(Y_N^{-m},-Y_N^m)^t/\|S^{-1}\|_F\)，归一化由两球谐正交性得出。由第 5 节的整场公式，
\[
 G_N=L_N\kappa_N=r_N v_{(-1)^N}+O(C^N/N!).
\]
这里用了 \(Y_N^{-m}(d)=e^{-2im\varphi_d}Y_N^m(d)\) 及 \(q(-d)=(-1)^Nq(d)\)。上界 \(s_N\le\|G_N\|\) 直接成立。对极小单位输入 \(a\kappa_N+\eta,\ \eta\perp K_N\)，由 (3) 与 (2) 得 \(\|\eta\|\le C^N s_N/N!\le C'^N/N!\)，故 \(|a|=1+O(C''^N/N!)\)。投影至非核像的正交补给
\(s_N\ge |a|\|(1-\Pi_N)G_N\|\)。
两固定 \(v_\epsilon\) 光滑，由 (8) 得 (10)。

由于迹算子单射，\(P_N-\Pi_N\) 恰为 \((1-\Pi_N)G_N\) 张成直线上的正交投影。沿任一固定奇偶性且 \(|r_N|N!/C_0^N\to\infty\) 的子列，\(C_0\) 取足够大，向量除以 \(r_N\) 后收敛到 \(v_\epsilon\)。故上述差投影按算子范数收敛到 \(\mathbb C v_\epsilon\) 上的投影，\(P_N\) 强收敛到同一投影。由相邻阶界至少存在这样一条子列。于是 \(P_N\) 全序列强收敛到零当且仅当处于一般情形。例外情形中 \(r_N\) 极小甚至为零的子列未由此决定。

第 6、7 节见 [Danus 事实 e9b21d1f0367cb2c](../../experiments/danus/signed-runs/round26-strong/e9b21d1f0367cb2c.md) 与[文字核验 aaf6ba5092612c10](../../experiments/danus/signed-runs/round26-strong/verification.json)。这两项均为独立 AI 文字审稿。[AngularTraceJets](../../InverseScattering/AngularTraceJets.lean)中的 coherent_transport_minor 核验二行消元的行列式，其余分析未由 Lean 验证。

## 8　角模型能否由单束平面波产生

**已审的抽象反例。** 取三个不共线的实点 \(y_j\)，令
\[
 A(\omega)=(\omega_1+i\omega_2)^m
       \sum_{j=1}^3 e^{-ik y_j\cdot\omega}.
\]
该和在 \(\#\) 下不变，因此满足 (1)，而且在复球面上为指数型整函数。它没有非平凡的多项式一阶角关系 \((V\cdot\nabla+g)A=0\)，其中 \(V\) 为多项式切场，\(g\) 为多项式。为证此点，取复球面的双有理坐标
\[
 \omega_1=a+(1-a^2)u,\quad i\omega_2=-a+(1+a^2)u,\quad
 \omega_3=1-2au .
\]
反解为 \(u=(\omega_1+i\omega_2)/2,\ a=(1-\omega_3)/(2u)\)。一般的固定 \(a\) 下，三个指数关于 \(u\) 的增长率互异，因斜率向量 \((1-a^2,-i(1+a^2),-2a)\) 随 \(a\) 张成三维。清分母后沿复射线分离增长率，得三项在复球面的有理函数域上线性无关。实球面恒等式全纯延拓，比较各指数的系数再两两相减得 \(V\cdot(y_i-y_j)=0\)。故 \(V\) 平行于固定法向，切向条件迫使 \(V=0\)，继而 \(g=0\)。

**书面补充，未单独送审。** 例外 (1) 可写成
\[
 A=(\alpha\omega_+^m+\beta\omega_-^m)H_0,\quad
 \omega_\pm=\omega_1\pm i\omega_2,\qquad
 H_0^\#=H_0,\qquad |\alpha|\ne|\beta| .                              \tag{11}
\]
其中 \(H_0\) 在两极也实解析。事实上，令 \(F_\pm=H e^{\pm im\varphi}\)，由 (1) 可知它们是 \(A,A^\#\) 的固定线性组合。恒等式 \(\omega_-^mF_+=\omega_+^mF_-\) 在两极附近也成立。将实解析函数复化，\(\omega_+,\omega_-\) 在任一极附近是局部独立复坐标，幂级数逐项可除，得 \(F_\pm=\omega_\pm^m H_0\)，与柱上 \(H_0=H/\sin^m\theta\) 一致。由于 \(\#\) 保持 \(\operatorname{span}\{F_+,F_-\}\)，在 \(H_0\ne0\) 的开片上，\(H_0^\#/H_0\) 同时属于 \(\operatorname{span}\{1,e^{2im\varphi}\}\) 和 \(\operatorname{span}\{1,e^{-2im\varphi}\}\)。两者交集只含常数，此常数模长为一。调整常数相位后有 \(H_0^\#=H_0\)，再由 \(A,A^\#\) 独立得到 \(|\alpha|\ne|\beta|\)。

因而 \(H_0^\#=H_0\) 本身不能排除例外。若 \(H_0\) 经某一实平移的远场相位修正后，相对同一轴向只有有限方位谱，则 \(A\) 作相同修正后也有有限方位谱。[任意直线的有限方位谱刚性](round-four-cylindrical.md)迫使 \(d\) 沿该轴，与 \(A\) 两极为零、\(A(d)\ne0\) 矛盾。若 \(H_0\) 由有限多个实或复点的有限阶多极子产生，乘上角多项式仍为同类，违反[复点源排除](../complex-source-obstruction.md)。所以本节三源模型只反驳从角解析性和一阶角关系直接推出全部奇异值阶乘增大的推理。即便对单个物理障碍物，任意无限方位谱的 \(H_0\) 是否可实现仍须另证。

## 9　任意夹层重数下的旋转和平移检验

本节是[同中心两旋转事实 30422270ac1bd5a4](../../experiments/danus/signed-runs/round26-frame/30422270ac1bd5a4.md)和[集中事实 e9b21d1f0367cb2c](../../experiments/danus/signed-runs/round26-strong/e9b21d1f0367cb2c.md)证明的**书面合用推论，未单独送审**。

保留严格嵌套的光滑几何、\(k>0\)、一个实单位方向及内体物理总场 \(U\)。此处不要求匹配，不限夹层重数，也不用辐射 Gram。固定任意正向实正交标架，\(c\in\mathbb R^3\) 是旋转中心，\(R_j^c=(e_j\times(x-c))\cdot\nabla\)。对 \(\boldsymbol p=(p_0,p_1,p_2)\in\mathcal H_N^3\)，定义
\[
 Z_N(w,c,\boldsymbol p)
   =p_0(T)w+p_1(T)R_1^c w+p_2(T)R_2^c w .
\]
存在非零实多项式 \(D(c)\)，次数至多三。每个固定的 \(D(c)\ne0\) 的中心及充分大的 \(N\)，[同中心两旋转事实](../../experiments/danus/signed-runs/round26-frame/30422270ac1bd5a4.md)给出
\[
 \|\gamma Z_N(U,c,\boldsymbol p)\|_2\ge N! C^{-N}\|\boldsymbol p\|_2 .
\]
则对所有这类中心，同一三列算子的**全部**输出满足 (7)，其中 \(W_\xi\) 换为 \(Z_N(U,c,\boldsymbol p)\)，右端迹也相应替换。**全像**投影满足 (8) 并强收敛到零，无须删除任何方向。

证明取两壁迹范数为一的输出 \(Z\)，于是 \(\|\boldsymbol p\|_2\le C^N/N!\)。设 \(V\) 为夹层的全部复 Dirichlet 本征空间，允许 \(V=0\)。固定开球 \(B\Subset I\)，则映射
\[
 V\longrightarrow L^2(S^2)\oplus L^2(B),\qquad
 v\longmapsto (B_v,C_+v|_B)
                                                                    \tag{12}
\]
单射。确实 \(B_v=0\) 使 \(C_+v\) 在 \(\Sigma\) 外由 Rellich 为零。若它在 \(B\) 上亦零，则在 \(\Sigma\) 所围的连通域内由唯一延拓为零。在 \(\Sigma\) 外再取稍大一张同类平行面，较大面的内层势在 \(B\) 上与原层势相同，由此在其整个内侧为零。两层势在中间环带相减恰得 \(v\)，所以 \(v=0\)。这里用到内外两组数据，单独知道内层势在球内为零不足以判定外层。因 \(V\) 有限维，(12) 给出 \(L^2(Q)\) 范数的控制。

把 \(Z\) 正交投影至 \(V^\perp\) 后，由同一 Dirichlet 估计，余项在 \(L^2(Q)\) 及 \(C^1(\Sigma)\) 有界，其 (12) 两项均有界。对全场 \(Z\)，外矩是 [同中心两旋转事实](../../experiments/danus/signed-runs/round26-frame/30422270ac1bd5a4.md)中固定光滑行向量与 \(-4\pi\boldsymbol p\) 的乘积，因而有界。全场的 \(C_+Z|_B\) 恰是 \(Z_N(P,c,\boldsymbol p)|_B\)，因为旋转和微分后的散射项仍出射。后者由 \(p_j(d)\) 及其符号一阶导数决定，在固定紧集有 \(C_2^N/N!\) 界。事实上，径向导数由齐次性给出 \(Np_j(d)\)，切向导数有第 2 节的多项式界。故 \(Z\) 投影到 \(V\) 的分量也由 (12) 控制，得到 (9)。外式为 \(Z=Z_N(P,c,\boldsymbol p)-C_+ Z\)。在远球上对三个固定场 \(U,R_1^c U,R_2^c U\) 分别用大多圆盘 Cauchy 估计，固定 \(R\) 时旋转只改变前面的常数。第 6 节余下的传播与边界测试完整适用。

**直接排除检验。** 现假定待测两壁的全部夹层模态空间 \(V\) 已给定。对 \(0\ne w\in V\) 定义
\[
 \rho_N(w,c)=
 \sup_{\boldsymbol p:\,\|\gamma Z_N(w,c,\boldsymbol p)\|_2>0}
 \frac{\|\gamma_{\partial O} Z_N(w,c,\boldsymbol p)\|_2}
      {\|\gamma Z_N(w,c,\boldsymbol p)\|_2} ,
\]
空集时约定为零。若真实匹配，则有**同一个** \(w=U|_Q\ne0\)，对每个 \(D(c)\ne0\) 的固定中心均有
\[
 \limsup_{N\to\infty}\rho_N(w,c)^{1/N}<1 .                         \tag{13}
\]
这是外壁相对整对迹的指数小量，允许每个 \(N\) 单独寻找最坏的相干组合。于是若对每个非零复模态 \(w\)，在每个中心都不能得到 (13)，便排除匹配。实际上只需对每个 \(w\) 找到一组使 (13) 失败的中心，且不存在次数至多三的非零实多项式在这组中心全消失。例如可取四个不同实数的三维直积格点，逐变量插值即可验证这一性质。这里检查的是一个可能的物理复模态同时适用于全部中心，不能仅逐个实基向量检验。该判据涉及无穷阶上极限，未给有限计算的统一截断误差。
