# 第 1500 轮　真实负阶的对数延拓半径必须频繁变小

[跨带反证](wide-1500.md) · [双向矩形](rect-1500.md) · [螺旋图](spiral-1500.md)

**纸笔候选。** 沿用矩形稿的真实指定纯束、双倍图与角阶 \(-m<0<\beta\)。除已知两侧的实半径按 \(L=\log(1/t)\) 读为 \(a(L),b(L)\)，在复 L 仍按跨带稿的共轭对称约定解析延拓。这里不预设存在跨带的高侧直线。以下所称半径是对数变量的解析延拓尺度，非物理距离。

## 一　陈述

取任何固定右半面紧部包住内侧 b 的实尾段及一条固定小宽度带。在每一充分大实 S 选可测的 \(r(S)\)，满足
\[
 \begin{gathered}
           c_0\le r(S)\le S/2,\\
 |L-S|<r(S)\quad\text{内 a 解析单叶、避零，b 解析且留在该紧部。}
 \end{gathered}
\]
固定小正常数总是可选。记 \(D(S)=1+\int_{L_b}^S r(v)^{-1}\,dv\)。则
\[
 |a'(S)|\,r(S)\le C\sqrt{|a(S)|},\qquad
 \int^\infty \frac{S^2}{D(S)^4}\,dS<\infty,\qquad
                             D(S)/S^{3/4}\longrightarrow\infty .    \tag{1}
\]
如果 b 在上述所有圆盘之并上也单叶，则还有
\[
             \int^\infty \frac{S^4}{D(S)^6}\,dD(S)<\infty,\qquad
                             D(S)/S^{4/5}\longrightarrow\infty .    \tag{2}
\]
特别，第一种条件下 \(r(S)\gtrsim S^{1/4}\) 已不可能，第二种条件下 \(r(S)\gtrsim S^{1/5}\) 已不可能。即使没有 (2) 的整体单叶，(1) 前半也会直接排除[显式螺旋图](spiral-1500.md)，该图的 \(|a'|\asymp\sqrt{|a|}\)，而此处的局部 r 可取趋无穷，例如 \(r=S^{1/4}\)。内端只用了全纯延拓和紧部，未假设有落点。

## 二　局部速度

若第一式失败，取一串 S，写 \(R=\sqrt{|a(S)|}\to\infty,\ r=r(S),\ P=r|a'(S)|\)，使 \(P/R\to\infty\)。由实径的[粗增长式 (7)](rect-1500.md)，
\[
              R\le C_1 S,\qquad 0<\Re a(S)\le C_1 R.
\]
Koebe 给 \(P\le4R^2\)。取固定小 \(\delta>0\)，在 \(|L-S|\le 2\delta r\) 上有
\[
 |a(L)-a(S)|\le C\delta P,\qquad
                 |a'(L)-a'(S)|\le C\delta |a'(S)|.                  \tag{3}
\]
这是将圆盘单叶函数归一后用增长定理与小盘 Cauchy 估计。选 \(\delta\) 足够小，使 a 全在同一远扇形、模与 \(R^2\) 可比，且导数的相对误差至多 \(1/20\)。

实段 \([S-\delta r,S+\delta r]\) 上 \(\Re a\) 一直在 \(0\) 与 \(C_2 R\) 之间。所以 \(|\Re a'(S)|\le |a'(S)|/10\) 最终成立，否则 (3) 使实部变化至少 \(c\delta P\)。取 \(\epsilon=\pm1\) 使 \(\Re(i\epsilon a'(S))>0\)。在
\[
                  L=S+r(x+i\epsilon h),\qquad
                   |x|\le\delta,\quad 0\le h\le\delta
\]
中，从实边沿 h 积分，得 \(\Re a(L)\ge hP/2\)。因此整矩形落在右半面，在 \(h\ge\delta/2\) 时真入射正向项严格指数占优。

在此矩形用[跨带稿 (3)](wide-1500.md) 同一固定起点 \(p(S)\) 的目标全纯函数，除以正向入射项记作 Z。于是
\[
        \log|Z|\le C_3 S,\qquad  Z=1+o(1)\quad(h\ge\delta/2).       \tag{4}
\]
第一项用了 \(\Re a\ge0\)；常数 \(C_3\) 不随 \(\delta\) 缩小而增加。对实边用 b 的圆盘 Cauchy 估计，任意两点 b 距离至多 \(C_4\delta\)。由移动公式，目标为 \((a(L),b(L))\) 时，实积分由 S 至 L，源的两条特征边分别为 \(O(R^2),O(\delta)\)，故核及固定阶源导至多
\[
                   C S^C\exp(C_5\sqrt{\delta}\,R)
\]
（可在 \(S^{-2}\) 尺度扰动再用 Cauchy）。源剩余系数按实对数变量 M 不超过 \(C e^{-\beta M}\)，实积分长度至多 S。配合真实对角零值得
\[
   \log|Z|\le -\beta(1-\delta)S+C_5 C_1\sqrt{\delta}\,S+O(\log S)
                                        \le-\beta S/2\quad(h=0)
\]
只需预先再缩小固定 \(\delta\)。

最后用高侧内点的二常数比较。为避免竖边项，先把高度取为 \(\delta/B\)，B 是足够大的固定数，仍可用 \(\Re a\ge hP/2\) 在 \(h\ge\delta/(2B)\) 得 \(Z=1+o(1)\)。将横纵同除以 \(\delta/B\)，矩形变为 \([-B,B]\times[0,1]\)。[跨带稿第三节](wide-1500.md) 的屏障在 \((0,3/4)\) 给
\[
   \frac{\log|Z|}{S}
         \le -\beta/8+o(1)
                 +\sqrt 2(C_3+\beta+1)/\cosh(\pi B/2).
\]
先选 B 大再取 S 趋无穷即矛盾，故局部速度式成立。

## 三　真实两行给累计预算下界

由速度式积分，
\[
        \sqrt{|a(S)|}\le C D(S),\qquad
          A(S):=\int_{L_b}^S|a'|\le C D(S)^2,\qquad
          B(S):=\int_{L_b}^S|b'| .
\]
按[变差稿第一节](slow-1500.md)，固定外点的第一行 \(X_1(L_b,S)\) 以 \(e^{mS}\) 增长，证明不需 b 落点。在同一初始内点 \(M=L_b\)，有
\[
       \sup_{L_b\le L\le S}|X_1(L,L_b)|\le C\exp(CD(S)),
\]
由慢项上界及 \(\Re a\le C\sqrt{|a|}\) 直接可见。两向矩形比较迫使
\[
                  S\le C D(S)(1+\sqrt{B(S)}).                      \tag{5}
\]

内侧有限面积给 \(\int_{L_b}^{\infty}|b'|^2<\infty\)，可对固定小半径盘用全纯导数平方次平均再换序；原小带中 \(L\mapsto e^{-L}\) 仍单叶。由一维 Hardy 不等式
\(\int^\infty (B(S)/S)^2\,dS<\infty\)。简证为从 \(L_b\) 到任意上限对 \(B^2/S^2\) 分部，负端项丢弃，余式 \(2\int B B'/S\) 用 Cauchy 吸收。又 \(B(S)=o(\sqrt S)\)，由截去初段后 Cauchy 即得。代入 (5) 给出 (1)。

若 b 在所有圆盘之并上单叶，则还有
\[
                            \int^\infty r(S)|b'(S)|^2dS<\infty .
\]
确实，令 \(\mathcal D\) 为圆盘之并，以
\(d(S)=\operatorname{dist}(S,\mathbb C\setminus\mathcal D)\) 代替 r，\(d\ge r\) 且是 1-Lipschitz。次平均给
\[
 d(S)|b'(S)|^2\le \frac C{d(S)}
       \int_{|z-S|<d(S)/2}|b'(z)|^2\,dA(z).
\]
对固定 z，入积分的 S 满足 d(S) 与该 z 到边界距离可比，实参数长度至多常数乘该距离。换序即由 b 全局单叶及像有界证得。以 \(D(S)\) 为新时间，有 \(\int |dB/dD|^2\,dD=\int r(S)|b'|^2dS\)，故 \(B=o(\sqrt D)\) 且 \(\int(B/D)^2dD<\infty\)。与 (5) 合并正是 (2)。

这些限制仍容许共同解析尺度一直为固定宽。没有把内径有限面积提升为圆盘延拓宽度随 S 增长。
