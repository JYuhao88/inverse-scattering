# 第二十五轮　一个光滑声软体的一阶复欧氏运动刚性

[总报告](round-twenty-five.md) · [上轮的秩公式](round-twenty-four-origins.md) · [本轮的三档秩排除](round-twenty-five-rank.md)

## 1　结论与边界

给定任意非空、有界、连通、外域连通的三维光滑声软域 \(I\)，令 \(X=\mathbb R^3\setminus\overline I,\ S=\partial I\)。固定 \(k>0\) 和实单位方向 \(d\)，取 \(P=e^{ikd\cdot x}\)，物理总场写成 \(P-F\)，其中 \(-F\) 是满足 Sommerfeld 条件的散射修正。因此 \(F=P\) 在壁上，\(F\) 在 \(X\) 满足 Helmholtz 方程。记 \(A\) 为 **\(F\)** 的远场，采用 \(e^{ikr}/r\) 的归一化。换成散射远场不改变下面的线性恒等式。

若 \(b,a\in\mathbb C^3,\ q\in\mathbb C\) 不全为零且
\[
 R_b A+(ik\,a\cdot\omega+q)A=0,\qquad
 R_b=(b\times\omega)\cdot\nabla_{S^2},
 \tag{1}
\]
则 \(b\) 是 \(d\) 的非零复倍数，\(q=0,\ a=-b\times c\)，其中 \(c\) 是 \(I\) 的实体积重心，且 \(I\) 绕 \(c+\mathbb R d\) 旋转不变。反之也成立。

这里不假定存在第二张壁，允许复旋转、任意复平移和各向同性复向量 \(b^2=0\)。点乘均为复双线性。这个结论约束的是**已经满足**式 (1) 的真实出射场。一般同测配对未必有这种一阶关系。

## 2　把平移吸收到复中心

振幅在复仿射球面 \(\omega^2=1\) 上全纯、增长至多指数型，由大球上的 Green 表示立即可见。实球面是大全实切片，式 (1) 延拓到连通的复球面。光学恒等式给
\[
 -4\pi\Im A(d)= k\int_{S^2}|A|^2>0 .
\]
直接在 \(S\) 用 Green 表示，散射远场在 \(d\) 的值乘 \(4\pi\) 等于 \(-\int_S\bar P\,\partial_\nu(P-F)\)，法向从物体向外。纯入射项虚部为零，在壁上 \(\bar P=\bar F\)，对外域应用 Green 恒等式得上式。振幅若全零则 Rellich 与壁迹冲突。特别地排除 \(b=0\)。对远场求导和 Rellich 给出
\[
 (V\cdot\nabla+q)F=0,\qquad V=b\times x+a .
\]

* 若 \(b^2\ne0\)，把所有系数同除一个常数使 \(b^2=1\)。沿复旋转流 \(\omega(t)=\exp(t[b]_\times)\omega\) 走一个周期 \(2\pi\)，平均位置为 \(b(b\cdot\omega)\)。在 \(A\ne0\) 处有 \(\exp[-2\pi(q+ik(a\cdot b)(b\cdot\omega))]=1\)。故 \(a\cdot b=0\) 且 \(q=-im\)，反向后 \(m\) 为非负整数。
* 若 \(b^2=0\)，轨道为 \(\omega+t b\times\omega+t^2 b(b\cdot\omega)/2\)。沿轨道的解含指数三次项 \(-ik(a\cdot b)(b\cdot\omega)t^3/6\)。取 \(A(\omega)(b\cdot\omega)\ne0\)，沿复射线的增长上界 \(e^{O(1+|t|^2)}\) 强迫 \(a\cdot b=0\)。

于是有复中心 \(C\) 使 \(V=b\times(x-C)\)。乘 \(e^{ik C\cdot\omega}\) 后振幅满足纯旋转特征方程。若 \(b^2=0\)，取其一个非零球谐投影，生成元保次数且在固定次数上幂零，因为流作用于多项式后关于 \(t\) 为多项式。故 \(q=0\)，置 \(m=0\)。

若 \(V\) 全壁相切，实部与虚部产生的实等距流都保持 \(I\)，从而都固定重心 \(c\)。这给 \(a=-b\times c\)。切向微分边值，得 \(ikd\cdot V+q=0\) 在整张壁成立。仿射函数只能恒零，得到结论。若已知 \(b\parallel d\)，则 \(a\cdot d=0\)，在 \(d\) 处代入式 (1) 得 \(q=0\)。横截壁片上 \(V\cdot\nabla(F-P)=0\) 使零 Dirichlet 迹升级为零 Cauchy 数据，与外域唯一延拓和衰减矛盾。因此只需排除 \(b\not\parallel d\) 且 \(V\) 在某开片横截的情形。逆向用正问题的唯一性。

## 3　沿复旋转轨道的有理函数域

以下在横截片缩小邻域。记
\[
 M=\nabla F/F,\qquad W=M-ikd,\qquad B=\bar b\times x+\bar a,\qquad D=B\cdot W .
\]
在壁上 \(W\) 为复法向量，由边界唯一性不能在开片恒零。故可取 \(FD\ne0\)。写 \(X_0=x-C,\ \rho=X_0^2,\ z=b\cdot X_0\)。

1. 当 \(b^2=1\)，补成定向双线性正交单位基 \(b,e,h\)，取 \(Y=e+i h,\ Z=e-i h,\ y=Y\cdot X_0\)。则
\[
 X_0=bz+Z y/2+Y(\rho-z^2)/(2y),\qquad f=F/y^m .
\]
有 \(V\cdot\nabla y=i y\)。
2. 当 \(b^2=0\)，取 \(n^2=0,\ b\cdot n=1,\ h^2=1,\ h\perp n,b\)，令 \(y=h\cdot X_0\)。此时
\[
 X_0=nz+b(\rho-y^2)/(2z)+h y,\qquad f=F .
\]

去掉第一种的 \(y=0\) 或第二种的 \(z=0\)。在实外域中至多删除一条直线，剩余外域连通。以上是复化的局部坐标，\(V\) 张成固定 \(\rho,z\) 的纤维切向。故 \(V\cdot\nabla f=0\)，\(f\) 在外域内部的芽只依赖 \(\rho,z\)。坐标偏导由有理线性组合给出，直到壁面光滑。取域
\[
 K=\mathbb C\big(\rho,z,\ \partial_\rho^i\partial_z^j\log f:\ i+j\ge1\big)
\]
作为连通实外域上实解析函数分式域的子域。只使用对数的正阶导数，无需全局对数。它在两个坐标偏导下封闭，所有元素在正则处都由 \(V\) 消去。

### 为何可在光滑壁上检验这个域的恒等式

这是从第二张壁去掉解析延拓假设的关键。域生成元的多项式 \(J\) 在所用壁片光滑，满足 \(V\cdot\nabla J=0\)。若其迹在开片恒零，向内侧零延拓仍分布满足该方程。可用 [Holmgren 唯一性定理](https://leautaud.perso.math.cnrs.fr/files/UCPApplications.pdf#page=13) 在内切球面上处理。下面给出直接局部证明。

取以接触点为中心的实切向及外法向坐标 \((u,s)\in\mathbb R^2\times\mathbb R\)。\((\rho,z)\) 的复微分核由 \(V\) 张成，其在复化切面上的限制可逆。取常线性组合 \(G=(G_1,G_2)\) 使 \(\partial_uG(0)=1_{2\times2}\)。先在邻域取 \(L_0\ge1\) 控制 \(\|\partial_sG\|\)，再取 \(2L_0\varepsilon\le1/32,\ \varepsilon>0\)。在 \(|u|\le\delta, |s|\le\varepsilon\delta\) 的薄柱体上取足够小的 \(\delta\)。壁高为 \(O(|u|^2)\) 保证整个底面在零侧，且 \(V_s\ne0,\ \|\partial_uG-1_{2\times2}\|\le1/16\)。在相同高度有
\[
 \Re\sum_{j=1}^2(G_j(u,s)-G_j(v,s))^2\ge |u-v|^2/2.
\]
这由切向微分一致接近单位矩阵得到。固定 \(|v|<\delta/2\) 和任意内部顶高 \(s\)，在底面与该顶面间对
\[
 V J\exp\!\left[-\lambda\sum_j(G_j(\cdot)-G_j(v,s))^2\right]
\]
积分散度。由于 \(V\) 无散、\(G,J\) 沿 \(V\) 不变、零延拓无界面跳跃，顶通量等于侧通量的负值。**侧面高度与顶面不同**。取 \(|u|=\delta\)，允许任意中间高度 \(s'\)，记 \(w=u-v\)。由 \(|w|\ge\delta/2\) 得
\[
 G(u,s')-G(v,s)=w+E,\qquad
 \|E\|\le |w|/16+2L_0\varepsilon\delta\le |w|/8.
\]
故复平方和的实部至少为 \(|w|^2-2|w|\|E\|-\|E\|^2\ge\delta^2/8\)，侧通量指数小。这修正了[首稿](../../experiments/danus/signed-runs/round25-motion/original/verification.json)中使用等高柱体造成的漏洞。顶面积分乘 \(\lambda\)，取 \(u=v+w/\sqrt\lambda\)，支配收敛得到 \(V_s(v,s)J(v,s)\) 乘以一个复高斯积分。该积分连续接近单位矩阵处的 \(\pi\)，非零。故 \(J\) 在邻域为零，清分母后由实解析性在整个剩余外域恒零。

所以每个非零多项式在壁上的非零集开稠密。任意有限组分式可同时选取分母、所需分子都不消失的更小壁片。这里没有把光滑函数芽环当作域。

## 4　沿无穷远射线排除轨道坐标的代数关系

断言任意非零 \(p(T)\in K[T]\) 都不能在壁的某开片满足 \(p(y)=0\)。反设取在任意更小开片能成立的最低次首一关系。第 3 节排除了零次。若有分解，有限个相对闭零集覆盖开片，某因子必在更小开片恒零，矛盾。故 \(p\) 不可约且可分。缩小到 \(p_T(y)\ne0\)。在进一步开片成立的任何关系都被 \(p\) 整除，只需作带余除法。

在壁上按余切基 \(d\rho,dz\) 微分 \(p(y)=0,F=P\)。系数的切向微分只含这两项。对 \(j=\rho,z\) 得
\[
 y_j=-p_j(y)/p_T(y),\qquad
 \frac{f_j}{f}+m\frac{y_j}{y}
     =ikd\cdot\big((X_0)_j+(X_0)_y y_j\big).
\]
其中 \(p_j\) 只作用于系数，\(m=0\) 时省去含 \(m\) 项。代入并清分母，得到两条在 \(K[T]\) 中被 \(p\) 整除的关系。这是把壁限制转移到外域的依据。

取一般实射线 \(x=\omega/t,\ t\to0,\ A(\omega)\ne0\)。沿射线
\[
 \rho=t^{-2}+O(t^{-1}),\quad z=(b\cdot\omega)/t-b\cdot C,\quad
 f=e^{ik/t}t^{m+1}H(t,\omega),\quad H(0,\omega)\ne0.
\]
大球 Green 表示的收敛展开使 \(H\) 联合解析。空间导数保留同一指数乘亚纯芽，坐标变换为有理式，因此 \(K\) 中用到的系数沿射线都亚纯。用实解析性避开有限个非零分母、判别式恒零的射线，当 \(m>0\) 时也避开常数项为零及 \((d\cdot b)(b\cdot\omega)=1\)。

取沿该射线的 \(p\) 的任一收敛 Laurent–Puiseux 根 \(y_*(t)\)。简单根在小穿孔盘上只有有限置换单值化障碍，取有限次根后单值，首一根界保证只有极点。上述整除性沿射线给出
\[
 f'/f+m y_*'/y_*=ik(d\cdot X_0(\rho(t),z(t),y_*(t)))'.
 \tag{2}
\]
右侧是 Puiseux 导数，\(t^{-1}\) 系数为零。若 \(m=0\)，左边该系数为一，矛盾。若 \(m>0\)，被迫 \(\operatorname{ord}_t y_*=-1-1/m\)。式 (2) 又要求 \(d\cdot X_0\) 的负幂部分恰为 \(t^{-1}\)。第 3 节第一式中 \(y_*\) 项过于奇异，必须 \(d\cdot Z=0\)。另外 \((\rho-z^2)/y_*\) 阶严格高于 \(-1\)，留下的 \(t^{-1}\) 系数为 \((d\cdot b)(b\cdot\omega)\ne1\)。断言得证。

## 5　恢复共轭方程时必须补上一项

在外域正则处定义
\[
 L=-M+\frac{B\cdot M-im}{D}W,\qquad N=\nabla\bar F/\bar F .
\]
壁上 \(N+M\) 和 \(W\) 均为法向，\(B\cdot N=-im\)，故 \(L=N\)。只凭这一点不能对法向求导。记作用于列向量的 Jacobian 为 \(J\)，则在壁上
\[
 J_L-J_N=u W^{\mathsf T},\qquad
 u=\frac{J_LB+(J_B)^{\mathsf T}L}{D}.
\]
后式来自 \(J_N\) 对称且 \(B\cdot N\) 在外域为常数。对共轭 Helmholtz 方程取对数导数后的迹得到
\[
 \operatorname{div}L+L\cdot L+k^2-
 \frac{W\cdot[J_LB+(J_B)^{\mathsf T}L]}{D}=0 .
 \tag{3}
\]
此式在壁上成立。由
\(M=2X_0 f_\rho/f+b f_z/f+mY/y\)
及第 3 节坐标，左侧关于 \(y\) 有理且系数属于 \(K\)，零平方情形省略末项。第 4 节使式 (3) 的分子恒为零，故它在整个正则外域成立。并未令 \(L=N\) 在外域成立。

令 \(B_0=\bar b\times\omega,\ T=\nabla_{S^2}A/A\)。在 \(A(B_0\cdot d)\ne0\) 的锥上
\[
 \begin{aligned}
 M&=ik\omega+(T-\omega)/r+O(r^{-2}),\qquad D=-ikr B_0\cdot d+O(1),\\
 L&=-ik\omega+\frac1r
 \left[\omega-T+\frac{im-B_0\cdot T-ik\bar a\cdot\omega}{B_0\cdot d}(\omega-d)\right]+O(r^{-2}).
 \end{aligned}
\]
\(J_L B+(J_B)^{\mathsf T}L\) 的零次项相消，故式 (3) 的校正项为 \(O(r^{-2})\)。散度首项为 \(-2ik/r\)。比较 \(1/r\) 系数并解析延拓到全实球面得
\[
 (1-d\cdot\omega)\big[R_{\bar b} A+(ik\bar a\cdot\omega-im)A\big]
     =2A(\bar b\times\omega)\cdot d.
 \tag{4}
\]
在 \(\omega=d\) 处，左边沿任意球面曲线的一阶导数均为零。右边存在非零一阶导数，因为 \(A(d)\ne0,\ \bar b\not\parallel d\)。这就排除了横截分支。

## 6　核验及可复用范围

* 先有双壁的[纯旋转零权证明](../../experiments/danus/signed-runs/round25-rotation/3a0b00ebdc2e7029.md)，其中还有利用球冠最大值原理和共轭混合导数的独立推导。再到[双壁任意权](../../experiments/danus/signed-runs/round25-eigen/01df25841d4c2bac.md)。该稿[首审退回](../../experiments/danus/signed-runs/round25-eigen/original/verification.json)的原因是命题未自足列出物理假设，已补全重审。
* [单体与复平移定理](../../experiments/danus/signed-runs/round25-motion/6c77869bf7961e37.md)已获 [Danus 复审](../../experiments/danus/signed-runs/round25-motion/verification.json)。该稿自足给出薄柱体估计。
* [AngularWallCorrection](../../InverseScattering/AngularWallCorrection.lean) 和[两条公理检查](../../experiments/devcloud/20261212T181651Z-194047cc/lean-target-axioms.log)核验了给定切向等式及旋转导数约束后式 (3) 的迹修正，以及给定沿曲线恒等式后式 (4) 的前向一阶矛盾。坐标场、边界唯一性、代数超越性、收敛远场展开和散射论仍需人工复核。
