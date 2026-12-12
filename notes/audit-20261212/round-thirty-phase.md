# 第三十轮 · 两壁复法导的谱恒等式与单束入射的质量门槛

**适用范围。** 设 \(I\Subset O\) 为非空、有界、连通的光滑实体，外域各自连通，\(\Omega=O\setminus\bar I\)。对 \(k>0\) 固定一束真实单位平面波 \(p=e^{ikd\cdot x}\)，两总场解 Helmholtz 方程，各自墙上 Dirichlet 零迹，散射修正满足 Sommerfeld 条件。若完整复远场相同，记 \(U\) 为内体的物理总场，\(M_k=\int_\Omega|U|^2\)，两壁法导分别为 \(q_{I,k},q_{O,k}\)，法向 \(\nu\) 都由实体指向外部。写
\[
 P_k=\int_{\partial O} x\cdot\nu\,|q_{O,k}|^2\,dS
       -\int_{\partial I}x\cdot\nu\,|q_{I,k}|^2\,dS .
\]
这个差与原点无关。下文的 \(M_k\) 是**内体总场在夹层上的平方积分**，没有减去入射，也没有除以体积。它一般不同于散射修正的平方积分或壁法导的总变差。

**单频结论。** 任取 \(z\in I\)，写 \(r=|x-z|\)，用 \(h\) 解
\[
 \operatorname{div}(r^{-2}\nabla h)=0,\qquad h|_{\partial I}=0,\quad h|_{\partial O}=1,
 \qquad V_h=\int_\Omega r^{-2}|\partial_r h|\,dx .
\]
每个匹配都必须满足
\[
 \boxed{\quad P_k=2k^2 M_k>
   \max\left\{\frac{32\pi^2}{k^2\int_\Omega r^{-2}dx},\
               \frac{16\pi^2}{kV_h}\right\} .\quad} \tag{1}
\]
上述两项不要求星形。若两个实体都关于 \(z\) 星形，则 \(V_h=4\pi\)，故不论大小和特征值重数，都有 \(P_k>4\pi/k\)、\(M_k>2\pi/k^3\)。只需计算一方物理场在夹层的质量，或分别算出两体物理法导，任一门槛失守即可排除该候选。

[上一轮的移心模估计](round-twenty-nine-defect.md)对已知零迹夹层的任意独立两实相都有较大部分自动成立。[上一轮的截面法](round-twenty-nine-slice.md)利用了入射在横截面上相位恒定。这一轮把内点的复值和两壁实际法导联系起来，保留整个特征空间。入射原子的作用是**每个内点的正单层势模都必须等于一**。对一般 Herglotz 入射不能作此替换，见末节。

## 1　完整夹层谱对应两组带符号的频率

[Danus 事实 4c3e4b461e67086b](../../experiments/danus/signed-runs/round30-phase/4c3e4b461e67086b.md) · [独立核验 22d906ee85a8a1a2](../../experiments/danus/signed-runs/round30-phase/verification.json)

取夹层实 Dirichlet 本征函数的完整 \(L^2\) 正交归一基 \(w_j\)，本征值 \(k_j^2\) 按重数计。每个 \(k_j\) 是本征值的正平方根。指数 \(e^{ik_j\psi}\) 中 \(i\) 是虚数单位，\(ik_j\) 是对实频率振荡相位取导时出现的因子。正参数 \(\tau\) 到第三节才引入。一次固定下列探针之一。

| 探针 | \(\psi\) | \(b\) | 射线或直线的参数 |
| --- | --- | --- | --- |
| 内点 \(z\in I\) | \(r=\lvert x-z\rvert\) | \(1/r\) | 从 \(z\) 向外，按普通球面积 |
| 单位观测方向 \(\omega\) | \(-\omega\cdot x\) | \(1\) | 沿 \(-\omega\)，按横向平面面积 |

统一记 \(a=b^2,\ X=\nabla\psi\)，令 \(h\) 解 \(\operatorname{div}(a\nabla h)=0\) 且内零外一。\(b\) 在闭夹层光滑严格正，\(\Delta b=0,\ |X|=1,\ \operatorname{div}(aX)=0\)。因此 \(b h\) 调和，\(b e^{\pm ik\psi}\) 为 Helmholtz 解。置
\[
   C_j=\int_{\partial O} b e^{ik_j\psi}\partial_\nu w_j\,dS
      =\int_{\partial I} b e^{ik_j\psi}\partial_\nu w_j\,dS .
\]
等号由第二 Green 公式，夹层在内壁的法向与实体法向相反。夹层连通，因为各实体及其外域连通且墙光滑，由闭曲面分离知各自墙连通，夹层任一点可沿 \(O\) 内通向 \(I\) 的路径先到内壁外侧连通领。最大值原理给 \(0<h<1\)。

在复空间 \(\mathcal H=H^1_0(\Omega)\) 取能量内积 \((u,v)_a=\int a\nabla u\cdot\nabla\bar v\)。引入
\[
 (Ku,v)_a=2i\int_\Omega a(X\cdot\nabla u)\bar v,\qquad
 (g,v)_a=\int_\Omega a(X\cdot\nabla h)\bar v,\qquad B=\|g\|_a^2.
\]
由 \(\operatorname{div}(aX)=0\) 分部积分可知 \(K\) 自伴。把导数移到测试函数并用 \(\mathcal H\hookrightarrow L^2\) 紧性，知其紧。若 \(Ku=0\)，则 \(X\cdot\nabla u=0\)。向外补零保持该式，径向情形只在 \(z\) 外使用。沿几乎所有直线或射线作一维 Sobolev 切片，补零函数紧支且常值，故为零。

对任意非零实数 \(\kappa\)，
\[
 Kv=v/\kappa
 \iff \Delta v+2\nabla\log b\cdot\nabla v+2i\kappa X\cdot\nabla v=0
 \iff b e^{i\kappa\psi}v\ \text{是 }\kappa^2\text{ 处的夹层模态}.
\]
故紧自伴谱定理给下列完整正交归一基
\[
 v_j^\pm=\frac{e^{\mp ik_j\psi}}{\sqrt 2\,k_j b}w_j,\qquad
 Kv_j^\pm=\pm k_j^{-1}v_j^\pm .
\]
重根处也须验算。对同一 \(k^2\) 的两个实模态 \(u,w\)，除以 \(b\) 的加权梯度内积等于 \(\int\nabla u\cdot\nabla w\)，展开后用 \(\Delta b=0\) 和零迹分部积分即可。相位给出另一个 \(k^2\int uw\)。交叉项正比于 \(\int X\cdot(w\nabla u-u\nabla w)\)，因括号中的向量无散且墙上为零，用 \(\psi\) 测试即为零。两份正负频率都要计入。

对 \(b e^{ik_j\psi}h\) 用第二 Green 公式，得
\[
 C_j=-2ik_j\int_\Omega w_j b e^{ik_j\psi} X\cdot\nabla h,\qquad
 |(g,v_j^\pm)_a|^2=\frac{|C_j|^2}{8k_j^4}.
\]
因此
\[
              \boxed{\ \sum_j\frac{|C_j|^2}{k_j^4}=4B<\int_\Omega a\,dx .\ } \tag{2}
\]
最后一步用 \((g,v)_a=-\int a(h-1/2)X\cdot\nabla\bar v\) 和 \(|h-1/2|<1/2\)。

无穷多个频块必然非零。否则 \(g\) 是有限个 \(v_j^\pm\) 的组合。对每个基向量有 \(-\operatorname{div}(a\nabla v)=\pm2ik_j a X\cdot\nabla v\)，因而有有限组合 \(w\) 满足 \(X\cdot\nabla(h-w)=0\)。它光滑且两壁为零。任选由 \(I\) 内一点出发沿 \(X\) 朝外的直线，径向情形由 \(z\) 出发，取第一次退出 \(O\) 前、最后一次接触 \(\bar I\) 后的开段。沿段 \(h-w\) 常值而两端分别为零、一，矛盾。

## 2　同一次物理实验对应的两个复读数

同测时，内体总场 \(U\) 由 Rellich 与外域延拓在 \(O\) 外等于外体总场。因此其在夹层的两个实体法导正是 \(q_{I,k},q_{O,k}\)。夹层上两实相独立，否则由内体连通外域唯一延拓和远处的非衰减行波矛盾。写
\[
 U=\sum_{k_j=k}\alpha_j w_j,\qquad M_k=\sum|\alpha_j|^2,\qquad
 N_k=\int_\Omega U^2=\sum\alpha_j^2,\qquad M_k>|N_k|.
\]
以 \((x-x_0)\cdot\nabla U\) 配对 \(\bar U\) 或 \(U\)。前者作用 \(\Delta+k^2\) 后为 \(-2k^2U\)，墙上梯度垂直墙面。由 Green 公式即得 \(P_k=2k^2 M_k\)，且将 \(P_k\) 中的 \(|q|^2\) 全部换成 \(q^2\) 得 \(2k^2N_k\)，二者都与 \(x_0\) 无关。这与[原有投影压力恒等式](../fixed-projector-test.md)一致。

记
\[
 G_k=\begin{pmatrix}M_k&N_k\\\bar N_k&M_k\end{pmatrix},\quad
 y_k=\int_{\partial O} b e^{ik\psi}
       \binom{q_{O,k}}{\overline{q_{O,k}}}\,dS .
\]
\(y_k\) 的两项来自同一个实验的复法导及其共轭，两项都用同一个探针 \(b e^{ik\psi}\)，故第二项一般不等于第一项的共轭。这里只做边界积分，没有另加反方向照明。用内壁及 \(q_{I,k}\) 计算的 \(y_k\) 相同。设 \(Z\) 的两行分别为 \((\alpha_j),(\bar\alpha_j)\)，取列 \(C=(C_j)_{k_j=k}\)。有 \(ZZ^*=G_k\succ0,\ ZC=y_k\)。投影到 \(Z^*\) 的值域及其第一列张成的直线可得
\[
     \frac{|(y_k)_1|^2}{M_k}\le y_k^*G_k^{-1}y_k
                    \le \sum_{k_j=k}|C_j|^2 . \tag{3}
\]
**若完整夹层实重数为二，右端不等式即为等号**。这里不需要另设稳定核维数。

由向 \(O\) 内补零的总场满足 \((\Delta+k^2)\widetilde U_O=q_{O,k}dS\)，散射修正为负的出射单层势。设远场按 \(e^{ik|x|}A_k(\omega)/|x|\) 归一，故
\[
 (y_k)_1=
 \begin{cases}
 4\pi e^{ikd\cdot z},&\text{径向探针},\\
 -4\pi A_k(\omega),&\text{平面探针}.
 \end{cases}
\]
将 (3) 除以 \(k^4\) 并代入 (2)。对固定几何的任意不同匹配频率之集合，每个频率只取一个入射方向，得到
\[
 \begin{split}
 \text{径向}\qquad
 \sum_{k\ \mathrm{匹配}}\frac{32\pi^2}{k^2P_k}
   &\le\sum_{k\ \mathrm{匹配}}\frac{y_k^*G_k^{-1}y_k}{k^4}\le4B<\int_\Omega r^{-2}dx,\\
 \text{平面}\qquad
 \sum_{k\ \mathrm{匹配}}\frac{32\pi^2|A_k(\omega)|^2}{k^2P_k}
   &\le\sum_{k\ \mathrm{匹配}}\frac{y_k^*G_k^{-1}y_k}{k^4}\le4B<|\Omega|.
 \end{split} \tag{4}
\]
两行的 \(B,y_k\) 按各自的探针独立计算，有限个频率时与 \(4B\) 的比较均严格。对原问题直接只取一个 \(k\)。全部谱只出现在几何恒等式中，不假定额外频率的物理实验成立。

## 3　正参数检验和不依赖直径的门槛

[Danus 事实 1a9faa09a08e1da3](../../experiments/danus/signed-runs/round30-phaseflow/1a9faa09a08e1da3.md) · [独立核验 38fcdaa8efb79a8b](../../experiments/danus/signed-runs/round30-phaseflow/verification.json)。两项事实均为独立自然语言数学审稿，未据此声称 PDE 和谱理论经过 Lean 内核验证。

对每个 \(\tau>0\)，令 \(H_\tau\) 满足与 \(h\) 相同的边值和方程
\[
       \operatorname{div}(a\nabla H_\tau)-2\tau a X\cdot\nabla H_\tau=0 .
\]
由 \(W=H_\tau-h\) 的弱方程
\((1-i\tau K)W=-2\tau g\) 可得唯一性和存在性。方程实且一致椭圆，解光滑，满足 \(0<H_\tau<1\)。沿第一节的完整正负基展开，得
\[
 \|W\|_a^2=\sum_j\frac{\tau^2|C_j|^2}{k_j^2(k_j^2+\tau^2)},\qquad
 \frac{\|W\|_a^2}{\tau}=-2\int_\Omega a(H_\tau-h)X\cdot\nabla h .
 \tag{5}
\]
第二式由测试 \(W\) 并用 \(\int a W X\cdot\nabla W=0\) 得到。对径向探针，因 \(h^2-h\) 两壁为零，右端又等于
\[
 \int_\Omega a(1-2H_\tau)X\cdot\nabla h
          +\int_\Omega aX\cdot\nabla(h^2-h)< V_h.
\]
取 \(\tau=k\)，对应频块的贡献至少为 \(\frac1{2k^2}\frac{16\pi^2}{M_k}=16\pi^2/P_k\)，即 (1) 的第二项。

若两体都关于 \(z\) 星形，将 \(h\) 向内体延为零，向外体之外延为一。比较 \(h(x)\) 与 \(h(z+t(x-z))\)，其中 \(t>1\)。当两点都在夹层内，两者因权的齐次性解同一方程。在比较区域边界，若较小半径点在外壁，较大半径点不可能在 \(O\) 内。若较大半径点在内壁，较小半径点在 \(\bar I\) 内。另两种情形由 \(0\le h\le1\) 直接得出。因此即使比较区域不光滑，也可由最大值原理和连续边值知前者不大于后者。由 \(\partial_r h\ge0\)，用 \(a\,dx=dr\,dS_\theta\) 积分，每条一般射线上升恰为一，故 \(V_h=4\pi\)。

## 4　所有频块的高频总量

以 \(s=\psi\) 及横向参数 \(\xi\) 写 \(a\,dx=ds\,d\xi,\ X\cdot\nabla=\partial_s\)。一般直线或射线穿过夹层时，统计两个端点一在内壁一在外壁的区间个数。该数关于 \(d\xi\) 的积分记作 \(L\)。那么
\[
           \lim_{R\to\infty}\frac1R\sum_{k_j\le R}\frac{|C_j|^2}{k_j^2}
                        =\frac{2L}{\pi}. \tag{6}
\]
平面情形若 \(O\) 凸，则每条遇 \(I\) 的一般直线恰有两个这样的区间，\(L\) 为 \(I\) 投影面积的两倍。共同星形的径向情形 \(L=4\pi\)。任意光滑几何按实际重数计。

证明从 (5) 的第二式出发。由两壁到横向参数空间的投影及 Sard 定理，几乎每根线或射线与两壁横交，紧性保证交点有限。取其上一个夹层区间 \((s_-,s_+)\) 和内点 \(s_0\)。当 \(\tau\to\infty\)，\(H_\tau\) 在此点趋于下端点的 \(h\) 值 \(c\)。为此选 \(s_0<s_1<s_+\)。在足够小的横向闭坐标盘上，下端点是光滑图 \(s=f(\xi)\)，从该图到顶 \(s=s_1\) 的管均在夹层内，底面边值恒为 \(c\in\{0,1\}\)。令 \(Q\) 为距中心的坐标距离平方除以盘半径平方，使用上界
\[
        Q(\xi)+\frac{C}{\tau}(s-\min f)+\exp(2\tau(s-s_1)).
\]
底面非负，侧面和顶面至少为一。除以 \(a\) 后的算子是 \(\partial_s^2-2\tau\partial_s\) 加横向 Laplace 或 \(s^{-2}\) 倍球面 Laplace，径向时 \(s\) 离零有正距离。作用到上界所得为横向算子作用于 \(Q\) 再减 \(2C\)，固定大 \(C\) 可使其非正。比较 \(|H_\tau-c|\) 即得内点极限。无需在掠切线附近取一致界。

由支配收敛，(5) 右端在各个区间上贡献
\[
 -2\int_{s_-}^{s_+}(h(s_-)-h(s))\partial_s h\,ds
       =(h(s_+)-h(s_-))^2.
\]
因此 \(\|W\|_a^2/\tau\to L\)，也给出 \(0<L<\infty\)。正性来自穿过内体的正测度直线族，径向则每条一般射线都要从内体走到外部。

最后令 \(\mu\) 在每个 \(k_j\) 上加质量 \(|C_j|^2/k_j^2\)，则 \(\int \tau/(x^2+\tau^2)\,d\mu(x)\to L\)。将 \(t\,d\mu(x)/R\) 经 \(t=(1+(x/R)^2)^{-1}\) 推成 \([0,1]\) 上的有限测度 \(\nu_R\)。其总量有界，且每个 \(b_0>0\) 都有
\[
  \int \frac{b_0}{1+(b_0^2-1)t}\,d\nu_R
       =\int\frac{b_0 R}{x^2+(b_0 R)^2}\,d\mu(x)\to L .
\]
除以 \(b_0\)，在 \(b_0^2=1\) 附近展开即确定各子列极限的所有矩，由多项式稠密得到唯一性。模型测度 \((2L/\pi)\,dx\) 在正半轴上有完全相同的变换极限，其推前测度与 \(R\) 无关且在 \(1/2\) 无原子。用有界函数 \(t^{-1}\mathbf1_{[1/2,1]}(t)\) 恢复原截断总量即证 (6)。这里的变换论证可与[实际消光的频率平均](../forward-extinction-mean.md)对照，(6) 的测度来自离散夹层本征空间。

代入 (3)，径向得
\[
 \limsup_{R\to\infty}\frac1R
   \sum_{\substack{k\le R\\k\ \mathrm{匹配}}}\frac{32\pi^2}{P_k}
 \le\frac{2L}{\pi}.
\]
平面情形把分子乘 \(|A_k(\omega)|^2\)。两者均可将整个求和项增强至 \(y_k^*G_k^{-1}y_k/k^2\)。由 (6) 在 \(((1-\epsilon)R,R]\) 上取差再令 \(\epsilon\downarrow0\)，单原子质量为 \(o(R)\)，故任何趋于无穷的匹配序列都须 \(k P_k\to\infty\)。这没有证明该序列存在，亦未证明所有固定体对只有有限个匹配频率。

## 5　独立核对和反模型

以下为书面核对，未另作 Danus 送审。

1. 取同心球壳 \(r_0<r<r_1\)，记 \(\ell=r_1-r_0\)，径向探针在球心。只有零角阶参与 \(C_j\)。归一径向模为 \(\sqrt{2/\ell}\sin(k_j(r-r_0))/(r\sqrt{4\pi})\)，\(k_j=j\pi/\ell\)。故 \(|C_j|^2=8\pi k_j^2/\ell\)，(2) 左端为 \(4\pi\ell/3\)，也等于 \(4B\)，因 \(h=(r-r_0)/\ell\) 且 \(g=(r-r_0)(r_1-r)/(2\ell)\)。(6) 左端极限为 \(8\)，与 \(2L/\pi\) 一致。
2. 取[第29轮真实两壁对照](round-twenty-nine-model.md)的光滑 Herglotz 入射及两个严格凸体。它有完整的两张声软壁和非零出射修正，实重数恰为二。共同缩小入射和两份总场，几何和 \(k\) 不变，仍然精确同测。此时 \(M_k\) 按缩放模平方趋零，必违反 \(M_k>2\pi/k^3\)。这不与 (1) 冲突。一般入射在内点的单层势值是其入射值，(2) 至 (3) 仍成立，单位模条件已经丢失。该例也说明单靠相位绕数和内域方程推不出这个门槛。
3. 对完整 \(m=2,r=1\) 候选，(3) 的右端等号保留全部层内双实相信息。若候选压力够大，(1) 和 (4) 都可能留下空间。本轮并未从这些必要条件推出所有固定几何的矛盾，也没有获得原问题反例。
