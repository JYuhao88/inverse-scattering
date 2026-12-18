# 第 648 轮　不依赖另一件直径的横向加权体积

[647 抛物截面](parabola-647.md) · [646](volume-646.md) · [642](scale-642.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　结果

沿用 647。任取中心，平移至零。取 \(R_0\) 满足 \(\bar I\subset B_{R_0},\ kR_0\ge1\)，令 \(M=\int_{\partial B_{R_0}}|V|^2\)。\(H\) 为两件的并加上全部隐藏口袋。若同测，则
\[
 \boxed{\displaystyle
 \int_H(1-(\omega\cdot d)^2)\,dx\le
                   2000(R_0^3+R_0 M).}                               \tag{1}
\]
另在 \(s=r+z>2R,\ R\ge 2R_0\) 有远区估计
\[
 \boxed{\displaystyle
 \int_{H\cap\{s>2R\}} W_k\,dx
       \le (k^{-2}+2R_0^2)M/R .}                                    \tag{2}
\]
均不含大件直径 \(D\)，也无须它贴某个参考体。对任意固定偏离入射正反轴的角区，远端体积随半径至少按 \(1/R\) 衰减。这里是对所有比较件的统一上界。沿正反轴的很细长形状不能由 (1) 全排。

## 二　出射能量的尾式

记 \(E_R=\int_{r>R}|\nabla B|^2\)。用 [637](modulus-637.md) 的 \(G_\ell(x)=x^2|h_\ell^{(1)}(x)|^2=\sum_{j=0}^\ell b_j x^{-2j}\)，各 \(b_j\ge0,\ b_0=1\)。按远幅的整阶 \(L^2\) 范数归一，在 \(R>R_0\)，
\[
 E_R=\sum_\ell \|A_\ell\|_2^2
 \left[\frac1R\sum_{j=0}^\ell(j+1)b_j(kR)^{-2j}
       +2k^2R\sum_{j=1}^\ell\frac{b_j(kR)^{-2j}}{2j-1}\right].
\]
事实上令 \(v\) 为该阶 \(rV\) 的径向因子，在无穷远归一为 \(e^{ikr}\)，则 \(v''+(k^2-\ell(\ell+1)/r^2)v=0\)，\(\Im\bar v v'=k\)。记 \(G=|v|^2=G_\ell(kr)\)，每单位半径的能量为
\[
 |v'-v/r-ikv|^2+\ell(\ell+1)|v|^2/r^2
       =2k^2(G-1)+(G'/2-G/r)' .
\]
逐阶积分，非负能量可求和。\(R\ge2R_0\) 时由 \((j+1)4^{-j}\le1\)，
\[
          E_R/k^2\le (k^{-2}+2R_0^2)M/R .
\]
因为 \(M=\sum_\ell \|A_\ell\|_2^2G_\ell(kR_0)\)，余下正幂级数逐项被此式控制。\(s>2R\) 迫使 \(r>R\)，(2) 由 647 立即得。

## 三　后轴附近的截断

困难是 \(r\) 很大时仍可能 \(s\) 很小，不能在 647 式 (3) 上直接丢掉同一截面的近场部分。以下保留截断导数的有符号通量。仍以 \(f=\bar p w\)，在室内 \(f=1+e^{ikt}B\)。置
\[
   S=4R_0,\quad F=E_{2R_0}/k^2,\quad
   \chi(t)=\min(1,((t-S)_+/S)^2),\quad
   h(s,t)=-(S-s)_+\chi(t).
\]
下列区域积分均在 \(\Omega\)，用 \(d\lambda=ds\,dt\,d\varphi\)。
用实 Lipschitz 函数 \(h\) 测零流量，得到
\[
 0=\int_{s<S}s\chi\left(\tfrac k2|f|^2+\Im\bar f e^{ikt}B_s\right)
 -\int_{s<S}t(S-s)\chi'\left(\tfrac k2(|B|^2-1)
                                         +\Im\bar f e^{ikt}B_t\right).
\]
第二项利用 \(\Im(\bar f f_t)-k|f|^2/2\) 的精确展开。记
\(P=\int_{s<S}s\chi |f|^2\)。第二括号除以 \(k\) 后至多
\(|B|^2+|B_t|^2/k^2\)，由 \(|f|\le 1+|B|\) 及两次平方和即得。只用该单侧界，因截断导数非负。又 \(t(S-s)\chi'\le4S\)，在 \(s<S,\ S<t<2S\) 有
\[
 \int |B|^2d\lambda\le\frac4S\int_{S/2<r<3S/2}|V|^2\,dx\le4M,
 \qquad \int |B_t|^2/k^2\,d\lambda\le F/S
\]
由球面积分单调性和抛物坐标能量。故
\[
        P/2\le\sqrt{PF}+16SM+4F,\qquad P\le64SM+20F.                \tag{3}
\]
再置 \(Q=\int_{s<S}s\chi\)。以权 \(s\chi\) 对 647 式 (2) 末式作 \(t\) 分部，得
\[
 Q\le \sqrt{QF}+\sqrt{QP}+\frac1k\sqrt{P\,4\pi S}
 \quad\Longrightarrow\quad
 Q\le 2F+3P+4\pi S/k^2 .                                             \tag{4}
\]
第一项用 \(s\le S\le t\)，末项用
\(\int_{s<S}s(\chi')^2/\chi\,d\lambda\le4\pi S\)，在 \(\chi=0\) 时比值记零。此处各积分均不遇近源，因 \(t>S\) 已有 \(r>2R_0\)。

## 四　合并

设 \(\theta\) 是与 \(d\) 的夹角。由 \(\sin^2\theta\,dx=st/(s+t)\,d\lambda\)，在 \(s<S,\ t\ge2S\) 的积分由 \(Q\) 控制。余下 \(s<S,\ t<2S\) 在 \(B_{6R_0}\) 内，计整个球的体积。在 \(s\ge S,\ k^2st\ge1\)，
\[
   \frac{\sin^2\theta}{W_k}
    =\frac{s+4t+16/(k^2t)}{s+t}\le20 ,
\]
由 (2) 或 647，积分至多 \(20F\)。最后 \(s\ge S,\ k^2st<1\) 在半径 \(1/k\) 的轴管内且 \(|z|\ge R_0\)。柱坐标下用 \(\sin^2\theta\le\rho^2/z^2\) 积分得 \(\pi/(k^4 R_0)\)。总和至多
\[
 288\pi R_0^3+192SM+82F+4\pi S/k^2+\pi/(k^4R_0).
\]
代入 \(S=4R_0,\ F\le3R_0M/2,\ kR_0\ge1\)，即得 (1)。

对 646 的单位形状常数 \(b\)，以 \(I\) 的任一与 \(\bar O\) 共有的闭包点为心，若 \(ka\ge1/2\) 取 \(R_0=2b\)，\(M\le72\pi b^2\)。若 \(ka\le1/2\)，直接由 646 §4 包在半径 \(39b\) 内。故 (1) 左侧在全频带至多 \(10^6 b^3\)。小件凸时可取 \(b=a=\operatorname{diam}I\)，允许大件任意非凸。例如大件固定角区内有体积占比下界，即可控制该件总体积，无须知道长宽比或最小内球半径。一般非凸小件高频常数仍受自身形状影响。
