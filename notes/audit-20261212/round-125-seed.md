# 第 125 轮　单束横向投影排除全部有界实相室

[第 124 轮整壁包围](round-124-seed.md) · [第 123 轮单室构造](round-123-seed.md) · [第 120 轮失紧二择一](round-120-stability.md) · [第 28 轮配平核](round-twenty-eight-balanced.md) · [局部比较](round-twenty-eight-screen.md)

## 1　对固定物理场的结论

设 \(D\subset\mathbb R^3\) 是原题光滑有界声软实体，内外连通。取**一束**实方向单位行波，\(U=e^{ikd\cdot x}+s,\ |d|=1\)，\(s\) 出射。容量取牛顿核 \(1/|x|\)，球容量为半径。

**定理。** 若
\[
                    k\operatorname{cap}(\bar D)\le9/50 ,             \tag{1}
\]
则对每一单位复数 \(\xi\)，外域中 \(\{\Re(\xi U)\ne0\}\) 的每一连通分支无界。无需直径、曲率、星形或室边界假设。§5 给出允许左端任意大的局部条件。

这排除了[第 123 轮 §1](round-123-seed.md)的整壁正室，也排除了离壁和仅触及部分壁的有界实相室。对[第 120 轮 §1](round-120-stability.md)的固定 \(D\)、容器 \(K\) 和比较体列 \(C_j\)，仍要求 \(\lambda_2(K\setminus\bar D)>k^2\)。普通复远幅在 \(L^2\) 收敛到 \(D\) 的远幅，必有整列零延拓总场在局部强 \(H^1\) 收敛，且每个 \(\eta>0\) 都有
\[
            \operatorname{cap}(\bar C_j\cap\{|U|\ge\eta\})\to0 .
\]
确因该轮的第二种情形需要一个完整有界实相室。仅论精确同测唯一性，已有第 28 轮 \(27/50\) 的较大阈值。那一证明依赖**复**零壁，不能直接排除单一实相的室。

## 2　从零迹投影到室内

以下取 \(k=1\)。记 \(R=\pi/2,\ \xi=e^{i\theta}\)，
\(p(x)=\cos(d\cdot x+\theta)\)。假设 \(B\) 是有界实相室。总场在实体内补零，故在 \(\partial B\) 有 \(|p|\le|s|\)。先只假定某个有限紧支正测度 \(\sigma\) 满足
\[
             |p(x)|\le\int |x-y|^{-1}d\sigma(y)
                               \qquad(x\in\partial B).              \tag{2}
\]
例如 \(\mu=|\partial_\nu U|dS/(4\pi)\) 就可取，由出射单层表示得到，\(\nu\) 从 \(D\) 指向外域。

取任意单位 \(e\perp d\)，令 \(\Pi_e\) 为向 \(e^\perp\) 的正交投影。每个 \(x\in B\) 沿直线 \(x+\mathbb R e\) 都可到达一点 \(x'\in\partial B\)。沿线 \(p\) 不变，且 \(|x'-y|\ge|\Pi_e(x-y)|\)。因此
\[
                 |p(x)|\le \int\frac{d\sigma(y)}
                                {|\Pi_e(x-y)|}\qquad(x\in B).       \tag{3}
\]
这一步需要行波的横向不变性。没有把单相零迹当作复零迹，也没有声称原三维牛顿势在室内仍压住 \(|p|\)。

令 \(x_0\) 是 \(|\Re(\xi U)|\) 在 \(\bar B\) 上的最大点，\(f\) 是该函数在 \(B\) 归一到最大值一后在室外补零。则 \((\Delta+1)f\ge0\) 分布成立。用在正小水平以下为零的凸截断，室内正解经截断补零，误差随截断水平趋零，详见[第 28 轮局部比较 §2](round-twenty-eight-screen.md)。光滑化后对球均值 \(m_f(r)\) 应用 \((r m_f)''+r m_f\ge0\)，半波长内正弦核非负。令光滑化尺度趋零，有
\[
     \mathbb P\{X\in B\}\ge\mathbb E f(X)\ge\sin(R)/R=1/R,
               \qquad X=x_0+R\omega,\quad\omega\text{ 在 }S^2\text{ 均匀}.
\]
因为 \(d\cdot\omega\) 在 \([-1,1]\) 均匀，\(2R=\pi\)，所以 \(|p(X)|\) 与 \(\sin T\) 同分布，\(T\) 在 \([0,R]\) 均匀。取 \(\alpha=3/20,\ u=(1-\alpha)/R>1/2\)。在 \(\{X\in B,\ |p(X)|\ge\sin\alpha\}\) 中可取概率恰为 \(u\) 的可测子集 \(A\)。在这一质量下把 \(\sin T\) 从 \(T=\alpha\) 起依次选取给出积分下界
\[
           \mathbb E[1_A |p(X)|]\ge(\cos\alpha-\cos 1)/R.            \tag{4}
\]

## 3　投影球面上的截断势

对任意固定 \(y,e\) 写 \(Y=\Pi_e(y-x_0),\ \rho=|Y|,\ M=\max(R,\rho)\)。全投影球面积分满足
\[
 \mathbb E\,|\Pi_e(X-y)|^{-1}
   =\begin{cases}
        \pi/(2R),&\rho\le R,\\
        \arcsin(R/\rho)/R,&\rho>R
     \end{cases}
   \le \pi/(2M).
\]
事实上 \(R\Pi_e\omega\) 在半径 \(R\) 的圆盘内有密度 \(1/(2\pi R\sqrt{R^2-|x|^2})\)。从 \(Y\) 作平面极坐标，距离核消掉径向 Jacobian。合并一对反向射线后，任何过盘的弦对根号倒数的线积分恰为 \(\pi\)。无向直线的命中角长在两种情况下分别为 \(\pi,2\arcsin(R/\rho)\)。末个上界用反正弦函数的凸性。

还可扣除未用的 \(A^c\)。令 \(t=\omega\cdot Y/\rho\)，\(\rho=0\) 时任取固定单位方向与 \(\omega\) 点乘。则
\[
  |\Pi_e(X-y)|^{-1}\ge |R\omega-Y|^{-1}
            =(R^2+\rho^2-2R\rho t)^{-1/2}.
\]
右边关于 \(t\) 不减，故在质量 \(1-u\) 上积分最小取 \(t\le1-2u\)。此段 \(t\le0\)，于是
\[
 \mathbb E[1_{A^c}|\Pi_e(X-y)|^{-1}]
      \ge \frac1{2M}\int_{-1}^{1-2u}\frac{dt}{\sqrt{2-2t}}
      =\frac{1-\sqrt u}{M}.
\]
在 (3) 取 \(A\) 上积分，用 Tonelli 及 (4)，得到同一 \(x_0\) 对**每个**横向 \(e\) 都满足
\[
 \boxed{\quad R\int\frac{d\sigma(y)}{\max(R,|\Pi_e(x_0-y)|)}
       \ge b_*:=\frac{\cos(3/20)-\cos1}{\pi/2-1+\sqrt{17/(10\pi)}}
       >\frac{343}{1000}.\quad}                                    \tag{5}
\]
最后一步用 \(3.14159<\pi<3.14160,\ \cos(3/20)\ge0.98875,\ \cos1<0.54031\)，分母小于 \(1.307\)。尤其真实壁质量 \(S=\mu(\partial D)\) 必严格大于 \(0.343\)。恢复物理单位时 \(R=\pi/(2k)\)，(5) 左边用物理坐标和物理 \(\mu\) 写成 \(kR\int d\mu(y)/\max(R,|\Pi_e(x_0-y)|)\)，故 \(kS>0.343\)。

## 4　转回单方容量

取 \(L=1,\ m=(1/\sqrt2)/\sin(1/\sqrt2),\ a=2m-1\)。记 \(c=\operatorname{cap}(\bar D)\)。[第 28 轮配平核 §§2–4](round-twenty-eight-balanced.md)的 (6) 是对单个物理场的估计。在该式之前，第二件实体只用来给 \(S\) 下界。此处改用 (5)，并把配平核角参数取为 \(1/\sqrt2\)。核仍非负且有相同的配平恒等式。

为明确常数，在那一式只保留球壳上的损失。若 \(t\) 为同一归一化壁质量独立抽取两点的距离，
\(Z=\sqrt{1/2+|\sin 2|/4}\)，则
\[
      1/c\le \mathbb E\left[\frac{2m}{\max(t,1)}+\frac aS
                        -\frac{m(1-Z)}{S+t+1}\right].
\]
括号在 \(t\le1\) 递增，\(t>1\) 递减，对 \(S\) 递减。用 \(1<m<1.089,\ Z<0.854\)（正弦交错级数即得），有
\[
 \frac1c < 2.178+\frac{1.178}{0.343}
                 -\frac{0.146}{2.343}<\frac{50}{9}.
\]
这与 (1) 矛盾。恢复尺度时 \(c\) 乘 \(k\)，得到定理。

## 5　任意总容量的几何检验

仍用 \(k=1\)。设 \(V=N*\sigma\ge1\) 于 \(\partial D,\ N(x)=1/|x|\)，这里 \(\sigma\) 可取任意有限紧支正测度。定义
\[
  J=\sup_x\int\frac{d\sigma(y)}{\max(1,|x-y|)},\qquad
  J^\perp=\sup_x\inf_{|e|=1,\ e\perp d}
            \int\frac{d\sigma(y)}{\max(R,|\Pi_e(x-y)|)} .
\]
若
\[
             2m J<1,\qquad
           \frac{a R J^\perp}{1-2m J}<b_* ,                          \tag{6}
\]
则同样排除一切有界实相室。确由[第 28 轮局部比较 §1](round-twenty-eight-screen.md)，\(P=N*\mu\) 的单位球面均值上确界 \(B_0\) 满足
\(P\le(a+2mB_0)V,\ B_0\le(a+2mB_0)J\)。所以在任何候选室的零边界，(2) 成立，测度取 \(a\sigma/(1-2mJ)\) 即可。与 (5) 比较即证。量词次序允许各个最大点选不同投影。

**全入射方向的例子。** 取半长 \(T\to\infty\)、横向半径 \(\epsilon=T^{-16}\) 的旋转椭球。取轴上 \([-T-1,T+1]\) 的线测度，线密度为 \(1/(2\operatorname{arsinh}(1/\epsilon))\)。距轴至多 \(\epsilon\) 且轴坐标在 \([-T,T]\) 的点，都可只积分以其垂足为中点、长度为二的轴段得到 \(V\ge1\)。对任意 \(d\) 选 \(e\) 同时垂直于 \(d\) 和长轴，投影保留轴向距离。沿轴平移时截断核的积分在中点最大，故
\[
       J^\perp\le J=
       \frac{1+\log(T+1)}{\operatorname{arsinh}(1/\epsilon)}
                         \longrightarrow\frac1{16}.
\]
因此 (6) 对充分大 \(T\) 成立。椭球容量却趋于无穷。取其中半径 \(\epsilon/2\)、轴长 \(T\) 的同心圆柱上的均匀体概率测度。纵距超过 \(\epsilon\) 的部分用纵距倒数积分，势为 \(O(T^{-1}\log(T/\epsilon))\)。纵距在 \(\epsilon\) 以内时对圆柱内的观察点，积分在半径 \(2\epsilon\) 的球内，势为 \(O(T^{-1})\)。概率能量趋零，容量因而趋于无穷。对任意固定频率也可按 \(1/k\) 缩放同一族。

本稿只排除通过 (1) 或 (6) 等检验的情形。没有得到任意中频实体的全壁正室存在或不可能性，也没有构造不同实体的单束精确同测。
