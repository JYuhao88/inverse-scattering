# 第五十轮　任意参考体的远区体积、下游约束和四次尺寸代价

[真实秩一与严格证书](round-forty-nine-coupling.md) · [时间反演与频率导数](round-three-pressure.md) · [相对谱支](round-thirty-two-spectrum.md) · [紧化体积](round-twenty-four-area.md)

## 1　从真实匹配直接得到的限制

固定三维非空、有界、连通的 \(C^\infty\) 域 \(I\)，外域 \(X=\mathbb R^3\setminus\bar I\) 连通。给定 \(k>0\) 与实单位向量 \(d\)，写
\[
 p(x)=e^{ikd\cdot x},\qquad U=p+s .
\]
这里 \(U\) 为 \(I\) 的真实声软总场，在 \(X\) 满足 Helmholtz 方程，在 \(\partial I\) 取零值，\(s\) 满足 Sommerfeld 出射条件。比较体 \(O\) 取相同的光滑性和连通性条件。称同测指两体在同一束 \(p\) 下的完整复散射远场相等。

令 \(G_O\) 为公共外域无界分支，\(K_O=\mathbb R^3\setminus\overline{G_O}\)。取 \(W\) 为 \(X\) 中 \(\{U\ne0\}\) 全部有界连通分量的并，定义
\[
 K=I\cup W\cup\bigcup_{O\ \text{同测}}K_O .
\]
包括每一同测体的内部，也包括它与参考体之间隐藏的公共外域。以下常数可依赖固定参考体与原点，与波数、方向及比较体无关。

|适用范围|同测必须满足的限制|
|---|---|
|任意形状和全部比较体的并集|对任意中心 \(y\) 和 \(L\ge1\)，\(\lvert K\cap B(y,L)\rvert\le C_I L\)。还有 \(K\subset B(0,C_I(1+k))\)，所以总欧氏体积 \(\le C_I(1+k)\)，内切球半径一致有界。|
|任意凸比较体|每个 \(x\in\bar O\) 满足 \(\operatorname{dist}(x,\mathbb R_+ d)\le C_I\)。|
|任意凸比较体|每个 \(x\in\bar O\) 还满足 \(\lvert x\rvert^4\le C_I(1+k)\)。|

这三条都允许参考体非凸、存在强陷获，允许两壁相交，也允许严格嵌套且夹层恰二重。第二、三条不要求凸比较体有统一正厚度、统一曲率界或统一容纳球。体积结论用普通空间度量，取并集不计重复，与按重数累加的[紧化面积和体积预算](round-twenty-four-area.md)互有侧重。

[时间反演](round-three-pressure.md)已给出二重匹配时两份独立的原子型入射，校正共轭场含一个光滑角密度。[两条相对谱支](round-thirty-two-spectrum.md)的频率交叉型为正，允许这样的入射。这里转而用真实行波模长恒一、出射球面上的切向衰减、腔内守恒和凸体远段上的解析延拓。由[全秩分解](round-forty-nine-coupling.md)，若候选几何违反一项对所有方向成立的必要条件，完整拼接的非零半正定解随之排除，可分离出严格证书。对指定 \(d\) 违反下游约束时，仅排除该方向。没有证明所有几何都违反上述条件，也没有给出适用于通用参考体的数值阈值。

### 送审记录

以下四项经 Danus 独立 AI 文本核验，均未由 Lean 内核验证。

|主题|事实与证明|核验|回执|
|---|---|---|---|
|联合线性增长|[12d29493436ebd7c](../../experiments/danus/signed-runs/round50-coupling/12d29493436ebd7c.md)|[48b81a0303284244](../../experiments/danus/signed-runs/round50-coupling/verification.json)|[receipt](../../experiments/danus/signed-runs/round50-coupling/receipt.json)|
|下游半射线及零曲线|[4af17454563c9cdd](../../experiments/danus/signed-runs/round50-coupling-ray/4af17454563c9cdd.md)|[d2fde6b5aa96a61b](../../experiments/danus/signed-runs/round50-coupling-ray/verification.json)|[receipt](../../experiments/danus/signed-runs/round50-coupling-ray/receipt.json)|
|凸比较体的三次代价|[33bd1c87953fac5a](../../experiments/danus/signed-runs/round50-coupling-cube/33bd1c87953fac5a.md)|[8f25ced917dbc933](../../experiments/danus/signed-runs/round50-coupling-cube/verification.json)|[receipt](../../experiments/danus/signed-runs/round50-coupling-cube/receipt.json)|
|凸比较体的四次加强|[18f1f72fecc5567d](../../experiments/danus/signed-runs/round50-coupling-four/18f1f72fecc5567d.md)|[eb22253519b5081c](../../experiments/danus/signed-runs/round50-coupling-four/verification.json)|[receipt](../../experiments/danus/signed-runs/round50-coupling-four/receipt.json)|

## 2　远球面上的真实出射估计

取 \(r=|x|,\ \omega=x/r,\ t=d\cdot\omega\)。\(A\) 是 \(e^{ikr}/r\) 的散射系数。用到的外部输入为[事实 c60379cf6e6bc180 第一步](../../experiments/danus/signed-runs/round24-budget/c60379cf6e6bc180.md)的固定壁指数界 \(\|q\|_2\le C e^{Ck}\)，\(q=\partial_\nu U\)，法向指向实体外部。由出射单层表示
\[
 s(x)=-\int_{\partial I}\frac{e^{ik|x-y|}}{4\pi|x-y|}q(y)\,dS_y
\]
立刻知 \(k\le1\) 时固定球外 \(|s|<1/2\)。下面取 \(k\ge1\)，在充分大的固定 \(R_0\) 之外有
\[
 \|s\|_{L^2(S_r)}\le C,\qquad
 \|E\|_{L^2(S_r)}\le C/r,\qquad |s(x)|\le Ck/r,\qquad
 E=\nabla s/k-i\omega s .                                      \tag{1}
\]
其中 \(S_r\) 用半径 \(r\) 的真实面积元。特别地，可以把固定外球取到足够远，使 \(s\) 与 \(\nabla s/k\) 在球上有统一 \(L^2\) 界。这里没有控制陷获区法导的多项式增长。

证明 (1)。Green 通量给光学恒等式 \(k\|A\|_2^2=4\pi\Im A(d)\)。交叉项为 \(\Im\int_{S_r}(\bar p\,\partial_rs-s\,\partial_r\bar p)=-4\pi\Im A(d)\)。把远场壁积分中的指数核截到 \(\ell-1\) 次，得 \(\ell\ge1\) 时球谐投影
\[
 \|A_\ell\|_2\le C e^{Ck}(Ck/\ell)^\ell.
\]
取 \(N=\lceil M k\rceil\)，\(M\) 充分大，球谐加法公式使高阶尾在一致范数中指数小，低阶点值至多 \((N+1)\|A\|_2/\sqrt{4\pi}\)，故光学恒等式给 \(\|A\|_2\le C\)。

径向展开为 \(rs=\sum_\ell w_\ell(kr)A_\ell(\omega)\)，其中 \(w_\ell(z)=i^{\ell+1}z h_\ell^{(1)}(z)\)。写 \(L_\ell=\ell(\ell+1)\)。径向方程使
\[
 \Im(\bar w_\ell w'_\ell)=1,\quad
 |w'_\ell|^2+(1-L_\ell/z^2)|w_\ell|^2 \ \text{单调增至 }2 .
\]
所以 \(z\ge 2(\ell+1)\) 时 \(|w_\ell|\le C\)，且 \(|w'_\ell-iw_\ell|^2\le L_\ell |w_\ell|^2/z^2\)。增大固定 \(R_0\)，此式覆盖 \(\ell\le N\)。对尾部用精确多项式
\[
 e^{-iz}w_\ell(z)=\sum_{j=0}^\ell
    \frac{i^j(\ell+j)!}{j!(\ell-j)!(2z)^j}.
\]
阶乘比 \((\ell+j)!/[j!(\ell-j)!]\le4^\ell(2\ell)^j\)，故 \(|w_\ell|\le C^\ell(1+\ell/z)^\ell\)，导数余量再乘 \(\ell/z\)。与远场高阶界相乘后得到 \(C e^{Ck}(Ck/\ell+C/r)^\ell\)，让 \(M,R_0\) 足够大即可求和。切向导数在 \(L^2\) 中引入因子 \(\sqrt{L_\ell}/r\)。由此得到 (1)。

## 3　从散射场中分离出真正可用的角向项

由 (1)，在 \(C_I(1+k)\) 外 \(|s|<1/2\)，故 \(W\) 在球内。由 Rellich 和唯一延拓，\(U=0\) 于 \(\partial G_O\cap X\)。每个 \(K_O\cap X\) 中的非零点都属于 \(W\)，否则其连通分量可以越过这张零壁。全部比较体的并集在 \(\bar I\cup W\) 之外至多增加固定实解析零集的一部分，体积为零。由 \(K_O\) 开也得到同一远球限制，必要时增大常数。

令 \(B=\Im(\bar p s)=\Im(\bar p U)\)，\(J=\Im(\bar U\nabla U)/k\)。对远离 \(\bar I\) 的测试有
\[
 \int_W J\cdot\nabla\phi=0,\qquad \int_W \nabla B\cdot V=-\int_W B\operatorname{div}V .
\]
因为 \(U\) 在 \(X\cap\partial W\) 连续消失，逐实分量作正负值截断，可得局部 \(H^1\) 零延拓。第一式用 \(\phi U\) 测弱方程。\(W\) 有界，测试可在更远处截断。

关键重排是
\[
 J=d+\Im(\bar s\nabla s)/k+2\Im(\bar p\nabla s)/k-\nabla B/k .       \tag{2}
\]
最后一项分部没有壁项。这样两个其余散射项都由 \(\nabla s\) 的角向部分获益。以下选 \(\phi\) 使 \(h=d\cdot\nabla\phi\ge0\)，由 (2) 控制 \(\int_W h\)。平方比估计在分母为零处均理解为乘开后的支配不等式。只需看 \(4R_0\le R\le C_I(1+k)\)。

### 3.1　极区单位厚度径段

在 \(\{R\le r\le R+1,\ |t|\ge1/2\}\) 中 \(W\) 的体积至多为常数。取
\[
 \phi=\chi(r-R)f(t),\qquad h=\chi' t f+\chi(1-t^2)f'/r .
\]
平滑非减 \(\chi\) 在 \(-1\) 以下为零，\(2\) 以上为一，\([0,1]\) 上导数有正下界。平滑非减奇函数 \(f\) 在 \(|t|\le1/4\) 为零，\(|t|\ge1/2\) 等于 \(\operatorname{sign}t\)。目标区上 \(h\ge c>0\)。过渡段 \(|\nabla\phi|^2/h+|\Delta\phi|^2/h\le C\)，其后两项分别 \(\le C/r,\ C/r^3\)。这是因为
\[
 \Delta\phi=(\chi''+2\chi'/r)f+\chi[(1-t^2)f''-2t f']/r^2 ,
\]
且非负光滑导数满足 \(|\chi''|^2\le C\chi'\)、\(|f''|^2\le C f'\)，角向过渡远离两极。

在 (2) 中，散射二次项在过渡段由 (1) 直接控制，其后只剩角向的 \(E\)，积分至多 \(C\int_R^\infty r^{-2}dr\)。线性梯度项和分部后的 \(B\) 项用上述平方比与 Young 不等式，均至多为任意小倍数的 \(\int_W h\) 加常数。吸收得证。

### 3.2　赤道区薄角带

给定任意 \(|a|\le1/2\)，在 \(\{R\le r\le2R,\ |t-a|\le1/R\}\) 中 \(W\) 的体积也至多为常数。此时取
\[
 \phi=\chi(r/R)f(t),\quad f(0)=0,\quad f'(t)=(1-t^2)g(t),
 \quad g(t)=\frac{R}{1+R^2(t-a)^2}.
\]
\(\chi\) 在 \(1/2\) 以下为零，\(1\) 以上为一，平滑非减。令 \(b=\partial_r\phi=\chi' f/R\)，则 \(h=bt+\chi(1-t^2)f'/r\) 非负且在目标带有正下界。由 \(|f|\le C,\ |f/t|\le CR,\ g\le R,\ |g'|\le CRg\) 得
\[
 |\nabla\phi|\le CR/r,\qquad |\nabla\phi|^2/h\le CR/r,\qquad
                     |\Delta\phi|^2/h\le CR^3/r^3 .               \tag{3}
\]
具体地，径向的 \(b,\partial_r b+2b/r\) 平方除以 \(bt\) 分别至多 \(C|f/t|/R,\ C|f/t|/R^3\)，仅支于 \(R/2\le r\le R\)。球面上 \(|\nabla_{S^2} f|^2/[(1-t^2)f']=f'\)，而 \(|\Delta_{S^2} f|^2/[(1-t^2)f']\le CR^2g\)。

散射二次项的径向部分至多 \(C\int_{R/2}^R dr/R\)，含 \(E\) 部分至多 \(C\int_{R/2}^{\infty}R\,dr/r^2\)。线性 \(E\) 项经 (3) 和 Young 不等式后只需积分 \(CR/r^3\)。分部后的 \(B\) 项用
\[
 k^{-2}\int_{r\ge R/2}|s|^2|\Delta\phi|^2/h\le CR/k^2\le C .
\]
剩下的 \(2b\Re(\bar p s)\) 在 \(t\ge1/2\) 直接用 \(b^2/h\le C/R\) 控制。另一部分取平滑截断 \(\alpha(t)\)，在 \(t\le1/2\) 为一，\(t\ge3/4\) 为零。用
\[
 \partial_r B/k=(1-t)\Re(\bar p s)+\Im(\bar p\,\omega\cdot E)
\]
把它换成 \(E\) 项和对 \(\alpha b\omega/(1-t)\) 的分部。散度为 \(\alpha(\partial_r b+2b/r)/(1-t)\)，平方除以 \(h\) 至多 \(C/R^2\)，仅在径向过渡段。这就封闭了估计。不能在 \(t\to1\) 时直接除以 \(1-t\)。

### 3.3　回到任意中心

一个二进径壳用 \(O(R)\) 个极区单位径段和 \(O(R)\) 个赤道角带覆盖，几何求和即给以原点为心的结论。若 \(|y|\le4L\)，扩大成同心球即可。否则在 \(B(y,L)\) 中径向范围长至多 \(2L\)，角变量 \(t\) 的范围长至多 \(CL/|y|\)，且至多涉及相邻两个二进径壳，所以两类测试各需 \(O(L)\) 个。固定中心区域体积有界。

内切球用自身半径代入即得。凸比较体若直径为 \(D\ge1\)，投影到直径垂面后，关于该直径投影点收缩一半，所得投影的每条纤维长至少 \(D/2\)，故投影面积至多 \(8|O|/D\le C\)。此步单独不能排除很宽很薄的片体。

## 4　长零曲线必须顺着入射方向

取 \(|x_0|\le B\)，实单位向量 \(e\)。若真实 \(U\) 有零曲线
\[
 x(t)=x_0+t e+a(t),\qquad R/4\le t\le3R/4,\qquad
 a\perp e,\quad \sup|a|+R\sup|a'|+R\int|a''|\,dt\le B,
\]
其中 \(a\) 为 \(C^2\)，则 \(R|e-d|\le C_{I,B}\)。这一曲线版不要求给定比较体。

只证 \(k\ge1\) 且 \(R\) 充分大。选择 (1) 中一个固定大球面 \(S\)，用其 Cauchy 数据在球外表示 \(s\)。记 \(\xi=|e-d|\)，对 \(y\in S\) 写
\[
 r_y=|x(t)-y|,\quad \omega_y=(x(t)-y)/r_y,\qquad
 \Phi_y=r_y-d\cdot x(t).
\]
\(s\bar p\) 的各积分项组成 \(A_y(t)e^{ik\Phi_y(t)}\)。振幅除固定因子及符号外分别为 \(\partial_\nu s(y)/r_y\) 与 \(s(y)(ik-1/r_y)\omega_y\cdot\nu_y/r_y\)。其上确界加导数绝对值的积分至多 \(C(k|s(y)|+|\nabla s(y)|)/R\)。

由于 \(\omega_y=e+O(1/R)\)，且 \(a',a''\perp e\)，
\[
 \Phi'_y=\xi^2/2+O(R^{-2}+\xi/R),\quad
 \Phi''_y=\frac{|(1-\omega_y\omega_y^{\mathsf T})(e+a')|^2}{r_y}
                 +(\omega_y-d)\cdot a'',\quad
 \int|\Phi''_y|\le C(R^{-2}+\xi/R).
\]
若 \(R\xi\) 大于一个充分大常数，则 \(\Phi'_y\ge\xi^2/4\)。沿 \(t\) 分部一次，连同端点贡献，再用 (1) 在 \(S\) 上积分，得到
\[
 R/2=\left|\int s(x(t))\bar p(x(t))\,dt\right|
                \le C/(R\xi^2).
\]
左边来自零曲线上的 \(s\bar p=-1\)。于是无论哪一种情形都有 \(R\xi\le C\)。

### 4.1　从凸体中选出这条曲线

固定 \(b\) 使 \(\bar I\subset B(0,b/2)\)。每个同测凸体 \(O\) 都遇到 \(B(0,b)\)。否则两闭体由一个平面严格分开，在分隔开板上两散射场一致。将 \(I\) 的散射场放在含 \(O\) 的一侧，将 \(O\) 的放在含 \(I\) 的一侧，可拼成全空间出射解，只能为零，违反真实零壁条件。

取种子 \(x_0\in O\cap B(0,b)\)。在 \(x\in\partial O,\ |x|>2b\) 处，凸性给 \(\nu\cdot(x-x_0)>0\)，故 \(\nu\ne-x/|x|\)。沿 \(\nu+x/|x|\) 的开射线严格离开支撑面且径向距离增加，无阻碍地到达无穷。于是每个这种点都是真实 \(U\) 的零点。

任取 \(X\in\bar O\)，置 \(R=|X-x_0|\) 和 \(e=(X-x_0)/R\)，考虑 \(R\) 大的情形。截断凸体
\[
 C=\bar O\cap\overline{B(x_0,2R)}
\]
包含长 \(R\) 的这根弦，体积至多 \(C_I R\)。如第 3.3 节，投影到 \(e^\perp\) 的面积至多为常数。投影平面中取直径，两侧极点与直径组成的三角形总面积是直径乘垂直宽度的一半，故存在某个 \(v\perp e\) 的单位方向宽度一致有界。

在 \(x_0+\operatorname{span}\{v,e\}\) 中取沿 \(v\) 向上的边图 \(x_0+t e+g(t)v\)。在 \(0\le t\le R\) 上 \(g\) 凹且 \(0\le g\le C\)。中间半段远离截断球面，图上点为真实 \(\partial O\) 的点。此时 \(x_0+t e\) 在 \(O\) 内部，故上图法向与 \(v\) 内积严格为正，图光滑。凹性给中间半段 \(\sup|g'|\le4C/R,\ \int|g''|\le8C/R\)。由上节结论 \(R|e-d|\le C_I\)，故 \(|X-Rd|\le b+C_I\)。这证明了统一下游半射线约束。

## 5　轴向逃逸还需付出三次波数代价

沿第 4.1 节的长弦，用 \(t=e\cdot(x-x_0)\) 表示轴高。取凸截段
\[
 D=\bar O\cap\{R/3\le t\le3R/4\},\qquad
 V=e^{-ikt}U,\quad n=1+k/R .
\]
由下游约束及 \(|e-d|\le C/R\)，截段内所有 \(x=x_0+t e+a\) 的横坐标 \(a\perp e\) 均一致有界。后文 \(\|\cdot\|_D\) 用归一体积 \(dx/|D|\)，允许 \(|D|\) 任意小。

### 5.1　横截面流守恒

对几乎处处的 \(t\ge R/3\)，考虑 \(O\) 在此高度以后的整个帽。那里远离 \(\bar I\)，所有侧壁都是 \(U\) 的零壁。散度定理给横截面上的总流 \(\int J\cdot e=0\)。在整个截段积分并使用 \(kJ\cdot e=k|V|^2+\Im(\bar V\partial_e V)\)，故
\[
                       k\|V\|_D\le\|\partial_e V\|_D .             \tag{4}
\]
这一步使用真实的封闭末端，仅知道一条长零曲线不足以推出它。

### 5.2　复增长上界与不能消失的 Laurent 常数项

对任意 \(x,z\in D\)，函数
\[
 h\longmapsto V((1-h)x+h z)
\]
在某个固定小圆盘 \(|h|\le\rho<1/4\) 内全纯，模至多 \(e^{Cn}\)。确实，复化的 \(x_h=x_0+t_h e+a_h\) 满足 \(\Re t_h\ge R/4,\ |t_h|\le CR,\ |a_h|\le C\)。对固定球面 \(y\in S\)，用双线性平方展开根号得到
\[
 r_y(x_h)=t_h+e\cdot(x_0-y)+O(1/R).
\]
解调后的指数增长至多 \(e^{Ck/R}\)，由 (1) 可把振幅积分控制为 \(Ck/R\)。平面波解调后的相位为 \(d\cdot x_0+(d\cdot e-1)t_h+(d-e)\cdot a_h\)，虚部也是 \(O(1/R)\)。

相反地，
\[
                             \|V\|_D\ge e^{-Cn}.                   \tag{5}
\]
先在中心弦上令 \(\tau=R/t\)，则对 \(3/2\le\tau\le2\)
\[
 F(\tau)=V(x_0+(R/\tau)e)=H(\tau)+e^{ik d\cdot x_0}e^{-i\beta/\tau},
 \qquad \beta=kR(1-d\cdot e)\le Ck/R .
\]
给定足够大的常数 \(A\)，当 \(R\) 充分大，散射项 \(H\) 在 \(|\tau|\le A\) 全纯且 \(H(0)=0\)。因为 \(r_y-R/\tau\) 全纯，等于 \(e\cdot(x_0-y)+O_A(1/R)\)，逆距离还带因子 \(\tau\)。所以 \(F\) 在 \(1/A\le|\tau|\le A\) 内模至多 \(e^{C_A n}\)，Laurent 常数项的模恰为一。若 \(e\ne d\)，入射项在零处有本性奇点，不能把整个函数直接代入零点。

保留 Laurent 幂 \(-M,\ldots,M\) 得 \(F_M\)。单位圆上 \(\sup|F_M|\ge1\)，实区间上的误差至多 \(C e^{C_A n}(2/A)^M\)。把多项式 \(\tau^M F_M\) 在区间上等距 \(2M+1\) 点插值，分母模为 \((4M)^{-2M}j!(2M-j)!\)，单位圆上分子模至多 \(3^{2M}\)。故有绝对常数 \(L_0\) 使单位圆上确界至多 \(L_0^M\sup_{[3/2,2]}|F_M|\)。先取 \(A>4L_0\)，再取 \(M=\lceil C' n\rceil\) 充分大，得到弦上一点 \(z\in D\) 满足 \(|V(z)|\ge e^{-Cn}\)。沿从 \(z\) 指向任意 \(x\in D\) 的仿射段使用前述复圆盘界及 Cauchy 估计，在缩比 \(e^{-C''n}\) 的整个同心收缩体上仍保留一半下界。由凸性它包含于 \(D\)，相对体积为缩比的立方，给出 (5)。

### 5.3　两次收缩恢复轴向导数

取弦端 \(z_1=x_0+(R/3)e,\ z_2=x_0+(3R/4)e\)，看 \(L^2(D)\) 值函数
\[
 g_j(h)(x)=V((1-h)x+h z_j).
\]
在 \(0\le h\le\rho/2\) 由凸性与仿射 Jacobian 得 \(\|g_j(h)\|_D\le(1-h)^{-3/2}\|V\|_D\)。零点的 \(N\) 次 Taylor 截断误差至多 \(2e^{Cn}2^{-N}\)，取 \(N=\lceil C''' n\rceil\)，由 (5) 可使误差不超过 \(\|V\|_D\)。一元 Markov 多项式不等式逐单位泛函应用，再取旋转后的实部，得到
\[
 \|(z_j-x)\cdot\nabla V\|_D=\|g'_j(0)\|_D\le C N^2\|V\|_D .
\]
这里截断精确保留零点一阶导数。两式相减并用 (4)，即
\[
                     kR\le C(1+k/R)^2 .
\]
当 \(k\ge1,\ R\) 充分大，必有 \(k/R\ge1\)，从而 \(R^3\le Ck\)。有界种子和小半径情况全部并入常数。

## 6　删去薄边层，改进至四次代价

上节在单侧收缩的端点用了 Markov 不等式。下一步把测试限制在保留绝大部分质量的内体，让收缩参数向负侧走 \(c/k\) 的距离。这一步不要求真实截面有统一内切半径。

### 6.1　使整个截段零边值的权

沿用 \(D,V,n,t\)，令
\[
 u=\frac{2t-R/3-3R/4}{3R/4-R/3},\qquad
 m=\lceil n\rceil,\qquad w=(1-u^2)^m,\qquad Z=wV.
\]
于是 \(|u|\le1\)。因 \(u\) 在复仿射段的固定圆盘上一致有界，\(Z\) 的复增长仍至多为 \(e^{Cn}\)。Laurent 论证给出的弦点在 \(R/2\le t\le2R/3\)，那里 \(|u|\) 与一有固定间隔，权损失至多指数级。再次用 Cauchy 和收缩体得到 \(\|Z\|_D\ge e^{-C_1n}\)。

由三次界，\(R\to\infty\) 时 \(n\to\infty\)。取固定小 \(\delta>0\)，在端部 \(|u|>1-\delta\) 有
\[
 |w|\le(2\delta)^m,\qquad |w'|\le C(m/R)(2\delta)^{m-1},\quad w'=\partial_t w .
\]
用 \(V\) 的上界及 \(Z\) 的下界，先取足够小的 \(\delta\)，再取 \(R\) 足够大，就有端部范数 \(\|\mathbf1_{\rm end}Z\|_D\le \epsilon_0\|Z\|_D\)，\(\epsilon_0>0\) 可预设得很小。其余部分 \(|w'|\le C(m/R)w\)，故 \(\|w'U\|_D\le C(n/R)\|Z\|_D\)。

\(wU\) 在截段整个边界上消失，用 \(w^2\bar U\) 测试 Helmholtz 方程给出
\[
 \|\nabla(wU)\|_D^2=k^2\|Z\|_D^2+\|w'U\|_D^2.
\]
因为 \(n/R=o(k)\)，可得 \(\|\nabla Z\|_D\le 3k\|Z\|_D\)。逐截面流守恒还给出精确等式
\[
 k\|Z\|_D^2=-\frac1{|D|}\Im\int_D\bar Z\,\partial_e Z .             \tag{6}
\]

### 6.2　去掉每一截面外缘的相对薄层

取 \(\epsilon=c/k\)，每个垂直于 \(e\) 的截面关于中心 \(a=x_0+t e\) 收缩 \(1-\epsilon\)。沿该截面每个极角，径向区间为 \(0\le r\le b\)，只需 \(b\le C\)。由 \(Z(b)=0\) 和 Cauchy–Schwarz，当 \(\epsilon<1/2\) 时
\[
 \int_{(1-\epsilon)b}^{b}|Z|^2r\,dr
 \le 2(\epsilon b)^2\int_{(1-\epsilon)b}^{b}|\partial_r Z|^2r\,dr.
\]
对极角和 \(t\) 积分，故薄层范数至多 \(C\epsilon\|\nabla Z\|_D\)。把端部也删去，记所余为 \(E\)。取 \(\epsilon_0,c\) 足够小，则 \(\|\mathbf1_{D\setminus E}Z\|_D\le\|Z\|_D/6\)。式 (6) 和梯度上界给
\[
                   \|\mathbf1_E\partial_e Z\|_D\ge(k/2)\|Z\|_D .     \tag{7}
\]

### 6.3　给收缩增加一点反向余量

任取弦端 \(z_j\)，对 \(x\in E\) 写 \(x=(1-\epsilon)y+\epsilon a\)，\(y\) 与 \(a\) 同高且在 \(D\) 内。对 \(0\le s\le c_1\epsilon\)，
\[
 (1+s)x-s z_j=(1+s)(1-\epsilon)y+
 [\epsilon-s(1-\epsilon)]
 \left[a+\frac{s(a-z_j)}{\epsilon-s(1-\epsilon)}\right].
\]
两系数非负且和为一，中心 \(a\) 满足 \(|u(a)|\le1-\delta\)。固定足够小的 \(c_1\) 后，方括号里的点仍在中央弦上。因此
\[
 h\longmapsto \mathbf1_E(x)\, Z((1-h)x+h z_j)
\]
的 \(L^2(D)\) 范数在 \([-c_1\epsilon,\rho/2]\) 均不超过 \(C\|Z\|_D\)。如前截成 \(N=\lceil C_2n\rceil\) 次 Taylor 多项式，误差至多 \(\|Z\|_D\)。现在零点在实区间内部，应用一元 Bernstein 不等式
\[
 |P'(0)|\le N\sup_{[\alpha,\beta]}|P|/\sqrt{-\alpha\beta},
 \qquad\alpha<0<\beta
\]
得到 \(\|\mathbf1_E(z_j-x)\cdot\nabla Z\|_D\le CN\epsilon^{-1/2}\|Z\|_D\)。取两端之差并代入 (7)，
\[
 kR\le C(1+k/R)\sqrt{k}.
\]
三次界已给大 \(R\) 时 \(k/R\ge1\)，所以 \(R^4\le C k\)。证明中没有用任何横截面宽度的正下界。

## 7　反向检验及余下问题

* 线性体积增长依赖远场单向平面波及其出射修正。一般 Herglotz 叠加的入射流不恒为 \(d\)，Laurent 常数项也未必出现。因而已有站波、球谐或振荡叠加反例不验证这一套必要条件。
* 单次匹配不限制参考体的近壁总场为多项式量级。本稿只把估计移到可以选得足够远的固定球面，保留了参考体陷获的可能。
* 远端凸截段整体只允许单侧收缩。删除薄边层后得到的内部 Bernstein 估计仍损失 \(\sqrt{k}\)。要用同一路线得到与频率无关的半径，需在固定相对厚度的内体上保留足够流量，现有梯度估计并未证明这一点。
* 这些限制以固定参考体为前提，不能把未知的一对障碍物随意放大，再把同一个 \(C_I\) 用在放大后的实验。尤其对有限距离、单个频率的严格嵌套二重候选，仍无普遍矛盾。
