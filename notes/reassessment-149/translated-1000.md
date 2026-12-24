# 第 1000 轮　任意固定件放到大圆旁时的临界角模

[997](threshold-997.md) · [999](window-999.md) · [时间反演与常数](../time-reversal.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　固定真实场的另一种极限

取 \(k=1\)，\(s=U-p\) 为任一真件的散射场，把 U 在实体内补零。写
\[
 \mu=(-\Delta-1)s,\qquad s=\Phi*\mu,\qquad
 A(e)=(4\pi)^{-1}\int e^{-ie\cdot Y}\,d\mu(Y).
\]
源是紧支有限复测度，实际为取相应负号的真壁压力。任取有向正交标架 \((a,e,b)\)，将原点放在半径 R 的圆周上，e 为该点正切。写 \(Y=y_1a+te+y_2b,\ y=(y_1,y_2)\)，定义
\[
 W_{R,m}(x)=R\sqrt{(R+x_1)/R}
  \int_{-\pi}^{\pi}s\big(((R+x_1)\cos\varphi-R)a+
        (R+x_1)\sin\varphi\,e+x_2 b\big)e^{-im\varphi}\,d\varphi .
\]
保留整圈积分，区别于概率平均。令 \(m/R\to\lambda\in\mathbb R\)。在横向投影 \(\operatorname{pr}_{e^\perp}\operatorname{supp}\mu\) 以外的任意紧集上，非临界时
\[
        W_{R,m}(x)\longrightarrow
           \int G_\lambda(|x-y|)e^{-i\lambda t}\,d\mu(Y).
\]
在 \(\lambda=\pm1\) 时有
\[
 W_{R,m}(x)=4\pi A(\lambda e) C_{R,m}
      -\frac1{2\pi}\int\log|x-y|\ e^{-i\lambda t}\,d\mu(Y)+o(1).      \tag{1}
\]
\(G_\lambda,C_{R,m}\) 沿用 997 的归一，空间导数也可在固定紧集取极限。

**证明。** 源点的圆柱坐标为
\[
       \rho'=\sqrt{(R+y_1)^2+t^2},\qquad
       \varphi'=\arctan(t/(R+y_1)),\qquad y_R=(\rho'-R,y_2).
\]
旋转积分变量给出精确式
\[
 W_{R,m}(x)=\int \sqrt{R/\rho'}\,e^{-im\varphi'}
                         K_{R,m}(x,y_R)\,d\mu(Y).
\]
有 \(y_R=y+O(1/R),\ \varphi'=t/R+O(1/R^2)\) 一致。非临界由 997 直接得到，临界用 997 式 (2) 中完整标量。置 \(\sigma=|m/R-\lambda|\)，则
\[
 (R^{-1}+\sigma)|C_{R,m}|
  \le C(R^{-1}+\sigma)\left(1+\log^+\min(R^{2/3},\sigma^{-1})\right)\to0 .
\]
这一步允许任意趋近速度，若只用 \(O(\log R)\) 则不够。

## 二　为什么不能把任意固定对搬成 999

取 \(e=d,\lambda=1\)。光学定理给 \(\Im A(d)=\|A\|_2^2/(4\pi)>0\)，严格性由真声软壁不允许裸束为零。故 (1) 的第一项模必趋无穷。若取 \(m\) 为最接近 R 的整数，主项为 \(\frac23 A(d)\log R+O(1)\)。概率平均的角系数则只是 \(O(\log R/R)\)。997 的临界齐次极限是在归一、总量被迫趋零的条件下取得，本例不能施用该结论消去 \(A(d)\)。

若固定不同对恰好同测，(1) 的标量自动相同。两份对数势在两投影以外的无界分支相等，因为源外投影轮廓的正距保证整个观测圈远离真件（亦可先在固定足够大横向半径验证再延拓）。展开对数核的外部多极矩给
\[
 \int e^{-it}(y_1\pm i y_2)^q\,d(\mu_1-\mu_2)=0
 \qquad(q=0,1,\ldots).
\]
这也是将同一远幅沿复球面的两条过 e 的仿射零线解析延拓的结果。不能推出投影内源相同。例如在平面取非零紧支光滑函数的 Laplace 算子就有外部对数势零。此例只检查势论推理，不是真压力构造。

几何上固定物体只占 \(O(1/R)\) 的方位弧，远小于 999 所用的 \(R^{-1/10}\)。在避开这段短弧的固定角开集，取非零光滑测试支于参考盘内部，已经反驳 997 (1) 的小系数。即使人为让窗宽减至 \(1/R\)，窗的物理导数也不再小。新的精确临界式给出了失败机制，未增加一般排除。停止仅通过移动坐标轴调节 999 的尺度。
