# 第七十四轮附录　两个符号的球比较和二重谱的统一余量

[Danus 事实 2b27afaecaeb8e5f](../../experiments/danus/signed-runs/round74-sharp/2b27afaecaeb8e5f.md) · [核验 5106f2b2bc141b1b](../../experiments/danus/signed-runs/round74-sharp/verification.json) · [原生回执](../../experiments/danus/signed-runs/round74-sharp/receipt.json)。此处为 AI 独立审稿，未作 Lean 内核验证。

沿用[整室谱代价](round-seventy-four-work.md)的几何和缩放。对有界开集 \(G\)，记
\[
 u_G=(-\Delta_G+1)^{-1}1,\qquad \mathcal T(G)=\int_G u_G,
\]
采用 \(H^1_0(G)\) 的 Dirichlet 实现。令
\[
 m=4\pi^2,\qquad D=\frac{\pi}{\sinh\pi},\qquad
 L=\mathcal T(B_\pi)=4\pi\left(\frac{\pi^3}3-\pi^2\coth\pi+\pi\right).
\]

**定理。** 任意有界连通开集 \(G\subset\mathbb R^3\) 若在特征值 \(1\) 至少有两个独立实模态，则
\[
 \mathcal T(G)\ \ge\ 2L+\frac{mD^2}{90000}.                                      \tag{1}
\]
无需边界正则性。单个符号的比较量 \(L\) 在球的基态取到。附加项只取方便证明的常数。

对任意正波数和任意实入射方向，将空间坐标乘以波数。设 \(X,Y\) 为有界非空连通光滑声软实体，各自外域连通，\(\bar Y\not\subset\bar X\)。令 \(E\) 为公共外域无界分支，\(Q=\mathbb R^3\setminus(\bar X\cup\bar E)\)，\(P=Q\setminus\bar Y\)。若两体对同一平面波的出射修正有相同完整复远幅，由[前驱 a6247b687b954fa5](../../experiments/danus/signed-runs/round74-work/a6247b687b954fa5.md)，\(Q\) 有有限个分支 \(M\ge1\)，每个都满足 (1) 的谱条件。以 \(V_Z\) 表示实体上为一、外部满足 \((-\Delta+1)V_Z=0\) 且衰减的屏蔽势，则
\[
 \|(V_Y-V_X)_+\|_{H^1}^2\ge T
 =\mathcal T(Q)-\mathcal T(P)\ge
 M\left(2L+\frac{mD^2}{90000}\right)-\mathcal T(P).                              \tag{2}
\]
第一步来自同一前驱，最后一步只用了 \(Q\) 上 Dirichlet 形式的分支直和。口袋非空时，\(\mathcal T(P)\le |P|/(1+\nu_1)\)，其中 \(\nu_1\) 为口袋第一特征值。口袋大时此界可以失效，宜与前文的两个独立下界取最大。口袋为空时 (2) 严格改进原来的 \(8\pi^2 M\)。

## 1　单个符号的凹函数比较

取特征值 \(1\) 的任意实单位模态 \(f\)。因连通域的基态正且单重，\(f\) 必变号。置
\[
 \alpha_\pm=m^{-1}\int f_\pm,\qquad v_\pm=f_\pm/\alpha_\pm,\qquad V=v_++v_-.
\]
两部均取非负。写 \(b(r)=\sin r/r\) 于 \(B_\pi\)，球外补零，\(\int b=m,\ \int b^2=m/2\)。对任一部 \(v=v_\pm\)，前驱证明第 3 步的重排给出
\[
 \int_0^s v^*\le\int_0^s b^* \quad(s\ge0).
\]
该步只用符号截断的特征方程、补零余面积公式和等周不等式，对任意 \(G\) 适用。故 \(0\le v\le1\)。对上式两侧减 \(ts\) 后取上确界得 \(\int(v-t)_+\le\int(b-t)_+\)。由等总量，对任意 \(C^2\) 凹函数 \(A\) 满足 \(A(0)=0\)，积分得 \(\int A(v)\ge\int A(b)\)。特别 \(\int v^2\le m/2\)。

取 \(g(0)=0,\ g(b(r))=1-D\sinh r/r\)，即 \(g(b)=u_{B_\pi}\)。端点零半径用 \(r^2\) 作参数，故 \(g\in C^2[0,1]\)。有
\[
 g'\ge D,\qquad g''\le0,\qquad g(s)+s g'(s)\le1.
\]
前两式因 \(g'(b(r))/D=\int_0^r t\sinh t\,dt/\int_0^r t\sin t\,dt\) 从一递增。末式等价于 \(\cot r+\coth r\le2/r\)，由 \(\sin r\sinh r/r^2=\prod_{j\ge1}(1-r^4/(j\pi)^4)\) 递减得到。

令 \(J(s)=\int_0^s g'(t)^2dt\)。用 \(J(v)\) 测相应带符号、重标度的本征方程，得 \(\int|\nabla g(v)|^2=\int vJ(v)\)。测试函数为零点取零的 Lipschitz 复合，属于 \(H^1_0(G)\)。两符号梯度几乎处处互斥。于是
\[
 A(s)=2g(s)-g(s)^2-sJ(s),\quad
 A''=2(1-g-sg')g''-4g'^2\le-4D^2.
\]
球上同一测试给出 \(\int A(b)=L\)。对凹函数 \(A(s)+2D^2s^2\) 作前述比较，再将 \(g(V)\) 代入屏蔽方程配方可得
\[
 \Delta:=\mathcal T(G)-2L
 =\|u_G-g(V)\|_{H^1}^2+\sum_{\pm}\left(\int A(v_\pm)-L\right)
 \ge\|u_G-g(V)\|_{H^1}^2+2D^2(m-\|V\|_2^2).                              \tag{3}
\]

## 2　两列同时接近等号会违反点态秩

设 \(e=\sqrt{\Delta}/(D\sqrt m)\le1/10\)，否则已得结论。选两列实正交单位模态 \(F=(f_1,f_2)^\top\)，把 \(f_1\) 对应的 \(V\) 记作 \(\phi\)。对任意单位 \(a\in\mathbb R^2\) 及 \(f=a^\top F\)，(3) 和 \(g'\ge D\) 同时给出
\[
 \|V-\phi\|_2\le2e\sqrt m,\quad
 m(1-e^2/2)\le\|V\|_2^2\le m,\quad
 m(1-e^2)/2\le\|v_\pm\|_2^2\le m/2 .
\]
令 \(W=v_+-v_-\)，\(A_0=(\alpha_+-\alpha_-)/2,\ B_0=(\alpha_++\alpha_-)/2\)。则 \(f=A_0V+B_0W\)，\(|W|=V\)，从 \(\|f\|_2=1\) 得 \(|A_0|\le B_0,\ 1/\sqrt{2m}\le B_0\le1.1/\sqrt m\)。

取 \(\Pi\) 为到 \(\mathbb R\phi\) 的 \(L^2\) 投影，令 \(Z=(I-\Pi)F\)。由 \(|\int WV|\le e^2m/2\)，有
\[
 \|\Pi W\|_2\le(2e+e^2/2)m/\|\phi\|_2\le2.1e\sqrt m.
\]
又 \(\|(I-\Pi)V\|_2\le2e\sqrt m\)。故
\[
 \big\||a^\top Z|-B_0\phi\big\|_2\le 7e,\qquad
 \|(a^\top Z)^2-B_0^2\phi^2\|_1\le15e,
\]
第二式对平方差使用 Cauchy。令 \(K=\int ZZ^\top,\ p=\phi^2/\|\phi\|_2^2\)。上式积分给 \(K\ge(0.49-15e)I\)。再令 \(H=ZZ^\top-pK\)，则 \(\int|a^\top H a|\le30e\)。取两个坐标方向及其规范化和，得两对角元各有 \(L^1\) 范数至多 \(30e\)，非对角元至多 \(60e\)。所以 \(\int\|H\|_{\rm op}\le120e\)。但逐点取垂直于 \(Z\) 的单位方向即得 \(\|H\|_{\rm op}\ge p\lambda_{\min}(K)\)，因而 \(120e\ge0.49-15e\)，即 \(e>1/300\)。这就证明了 (1)。

本附录用到同一室的两条实模态，适用任意更高重数。凡满足抽象谱条件的室都须付出这一代价，故单凭此界无法验证出射 Cauchy 匹配。一般唯一性仍未闭合。
