# 第 1540 轮　大体积零区迫使完整壁荷有两个定量实相位

[应用](pair-1540.md) · [远幅控制](uniform-1540.md) · [Danus 原稿](../../experiments/danus/signed-runs/round1540-phase/proposal.json) · [签收](../../experiments/danus/signed-runs/round1540-phase/gateway-01.json)

## 一　不要求外部形状或直径

波数一。K 紧，\(G=\mathbb R^3\setminus K\)。设 U 局部可积，在 K 上几乎处处为零，远处为 \(p=e^{i d\cdot x}\) 加出射场，\(|d|=1\)，并有
\[
       (\Delta+1)U=4\pi q
\]
在全空间成立，q 为紧支有限复测度。散射远幅 \(a\) 满足 \(\|a\|_\infty\le A\)。假定 K 支撑一个非零 \(H^1(\mathbb R^3)\) 函数 w（即 G 内几乎处处为零），且
\(\|\nabla w\|_2\le\|w\|_2\)。任取正偶整数 \(n\ge 8\) 满足 \(A/(n+1)\le4/9\)。则
\[
    \boxed{\displaystyle
    \inf_{\theta\in\mathbb R}
       \|\Im(e^{-i\theta}q)\|_{\rm TV}
        \ \ge\ \frac{1}{384\,[400(n+1)]^{n+1}}.}                 \tag{2}
\]
特别 \(A\le4\) 时取 n 为 8，并放宽得
\(\varepsilon_0=1/(384\cdot4000^9)\)。常数虽小但与直径、壁曲率、谱重数都无关。依赖的是远幅大小，不限于低频或小容量。若有单位球交 K 的体积直接不少于 \(\pi/12\)，也无需试验 w。

## 二　平面波与球面密度

固定 \(\theta\)，写 \(e^{-i\theta}q=L+iB\)，L、B 为实测度。全空间基本解与整出射场唯一性给
\[
 U=p-(e^{ir}/r)*q,\qquad a(\omega)=-\widehat q(\omega),\quad
 \widehat q(\omega)=\int e^{-i\omega\cdot y}dq(y).
\]
首式在几乎处处成立，因 Newton 核对紧支有限荷有局部可积势。故
\(
 2\widehat L(\omega)=-e^{-i\theta}a(\omega)-e^{i\theta}\overline{a(-\omega)}.
\)
于是
\[
 H=(\sin r/r)*L=\int_{S^2} e^{i\omega\cdot x}\widehat L(\omega)
                      \frac{dS_\omega}{4\pi},\qquad
                 |\partial_d^mH|\le A/(m+1).
\]
这里用的是 \(|\omega\cdot d|^m\) 的球平均。H 为实值。在 K 上几乎处处
\[
              F(x):=\sin(d\cdot x-\theta)-H(x)
                         =(\cos r/r)*B(x).                        \tag{3}
\]
这让实壁荷的大小可以完全消去，只保留其单位球 Fourier 数据。

## 三　移动球给出定量体积

归一 \(\|w\|_2=1\)，记 b 为单位球体积。w 在单位球的平移平均 \(\mathcal A w\) 满足
\(\|\mathcal A w-w\|_2\le b^{-1}\int_{B_1}|h|\,dh=3/4\)，用平移差梯度界。另一方面
\[
     |\mathcal A w(x)|^2\le \frac{|K\cap B_1(x)|}{b}
                                      \mathcal A(|w|^2)(x).
\]
积分后 \(\sup_x |K\cap B_1(x)|/b\ge1/16\)，由紧性、平移连续性取到。因此某闭单位球在 K 内至少有 \(\pi/12\) 体积。

任一单位球内 \(1/|x-y|\) 的积分不超过 \(2\pi\)，由逐层取同心球得出。记 \(T=\|B\|_{\rm TV}\)。由 (3)，上述交集内 \(\int |F|\le2\pi T\)。闭子集 \(|F|\le48T\) 至少占 \(\pi/24\) 体积，T 为零时直接用积分。沿 d 切片，投影面积不超过 \(\pi\)，故有一条平行线截得长度至少 \(1/24\)。将轴向长度二分为八段，每段宽 \(1/4\)，其中一段交该闭集长度至少 \(1/192\)。

## 四　高阶导限制

取 \(m=n\) 或 \(n+1\)，使正弦项在所选段中点的 m 阶导数模至少为 \(1/\sqrt2\)。在整个段上
\[
                   |\partial_d^m F|\ge1/\sqrt2-1/8-4/9>1/8 .
\]
在闭子集内取其受限长度测度的两端和等分位点，共 \(m+1\) 个。相邻距至少 \(1/(192m)>1/(200(n+1))\)。实函数 m 阶差商中值定理给某点
\[
 |\partial_d^m F|
   \le48 T\, m! [200(n+1)]^m\sum_{j=0}^m\frac1{j!(m-j)!}
   =48 T [400(n+1)]^m.
\]
这就证明 (2)。\(A\le4\) 的较松特例也可全程取间距 \(1/2000\)。Danus 签收的是此特例。一般 n 的同一证明属于纸笔推广。

一般的低能量试验 \(\|\nabla w\|_2\le L_0\|w\|_2\)，\(L_0\ge1\)，可在半径 \(1/L_0\) 的球中重做。体积、核积分、投影面积分别按半径的三次、二次、二次缩放，48 改为 \(48 L_0\)，间距再除以 \(L_0\)，故 (2) 右边再乘 \(L_0^{-(n+2)}\)。本论证不由近似实相位推断已存在任何精确匹配。
