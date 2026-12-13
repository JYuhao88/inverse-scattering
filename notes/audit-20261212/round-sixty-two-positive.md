# 第六十二轮　同一对实密度的复共根与横向支撑差

[第六轮复轴截断](round-six-tube.md) · [第六十一轮角谱估计](round-sixty-one-cauchy.md) · [第六十一轮实对称检验](round-sixty-one-positive.md)

给定一束实平面波，若两个障碍物的完整复远场相同，则从较外侧任一横向支撑点沿支撑方向外移，必在某处碰到由同一个源点控制的复共根。保留各源点到支撑点的距离与共根的高度，得到两条限制。

* 用物理法向导数总变差 \(M\) 计，横向伸出量 \(L\ge1\) 必须满足 \(M\ge L^{3/2}/19\)。纵向长度为 \(T\) 时，即使横向直径无上界，仍有
  \[
  L\lesssim \sqrt M+\log(2+M)+(T^2\log(2+M))^{1/3}.
  \]
* 若源位于某个 Lipschitz 图的厚层中，且从该支撑点投影看去，投影法导质量在各尺度相对面积足够小，可以删去 \(\sqrt M\)，把 \(T\) 换成图的厚度。只在一个给定中心检验。

这两条都适用于严格嵌套的 \(m=2,r_{\rm st}=1\) 分支，也允许高重数、相切和横交。证明需要物理入射的两种共轭符号，且两式使用同一个连续根。只知道夹层有独立的两个实模态并不能启动证明。

## 1　物理量及逐源定理

设 \(I,O\) 为三维非空、有界、连通的光滑域，外域连通。波数 \(k>0\)，方向 \(d\in S^2\) 为实，入射 \(e^{ikd\cdot x}\)，总场在整壁零 Dirichlet，修正项出射。假设同一次实验的完整复远场相同。下文把坐标乘 \(k\) 后继续使用原字母。记 \(\pi\) 为到 \(d^\perp\) 的正交投影。

设紧连通集 \(K\supset\bar I\) 及其上有限复测度 \(\mu\) 满足
\[
 U_I(x)=e^{id\cdot x}-\int_K \frac{e^{i|x-y|}}{|x-y|}\,d\mu(y)
 \quad(\pi x\notin\pi K).
\]
总可取 \(K=\bar I\)。此时 \(\mu\) 是原物理壁上
\(k(\partial_{\nu_I} U_I)dS/(4\pi)\) 按上述缩放的推前，法向指向外域。确切符号由出射修正的外部 Green 表示与入射波的内部 Green 表示相加得到，系数 \(k\) 来自距离缩放。置
\[
 \nu=|\mu|,\quad M=\nu(K),\qquad T=\operatorname{diam}(d\cdot K),\quad B=\operatorname{diam}(\pi K).
\]

任取 \(n\in S^2\cap d^\perp\) 和 \(\bar O\) 在方向 \(n\) 的**任意**支撑点 \(x_0\)。置
\[
 X_0=\pi x_0,\qquad L=n\cdot x_0-\max_{y\in K} n\cdot y>0,\qquad
 \ell_y=|X_0-\pi y|\ge L .
\]
存在同一个 \(y_*\in K\)，令 \(\beta_y=|d\cdot(y-y_*)|\)，\(b_y=|\pi(y-y_*)|\)，则
\[
 1\le\int_K\left[
 \frac{3}{\ell_y\sqrt L}\exp\!\left(-\frac{L\ell_y^2}{144(\ell_y^2+\beta_y^2)}\right)
 +\frac{16}{\ell_y^2}\exp\!\left(-\frac{\ell_y^2}{64 b_y}\right)
 \right]d\nu(y). \tag{1}
\]
约定 \(b_y=0\) 的第二项为零。\(y_*\) 只负责几何接触，未要求它有正质量。特别地
\[
 1\le M\left[3 L^{-3/2}e^{-L^3/[144(L^2+T^2)]}+16L^{-2}e^{-L^2/(64B)}\right].\tag{2}
\]

**核验。** [原生 Danus 事实 b2fe797c7807c2b6](../../experiments/danus/signed-runs/round62-positive/b2fe797c7807c2b6.md)，[审稿 e236ed09ab83e849](../../experiments/danus/signed-runs/round62-positive/receipt.json)，[逐项意见](../../experiments/danus/signed-runs/round62-positive/verification.json)。前驱为第六轮事实 `844fb7309cb90b48`。这是独立 AI 文字审稿，未作 Lean 内核验证。

## 2　为何在指定外射线上必有接触

在实横向半平面 \(n\cdot X>\max_K n\cdot y\) 中，令
\[
 s_y=d\cdot y,\quad \rho_y=|X-\pi y|,\quad z=s+i\tau,\quad
 Q_y=\rho_y^2+(z-s_y)^2.
\]
考虑 \(K\) 上连续的根 \(r_y^2=Q_y\)。取随源点变化的截断
\[
 \min_K |Q_y|/\rho_y^2\ \ge\tfrac12.
\]
共同零点的方程是
\[
 e^{iz}=\int_K e^{ir_y}r_y^{-1}\,d\mu,\qquad
 e^{-iz}=\int_K e^{-ir_y}r_y^{-1}\,d\bar\mu .
\]
第二式从实位置的共轭式解析延拓而来。不能另给它挑一个根，也不能把延拓后的 \(r_y\) 直接换成 \(\bar r_y\)。

写 \(r_y=A+iV,\ t=s-s_y,\ h=|\tau|\)，则
\[
 (h^2-V^2)(h^2+A^2)=h^2\rho_y^2,\qquad |V|\le h,\quad A^2\le\rho_y^2+t^2 .
\]
实轴情形直接计算。取左侧模为 \(e^h\) 的方程，设 \(a_y=h-|V|\)，得到
\[
 1\le\int_K W_y\,d\nu,\qquad W_y=e^{-a_y}/|r_y|.\tag{3}
\]
故有一个源点 \(|r_y|\le M\)。截断推出该点 \(\rho_y\le\sqrt2M\)，而
\(|z-s_y|^2\le M^2+\rho_y^2\)。横向坐标与复轴坐标都有界。

在 \(X=X_0+u n,\ u\ge0\) 上若处处没有取等号的共同根，就存在包含这整条射线的、无取等接触的连通开邻域。理由是接触投影相对闭。参数收敛时上面的有界性给出 \(z\) 的收敛子列，截断使 \(Q\) 一致离零。任意邻近根乘上趋于一的 \(Q\) 比值的平方根就给出极限处的根，\(K\) 连通使根至多相差一个全局负号。由此可取一致收敛子列，保留两式与截断等号。

在这个邻域中，所有通过截断的解都严格通过，且在参数紧集上紧。每个 \(X\) 的解有限。否则在聚点附近某张根片上两式都对 \(z\) 恒成立。沿直射线延拓 \(z\)，用同样的近一比值构造可持续到首次截断接触为止。有限端点必给出接触，无限延拓违反 \(z\) 的有界性。

因此共同根的横向投影局部是实解析函数的零集。具体地，对有限个解取互不相交的根片邻域，将两横向参数复化，用双线性平方和近一平方根比值使两式全纯。每张片至少一式有孤立 \(z\) 零点。对它作 Weierstrass 预备，另一式除以所得首一多项式，取结式检验共同根。缩小邻域后所有多项式根都留在片内，且实参数下截断仍严格成立。紧性排除片外逃入的新根。把有限份检验相乘，空族取一。

投影包含非空开集。事实上 \(X_0\) 可由 \(O\) 的投影逼近，沿穿过这些投影点的 \(d\) 直线取 \(\bar O\) 最后一点，向前射线全在无界公共外域。由 Rellich、唯一延拓及取边界极限，\(U_I\) 在那里为零，正实根给出严格通过的解。实解析恒等定理遂使投影的内部在该连通邻域内既开又闭，迫使它包含整条无界射线，与 \(X\) 有界矛盾。故原外射线至少有一个接触。

## 3　把接触条件化为两种逐源代价

固定一个接触并取最小点 \(y_*\)。沿射线有 \(\rho_y\ge\ell_y\)。由 \(|Q_*|=\rho_*^2/2\) 的实虚部得到
\[
 h\ge\rho_*/\sqrt2\ge L/\sqrt2,\qquad
 |s-s_*|\le \rho_*^2/(4h)\le h/2,\qquad
 \rho_*^2\ge\tfrac23(h^2-(s-s_*)^2)\ge h^2/2 .
\]
故 \(|t|\le h/2+\beta_y\)。在其余每个源点仍有
\[
 a_y\ge\frac{h\rho_y^2}{2(h^2+A^2)},\qquad
 |r_y|\ge \rho_y/\sqrt2,\qquad
 \frac{e^{-a_y/2}}{|r_y|}\le \frac{2}{\rho_y\sqrt h}.\tag{4}
\]
最后一步在 \(|r_y|\ge h/2\) 时使用 \(a_y\ge h\rho_y^2/(10|r_y|^2)\) 及
\(\max_{v\ge0} v e^{-v^2/20}=\sqrt{10/e}<2\)。
在 \(|r_y|<h/2\) 时用 \(a_y>h/2\) 及 \(\sqrt{2h}e^{-h/4}\le2\)。

若 \(\beta_y\ge h\) 或 \(\rho_y\ge h/4\)，则
\[
 h^2+A^2\le\tfrac32 h^2+\rho_y^2+2\beta_y^2\le25(\rho_y^2+\beta_y^2).
\]
据此 \(a_y/2\ge L\ell_y^2/[144(\ell_y^2+\beta_y^2)]\)，再用 (4) 得 (1) 第一项。

否则 \(|t|\le 3h/2,\ \rho_y<h/4\)，故 \(h^2+A^2\le4h^2,\ a_y\ge\rho_y^2/(8h)\)。由
\[
 |r_y|^4=(\rho_y^2-h^2)^2+2t^2(\rho_y^2+h^2)+t^4
\]
得 \(|r_y|\ge\sqrt{15}h/4\)，且 \(b_y\ge\rho_*-\rho_y>h/3\)。于是
\[
 W_y\le \frac2h e^{-\rho_y^2/(8h)}
 \le\frac{32}{e\rho_y^2}e^{-\rho_y^2/(16h)}
 \le\frac{16}{\ell_y^2}e^{-\ell_y^2/(64 b_y)} .
\]
代入 (3) 得 (1)，再以 \(T,B,L\) 分别控制 \(\beta_y,b_y,\ell_y\) 得 (2)。

当 \(L\ge1\)，(2) 立刻给 \(19M\ge L^{3/2}\)。若第二项已贡献至少 \(1/2\)，则 \(L\le\sqrt{32M}\)。否则 \(L^3/[144(L^2+T^2)]\le\log(6M)\)，按 \(L\ge T\) 和 \(L<T\) 分开便得开头的普适界。

## 4　仅一个投影中心的法导检验

下面改用 \(T\) 表示一种允许倾斜的厚度。假设对一切 \(y,z\in K\)，
\[
 |d\cdot(y-z)|\le T+\kappa|\pi(y-z)|,\qquad \kappa,T\ge0. \tag{5}
\]
例如 \(K\) 在一个 Lipschitz 常数为 \(\kappa\) 的图与其沿 \(d\) 平移 \(T\) 的图之间。仍取 \(L\ge1\)，记
\[
 P_L=\sup_{R\ge L}\frac{\nu\{y\in K:\ell_y\le R\}}{R^2}.
\]
存在只依赖 \(\kappa\) 的 \(c,C>0\)，使得
\[
 1\le C M L^{-3/2}\exp\!\left(-\frac{cL^3}{L^2+T^2}\right)
       + C P_L\exp\!\left(-\frac{cL^2}{B}\right). \tag{6}
\]
当 \(CP_L\le1/2\) 时，
\[
 L\le C'\big[\log(2+M)+(T^2\log(2+M))^{1/3}\big],
\]
这里 \(C'\) 仍只依赖 \(\kappa\)。若同一个中心满足 \(\nu\{\ell_y\le R\}\le A R^p\) 对一切 \(R\ge1\) 成立，\(0\le p<2\)，则把右端增加 \((2CA)^{1/(2-p)}\) 即可，不需要 \(A\) 小。

**证明。** 回到 (3) 的同一接触，保留同一个 \(h\)，不逐点对 \(h\) 取上确界。由 (5) 知
\[
 |t|\le T+(1/2+\sqrt2\kappa)h+\kappa\rho_y,\qquad
 a_y\ge c_0\frac{h\rho_y^2}{h^2+\rho_y^2+T^2}.
\]
以下常数只依赖 \(\kappa\)。若 \(h\le T\) 或 \(\rho_y\ge h/4\)，有 \(h^2\le T^2+16\rho_y^2\)，故 \(a_y\ge c_1 L^3/(L^2+T^2)\)。分出一半指数用于 (4)，得到 (6) 的第一项。

其余点满足 \(h>T,\rho_y<h/4\)，于是
\[
 a_y\ge c_2\ell_y^2/h,\qquad |r_y|\ge\sqrt{15}h/4,\qquad B\ge \rho_*-\rho_y>h/3.
\]
这部分若非空，对 (3) 的贡献至多为
\[
 \frac2h e^{-c_2L^2/(6B)}
 \int_K e^{-c_2\ell_y^2/(2h)}\,d\nu.
\]
令 \(a=c_2/2\)。由 Tonelli 及 \(\ell_y\ge L\)，上式内的积分为
\[
 \int_0^\infty\frac{2aR}{h}e^{-aR^2/h}\nu\{\ell_y\le R\}\,dR
 \le\frac{P_Lh}{a}.
\]
这恰好抵消 \(1/h\)，得到 (6)。当第二项小于等于 \(1/2\) 时重复第三节的分段即可。幂次条件给 \(P_L\le A L^{p-2}\)，遂得末项推论。

**核验。** [原生 Danus 事实 8baec028841026d4](../../experiments/danus/signed-runs/round62-positive-sheet/8baec028841026d4.md)，[审稿 14b0dc182cc9c11a](../../experiments/danus/signed-runs/round62-positive-sheet/receipt.json)，[逐项意见](../../experiments/danus/signed-runs/round62-positive-sheet/verification.json)。前驱为第一节的事实，文字审稿已核对共同高度的使用，未作 Lean 内核验证。

## 5　反驳检查和剩余问题

1. **没有从局部外推整壁。** 延拓的是紧共同根族的投影，初始开集来自真实比较体末端出现在无界公共外域。极限 \(X_0\) 本身可以是投影边界，支撑面上允许多点接触。没有沿指定实壁参数选取单值解析分支。
2. **共轭和选支。** 在复轴上仅有 \(|V|\le h\)，连续根可能换号。因此 (1) 保留双侧轴距 \(\beta_y\)。若只保留沿某一方向的源而没有额外选支证明，会漏掉 (3) 中贡献大的项。
3. **几何假设与压力假设分开。** (5) 约束整个 \(K\)，包括零质量的接触点。若仅在 \(\nu\) 几乎处处成立，不能直接对 \(y_*\) 使用。\(P_L\) 则只计算真实测度。光滑性并不给不同物体、不同尺度上的统一小 \(P_L\)。当 \(P_L\) 很大时，不能据 (6) 宣称对数级限制。
4. **物理排除的范围。** 一旦给出参考体的真实法导，违反 (1)、(2) 或 (6) 的比较体均已排除。第六轮的统一直径估计在大直径时仍允许 \(L\) 与 \(M\) 同阶，本轮 (2) 将其限制在 \(M^{2/3}\) 量级。第六十一轮直接约束角谱能量，两者采用的可观测量不同。若仅用实位置的单层势三角不等式，已有 \(1\le\int\ell_y^{-1}d\nu\)，对小间距或稀疏源应并用该判据。
5. **仍未闭合。** 对严格嵌套可用 \(K=\bar I\)，所有横向皆有正支撑差。但小支撑差、法导很大或投影很集中的情况仍可能通过上述检验。本轮没有从 \(m=2,r_{\rm st}=1\) 推出违反这些不等式的必然性，没有构造真实反例，亦未证明一般唯一性。
