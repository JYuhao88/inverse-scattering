# 第二十八轮　从极限零弧到每个实际比较体的公开窄带

[出口极限](round-twenty-four-exit.md) · [逐尺度曲率](round-twenty-five-cross.md) · [满秩排除](round-twenty-six-curvature.md) · [秩一真实开弧](round-twenty-seven-rank.md)

## 1　几何对象及结论

固定任意有界、非空、连通的光滑域 \(I\subset\mathbb R^3\)，其外域 \(X=\mathbb R^3\setminus\overline I\) 连通，记 \(S=\partial I\)。每个比较体 \(O_j\) 满足相同的基本几何条件，\(I\not\subseteq O_j\)。两体在同一束 \(e^{ik_j d_j\cdot z}\) 下具有相同完整复远场，\(0<k_j\le K\)，\(d_j\) 为实单位向量，照明参数收敛。总场在对应壁上为零，散射场满足 Sommerfeld 出射条件。记 \(q_j\) 为参考总场沿 \(I\) 外法向的导数，星号指极限实验。

设 \(G_j\) 为两个闭体之外的无界分量，令
\[
 P_j=(S\cap\overline G_j)\setminus\overline O_j,\qquad
 E_j=X\cap\partial O_j\cap\overline G_j .
\]
假设 \(\sup_{z\in S\cap\overline G_j}\operatorname{dist}(z,\overline O_j)\to0\)，取 \(p_j\in P_j\) 趋于 \(p\)。本篇专门处理 \(\nabla_S^2 q_*(p)\) 秩一且其非零特征方向不是 \(S\) 主方向的情形。无需比较体的曲率界、接缝数上界或拓扑控制。

使用[上轮真实开弧定理 40b98cd36965a6ab](../../experiments/danus/signed-runs/round27-actual/40b98cd36965a6ab.md) 中的固定复数归一化和切图 \((u,v)\)，使 \(q_*\) 的二次项为 \(3u^2\)。在 \(p\) 附近取
\[
 C_j=\{\partial_u\Re q_j=0\},\qquad C=\{\partial_u\Re q_*=0\}.
\]
每条曲线从 \(v=0\) 处开始计弧长 \(y\)，沿壁横向有符号测地距离记为 \(x\)。隐函数定理和测地线的光滑依赖保证这组移动 Fermi 坐标趋于极限坐标。在极限图中已知
\[
 \Re q_*=x^2 A(x,y),\qquad \Im q_*=x^N B(x,y),\quad
 N=3m-1,\quad m\ge2,\quad A(0,0)=3,\quad B(0,0)\ne0.
\]

**第一条结论。** 在固定非零弧长区间 \(J\) 上，充分靠后的每个实验都有两条真正的横交接缝 \(x_j^\pm(y)\)。它们之间**整条开带都属于 \(P_j\)**。在移动图中写 \(\mu_j(y)=\Re q_j(0,y)\)，\(h_j=\sqrt{\max_J|\mu_j|}\)。有 \(h_j>0,\ h_j\to0\)，且
\[
 -1\le\mu_j/h_j^2\le-1/2,\quad |\mu_j'|\le C h_j^2,\qquad
 c h_j\le\pm x_j^\pm\le C h_j,\quad |(x_j^\pm)'|\le C h_j.
 \tag{1}
\]
两条接缝均光滑趋于 \(C\) 的同一段。极限弧上的每一点都由 \(P_j\) 逼近，而真实比较壁的公开部分满足
\[
                  \int_{E_j}(\kappa_1+\kappa_2)^2\,dS\ge c/h_j . \tag{2}
\]
\(h_j\) 度量局部带宽。它与最大公开距离以及整壁的最大内切盘半径是不同的量。

**第二条结论。** 在极限 Fermi 图中，记
\[
 a(y)=A(0,y)/3>0,\qquad b(y)=B(0,y),\qquad
 \beta(y)=\partial_s g^{xy}(0,y,0),\qquad L(y)=a(y)\sqrt{|\beta(y)|}.
\]
其中 \(s\) 为参考壁外侧距离，\(g^{xy}\) 是平行曲面的逆度量分量，\(\beta\) 在符号约定下为两倍测地扭率。取 \(J\) 足够小使 \(\beta\ne0\)。带宽之比在 \(J\) 上一致收敛，且极限场的高阶振幅满足精确恒等式
\[
 \frac{x_j^+(y)-x_j^-(y)}{x_j^+(0)-x_j^-(0)}
       \longrightarrow\left(\frac{L(y)}{L(0)}\right)^{-1/4},\qquad
 b(y)=C_* a(y)^{(3m+1)/4}|\beta(y)|^{3(m-1)/8},\quad C_*\ne0. \tag{3}
\]
若这段弧在上述条件下连通延伸，保持同一相位、次数和定向，到达 \(a\) 仍正且 \(\beta\) 有有限 \(r\) 阶零点的光滑端点，则必须 \(8\mid r(m-1)\)。例如简单零点只允许 \(m\equiv1\bmod8\)。未预设必有这样的端点。

## 2　两次归一化与反射的第一项误差

[Danus 事实 085b742ccf6a8cd9](../../experiments/danus/signed-runs/round28-arc/085b742ccf6a8cd9.md) · [AI 核验 3c0957b54277f955](../../experiments/danus/signed-runs/round28-arc/verification.json)

### 2.1　在缩小的弧上统一归一

先证在某个固定 \(J=[-\rho,\rho]\) 上式 (1) 中关于 \(\mu_j\) 的两个估计成立。若无这样的区间和常数，可取 \(\rho\to0\)、待证常数趋于无穷，并选取任意靠后的违例实验。由于 \(\mu_j\to0\) 光滑，取对角子列保证 \(p_j\) 在移动图的区间内部且 \(h=h_j=o(\rho^M)\) 对每个固定 \(M\) 成立。这里 \(h>0\)。由[上轮的公开线段论证](round-twenty-seven-rank.md)，\(\Re q_j(p_j)<0\)，否则从附近正公开点沿严格凸方向走固定小距离，不会穿过法向迹为零的前沿，终点聚点将违反[出口定理](round-twenty-four-exit.md)。在原 \(u\) 方向取极小值只会降低取值。

在移动图中
\[
     \Re q_j=\mu_j(y)+x L_j(y)\mu_j'(y)+x^2 A_j(x,y),
\]
其中 \(L_j\) 是横向与弧长坐标向量的 \(v\) 分量之比，\(A_j\to A\) 光滑。这里 \(L_j\) 与式 (3) 的 \(L\) 作用不同。按[上轮坐标变换](round-twenty-seven-rank.md)取 \(r=s+\lambda_j s^2/4\)，\(\lambda_j=\partial_s g^{xx}|_{s=0}\)。方程除以 \(rr\) 系数，再将场乘以适当的正指数使新一阶法向系数在壁上为零。记变换后的实场为 \(U_j\)。第二实场 \(V_j\) 取变换后虚场减去一个常数倍的 \(U_j\)，使其壁面法向迹在 \(y=0\) 的 \(x^2\) 系数为零。该常数趋零。

暂略实验下标，设
\[
 g_l(y)=\partial_x^l\partial_r V_j(0,y,0)/l!,\quad
 B_h=\max_{y\in J,\,0\le l\le N} h^l |g_l(y)|,\quad
 u_j=\mu_j/h^2,\quad b_{jl}=h^l g_l/B_h.
\]
于是 \(B_h\ge c h^N\)，\(|u_j|\le1,\ \max|b_{jl}|=1,\ b_{j2}(0)=0\)。每个固定阶导数均为 \(O(h^{-\epsilon})\)，其中 \(\epsilon>0\) 可任意小。确实，粗高阶导数界为 \(O(h^{-N})\)。在 \(J\) 内长度 \(\delta=h^\eta\) 的区间上取 \(M\) 个等距点作插值，\(l\) 阶导数界为 \(C(\delta^{-l}+\delta^{M-l}h^{-N})\)。先取 \(\eta l<\epsilon\)，再取 \(\eta(M-l)\ge N\)。由对角选择，这样的区间在端点也可单侧放入。

### 2.2　缩放横截面

保持 \(y\) 不变，取
\[
 U_h=U_j(hX,y,hT)/h^3,\qquad V_h=V_j(hX,y,hT)/(h B_h).
\]
用上标 \(P\) 记其在 \((X,T)=(0,0)\) 到 \(N+3\) 次的 Taylor 多项式。对有界盒、任意固定阶 \(y\) 导数和至多两次 \(X,T\) 导数，余项均为 \(O(h^3)\)。若 \(\mathcal H p\) 表示法向数据为 \(p\) 的平面奇调和延拓，令
\[
       p_h=u_j(y)+A_j(0,y)X^2,\qquad q_h=\sum_{l=0}^N b_{jl}(y) X^l .
\]
则
\[
       U_h^P=\mathcal H p_h+O(h^{1-\epsilon}),\qquad
       V_h^P=\mathcal H q_h+O(h^{1-\epsilon}).                  \tag{4}
\]
该估计也适用于任意固定阶 \(y\) 导数。壁面数据直接由 Taylor 展开得到，其中 \(L_j\mu_j'/h=h L_j u_j'\)。缩放方程的主部为 \(\Delta_2=\partial_{XX}+\partial_{TT}\)，其余系数为 \(O(h)\)，无额外 \(\partial_{TT}\) 项。比较到 \(N+1\) 次项并按 \(T\) 的次数递推时，扰动项中的 \(y\) 导数只作用于较低 \(T\) 阶，故可同时对每个固定导数阶数归纳。

上标 \(+,-\) 表示关于 \(T\) 的偶、奇部分。记
\[
                \mathcal M(H)=T\int_0^T t\,\partial_X H(X,t)\,dt .
\]
对 \(F^P=U_h^P,V_h^P\)，令 \(P_0=p_h,q_h\) 分别对应。则
\[
          (F^P)^+=-\tfrac12 h^2\beta_j(0,y)
                 \mathcal M(\mathcal H(\partial_y P_0))+O(h^2). \tag{5}
\]
这里最后的 \(O(h^2)\) **没有损失 \(\epsilon\)**。为核对，只有一阶 \(X\) 系数含 \(h\) 阶项，其作用于未取 \(y\) 导数的有界量。涉及 \(y\) 导数的项是 \(O(h^2)O(h^{-\epsilon})\)，故偶部分按零初值递推先得 \(O(h)\)，同时其 \(y\) 导数由式 (4) 为 \(O(h^{1-\epsilon})\)。在偶方程中，一阶 \(X\) 的 \(T\) 无关部分作用于此 \(O(h)\) 偶部，其余系数已为 \(O(h^2)\)。\(XX\) 误差、\(XT\)、一阶 \(T\) 及零阶都是 \(O(h^2)\) 乘有界项。\(yT\) 项为 \(O(h^3)O(h^{-\epsilon})\)。\(yy,y\) 项中，\(T\) 无关的 \(O(h^2)\) 系数作用于偶部的 \(y\) 导数，系数随 \(T\) 的变化为 \(O(h^3)\)。只余 \(2h^2\beta_j(0,y)T\partial_{Xy}\) 可能超过 \(O(h^2)\)。利用 \(\Delta_2\mathcal M(H)=4T\partial_X H\) 即得式 (5)。特别地 \((U_h^P)^+=O(h^2)\)，因为 \(\partial_X\) 消去 \(u_j'T\)。

## 3　每一条实际接缝都必须延伸

### 3.1　先在正高度同步比较

对 \(2\le T\le3,\ y\in J\)，由式 (4) 得到两条一致分离的单根，靠近
\[
                  Q_h=u_j(y)+A_j(0,y)(X^2-T^2/3)=0.
\]
先在 \(p_j\) 的弧长坐标处讨论。那里实迹负区间的两个端点是真实接缝，因为整段不能越过迹为零的前沿，端点又不可能仍公开，否则会有正公开点趋于 \(p\)。变换后实场除以 \(r\) 在固定小盒内对 \(x\) 严格凸、对 \(r\) 严格凹，在 \(r=0\) 法向导数为零，两个 \(x\) 端面正。故两条根可从接缝追到 \(r=hT\)。横交保证最初在实际公开壁上。由 Rellich 与唯一延拓，两场在 \(G_j\) 中相同。连通正则根图若与 \(E_j\) 相交，局部同维零图重合，交集相对开且闭，故沿图保持公开性。再在高度 \(hT\) 沿整个 \(J\) 传播，两条根上 \(V_h\) 全部为零。这一步没有提前假定接缝能沿壁延伸到整个区间。

### 3.2　先控制非常数项，再控制井深

设 \(D=\max_{y\in J,\,1\le l\le N}|b_{jl}'(y)|\)。若子列 \(D\to\infty\)，在最大点取子列使 \(u_j\to u_0,\ b_{jl}'/D\to d_l\) 对 \(l\ge1\) 成立。记
\[
 U_0=T(3X^2+u_0-T^2),\qquad H=\mathcal H\left(\sum_{l=1}^N d_l X^l\right),\quad
 \max|d_l|=1 .
\]
由式 (5)，偶部分除以 \(h^2D\) 后，第一场趋零，第二场趋于 \(-\beta(0)\mathcal M(H)/2\)。没有比较 \(u_j'\) 或 \(b_{j0}'\) 与 \(D\) 的大小。

为把正高度共根转化为偶部的约束，先将 \(V_h^P/T\) 在 \(X\) 变量中除以 \(Q_h\)。把商项中的 \(Q_h\) 换成 \(U_h^P/T\)，误差 \(O(h^{1-\epsilon})\)。再对误差做同一除法与替换，累计四次，取 \(\epsilon=1/8\)，得
\[
 V_h^P/T=(U_h^P/T) C_h+R_h+O(h^3),\qquad\deg_X R_h\le1.
\]
次数一致有界，除式首项离零，商 \(C_h\) 的系数有界。在两个实际根处，左端与右端第一项都为 \(O(h^3)\)。两根分离迫使 \(R_h\) 的两个一次式系数在 \(2\le T\le3\) 上一致为 \(O(h^3)\)，有界次数再给逐系数估计。乘回 \(T\) 后取偶部，由于乘以 \((U_h^P)^-\) 的有限维线性映射在其像上有一致有界的左逆，\((C_h)^-/(h^2D)\) 保持有界。过极限，得 \(\mathcal M(H)\) 在 \(U_0\) 的两个正高度根处为零，再由 \(X\) 的二次式除法延伸至所有充分大的 \(T\)。

这与[上轮二维矩检验](round-twenty-seven-rank.md) 矛盾。若 \(H\) 的最高次为 \(n\ge2\)，首项是非零实数乘 \(\Im(X+iT)^n\)。沿 \(X\to+\infty,\ T^2=3X^2+u_0\)，矩的最高系数正比于
\[
         \frac{\sin((n+1)\pi/3)}{n+1}-\frac{\sqrt3}{2}\cos(n\pi/3)\ne0 .
\]
因此 \(D\) 有界。对角选出的弧长趋零，故所有 \(l\ge1\) 的 \(b_{jl}\) 在子列上一致趋于常数 \(B_l\)，其中 \(B_2=0\)。至少另有一个 \(B_l\ne0\)。若全部为零，在归一化模一的点就只有 \(b_{j0}\to\pm1\)，此处第二场趋于 \(\pm T\)，不可能在两条实际根上为零。

再令 \(D'=\max_J\max(|u_j'|,|b_{j0}'|)\)。若趋于无穷，在最大点取极限 \(u_j\to u_0,\ b_{j0}\to B_0,\ (u_j',b_{j0}')/D'\to(c,c')\ne(0,0)\)。两场与其除以 \(D'\) 的 \(y\) 导数分别趋于
\[
 U_0,\qquad V_0=\mathcal H\left(\sum B_l X^l\right),\qquad cT,\qquad c'T .
\]
在实际两根上沿 \(y\) 微分并过极限，得
\[
                 V_0=0,\qquad c'T=\frac{\partial_X V_0}{\partial_X U_0}\,cT .
\]
若 \(c=0\) 则 \(c'=0\)，否则调和多项式 \(V_0-(c'/c)U_0\) 及其 \(X\) 导数在一弧上为零。沿弧微分给出全梯度为零，调和 Cauchy 唯一性使两多项式成比例。这和 \(B_2=0\) 而另有非常数系数非零矛盾。因此 \(D'\) 也有界。

由于 \(\max|u_j|=1\)，且在区间内某处为负，导数有界和区间缩小给出 \(u_j\le-1/2\)。这与最初挑选违反界的对角序列矛盾。于是存在一个固定区间和统一常数满足式 (1) 的井深部分。

### 3.3　从负井回到比较体

以下固定这个区间。对 \(x=hX\)，壁上实迹除以 \(h^2\) 后为
\[
                  u_j+h X L_j u_j'+X^2A_j(hX,y).
\]
它有两个异号的一致正则根，模可比于一。隐微分给出有界斜率，因为 \(h u_j''\to0\)。所有固定高阶导数由插值和隐微分为 \(O(h^{-\epsilon})\)，这里每个有限乘积可先选更小的 \(\epsilon\)。所以两张原图满足式 (1)，并光滑收敛到同一段 \(C\)。负带连通且含 \(p_j\)，整带在 \(P_j\) 中。端点若仍在 \(P_j\)，从附近正公开点再次作固定小线段，与出口定理矛盾。故两条图确为横交接缝。

在 \(J\) 的中间半段及 \(h\le r\le2h\) 上，两个正高度根都属于公开壁。在任意中心 \(y_0\) 处令 \(y=y_0+hY\) 作各向同性放大。根据式 (4) 及其导数估计，沿子列两根在有界盒上 \(C^2\) 收敛到柱面
\[
               X=\pm\sqrt{T^2/3-u_0/A_0},
\]
其中 \(-1\le u_0\le-1/2\)，\(A_0\) 位于正实轴固定紧集。图的空间坐标因 Fermi 标架在每一中心正交而趋于等距变换。极限柱面在 \(1\le T\le2\) 上的曲率和的模有一致正下界。原图 \(|\kappa_1+\kappa_2|\ge c_1/h\)，沿 \((y,r)\) 投影的面积下界为 \(c_2 h\)。积分即证式 (2)。

## 4　精确宽度与端点的阶数

[Danus 事实 3cb82d1c4b5ad136](../../experiments/danus/signed-runs/round28-width/3cb82d1c4b5ad136.md) · [AI 核验 f070296212b3b2d3](../../experiments/danus/signed-runs/round28-width/verification.json)

### 4.1　带参数的多项式极限

现在 \(J\) 不再缩小。沿用第 2 节的归一，式 (4)、(5) 在固定区间仍成立。第 3.2 节中对 \(l\ge1\) 的 \(b_{jl}'\) 估计也成立。若其最大值发散，取最大点趋于 \(y_0\)。只需将该证明中的 \(3\) 换成 \(3a(y_0)>0\)，把极限腰线写成 \(T^2=3X^2+u_0/a(y_0)\)。独立于常数项的二维矩检验仍给矛盾，因为 \(\beta(y_0)\ne0\)。沿实际单根图求导，根的 \(y\) 导数由 \(u_j'\) 有界及式 (4) 可控，第二场的导数中唯一可能无界的是 \(b_{j0}'T\)，故它也有界。

从而 \(u_j,b_{jl}\) 有一致收敛的 Lipschitz 子列，记极限为 \(u,b_l\)，一阶导数弱星收敛。取
\[
 z=X+iT,\qquad w=z^3+v(y)z,\qquad v=u/a<0 .
\]
放大场的极限为
\[
                U=a\Im w,\qquad V=\mathcal H\left(\sum b_l X^l\right).
\]
由 \(T^2=3X^2+v\) 的两条正根及 \(T=0\) 的零迹，\(U\) 整除 \(V\)，记 \(R=V/U\)，它关于 \(T\) 为偶多项式，系数对 \(y\) 为 Lipschitz。

还要对**固定的极限实验**独立做同一计算。自由选择 \(h\downarrow0\)，取极限图和未减主相位的原虚相位，分别除以 \(h^3,h^{N+1}\)。由真实开弧分解，所得极限为
\[
               U=a\Im z^3,\qquad V=\frac{b}{3m}\Im z^{3m}.
\]
此时 \(v=0\)。在每个固定小正高度，实场的两根也是虚场的零点。由[上轮真实双根延拓](round-twenty-seven-rank.md)，先在 \(y=0\) 得到，继而在 \(J\) 上沿两条一致正则图传播。故下面的计算对两种放大都有效。

### 4.2　保留 \(h^2\) 误差的确切系数

略去实验下标，令 \(J_0\) 为法向图的体积密度，\(p_0=\partial_s\log J_0|_{s=0}\)。在物理法向图中
\[
  g^{xx}=1+\lambda s+O(s^2),\quad g^{xy}=\beta s+O(s^2),
  \quad g^{yy}=\gamma^{-2}+O(s),\qquad\gamma(0,y)=1.
\]
在本计算中 \(\beta,\lambda\) 允许依赖 \(x,y\)，最终系数均取在 \(x=0\)。改用 \(r=s+\lambda s^2/4\)，除以 \(rr\) 系数 \(1+\lambda s+O(s^2)\)，再将场乘以 \(\exp(r(p_0+\lambda/2)/2)\)。方程中乘 \(\partial_{xr}\) 的系数变为 \(\lambda_x r^2/2+O(r^3)\)。新一阶 \(x\) 系数在核心壁弧的法向导数为
\[
                        \lambda_x/2+\beta_y .                   \tag{6}
\]
确实，原一阶系数是
\(\partial_x g^{xx}+\partial_y g^{xy}
 +g^{xx}\partial_x\log J_0+g^{xy}\partial_y\log J_0\)。
其法向导数在核心处为 \(\lambda_x+\beta_y+\lambda\partial_x\log\gamma+\partial_x p_0\)，因为沿核心 \(\partial_y\log\gamma=0\)。除以 \(rr\) 系数去掉 \(\lambda\partial_x\log\gamma\)，指数变换再减 \(\partial_x(p_0+\lambda/2)\)，即得式 (6)。

对极限为 \(F=U,V\) 的任一放大场，Taylor 多项式的偶部分除以 \(h^2\)，系数在 \(y\) 上弱星趋于
\[
 \mathcal E(F)=
 -\frac{\beta}{2}\mathcal M\!\left(\left(\partial_y+
               \frac{\beta'}{2\beta}\right)F\right)
 -\frac{\lambda_x}{12}T^3\partial_X F.                           \tag{7}
\]
固定实验时是普通收敛。事实上，式 (5) 和已证一阶导数界给出偶部 \(O(h^2)\)，其固定阶 \(y\) 导数为 \(O(h^{1-\epsilon})\)。因此，\(T\) 无关的一阶 \(X\) 项含 \(h\) 因子，作用于偶部后可忽略。\(T\) 无关的 \(yy,y\) 项含 \(h^2\) 因子，作用于偶部导数后同样可忽略。二阶小量中的 \(T^2\partial_{XX}, T\partial_T\) 和零阶项保持奇偶性。只有下列算子破坏奇偶性，
\[
  2\beta T\partial_{Xy}+\beta' T\partial_X
              +\frac{\lambda_x}{2}(T\partial_X+T^2\partial_{XT}).
\]
取负号作用于奇调和主项，得到偶部校正的 \(\Delta_2\) 方程。因
\(\Delta_2\mathcal M(H)=4T\partial_X H\) 且
\(\Delta_2(T^3\partial_X F)=6(T\partial_X+T^2\partial_{XT})F\)，
两个零初值恰给式 (7)。次数未超出 \(N+3\)。这里一阶系数的导数有界并弱星收敛，乘子系数一致收敛，式 (4) 的一次导数误差趋零；更高阶导数只出现在可忽略项中。

第 3.2 节的四次有限维除法给出 \(V_h^P=U_h^P C_h+O(h^3)\)。乘以 \((U_h^P)^-\) 的逆在像上由紧性一致有界，故 \((C_h)^-=O(h^2)\)，其偶部一致趋向 \(R\)。取乘积的偶部分除以 \(h^2\)，对剩余有界系数提取弱星极限，便得 \(\mathcal E(V)-R\mathcal E(U)\) 是 \(U\) 的多项式倍数，对几乎处处的 \(y\) 成立。在 \(U=0\) 的腰线上，式 (7) 的 \(T^3\partial_X\) 项由 \(V=UR\) 自动抵消。令
\[
 \delta=\frac{\beta'}{2\beta},\qquad D=\frac{a'}a+\delta,
\]
则有
\[
    \mathcal M((\partial_y+\delta)V)
             =R\mathcal M((\partial_y+\delta)U)
               \quad (T^2=3X^2+v,\ T>0).                       \tag{8}
\]

### 4.3　最高次和低两次的相容性

每个这样的奇调和多项式都能写成
\[
                      V=\Im\sum_{l=1}^{n}c_l(y)w^l
\]
且系数实值并 Lipschitz。理由是最高次项为 \(\Im z^k\) 的实倍数，腰线无穷远角 \(\pi/3\) 迫使 \(3\mid k\)。减去相应倍数的 \(\Im w^{k/3}\) 后重复，允许中间系数为零。这是保留 Lipschitz 依赖的三角消元。腰线上 \(w=W=-8X^3-2vX\) 为实数，故
\[
            R=\frac{1}{a}\sum_{l=1}^n l c_l W^{l-1}.
\]
以下小标只表示次数，在腰线上定义
\[
 L_l=\frac{\mathcal M(\Im w^l)}{T^2},\qquad
 R_l=\frac{\mathcal M(\Im(z w^{l-1}))}{T^2},\qquad L_0=0 .
\]
由 Cauchy–Riemann 方程，对实系数多项式 \(P(z)\) 取常数为实的原函数，
\[
 \frac{\mathcal M(\Im P)}{T^2}
           =\frac{\Im \int P(z)\,dz}{T}-\Re P(z).
\]
从而 \(R_1=0\)，并有
\[
 L_l=-\frac{3l W^l}{3l+1}+
      \frac{2l v}{3l+1}(R_l+X W^{l-1}),\qquad l\ge1 ,
\]
\[
 R_l=-\frac{3l-3}{3l-1}X W^{l-1}
       -\frac{2(l-1)v^2}{3(3l-1)}(L_{l-2}+W^{l-2}),\qquad l\ge2 .
\]
前式来自 \((zw^l)'=(3l+1)w^l-2lvzw^{l-1}\)，后式来自
\((z^2w^{l-1})'=(3l-1)zw^{l-1}-2(l-1)vz^2w^{l-2}\) 和 \(3z^2=w'-v\)，此处撇号对 \(z\) 求导。特别地 \(L_1=-3W/4+vX/2,\ \deg L_l=3l,\ \deg R_l=3l-2\)（后者取 \(l\ge2\)）。

因 \(\mathcal M(\Im z)=0\)，式 (8) 化成关于 \(X\) 的恒等式
\[
 \sum_{l=1}^{n}\left[
       (c_l'+\delta c_l)L_l+l c_l v' R_l-
       D l c_l W^{l-1} L_1
       \right]=0.                                               \tag{9}
\]
现在撇号恢复为 \(y\) 导数。取 \(n\) 是最高的不恒零系数指标。移动极限由 \(\max|b_{jl}|=1\) 和一致收敛确保这样的 \(n\) 存在。比较 \(3n\) 次项，
\[
                   c_n'+\delta c_n=\frac{3n+1}{4}D c_n .         \tag{10}
\]
由绝对连续线性常微分方程唯一性，\(c_n\) 处处非零。若移动极限 \(n=1\)，则系数 \(b_2(0)=3c_1(0)=0\) 与此矛盾。固定实验的 \(n=m\ge2\) 亦已知。因此 \(n\ge2\)。将式 (10) 代回式 (9)，第 \(n\) 项的 \(W^n\) 与 \(vXW^{n-1}\) 两项恰好抵消，只余
\[
                         n c_n(v'+Dv/2)R_n .
\]
其余指标的次数至多 \(3n-3\)，而 \(R_n\) 次数为 \(3n-2\)，所以 \(v'+Dv/2=0\)。

### 4.4　核对归一化指数

移动实验有 \(v<0\)，且 \(D=(\log L)'\)。所以 \(v(y)/v(0)=(L(y)/L(0))^{-1/2}\)。放大后两真实端点趋于 \(u+3aX^2=0\) 的两根，宽度比等于 \(\sqrt{v(y)/v(0)}\)，于是式 (3) 的长度指数为 \(-1/4\)。任何收敛子列均有此值，所以全序列一致收敛。

固定实验有 \(c_m=b/(3m)\)。由式 (10)
\[
 (\log|b|)'=\frac{3m+1}{4}\frac{a'}a+
               \left(\frac{3m+1}{4}-1\right)\frac{\beta'}{2\beta}.
\]
这给出式 (3) 中的 \(a\) 指数 \((3m+1)/4\) 和 \(|\beta|\) 指数 \(3(m-1)/8\)。在满足同样局部条件的连通延伸上，公式可沿重叠弧传播。若平滑端点 \(a>0\) 而 \(\beta\) 有有限 \(r\) 阶零点，\(b\) 在单侧就是光滑非零因子乘 \(|y-y_0|^{3r(m-1)/8}\)，光滑性要求指数为整数，得到 \(8\mid r(m-1)\)。若闭弧上始终 \(\beta\ne0\)，上述两个公式自动单值，没有产生周期矛盾。

## 5　严格局部对照　有混合曲率的真实三张零面

下列对照为未另外送审的书面推导。它检验正频率方程及沿整条零弧的两相条件，不要求有界障碍物和单平面波出射远区。

取 \(\alpha\ne0,\ m\ge2,\ k>3m|\alpha|\)，令
\(\kappa_n=\sqrt{k^2-n^2\alpha^2}\)。在柱坐标 \((r,\theta,z)\) 中考虑
\[
 U=J_3(\kappa_3 r)\sin(3(\theta-\alpha z))
      +i J_{3m}(\kappa_{3m}r)\sin(3m(\theta-\alpha z)).
\]
径向 Bessel 方程和 \(z\) 方向的频率 \(n\alpha\) 说明每一项均解 \((\Delta+k^2)U=0\)。利用 \(J_n(\kappa_n r)/r^n\) 为 \(r^2\) 的整函数，并且在零点为 \((\kappa_n/2)^n/n!\ne0\)，可将每个实分量写成该整函数乘
\(\Im[(X+iY)^n e^{-in\alpha z}]\)，其中 \(X,Y\) 为横向笛卡尔坐标。故场在整条轴上光滑解析，两个实分量独立。

取参考螺旋面
\[
           \Phi(x,y)=(x\cos(\alpha y),x\sin(\alpha y),y)
\]
和中心曲线 \(C=\{x=0\}\)。其度量为 \(dx^2+(1+\alpha^2x^2)dy^2\)。在轴上混合第二基本形式分量为 \(\pm\alpha\)，两轴非主方向，\(|\beta|=2|\alpha|\)。两实分量都在该面及另两张相差 \(\pi/3,2\pi/3\) 的螺旋面上为零。法向导数沿参考面分别是 \(x^2\) 与 \(x^{3m-1}\) 乘以轴上非零的光滑因子。确切地，取法向
\[
        \nu=(-\sin(\alpha y),\cos(\alpha y),-\alpha x)/
                                     \sqrt{1+\alpha^2x^2},
\]
第 \(n\) 项的法向导数为 \(n x^{n-1}\sqrt{1+\alpha^2x^2}\, J_n(\kappa_n|x|)/|x|^n\)，在零点按连续性取值。因此 \(a,b,\beta\) 都沿轴为常数，振幅条件也满足。

这个例子表明仅凭极限场的局部 Helmholtz 方程、非主方向及三张共同零面，不能排除所需的开弧。没有构造出两条实际接缝趋于该轴的比较体序列。以上两项主定理通过独立 Danus AI 核验，未作 Lean 内核验证。未解决的问题仍包括这种窄带是否能由同一单平面波在两个有界声软体上真实产生。
