# 第十三轮　两极的近端证书与绕行

[总报告](round-thirteen.md) · [整圆系数](round-thirteen-window.md) · [外段整数证书与独立区间核算](round-thirteen-axis.md) · [通路如何排除匹配](round-thirteen-shield.md)

## 1　极轴旋转不变性带来的问题

内纬度证明把入射余弦和开口余弦当成两个独立变量。极限方向为 \(d=\sigma y,\ \sigma=\pm1\) 时只有 \(\eta=y\cdot x/r\) 一个角变量。固定单位球、\(k=\pi\)。以下 \(F(r,\eta)\) 是球总场，\(P(r,\eta)\) 是边界点 \(y\) 的出射 Poisson 核，\(q=\partial_r F(1,1)\)，\(T=k\|P^\infty\|^2\)。实际入射方向在每次比较中固定。对一切 \(T|c|^2=\Im(c\bar q)\)，若 \(F+cP=0\)，必有
\[
       S=T|F|^2-\Im(\bar F P q)=0 .
\]
检验整个响应圆的好处是无需反求某个具体薄壳的共振参数。

在 \(x=r y\) 上，\(\sigma S>0\) 对 \(1<r\le23/20\) 成立。[Danus 通过的有理数证明 f8049371e158f35f](../../experiments/danus/signed-runs/round13-nearproof/f8049371e158f35f.md)包含系数表和逐项递推。[第一稿退回](../../experiments/danus/signed-runs/round13-nearproof/original/verification.json)指出单给计算流程与最终断言不足以用文本核查。修订后只需一个有理包围盒。另将短表全部 130 项用精确分数独立复算，见[脚本](../../experiments/near_axis_table.py)与[远端回执](../../experiments/devcloud/20261212T102501Z-d1683cf0/run.log)。

## 2　处理 Poisson 核的奇性

置 \(s=r-1,\ h_\ell=h_\ell^{(1)}\)，\(R_\ell=h_\ell(kr)/h_\ell(k)\)。由有限 Hankel 多项式，\(|z h_\ell(z)|^2=\sum_{p=0}^\ell c_p z^{-2p}\)。对径向方程取模方的三阶方程可得
\[
 c_0=1,\qquad c_{p+1}=\frac{(2p+1)(\ell(\ell+1)-p(p+1))}{2(p+1)}c_p .
\]
所有系数非负，末项是 \(((2\ell-1)!!)^2\)。故 \(|R_\ell|\ge r^{-\ell-1}\)。相位从零起，按 Wronskian 导数为 \(k/|krh_\ell(kr)|^2\le k\)。在本段沿轴取实部，
\[
 \Re P\ge \frac{\cos(ks)}{4\pi}\sum_{\ell\ge0}(2\ell+1)r^{-\ell-1}
 =\frac{(2+s)\cos(ks)}{4\pi s^2}>\frac7{16\pi s^2}.
\]

令 \(w_\ell''=(\ell(\ell+1)/(1+s)^2-k^2)w_\ell\)，初值 \(w_\ell(0)=0,w_\ell'(0)=1\)。写
\[
 \begin{aligned}
 a_\ell&=\frac{(2\ell+1)(i\sigma)^\ell(-i)}{k h_\ell(k)},&
 b_\ell&=\frac{2\ell+1}{4 k^2|h_\ell(k)|^2},\\
 q&=\sum a_\ell,& T&=\sum b_\ell,\\
 qA&=\sum a_\ell\frac{w_\ell/s-1}{s^2},&
 B_0&=\sum b_\ell\frac{w_\ell/s-1}{s^2}.
 \end{aligned}
\]
球谐展开、径向 Wronskian 及 \(k=\pi\) 给出这些法向系数，特别是 \(\Im R_\ell\) 在起点的导数为 \(1/(k|h_\ell(k)|^2)\)。于是
\[
 F/q=\frac{s}{r}(1+s^2A),\qquad \Im P=\frac{s}{r}(T+s^2B_0),
\quad
 \frac{r S}{s|q|^2}=s^2\Re P\Im A+
 \frac{s^3}{r}\big[T(\Re A+s^2|A|^2)-B_0(1+s^2\Re A)\big].                  \tag{1}
\]

## 3　精确分数检查

在 \(|s|\le2/5\)，沿复线段迭代 Volterra 积分，\(|w_\ell(s)/s|\le\exp(2(\ell+5)/3)\le2^{\ell+5}\)。令 \(u_\ell=(22/7)^\ell/(2\ell-1)!!\)，则 \(|a_\ell|\le(2\ell+1)u_\ell,\ b_\ell\le(2\ell+1)u_\ell^2\)。保留 \(\ell=0,\ldots,21\)。上界和
\[
 \sum_{\ell<22}(2\ell+1)(u_\ell+u_\ell^2)2^{\ell+5}<42000,\qquad
 2\cdot45u_{22}2^{27}<2\cdot10^{-6}
\]
分别由正有理数递推和后续公比小于 \(1/2\) 控制。第二个数单独控制 \(q,T\) 各自的尾项。对 \(qA,B_0\) 以 \(20s/3\) 的幂展开至 24 阶，Cauchy 余项加未计入的模态总误差分别小于
\[
 \frac{42000(3/8)^{25}+2\cdot10^{-6}}{(2/5)^2(1-3/8)} < 4\cdot10^{-5}.
\]
用 Machin 公式的交错级数包围 \(\pi\)，按 \(D_0=i,D_1=1+i/k,D_{\ell+1}=(2\ell+1)D_\ell/k-D_{\ell-1}\) 得 \(D_\ell=kh_\ell(k)\)。下表是保留多项式的系数乘 \(10^4\)，每格误差严格小于一单位。末行对各次幂分别成立。

| 次幂 | 正极 \(\Re(qA)\) | 正极 \(\Im(qA)\) | 负极 \(\Re(qA)\) | 负极 \(\Im(qA)\) | \(B_0\) |
|---:|---:|---:|---:|---:|---:|
|0|18264|18106|99506|−72105|−6492|
|1|−4181|−1843|−10614|−5478|−6541|
|2|249|858|479|212|1198|
|3|−41|−276|−236|300|−191|
|4|0|58|45|−62|42|
|5|3|−12|−4|13|−9|
|6|−1|2|0|−3|2|
|7|0|0|0|1|0|
|8 至 24|0|0|0|0|0|

相同尺度下两极 \(q\) 的四个坐标与 \(T\) 为 \(5844,-3538,-17476,66035,30455\)，每项亦小于一个单位误差。正负项分别求和，连同余量给 \(|A|<4,\ \sigma\Im A>0.9,\ |B_0|\le1.34,\ 3\le T\le3.1\)。故 (1) 方括号模小于 16，带符号全式大于 \(7\cdot0.9/(16\pi)-16(3/20)^3>0\)。

[另一份 Arb 脚本](../../experiments/certify_window_poles_near.py)使用 37 个模态和 59 个系数，细分 100 个闭区间。最初脚本检查绝对值，修订后直接检查 \(\sigma\Im A\) 和更强的余量。[两侧下界](../../experiments/devcloud/20261212T102024Z-d5487cec/run.log)分别大于 0.4350 和 0.1267。两个算法的覆盖均到 \(23/20\)，与外段相接。此处所有有限运算另受解析余项控制。没有把执行日志当作 Lean 证明。

## 4　如何绕过轴上孤立零点

取 \(x=1/r\) 作标量自变量。外段对
\[
 W=\Im\big[(F_xP-FP_x)\overline{(F_\eta P-FP_\eta)}\big]
\]
的检验只需在 \(\eta=1\) 上成立。若 \(F+cP=0\) 且 \(W\ne0\)，必有 \(P\ne0\)，实二维变量 \((x,\eta)\) 中 \(F/P\) 的实雅可比可逆。这里仅用非零性，按行列顺序取雅可比时符号可能相反。角端点存在解析延拓，故该零点在 \(\eta\le1\) 的子午半平面也孤立。可在小半圆上绕开，不能据此声称极点处角坐标是球面光滑坐标。每段紧轴只有有限个这样的点，远处入射模一而余项衰减。因此从第一段的非零点至无穷远有一条非零路径。

对固定光滑参考体用[遮挡引理](round-thirteen-shield.md)。对收敛中的参考体与入射方向，[变动参考面的证明](round-thirteen-envelope.md)改用最远半径与全角正界，直接避开补孔步骤。
