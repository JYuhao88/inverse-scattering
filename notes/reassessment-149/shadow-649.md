# 第 649 轮　由前向光学峰控制凸包外体积，允许投影有孔

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [646 截面](volume-646.md) · [112 斜轴](../audit-20261212/round-112-tilt.md) · [旧内件容量](../small-inner-capacity.md) · [薄环的一致估计](../large-ring-high-frequency.md)

## 一　定理

以参考件所在的固定球为尺度，\(I\subset B_1\)。设参考件真实散射波 \(V\) 在 \(B_4\setminus\bar I\) 的 \(H^1\) 范数至多 \(C(1+k)^m\)。只在实际实验处要求这一个界。给定 \(0<\alpha<1/2\)，令
\[
             h=k^{-\alpha},\quad P=\pi_d\bar I,\quad
             S=\int_{S^2}|A|^2,\quad C_I=\operatorname{conv}\bar I .
\]
\(\pi_d\) 是向 \(d^\perp\) 的正交投影，\(A\) 为 \(V\) 的远幅，\(E^{+\delta}\) 表 \(\delta\) 开邻域。对任意固定 \(\delta>0,\ N>0\)，在充分高的频率有
\[
 \boxed{\quad S\le4|P^{+4h}|+O_N(k^{-N}),\qquad
       |H\setminus C_I^{+\delta}|\le C_\delta |P^{+4h}|
                                      +O_{\delta,N}(k^{-N}).\quad}   \tag{1}
\]
第一式无需同测。第二式对任意不同同测件成立，\(H\) 是无界公共外域的补。常数及阈值只依赖先给的多项式界、\(\alpha\) 和所示下标。没有要求比较件有界于某个固定球或具有统一边界图。这里投影面积用真实投影，保留投影内孔。

[Lakshtanov–Vainberg 定理 4](https://arxiv.org/pdf/1011.5261#page=5) 给固定非俘获件的四倍几何截面极限上界，并讨论一般件的频率平均。这里不把四倍常数计为新结果。用局部 Fourier 重现给变化几何、一列实际纯束、多项式场强界及有尺度的投影面积，再把全角上界送入唯一性检验。下节到 §4 自行推导。

## 二　局部空间截断及光学公式

取光滑截断 \(\chi\)，在 \(\bar I^{+h/4}\) 为零，在 \(\bar I^{+h}\) 外为一，前二阶导数有一致 \(C_j h^{-j}\) 界。可卷积中间尺度邻域的指示函数构造。内补零后
\[
     F=(-\Delta-k^2)(\chi V),\qquad
     \chi V=\Phi*F,\qquad
     A(\theta)=\frac1{4\pi}\int e^{-ik\theta\cdot y}F(y)\,dy .
\]
源在 \((\bar I)^{+h}\) 的闭包中，\(L^1\) 范数至多 \(C'(1+k)^{m+2}\)。此为同一个场的等效体源，\(V\) 仅在截断为一处恢复。

在投影平面取 \(0\le f\le1\)，在 \(P^{+2h}\) 为一、支于 \(P^{+4h}\)，同样有任意阶 \(C_j h^{-j}\) 导数界。以 \(\widehat f(\xi)=\int e^{-i\xi\cdot X}f(X)dX\) 归一。取 \(\alpha<\gamma<1/2\)，记
\[
        \theta(\xi)=\sqrt{1-|\xi|^2/k^2}\,d+\xi/k .
\]
则
\[
 A(d)=(2\pi)^{-2}\int_{|\xi|\le k^\gamma}
                     \widehat f(-\xi) A(\theta(\xi))\,d\xi
                             +O_N(k^{-N}).                          \tag{2}
\]
对源点 \(y\) 可把相位分成 \(e^{-ikd\cdot y}\)、\(e^{-i\xi\cdot\pi_d y}\) 和
\[
          \exp\left(i(d\cdot y)k
                          (1-\sqrt{1-|\xi|^2/k^2})\right).
\]
末因子在指定盘上可用常数项为一、其余均正次数的 \(\xi\) 多项式逼近到任意负幂，系数有界且次数只依赖目标精度、\(\gamma\)。先展开平方根再展开指数，其参数为 \(O(k^{2\gamma-1})\)。盘内 \(\int|\widehat f|\) 至多 \(O(k^{2\gamma})\)。每个固定多项式项可将积分扩至全平面，因 \(|\widehat f|\le C_j(1+h|\xi|)^{-j}\) 且 \(\gamma>\alpha\)。于是只读取 \(f(\pi_d y)=1\) 和在该点为零的正阶导数。取精度超过源的多项式代价得 (2)。

由 \(d\xi=k^2(\theta\cdot d)\,dS_\theta\) 及 Plancherel，
\[
 \frac{k S}{4\pi}=\Im A(d)\le |A(d)|
             \le\frac{k}{2\pi}|P^{+4h}|^{1/2} S^{1/2}+O_N(k^{-N}).
\]
用 \(2ab\le a^2/2+2b^2\) 得 (1) 第一式。复光学公式不可对任意合成出射波使用。

## 三　向每个分离半空间传播

先有 \(H\subset B_L\) 的一致界。取 [112 §2](../audit-20261212/round-112-tilt.md) 的源集为 \(\bar B_2\)，体源取 \(-F\,dy\)。在该球外的直线上表示正确，\(M\) 仅多项式大。可取该文的间距 \(a=32\) 和 \(d\cdot v\ge24/25\)，因 \(D=4\) 满足倾角条件且指数胜过多项式。最后的投影论证给固定 \(L\)，无需比较件先验上界。

令 \(e\) 单位，\(h_I(e)=\max_{\bar I}e\cdot y\)。对固定 \(\rho>0\)，取
\(U_e=\{x\in B_L:e\cdot x\ge h_I(e)+\rho\}\)。有
\[
       \int_{U_e}(|V|^2+k^{-2}|\nabla V|^2)
                 \le C_\rho S+O_{\rho,N}(k^{-N}).                    \tag{3}
\]
只需考虑 \(\rho<L+1\)。当 \(h<\rho/2\)，对这些 \(x\) 和所有源点 \(y\)，\(|x-y|\ge\rho/2\)，\((x-y)\cdot e/|x-y|\ge\rho/(2(L+2))=:b\)。取球上光滑截断 \(\psi\)，在 \(\theta\cdot e\ge 3b/4\) 为一，在 \(\theta\cdot e\le b/2\) 为零。则
\[
 V(x)=\frac{ik}{2\pi}\int_{S^2}\psi(\theta)e^{ik\theta\cdot x}
                           A(\theta)\,dS_\theta+O_{\rho,N}(k^{-N}). \tag{4}
\]
同一误差也控制 \(k^{-1}\nabla\) 后的等式。为验证，代入体源，在方向 \((x-y)/|x-y|\) 上取极轴，按余弦积分。截断的圆平均在正端邻域为一，在负端邻域为零，分部后正端恰给 \(2\pi e^{ik|x-y|}/(ik|x-y|)\)，中段任意多次分部。随 \(x\) 求导时先在极轴方向的局部光滑标架中求导，有限覆盖和 \(|x-y|\ge\rho/2\) 给一致界，误差仍任意次衰减。对主项在 \(e^\perp\) 作二维 Plancherel，Jacobian 的倒余弦至多 \(2/b\)，频域缩放抵消前面 \(k^2\) 的平方因子。导数多出的单位向量各分量有界。沿 \(e\) 方向积分长度至多 \(2L\)，得到 (3)。

## 四　真实截面代价

设 \(W=H\cap U_e,\ \beta=d\cdot e,\ Z=\partial_e V/(ik)\)。由 [646 §2](volume-646.md)，在这个完整的半空间截断上
\(\int_W\Im\bar u\partial_e u=0\)，故
\[
 \int_W(\beta^2 |V|^2+|Z|^2)
     =\beta^2 |W|+\int_W|\beta p+\beta V+Z|^2 .                      \tag{5}
\]
展开后所需抵消项恰为 \(2\beta\Re\int_W\bar u(\beta p+Z)\)。为使用 (5)，取有限个方向构成单位球网，网距至多 \(\ell=\min(1/8,\delta/(8(L+1)))\)。可先取更密的网，再将各方向朝 \(d\) 或 \(-d\) 略调，使 \(|d\cdot e|\ge\ell/8\) 且保持网距和一致的网点数上界。对任一与凸包距离至少 \(\delta\) 的点，取其最近点支撑法向并用网逼近，支撑高度差至多损失 \((L+1)\ell\)。故令 \(\rho=\delta/2\) 即能用这些 \(W\) 覆盖待估集。把 (3)、(5) 求和，再用 (1) 第一式即得第二式。论证没有伸入未证同场的有界公共分支。

## 五　同尺度的全频率结论

设 \(K\subset B_1\) 是平面 \(z=0\) 内的紧集，三维 Newton 容量零，例如有限条紧光滑曲线的并，允许闭环。对每个 \(\eta>0\)，存在 \(\epsilon>0\)，使所有合法
\[
                I\subset K^{+\epsilon},\qquad z n_z\ge0\ \text{于 }\partial I
\]
与所有 \(|O|\ge\eta\) 的不同合法比较件在全部波数和方向上不同测。方向与平面无关，允许横交、口袋和任意拓扑。参考件并不要求直径趋零。光滑曲线的零容量可由横向对数截断验证，有限段端点另用小球覆盖。一个具体族是平面简单闭曲线的细圆管，此时 \(z n_z=z^2/\epsilon'\) 于半径 \(\epsilon'\) 的管壁。对于垂直入射的环，投影有大孔。[第 6 轮](../audit-20261212/round-six-star.md) 和 [112](../audit-20261212/round-112-tilt.md) 控制投影外部的无界分支，不能直接对该孔的内部下结论。

反证取 \(\epsilon_j\to0\) 的同测列。由容量的外正则性及 [单件小容量定理](../weighted-capacity-one-fifth.md)，有 \(k_j\to\infty\)。高频多项式估计在这批几何上一致。具体使用 [Chandler-Wilde 等定义 1.4 和 §3.2](https://arxiv.org/pdf/1708.08415#page=5) 的乘子证明，按 [旧稿对常数的核算](../large-ring-high-frequency.md) 固定 \(R_0=2,R_1=4,R=10\)。所有足够靠后的壁都在 \(B_2\)，乘子 \(Z=z e_z\) 在壁上有 \(Z\cdot n\ge0\)。阈值只用共同的径向截断、Poincaré 及乘子常数，不用小管内径或壁图。给入射加固定截断使出射未知量在壁上为零，强迫在 \(5<r<7\)，范数 \(O(1+k)\)，故 \(B_4\) 内散射波有一致 \(H^1\) 多项式界。§§1–4 在这里把支撑球从 1 改成略小于 2 的固定数即可，截断仍支于 \(B_2\)。

由平面投影不增面积，\(|P_j^{+4h_j}|\to0\) 对变化的 \(d_j\) 也成立。具体可用无穷小平方和的有限开球覆盖 \(K\)，投影后仍有同样的半径界，充分小的膨胀被放大两倍的覆盖吸收。零 Newton 容量蕴含二维 Hausdorff 测度零，也可直接反证。若平面面积正，在 \(K\) 上归一化面积测度有有限的 \(1/|x-y|\) 能量，矛盾。由 (1)，填充体在任意固定凸包膨胀以外的体积趋零。又 \(C_{I_j}\) 在厚 \(2\epsilon_j\) 的平板内，令 \(\delta\downarrow0\) 得 \(|H_j|\to0\)，与 \(|O_j|\ge\eta\) 矛盾。

与 [已有小容量内件](../small-inner-capacity.md) 比较，此处比较件可随实验变化，没有统一净空、曲率或既定支撑片，代价是该全频推论对参考体的平面极限要求。高频式 (1) 自身无需平面或容量条件，允许有任意投影空洞。若 \(H\) 几乎全在参考件凸包内，仍缺一般结论。
