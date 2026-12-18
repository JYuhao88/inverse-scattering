# 第 660 轮　由峰圈的逐点定位强迫内壁曲率能量

[659 的几何和场条件](peaks-659.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　结论

沿用 \(D_m,f,\epsilon,P_m,F\)。若原题同测且 \(\bar O\subset\bar D_m\)，不论哪一束、哪一个正频率，对 \(\Sigma=\partial O\) 有
\[
                  \int_\Sigma |H|^2\,dS\ \ge\ c(f,\epsilon)m^3.                \tag{1}
\]
\(H\) 为两主曲率之和。没有拓扑亏格、星形、内壁面积和二阶图界。结论对充分大 \(m\) 成立，等号同域也满足这个必要下界。特别排除内壁 Willmore 能量为 \(o(m^3)\) 的所有严格嵌套序列。这里只用 659 的物理结论，以下为欧氏几何证明。

## 二　局部面积经曲率付出的代价

令 \(\delta=m^{-2}, u=F(x/|x|)-|x|\)，\(\theta\) 为极角。在赤道带 \(\pi/4<\theta<3\pi/4\)、\(|u|<b\) 取固定小 \(b<\min(\epsilon,\min F/2)\)。在 \(\Sigma\) 有
\[
     0\le\epsilon(1-\cos(m\theta))\le u,\qquad v^2\le C\delta u,
       \quad v=\theta-2\pi j/m
\]
其中取最近格点。此带内 \(\Sigma\) 不过格点中垂角。故 \(v\) 在所用曲面邻域上光滑，导数即 \(\theta\) 的导数。该区内 \(\nabla v,\nabla u\) 及二阶导数一致有界，二梯度一致独立，因为 \(\partial_r u=-1,\partial_r v=0,|\nabla v|=1/r\)。对任意二维切平面 \(T\) 有 \(|\nabla_T v|^2+|\nabla_T u|^2\ge c_0>0\)。可在整个包含带预先选一个这样的 \(c_0\) 再缩小 \(b\)。

取大常数 \(A\)，令 \(w=A\delta+u\)，
\[
 Y=\frac{v\nabla v}{w^2}-\frac{\nabla u}{w},\qquad
 w^2\operatorname{div}_T Y=
 |\nabla_Tv|^2+|\nabla_Tu|^2
 -\frac{2v}{w}\nabla_Tu\cdot\nabla_Tv+
 v\,\operatorname{tr}_T D^2v-w\,\operatorname{tr}_T D^2u.
\]
因 \(|v|/w\le C/\sqrt A\)，先取大 \(A\)，再取小 \(b\)，最后取大 \(m\)，得 \(\operatorname{div}_T Y\ge c/w^2\) 且 \(|Y|\le C/w\)。取非负光滑截断 \(\chi\) 支在带内，在 \(\pi/3\le\theta\le2\pi/3, |u|\le b/2\) 为一。这一截断与 \(m\) 无关。向量场 \(\chi^2Y\) 只需在 \(\Sigma\) 邻域有定义，带内避开格点中垂角及 \(w=0\)，其余用零。由闭面第一变分与 Young 不等式，
\[
 c\int_\Sigma\frac{\chi^2}{w^2}
 \le C\int_\Sigma\left(\frac{\chi^2|H|}w+\frac{\chi|\nabla\chi|}w\right),
 \qquad
 \int_\Sigma\frac{\chi^2}{w^2}
 \le C'\left(\int_\Sigma H^2+|\Sigma|\right)\le C''\int_\Sigma H^2 .          \tag{2}
\]
最后一步对位置场用 \(2|\Sigma|\le(\max F)\sqrt{|\Sigma|\int H^2}\)。各带外的带权被积函数均取零。

## 三　逐点计数

对 \(z\in\Sigma,\ R>0\)，有局部估计
\[
 2\pi\le 2R^{-2}|\Sigma\cap B_R(z)|+\tfrac18\int_{\Sigma\cap B_R(z)}H^2 .       \tag{3}
\]
这是 Simon 单调性方法中的局部估计，参见 [Kuwert、Lamm、Li，第 22 页](https://ems.press/content/serial-article-files/8177#page=22)。这里直接核对常数。令 \(X=x-z,\rho=|X|\)，在 \(\rho<R\) 用 \(X(\rho^{-2}-R^{-2})\)，外面置零。切散度为 \(2|X^\perp|^2/\rho^4-2/R^2\)，挖掉半径趋零的小球给内边界通量 \(-2\pi+o(1)\)，由光滑嵌入的切平面展开。法向项的模至多 \(|H||X^\perp|/\rho^2\)，用 \(ab\le 2b^2+a^2/8\) 吸收。半径先取正则值再从下逼近。

取极角在 \([5\pi/12,7\pi/12]\) 的峰圈，数目至少 \(cm\)。各圈长有正下界，可在每圈选 \(c'\delta^{-1}\) 个点，相互欧氏距离大于 \((2C_0+4)\delta\)，其中 \(C_0\) 为 659 式 (1) 常数。不同圈因极角差及半径下界至少相距 \(c''/m\)。对每个点取距离至多 \(C_0\delta\) 的最近壁点 \(z\)。所得 \(B_\delta(z)\) 两两不交，落在 \(\chi=1\) 且 \(u\le C\delta\) 区。将 (3) 求和，面积项由 (2) 控制，得到 (1)。

## 四　为何不能直接解掉最后一束

此论证对比的是内壁可用曲率和外层峰圈数。没有由物理同测推出与之相斥的曲率上界。甚至平滑同形缩小 \(D_m\) 可任意靠近所有峰点，且曲率平方积分缩放不变。这些缩小件仅说明位置和曲率条件允许严格嵌套，未实现任何同测。不能把几何必要条件再当成第二条独立物理方程。
