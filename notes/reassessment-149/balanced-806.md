# 第 806 轮　穿过第一腔体共振的单束反向下界

[七页英文稿](../../output/pdf/inward-response.pdf) · [源文件](../../papers/coaxial/inward-response.tex) · [内审](../../papers/coaxial/review-806.md) · [805](response-805.md) · [804](continuity-804.md)

## 一　撤去小缺失量

固定任一合法光滑 \(K\)，\(k\) 在紧正频带内，\(I\) 为同一大球内任一合法光滑件，\(d\) 任意实方向。记
\[
 \begin{aligned}
 F&=A_I-A_K,\qquad
 J=4\pi F(d,d)-2ik\int F(\omega,d)\overline{A_K(\omega,d)}\,d\omega,\\
 \mathcal E&=\Im J+(\Re J+4\pi|F(-d,d)|)_+,\quad
 \rho=\operatorname{dist}(\cdot,\bar I),\quad
 q_\theta=\Re(e^{i\theta}q_K(d)).
 \end{aligned}
\]
光学恒等式给 \(\Im J=k\|F(\cdot,d)\|_2^2\)。使用 804 的 \(\eta_1\) 带权外伸容量。对固定 \(\sigma>0\)，若
\[
                      k^3|K\setminus I|\le 8\pi^4/3-\sigma ,
\]
则存在统一常数 \(C\) 与有限整数 \(M\) 使
\[
     \|\rho\|_{L^\infty(\partial K)}^{2M+3}
       \ \lesssim\ \min_\theta\int_{\partial K}\rho |q_\theta|^2\,dS
       \ \le C(\mathcal E+\eta_1).                                   \tag{1}
\]
当 \(I\subset K\)，容量为零，英文稿定理 5 证明该情形。体积条件允许第一腔体共振，仍留两份独立低能量。纯嵌套的该体积界已有定性排除。新增为定量稳定、两个相位的带权小特征值和下节的穿出形式。

可改用几何条件，在 \(H^1_0(K)\) 中两非负单位 \(L^2\) 函数的非零集几乎处处不交，合并体积至多 \(s\ge|K\setminus I|\)，取其较大梯度能量的下确界 \(\lambda(K,s)\)。若 \(\lambda(K,s)\ge k^2+\delta\)，(1) 仍成立。英文稿末节证明了固定 \(s\) 的版本。对恰好两球体积，若 \(K\) 装不下两个不交的半径 \(\pi/k\) 开球，下确界严格更大，且可略放宽体积。这里用到 [Brasco、De Philippis、Velichkov 主定理](https://arxiv.org/pdf/1306.0392#page=3) 的等号刚性，文中用截断过渡到 Sobolev 非零集。若 \(s>|K|\) 则只用 \(s=|K|\)。

## 二　穿出比较壁的补充证明

令 \(v=U_I-U_K\) 为两零延拓的差，\(w=\Re(e^{i\theta}v)\)，\(u_\theta=\Re(e^{i\theta}U_K)\)，\(H=\|w\|_{H^1(B)}\)。按英文稿选 \(\theta\) 使 \(w\) 在 \(K\) 的正负两部质量相等，几何变体则平衡两个移位能量。用英文稿的双线性形式 \(a\)，804 的截止 \(\psi\) 及其能量 \(\eta\)。有
\[
         \|\psi u_\theta\|_{H^1(B)}\le C\sqrt\eta .
\]
为避免误用复能量，直接把 (804.4) 的后向入射配对和共轭入射配对合成
\[
 \int_{\partial K} w q_\theta
 =\tfrac12\Re\big(J+4\pi e^{2i\theta}F(-d,d)\big)
                       +a(w,\psi u_\theta) .                        \tag{2}
\]
确实，先对 \(v\) 用 \(U_K(d)\) 和 \(\overline{U_K(d)}\) 分别作无共轭 Green，前者给后向量，后者给 \(J\)。二者的穿出修正为 \(a(v,\psi U_K(d))\) 和 \(a(v,\psi\overline{U_K(d)})\)。合并取实部后因截止远离球面得到 (2)，即使两壁相交亦然。若先各自估计误差会引入可能远大于 \(H\) 的另一实相。

取任一零于 \(I\) 的 \(H^1\) 测试 \(z\)。总场补零的分布源给
\[
       a(w,z)=\int_{\partial K}q_\theta z+\ell(z),\qquad
       |\ell(z)|\le C\sqrt{\mathcal E}\|z\|_{H^1}.
\]
\(\ell\) 为实投影在球面所带的入射项。英文稿 (12) 用 Herglotz 波消去它。另一直接验证是出射球面算子 \(T=S+iP\) 的虚部为正，其对 \(v\) 的 Hermite 型等于 \(k\|F\|^2\)。在实部和虚部各自用此正型的 Cauchy 不等式即可。

取 \(z=w+\psi u_\theta\) 合法，迹为 \(w\)。式 (2) 中的修正与左端的相同项**精确抵消**。故
\[
  \|\nabla w\|^2-k^2\|w\|^2\le\Re a(w,w)
       \le \mathcal E/2+C\sqrt{\mathcal E}(H+\sqrt\eta).
\]
若不能在 \(\eta\) 充分小时统一得到 \(H^2\le C(\mathcal E+\eta)\)，取 \(\eta\to0,\ (\mathcal E+\eta)/H^2\to0\)。在 \(K\) 外对任一固定紧支测试 \(\phi\)，用 \((1-\psi)\phi\) 作两壁皆零的测试，\(\|\psi\phi\|_{H^1}\to0\)。故 \(w/H\) 的弱极限在 \(K\) 外满足自由方程。外环远幅趋零及英文稿的逐项球谐论证给极限在整个外部为零。在 \(K\cap I\) 内仍有 \(w=0\)，故正负部的合并非零体积约束保留。强 \(L^2\) 极限非零且平衡，如英文稿由双球界或两能量极小值矛盾。

回到任意零于 \(I\) 的测试，得 \(D(q_\theta)\le C(\mathcal E+\eta)\)，\(D\) 仍是全 \(B\) 上零于 \(I\) 子空间的 Riesz 代表范数平方。两侧领内的帐篷测试只用到距 \(\bar I\) 的距离，截到固定小领宽即可。取截止下确界得 (1)，大容量时直接用左边一致有界。证明不要求对手有一致几何正则性。

**限制。** 对同测对只推出净空被外伸容量控制，\(\eta_1>0\) 时不自动矛盾。若缺失区足以容纳两份低能量，平衡法亦可不再给矛盾。此处保持真实单束，未把投影测试改成额外实验。

## 三　等号附近的必要几何

在 \(I_j\subset K\) 时，若 \(k_j^3|K\setminus I_j|\le 8\pi^4/3+o(1)\) 且
\(\mathcal E_j/\min_\theta D_j(q_\theta)\to0\)（分母正），则缺失集沿子列在测度上趋于两颗不交等球的并，半径 \(\pi/k_*\)，而 \(\max_{\partial K}\rho_j\to0\)。

仍取正负部质量平衡的相位。由 (12) 的 Riesz 界有 \(D_j(q_\theta)\le C(H^2+\mathcal E_j)\)，故 \(\mathcal E_j/H^2\to0\)。前面极限的 Faber–Krahn 与 Jensen 各步必须取等，且无梯度能量损失。于是强 \(H^1\) 极限为两球首模的等质量异号组合，非零集体积耗尽预算，故由几乎处处收敛和体积收敛得缺失集结论。

若净空上确界不趋零，则有跨过固定壁点的一个固定小球沿子列与 \(I_j\) 分离。帐篷测试使 \(D_j(q_\theta)\) 一致远离零，故 \(1/H\) 有界。取相位、方向、频率与 \(1/H\) 的收敛子列。在该球内 \((w+u_\theta)/H\) 解自由方程，极限内侧某开片为一个非零的球首模，必解析延拓至球的外侧。外侧又为某个常数乘参考件总场的一实相。球首模按移心的球零阶 Bessel 函数整延拓，在无穷远衰减，与纯束实相不符，常数为零时也立即矛盾。该结论由独立 AI 提出。对固定正净空下界或固定偏离等球并的情形，故可将双球门槛再提高一个依赖该偏离量的小量。没有得到任意大缺失区结论。
