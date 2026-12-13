# 第五十八轮　正面积的局部间隙与线性屏蔽势代价

[单个可达解析图的原始估计](round-fifty-eight-counter.md) · [解析领圈](round-seven-rigid.md) · [内延拓圆盘公式](round-seven-disk.md)

## 1　从一处间隙到整片图上的积分

沿用[可达图定理 de256beb386a2004](../../experiments/danus/signed-runs/round58-counter/de256beb386a2004.md)的全部物理条件。三维两个不同的非空有界连通光滑声软域 \(D,O\) 的外域各自连通，在一次入射 \(e^{ikd\cdot x}\)、\(k>0,\ d\in S^2\) 实的实验中，所有观察方向的复远场相同。两总场零 Dirichlet，散射修正出射。以下空间坐标乘 \(k\)，波数化为一。记 \(G\) 为无界公共外域，\(K=\mathbb R^3\setminus G\subset B_R\)，\(R>1\)。两侧总场在 \(G\) 中相同，记为 \(V\)，置
\[
                         M=1+\|V\|_{L^2(G\cap B_{R+3})}.
\]

假定有一张可达解析图。在以边界点为原点的局部正交坐标 \((p,z)\) 中，取 \(0<a<1/10,\ 0<\ell<a/4\)。有
\[
 |p|_\infty<2a,\quad |z-f(p)|<2a
      \quad\Longrightarrow\quad
 ((p,z)\in G\ \Longleftrightarrow\ z>f(p)).
\]
\(f(0)=0\)，\(f\) 为实解析函数，在复双圆盘 \(|p|_\infty<4a\) 有全纯延拓且复梯度范数不超过 \(1/200\)。从 \((0,a)\) 到无穷远有距 \(K\) 至少 \(\ell\) 的路径。由[共切排除](round-fifteen-patch.md)，整张图只属于一张壁 \(E\)，另一体 \(F\) 的闭包与图无交。事实上两张物理壁若共用图上一点，实体都在该图下方，切平面相同。对不同匹配体这不可能。由连通性和相对闭性可定唯一归属。

写 \(x(p)=(p,f(p))\)，\(Y_J\) 在 \(\overline J\) 上等于一，在外域解 \((-\Delta+1)Y_J=0\) 并于无穷远衰减，令
\[
 b=(Y_E-Y_F)_+,\qquad H=\sup_y\int_{B_1(y)} (b^2+|\nabla b|^2).
\]
这里 \(H\) 是**平方**能量。以下常数仅依赖 \(R,a,\ell\)，可逐次缩小。

**正面积间隙。** 在 \(|p|_\infty<a\) 的图上存在面积至少为 \(c>0\) 的集合，每一点均满足
\[
                    \operatorname{dist}(x(p),\overline F)
                             \ge c/\log(2M).                              \tag{1}
\]
不要求该集合内含一颗固定半径的盘，也不要求各处法导的相位相同。第 5 节先从这个结论推出 \(H\ge c/\log^2(2M)\)。

**线性代价。** 另有独立的局部几何估计
\[
 H\ \ge\ c\int_{|p|_\infty<a}\min\{1,\operatorname{dist}(x(p),\overline F)\}\,dp .
                                                                         \tag{2}
\]
与式 (1) 合用即得
\[
                        \boxed{\ H\ge c/\log(2M)\ }.                      \tag{3}
\]
因此若一族精确同测对的可达图参数统一，而 \(H\to0\)，则公共外域的 \(M\) 至少按 \(\tfrac12\exp(c/H)\) 放大。只在有界口袋或夹层内增大振幅无法支付这一代价。没有预设两体嵌套、壁间隔或低净空区的谱隙。

## 2　需要从局部延拓取得什么

记 \(A(p)=(1+\nabla f\cdot\nabla f)\partial_z V(p,f(p))\)，复变量中点积按双线性。用[第 7 轮事实 3708fd494f007320 的证明 II(b)](../../experiments/danus/signed-runs/round7-rigid/3708fd494f007320.md)中的局部半球估计。升到四维的 \(e^sV\) 调和且图上零迹，展平后的解析系数阶乘界由图的复梯度界控制。局部 \(H^1\) 范数由零迹 Caccioppoli 控制。因此 \(A\) 在固定缩小的复双圆盘上全纯且 \(|A|\le CM\)。这里只用该证明的局部估计，不要求整个外体解析，也不要求嵌套。

对以实点 \(p_0\) 为心、半径 \(r\) 的更小复双圆盘，若 \(|A|\le B\)，则
\[
 J(p,t)=V(p,f(p)-t)/t,\qquad J(p_0,0)=-\frac{A(p_0)}{1+|\nabla f(p_0)|^2}
\]
在 \(|p-p_0|_\infty,|t|<c_0r\) 内全纯且 \(|J|\le CB\)。这是[圆盘公式 04edc39682c9ecc5](../../experiments/danus/signed-runs/round7-disk/04edc39682c9ecc5.md)的直接估计，隐变量 \(W=t+f(p+i\lambda W\theta)-f(p)\) 由压缩性满足 \(|W|\le2|t|\)，商 \(W/t\) 可去，隐分母远离零，权 \(\lambda/\sqrt{1-\lambda^2}\) 可积。

若 \(A(p_0)\ne0,\ B\le C_1|A(p_0)|\)，则 Cauchy 估计保证 \(x(p_0)\) 周围 \(c(C_1)r\) 球中的延拓场只在图上为零。此球不能碰 \(\overline F\)。否则取最近接触点，从 \(G\) 一侧在接触前的同心球中把真实 \(F\) 场与延拓场相接。接触点因物理迹必为零，又不在图上，矛盾。

固定充分小的 \(b_0>0\)，写 \(p=b_0y\)。将 \(A(b_0y)\) 取每个变量至多 \(N\) 次的矩形 Taylor 截断 \(P_N\)，可保证在 \(|y|_\infty\le2\) 复双圆盘上
\[
                     |A(b_0y)-P_N(y)|\le CM e^{-100N}.                   \tag{4}
\]
这是先固定复半径，再把 \(b_0\) 取小。取 \(N=\lceil C_*\log(2M)\rceil\)，\(C_*\) 足够大，则
\[
                      \max_{[-1,1]^2}|P_N|>M e^{-2N}.                   \tag{5}
\]
为核对该步，若相反，令 \(z=(\xi+\xi^{-1})/2\)，\(|\xi|\ge1\)，逐变量除以 \(\xi^N\) 在单位圆外用最大模原理。在零附近固定复双圆盘中，从实方形最大值到复值放大至多 \(e^{N/2}\)。由式 (4) 及圆盘公式，图上方一个固定实球内便有 \(|V|\le CM e^{-N}\)。

如[原始估计第 3 节](round-fifty-eight-counter.md)，沿竖线、给定净空路径及外环带以统一有限球链传播。路径在半径 \(R+1\) 截断，固定细网格删去回路，放大四倍的球仍留在 \(G\cap B_{R+3}\) 内。四维调和提升的归一平方球积分关于对数半径对数凸，三球插值给出 \(R+1<|x|<R+2\) 上的界 \(CM e^{-c_2N}\)。但原全局坐标中的球面均值为 \(\operatorname{sinc}(r)+c'e^{ir}/r\)，由这两个函数在固定区间线性独立，环带范数有统一正下界。这与 \(C_*\) 的选取矛盾。

## 3　多项式在实轴上有多少相对可控点

先给一个一维插值估计。次数至多 \(j\) 的多项式若在 \([-1,1]\) 中一个长度至少一的集合上模不超过 \(L\)，则它在复单位盘中模不超过 \(e^{4j}L\)。\(j\ge1\) 时依次选取 \(j+1\) 个距离至少 \(1/(4j)\) 的点，每次排掉的总长度至多 \(1/2\)。排序后 Lagrange 第 \(i\) 项分母模至少
\((4j)^{-j}i!(j-i)!\)，分子模至多 \(2^j\)。总放大倍数至多
\((16j)^j/j!\le(16e)^j<e^{4j}\)。常数情形显然。

由此
\[
                  |P_N(y)|\ge M e^{-40N}                                \tag{6}
\]
在面积至少一的实方形子集上成立。否则不满足式 (6) 的集合面积大于三，按一维纤维积分，至少长度一的横坐标有长度至少一的低值纤维。用两次插值则实方形最大值至多 \(e^{8N}M e^{-40N}\)，违反式 (5)。

接下来对任意非零一元复多项式 \(P\)，次数 \(m\le2N\)，以及任意固定 \(\eta>0\)，证明除长度至多 \(\eta\) 的实轴例外集外，
\[
 P(x)\ne0,\qquad |P(x+w)|\le C_\eta |P(x)|
                         \quad (w\in\mathbb C,\ |w|\le c_\eta/N).          \tag{7}
\]
常数多项式自动成立。把各根 \(a_j+i b_j\) 按重数计，把它们反射到闭下半平面，置
\[
 H_0(z)=\sum_j\frac1{z-a_j+i|b_j|},\qquad
 R_L(z)=\frac{iH_0(z)}{L+iH_0(z)},\qquad L>0 .
\]
在实轴非根处，\(|P'/P|\le|H_0|\)，因为实部相同，虚部各项改为同号。上半平面 \(\Re(iH_0)\ge0\)，故 \(R_L\) 在闭上半平面无极点，\(H_0\) 的实极点在商中可去。直接乘分母共轭得实轴上 \(\Re R_L\ge0\)，在 \(|H_0|\ge L\) 处至少为 \(1/2\)。又
\[
 R_L(z)=\frac{im}{Lz}+O(|z|^{-2}),\qquad
                 \int_{\mathbb R}\Re R_L(x)\,dx=\pi m/L,
\]
后式来自上半圆围道。故除长度 \(2\pi m/L\) 外，对数导数不超过 \(L\)。取 \(L=C_\eta N\) 使这一代价小于 \(\eta/3\)。

再从实轴删去以各 \(a_j\) 为心半径 \(\rho/N\) 的区间，\(\rho\) 取小使代价小于 \(\eta/3\)。在剩余部分 \(\sum_j|x-a_j-i b_j|^{-2}\) 的积分至多 \(2mN/\rho\)。再删去长度小于 \(\eta/3\) 的集合，可使这一和至多 \(C'_\eta N^2\)。当 \(|w|\le\rho/(2N)\) 时，对每个根因子用 \(\log|1+u|\le\Re u+C|u|^2\)。一次项先求和再取界，二次余项按刚才的平方和估计。这就证明式 (7)。

## 4　从实切线恢复正面积的复双圆盘估计

在每个斜率 \(s\in[-1,1]\)，对一元多项式
\[
                           P(x)=P_N(x,v+sx)
\]
应用式 (7)。其次数至多 \(2N\)。在方形内写 \(x=y_1,\ v=y_2-sy_1\)，Jacobian 为一，\(|v|\le2\)。恒零的切片只计入满足相对不等式的集合。每个斜率下不等式失效的点集面积至多 \(4\eta\)，按复盘上连续函数的最大值可知它可测。由 Fubini，除面积至多 \(8\eta\) 的点外，每一点都有长度至少一的合格斜率集。取 \(\eta=1/32\) 并与式 (6) 相交，得到至少 \(3/4\) 面积的中心。

对这样的 \(y\)，写齐次展开
\[
                P_N(y+z)=\sum_{j=0}^{2N} H_j(z).
\]
对合格实斜率，由一维复 Cauchy 估计得
\[
                    |H_j(1,s)|\le C_\eta |P_N(y)|(N/c_\eta)^j.
\]
第 3 节开头的插值允许再乘 \(e^{4j}\)，即得在复 \(|s|\le1\) 上的界。这样 \(H_j\) 的每个系数都有同样的界。在复双圆盘 \(|z|_\infty\le c_3/N\) 上对各阶 \(j+1\) 个单项式求和，取 \(c_3\) 足够小即得
\[
                      |P_N(y+z)|\le C |P_N(y)|.
\]
式 (4) 的余量相对于式 (6) 仍有 \(Ce^{-60N}\) 的余裕。在 \(p=b_0y\) 中，半径 \(b_0c_3/N\) 的复双圆盘上 \(A\) 也满足相对界，中心非零。第 2 节的一次接触论证给出式 (1)。好的图点面积至少 \(3b_0^2/4\)，完全独立于 \(N\)。

## 5　从外切球传回图上的势值

以下只需要图的局部实几何。令 \(f\) 在 \(|p|_\infty<2a\) 上满足 \(|\nabla f|\le1/20,\ |D^2 f|\le L\)，图在 \(E\) 壁上且不碰 \(\overline F\)，图上方高 \(2a\) 的图柱不碰任一闭体。物理情形由全纯梯度界及 Cauchy 估计自动满足，\(L\) 只依赖 \(a\)。

对 \(|p|_\infty\le3a/2\)，以 \(x=x(p)\) 为切点，\(\nu\) 为图向上法向。取固定
\[
                     0<\rho<\min(a/10,1/(1+L)).
\]
则 \(B_\rho(x+\rho\nu)\) 落在图上方的空区域内。球内有 \(\nu\cdot(X-x)>|X-x|^2/(2\rho)\)，Taylor 余项和图柱尺寸保证结论。这是对图的统一外切球，没有要求 \(F\) 有任何统一球条件。

对 \(J=E,F\) 记 \(u_J=1-Y_J\)。它在此球上非负，满足 \((-\Delta+1)u_J=1\)。用比较原理，
\[
          u_J(X)\ge (\rho^2-|X-x-\rho\nu|^2)/7,\qquad
                     -\partial_\nu Y_E(x)\ge 2\rho/7 .                    \tag{8}
\]
第二式在 \(E\) 壁上沿外法向取极限。取任意 \(0<r\le\rho/2\) 且 \(2r\le\operatorname{dist}(x,\overline F)\)。在以 \((x,0)\) 为心的四维 \(r\) 球中，\(u_F(X)\cos s\) 非负且四维 Laplace 算子作用后为 \(-\cos s\le0\)。以 \((x+r\nu/2,0)\) 为心的四维 \(r/8\) 球占一个固定体积比例，里面的三维坐标到外切球心距离至多 \(\rho-3r/8\)。式 (8) 给 \(u_F(X)\cos s\ge c\rho r\)。用超调和均值不等式得
\[
                               b(x)=u_F(x)\ge c\rho r.                  \tag{9}
\]
在式 (1) 的正面积子集取 \(r=c/\log(2M)\)，沿竖线作固定长度的一维迹估计，即得 \(H\ge c/\log^2(2M)\)。以下再利用 \(Y_E\) 在图上的面源。

[正面积与二次幂事实 56ec702f5030e926](../../experiments/danus/signed-runs/round58-clearance/56ec702f5030e926.md) · [核验 a7068d34720fe58a](../../experiments/danus/signed-runs/round58-clearance/receipt.json) · [核验原文](../../experiments/danus/signed-runs/round58-clearance/verification.json) · [送审稿](../../experiments/danus/signed-runs/round58-clearance/proposal.json)

## 6　用变厚度的试验取得线性估计

令 \(P=\{|p|_\infty<3a/2\}\)，定义
\[
 t(p)=\min\{\rho,\operatorname{dist}(x(p),\overline F),3a/2-|p|_\infty\}
       \quad(p\in P),\qquad t=0\quad(p\notin P).
\]
它有统一 Lipschitz 界。令 \(D_*=\int_P t(p)\,dp\)，取
\[
 T(p,z)=\left(t(p)/2-|z-f(p)|\right)_+,\qquad
                              \phi=\min\{b,T\}
\]
在柱外补零。\(T\) 有统一 Lipschitz 界，正集体积恰为 \(D_*\)。它的闭支集在一个单位球内，且避开 \(\overline F\)，因为图在 \(\overline P\) 上离 \(\overline F\) 正距离，竖直位移不超过各点距离的一半。由式 (9) 取 \(r=t(p)/2\)，得 \(\phi(x(p))\ge c(a,L)t(p)\)。

对每个固定光滑体，\(Y_J\) 由外侧边界正则性和连续补常数知局部 Lipschitz。这里所取正部和最小值均用连续代表。在全空间有
\[
 (-\Delta+1)Y_E=\mathbf 1_E\,dX+(-\partial_\nu Y_E)\,dS_{\partial E}.
\]
法导从外域取，正号来自外域法向等于 \(-\nu\)。两项均为非负测度。用紧支磨光可同时按 \(H^1\) 及一致范数逼近 \(\phi\)，故可用它测这个分布等式，面源上的取值没有拟处处代表的歧义。\(Y_F\) 的源在支集外无贡献。于是
\[
 c(a,L)D_*
 \le \int\left(\nabla(Y_E-Y_F)\cdot\nabla\phi+(Y_E-Y_F)\phi\right)\,dX.
\]
梯度在 \(\phi=0\) 上几乎处处为零。在 \(\phi>0\) 上 \(Y_E-Y_F=b\)，质量项积分至多 \(H\)。\(\nabla\phi\) 在正集上几乎处处取 \(\nabla b\) 或 \(\nabla T\)，二者相等的值集上梯度几乎处处一致。后者有统一界且只需在体积 \(D_*\) 的正集内计算。Cauchy–Schwarz 给
\[
                   c(a,L)D_*\le 2H+C(a,L)\sqrt{H D_*}.
\]
吸收得 \(H\ge c'(a,L)D_*\)。在 \(|p|_\infty<a\) 上，
\[
          t(p)\ge\min(\rho,a/2)\min\{1,\operatorname{dist}(x(p),\overline F)\}.
\]
这就证明了独立的几何不等式 (2)。图的面积 Jacobian 有统一上界，故式 (1) 的正面积估计与式 (2) 合起来就给出式 (3)。

[线性代价事实 8753cda00e07ebcd](../../experiments/danus/signed-runs/round58-clearance-linear/8753cda00e07ebcd.md) · [核验 45ff13da85f2549f](../../experiments/danus/signed-runs/round58-clearance-linear/receipt.json) · [核验原文](../../experiments/danus/signed-runs/round58-clearance-linear/verification.json) · [送审稿](../../experiments/danus/signed-runs/round58-clearance-linear/proposal.json)

## 7　反驳检查与适用范围

**几何量级对照，未另送审。** 只看式 (2)，线性尺度已经不能对全部光滑几何再提高。取同心球 \(E=B_1,\ F=B_{1-\delta}\)，取固定的充分小球面图，局部实几何条件一致成立。半径 \(s\) 的球在 \(r\ge s\) 时有 \(Y_{B_s}(r)=s e^{s-r}/r\)。在 \(1-\delta<r<1\) 中，\(b\) 的径向导数模有统一正上、下界，平方梯度能量与 \(\delta\) 同阶。在 \(r\ge1\) 的全外部，函数和梯度的总平方能量是 \(O(\delta^2)\)，而在内部小球上 \(b=0\)。取单位球中心为公共球心即可得到 \(H\asymp\delta\)。式 (2) 右端的距离积分也与 \(\delta\) 同阶。该对照没有要求也没有构造真实同测，不能据此宣称式 (3) 对精确物理问题最优。

**适用范围。** 两项事实已由原生 Danus 作独立 AI 文字核验，未作 Lean 内核验证。式 (2) 是局部实几何推论，没有使用任何波场。式 (1) 和式 (3) 使用精确同测、固定大小和解析控制的图、统一净空路径以及公共外场幅度。它们不能把任意光滑图的固定阶控制替换成统一解析尺度，也没有证明所有真实匹配下 \(M\) 都有统一界。若 \(M\) 发散，[低净空谱窗](round-fifty-eight-counter.md)仍是必要限制。
