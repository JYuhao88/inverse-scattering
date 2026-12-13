# 第四十六轮　两壁同相预测、横向伸出与严格正定裕量

[本轮总报告](round-forty-six.md) · [分段出射估计](round-forty-six-channel.md) · [第 41 轮原始 SDP](round-forty-one-cross.md) · [第 41 轮对偶提取](round-forty-one-dual.md)

## 1　定理

采用[分段容量条件](round-forty-six-channel.md)及原题全部物理量词，已按 \(k\) 缩放到波数一。假设 \(\bar D\subset\{|x'|\le1/4\}\)，每一轴段 \(|t-j|\le2\) 中参考壁的牛顿容量不超过 \(\eta\)。长度 \(L\) 任意。

存在绝对常数 \(c,\eta_0>0\)。若 \(0<\eta\le\eta_0\)，任何不同同测体 \(O\) 必满足
\[
                    \max_{\bar O}|x'|>c/\eta .
\]
轴向入射时可加强为 \(\max_{\bar O}|x'|>\exp(c/\eta)\)，必要时减小常数。两条限制都没有长度损失。它们允许两壁横交、隐藏分支、接触、任意谱重数。半径只是一个简洁的推论，实际检验仅需第 3 节中一个合适的切点。

若 \(\bar O\) 的横向半径至多 \(c/\eta\)，则要么在形成 SDP 前已直接排除匹配，要么对原 SDP 有第 3 节的定量裕量。第 45 轮的单体总容量约束在这类几何上已去掉。分段小容量和第二体的横向条件仍然必需于此证明。

## 2　任意试探列在一处壁点的误差下界

[事实 e1e504bc896405f2](../../experiments/danus/signed-runs/round46-escape/e1e504bc896405f2.md) · [核验 fec918690ba23b47](../../experiments/danus/signed-runs/round46-escape/verification.json)

取任意光滑复壁源 \(Q\)，\(F=\Phi*Q\)，令 \(p=e^{id\cdot x}\)，\(d=(d',d_t)\)，\(b=|d'|\)。设 \(F-p\) 在参考壁上有全管道 \(C^1\) 延拓，范数至多 \(\epsilon\)。令 \(X=(X',s)\)，\(\rho=|X'|\ge5/4\)。取单位横向向量 \(v\) 平行于 \(d'\)，若 \(b=0\) 可任取。假设
\[
 |F-p|(X)+|\partial_t(F-p)|(X)+|\partial_v(F-p)|(X)\le\epsilon .
\]
只要 \(\eta\log(2+\rho)\le c\)，便有
\[
               b\le\epsilon+C\eta(\epsilon+\min(1,b\rho)).             \tag{1}
\]
若 \(\eta\rho\le c\)，则进一步有
\[
                     \epsilon\ge\frac{c}{1+\eta\sqrt{2+L}} .           \tag{2}
\]

**怎样避免把未知轴向相位取绝对值。** 取最接近 \(s\) 的整数 \(j\)，沿用[分段局部式 (4)](round-forty-six-channel.md)中的 \(A_R,T_R,F_R\)。定义
\[
 w_R=\max(1,\sqrt R/\rho),\quad M_*=\sup_{R\ge R_0}A_R/w_R,\quad h=\min(1,b\rho),
 \qquad \mathcal D f=f(X)\cos(t-s)+\partial_t f(X)\sin(t-s).
\]
尺度均为二进数。以同一 \(X\) 的两项 Cauchy 读数预测两个轴向行波。入射本身满足
\[
 \|p-\mathcal D p\|_{C^1(\{|x'|\le B+2,\ |t-j|\le4R\})}
 \le C\left[\min(1,b\rho)+\min(1,b^2R)\right]\le C h w_R.
\]
这里 \(1-|d_t|\le b^2\)，最后一步用 \(\min(1,b^2R)\le b\sqrt R\)。在 \(\mathcal D F-\mathcal D p\) 中只用 \(\epsilon\)。于是关键剩项是 \(\mathcal D F-F_R\)。

记 \(N=\max(R,\rho^2)\)。轴距 \(D_0\le |l-j|<2D_0\) 的一层，核在源变量的 \(C^1\) 上界为 \(J_0\) 时，配对至多为
\(C\sqrt\eta J_0 D_0 M_* w_{2D_0}\)，最中间的固定盒用 \(D_0=R_0\)。要估一阶目标导数时，核的界包含对应混合导数。

* 轴距不超过 \(64N\) 时，\(\mathcal D F\) 的核界为 \(C/(\rho+D_0)\)，需要计入的 \(F_R\) 核界为 \(C/D_0\)。到 \(\rho^2\) 共有 \(O(\log(2+\rho))\) 层，此后权重几何增长。
* 轴距超过 \(64N\) 时，对源 \(y=(y',\tau)\) 同时在小管道和 \(X\) 处用 \(e^{i|t-\tau|}/(4\pi|s-\tau|)\) 代替原核，分母中的 \(s\) 冻结。这一替代核恰由 \(\mathcal D\) 恢复。由相位距离差 \(|x'-y'|^2/(|x-y|+|t-\tau|)\) 及倒数之差，得到两核相减后 \(J_0\le C N/D_0^2\)，包括目标和源各一次导数。乘权后可和。

因此
\[
 T_R\le C w_R(\epsilon+h+\sqrt\eta\log(2+\rho)M_*).
\]
因 \(w_{8R}\le\sqrt8 w_R\)，局部式吸收后给
\[
                        M_*\le C\sqrt\eta(\epsilon+h).                 \tag{3}
\]
先把 \(R_0\) 取到足够大以吸收局部式中与它无关的常数乘 \(R_0^{-1/2}\)，再固定中心盒常数，最后缩小 \(\eta_0,c\)。在 \(X\) 处取横向导数，\(J_0\le C\rho/(\rho+D_0)^2\)，故 \(|\partial_v F(X)|\le C\sqrt\eta M_*\)。这就证明了 (1)。轴向精确匹配会给 \(M_*=0\)，与 \(F(X)=p(X)\) 矛盾。

若 \(\eta\rho\) 足够小，(1) 给 \(b\le C\epsilon\)，从而 \(M_*\le C\sqrt\eta\,\rho\epsilon\)。设 \(\epsilon<1/2\)。全局平方和估计排除了 \(s\) 距全轴段超过 \(2+L\)，否则 \(|F(X)|\le C\eta\)。故只需对至多 \(C(2+L)\) 的尺度求和，得
\[
 \tfrac12\le |F(X)|\le C\sqrt\eta\,M_*
             \left(\log(2+\rho)+\sqrt{2+L}/\rho\right).
\]
由[分段出射估计 (6)](round-forty-six-channel.md)，\(\rho\le C\eta^2(2+L)\)。于是 \(\rho\log(2+\rho)/\sqrt{2+L}\le C\eta\sqrt\rho\log(2+\rho)\) 一致有界，得到 (2)。

## 3　回到第 41 轮的完整拼接

[事实 2c764d2e2a83e868](../../experiments/danus/signed-runs/round46-margin/2c764d2e2a83e868.md) · [核验 fa2344f645d25930](../../experiments/danus/signed-runs/round46-margin/verification.json)

取[完整拼接空间](round-thirty-eight-assembly.md) \(E\) 及共同内场 \(F_z\)。假设填充体内部 \(K\) 连通、没有暴露共同开片、\(m=\dim_{\mathbb C}E>0\)，其余由前驱直接排除。设 \(f_z=F_z|_D\)，\(P=\nabla/i\)，
\(r=\|(P-d)f_z\|_{L^2(D)}/\|f_z\|_{L^2(D)}\)。

对任一方向取 \(n\) 横向且垂直于 \(v\)，必要时反号。两体之并在 \(n\) 方向宽度必大于 \(5/2\)，否则所有零边值室模态都为零，违反 \(m>0\)。故 \(O\) 有支撑点 \(X\) 满足 \(n\cdot X>5/4\)。此点有暴露开片，轴向和 \(v\) 均为切线。两张单层势在公共无界分支相同，故在 \(X\) 的值和两个切向导数一致。仅需要此开片，不需穿过未知口袋延拓。取 \(F\) 为 \(D\) 上的整列单层势，则 \(X\) 的三个读数都可由 \(F_z\) 在 \(O\) 内侧给出。

归一 \(f_z\) 的均方根为一。按[前轮的路径比较](round-forty-five-margin.md)，取 \(R_*\ge1\) 控制从 \(D\) 的固定基点经 \(K\) 内一条固定折线及两实体内部抵达两闭体的路径长度。用 \(B_*\ge1\) 控制由共同场及一阶导张成的空间在折线和两闭体上的上确界相对于 \(D\) 内均方根的比值。此常数由有限维和解析延拓存在。取 \(J_0\ge1\) 为 \(\bar D\) 的 \(C^1\) 延拓算子范数，令 \(J=100J_0R_*B_*\)。

在 \(r<1/J\) 时，沿路径积分 \(F_z/p\)，记起点值为 \(\alpha\)，有 \(|F_z-\alpha p|\le3R_*B_*r\)，\(\big||\alpha|-1\big|\le3R_*B_*r\)。一阶残差控制每个导数误差至多 \(4R_*B_*r\)。把列除以 \(\alpha\) 后，上节可取 \(\epsilon=Jr\)。对 \(r\ge1/J\) 直接缩小常数即可。故当 \(\max_{\bar O}|x'|\le c/\eta\)，所有列及实方向一致满足
\[
 r\ge u=\frac{c_2}{J(1+\eta\sqrt{2+L})}.
\]
取[第 41 轮提取定理](round-forty-one-dual.md)中的 \(A,C,H,M\)，则存在证书
\[
        Z\succ\frac18 H^{-4}\left[\frac{u}{(1+A)C}\right]^{8m}
                 \operatorname{diag}_4(M).
\]
有限维常数依赖具体几何。这没有给出任意噪声水平下的恢复算法，也没有要求辐射映射可逆。
