# 第五十三轮　任意形状的远端体积与双壁匹配的曲率代价

[第五十轮大球界](round-fifty-coupling.md) · [第五十二轮凸截面](round-fifty-two-coupling.md) · [本轮的横向支撑片](round-fifty-three-rigidity.md)

## 1　固定参考体后的三个结论

固定三维非空有界连通的光滑声软体 \(I\)，外域 \(X=\mathbb R^3\setminus\bar I\) 连通。给定任意 \(k>0\) 和实单位向量 \(d\)，入射为 \(p=e^{ikd\cdot x}\)。参考总场 \(U=p+s\) 在外域满足 Helmholtz 方程、零 Dirichlet 迹，\(s\) 满足 Sommerfeld 出射条件。比较体 \(O\) 具有同样的光滑性和连通性，使用同一束波，完整复散射远场相同。本篇各项都**没有凸性、星形性、嵌套、夹层重数、非陷获或内外滚动球假设**。

记
\[
 r=|x|,\qquad \omega=x/r,\qquad z=d\cdot x,\qquad
 \rho=|x-zd|,\qquad R_O=\max_{\bar O}r.
\]
其中 \(\rho\) 是到整条入射轴的距离。常数依赖固定的 \(I\) 与原点，不依赖波数、方向和变化的比较体。

**一、整个尺寸只用最远那片壁上的弯曲能即可上控。** 若 \(R_O\) 足够大，任取最远点 \(x_*\) 及其所属的
\(\partial O\cap\{r>R_O/8\}\) 连通分量 \(\Sigma\)。记
\[
     M=1+\int_\Sigma(\kappa_1^2+\kappa_2^2)\,dS .
\]
则
\[
                          \boxed{R_O\le C_I M^4}.                         \tag{1}
\]
这里 \(\kappa_1,\kappa_2\) 是两主曲率。平均曲率和的平方不能直接替换被积函数。证明中有一步需要完整第二基本形式。允许主曲率点态无界的几何序列，只要指定远片上的积分一致有界，所有同测体仍被限制在一个固定球中。这个球可以用于[本轮横向支撑片定理](round-fifty-three-rigidity.md)的尺寸前提，仍须分别检查该定理的其余条件。

**二、点态曲率只在远端受控时有下游单侧管约束。** 存在固定 \(b,C_I\)，写 \(L=1+\sup_{\partial O\cap\{r>b\}}\max_j|\kappa_j|\)，空集时上确界取零。则
\[
                  \sup_{\bar O}\operatorname{dist}(x,\mathbb R_+d)
                         \le C_I L .                                       \tag{2}
\]
该结论允许远端面积随长度增长。它控制的是横距和上游长度，未控制下游长度。

**三、所有有界零室及同测体填充内域的联合满足横向尾界。** 记 \(W\) 为 \(X\) 内 \(\{U\ne0\}\) 全部有界连通分量的并。对每个同测比较体，记 \(G_O\) 为公共外域无界分支，令
\[
        K=I\cup W\cup\bigcup_{O\text{ 同测}}
                   (\mathbb R^3\setminus\overline{G_O}).
\]
此处 \(k,d\) 固定，用同一个 \(U\)，包括可能存在的隐藏公共外域。对所有 \(R\ge P\ge P_0(I)\)，
\[
 \boxed{
 |K\cap\{r\le R,\rho\ge P\}|+
 \int_{W\cap\{r\le R,\rho\ge P\}}(|U|^2+|s|^2)\,dx
 \le C_I\,R/P^2 .}                                                        \tag{3}
\]
特别地，\(0<\delta\le1,\ R\ge P_0/\delta\) 时，
\[
           |K\cap\{r\ge R,\ \rho\ge\delta r\}|\le C_I/(\delta^2 R).
\]
将 (3) 用于各二进外壳即可。与第五十轮的局部线性体积界相比，现在偏离两轴锥的全部远区体积一致趋零。它单独无法排除体积极小的远端延伸。

|主题|原生事实与证明|核验|回执|
|---|---|---|---|
|绝对尺寸与远端弯曲能|[b3820e52fadd4512](../../experiments/danus/signed-runs/round53-coupling-energy/b3820e52fadd4512.md)|[3e5e120ca3db09cb](../../experiments/danus/signed-runs/round53-coupling-energy/verification.json)|[receipt](../../experiments/danus/signed-runs/round53-coupling-energy/receipt.json)|
|下游单侧管|[6ac7ba347b725ff3](../../experiments/danus/signed-runs/round53-coupling-tube/6ac7ba347b725ff3.md)|[3f8121ce3ebb5d84](../../experiments/danus/signed-runs/round53-coupling-tube/verification.json)|[receipt](../../experiments/danus/signed-runs/round53-coupling-tube/receipt.json)|
|横向体积和场能量尾界|[c4d96a08df6f4bbf](../../experiments/danus/signed-runs/round53-coupling/c4d96a08df6f4bbf.md)|[8b39446ab5dba9d8](../../experiments/danus/signed-runs/round53-coupling/verification.json)|[receipt](../../experiments/danus/signed-runs/round53-coupling/receipt.json)|

以上均为 Danus 独立 AI 文字核验。各份首次送审均接受，未作 Lean 形式化。下文按证明思路排序。第一项使用第二项中固定体源表示与公开壁传播，第三项独立。

## 2　把远处的出射波和公开零壁放在一起

由[事实 12d29493436ebd7c](../../experiments/danus/signed-runs/round50-coupling/12d29493436ebd7c.md)，\(K\subset B(0,C_I(1+k))\)，\(|K|\le C_I(1+k)\)，且远离参考体时 \(K\) 与 \(W\) 的差别至多为零测集。因此处理远处只需 \(k\ge1\)。同一事实还给出充分大的各球面上
\[
 \|s\|_{L^2(S_r)}\le C,\qquad
 \|E\|_{L^2(S_r)}\le C/r,\qquad E=\nabla s/k-i\omega s ,                  \tag{4}
\]
用真实面积元。在固定大环带内取径向截断 \(\chi\)，从零平滑升到一。对 \(\chi s\) 用出射体源公式可得
\[
  s(x)=k\int e^{ik|x-y|}\frac{\psi(y)F(y)}{|x-y|}\,dy,\qquad
   F=-\frac{2\nabla\chi\cdot\nabla s+(\Delta\chi)s}{4\pi k},\quad
   \|F\|_2+\|F\|_1\le C .                                                \tag{5}
\]
\(x\) 在环带外侧，固定光滑紧支 \(\psi\) 在源支撑上等于一。近壁强陷获不妨碍这些远处界。

若比较壁某一点的外侧小片属于公共无界分支，称该点公开。Rellich 引理与唯一延拓给 \(U=0\) 于此壁片。在参考体外的光滑壁上，局部外侧连通，这一分支标签局部常值，因而沿同一远端连通壁片延续。各比较体可以有很窄的通道，此处不需要统一管状邻域。

## 3　整个远端尺寸的证明

本节写 \(R=R_O,\ P_\Sigma\) 为切向正交投影，\(\nu\) 为法向，\(\mathrm{II}\) 为第二基本形式，\(H=\kappa_1+\kappa_2\)。最远点有通向无穷的外径射线，因此 \(\Sigma\) 公开。使用曲面一阶变分
\[
 \left|\int_\Sigma\operatorname{div}_\Sigma Y\,dS\right|
  \le\int_\Sigma|H|\,|Y\cdot\nu|\,dS,\qquad
  \operatorname{div}_\Sigma Y=\operatorname{tr}(P_\Sigma DY).
\]
所有测试都在 \(\Sigma\) 的极限截口 \(r=R/8\) 前消失。

### 3.1　远片面积的两侧估计

取非减径向截断 \(\eta(r/R)\)，在 \(1/6\) 以下为零、\(1/4\) 起等于一。对 \(\eta x\) 用上式，切向散度至少 \(2\eta\)，故
\[
 A=|\Sigma\cap\{r>R/4\}|_2\le CMR^2,\qquad
 |\Sigma\cap\{r>R/2\}|_2\ge cR^2/M .                                  \tag{6}
\]
第二式的细节如下。比较壁连通，因为每个连通闭壁都分开空间，连通外域在无界侧，实体在有界侧，有界侧不能再有带外域邻点的另一壁。沿 \(x_*/R\) 的最低支撑值不超过 \(R/2\)。否则两体被平行板严格分开，散射场在板中一致，在两侧分别选另一物体的散射场即拼出整空间出射解，必为零，矛盾。取最远点到首次降至支撑高度 \(R/2\) 的一条壁上路径，它在此前均属于 \(\Sigma\)。取 \(N=\lceil4M\rceil\)，在路径上选高度
\(5R/8+jR/(4N)\)，\(0\le j<N\)，作半径 \(R/(16N)\) 的互不相交球。至少一半球中 \(\int_{\Sigma\cap B} H^2\le1\)。[第 23 轮局部面积界](round-twenty-three-bend.md#2一个局部曲面不等式)给每个这类球的面积下界为半径平方，由此得证。

### 3.2　沿真实壁的相位差

设 \(g=r-z,\ B=P_\Sigma\nabla g\)。核心估计为
\[
                  \int_{\Sigma\cap\{r>R/3\}} |B|^2\,dS\le C M .          \tag{7}
\]
取 \(\chi_0(r/R)\) 在 \(1/4\) 以下为零、\(1/3\) 以上为一。对 (5) 的每个源取
\[
 \Phi_y=|x-y|-d\cdot x,\qquad C_y=P_\Sigma\nabla\Phi_y .
\]
有 \(|C_y-B|\le C/R\)，二者的曲面导数均由 \(C(1/R+|\mathrm{II}|)\) 控制。取平滑 \(\vartheta(R|B|)\)，其参数小于充分大常数 \(D\) 时为零，大于 \(2D\) 后为一。支撑上 \(|C_y|\ge |B|/2\)，可定义
\[
                V_y=\chi_0\vartheta |B|^2 C_y/|C_y|^2 .
\]
在截止区外取零。此切场有界，散度的绝对值至多 \(C(1/R+|\mathrm{II}|)\)。求导 \(\vartheta\) 的额外 \(R\) 由过渡区 \(|B|\le 2D/R\) 抵消。由于 \(V_y\cdot\nabla\Phi_y=\chi_0\vartheta |B|^2\)，曲面分部给
\[
 \left|k\int_\Sigma\chi_0\vartheta |B|^2
      \frac{e^{ik\Phi_y}}{|x-y|}\,dS\right|
 \le C\left(A/R^2+\sqrt{AM}/R\right)\le C M .
\]
切场依赖源，但左侧的非负权**与源无关**。因此可乘 \(\psi F\) 后积分，用 \(s/p=-1\) 得带截止的 (7)，删去 \(\vartheta\) 仅损失 \(4D^2A/R^2\)。这避免了在高频积分内直接以 \(B\) 替换 \(C_y\) 产生 \(k/R\) 倍的误差。

### 3.3　正交相位与前轴退化

取 \(f=r+z\)，则
\[
 \nabla f\cdot\nabla g=0,\qquad |\nabla g|^2=2g/r,\qquad
 \operatorname{div}_\Sigma\nabla f=(1+(\nu\cdot\omega)^2)/r.
\]
令 \(\chi_1(r/R)\) 为从 \(1/3\) 到 \(1/2\) 升至一的非减光滑截断，取成平方使 \(0\le\chi_1'\le C\sqrt{\chi_1}\)。对 \(\chi_1 g\nabla f\) 用一阶变分。正交性给
\(g|\nu\cdot\nabla f|\le CR|B|\)，因此平均曲率项至多 \(CRM\)。求导 \(g\) 的项至多 \(2|B|\)。截断项用
\[
 (P_\Sigma\omega)\cdot\nabla f
       =(|P_\Sigma\nabla f|^2+B\cdot\nabla f)/2\ge-|B|
\]
控制不利部分。由 (6)、(7) 得
\[
      \int_\Sigma\chi_1 g/r\,dS\le C M R,\qquad
      \int_\Sigma\chi_1\rho^2\,dS\le C M R^3,                             \tag{8}
\]
用了 \(\rho^2=fg\le 2R^2g/r\)。前轴上 \(g=0\)，还要再测试 \(\chi_1(x-zd)\)。因 \(\operatorname{tr}(P_\Sigma(I-d\otimes d))\ge1\)，有
\[
 \int_\Sigma\chi_1\,dS
 \le C\big(\sqrt M+\sqrt A/R\big)
        \left(\int_\Sigma\chi_1\rho^2\,dS\right)^{1/2}
 \le C M R^{3/2}.
\]
与 (6) 的下界合并，得 (1)。

## 4　远端点态曲率和单侧管

若 \(L\) 一致有界而面积无界，(1) 未必足以限制横距。以下证明 (2)。

**法向对齐。** 对公开点列，若 \(r\to\infty\) 且 \(r|d-\omega|/L\to\infty\)，则
\[
                   \frac{|P_{\partial O}(d-\omega)|}{|d-\omega|}\to0 .    \tag{9}
\]
若该比值至少为固定 \(\delta>0\)，从投影方向沿壁上单位速测地线 \(a(t)\) 走到 \(\ell=c\delta/L\)。线段留在同一远端公开分量，\(|a''|\le L\)。写 \(A_0=|d-\omega|\)，对任一源点 \(y\)，相位
\(\Phi_y(t)=|a(t)-y|-d\cdot a(t)\) 满足
\[
 |\Phi_y'|\ge\delta A_0/2,\qquad
       \int_0^\ell|\Phi_y''|\le C(\ell/r+(A_0+C/r)L\ell)\le C A_0 .
\]
将 \(s/p=-1\) 沿线段积分，在 (5) 中分部一次，振幅 \(1/|a(t)-y|\) 的上确界加总变差至多 \(C/r\)，得到 \(\ell\le C_\delta/(r A_0)\)，矛盾。

**可测半径图上的出射界。** 设角集 \(E_0\subset S^2\) 可测，\(r_\omega\) 充分大，且
\[
       |1/r_\omega-1/r_{\omega'}|\le\epsilon_*|\omega-\omega'|
\]
其中 \(\epsilon_*\) 为足够小的固定常数。则
\[
                      \int_{E_0}r_\omega^2|s(r_\omega\omega)|^2\,d\omega
                       \le C.                                             \tag{10}
\]
在 (5) 的算子前乘 \(r_\omega\)，考察它与伴随的乘积。核内相位差关于源 \(y\) 的梯度为
\(-(\omega-\omega')+O((\inf r_\omega)^{-1}|\omega-\omega'|+
|1/r_\omega-1/r_{\omega'}|)\)。更高阶导数也有 \(O_j(|\omega-\omega'|)\) 界，由 \((\omega-y/r_\omega)/|\omega-y/r_\omega|\) 的光滑依赖即得。振幅 \(r_\omega/|r_\omega\omega-y|\) 关于源的各阶导数一致有界。在源变量中反复分部，核由
\(C_N k^2(1+k|\omega-\omega'|)^{-N}\) 控制。球面为二维，取 \(N>2\) 后用 Schur 估计。这里没有对可测半径图求角导数。

**从最远横点构造角集。** 反设有 \(P=\max_{\bar O}\rho\) 满足 \(P/L\to\infty\)。取达到该值的边点，记其轴高、方位为 \(z_0,\theta_0\)。沿横向外径射线可达无穷远，且 \(\nu=e_\rho\)。因 \(r|d-\omega|\ge\rho\)，由 (9) 得 \(z_0/P\to\infty\)。于 \(z\ge z_0,\ \rho\ge P/2\) 的同一分量，法向与 \(e_\rho\) 的夹角正弦一致趋零。于是局部壁图 \(\rho=Q(z,\theta)\) 满足 \(|\partial_\theta Q|=o(P)\)。

先沿固定 \(\theta_0\) 增加 \(z\)，直到 \(3z_0/2\) 或首次碰到 \(3P/5\) 半径，记终止高度为 \(Z\)。用切向量 \(d-e_\rho(\nu\cdot d)/(\nu\cdot e_\rho)\) 做提升，分母保持远离零，紧性保证不中途退出。再对每一点沿固定高度提升角度至 \(|\theta-\theta_0|\le1/10\)，上述角导数界保证不会跌至 \(P/2\)。得到一张光滑图，不需要其他壁片也为图。记
\[
 \sigma=P/z_0,\qquad u=z/z_0,\qquad H(u,\theta)=Q(z_0u,\theta)/(P u).
\]
对所有这些角度，它从大于 \(0.9\) 到小于 \(0.68\)，且角 Lipschitz 常数至多一。

取 \(a\in[0.69,0.86]\)，定义 \(v(a,\theta)\) 为 \(H\le a\) 的**首次**高度参数 \(u\)。可测性由运行最小值给出，首次处 \(H=a\)。对每个 \(\theta\)，它关于 \(a\) 单调不增，值域在 \([1,3/2]\)。在小矩形 \(0.73\le a\le0.81,\ |\theta-\theta_0|\le1/10\) 中存在面积有固定正下界的可测子集，使 \(v\) 联合 Lipschitz。为此，将单调函数在两端作常值延伸，删掉其变差测度的中心极大密度超过充分大固定阈值的 \(a\)。总变差至多 \(1/2\)，弱型估计保证留下固定比例。每个保留点到同方位上任意另一点的增量由距离乘常数控制。对 \(h=|\theta-\theta'|\le0.02\) 再用
\[
            v(a'+h,\theta)\le v(a',\theta')\le v(a'-h,\theta).
\]
对大于该阈值的角差用值域界。这避免了在首次切触时贸然使用隐函数定理。

将上述子集映至
\[
 \omega=\frac{d+\sigma a e_\rho(\theta)}{\sqrt{1+\sigma^2a^2}},
 \qquad r_\omega=z_0v(a,\theta)\sqrt{1+\sigma^2a^2}.
\]
角集面积 \(\ge c\sigma^2\)，逆半径的 Lipschitz 常数 \(\le C/(\sigma z_0)=C/P\)。这些都是真实公开零点，有 \(|s|=1\)。由 (10) 知 \(cP^2\le C\)，矛盾。因而 \(P\le CL\)。最后若 \(\max_{\bar O}(-z)/L\) 无界，取任意横向单位矢量 \(h\)，极大化 \((h-d)\cdot x\)。由横距界，该支撑点满足 \(-z/L\to\infty\)，法向射线可达无穷远，且 \(\omega\to-d\) 是指 \(|\omega+d|\to0\)。法向 \((h-d)/\sqrt2\) 违反 (9)。这就证明 (2)。

## 5　全部零室和隐藏区域的横向尾界

### 5.1　每个横环的角动量流

先证最关键的横环估计，对所有充分大的 \(H\)，
\[
                \int_{H\le\rho\le2H} r|E|^2\,dx\le C .                    \tag{11}
\]
这里轴向没有上限。若单用 (4) 在径向积分，会丢失对数。

沿用[第五十轮的球谐记号](round-fifty-coupling.md)。写 \(rs=\sum_l w_l(kr)A_l(\omega)\)，其中 \(A_l\) 为单位球上第 \(l\) 次远场投影，\(\sum_l\|A_l\|_2^2\le C\)，\(w_l(u)=i^{l+1}u h_l^{(1)}(u)\)。记 \(L_l=l(l+1)\)。对 \(u\ge2(l+1)\)，已有 \(|w_l|+|w_l'|\le C\)。进一步，
\[
                            |w_l'-iw_l|\le C L_l/u^2.                     \tag{12}
\]
由 \(\Im(\bar w_l w_l')=1\) 和径向能量导数 \(2L_l|w_l|^2/u^3\)，置 \(F_l=w_l'-iw_l\)，有
\[
 |F_l(u)|^2=\frac{L_l}{u^2}(|w_l(u)|^2-1)
                -\int_u^\infty\frac{2L_l}{t^3}(|w_l(t)|^2-1)\,dt.
\]
利用 \(||w_l|^2-1|\le |w_l||F_l|\) 对整条尾段取上确界即得 (12)。

取固定大常数 \(M_0\)。高角阶 \(l>M_0 k\) 上，由第五十轮的远场阶乘尾和 \(e^{-iu}w_l(u)\) 的精确有限和，在所有充分大的 \(r\) 上，
\[
       \|s_l\|_{L^2(S_r)}+r\|E_l\|_{L^2(S_r)}
       \le C(1+l/k)e^{Ck}(Ck/l+C/r)^l\le C e^{-c l}.
\]
球谐加法公式把单位角面积上的 \(L^2\) 界变为点值界只损失 \(C\sqrt{2l+1}\)，角导可用同阶旋转向量处理。横环在半径 \(r\) 单位角球上的面积 \(\le C H^2/r^2\)，所以加权 \(L^2\) 范数至多
\(C\sqrt{2l+1}e^{-cl}(\int_H^\infty H^2 dr/r^3)^{1/2}\)，可求和。

低角阶和记为 \(u\)，令 \(\Omega_j=(x\times\nabla)_j\)。对全部有限字 \(w\) 取 \(u_w=k^{-|w|}\Omega_w u\)，包括空字。用 \(\lambda=c/(1+M_0)\) 对三种量同时加权
\[
 S=\sum_w\lambda^{2|w|}|u_w|^2,\qquad
 F_r=\sum_w\lambda^{2|w|}|(\partial_r+1/r)u_w/k-i u_w|^2,\qquad
 J=\sum_w\lambda^{2|w|}\Im(\bar u_w\nabla u_w)/k .
\]
旋转保持角阶且与 Helmholtz 算子交换。\(\sum_j\Omega_j^*\Omega_j=-\Delta_{S^2}\)，故在角阶 \(l\) 上长度 \(m\) 的字的平方和给因子 \((L_l/k^2)^m\)。低角阶带宽有限，级数在紧球壳上各阶光滑收敛。由 (12)，
\[
 \int_{S_r} S\le C,\quad \int_{S_r} F_r\le C/r^4,\quad
 \operatorname{div}J=0,\quad
 |J\cdot\omega-S|\le\sqrt{S F_r},\quad
 |J-\omega(J\cdot\omega)|\le S/(\lambda r).
\]
最后一式在各点对所有字增加一个字母后用 Cauchy–Schwarz。径向 \(1/r\) 实项只为消去振幅导数，不改变虚流。

取有界平滑非减 \(\eta\)，\(\eta'\) 支撑于 \((1/2,3)\) 且在 \([1,2]\) 至少为一。在大球壳用 \(\eta(\rho/H)\) 测试散度。两端球面的流量绝对值一致有界。径向导为 \(\eta'\rho/(Hr)\)，切向梯度至多 \(\eta'/H\)。若 \(H\ge4/\lambda\)，后者与切向流的配对由径向正项的一半吸收。径流误差用 Young 吸收，余下 \(\int F_r/r\le C\)。令外球半径趋于无穷，得横环上 \(\int S/r\le C\)。于是切向误差由 \(S/(\lambda r)^2\) 控制，径向误差用 \(F_r\) 和振幅导数项 \(S/(kr)^2\) 分别控制。后者正需刚证出的横环界。这证明 (11)。

### 5.2　正的双场配方

写 \(J_U=\Im(\bar U\nabla U)/k,\ B_0=\Im(\bar p s)=\Im(\bar p U)\)。对实测试 \(\phi\) 和 \(a=\omega\cdot\nabla\phi,\ b=d\cdot\nabla\phi\)，精确展开为
\[
 J_U\cdot\nabla\phi=
   b|U|^2+(a-b)|s|^2+\Im(\bar s E\cdot\nabla\phi)
                                      +\nabla B_0\cdot\nabla\phi/k.        \tag{13}
\]
这一步把线性的散射导数项收进梯度。按[事实 12d29493436ebd7c](../../experiments/danus/signed-runs/round50-coupling/12d29493436ebd7c.md)，在 \(W\) 上左侧积分为零，最后一项可直接分部。因为测试在参考壁附近为零，\(U\) 在 \(W\) 外可以局部 \(H^1\) 零延拓，且 \(W\) 有界，可在更远处无害地截断。没有使用零室边界光滑性。

给定 \(R\ge P\ge P_0\)，令 \(h(q)\) 在 \(q\le1/2\) 为零，导数非减，在 \(q\ge3/4\) 等于一。取
\[
 D=\sqrt{R^2+\rho^2},\qquad q=\rho/P,\quad v=z/D,\quad
 G(v)=1+\epsilon\arctan v,\qquad \phi=P^2 h(q)G(v).
\]
使用 \(0\le h\le qh'\)，\(q\ge1\) 时 \(h\ge q/4\)。有
\[
 b=P^2 h G'/D,\quad
 a-b=\frac{P^2}{r}\left(qh'G+hG'\left(vR^2/D^2-r/D\right)\right)
                 \ge \frac{cP^2}{r} qh'.
\]
这里 \(r/D\le1+|v|\)，取 \(\epsilon\) 小使两系数非负。在目标 \(\rho\ge P,r\le R\) 上两项均至少为 \(cP^2/R\)。直接求导还给 \(|\nabla\phi|\le C P h'\)，\(|\Delta\phi|\le C\)，用到了 \(G(v)\) 的空间一、二阶导数分别由 \(C/D,C/D^2\) 控制。

将 (13) 在 \(W\) 积分。第三项由 \((a-b)|s|^2/2\) 和余量
\[
            C\int_{\rho\ge P/2}(P/\rho)\,r|E|^2\,dx\le C
\]
控制，最后一步正是 (11) 在横向二进环求和。梯度项分部后的代价至多 \(Ck^{-1}\int_{W\cap\{\rho\ge P/2\}}|s|\le C\)，用 (4)、\(|W|\le Ck\) 和 \(W\) 的半径上界 \(Ck\)。两正项积分遂有统一上界。最后用 \(1=|U-s|^2\le2(|U|^2+|s|^2)\) 及 \(K\) 与 \(W\) 在远端仅差零测集，得到 (3)。

## 6　仍然可能的退化

一个短而极薄的枝条或多层相邻零壁，不能仅凭 (3) 排除。若同测序列的最大半径趋于无穷，(1) 迫使远端连通壁片的完整弯曲能至少按半径的四次方根增长。若偏离下游半射线的距离也趋于无穷，(2) 迫使远处最大曲率至少按该距离成比例增长。上述结论未证明高曲率的退化真实可行，也未排除它们。对于留在固定球内、任意高曲率的二重夹层候选，原始单波唯一性问题仍未闭合。
