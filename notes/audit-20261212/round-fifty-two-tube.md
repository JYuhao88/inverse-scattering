# 第五十二轮　稀疏直管对任意单束入射的唯一性

[本轮报告](round-fifty-two.md) · [上轮近轴定理](round-fifty-one-tube.md) · [真实的一阶反模型](round-fifty-two-counter.md) · [依赖图](index.html#0d3591162717fc1e)

## 1　全方向定理

固定任意 \(k>0\)，将长度乘以 \(k\) 化为波数一。\(D,O\) 是三维非空有界连通光滑声软域，各自外域连通。总场满足外域 Helmholtz 方程、零 Dirichlet 迹，散射场满足 Sommerfeld 条件，使用同一束 \(p=e^{id\cdot x}\)，\(d\) 是任意给定的实单位向量。

对每个 \(B>0\) 存在 \(\eta_0(B)>0\)。若在某组坐标 \(x=(X,t)\in\mathbb R^2\times\mathbb R\) 中
\[
 \bar D\subset\{|X|\le B\},\qquad
 \operatorname{cap}\!\left(\partial D\cap\{|t-m|\le2\}\right)\le\eta_0(B)
 \quad(m\in\mathbb Z),
\]
则在全部观测方向有相同的复散射远场必推出 \(D=O\)。容量采用核 \(1/|x|\)。阈值与管长、方向和比较体无关，包括轴向、斜向、纯侧向。无需多束照明。对比较体不加容量、凸性、位置或陷获限制。

**改进的原因。** 第 51 轮的最大半径点论证要求该点上总场和轴向导数不同时为零。[真实球阵与光滑细颈](round-fifty-two-counter.md)表明在侧向入射下，甚至加上第二条切向导数也会同时为零。这里仅用前两项零值控制壁源，再利用零面给出的一整段角根，跟踪到无穷远。

| 步骤 | Danus 命题与证明 | 独立审查回执 |
|---|---|---|
| 双读数控制壁源 | [fbe9a67d6a179c80](../../experiments/danus/signed-runs/round52-anchor/fbe9a67d6a179c80.md) | [806ffb13c12adadf](../../experiments/danus/signed-runs/round52-anchor/receipt.json) |
| 径向均值与有界相位变化 | [6a580a86bb90684d](../../experiments/danus/signed-runs/round52-means/6a580a86bb90684d.md) | [9c8beb86ea6f97ce](../../experiments/danus/signed-runs/round52-means/receipt.json) |
| 远区的径向变化 | [ca7980c8e1984b26](../../experiments/danus/signed-runs/round52-outer/ca7980c8e1984b26.md) | [65d30caf5767faa8](../../experiments/danus/signed-runs/round52-outer/receipt.json) |
| 复角根与整段延拓 | [b9bde271c6063681](../../experiments/danus/signed-runs/round52-sheet/b9bde271c6063681.md) | [8e5de14ec0a19ecb](../../experiments/danus/signed-runs/round52-sheet/receipt.json) |
| 全方向定理和严格证书 | [0d3591162717fc1e](../../experiments/danus/signed-runs/round52-all/0d3591162717fc1e.md) | [1272867d9d1b6cd7](../../experiments/danus/signed-runs/round52-all/receipt.json) |

## 2　由一阶零值获得估计

反设存在容量上界 \(\eta\to0\) 的不同同测对。作轴向平移使投影居中，容量至多损失两倍，整体入射相位可消去。换向后令 \(d=(b,0,d_3)\)，\(d_3\ge0\)。上轮已处理 \(b=0\) 及 \(b^2 L\) 有界，故可取 \(b>0\)，轴向跨度 \(L\to\infty\)。记
\[
 Q=\partial_{\nu_D}U\,dS,\quad \Phi(x)=e^{i|x|}/(4\pi |x|),\quad
 F=\Phi*Q,\quad U=p-F
\]
为参考体法导、基本解、单层及零延总场。法向从实体指向流体。\(K\) 是无界公共外域闭包的补集。Rellich、唯一延拓及连续性保证 \(U=0\) 于 \(\partial K\)。[全局荷界](round-forty-nine-oscillation.md)给 \(|x|\ge4(1+L)\) 时 \(|F|\le C\eta\)，故 \(K\) 在此球内。

取任意整数 \(|j|\le10(1+L)\)。固定光滑单位分割 \(\chi_m(t)\) 支于 \(|t-m|\le1\)。设
\[
 \begin{aligned}
 Q_m&=\chi_m Q,\quad u_m=\|Q_m\|_{H^{-1}},\quad
 A_n^2=n^{-1}\sum_{|m-j|\le n}u_m^2,\quad
 z_m^\sigma=(4\pi)^{-1}\int e^{-i\sigma v}\,dQ_m(Y,v),\\
 W_n^\sigma&=\mathbf1_{\sigma=+1}e^{i(d_3-1)j}
    -\sum_{\sigma(j-m)\ge n}\frac{z_m^\sigma}{|j-m|},\qquad H_n=|W_n| ,
            \qquad \sigma=\pm1,\\
 d_n&=(\eta^{-1}+\log n)^{-1},\quad S=b^{-2},\qquad
 p_n=\min(1,b\sqrt n),\quad \mu_n=\sqrt{d_{\min(n,S)}} .
 \end{aligned}
\]
尺度和均按二进距离求和。记 \(\mathcal Z(Y)=\Re\int(\Phi*Y)d\bar Y\)。沿用[上轮第 2 节](round-fifty-one-tube.md)的截断 \(Y(n)\)，令 \(e_n^2=\mathcal Z(Y(n))/n\)。对固定充分大的 \(n_0\) 和所有二进 \(n\ge n_0\)，有
\[
 \begin{aligned}
 A_n&\lesssim e_n,\qquad
 D_n:=\sup_{M\ge n}\sqrt{n/M}\,e_M\lesssim \sqrt{d_n}H_n+\mu_n p_n,\\
 |W_{2n}-W_n|&\lesssim d_n H_n+\sqrt{d_n}\mu_n p_n.                       \tag{1}
 \end{aligned}
\]

确实，远尾的核误差及切口平均仍给
\[
 e_n\lesssim \sqrt{d_n}H_n+\mu_np_n+
 (\sqrt\eta+n^{-1/2})A_{8n}+\eta\sum_{M\ge8n}(n/M)A_{2M}.
\]
在 \(n\le S\) 内，入射替换的单格误差花 \(O(b\sqrt\eta)\)，调制总变差花 \(O(\sqrt{d_n} b^2n)\)。当 \(n>S\)，将完整调制与中心常数分开，调制 Fourier 峰距零至多 \(1/S\)。在 \(4/\sqrt S\) 处分割，其模平方对倒数对数权的积分至多 \(Cn/(1+\log S)\)，结合容量界得 \(C\sqrt{d_S}\)。任意单侧子窗的带符号矩变化至多 \(C\sqrt{d_n}e_{2n}\)，故 \(\sqrt{n/M}|W_M-W_n|\lesssim\sqrt{d_n}D_n\)。用 \(\sqrt{n/M}\mu_Mp_M\le\mu_np_n\)，先取 \(n_0\) 大再取 \(\eta\) 小可吸收 \(D_n\) 项。这给出式 (1)，没有在顶尺度假设 \(W_n\) 已接近入射。

假定某点半径 \(a\to\infty\)，高度 \(|t_*-j|\le1\)，且 \(U=U_t=0\)。令 \(N_0\) 为首个不小于 \(a^2\) 的二进数，则
\[
                      \sqrt{d_{N_0}}H_{N_0}\lesssim\mu_{N_0}p_{N_0}.     \tag{2}
\]
若左右比值趋于无穷，在 \(a/2\le n\le8N_0\) 内 \(\sum d_n=O(1)\)。式 (1) 双向迭代给 \(H_n\asymp H_{N_0}\)，且 \(\mu_np_n=o(\sqrt{d_n}H_n)\)。

此时上轮锐实功式 (3) 的入射误差至多 \(C\mu_np_n\sqrt{d_n}H_n=o(d_nH_n^2)\)。正 Yukawa 项、双频带下界、共同切口及增益均不需改变。于是上轮式 (7) 的中段聚焦向量 \(G\) 仍有
\[
                     \limsup |G|/H_{N_0}<0.99 .
\]
横向入射修正至多 \(C\min(1,ba)=o(H_{N_0})\)。场和轴导等于系数 \(W_{N_0}-G\) 的两支轴向波的相应读数，加上 \(o(H_{N_0})\)。读数矩阵的两个奇异值都是 \(\sqrt2\)，不能同时为零。此矛盾只证明 (2)，不能直接排除该点。

## 3　有限半径段的径向均值

记 \(T=\max(a,S^4)\)，\(h(s)=\min(1,bs)\)。固定 \(|t-j|\le2\)，写 \(F(r,\theta)=F(r\cos\theta,r\sin\theta,t)\)。对 \(a/2\le s\le S^4\) 及 \(s\le n\le16s^2\) 有
\[
            A_n+e_n+D_n\lesssim M_s,\qquad M_s=\sqrt{d_s}h(s).          \tag{3}
\]
在 \(n<N_0\) 从 (2) 倒推，在 \(n>N_0\) 正推。若 \(n\le S\)，\(\mu_np_n\) 每次翻倍至少增长 \(2^{1/3}\)，可吸收 \(1+Cd_n\)；在 \(S\) 到 \(16S^8\) 间 \(\sum d_n=O(1)\)。同理，在 \(a/2\le r\le64T\) 的首个 \(n\ge r\) 上仍有 \(A_n+D_n\lesssim\sqrt\eta h(r)\)，包括 \(a>S^4\) 的情形。

在任一固定复角带 \(|\Im\theta|\le Z\) 中，距离的主平方根与 \(\sqrt{r^2+(t-v)^2}\) 相差 \(O_{B,Z}(1)\)。因为 \(a\to\infty\)，核在此带全纯，角导数含一次源导至多 \(C_{B,Z}r/(r+|m-j|)^2\)。单格测试代价 \(C\sqrt\eta u_m\)，故
\[
             \sup_{|\Im\theta|\le Z}|\partial_\theta F|=o(h(r)),
                         \qquad a/2\le r\le64T.                          \tag{4}
\]

固定实角，在 \([s,2s]\) 的任意子区间 \(J\) 反复平分。记 \(\delta_l\) 为第 \(l\) 层各区间中，左右子区间的复平均值之差的模的最大值。关键估计是
\[
           \sup_l\delta_l=o(1),\qquad \sum_{l\ge0}\delta_l\le C h(s),
                       \qquad a/2\le s\le S^4.                         \tag{5}
\]
检验 (5) 时令 \(y=|J|2^{-l}\)。轴距 \(q=|m-j|\) 小于首个 \(N\ge s\) 的源给 \(C\sqrt\eta M_s\min(y,1/y)\)。对短窗用径向导数，长窗用
\[
 \frac{e^{iD}}{D}=\frac{\partial_r e^{iD}}{i(r-Y_e)},
\]
其中 \(D\) 为源与目标间的距离，\(Y_e\) 为源在径向的投影，分部积分后端点代价 \(O(1/s)\)，余核 \(O(1/s^2)\)。从首个 \(N\ge s^2\) 开始只用核的径向导数 \(O(s/q^2)\) 和 \(D_N\)，代价为 \(C\sqrt\eta M_s y/s\)。

单侧 \(s\le N<s^2\) 的中段 \(N\le q<2N\) 贡献记作 \(F_N\)。设
\[
 c_N=M_s[(1+\log(N/s))^{-1/2}+\sqrt\eta\,s/N].
\]
有
\[
  \sup|F_N'|\lesssim(s/N)c_N,\qquad
  \sup_{J'\subset[s,2s]}\left|\int_{J'} F_N\,dr\right|\lesssim (N/s)c_N.
\]
具体地，用 \(e^{i(\sqrt{q^2+r^2}-q)}\) 乘以模上界和总变差有界的序列，测试该窗的 \(z_m^\sigma\)，代价为 \(C N M_s/\sqrt{1+\log(N/s)}\)。将[第 49 轮带权矩估计](round-forty-nine-oscillation.md)用于 \(Y(2N)\)，在 Fourier 变量 \(\sqrt{s/N}\) 处分割。外段相位增量单调，距 \(2\pi\mathbb Z\) 至少为频率的固定倍数，测试序列的模平方积分至多 \(C\sqrt{N/s}\)。内段保留半个对数，\(N/s\) 有界则直接用 Parseval。

在核中剥去轴向相位 \(e^{i\sigma(t-v)}\) 后，指数替换误差含一次源导为 \(O(s/N)\)。径向导核提出 \(s/N^2\)，积分端点和余项分别提出 \(1/s,1/s^2\)，所余振幅冻结到格心后均满足上述变差限制，误差 \(O(1/s)\le O(s/N)\)。误差用逐格容量估计即可。这给出每窗的平分差上界
\[
 C c_N\min(ys/N,N/(ys)).
\]
几何因子对 \(N\) 或 \(l\) 任一方向求和均有界。各层最大值 \(O(M_s)=o(1)\)，总和至多 \(C M_s\sqrt{1+\log s}\le C h(s)\)。

## 4　无穷远的新估计

对 \(s\ge T/2\)，实角上一致有
\[
 \int_s^{2s}\sup_\theta |F_r|\,dr=o(bs),\qquad
 \sup_\theta |F_\theta(s,\theta)|=o(bs).                               \tag{6}
\]
由式 (1)、(2) 先推到 \(n\asymp T\)，再用 \(1+Cd_n\le2^{1/4}\)，得 \(A_n\lesssim\sqrt\eta(n/T)^{1/4}\) 于 \(n\ge T/2\)。角导数逐格求和即可。径向导数需保留振荡。

写 \(r=s x\)，用光滑截断支于 \(1/2<x<3\)，在 \([1,2]\) 上为一。每个截断的径向导数项及其一次角导都可表示为
\[
 e^{i\phi_q(x)}B_m(x,\theta),\qquad \phi_q(x)=\sqrt{s^2x^2+q^2},
 \qquad \|B_m\|_{C^2_x}\lesssim\sqrt\eta u_m\,s/(s+q)^2.
\]
实际距离减格心相位的余量有界，所需的 \(x\) 两阶、角一阶及源一阶混合导也有界，可沿有界偏移积分距离梯度。相位导数差的绝对值为
\[
 \frac{s^2x|q^2-q'^2|}{\phi_q\phi_{q'}(\phi_q+\phi_{q'})}.
\]
在 \(q,q'\le2s\) 时与 \(\Lambda=|q^2-q'^2|/s\) 可比，在 \(N\le q,q'<2N,\ N\ge s\) 时与 \(\Lambda=s^2|q-q'|/N^2\) 可比。差相位高至三阶导为 \(O(\Lambda)\)。平方积分中每对经两次分部可得 \(C(1+\Lambda)^{-2}\) 因子。

近段行和为 \(O(\sqrt s)\)，用 \(|q^2-q'^2|\ge(q-q')^2\)，每个 \(q\) 的重数至多二。故近段 \(L_x^2\) 范数至多 \(C\eta T^{-1/4}\)。远段行和为 \(O(1+N^2/s^2)\)，每窗范数至多 \(C\eta(N/T)^{1/4}/\sqrt N\)，可求和。角变量的一维 Sobolev 嵌入和 \(x\) 上的 Cauchy 不等式给出 \(C s\eta T^{-1/4}=o(bs)\)，这里 \(T\ge b^{-8}\)。

## 5　穿过复角的零面为何必须延伸到无穷

### 5.1　相位不会在平分时漏掉整圈

如果固定实角上 \(|F|=1+o(1)\) 在式 (5) 的某个区间 \(J\) 中一致成立，则连续辐角在端点间的变化不超过 \(C_1 h(s)\)。对每个子区间，复均值的方差由逐层平方差恒等式至多为
\[
                      \tfrac14\sum_l\delta_l^2=o(1).
\]
因此**任意子区间**上的均值模至少为 \(1/2\)，因为式 (5) 可从该子区间重新启动。锚定左或右端，让区间长度由零连续增到全长。相邻两个二进长度间的均值距较大区间均值为 \(o(1)\)，由方差与 Cauchy 不等式即得。该步的辐角变化受两端均值差 \(O(\delta_l)\) 控制，可和。两条路径确实计算原辐角差，因为区间 \([l,r]\) 上的点 \(x\) 可连续替换为 \([x-u(x-l),x+u(r-x)]\) 上的均值，\(0\le u\le1\)，整个同伦避零。

### 5.2　从半径极大点找到真实零曲线

若 \(a=\max_{\bar K}|X|\to\infty\)，极大点离开 \(\bar D\)，当地小图盒的外侧连通且交于无界公共外域。因此 \(\partial K\) 在此是 \(\partial O\) 的光滑开片。径向为法向，故 \(U=U_t=0\)，前面的估计全部适用。固定该点高度 \(t_*\)，得到光滑曲线 \(r=r(\theta)\)。任何开子弧都不能半径恒定，否则实解析恒等定理给整圈 \(F=p\)，在 \(\theta=\pi/2\) 与式 (4) 矛盾。

取极大点稍内侧、半径在 \((a/2,a)\)、\(r'\ne0\) 的开弧。它的逆函数在更小开弧上实解析。沿弧选 \(U\) 关于角的零点阶数最小的点，记此阶数为 \(m\)，整圈不恒零保证其有限。沿弧第 \(m-1\) 阶角导恒零，在选定点的角导非零，对合适的实分量用解析隐函数定理即可。由此得到从某 \(a'\in(a/2,a)\) **向右**的实角零曲线，起始角为 \(\theta_0\)。不能直接在极大点假设存在向右的图。

### 5.3　共同复根

令 \(F_0(r)=F(r,\theta_0)\)，\(\alpha(r)\) 为 \(F_0(r)/F_0(a')\) 从零开始的连续辐角，\(T'=\max(a',S^4)\)。固定充分大 \(M\)。在 \([a',32T']\) 内先要求
\[
 1/2<|F_0|<2,\quad |\log|F_0||<h(r),\quad |\alpha|<Mbr .               \tag{7}
\]

取固定 \(\sinh Z>M+6\)。式 (4) 保证角带内 \(F/F_0=1+o(h(r))\)，可取靠近一的对数。考虑
\[
 D(r,z)=\cos z-
   \frac{ba'\cos\theta_0+\alpha-i\log|F_0|}{br}
   +\frac{i}{br}\log(F(r,z)/F_0(r)),\qquad
 D^\#(r,z)=\overline{D(r,\bar z)}.
\]
其零点满足 \(F=p\)（对 \(D^\#\) 则取共轭反射）。初始曲线同时满足两式。变量 \(w=e^{iz}\) 对应圆环，在其两条边界上将两函数连续变至 \(\cos z\) 不会出现零，故圆环内分别恰有两个根，计重数。用围道上的对数导数与 \(w,w^2\) 取出根幂和，两个首一二次多项式的系数沿 \(r\) 实解析。结式在初始开段上为零，故在式 (7) 连通延拓段内恒零。每个半径都至少有一个共同根，允许暂时非实。

在共同根相减得 \(|\log|F_0||=o(h(r))\)，即使 \(br\to0\) 仍保留相对精度。在 \([a',T']\) 逐档用第 5.1 节，累加 \(h(s)\) 至多为 \(2br\)，也至多为 \(C(1+\log_+(br))\)。若 \(a'\ge S^4\)，这段长度为零，无需此处的均值估计。后段由式 (6) 得辐角变化 \(o(bT')\)，因为 \(T'\ge T/2\)。选 \(M>4C_1+10\) 后式 (7) 全部严格改善，故可延至 \(32T'\)。

由于 \(bT'\to\infty\)，在 \([16T',32T']\) 有 \(D=\cos z-a'\cos\theta_0/r+o(1)\)。两个根分别位于两个分离的共轭对称小盘内且均简单。共同根的共轭也为 \(D\) 的根，所以该共同根为实。在某开子段可选一条实解析实角曲线，\(|\cos\theta|<1/4\)。

沿此曲线向外，在 \(|\cos\theta|\le1/2\) 内由式 (6) 得 \(|\partial_\theta(p-F)|\ge br/2\)。实分量隐函数和另一分量恒等定理给局部延拓，有限端点处斜率有界，故有极限。沿 \(F=p\) 有
\[
 |(r\cos\theta)'|\le |F_r|/b+o(1)r|\theta'|,\qquad
 r|\theta'|\le 2(|(r\cos\theta)'|+1).
\]
吸收后在每个倍径段上积分得总变差 \(o(s)\)。于是 \(|\cos\theta|\le1/4+o(1)\)，不会触及退出条件。曲线延至无穷远，与 \(F\) 衰减、\(|p|=1\) 矛盾。这里没有假定延拓后的零点仍在真实壁上。

## 6　有界管内的最后一步

故沿反例列 \(K\) 必在一个固定横向盒内。在包住该盒且有正余量的每个固定高度窗 \(|t-j|\le2\)，取固定大 \(n_0\)，令 \(W=W_{n_0}\)，\(M=|W|+b>0\)。式 (1) 给 \(D_{n_0}\lesssim\sqrt\eta M\)，故
\[
 U=W\cdot(e^{it},e^{-it})+
 e^{it}\big[e^{ibX_1+i(d_3-1)t}-e^{i(d_3-1)j}\big]+o(M)
                               \quad(H^1).
\]

近源用固定截断的 \(H^{-1}\to H^1\) 卷积，远格轴向替换成本 \(C\sqrt\eta\sum_{N\ge n_0} A_{2N}/N=O(\eta M)\)。除以 \(M\)，将中心移到原点后，主项在一致范数下预紧且与 \(X_2\) 无关。若 \(b/M\) 子列极限正，则主项极限的 \(X_1\) 导数非零，即使 \(b\to0\) 也保留线性项。否则剩下单位系数的两波和。故极限均为非零解析函数。

沿 \(X_2\) 用一维 \(H^1\) 嵌入及 Fubini，除去投影面积 \(o(1)\) 的直线后余项一致小。再除去归一主项模至多 \(\delta\) 的投影，所损面积随 \(\delta\to0\) 一致趋零。剩余线段一直走到盒外都不遇零，故不交 \(K\)。因此每个单位立方中的 \(K\) 体积一致趋零。

把两总场在各自实体内及 \(K\) 外补零得 \(V\)。实虚部分开，对正负部分作正阈值截断，在零边界之外测试方程再使阈值趋零，得 \(V\in H^1\)，\(\|\nabla V\|_2^2=\|V\|_2^2\)。不同光滑域与外域唯一延拓保证至少有一个 \(V\ne0\)。单位立方 \(C\) 上
\[
 \|V\|_{L^2(C)}^2\lesssim |K\cap C|^{2/3}\|V\|_{H^1(C)}^2.
\]
对不重叠的立方求和即得矛盾。此步对任意嵌套、交叉和隐藏区域均适用。
