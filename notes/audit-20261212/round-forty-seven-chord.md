# 第四十七轮　沿长弦读取相位，消除凸比较体的剩余入射角

[总报告](round-forty-seven.md) · [上轮的角度缺口](round-forty-six-angle.md) · [一般几何的矩阵检验](round-forty-seven-matrix.md) · [弱星形扩展](round-forty-seven-oscillation.md)

[离散读数 d12671694664cff1](../../experiments/danus/signed-runs/round47-chord/d12671694664cff1.md) · [核验 07eef5b7354ac082](../../experiments/danus/signed-runs/round47-chord/verification.json) · [凸体与严格裕量 b69bba59e4d966d6](../../experiments/danus/signed-runs/round47-convex/b69bba59e4d966d6.md) · [核验 95946b4b962521f1](../../experiments/danus/signed-runs/round47-convex/verification.json)

## 1　要排除的匹配

保留任意固定 \(k>0\)，把坐标乘以 \(k\)。两非空有界连通光滑三维域 \(D,O\) 各自外域连通，使用同一束 \(p=e^{id\cdot x}\)，实单位方向 \(d\)，总场零迹，散射场出射，比较全方向的复远场。写 \(x=(x',t)\)、\(d=(d',d_t)\)，\(b=|d'|\)。牛顿容量核为 \(1/r\)。

**定理。** 任给固定 \(B>0\)，设 \(\bar D\) 在半径 \(B\) 的直管内，轴向跨度 \(L\) 任意，并且
\[
 \sup_{j\in\mathbb Z}\operatorname{cap}(\partial D\cap\{|t-j|\le2\})\le\eta .
\]
当 \(\eta\) 充分小，仅依赖 \(B\)，对任意凸比较体 \(O\) 和任意实入射方向，同测必有 \(D=O\)。比较体没有厚度、大小上限或位置要求。两个候选均无谱重数假设。

[上轮同相配对](round-forty-six-transfer.md)对任意复列成立，但需要全覆盖的保高度光滑映射和跨尺度条件。本次只读取外壁上连续一段整数高度的值。允许相邻读数点横向位置突变，不对目标点求导。代价是把指定平面波及其误差带入估计。

## 2　怎么找到这些读数

[几何前驱](../../experiments/danus/signed-runs/round46-coupling-star/49b7c32f6fc8f5ab.md)已保证不同同测体必有 \(\bar D\subset O\)。取真实内壁源 \(Q=\partial_{\nu_D}U_D\,dS\)，\(F=\Phi*Q,\ \Phi=e^{ir}/(4\pi r)\)。两壁上都有 \(F=p\)。

先取 \(W=\max_{\bar O}|x'|\ge100(1+B)\)。从实现 \(W\) 的点连接到 \(\bar D\) 中轴距至少 \(L/2\) 的点，前四分之一的线段在 \(\bar O\) 内，轴向跨度至少 \(L/8\)，横向距离至少 \(W/2\)。一般严格嵌套比较体只需存在这样一条轴向跨度至少 \(L/10\) 的线段。

在这段弦的每个整数高度，沿水平且垂直于 \(d'\) 的直线，朝横距不降的一侧取闭比较体的最后一点 \(Y_j\)。读数保持弦上的相位。于是 \(R=W,\ T=2+L\)，且
\[
  Y_j=(X_j,j),\quad R/2\le |X_j|\le4R,\quad
  p(Y_j)=e^{i(\alpha j+\beta)},\qquad |\alpha-d_t|\le K b R/T .
\]
由[单层估计](round-forty-six-channel.md)在任一远端壁点有 \(1\le C_B\eta\sqrt{T/W}\)，故只需处理 \(T\) 充分大，此时读数至少有 \(T/30\) 个，且可取 \(K=40\)。误差不超过 \(1/4\) 时同理。以下允许任意固定比例的连续整数读数。

## 3　近似同测也需要付出误差

取任意光滑复壁源 \(Q\)。设 \(F-p\) 在内壁上的限制有范数至多 \(\epsilon\) 的 \(C^1\) 延拓，定义在半径 \(B+2\) 的直管上，并且 \(|F-p|\le\epsilon\) 于所有 \(Y_j\)。则
\[
 \boxed{\quad \epsilon\ge \frac{c}{1+\log_+(T/R^2)} .\quad}             \tag{1}
\]
这里 \(\log_+ x=\max(0,\log x)\)。只需考虑 \(\epsilon\le1/4\)。以[上轮分段记号](round-forty-six-channel.md)取 \(Q_j=\chi_j Q,\ b_j=\|Q_j\|_{H^{-1}}\)，则 \(\sum b_j^2\le C\eta T\)，每段测 \(C^1\) 函数的代价为 \(C\sqrt\eta b_j\) 乘其范数。保留长度与 \(T\) 可比的读数串。写
\[
 h=R^2/T,\quad \Delta=bR,\quad H=1+\log_+(1/h),\quad
 r_m^\sigma=(4\pi)^{-1}\int e^{-i\sigma t_y}\,dQ_m(y).
\]

**读数拆分。** 对任意源下标集合 \(J\)，置 \(F_J=\Phi*\sum_{m\in J}Q_m\)。有
\[
 F_J(Y_j)=
 \sum_{\substack{m\in J\\ |j-m|\ge R^2}}
 \frac{e^{i\sigma j}r_m^\sigma}{|j-m|}+E_j(J),\quad
 \sigma=\operatorname{sgn}(j-m),\qquad
 \|E(J)\|_2\le C\sqrt\eta\|b_J\|_2.                                     \tag{2}
\]
远段相位距离有理化后误差为 \(O(R^2/|j-m|^2)\)，含源的一阶导。距离小于 \(R\) 的盒每项 \(O(1/R)\)。中间二进段 \(N\le |j-m|<2N\) 用[变位振荡定理](round-forty-six-oscillation.md)，算子代价 \(C(R^2/N)^{-1/4}\)。具体做法是用 Hahn–Banach 和 Riesz 把每段配对写成对值和三个导数的四个测度积分，各自总变差至多 \(C\sqrt\eta b_m\)。在相应归一化变差测度上独立抽样，应用位移采样矩阵估计，再取期望。几何级数可和。远段主项绝对行列和至多 \(CH\)，故全串均方根给 \(3/4\le C\eta H\)。以下 \(h\) 可视为任意小。

**局部化。** 令 \(j_0\) 为串中心，以固定小比例 \(a\) 取 \(J=\{|m-j_0|\le aT\}\)。关键的内段界为
\[
 \|b_J\|_2\le C\sqrt{\eta T}\bigl(\epsilon+\min(1,\Delta)+h^{1/4}\bigr).
                                                                         \tag{3}
\]
取半径在 \([aT,2aT]\) 内均匀随机的整数区间 \(I\)，同中心且比读数串两端至少留一格。用
\[
 D_jF(t)=\frac{\sin(j+1-t)F(Y_j)+\sin(t-j)F(Y_{j+1})}{\sin1}
\]
重建两种轴向行波。对截断源有
\[
 \Re\sum_{j\in I}\int [F_I(x)-D_jF_I(t)]\,d\bar Q_j(x)
 \ge \tfrac12\|Q_I\|_{H^{-1}}^2-C\eta\sum_{j\in I}b_j^2,\quad
 Q_I=\sum_{j\in I}Q_j .                                                 \tag{4}
\]
事实上，对两个样点都用 (2)，把后一项的远截断和分母换到前一项下标，只在有界条对角线上付 \(O(R^{-2})\)，其余误差 \(O(|j-m|^{-2})\)。重建后留下对称远项，正弦部不贡献实部。自配对扣掉 Yukawa 和这个远项后，保留正核
\[
 \frac{\cos(t-s)}{4\pi}\frac2{\sqrt\pi}
 \int_1^{R^2}\exp(-(t-s)^2/l^2)\,\frac{dl}{l^2}.
\]
[高斯分解](round-forty-six-transfer.md)的剩余误差在 \(n=|j-m|<R^2\) 时为 \(O((1+n^2)^{-1}+R^{-2})\)，其外为 \(O(R^2/n^2)\)，含两端各一次导数。近对角奇性用分段负范数估计。这给出 (4)。

完整 \(F\) 的配对只需 \(C\sqrt\eta b_j(\epsilon+\min(1,\Delta))\)，因为两点及源盒中 \(p\) 均可由锚定在 \(j\) 的同一个轴向指数近似，\(1-|d_t|\le b^2\)。跨区间误差每对至多
\[
 Cb_j b_m\left[\mathbf1_{n\le5}+\eta\min\{(1+n)^{-1},R^2/(1+n)^2\}\right].
\]
跨端点概率不超过 \(C\min(1,n/T)\)，故期望行列和至多 \(C[T^{-1}+\eta h(1+\log(1/h))]\le C\sqrt h\)。离端点三格之外有 \(Q_j=\chi_j Q_I\)，从而 \(\sum_I b_j^2\) 受 \(C\|Q_I\|_{H^{-1}}^2\) 加端点三格代价控制，后者期望为 \(O(\|b\|_2^2/T)\)。在 (4) 中吸收小项和 Young 不等式给出的平方项，再取期望即得 (3)。

**消掉对数。** 将 \(e^{-i(\alpha j+\beta)}F(Y_j)\) 在 \(|j-j_0|\le aT/2\) 上平均。模至少 \(3/4\)。区间 \(J\) 外的源距至少 \(cT\)，总代价至多 \(C\eta\)。对 \(J\) 中每个 \(m\)，(2) 的每个远段系数平均后至多 \(CH_*/T\)，其中
\[
 H_*=1+\log_+\min(1/h,1/\Delta^2),
\]
\(\Delta=0\) 时取 \(H\)。若 \(\Delta\le C_0h\)，对足够小的 \(h\) 直接取绝对值。否则 \(C_0\ge4K\) 给 \(|\alpha-d_t|\le b^2/4\)，故 \(\alpha\) 与两个轴向频率模 \(2\pi\) 均至少相隔 \(b^2/4\)。在 \(1/b^2\) 前求绝对和，其后用几何级数及分部求和。由 (2)、(3) 及 Cauchy 不等式，
\[
 3/4\le C\eta\bigl[1+H_*(\epsilon+\min(1,\Delta)+h^{1/4})\bigr]
       \le C'\eta(1+\epsilon H).
\]
即得 (1)。这个步骤同时处理了小横向频率、轴向入射以及任意长的通道。

## 4　小横距与严格证书

若 \(O\) 在某个水平且垂直 \(d\) 的方向宽度 \(w\) 满足 \(\eta\log(2+w)\le c_B\)，则用[逐格证明](round-forty-seven-matrix.md)中的零延拓控制。取壳内总场 \(V\) 补零，记 \(M_0\) 为半径 \(B+4\) 内的模上界，\(a_*\) 为所有 \(|t-j|\le1\) 壁段的最大容量。每段源总变差至多 \(C_B a_* M_0\)。由相同相位出射线的第一出口比较两势，在单位球积分。轴距有界时投影控制两端核奇性，直到 \(C_B(2+w)^2\) 用 \(1/n\)，其外用 \(C_B(2+w)^2/n^2\)。四维次平均给出
\[
 M_0\le C_B\epsilon+C_B\eta\log(2+w) M_0 .
\]
此处对试探列要求共同场 \(P\) 在 \(\bar O\) 一致接近 \(p\)，误差 \(\epsilon\)。在最大容量段的平衡概率上测试 \(|F|\ge3/4\)，近段势至多 \(C_B M_0\)，远段至多 \(C_B a_*M_0\log T\)。因而 \(\epsilon\ge c_B/(1+\log T)\)。这处理了 \(W<100(1+B)\) 的全部凸体。

严格嵌套且完整拼接维数 \(m>0\) 时，按[共同内场归一化](round-forty-six-margin.md)取几何常数 \(J\)，内场的相对微分残差为 \(r\)。当 \(Jr\) 足够小时除以起点比值，以上两处均可用 \(\epsilon=Jr\)。因此在每个方向有相同的下界 \(u=c'_B/[J(1+\log T)]\)。由[第 41 轮提取](round-forty-one-dual.md)，在长弦或各方向均有窄宽条件下，
\[
 Z\succ \tfrac18 H_{\rm SDP}^{-4}
  \left[\frac{u}{(1+A)C}\right]^{8m}\operatorname{diag}_4(M).
\]
常数 \(A,C,H_{\rm SDP},M\) 按该文定义。此裕量依赖具体几何。非嵌套凸比较体由几何前驱直接排除。只有一个入射方向满足检验时，不能据此断言全方向正定证书存在。
