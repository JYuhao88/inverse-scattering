# 第二十八轮　局部牛顿势检验与任意大网络

[单方 27/50 定理](round-twenty-eight-balanced.md) · [数据给出的支撑界](round-twenty-eight-pair.md) · [本轮总报告](round-twenty-eight.md)

取三维非空有界连通光滑声软体 \(D\)，外域连通，固定实单位方向、正波数、零总场迹、Sommerfeld 出射修正及完整复远场。比较体满足同样条件。以下检验均只管参考体。势核 \(N(r)=1/r\)，卷积记 \(N*\sigma\)。

## 1　局部检验

[Danus 事实 caf09b22e19965a0](../../experiments/danus/signed-runs/round28-local/caf09b22e19965a0.md) · [审查](../../experiments/danus/signed-runs/round28-local/verification.json)

先用 \(1/k\) 作长度单位。任取正的有限紧支测度 \(\sigma\)，只需 \(V=N*\sigma\ge1\) 于 \(\partial D\)，可用平衡测度。对 \(0<L<\pi\) 记
\[
 m=\frac{L/\sqrt2}{\sin(L/\sqrt2)},\quad a=2m-1,\quad
 J_L=\sup_x\int\frac{d\sigma(z)}{\max(L,|x-z|)}.
\]
若有不同同测体，则
\[
                  J_L\ge \frac{2\sin L}{aL+(a+4m)\sin L}.              \tag{1}
\]
任一尺度上严格逆转即排除全部竞争者。这个式子没有上限约束 \(\sigma\) 的总质量。

**证明。** 令 \(U\) 为补零物理总场，\(\mu=|\partial_\nu U|dS/(4\pi)\)，\(P=N*\mu\)。[配平证明的 (4)、(5)](round-twenty-eight-balanced.md)在 \(\theta=L/\sqrt2\) 仍成立。将 \(|U|\le1+P\) 代入右侧，得逐点式
\[
             P(y)+|U(y)|\le a+2m\,\operatorname{avg}_{|x-y|=L}P(x).
\]
记右侧球均值的上确界为 \(B\)。壁上有 \(P\le(a+2mB)V\)。由于 \(P\) 在壁外两侧调和，\(V\) 超调和，比较原理把该不等式推广到全空间。对任意有限测度的势可先光滑化，紧壁上由下半连续性得到任意小的一致误差，再取极限。球均值得 \(B\le(a+2mB)J_L\)。

若同测体不同，仍记填充体为 \(K\)，则 \(P\ge1\) 于 \(K\)。在非空差异域中取一个实相的正部，归一到最大值一，向外延零记为 \(f\)。由下节截断论证，\((\Delta+1)f\ge0\)。关于最大点 \(y_0\) 的半径 \(L\) 球面上，\(f\) 均值至少 \(\sin L/L\)。所以落在 \(K\) 中的面积比例 \(p\ge\sin L/L\)。记该球面 \(P\) 的均值为 \(F\)。由
\[
 |x-z|\le 2\max(L,|y_0-z|),\qquad F=\int \frac{d\mu(z)}{\max(L,|y_0-z|)}
\]
知全球面 \(P\ge F/2\)。在 \(K\) 上改用下界一，即得
\[
 B\ge F\ge p+(1-p)F/2,\qquad B\ge\frac{2\sin L}{L+\sin L}.
\]
因 \(B/(a+2mB)\) 递增，(1) 得证。

特别取 \(L=\pi/2\)，由正弦交错级数 \(m<1.25\)，(1) 右端大于 \(11/50\)。改用 \(1/K_0\) 作长度单位，若某集合上 \(V\ge1\) 且 \(J_{\pi/2}\le11/50\)，则闭包落在其中的任一合格实体对 \(0<k\le K_0\) 的每次单波实验均唯一。事实上按 \(t=k/K_0\le1\) 缩坐标并将测度质量也乘 \(t\)，对应点的 \(V\) 不变而 \(J_L\) 变成原先的 \(J_{L/t}\le J_L\)。证明中没有合用不同频率的观测。

## 2　独立的 Yukawa 比较

[Danus 事实 b1e80c858163e52b](../../experiments/danus/signed-runs/round28-screen/b1e80c858163e52b.md) · [审查](../../experiments/danus/signed-runs/round28-screen/verification.json) · [首次网关错误](../../experiments/danus/signed-runs/round28-screen/gateway-error/receipt.json)

恢复有量纲坐标。任取 \(\lambda>0\)，正的有限紧支测度 \(\sigma\)，定义
\[
 V(x)=\int\frac{e^{-\lambda r}}r d\sigma(z),\quad
 M(x)=(1+k^2/\lambda^2)\int\frac{1-e^{-\lambda r}}r d\sigma(z),
 \quad r=|x-z|.
\]
第二个核在零点取连续值。令 \(a=\sup M,\ b=\max_{\partial D}M,\ c=1+\lambda^2/k^2\)。若 \(V\ge1\) 于壁，则
\[
               b+a+a/(2c)\le1\quad\Longrightarrow\quad\text{唯一}.    \tag{2}
\]
当 \(b<1\) 时还有对全部同测体的填充体包含关系 \(K\subset\{V+M\ge1-b\}\)。

令 \(G=e^{-\lambda r}/(4\pi r),\ \Phi=e^{ikr}/(4\pi r),\ N_0=N/(4\pi)\)。补零物理场减去入射为 \(s=\Phi*\rho,\ \rho=-\partial_\nu U\,dS\)。设 \(Y=G*\rho\)，则
\[
 s=Y+(k^2+\lambda^2)\Phi*Y,\qquad
 M=(k^2+\lambda^2)N_0*V,\qquad
 -\Delta(V+M)=4\pi\sigma+k^2 V.
\]
用两基本解的卷积差商即可。具体地 \(\Phi*G=(\Phi-G)/(k^2+\lambda^2)\)，两边均径向、原点有界、满足同一受迫方程及出射条件。左侧的出射性由平移距离 \(s_0<r\) 时球均值 \(\Phi(r)\sin(ks_0)/(ks_0)\) 及 \(G\) 的指数尾得出。\(N_0*G=(N_0-G)/\lambda^2\) 同理。这也给卷积换序所需的绝对可积性。

设 \(B=\max_{\partial D}|Y|\)。比较 \(Y\) 的任意旋转实部和 \(BV\)，得内外两侧 \(|Y|\le BV\)。于是 \(|s-Y|\le BM\)。壁上 \(|s|=1\)，故 \(B\le1+bB\)，继而 \(|s|\le(V+M)/(1-b)\)。在填充体外壁上 \(|s|=1\)，由 \(V+M\) 超调和得所述包含关系。比较任意势的代表值时，可先对势光滑化，再用球均值收敛到中心牛顿势值，核的连续差项直接取极限。

若有不同比较体，取差异域中一个实相 \(w\) 的正部归一到最大值一。用凸函数在 \(\epsilon\) 以下取零、导数介于零和一、在 \(2\epsilon\) 以上斜率一，复合后支集紧含于该域。链式法则给 \((\Delta+k^2)f_\epsilon\ge-2k^2\epsilon\)，取分布极限得正部零延拓 \(f\) 满足非负右端。以最大点为中心取球均值 \(m_f\)。先把 \(f\) 卷积光滑化，由
\[
       (r m_f)''+k^2 r m_f\ge0
\]
和正弦核在半波长内的非负性，取极限即 \(m_f(r)\ge\sin(kr)/(kr)\) 对 \(0<kr<\pi\) 成立。所以最大点 \(x_0\) 满足
\[
 k^2(N_0*\mathbf 1_K)(x_0)>k^2\int_0^{\pi/k}r\,m_f(r)\,dr\ge2.
\]
严格性来自最大点附近有开集 \(f<1\)，因非零常数不能解方程。在 (2) 下 \(1-b-a>0\)，由填充体上 \(V\ge1-b-a\) 得 \(a\ge M(x_0)>2c(1-b-a)\)，矛盾。

## 3　任意大容量、体积及最小宽度，且对其中所有子体有效

[Danus 事实 10ffbf409b1d2721](../../experiments/danus/signed-runs/round28-network/10ffbf409b1d2721.md) · [审查](../../experiments/danus/signed-runs/round28-network/verification.json)

用 \(1/K_0\) 作长度单位，取有限个球，球心两两至少相距 \(T\)，半径 \(r_j>0\)。再任加有限条线段。下列条件任一成立时，该并集有开邻域，包含在其中的任一合格闭实体，对全带内每个单独实验都唯一。
\[
 \frac{2}{\pi}\max r_j+\frac2T\sum r_j<\frac{11}{50},\quad\text{或}\quad
 \max m_j+\frac2T\sum m_j<\frac29,\qquad m_j=r_je^{r_j}.
\]
第一条用第 1 节，在中心放质量 \(r_j\)。第二条用第 2 节，取 \(\lambda=K_0\)，在无量纲中心放质量 \(m_j\)。截断核或连续差核在最近中心以外都至多 \(2/T\)，最近处分别至多 \(2/\pi\) 或一。第二条使 \(a,b\le4/9,c\ge2\)。两条均有严格余量，把质量略增，使覆盖势在球上严格大于一。在线段上放任意小正线密度，覆盖势在其上对数发散，包括端点。控制核有界，仍可保持预算。覆盖势大于一的开集满足要求。

例如取 \(n\ge4\) 个半径 \(1/100\) 的球，球心取间距 \(T=n^2\) 的格点，含 \(0,Te_1,Te_2,Te_3\)。以嵌入的多边形树连各球，在球端径向出入。一般位置可避开其他边和球。于上述开集内圆滑拐角，用细管连接同心半径 \(1/2\) 倍的小球，光滑化接口并保留 \(1/3\) 倍的小球。树状连接保持边界连通，外域连通。体积至少线性增长，最小宽度至少 \(T/\sqrt3\)。在保留的小球面上等分概率作牛顿能量试验，上界 \(300/n+2/T\) 趋零，容量趋无穷。

[旧的连通网络结果](../dilute-connected-network-uniqueness.md)已经有任意大的可识别例子。本轮给出覆盖整个邻域中**每个**合格子体的几何检验，一个检验可覆盖整段频带。没有给出细管厚度的统一下界，更没有覆盖密集填充的任意大实体。以上势论为纸笔论证。
