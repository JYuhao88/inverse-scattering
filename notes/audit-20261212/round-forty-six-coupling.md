# 第四十六轮　稀疏壁的下游无零区与隐藏场代价

[本轮分段单层估计](round-forty-six-channel.md) · [第 45 轮双壁配对](round-forty-five-coupling.md) · [第 41 轮两相辐射](round-forty-one-phase.md) · [跨壁等场](round-eleven-edge.md)

**本轮的选择。** 上轮二重夹层的末端秩下界只给出必要条件。尚未找到与其矛盾的普遍上界。这里改用整壁出射单层的相位和一个可达外点。重点是排除真实匹配，不要求候选先满足某个特征空间维数、辐射秩或对称条件。

* 对任意方向，若一体 \(D\) 在各个大于固定小尺度的球中只占很小的相对壁容量，另一体 \(O\) 弱星形，则任何不同匹配都必须满足 \(\bar D\subset O\)。即使存在封闭的公共外域分支，也不能有 \(D\) 伸出 \(O\) 的部分。第 1 节给出与频率缩放相容的几何谱界。
* 在固定半径长管内，若 \(D\) 每单位段壁容量充分小，且平面波与轴线夹角的正弦至多 \(c_0/\sqrt{2+L}\)，任何严格包围 \(D\) 的比较体都不可能匹配。两条合起来，**这一入射角范围内可排除所有不同的弱星形比较体，长度 \(L\) 无上限。**
* 对一般比较体，给出了从下游向上游延伸指数长度的整段无零区域。半径 \(1/4\) 的参考管若仍有任意形状的匹配，比较场必须在侧壁首次遮挡处的隐藏区域出现双指数的相对放大。这不需要给末端的厚度、曲率或容量加下界。
* 第 6 节另给任意壁的辐射下界。这条线不替代前述排除。尤其在已有单层强制性的稀疏管内，精确的辐射秩一可由强制性更快排除。

## 0　量词与核验范围

\(D,O\) 为三维非空有界连通光滑域，各自外域连通。原频率 \(k>0\)，入射 \(e^{ikd\cdot x}\)，\(d\) 为实单位向量。匹配指同一束波下零 Dirichlet 总场迹、Sommerfeld 出射修正及全方向完整复远场相同。下文把长度乘以 \(k\)，于是波数为一，牛顿容量用核 \(1/r\)，原远幅按 \(e^{ikr}/r\) 归一。\(G\) 是公共外域的无界分支。令 \(X_D,X_O\) 为各自开外域，物理总场 \(U_i\) 在自身体内补零。只由 Rellich 引理及唯一延拓得到 \(G\) 中两场相同，未把结论预设到任何有界公共分支。

以下各项均属 Danus 独立 AI 文本核验，未由 Lean 验证相应 PDE 推导。

| 内容 | 事实 | 核验 | 归档 |
|---|---|---|---|
| 整壁两相辐射 | [c684b8fd68bae46d](../../experiments/danus/signed-runs/round46-coupling/c684b8fd68bae46d.md) | [a1a1f48048145266](../../experiments/danus/signed-runs/round46-coupling/verification.json) | [回执](../../experiments/danus/signed-runs/round46-coupling/receipt.json) |
| 下游端点与归一化调和测度 | [916408474953c17b](../../experiments/danus/signed-runs/round46-coupling-end/916408474953c17b.md) | [6791231029eae42e](../../experiments/danus/signed-runs/round46-coupling-end/verification.json) | [回执](../../experiments/danus/signed-runs/round46-coupling-end/receipt.json) |
| 指数长区段与局部凸包 | [3f09d4f924f22693](../../experiments/danus/signed-runs/round46-coupling-hull/3f09d4f924f22693.md) | [58a776b00cce67a5](../../experiments/danus/signed-runs/round46-coupling-hull/verification.json) | [回执](../../experiments/danus/signed-runs/round46-coupling-hull/receipt.json) |
| 不用端面容量的隐藏场代价 | [99d900c19a6aa052](../../experiments/danus/signed-runs/round46-coupling-price/99d900c19a6aa052.md) | [448028a95f90c458](../../experiments/danus/signed-runs/round46-coupling-price/verification.json) | [回执](../../experiments/danus/signed-runs/round46-coupling-price/receipt.json) |
| 弱星形比较体与横交 | [49b7c32f6fc8f5ab](../../experiments/danus/signed-runs/round46-coupling-star/49b7c32f6fc8f5ab.md) | [51ce6a7a4b8f949d](../../experiments/danus/signed-runs/round46-coupling-star/verification.json) | [回执](../../experiments/danus/signed-runs/round46-coupling-star/receipt.json) |

## 1　弱星形比较体无法隐藏向外伸出的部分

存在绝对常数 \(r_0,\epsilon>0\)。假设对每个中心和每个 \(r\ge r_0\) 都有
\[
             \operatorname{cap}(\partial D\cap\bar B_r(x))\le\epsilon r.       \tag{1}
\]
比较体 \(O\) 满足对某个 \(y\in\bar O\)，\((z-y)\cdot\nu_O(z)\ge0\) 在整壁成立。则
\[
             \lambda_1(X_O\setminus\bar G)\ge2,                               \tag{2}
\]
空集时取无穷。这里 \(\lambda_1\) 是 \(H^1_0\) 上的变分下确界。这一断言完全是几何的，允许交叉、隐接触和有界公共外域分支。

**一个球中的大分支。** 若紧集 \(J\) 在闭球 \(\bar B_a\) 中的容量至多 \(\delta a\)，且 \(\delta\) 足够小，则 \(B_a\setminus J\) 有一分支占整球体积的 \(95\%\) 以上。取 \(0\le u\le1\) 在所截紧集附近为一，Dirichlet 能量至多 \(C\delta a\)。由全空间 Sobolev 不等式和 Hölder 不等式，\(\int_{B_a}u^2\le C\delta |B_a|\)。对每个开分支 \(W\)，令 \(m_W\) 为 \((1-u)\mathbf1_W\) 在球内的均值。该函数在球内属 \(H^1\)，因内边界附近已有 \(1-u=0\)。求和球上 Poincaré 不等式，
\[
        \int_{B_a}(1-u)^2-|B_a|\sum_W m_W^2
           \le C a^2\int_{B_a}|\nabla u|^2\le C\delta |B_a|.
\]
左边第一项至少 \((1-C\sqrt\delta)|B_a|\)。由 \(\sum m_W\le1,\ m_W\le |W|/|B_a|\) 即得。

**一个低能球给出一系列互相重叠的球。** 若 \(f\in H^1_0(X_O\setminus\bar G)\) 为实非零函数，补零后的能量至多 \(2\|f\|_2^2\)，固定小 \(r\)，对所有中心积分便有一球 \(B_{2r}(x)\) 内 \(f\) 有正质量且梯度能量至多该质量的三倍。球的 Poincaré 不等式给出其均值 \(m\ne0\) 和
\[
 \int_{B_{2r}}|f/m-1|^2\le Cr^2|B_{2r}|,\qquad
 \int_{B_{2r}}|\nabla(f/m)|^2\le C|B_{2r}|.
\]
因此 \(\operatorname{cap}(\bar O\cap\bar B_r(x))\le Cr^3\)。为保证这步在容量意义上成立，用 \(C_c^\infty(X_O\setminus\bar G)\) 中逼近 \(f\) 的 \(f_n\)，取 \(1-f_n/m\) 乘在 \(\bar B_r\) 附近为一、支在 \(B_{2r}\)、梯度至多 \(C/r\) 的截断。所得函数确在目标紧集附近为一，取能量极限即可。

把球绕 \(y\) 放大至
\(B(t)=B_{tr}(y+t(x-y)),\ t\ge1\)。
弱星形保证将 \(\bar O\) 绕 \(y\) 缩小时仍包含在原闭体内。事实上沿 \(z(u)=y+e^{-u}(z(0)-y)\)，在光滑有号距离领圈中，外为正的距离 \(b\) 满足
\[
 b'=-(\pi z-y)\cdot\nu_O(\pi z)-b\le-b
\]
其中 \(\pi z\) 为最近边界点。故不能越向外侧。于是
\[
 \operatorname{cap}(\bar O\cap\overline{B(t)})\le Ctr^3.
\]
取 \(r=r_0\) 足够小，(1) 的 \(\epsilon\) 也小，使 \(J=\bar O\cup\partial D\) 在每个 \(B(t)\) 中的相对容量都低于 \(\delta\)。这里仅需控制 \(D\) 的壁。

相邻参数的大分支因体积下界互相相交，所以整条参数射线上的大分支都在 \(\mathbb R^3\setminus J\) 的同一个分支内。体积随 \(t\) 无界，故这个分支只能是 \(G\)，从 \(D\) 内部去无穷必须穿壁。初始 \(B_r\) 已有 \(95\%\) 以上属于 \(G\)，其上 \(f=0\)，与 \(B_{2r}\) 的均值误差界矛盾。由此得到 (2)。

若同测，\(U_O\) 在 \(X_O\setminus\bar G\) 为零迹解，见第 5 节的截断论证。非空时由物理外域连通及唯一延拓，它不可能恒零。Rayleigh 商一与 (2) 矛盾，故 \(D\subset O\)。若两壁还相触，在 \(G=X_O\) 的闭包上有平行法向接触，[共同壁局部延拓定理](../../experiments/danus/signed-runs/round15-patch/2bc0f7aeb864fa20.md)迫使两体相同。因此不同匹配只能严格嵌套。

## 2　稀疏长管中的定量结论

设 \(x=(x',t),\ \rho=|x'|\)，固定 \(B>0\)，
\[
 \bar D\subset\{\rho\le B\},\quad h=\max_{\bar D}t,\quad
 L=h-\min_{\bar D}t,\quad R_L=2+L,\quad
 \operatorname{cap}(\partial D\cap\{|t-j|\le2\})\le\eta\quad(j\in\mathbb Z).
 \tag{3}
\]
每个半径 \(r\) 的球至多用 \(C(1+r)\) 段覆盖，故 \(\eta\) 充分小时 (3) 蕴含 (1)。没有总长度、总容量或曲率上限。

取 \(0<\eta\le\eta_0\)，\(d_t>0,\ |d'|\le c_0/\sqrt{R_L}\)，反向时可翻转管轴。令
\[
 E=\exp(c_1/\eta),\qquad \ell=K\eta<1/4,\qquad
 H_s=\operatorname{conv}\{x\in\bar D:|t-s|\le2\ell\}.
\]
这里 \(H_s\) 是完整三维凸包，允许为空。常数只依赖 \(B\)。对
\[
              X=(X',s),\qquad s\ge h-E,\quad |X'|\le E,\quad
                   X\notin\operatorname{int}H_s,                               \tag{4}
\]
有以下结论。

* 若 \(X\in X_D\)，则
\[
       |U_D(X)|\ge c R_L^{-C\eta}
                    \min(1,\operatorname{dist}(X,\bar D)/\ell).                 \tag{5}
\]
并且有一条非零路径从 \(X\) 通往无穷。若 \(X\in\partial D\)，则 \(|\partial_\nu U_D(X)|\ge cR_L^{-C\eta}/\ell\)，外领属于同一个无界非零分支。
* 任何不同同测体的闭包必须避开所有 (4) 中的点。特别地，\(s\ge h-E,\ B<\rho\le E\) 的完整环柱属于 \(G\)。每个满足 (4) 的参考壁点都必须局部实解析。最高点必满足 (4)，因此严格外包一律不可能。结合第 1 节，任意弱星形比较体在这一角度范围内都不可能不同。

## 3　从向下游传播的相位得到局部近似

取 \(\Phi=e^{ir}/(4\pi r)\)，\(Q=q\,dS,\ q=\partial_\nu U_D\)。补零后 \(U_D=P-\Phi*Q,\ P=e^{id\cdot x}\)。用[分段单层估计](../../experiments/danus/signed-runs/round46-channel/57a9a90a435d6692.md)的光滑单位分割 \(Q_l=\chi_l Q,\ b_l=\|Q_l\|_{H^{-1}}\)。有 \(\sum b_l^2\le C\eta R_L\)，逐段测试 \(C^1\) 函数的代价至多 \(C\sqrt\eta\,b_l\) 乘测试范数。令 \(j\) 为最靠近 \(s\) 的整数，对二进 \(R\ge R_0\) 写
\[
 A_R^2=R^{-1}\sum_{|l-j|\le R} b_l^2,\qquad
 F_R=\Phi*\sum_{|l-j|>8R}Q_l,\qquad
 T_R=\|P-F_R\|_{C^1(\{|t-j|\le4R,\ \rho\le B+2\})}.
\]
关键输入为
\[
 A_R\le C\sqrt\eta\,T_R+C(\sqrt\eta+R^{-1/2})A_{8R},\qquad
 \sup b_l\le C\sqrt\eta\, R_L^{C\eta}.                                  \tag{6}
\]

在稍大的区域 \(s\ge h-2E,\ |X'|\le2E\) 中，对任意预定的充分小 \(\epsilon>0\)，可选定常数使
\[
 \begin{gathered}
 |a|\ge c R_L^{-C\eta},\qquad
 U_D(x)/a=e^{iv\cdot(x-X)}+f_1+f_2\quad(x\in B_1(X)),\\
 |v|=1,\quad \|f_1\|_\infty\le\epsilon,\qquad
 \|f_2\|_{H^1(B_1(X))}\le C\sqrt{\eta}.                               \tag{7}
 \end{gathered}
\]
此式在实体内也使用补零值。球与实体很近时不主张 \(f_2\) 一致小。

先处理两种简单情况。若 \(s\ge h+6+L\)，直接对 \(1/(1+s-l)\) 求平方和，得球上散射修正至多 \(C\eta\)。若 \(R_L\le E^2\)，则 (6) 给出 \(\sup b_l\le C'\sqrt\eta\)，故远段值至多 \(C\eta\log R_L\)，取小 \(c_1\) 足够。这两种情形用 \(a=P(X)\)。在所有情形下，近段 \(\Phi*Q-F_{R_0}\) 在 \(B_1(X)\) 的 \(H^1\) 范数至多 \(C_{B,R_0}A_{8R_0}\)。对 \(|X'|\le B+4\)，用固定光滑截断把 \(\Phi\) 限在所需距离上，所得核的 \(1-\Delta\) 为有限测度，故乘子从 \(H^{-1}\) 到 \(H^1\) 有界。更远处只需对固定分离距离的核与混合导数作测试。

余下 \(R_L>E^2,\ s\le h+6+L\)。取二进 \(H\in[64E^2,128E^2]\) 及 \(R_*\ge H\)，使所有非零源下标在 \(|l-j|\le R_*\)，且 \(R_*\le C R_L\)。设
\[
 \gamma=b\eta\le1/2,\quad w_R=\max(1,R/H)^\gamma,\quad
 M=\sup_R A_R/w_R,\quad a=P(X)-F_H(X).
\]
只需取到 \(R_*\)。\(R\ge H\) 时远段全在观察点后方。在 (6) 的目标盒内，对 \(n=j-l>8R\)，
\[
            \Phi(x-y)-e^{i(t-s)}\Phi(X-y)=O_B(R/n^2).                \tag{8}
\]
该界含每个变量一次导数及混合导数。把径向距离换成正的轴向距离，在 \(X\) 处距离差至多 \(CE^2/n\)，在目标盒内至多 \(C/n\)，核中再有 \(1/n\)。两指数的轴向相位完全相等，倒数振幅之差至多 \(CR/n^2\)。用
\(\sum_{J<|l-j|\le2J} b_l\le C J M w_{2J}\)
分层求和，
\[
 \begin{split}
 \|F_R(x)-e^{i(t-s)}F_R(X)\|_{C^1(\text{目标盒})}&\le C\sqrt\eta M w_R,\\
 |F_H(X)-F_R(X)|&\le C\sqrt\eta M w_R/\gamma .                       \tag{9}
 \end{split}
\]
第一行求和 \(R/J\) 带权几何级数。第二行只对中间下标求和 \(1/n\)，所以多付 \(1/\gamma\)。若 \(R<H\)，在 \(H\) 处使用第一行，其余 \(8R<|l-j|\le8H\) 直接求绝对值，至多 \(C\sqrt\eta M\log(2+H)\)，允许这部分在轴向两侧。

令 \(\delta=|d'|\)。入射传播误差为 \(O(\delta E+\delta^2 R)\)，因为 \(1-d_t\le\delta^2\)。记 \(D_0=\delta E+\delta^2R_*/w_{R_*}\)，则
\[
 T_R/w_R\le C(|a|+D_0)+C\sqrt\eta[\log(2+H)+1/\gamma]M .
\]
因 \(w_{8R}/w_R\le\sqrt8\)，代回 (6)，依次取大 \(R_0\)、大 \(b\)、小 \(c_1,\eta_0\)，吸收
\(C\eta[\log(2+H)+1/\gamma]+C\sqrt\eta\) 和 \(R_0^{-1/2}\) 项，得到
\[
 M\le C\sqrt\eta(|a|+D_0),\qquad
 1\le Cw_{R_*}(|a|+D_0).                                             \tag{10}
\]
第二式来自 \(F_{R_*}=0\) 与 (9)。而 \(Ew_{R_*}\le C\sqrt{R_L}\)，所以 \(w_{R_*}D_0\le C(c_0+c_0^2)\)。取小 \(c_0\) 后，\(|a|\ge c/w_{R_*}\)，且 \(D_0/|a|\) 可任意小。在实际 \(B_1(X)\) 上复用 (8) 的 \(R=H\) 估计，此时两处横距都为 \(O_B(E)\)，故误差仍为 \(O(H/n^2)\)。加上中间段、入射误差和近段 \(H^1\) 估计，便得 (7)。

最初仅需 \(s\ge h,\ |X'|\le B+1\) 时，可直接取 \(H=R_0\)，所有远段都在后面，完全没有中间段的对数损失。这就给出本节端点版前驱。

## 4　直到壁面的相对正性

设 \(X\in X_D\) 且 \(B_\ell(X)\) 中的实体全在过 \(X\) 的某个闭半空间中。把球缩放到单位尺度，取 \(x\mapsto X+\ell x\)。由 \(H^1(B_1)\hookrightarrow L^6(B_1)\)，在未缩放的 \(B_\ell\) 上，\(\|f_2\|_2\le C\ell\sqrt\eta\)。故缩放后 (7) 的两个误差在 \(L^2(B_1)\) 中合计至多 \(C(\epsilon+K^{-1/2})\)。点 \(X\) 离壁可能任意近，普通内点估计不足以用这个误差。

将第四维坐标记为 \(w\)，三维半空间的法坐标记为 \(z\)，实体位于 \(z\le0\)。令 \(\omega_r\) 为四维球心起步，遇到缩放实体与第四轴的乘积便被吸收，在此之前退出半径 \(r\) 球的调和测度。测度的质量和正部一阶矩分别为
\(S(r)\) 和 \(T(r)=\int z_+\,d\omega_r\)。对 \(r\le1/2\)，有
\[
              S(r)\le C T(r)/r,\qquad
              d\omega_r\le C S(r)\,dm_r,                              \tag{11}
\]
其中 \(m_r\) 是球面概率。

证明只需在局部球内用停时。被吸收时的 \(z\le0\)，故由线性调和函数 \(z\) 的均值公式，\(\int |z|\,d\omega_r\le 2T(r)\)。正部 \(z_+\) 次调和，在吸收集为零，故 \(T\) 随 \(r\) 不减。先停在 \(r/2\) 球再用不带吸收的球 Poisson 核，得 \(d\omega_r\le C S(r/2)\,dm_r\)。把球面分成 \(|z|\le\epsilon_1 r\) 的窄带与其余部分，
\[
             S(r)\le C\epsilon_1 S(r/2)+2T(r)/(\epsilon_1r).
\]
取 \(2C\epsilon_1<1\) 逐次减半，得到 (11) 第一式。再由 \(S(r/2)\le2CT(r)/r\le 2CS(r)\) 给出第二式。对 \(r\in[1/4,1/2]\)，先在半径为 \(r\) 与缩放后距壁距离两者较小值之半的球中考察 \(T\)，此处没有吸收。得到
\[
                 S(r)\ge T(r)/r\ge c\min(1,\operatorname{dist}(X,\bar D)/\ell).
\]

提升 \(e^{\ell w}\Re(U_D(X+\ell x)/a)\) 在未吸收区域调和，在吸收壁为零。模型实部 \(e^{\ell w}\cos(\ell v\cdot x)\) 在半径 \(1/2\) 内有统一正下界。由 Fubini 可在 \([1/4,1/2]\) 选半径，使球面概率 \(L^2\) 误差至多 \(C(\epsilon+K^{-1/2})\)。据 (11)，把它用 \(\omega_r\) 积分后，误差至多 \(CS(r)(\epsilon+K^{-1/2})\)。先取小 \(\epsilon\)，再取大 \(K\)，另将 \(\eta_0\) 缩小到 \(\ell<1/4\)，便有 \(\Re(U_D(X)/a)\ge cS(r)\)。这证明 (5)。

**如何接到无穷。** 对 (4) 中的 \(X\) 取单位向量 \(n\)，使整个 \(H_s\) 满足 \(n\cdot(y-X)\le0\)。空集可任选。若 \(\rho\le B\)，先沿 \(n\) 走小于 \(\ell/4\) 的正距离，再在新高度沿一条与 \(n\) 的横投影正交的横向射线走到半径 \(B+1\)。若该投影为零可任选横向。这些点的 \(\ell\) 球都在原先的轴向条带内，故每一点都满足刚才用的局部半空间条件。到了半径大于 \(B\) 处可以直接上行至无穷。这条路径都在 (7) 的稍大范围中。若 \(X\) 本在壁上，\(n\) 必为实体外法向，向外走 \(u\) 的距离恰离壁 \(u\)，除以 \(u\) 再取极限即得法导界。

对于不同的匹配体，非零路径若与其闭包相遇，最后一个交点可从无界公共外域逼近，因而参考总场必须在该点为零，矛盾。参考壁上已得非零法导的点，其小外领圈在无界非零分支中。[跨壁等场定理](../../experiments/danus/signed-runs/round11-edge/52e51b14fe7f6931.md)第一项把这个点放在比较体的开外域，并使参考场延拓过壁。用一个梯度非零的实分量和解析隐函数定理，得到局部壁面实解析。

## 5　不需要末端容量下界的双指数代价

[保留末端容量的独立证明 1b5061f0d7036390](../../experiments/danus/signed-runs/round46-tail/1b5061f0d7036390.md) · [核验 5ea0f6c839881951](../../experiments/danus/signed-runs/round46-tail/verification.json)

先记录便于核对的弱版。若 \(1/2<\rho<3/4,\ t>h-T\) 的整段环柱都在 \(G\)，令 \(\delta=\operatorname{cap}(\bar D\cap\{t\ge h-1/2\})\)。对充分大的 \(T\)，在 \(\rho<3/4,\ h-T<t<h-T+2\) 上两物理场的 \(L^2\) 范数之和至少为 \(c e^{cT}\delta R_L^{-C\eta}\)。由末端版证明中近源截断之前的估计，尖端小球内 \(p-F_{\rm far}\) 的模至少是 \(cR_L^{-C\eta}\)。在闭体内它就是固定数量的末端分段源的单层场。对尖端平衡测度平均，得该处绝对电荷至少是 \(c\delta R_L^{-C\eta}\)。下文 (13) 和横向 Poincaré 迭代给出该界。[Lean](../../InverseScattering/SparseChannel.lean) 核对了两室质量逐段衰减和电荷代价的标量传递。这个弱版的损失是 \(\delta\) 可以任意小，以下证明用最后一次遮挡点代替末端取样。

此节取 \(B=1/4\)。若在第 2 节的近轴入射下仍有不同匹配体，记
\[
 \begin{split}
 s_0&=\max\{t:\exists x'\text{ 使 }11/20\le|x'|\le7/10,\ (x',t)\notin G\},\\
 J&=\{\rho<7/10,\ s_0<t<s_0+2\},\qquad
 V_i=U_i\mathbf1_{\mathbb R^3\setminus\bar G}.
 \end{split}
\]
则 \(s_0\) 存在，\(h-CR_L\le s_0<h-E\)，且
\[
       \boxed{\quad
       \|V_O\|_{L^2(J)}
          \ge c\,e^{cE}\left(R_L^{-C\eta}+\|U_D\|_{L^2(J)}\right).
       \quad}                                                          \tag{12}
\]
这里 \(E=e^{c_1/\eta}\)。即使参考体末端极细，仍有相对于该段参考场的双指数放大。比较体只计 \(\bar G\) 以外的实际场。它可能在参考实体内，也可能在封闭公共外域分支中，不能只计算外部可见场。

### 5.1　隐藏区的源与衰减

记 \(\mathcal L=\Delta+1\)。在 \(\Omega_i=X_i\setminus\bar G\) 中，\(V_i\) 为 Dirichlet 解，在其余处为零。边界值为零来自连续性及 \(G\) 上等场。取各实分量的正部、负部，在小正水平截断后有紧支，再取 \(H^1\) 极限即得 \(H^1_0(\Omega_i)\)。这也补全了第 1 节的零迹论证。在全空间有测度不等式
\[
                  |Q_D|\le\mathcal L(|V_D|+|V_O|).                   \tag{13}
\]
事实上对每个单位相位 \(\alpha\)，\(|V_i|+\Re(\alpha V_i)\) 非负，域内由模长不等式有 \(\mathcal L\ge0\)。用非降凸光滑截断，令其在 \(\epsilon\) 以下为零，斜率不超过一，在 \(2\epsilon\) 以上斜率为一。链式法则给出截断后的 \(\mathcal L\ge-2\epsilon\)，可先在域内紧集上光滑化。补零后取极限，再取可数稠密相位，得到 \(\mathcal L|V_i|\ge|\mathcal L V_i|\)。在 \(\bar G\) 外 \(\mathcal L V_D=Q_D\)。全球有 \(\mathcal L(V_D-V_O)=Q_D-Q_O\)。在 \(\partial D\cap\partial G\) 处，\(Q_O\) 不给出质量，因为[公共接触排除](../../experiments/danus/signed-runs/round15-patch/2bc0f7aeb864fa20.md)排除平行法向，横交集可数个局部曲线覆盖。合起来即 (13)，没有删掉隐藏部分的共同壁载荷。

若定义 \(s_0\) 的闭补集在该环柱中为空，取横截断在 \(\rho\le11/20\) 等于一、在 \(\rho\ge7/10\) 为零。过渡区域 \(V_i=0\)，截断场的 Dirichlet 能量等于其平方范数。横宽 \(7/5\) 的 Poincaré 常数 \((5\pi/7)^2>1\)，故截断场全零，与 (13) 和 \(Q_D\ne0\) 矛盾。因此 \(s_0\) 存在，第 2 节给出上界。由整体 \(\sum b_l^2\) 界，在以 \((0,h)\) 为心、半径充分大的 \(CR_L\) 的球外，散射修正模小于 \(1/2\)。比较体若伸出该球，最远点沿径向可达，又给出零点，矛盾。两体与 \(G\) 的闭补集均在球内，给出 \(s_0\) 下界。任一达到 \(s_0\) 的点 \(X\) 上方均在 \(G\)，故 \(U_D(X)=0\)。

对 \(s\ge s_0\) 令 \(E_i(s)=\int_{t>s,\rho<7/10}|V_i|^2\)。上述横截断再乘轴向截断，从 \(s\) 到 \(s+1\) 由零线性升为一，合称 \(\chi\)。用平方截断测试方程得到
\[
      \int(|\nabla(\chi V_i)|^2-|\chi V_i|^2)=\int|\nabla\chi|^2|V_i|^2
                         \le E_i(s)-E_i(s+1).
\]
横向 Poincaré 给 \(E_i(s+1)\le(7/(5\pi))^2 E_i(s)\)，也给 \(E_i(s_0)\le C\|V_i\|_{L^2(J)}^2\)。将 (13) 在 \(s_0+E/2\) 上方逐单位段用统一光滑截断测试，取 Cauchy 不等式并求和，得
\[
        \mu:=|Q_D|\{t>s_0+E/2\}
           \le C e^{-cE}(\|V_D\|_{L^2(J)}+\|V_O\|_{L^2(J)}).           \tag{14}
\]

### 5.2　在首次遮挡处重新预测

在 \(X=(X',s_0)\) 应用第 3 节的方法。这次不知道后方以外的所有源都在有限长度内。取 \(H\in[16E,32E]\) 为二进数，\(R_*\ge H\) 包含全部源下标且 \(R_*\le C R_L\)，仍令 \(w_R=\max(1,R/H)^\gamma\)，\(a=P(X)-F_H(X)\)，\(D_0=\delta+\delta^2 R_*/w_{R_*}\)。当 \(R\ge H\)，对 \(l<j-8R\) 的源照用 (8)。另一侧 \(l>j+8R\) 的源总变差至多 \(\mu\)，这是因为单位分割非负。与目标盒、\(X\) 均有正的分离距离，故只给 (9) 第一行增加 \(C\mu\) 的误差。第二行与小尺度求和保持不变。于是
\[
 \begin{split}
  T_R/w_R&\le C(|a|+D_0+\mu)+C\sqrt\eta[\log(2+H)+1/\gamma]M,\\
  M&\le C\sqrt\eta(|a|+D_0+\mu),\qquad
       1\le C w_{R_*}(|a|+D_0+\mu).
 \end{split}
\]
如前缩小 \(c_0\)，得 \(|a|+\mu\ge c/w_{R_*}\) 及 \(D_0\le |a|+\mu\)。

关键在于 \(U_D(X)=0\) 且 \(X\) 离整根参考管有固定正距。因此
\[
 |a|=|(\Phi*Q-F_H)(X)|
    \le C\sqrt\eta M\log(2+H)
    \le C\eta\log(2+H)(|a|+\mu).
\]
这里测试近段时取支在 \(\rho\le1/4+1/10\) 的较窄容量截断即可。缩小 \(c_1,\eta_0\) 后有 \(|a|\le\mu\)，从而 \(R_L^{-C\eta}\le C\mu\)。在 \(J\) 上 \(P-F_{R_0}\) 由第一行控制为 \(O(\mu)\)，近段局部 \(H^1\) 范数至多 \(CM\)。故
\[
                R_L^{-C\eta}+\|U_D\|_{L^2(J)}\le C\mu.
\]
与 (14) 合并，因 \(\|V_D\|_{L^2(J)}\le\|U_D\|_{L^2(J)}\)，吸收这一项即得 (12)。

若只用 [弱星形乘子界](../../experiments/danus/signed-runs/round6-star/61a3dbb0edd2975b.md)，按 \(R_L\) 缩小整个实验，可得 \(\|U_O\|_{L^2(J)}\le C R_L^{3/2}\)，进而 \(\log R_L\ge cE\)。第 1 节的几何论证对此类比较体更强。(12) 的用途在于它还处理没有预设能量上界的比较体，结论是所需的物理增长量，不能据此断言陷获体也一律达不到。

## 6　不使用稀疏性的整壁辐射检验

本节允许任意 \(d,k\) 与任意单个光滑实体，仍在缩放后空间计算。令
\(A_0=k A,\ \sigma=\|A_0\|_2^2\)，球面取**概率**面积。\(B_1a\) 表示实壁密度 \(a\) 的负出射单层远幅。设 \(\lambda\) 为 \(B_1\Re q,B_1\Im q\) 的实 Gram 阵的小特征值，大特征值为 \(\sigma-\lambda\)。由实密度反足共轭性质，\(\lambda=0\) 恰等价于 \(\overline{A(-\omega)}=cA(\omega)\) 对某个单位相位 \(c\) 成立。

在含有这两个实密度的任意实有限维空间上，取
\[
       \sup_{\partial D}|(\Re S a,\nabla_{\partial D}\Re S a)|
                              \le C_1\|B_1 a\|_2,
       \qquad S a=\Phi*(a\,dS).
\]
若远幅为零，则外场为零，故壁值及切导为零，有限维商空间给出上述常数。严格嵌套匹配时可用夹层**完整**实本征空间的相应壁法导空间。

取 \(\alpha\) 使 \(\|B_1\Re(e^{i\alpha}q)\|_2^2=\lambda\)，写 \(e^{i\alpha}q=\eta_1+i\beta\)。旋转零迹的实部给出
\[
 \cos(d\cdot x+\alpha)+H_g(x)=\Re S\eta_1(x),\qquad
 H_g(x)=\int e^{i\omega\cdot x}g(\omega)\,dm(\omega),\qquad
 g=-B_1\beta,\quad\|g\|^2=\sigma-\lambda .
\]
这里用了正弦核的球面平均。设
\[
 T_xg=(H_g(x),\nabla H_g(x)),\qquad
 f(x)=\sqrt{1-(d\cdot\nu(x))^2\sin^2(d\cdot x+\alpha)} .
\]
在壁上同时取值及切向导数，得 \(|T_xg|\ge(f(x)-C_1\sqrt\lambda)_+\)。

**任意壁面概率测度。** 由 \(T_xT_x^*=\operatorname{diag}(1,1/3,1/3,1/3)\)，两点核的范数至多一。对距离 \(r\) 记 \(j(r)=\sin r/r\)，沿连线和两横向分解，相应轴向块及两个横向元为
\[
               \begin{pmatrix}j&-j'\\j'&-j''\end{pmatrix},
                      \qquad -j'/r .
\]
轴向块在 \(r\ge1\) 为一个正交矩阵除以 \(r\) 加上范数至多 \(5/r^2\) 的误差。对任意壁面概率 \(\mu\)，用 \(T_x g\) 的单位方向作测试再对 \(x\) 积分，零点处测试取零。Hilbert 空间 Cauchy 不等式给
\[
 \left[\int(f-C_1\sqrt\lambda)_+d\mu\right]^2
 \le(\sigma-\lambda)\iint \min(1,1/r+5/r^2)\,d\mu(x)d\mu(y),\qquad r=|x-y|.
\]
对角值为一。沿 \(e\perp d\) 的投影以单位步长选截面，在各截面沿 \(b\perp e,d\) 取最大值点。法向在 \(e,b\) 张成的平面，故 \(f=1\)。沿 \(d\) 则在余弦极值高度每隔 \(\pi\) 取壁点。连通性保证相应内投影高度都有点。若任一个这样的宽度 \(W\to\infty\)，取等权样本求和得
\[
    \sigma-\lambda\ \ge\
        (1-o(1))\,\frac{W}{2\log W}(1-C_1\sqrt\lambda)_+^2.
\]

**在半径 \(B\)、轴向跨度 \(L\) 的管中没有对数损失。** 记 \(v=(1-2C_1\sqrt\lambda)_+\)，在任一横向支撑点可知 \(\sigma-\lambda\ge v^2\)。沿管轴 \(e\) 用一维 Plancherel，任意固定横坐标 \(y\) 有
\[
        \int_{\mathbb R}|T_{y+te}g|^2dt\le2\pi(\sigma-\lambda).
\]
这是把球面概率按 \(\omega\cdot e\) 分解，密度为 \(1/2\)，条件圆周上对 \((1,i\omega)g\) 用 Jensen 不等式。故扩大至半径 \(B+1\) 的无限管中，总积分至多 \(2\pi^2(B+1)^2(\sigma-\lambda)\)。而任一单位球内由各分量的球面均值，积分至少为球心处数值平方乘 \(4\pi\int_0^1\sin^2 r\,dr>\pi\)。

当 \(|e\cdot d|\le1/2\)，每隔两单位取截面最大值点，仍取 \(b\perp e,d\)，有 \(f\ge\sqrt3/2\)，射流模至少 \(\sqrt3\,v/2\)。当 \(|e\cdot d|>1/2\)，沿 \(d\) 的投影宽度至少 \(L/2-2B\)，取余弦极值高度的壁点。两种情形都得到互不重叠的单位球，中心平方和至少
\((L/(2\pi)-2B/\pi-1)v^2\)。
于是
\[
             (1+L)(1-2C_1\sqrt\lambda)_+^2
              \le47(1+B)^2(\sigma-\lambda).
\]
常数用到 \(4\pi^2+2\pi+1<47\)。这既给 \(\lambda=0\) 的必要下界，也给小散射时较弱相位的定量下界。在 (3) 的小容量假设下，若只需排除 \(\lambda=0\)，还可直接用单层实部强制性。远幅为零的实密度有零单层壁迹，强制性推出密度本身为零，总场相应实相的零 Cauchy 数据延拓到无穷远与入射波矛盾。

## 7　未闭合处

(1) 只限制弱星形比较体。第 2 至 5 节对任意形状的比较体给出无零区、解析性和隐藏代价，但在很长的管中只覆盖近轴入射。一般几何没有统一的隐藏场上界。辐射小特征值下界也不排除两个相位同时充分辐射。本文未证明所有二重夹层的唯一稳定复线都偏离实传播球面。
