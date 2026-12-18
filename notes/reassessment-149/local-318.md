# 第 318 轮　仅凭一处平衡质量得到可累加的绝对容量余量

[第 314 轮单层相位](phase-314.md) · [第 315 轮三点排除](separation-315.md) · [第 28 轮球平均](../audit-20261212/round-twenty-eight-kato.md)

## 1　结论和尺度

取任一对原题不同同测真件，任选其中一件 \(D\)。写 \(H\) 为两件并集填入有界公共口袋后的闭体，\(\sigma\) 为 \(H\) 的牛顿平衡测度，\(C=\operatorname{cap} H=\|\sigma\|\)。核为 \(1/|x-y|\)。记
\[
     d\mu=\frac{|\partial_\nu U_D|}{4\pi}\,dS,\quad S=\|\mu\|,\qquad
     N\beta(x)=\int\frac{d\beta(y)}{|x-y|},\quad P=N\mu,\quad h=1-N\sigma .
\]
以下也适用于单件本身的 \(H=\overline D\)。各球取闭球。定义两份非负测度
\[
        d\delta_1=(P-1)\,d\sigma,\qquad
        d\delta_2=\frac{1}{2\pi}(P-N\sigma)|\nabla h|^2\,dx .
\]
每份总量都是 \(S-C\)，详见 §2。固定 \(m>0,\ 0<R_*<\infty\)。存在 \(c=c(m,R_*)>0\) 使
\[
 \boxed{\quad
 0<kr\le R_*,\quad \sigma(B_r(z))\ge m r
 \quad\Longrightarrow\quad
 \delta_1(B_r(z))+\delta_2(B_{2r}(z))\ \ge\ c k^2 r^3 .\quad}      \tag{1}
\]
于是若 \(k=1\) 且有一处 \(\sigma(B_R)\ge b>0\)，则用 \(m=b/R,\ R_*=R\) 即得 \(S-C\ge c R^3/2>0\)。无需给 \(S,C\) 或直径任何统一上界，也无需另一件的法导信息。若有若干满足 (1) 前提且两倍球互不相交的球，还得
\[
                         S-C\ge \tfrac12 c k^2\sum_j r_j^3.         \tag{2}
\]
无限族先取任意有限子族。这里给出绝对差，不能在 \(C\) 无界时换成统一比例差。若 \(m>1\) 前提为空，因为 \(\sigma(B_r(z))\le r N\sigma(z)\le r\)。

## 2　两份余量和 \(2\pi\) 的核对

按第 314 轮，\(0\le h\le1\)，\(h=0\) 于 \(H\)，且 \(P\ge1\) 于 \(H\)。真实填充外壁具有该轮所用的边界正则性，两势连续。由外域最小原理，\(P-N\sigma\ge0\) 于全空间，因为它在 \(H\) 外调和且趋零。取 \(\alpha=\partial_\nu U_D/|\partial_\nu U_D|\)，零密度处任选单位值。第 314 轮 (3) 给 \(\sigma\) 几乎处处
\[
  2(P(x)-1)=\int
        \frac{|\alpha(y)e^{ik(|x-y|-d\cdot x)}-1|^2}{|x-y|}
                           \,d\mu(y).                             \tag{3}
\]
由 \(N\sigma=1\) 于 \(\operatorname{supp}\mu\subset H\)，Tonelli 给
\(\int P\,d\sigma=S\)，故 \(\|\delta_1\|=S-C\)。

有分布等式
\[
       \Delta h=4\pi\sigma,\qquad
       \Delta h^2=2|\nabla h|^2,\qquad
       1-h^2=N\left(\frac{|\nabla h|^2}{2\pi}\,dx\right).           \tag{4}
\]
第一式由 \(-\Delta |x|^{-1}=4\pi\delta_0\) 得到。为核对正则性，将 \(\sigma\) 用光滑紧支非负近似恒等核卷积，保持质量 \(C\)，其势仍介于零和一。对光滑势分部积分，梯度平方的全空间积分至多 \(4\pi C\)，无穷远边项消失。于是 \(h\) 局部一阶可积平方，梯度全局平方可积。回到局部卷积有一阶强收敛及函数一致收敛，\(h\Delta h=4\pi h\sigma=0\)，给第二式。

令 \(\beta=|\nabla h|^2dx/(2\pi)\)，为每件固定实验中的有限正测度。由第二式，\(1-h^2-N\beta\) 在整空间分布调和。固定任意中心，半径 \(T\to\infty\) 的球体均值中 \(1-h^2\) 趋零，\(N\beta\) 的均值至多 \(O(\|\beta\|/T)\)，后者由第 315 轮 (4) 的等体积球比较。故调和差恒零。第三式还能取逐点值。对 \(N\beta\) 作趋零半径球体均值，其核单调趋于原核，这由各同心球面均值 \(1/\max(s,|x-y|)\) 再对 \(s\) 积分得到。另一边连续，故逐点相等。

现在 \(1-h^2=1\) 在整个 \(H\) 成立，故
\[
  \int P\,d\beta=\int (1-h^2)\,d\mu=S,\qquad
  \int N\sigma\,d\beta=\int (1-h^2)\,d\sigma=C .
\]
两项各自有限，作差得
\[
          \int_{\mathbb R^3}(P-N\sigma)|\nabla h|^2\,dx
                               =2\pi(S-C).                        \tag{5}
\]
这解释了 \(\delta_2\) 的归一化。未对 \(C\to\infty\) 的序列交换两项的全空间极限。

## 3　局部平衡质量迫使同尺度附近有真源

将 \(x=z+rX\)，两测度的推前均再除以 \(r\)，例如 \(\widehat\mu(B)=\mu(z+rB)/r\)。势取原值，\(\widehat\delta_i(B)=\delta_i(z+rB)/r\)。波数变为 \(\lambda=kr\in(0,R_*]\)，原入射的常相位可吸收进源相位。后文省略帽号，\(B_a=B_a(0)\)，现在
\[
              \sigma(B_1)\ge m,\qquad
              \delta_1(B_1)+\delta_2(B_2)=o(\lambda^2)             \tag{6}
\]
是反设序列。特别地两项均趋零，允许 \(\lambda\to0\)。式 (3)–(5) 在当前单位下照用。

先在 \(B_2\) 内找到 \(h\) 离开零的正能量部分。以等于一于 \(B_1\)、支于 \(B_2\) 内部的非负光滑截断测试 \(\Delta h\)，再用 Cauchy 不等式得
\[
                    \int_{B_2}|\nabla h|^2\ge c_0 m^2.
\]
同时 \(\int_{B_3}|\nabla h|^2\le C_0\)，用 (4) 第二式和 \(h^2\le1\) 在略大球截断即得，与总容量无关。取非负光滑 \(\varphi\) 等于一于 \(B_2\)，支于 \(B_3\) 内部。用 \(\varphi\min(h,\epsilon)\) 测第一式，右侧为零，得
\[
  \int_{B_2\cap\{h<\epsilon\}}|\nabla h|^2
       \le-\int \min(h,\epsilon)\nabla h\cdot\nabla\varphi
       \le C_1\epsilon .
\]
该测试可局部光滑逼近，连续且一阶可积平方，故对测度及梯度配对均可取极限。固定仅依 \(m\) 的 \(0<\epsilon<1/2\) 足够小，于是
\[
         \int_{B_2\cap\{h\ge\epsilon\}}|\nabla h|^2
                          \ge c_0 m^2/2.                          \tag{7}
\]

取固定 \(A>3\) 充分大使 \((A-1)/(A+2)\ge1-\epsilon/4\)。若 \(\mu(B_A)\le m\epsilon/4\)，由
\[
       \int_{B_1} N(\mu|_{B_A})\,d\sigma\le\mu(B_A)
\]
可在 \(B_1\cap H\) 找到一点 \(X_0\)，该点的近源势至多 \(\epsilon/2\)。因 \(P(X_0)\ge1\)，远源势至少 \(1-\epsilon/2\)。对于 \(Y\in B_2,\ |Z|>A\)，
\[
            \frac{|Z-X_0|}{|Z-Y|}\ge\frac{A-1}{A+2}.
\]
因此整个 \(B_2\) 上 \(P\ge1-3\epsilon/4\)。在 (7) 的积分集上 \(P-N\sigma=P-1+h\ge\epsilon/4\)，违反 (6) 中 \(\delta_2(B_2)\to0\)。故序列最终满足
\[
                            \mu(B_A)>m\epsilon/4 .                 \tag{8}
\]

## 4　控制局部真源的能量

由 \(\delta_1(B_1)\to0,\ \sigma(B_1)\ge m\)，另取 \(X_1\in B_1\cap H\) 使 \(P(X_1)\le2\)。对任意 \(Y\in B_A\)，令 \(L=\pi/(2\lambda)\)。球壳公式给
\[
   Q(Y)=\mathbb E_\omega P(Y+L\omega)
       =\int\frac{d\mu(Z)}{\max(L,|Y-Z|)}
       \le (1+|Y-X_1|/L)P(X_1).
\]
取 \(g(s)={\bf1}_{s<L}\cos(\lambda s)/s\)。由第 28 轮 (4)，用参数 \(\pi/2\) 而物理波数为现在的 \(\lambda\)，并用补零总场的 \(|U_D|\le1+P\)，有
\[
                 g*\mu(Y)\le(\pi/2)(1+Q(Y)).
\]
在 \(s<L\) 用 \(1-\cos(\lambda s)\le(\lambda s)^2/2\)，在 \(s\ge L\) 直接估计，得
\[
            0\le 1/s-g(s)\le 2/\max(L,s).
\]
故在 \(B_A\) 上 \(P\le\pi/2+(\pi/2+2)Q\le C(m,R_*)\)。这里即使 \(L\to\infty\)，球平均前的系数也只是 \(\pi/2\)。另由 \(P(X_1)\le2\) 得 \(\mu(B_A)\le2(A+1)\)。因此 \(\mu|_{B_A}\) 的质量及牛顿能量均有统一上界。\(\sigma|_{B_1}\) 有同样性质，因为 \(N\sigma\le1\)。

## 5　相位方差在零尺度仍非退化

缩放后的相位记为 \(\chi_X(Y)=\exp(i\lambda(|X-Y|-d\cdot X))\)。在 \(Y\in B_A,\ X\in B_1\) 时，\(|X-Y|\le A+1\)，故 (3) 给
\[
      \int_{B_A}\int_{B_1}|\alpha(Y)\chi_X(Y)-1|^2
                       \,d\sigma(X)d\mu(Y)
                   \le 2(A+1)\delta_1(B_1).
\]
对 \(X,X'\in B_1\) 作差，利用 \(\sigma(B_1)\le1\)，得到
\[
 \int_{B_A}\int_{B_1}\int_{B_1}
       \frac{|\chi_X(Y)-\chi_{X'}(Y)|^2}{\lambda^2}
                  \,d\sigma(X)d\sigma(X')d\mu(Y)=o(1).             \tag{9}
\]
在这两个闭球上取限制测度的弱极限，另取 \(d\to d_*,\ \lambda\to\lambda_*\in[0,R_*]\)。由 (8) 及 §4，两极限均是非零有限能量正测度。能量下半连续用截断核即可。在乘积紧集上，(9) 的核一致趋于
\[
       \begin{cases}
       4\sin^2(\lambda_* b/2)/\lambda_*^2,&\lambda_*>0,\\
       b^2,&\lambda_*=0,
       \end{cases}\quad
       b=|X-Y|-|X'-Y|-d_*\cdot(X-X').
\]
故在两个极限支撑的全部相应点上此核为零。

这与第 315 轮 §3 的三点论证矛盾。具体地，从平衡测度限制的极限支撑取不共线的 \(X_0,X_1,X_2\)。有限牛顿能量正测度不荷有限长曲线，故能这样选。对源极限支撑的每个 \(Y\) 有
\[
             |Y-X_j|=|Y-X_0|+b_j,\qquad j=1,2,
\]
其中 \(b_j=d_*\cdot(X_j-X_0)+2\pi l_j/\lambda_*\) 只有有限多种可能。若 \(\lambda_*=0\) 则直接取 \(b_j=d_*\cdot(X_j-X_0)\)，无整周选择。固定 \(b_1,b_2\)，平方相减把 \(Y-X_0\) 在两差向量平面上的投影写成 \(|Y-X_0|\) 的仿射函数。垂直分量至多为一个二次多项式平方根的正负两支，故所有这些点落在可数条 Lipschitz 曲线与有限个点上，详见第 315 轮 §3。源极限非零且能量有限，不可能支于该集。

反设 (6) 不成立，故有 (1)，按球不交相加即得 (2)。证明只用到固定实验的有限量、局部测试和两个固定紧球中限制测度的紧性，未要求试验列的全空间总量有界。

**剩余问题。** 尚未从一般同测的体积下界推出存在一族这样的球，且其半径立方和有统一正下界。特别是可能需要处理分散在许多尺度、每个球的平衡质量相对半径都很小的情形。本文为项目内纸笔证明，未做完整 PDE 形式化或同行评审。
