# 第六十二轮　指定行波在差室内的散射强度

[本轮报告](round-sixty-two.md) · [早期半体积界](../traveling-chamber-scattered-mass.md) · [第 30 轮两相检验](round-thirty-audit.md) · [矩阵证书与反模型](round-sixty-two-disk.md)

## 1　只算一次正问题就能用的判据

固定任意 \(k>0\)、实单位方向 \(d\)，入射 \(p=e^{ikd\cdot X}\)。两非空有界连通光滑三维声软域各自外域连通，总场在实体壁上为零，散射场满足 Sommerfeld 出射条件。设全方向复远场相同。记 \(G\) 为公共外域无界分支，\(K_c=\mathbb R^3\setminus G\)。在任一参考体 \(D\) 外记总场 \(U=p+s\)，令 \(\Omega\) 为 \({\rm int}(K_c)\setminus\bar D\) 的任一非空连通分支，\(V=4\pi^4/(3k^3)\)。则
\[
 \boxed{\quad \int_\Omega |s|^2>\frac75 V,\qquad
 \int_\Omega (|s|^2-\tfrac12)_+>
       \max\left(\frac{|\Omega|}{27},\,\frac{V}{5}\right).\quad}       \tag{1}
\]
第一条提高了第 30 轮的 \(11V/8\)。第二条特意使用阈值 \(1/2\)。原来仅由总量超过半体积得到正部非零，方向能量估计虽能给出绝对常数，但随室变大，其保证的正部**比例**可以趋零。本轮比例下界与室大小无关。

若另一体不含于 \(D\)，由光滑域的正则开性，另一体有开片在 \(\bar D\) 外，因而至少有一室。于是
\[
 \int_{\mathbb R^3\setminus\bar D} (|s|^2-\tfrac12)_+\le V/5
 \quad\Longrightarrow\quad\text{所有同测体均含于 }D .                \tag{2}
\]
散射振幅一致衰减使左边只有有界支撑。在两侧均满足测试或参考体体积 \(\le 2.008V\) 时推出唯一性。后一情形若真包含，交换参考侧就会得到体积至多 \(|D|\) 的差室，违反[上一轮体积界](round-sixty-one-volume.md)。单边测试自身不排除真子体。测试使用参考体的正问题散射场，不能直接以一份远场的模平方替代。

由外部 Rellich、延拓和壁迹连续性，\(U\) 在 \(\partial\Omega\) 为零。各实相截去绝对值小于 \(\epsilon\) 的部分得到紧支 \(H^1\) 逼近，故 \(U\in H^1_0(\Omega)\)。两个实相在室内独立，否则实线性关系延拓到参考体的整个连通外域，与沿 \(d\) 方向的入射振荡及散射衰减矛盾。以下计算仅使用室内 Dirichlet 本征函数及同一个指定行波。既不要求室边界光滑，也不限定夹层重数。第 3 节甚至不要求两个实相独立。

## 2　旋转到等体积符号区

以尖括号表示室平均。置 \(D_0=\partial_d/k,\ W=|\Omega|/V\)，并令
\[
 w(y)=\frac2{(1-y)\sqrt{27y}},\quad
 w(t)=W-1,\qquad w(a)=W/2,\qquad 1/3<a<t<1 .
\]
参数存在由 \(W>2.008\) 保证。任一实相正负两符号区各占至少一个比较球体积。事实上每非零实相与正基态正交，故变号。符号部 \(f\) 是本符号区的零迹函数且 Rayleigh 商为 \(k^2\)。例如用室内紧支逼近 \(g_j\to u\)，取 \(\min((g_j)_+,(u-\epsilon)_+)\)，先传 \(j\) 再传 \(\epsilon\) 即可。设符号区体积 \(bV\)，定义
\[
 B=\frac{\int\nabla f(\nabla f)^t}{k^2\int f^2},\qquad y=d^t B d .
\]
补零后沿任意方向导数恒为零会迫使函数恒为零，故 \(B\succ0\)，且迹为一。把 \(f\) 的自变量乘以 \((\det B)^{1/6}B^{-1/2}\) 后应用 Faber–Krahn，得到
\[
 \frac{y(1-y)^2}4\ge\det B\ge \frac1{27 b^2}.
\]
首个不等式在以 \(d\) 开头的正交标架用 Hadamard。这给出 \(b\ge1,\ y\le w^{-1}(b)\)，选递增支。因此所有符号部有 \(y\le t\)，占室至多一半的有 \(y\le a\)。

同时旋转 \(U,p,s\) 使 \(U\) 的第一实相 \(u\) 的正负区等体积。非零实相在连通室内解析，其零集体积为零，故符号区体积连续且转过半周交换。记第二实相为 \(v\)，其较小符号区为 \(\Sigma\)，两区等大时任取。令
\[
 Z=(u,v),\quad J(u,v)=(-v,u),\quad H=J D_0 Z,\quad
 A=\int_\Omega u^2+\int_\Sigma v^2 .
\]
用 \(P_0,S_0\) 表示旋转后入射和修正的实二向量，则
\[
 \int_\Sigma |Z|^2\le A,\quad \int_\Sigma |H|^2\le a A,\quad
 \int_\Omega |H|^2\le a A+t\left(\int_\Omega |Z|^2-A\right).
\]
两个同频实模态的 \(\int_\Omega u D_0 v=0\)，用 \((d\cdot X)v,(d\cdot X)u\) 交叉测试再分部积分即得。这里必须在整室运算。由 \(D_0P_0=JP_0\) 得 \(\int S_0\cdot H=\int P_0\cdot Z\)。记 \(R_0=S_0-H/t\)，则
\[
 \begin{split}
 (1+t)\int |s|^2-|\Omega|
 &=t\int |R_0|^2+\int|Z|^2-\tfrac1t\int |H|^2\\
 &\ge t\|R_0\|^2+(1-a/t)A,\\
 \sqrt{|\Sigma|}&\le(1+\sqrt a/t)\sqrt A+\|R_0\|.
 \end{split}
\]
末式在 \(\Sigma\) 由入射的模恒一得到。加权 Cauchy 给出
\[
 (1+t)\int |s|^2-|\Omega|\ge|\Sigma|\frac{t-a}{1+t+2\sqrt a}.           \tag{3}
\]
没有在单个符号区假设两个模态正交。

### 常数的手算复核

只需验证 \(1+w(t)+(t-a)/(1+t+2\sqrt a)>1.4(1+t)\)。由对数求导 \(w\) 严格凸，\(w'=w(1/(1-t)-1/(2t))\)。在 \(t\le .47\) 和 \(t\ge .60\) 时省掉增益也够，端点上 \(w(.47)>1.059,\ w'(.47)<.88,\ w(.60)>1.242,\ w'(.60)>2.06\)。

在中间两段 \([l,r]\) 取 \(y(t)=1/3+b(t-1/3)\)。令
\[
 f(x)=1-w(x)^{-2}=(3x-1)^2(4-3x)/4,\qquad
 f(a)/f(t)=g(W)=(W+2)(W-1)^2/W^3.
\]
\(g\) 递增，\((4-3t)/(4-3y(t))\) 递减。下表直接以有理数代入，涉及平方根的比较两边均正。

|区间|\(b\)|\(W\) 上界|\(g(W)\) 上界|\(g(W)(4-3l)/(4-3y(l))\) 上界|
|---|---:|---:|---:|---:|
|.47 至 .55|.73|2.154|.554|.532|
|.55 至 .60|.745|2.243|.581|.544|

末列都小于 \(b^2\)，故 \(a<y(t)\)。两段的 \(\sqrt{y(r)}\) 分别小于 .71 和 .73，所以增益分别超过 \(.09(t-1/3)\) 和 \(.083(t-1/3)\)。第一段用此下界后，左减右在 .527 的值超过 .00055，斜率绝对值小于 .004，支撑切线在全段为正。第二段在 .55 处值为正且导数为正。另有[独立有理分区校验](../../experiments/certify_balanced_sign.py)。

## 3　为何接近半体积时仍须大幅振荡

这一节对任意非空有界开集的任意复 Dirichlet 模态成立。记
\[
 B=2U/p-1=x+iy,\quad R=(s-iD_0 U)/p=B-\tfrac i2 D_0 B,\quad
 E=|s|^2-\tfrac12=(|B|^2-1-2x)/4,\quad
 P=\langle E_+\rangle,\quad N=\langle E_-\rangle,\quad m=P-N .
\]
这里 \(m\) 是平均超额，与拼接维数无关。弱方程以 \(U,(d\cdot X)U\) 测试，第二式取虚部，再用零迹分部积分，得 \(\langle\bar U D_0 U\rangle=0\)。又有 \(\langle\bar p D_0U\rangle=i\langle\bar p U\rangle\)。故
\[
 2m=\langle |R|^2\rangle+k^{-2}\langle|\nabla_{d^\perp}U|^2\rangle .   \tag{4}
\]
当 \(m\) 小时，\(D_0 B=-2i B+2i R\) 限制 \(B\) 接近匀速旋转。更精确地，对实光滑且梯度有界的 \(h\)，复合函数 \(h(B)-h(-1)\) 有零迹。记 \(\mathcal A=y\partial_x-x\partial_y\)，则
\[
 |\langle\mathcal A h(B)\rangle|\le
 \sqrt{\langle |R|^2\rangle\langle|\nabla h(B)|^2\rangle}.             \tag{5}
\]
取 \(u=x^2+y^2,\ H=1+u,\ h=y(2-u+x)/H\)，直接微分得
\[
 \mathcal A h=\tfrac12+\frac{2+4x}{H}E,\quad
 1-\sqrt5\le\frac{2+4x}{H}\le1+\sqrt5,\quad
 |\nabla h|^2\le11/4+8E_- .                                             \tag{6}
\]
中间一式由配方。下面核验末式。令 \(r=\sqrt u,\ a_0=(2-u)/H,\ b_0=-1+3(1-u)/H^2\)，则极坐标中的径向与单位切向导数为
\[
 b_0\sin\theta+r\sin(2\theta)/H^2,\qquad
 a_0\cos\theta+r\cos(2\theta)/H .
\]
当 \(r\ge1\)，两槽各用 \((v+w)^2\le c v^2+c w^2/(c-1)\)，分别取 \(c=19/16,2\)。平方和至多 \(\max((19/16)(11/8)^2,2)+\max(19/48,1/2)<11/4\)。当 \(3/5\le r\le1\)，梯度模至多 \(\max(1,a_0)+r/H\le28/17\)。当 \(r\le3/5\)，直接展开得
\[
 |\nabla h|^2=\frac{2-4(2-u)E}{H^2}
 +\frac{y^2}{H^4}[-12(2-2u-u^2)-4x(8+u-u^2)-4x^2(2+u)].
\]
中括号至多 \(33r-12(2-2u-u^2)\)，在 \(r\le1/2\) 为负，在余段不超过 6。用 \(2/(5/4)^2+6(9/25)/(5/4)^4<11/4\) 即得。

由 (4) 至 (6)，
\[
 \tfrac12\le\sqrt{2(P-N)(11/4+8N)}+(\sqrt5-1)P+(\sqrt5+1)N .
\]
若 \(P\le1/27\)，先把 \(P\) 增至 \(1/27\)。根式对 \(N\) 为凹，零处右导数小于 \(-5\)，故右端在 \(N=0\) 取最大值 \(\sqrt{11/54}+(\sqrt5-1)/27<1/2\)，矛盾。

**近等号极限。** 任意序列若 \(m\to0\)，则 \(\liminf P\ge 1/(2\pi)\)。令 \(f(z)=(1/2-|z-1|^2/4)_+\)，其 Lipschitz 常数为 \(1/\sqrt2\)。对 \(f(e^{it}z)\) 的光滑逼近用 (5)，在 \(-\pi\le t\le\pi\) 积分得 \(|\langle f(e^{it}B)\rangle-N|\le |t|\sqrt m\)。圆周平均
\[
 F(v)=\frac1{2\pi}\int_{-\pi}^{\pi}(1-v+2\sqrt v\cos t)_+/4\,dt
\]
关于平方半径 \(v\) 凸。在部分弧上令 \(\alpha=\arccos((v-1)/(2\sqrt v))\)，则
\[
 4\pi F'=-\alpha+\sin\alpha/\sqrt v,\qquad
 4\pi F''=\frac{(v+1)^2}{8v^{5/2}\sin\alpha}
             -\frac{\sin\alpha}{2v^{3/2}}\ge0 .
\]
全弧和空弧部分为仿射，端点斜率相接。由 \(\langle B\rangle=\langle R\rangle\) 及 (4)，\(\langle |B|^2\rangle=1+4m+2\langle x\rangle\to1\)。Jensen 给 \(N\ge F(\langle |B|^2\rangle)-(\pi/2)\sqrt m\)，传极限即得。这里没有假定这种序列能由真实散射场实现。

## 4　保留横向能量，得到 \(V/5\)

回到有独立两相的室，使用第 2 节的 \(t\)。置 \(x=1-t,\ \beta=t/(1+t),\ A^2=\langle |U|^2\rangle,\ A\ge0\)。按符号区相加得 \(\langle|D_0U|^2\rangle\le t A^2\)。故 (4) 的 \(\langle|R|^2\rangle\le2(P-N)-x A^2\)。在 (5) 中用 Young 界
\[
 \sqrt{\langle|R|^2\rangle(11/4+8N)}
 \le\tfrac{13}4\langle|R|^2\rangle+(11/4+8N)/13.
\]
使用 \(\sqrt5<9/4\)，\(N\) 的系数至多 \(-13/2+8/13+13/4<0\)，故
\[
 \tfrac{31}4 P\ge \tfrac{15}{52}+\tfrac{13}4 x A^2.
\]
另一方面 \(U,D_0U\) 整室正交，两者与 \(p\) 的配对模相同。Bessel 不等式给 \(|\langle\bar p U\rangle|\le\sqrt\beta A\)，因此 \(P\ge m\ge1/2-\beta+(A-\sqrt\beta)^2\)。乘四加到上式，关于 \(A\) 极小化，用
\[
 \tfrac{13}4 x A^2+4(A-\sqrt\beta)^2\ge52x\beta/(16+13x)
\]
得到
\[
 P\ge\frac{480+4518x-1547x^2}{611(16+13x)(2-x)} .
\]
有 \(W>(187+639x)/(500x)\)，因为 \(t(.652-.278t)^2\) 在 \([0,1]\) 上的最大值是 \(4(.652)^3/(27\cdot .278)<4/27\)。清分母后 \(WP>1/5\) 所需的差为
\[
 89760-803614x+1986713x^2-194233x^3>0,
\]
由 \(0<x<2/3\) 及 \(803614^2<4\cdot89760\cdot1857000\) 即得。

## 5　核验边界

* [等体积符号区](../../experiments/danus/signed-runs/round62-balance/185cc40f83751bc8.md)的[初稿](../../experiments/danus/signed-runs/round62-balance/original/verification.json)因未逐一标明体积前驱且常数证明仅给计算步骤被退回。修订补齐前驱和两段凸性手算。
* [临界正部和极限](../../experiments/danus/signed-runs/round62-critical/017a55c8595ec2e6.md)与[五分之一球](../../experiments/danus/signed-runs/round62-fifth/32730c813c7bce90.md)获 Danus 独立文字审查。正部估计还经独立代理重算，保留负部并细分三段梯度界后把初始 \(1/40\) 提高为 \(1/27\)。
* [Lean4](../../InverseScattering/BalancedSign.lean)核验配方、加权行列式、角向等式、横向预算与消元、两个末端多项式等标量步骤。复合函数、变分、Faber–Krahn、极限和全部物理应用保留书面证明。
