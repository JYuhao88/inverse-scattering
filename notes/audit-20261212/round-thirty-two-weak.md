# 第三十二轮　同一真实平面波的最弱实相也能指数放大

[第三十一轮的固定壁对照](round-thirty-one-fixed.md)控制了任意事先选定的可数相位，允许有随频率变化的极薄例外集。本轮把相位的下确界放在每一个频率内部，控制两实相质量矩阵的**最小奇异值**。物理机制是同一入射同时激发两间对称腔室，在两腔上保留不同的复相位。

## 1　结论和边界

采用三维声软散射的通常规范，\(U=e^{ikd\cdot x}+s\)，\(d\in S^2\) 真实，散射场 \(s\) 出射，远场为 \(e^{ikr}/r\) 的系数。\(X=\mathbb R^3\setminus\overline D\)，固定大球 \(B\) 包住 \(\overline D\)。\(A_D[v]\) 表示以 \(v|_{\partial D}\) 为 Dirichlet 数据的出射解远场。

**固定光滑壁。** 有一个固定的有界连通 \(C^\infty\) 障碍物 \(D\)，外域连通，及 \(c>0,\ k_m\asymp m\to\infty\)。对一组面积为正的固定实方向 \(d\)，各有一条无穷子列，在子列上
\[
 \inf_{|\gamma|=1}\|\Re(\gamma U)\|_{L^2(B\cap X)}\ge e^{c k_m}.               \tag{1}
\]
令 \(w\) 为 \(\Re U,\Im U\) 的任一实线性组合，在 \(L^2(B\cap X)\) 中归一。对任意有限阶、任意复系数的常系数微分多项式 \(P\) 同时有
\[
           \|A_D[Pw]\|_{L^2(S^2)}
               \le e^{-c k_m}\sup_{\omega\in S^2}|P(ik_m\omega)|.            \tag{2}
\]
这里 \(w\) 可以逐频率重新选择。[固定壁完整英文稿](../../experiments/danus/signed-runs/round32-deep/proposal.json)已通过 [Danus 独立审核 19c4961547e867a1](../../experiments/danus/signed-runs/round32-deep/verification.json)，[事实 29bea565e297f910](../../experiments/danus/signed-runs/round32-deep/29bea565e297f910.md) 的构造见下文第 2 至 5 节。第 6 节为未单独送审的推论。

**变动开口。** 如果容许两条固定长度的通道逐渐收窄，(1)、(2) 的增减速度可以任意预定。事先指定的可数方向和几乎所有实方向可以使用同一列几何和频率，对每个方向从某项起全部成立。见第 7 节。

两个构造都保持了真实单位平面波入射。它们给出的是一壁流体侧的局部质量。并无第二道零迹壁，不能把流体侧归一场当作夹层本征函数。这反驳了只借助单壁物理解来建立[全阶辅助出射次指数下界](round-thirty-slice.md)的路线。若有真正的双壁下界，证明还需用到第二壁或对应的额外条件。本稿未给出原题反例，PDE 部分没有 Lean 内核验证。

## 2　固定壁的两个辅助室

使用柱坐标 \((\rho,\phi,z)\)，\(r=|x|\)。从 \(R=20\) 的实心球开始。在两极分别通过半径 \(a\) 的小球帽向内挖颈和腔。两端关于赤道镜像，整体旋转对称。下文只取一次充分小的 \(a>0\)，以后几何不动。上腔和颈在球内部分位于 \(\rho<1,\ z>R-6\)，包含完整圆柱
\[
                 \rho<1,\qquad R-5<z<R-1.
\]
可在圆柱下端向内光滑收口，在上端向轴收拢形成半径 \(a/2\) 的颈，再向外展开。仅在 \(\rho<a\) 改变原球面，边缘用平坦光滑函数从球面离开。两间内腔隔离，剩余实体与外部流体都连通。

取固定小 \(r_0>0,\ 6r_0^2<1/4,\ a<r_0/100\)。在原球面外给上腔接上辅助区域
\[
                Y_+=\{\rho<r_0,\ z>0,\ R<r,\ z<R+1/2\},
\]
经过球帽开盘接成整个辅助室 \(T_+\)，在其边界取零迹。南端得 \(T_-\)。球面与物理壁在帽缘相切，单独截出的球内侧可有尖域。这里从始至终使用整个辅助室的 \(H_0^1\) 空间，零延拓至全空间后在原球面取迹，记为 \(\gamma_S\)。迹的算子上界与 \(a\) 无关。不会对尖域单独调用 Lipschitz 迹定理。

在实角因子 \(\cos(m\phi)\) 的扇区内，记 \(T_+\) 首个 Dirichlet 特征值为 \(\lambda\)，质量归一首模为 \(u=g_{\rm vol}(\rho,z)\cos(m\phi)\)。对子午面函数取绝对值、用强最大值原理，得其取正且首模简单。记 \(j_{m,i}\) 为普通 Bessel 函数 \(J_m\) 的正零点。内接和外包圆柱的高度分别为 \(4,6.5\)，半径均为一。极小极大原理给
\[
 \begin{split}
 m^2\le\lambda&\le j_{m,1}^2+\pi^2/16,\\
 \lambda_2&\ge\min\{j_{m,2}^2+\pi^2/6.5^2,\ j_{m,1}^2+4\pi^2/6.5^2\}.
 \end{split}
\]
\(\sqrt{x}J_m(x)\) 在相邻零点之间的方程和区间 Poincaré 不等式给零点间距至少 \(\pi\)。因此余谱间隙有统一正常数下界。取内接圆柱中 \(\rho>1/2\) 的固定子午面试验函数，得大 \(m\) 时 \(\lambda\le5m^2\)。角向能量保证首模在球内实际腔室中的质量范数至少为 \(1/2\)。

在北帽上写 \(\gamma_S u=g(\rho)\cos(m\phi)\)。取关键权矩
\[
             M=\int_{\text{北帽}}g(\rho)\rho^m\,dS,
       \qquad 0<M\le C(1+m)a^m.                                         \tag{3}
\]
正性来自室内正首模，上界由固定球迹估计。没有需求未知的 \(M\) 下界。以下取 \(\mu=k^2\) 与 \(\lambda\) 距离小于固定谱隙的一小部分，故 \(m/2\le k\le3m\)。在最后固定 \(a\) 前，符号 \(e^{Cm}\) 中的常数都可与 \(a\) 无关。

## 3　外球与辅助区域之差的双重权估计

若 \(v\) 在原球面外固定极点领圈中满足 \((-\Delta-\mu)v=0\)，属 \(m\) 扇区且球面零迹，则在较小极帽上
\[
                |\partial_r v|\le e^{Cm}\rho^m\|v\|_{L^2(\text{大领圈})}.       \tag{4}
\]
取球面与水平面 \(z=R+h\) 之间的一段小定半径圆柱。局部光滑 Dirichlet 估计控制其上 \(v,\nabla v\) 的上确界，代价只是 \(m\) 的固定次幂。在顶部轴线处，水平 Taylor 展开低于 \(m\) 次的系数都因方位阶数而为零。将 \(v\) 提升为四维调和函数 \(e^{kt}v(x)\)，在固定内球用 Poisson 核展开，可把顶部函数值控制为 \(e^{Cm}\rho^m\|v\|_2\)。这一步仅在内点使用高阶解析估计。

对子午面实、虚部分别比较
\[
             L=\rho^m e^{-4m\rho^2}\big(1-e^{-4m(r-R)}\big).
\]
对 \(-\partial_\rho^2-\rho^{-1}\partial_\rho-\partial_z^2+m^2/\rho^2-\mu\)，第一因子 \(\rho^m e^{-4m\rho^2}\) 的残差除以自身为 \(16m(m+1)-64m^2\rho^2-\mu>0\)。乘上末因子后额外项除以第一因子为
\[
             4m e^{-4m(r-R)}
             \left(4m-\frac2r-\frac{2m(1-8\rho^2)}r\right)\ge0.
\]
在圆柱侧面用一阶导数界和下端零值控制，顶部用上面的内点解析估计，球面两者均零。轴上可先挖去任意细柱并给比较函数加趋零正常数。由零阶项严格正得到比较，再在球面取径向导数即得 (4)。

对两帽上的 \(m\) 阶迹 \(h\) 记
\[
                    N(h)=\int_{\text{两帽}}|h|\rho^m\,dS .
\]
令 \(X_k h\) 为球外出射延拓，\(Y_k h\) 为两辅助区域中的延拓，后者在人工面为零，因角向能量压过 \(\mu\) 而强制可解。取两者的 Dirichlet 到法向导数之差 \(E\)，法向都为 \(-\partial_r\)。则
\[
                     |\langle E h,l\rangle|\le e^{Cm}N(h)N(l).             \tag{5}
\]
为证 (5)，先在辅助区域的侧面与顶面附近取任意单位 \(L^2\) 源，支集与开口保持固定正距离。将 \(X_k h\) 与源双线性配对，用 Green 公式把它转为 \(h\) 与该源在零球面迹的出射解法导的积分。固定球外的[截断预解算子指数界](https://www.numdam.org/item/10.5802/jedp.500.pdf)和 (4) 给该积分至多 \(e^{Cm}N(h)\)。对偶和局部正则性控制 \(X_k h\) 在人工边界领圈的 \(H^1\) 范数。在辅助区域内，\(X_k h-Y_k h\) 球面零迹，其他边界数据由截断 \(X_k h\) 提升。用角向强制性估计剩余零迹问题，体范数仍至多 \(e^{Cm}N(h)\)。再用一次 (4) 并与 \(l\) 配对，得双权。只有一个变量上的 \(\rho^m\) 不足以支持后面的调频。

## 4　同一入射的两个驱动不共线

设完整原球对平面波的物理总场为 \(U_0\)，\(q=-\partial_r U_0\)，\(q_m\) 为余弦 \(m\) 阶投影。入射方位先取零，极角记 \(\theta\)。北室驱动和南室驱动分别为
\[
 F(\theta)=\int_{\text{北帽}}g(\rho)\cos(m\phi)\,q\,dS,\qquad
 F(\pi-\theta).
\]
关键是证明对一组长度有统一正下界的 \(\theta\in[\pi/4,3\pi/4]\)，
\[
             |\Im(F(\theta)\overline{F(\pi-\theta)})|\ge e^{-Cm} M^2.     \tag{6}
\]

写 \(P_l^{(m)}\) 为 Legendre 多项式的普通 \(m\) 次导数，球面正交归一实谐函数为 \(Y_l(t)\cos(m\phi)\)，其中
\[
 Y_l(t)=\left(\frac{(2l+1)(l-m)!}{2\pi(l+m)!}\right)^{1/2}
               \sin^m t\,P_l^{(m)}(\cos t).
\]
球谐展开和径向 Wronskian 给出，略去整体实符号，
\[
 F(\theta)=\frac{4\pi}{kR^2}
   \sum_{l\ge m}\frac{-i\,i^l}{h_l(kR)}Y_l(\theta) I_l,\quad
 I_l=\int_{\text{北帽}} g(\rho)\cos^2(m\phi)Y_l(t)\,dS,\quad
 \sin t=\rho/R,
\]
\(h_l\) 为第一类球 Hankel 函数。以下选择常数的顺序重要。

1. Legendre 全部根实且在 \((-1,1)\)，各阶导数亦然。计入 \(Y_l\) 的归一化后，导数多项式首项系数在 \(2^{-l}\) 与 \(e^{Cl}\) 之间，因为 \(2^{-l}\le l!/\sqrt{(l-m)!(l+m)!}\le1\)。由根的乘积式得 \(|I_l|\le e^{Cl}M\)，且在 \(|\Im\theta|\le H\) 有 \(|Y_l(\theta)|\le e^{Cl+lH}\)。
2. 取大整数 \(L\)。[球 Hankel 正系数公式](round-thirty-one-attack.md)给 \(|x h_l(x)|\ge \max(1,(2l-1)!!/x^l)\)。在 \(l\ge Lm,\ x=kR\) 时，\(|1/h_l(x)|\le x(C_Rm/l)^l\)，且 \(\Re(-i/h_l)\ge0.9/|h_l|\)。后者用 \(|j_l(x)|\le1\) 和 \(y_l\) 在零附近为负，在整个 \(0<x\le3Rm\) 此时都不能过零。在 \(l=2Lm,2Lm+1\) 处递推还给 \(|h_l(kR)|\le e^{C_Lm}\)。这些估计已给固定条带内 \(|F|\le e^{C_Hm}M\) 和实角时 \(|q_m|\le e^{Cm}\rho^m\)。
3. 取 \(\theta_*=\pi/2+i\operatorname{arsinh}T,\ T\ge1\)。此时 \(\cos\theta_*=-iT\)，根的对称性给 \(Y_l(\theta_*)=(-i)^{l-m}\) 乘正实数，模至少 \(2^{-l}T^l\)，至多 \(e^{Cl}T^l\)。在 \(\pi-\theta_*\) 另外乘上 \((-1)^{l-m}\)。
4. 对固定 \(L'>3L\)，当 \(a\) 足够小，在 \(m\le l\le L'm\) 都有 \(I_l\ge e^{-C_{L'}m}M\)。由角方程
\[
   (\sin t\,Y_l')'=(m^2/\sin t-l(l+1)\sin t)Y_l
\]
知从北极出发到 \(\sin t=m/\sqrt{l(l+1)}\) 前 \(Y_l\) 保持正号。因此导数多项式的全部根与 \(1\) 有只依赖 \(L'\) 的间隔，用根的乘积式和 \(\sin^m t=(\rho/R)^m\) 得下界。特别是 \(2Lm,2Lm+1\) 两项可始终用 \(3L\) 的下界。

在 \(\theta_*\) 去掉共同因子 \(i^m\) 及实前因子，按 \(l-m\) 奇偶分成两和 \(E_0,E_1\)。两项 \(l=2Lm,2Lm+1\) 各占一种奇偶性，各自模至少 \(e^{-C_Lm}T^{2Lm}M\)。全部 \(l<Lm\) 之和至多 \(e^{C_Lm}T^{Lm}M\)，先选大 \(T\) 使其指数较小。再选足够大 \(L'\) 使 \(l>L'm\) 的尾项 \(\sum x(C_R'Tm/l)^l M\) 也指数较小。最后选小 \(a\) 保证第 4 项的正性。中间留下的项实部至少为各自模的 \(0.9\) 倍，因此 \(\Re(E_0\bar E_1)\ge e^{-Cm}M^2\)。这给
\[
              \big||F(\theta_*)|^2-|F(\pi-\theta_*)|^2\big|\ge e^{-Cm} M^2 .
\]

令 \(F^\#(z)=\overline{F(\bar z)}\)，行列式的全纯延拓为
\[
 H(\theta)=
   \frac{F(\theta)F^\#(\pi-\theta)-F^\#(\theta)F(\pi-\theta)}{2i}.
\]
在 \(\theta_*\) 处模为上面差值模的一半。在条带 \(0\le\Im\theta\le2\Im\theta_*\) 上除以 \(e^{Cm}M^2\) 使其模不超过一，归一化后在 \(\theta_*\) 的负对数为 \(O(m)\)。用条带到单位圆盘的共形映射、对数次平均和 Fatou，得实边上负对数对 Poisson 测度的积分至多 \(O(m)\)。密度在 \([\pi/4,3\pi/4]\) 有正常数下界，故至少半个区间上负对数至多 \(C'm\)，证得 (6)。

## 5　精确拼接、调频和全阶结论

现在选定
\[
                              k_m^2=\mu=\lambda+M^{3/2}.
\]
在两个辅助室的直和中用型
\[
     \int(\nabla w\cdot\nabla\bar v-\mu w\bar v)
                    +\langle E\gamma_S w,\gamma_S v\rangle,
 \qquad \text{右端}\quad -\int_{S_R}q_m\,\overline{\gamma_S v}.
\]
室内方程在人工区域产生的原法导由 \(E\) 改为球外出射法导，右端提供完整球的真实入射驱动。把人工区域替换成 \(U_0\) 的扇区投影加 \(X_k\gamma_S w\)，得到真实物理总场的对应投影。球面迹匹配保证 \(H^1\) 拼接，开盘上的紧支测试保证通量匹配。帽缘属于物理壁，流体内紧支测试不碰帽缘。这里没有假定截出的尖域有常规迹空间。

将 \(w\) 分解成两室首模系数向量 \(A=(A_+,A_-)\) 和正交余项 \(z\)。记 \(\delta=a^m\)。余谱间隙给未扰动补空间逆的 \(H^1\) 对偶至 \(H^1\) 界 \(O(1+m^2)\)。一般 \(H^1\) 单位向量的迹满足 \(N\le C\delta\)，首模迹满足 \(N\le CM\)。因此 (5) 给补空间、交叉块、首模块的范数上界分别为
\(e^{Cm}\delta^2,e^{Cm}\delta M,e^{Cm}M^2\)。补空间右端由 \(|q_m|\le e^{Cm}\rho^m\) 控制为 \(e^{Cm}\delta\)。取小 \(a\) 后可用 Neumann 级数及 Schur 消元，精确得到
\[
 \begin{split}
 [-M^{3/2}I+O(e^{Cm}M^2)]A
          &=-(F(\theta),F(\pi-\theta))^\mathsf T+O(e^{Cm}M\delta^2),\\
 \|z\|_{H^1}&\le e^{Cm}\delta(1+M|A|).
 \end{split}
\]
由 (3)，\(M\le C(1+m)\delta\)，故
\[
 |A|\le e^{Cm}M^{-1/2},\quad
 \left|A-M^{-3/2}(F(\theta),F(\pi-\theta))^\mathsf T\right|
     \le e^{Cm} M^{-1/2}(\sqrt M+\delta^2).
\]
(6) 和驱动上界给两复数驱动的实矩阵最小奇异值至少 \(e^{-Cm}M\)。在此前各常数都已固定后，取同一个 \(a\) 足够小，所得误差相对于缩放后的这个下界也指数小。因此
\[
                     \inf_{|\gamma|=1}|\Re(\gamma A)|
                                  \ge e^{-Cm}M^{-1/2}.
\]
两首模各自在真实腔室中的质量范数至少 \(1/2\)，补空间误差可忽略，(3) 给 (1)。角向正交投影与实相操作可交换。入射方位任意时旋转余弦扇区即可。良好极角集逐项有统一正面积，其上极限亦然。

固定该光滑体后，物理平面波散射远场 \(s^\infty\) 的 \(L^2(S^2)\) 范数一致有界。理由是 [Burq 截断界](https://www.numdam.org/item/10.5802/jedp.500.pdf) 加局部 Dirichlet 估计给总法导至多 \(e^{C_D k}\)。在壁源远场积分中将指数核 Taylor 截到 \(N=\lceil C_D' k\rceil\) 次，大常数 \(C_D'\) 给出一致指数小误差。观察角的球谐正交投影至多再损失 \((N+1)/\sqrt{4\pi}\) 的点值范数因子，由平面波互易可转到入射角。入射角截断后使用 Herglotz 远场算子 \(4\pi/k\) 范数界乘投影点源范数 \((N+1)/\sqrt{4\pi}\)，所求即得。该常数可依赖最后固定的 \(a\)。

最后用[上一轮第 4 节的精确出射恒等式](round-thirty-one-fixed.md)给
\[
 \max(\|A_D[PU]\|_2,\|A_D[P\bar U]\|_2)
                \le 2\|s^\infty\|_2\, \sup_{S^2}|P(ik\omega)|.
\]
由 (1) 除去质量范数即得 (2)。这一步对所有微分阶数同时有效。

## 6　可预选的方向与尚存缺口

以下是未另行送审的直接推论。给定任意小的正面积损失，可先把第 4 节的极角区间扩大到 \([\epsilon,\pi-\epsilon]\)，再将负对数阈值常数取大，使坏角所占面积低于指定值。代价是最后 \(a\) 取得更小，但仍然一次固定。于是给定 \(J\) 个方向，可使每个大 \(m\) 的坏方向面积占比低于 \(1/(2J)\)。按旋转群的归一化 Haar 测度，至少半数旋转使这些方向都良好。取上极限再选一次固定旋转，得到一个固定光滑体，所有预选方向沿同一无穷子列分别满足 (1)、(2)。

固定体的物理壁在球面离开处为光滑平坦接合，不能从本构造声称全壁实解析。球帽外的辅助室只用于谱消元，它的边界并不是平面波另一道零迹壁。若试图以此构造原题反例，必须让完整物理场的所有角扇区同时满足第二壁的值迹及延拓条件，单个扇区的指数放大无法给出这些条件。

## 7　两条收窄直管的独立构造

本节对应 [Danus 事实 b5e2568350ce092d](../../experiments/danus/signed-runs/round32-weak/b5e2568350ce092d.md) 及[审核 4a14d185d764566c](../../experiments/danus/signed-runs/round32-weak/verification.json)。[首次记录](../../experiments/danus/signed-runs/round32-weak/gateway-error/receipt.json)中本地审稿为正确，网关 HTTP 500，原文重试后入图。

这条证明不需要旋转对称、方位势垒或简单闭腔本征值。给定任意 \(\eta_n\downarrow0\)，可令 (1) 的下界换为 \(1/\eta_n\)，(2) 的前因子换为 \(\eta_n\)。几何与频率每项都对整组方向相同。固定一大块顶面平坦的光滑实体 \(D_0\)，在内部取两个有平坦顶面的全同光滑内腔 \(C_1,C_2\)。只钻两条长度 \(L>0\) 固定、半径 \(\varepsilon\to0\) 的直圆管，从腔顶通至实体顶面，再在四个接口做 \(o(\varepsilon)\) 尺度的光滑圆角。实体与外域各自连通，整体有界，实体含固定正半径球，壁面积一致有界，管外固定壁面不动。管处没有统一曲率界。

**选点。** 对模板腔任选本征频率 \(K_n\ge n+1\) 趋于无穷。在每个完整实本征空间取正交归一基 \(\varphi_j\)，记其腔顶法导向量为 \(b\)。由零 Cauchy 数据唯一性和 Baire，可在腔顶选一个对每个 \(n\) 都有 \(b\ne0\) 的固定点。对应两管的外端点记为 \(y_i\)。令 \(q(y;K,d)\) 为未钻孔物体的总场在顶面的流体外法导。其值在任何开片上不能都落在同一条过原点的实直线上，否则某实相有零 Cauchy 数据，与远处模一平面波的实相振荡矛盾。故可通过腔体的固定水平平移，在两块位置小片上同时做到
\[
                 \Im(q(y_1;K_n,d)\overline{q(y_2;K_n,d)})\ne0          \tag{7}
\]
对所有 \(n\) 和所有预选的可数方向成立。若未预选就加一个方向。因入射方向实解析依赖，(7) 逐项在几乎所有方向成立。每项取紧方向集 \(E_n\) 保留前 \(n\) 个预选方向，舍去面积至多 \(2^{-n}\)，使 (7) 的绝对值在其上有正下界。

**精确消元。** 固定 \(n\)，记 \(\lambda=K_n^2,\ \mu=k^2\) 在其邻域。把每个端盘缩到单位圆盘 \(\Delta\)，令 \(e_j,\alpha_j^2\) 是盘 Dirichlet 归一特征函数及特征值，\(e_1>0\)。取迹范数 \(\|h\|_H^2=\sum\alpha_j|h_j|^2\)，物理法导积分除以 \(\varepsilon\) 后作对偶配对。圆柱谐延拓的最小能量给此端迹空间；半无限柱延拓侧向补零可作为半空间试验函数，因此零延拓平面乘子 \(\Lambda=|D_s|\) 的盘上限制从 \(H\) 至 \(H^*\) 有界。

两端的基体外域出射法导图 \(X_\varepsilon\) 和闭腔去本征空间的实正则法导图 \(Y_\varepsilon\) 在此尺度分别趋向两份和一份 \(\Lambda\)。确实，先将盘迹作半空间 Poisson 延拓并在固定平坦小片截断。体 \(L^2\) 范数为
\(O(\varepsilon^{3/2})\|h\|_H\)，由 Fourier 积分 \(\int|\hat h|^2/|\xi|\,d\xi\) 的低频 \(L^1\)、高频 \(L^2\) 控制得到。截断交换子的支撑上函数及一阶导数均为 \(O(\varepsilon^2)\|h\|_H\)。齐次校正用固定外域逆或固定腔本征空间正交补上的逆，局部 \(H^2\) 误差 \(O_n(\varepsilon^{3/2})\|h\|_H\)，法导配对缩放后仍为小量。内腔提升还要去掉完整质量投影，使正则解正交于该特征空间，残差属于该空间。Green 公式保证 \(Y_\varepsilon\) 实对称。

令 \(u,g\) 为两管的上、下迹，\(A\) 为两腔的本征投影系数，\(B_\varepsilon A\) 为其法导函数，单腔极限 \(BA=(b\cdot A)\mathbf1\)。横截面坐标均以对应端盘中心为原点。闭腔方程在本征空间上的条件为 \((\mu-\lambda)A=\varepsilon^2 B_\varepsilon^*g\)，由 Green 公式得符号。圆管 DtN 的自块与负互块分别为
\[
 D_\varepsilon=\operatorname{diag}(\beta_j\coth(\beta_j L/\varepsilon)),\quad
 J_\varepsilon=\operatorname{diag}(\beta_j\operatorname{csch}(\beta_j L/\varepsilon)),\qquad
 \beta_j=\sqrt{\alpha_j^2-\varepsilon^2\mu}.
\]
取 \(\tau=e^{-\alpha_1L/\varepsilon}\)。则 \(D_\varepsilon\to D_*=\operatorname{diag}(\alpha_j)\)，\(J_\varepsilon/\tau\to J=2\alpha_1 e_1\otimes e_1\)。以 \(Q_\varepsilon\) 表示两上盘的 \(q\) 值，取
\[
 T=X_\varepsilon+D_\varepsilon,\qquad
 C=\operatorname{diag}(Y_\varepsilon,Y_\varepsilon)+D_\varepsilon.
\]
两接缝通量条件是 \(Tu-J_\varepsilon g=-\varepsilon Q_\varepsilon\)，
\(Cg-J_\varepsilon u=-\varepsilon B_\varepsilon A\)。令 \(R_\varepsilon=(C-J_\varepsilon T^{-1}J_\varepsilon)^{-1}\)，得到
\[
 \left[(\mu-\lambda)I+\varepsilon^3 B_\varepsilon^*R_\varepsilon B_\varepsilon\right]A
          =-\varepsilon^3 B_\varepsilon^*R_\varepsilon J_\varepsilon T^{-1}Q_\varepsilon .
\]

**实失谐。** 定义 \(W=(\Lambda+D_*)^{-1}\)，
\(c=\langle\mathbf1,W\mathbf1\rangle>0\)，
\(t=\langle\mathbf1,WJW\mathbf1\rangle>0\)。后一个严格号用 \(W\mathbf1\ge0\) 非零及 \(e_1>0\)，因为两个 Dirichlet 延拓的极小能量在取绝对值后都不增加。精确单腔自块 \(B_\varepsilon^* C_{\rm single}^{-1}B_\varepsilon\) 实对称并趋向 \(cbb^\mathsf T\)，最大特征值 \(\sigma_\varepsilon(\mu)\) 简单且与其他值分离。用介值定理取
\[
                \mu-\lambda+\varepsilon^3\sigma_\varepsilon(\mu)
                           =\varepsilon^3\tau^{3/2}.
\]
此处保留完整自块，不能用其有限次幂级数替代。因为 \(R_\varepsilon-C^{-1}=O_n(\tau^2)\)，相对误差只有 \(O_n(\sqrt\tau)\)。消元方程给
\[
             \tau^{1/2}A_i\longrightarrow -t b\,q(y_i;K_n,d),\qquad i=1,2,
\]
对 \(d\) 一致。于是 (7) 给所有实相的两腔质量范数至少 \(c_n\tau^{-1/2}\)，而外端迹范数仅 \(O_n(\varepsilon)\)，外散射远场有界。

**圆角与对角选择。** 固定 \(n,\varepsilon,k\) 后，从固体侧削掉四处直角环边，光滑逼近原 Lipschitz 域。取大球截断，零延拓至固体的 \(H^1\) 空间包含圆角前的空间，弱极限仍在原空间。静态强制型加紧扰动的球面截断公式见[第三十一轮第 3 节](round-thirty-one-fixed.md)。若有解序列无界，归一后在原空间测试只能得到零弱极限，由紧扰动与强制性矛盾。故体 \(L^2\) 和截球迹 \(L^2\) 收敛，从而远场收敛。方向球紧，收敛对方向一致。可逐项选 \(\varepsilon_n\) 再选更小圆角保留一半质量下界，满足 \(\eta_n\) 的两项要求，且 \(k_n\) 在 \(K_n\) 的单位邻域内。最后用 \(\sum |S^2\setminus E_n|<\infty\) 得到几乎处处最终成立。此处任意增长速率依赖通道收缩，没有搬到前六节的固定几何。
