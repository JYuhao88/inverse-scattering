# 第 622 轮　全部公开交点的支撑深度和与投影面积

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [319](projection-319.md) · [386](height-386.md) · [426](ray-426.md) · [458](scalar-458.md) · [621](return-621.md)

## 1　固定对的排除式

本篇保留物理 \(k>0\)。用一件 \(I\) 的真实法导 \(q\) 和任一上界
\[
      Q\ge (4\pi)^{-1}\|q\|_{L^1(\partial I)},\quad Q>0,\qquad
      D=\operatorname{diam} I .
\]
另一件上取公开部分 \(\Gamma=\partial O\cap\partial G\)；\(G\) 是无界公共外域。严格嵌套 \(I\Subset O\) 时即整张外壁。设同测，按 [621](return-621.md) 只保留一个必要条件。令 \(Z=S_Iq\)，则 \(|Z|=1\) 在 \(\Gamma\setminus\bar I\) 成立，因为内件总场在那里零迹而纯束恒模一。**不需要**两件包含、凸性、解析、临界重数或角谱秩。可以交换两件再检验。

任取单位向量 \(v\)，令 \(h=h_I(v)=\sup_I v\cdot x\)，在平面 \(v^\perp\) 上写
\[
 T_u=\{t>0:u+(h+t)v\in\Gamma\},\qquad
 L(u)=\sum_{t\in T_u}t .
\]
所有 \(t\le Q\)，更有 \(\operatorname{dist}(u+(h+t)v,\partial I)\le Q\)，由实单层核的模即知。置 \(B=D+Q\)。对面积 \(0<m<\infty\) 的任意可测平面集 \(E\)，同测要求
\[
 \boxed{\quad
 \int_E L(u)\,du\ \le\
 Qm\left[\log(4/3)+
  2\log\left(1+2\sqrt{2\pi/m}\,Qe^{kB/2}\right)\right].\quad}            \tag{1}
\]
即使一条线上有许多返回片，左端也全部计入。由面积公式，左端是
\[
 \int_{\Gamma,\ \pi_v x\in E}(v\cdot x-h)_+\,|\nu_O\cdot v|\,dA ,
\]
其中 \(\pi_v\) 是横投影。光滑壁上临界投影值零测，亦可逐片取可数个单值图。孤立切点另用下文 (3)。若先给出全方向共同的 \(Q\)，一处违反即排除全部入射，包括最后一个孤立方向。\(Q\) 是一件的量，不是拟合假定反例之后的附加调整参数。对任意固定光滑 \(I\)，在方向紧球上正问题的连续性给出有限共同上界。显式例见 §4。

## 2　一个半平面控制整条射线

固定有交点的 \(u\)，源点 \(y\in\partial I\)，设 \(a=h-y\cdot v\ge0,\ b=|u-\pi_v y|\le B\)。在 \(\Re z>0\) 定义
\[
   r_y(z)=\sqrt{(z+a)^2+b^2},\qquad
   Z_u(z)=\frac1{4\pi}\int_{\partial I}q(y)\frac{e^{ikr_y(z)}}{r_y(z)}\,dA_y,
   \qquad F_u(z)=1-Z_u(z)\overline{Z_u(\bar z)} .
\]
取正实部根。实轴上 \(F_u(t)=0\) 于全部 \(T_u\)，又 \(F_u(2Q)\ge3/4\)。这里反射只共轭荷并改变指数号，**两份距离使用同一个根**。

写 \(w=z+a\)。\(\Im r_y\) 与 \(\Im w\) 同号，\(\Re r_y\ge\Re w\)，后一式由平方或固定 \(w\) 对 \(b^2\) 微分得出。故 \(|\Im r_y|\le|\Im z|\)。又 \(|r_y+w|\ge|r_y-w|\)，乘积的模为 \(b^2\)，故 \(|r_y-w|\le b\)。所有 \(\Im r_y-\Im z\) 都在同一长度至多 \(B\) 的区间。因此成对指数至多 \(e^{kB}\)，与平面上纵坐标无关。记
\[
        N_u(z)=\frac1{4\pi}\int_{\partial I}\frac{|q(y)|}{|r_y(z)|}\,dA_y.
\]
则
\[
          \log^+|F_u(z)|\le 2\log(1+e^{kB/2}N_u(z)).                  \tag{2}
\]
任意 \(\Re z\ge\delta>0\) 上 \(N_u\le Q/\delta\)，由 \(r_y^2=(z+a+ib)(z+a-ib)\) 得出。

在 \(\Re z>\delta\) 取基点 \(2Q\)，\(0<\delta<Q\)。映到单位盘，对任意有限个实零点除去相应的 Blaschke 因子，对剩余函数取次调和上界，得
\[
 \sum_{t\in T_u,\ t>\delta}
    \log\frac{2Q+t-2\delta}{2Q-t}
 \le \log(4/3)+
 \int_\mathbb R 2\log(1+e^{kB/2}N_u(\delta+i\tau))
       \frac{2Q-\delta}{\pi((2Q-\delta)^2+\tau^2)}\,d\tau .            \tag{3}
\]
确实有限除法后仍有界，直线边界因子模一，无穷远在盘周只占一点。可逐次增大有限集，也可按实际零阶重复计数。左边单项至少 \(2(t-\delta)/(2Q-\delta)\)。特别是**单条线**上已有
\[
       \sum_{t\in T_u}(t-\delta)_+
       \le Q[\log(4/3)+2\log(1+ e^{kB/2}Q/\delta)] .                 \tag{4}
\]
这不是单纯有限性。只需在指定固定射线上找出一批可核实的交点，使它们的总超出量超过右端。

## 3　横向平均与逐线加强

固定源点及 \(\tau\)。有
\[
 |r_y(\delta+i\tau)|^4
   = (b^2-\tau^2)^2+2(\delta+a)^2(b^2+\tau^2)+(\delta+a)^4 .
\]
横向上 \(|r_y|^{-1}>\lambda\) 的面积至多 \(2\pi\lambda^{-2}\)，因为 \(b^2\) 至多在长度 \(2\lambda^{-2}\) 的一个区间内。对 \(E\) 积分由层蛋糕公式得
\[
        \int_E |r_y|^{-1}\,du
        \le \int_0^\infty\min(m,2\pi/\lambda^2)\,d\lambda
        =2\sqrt{2\pi m}.
\]
故 \(N_u\) 的平均至多 \(2\sqrt{2\pi/m}\,Q\)。对没有交点的 \(u\) 也可把 (3) 右侧作为零的上界，无需在这些直线上使用 \(b\le B\)。对数凹性及 Poisson 权质量一给出与 \(\delta\) 无关的 (1) 右侧，单调取 \(\delta\downarrow0\) 得 (1)。

**无需横向平均的界。** 对每一条线，包括临界投影值，均有
\[
 \boxed{\quad L(u)\le C_*=
 Q\left[\log(4/3)+2\log(1+\sqrt2)+2k\sqrt{2DQ}\right].\quad}         \tag{5}
\]
因此 (1) 右端也可换成 \(m C_*\)。证明放弃 (2) 的统一指数上界，保留
\[
     \log^+|F_u(\delta+i\tau)|
             \le k\operatorname{osc}_y g_y+2\log(1+N_u),\qquad
     g_y=|\Im r_y(\delta+i\tau)|.
\]
对源点所在凸包，\(\Re(z+a)>0\) 仍成立，由
\(\nabla_y r_y\cdot\nabla_y r_y=1\) 和
\(|\nabla_y r_y|^2=1+2(\tau^2-g_y^2)/|r_y|^2\)，有
\[
          |\nabla_y(g_y^2)|=2g_y\sqrt{\tau^2-g_y^2}/|r_y|\le2|\tau|.
\]
故振幅差 \(\operatorname{osc}_y g_y\le\sqrt{2D|\tau|}\)。

令 \(A_0=2Q-\delta,\ s=|\tau|/A_0,\ \beta=b/A_0\)。按 (3) 的 Poisson 权，折叠后 \(s\) 的概率密度是 \(2/(\pi(1+s^2))\)，有
\[
    \mathbb E\log s=0,\qquad
    \mathbb E s^{1/2}=\mathbb E s^{-1/2}=\sqrt2 .
\]
前式由倒数代换，后式也可令 \(s=t^2\) 后用四次分母部分分式。密度单调递减给
\(\Pr(|s-\beta|<h)\le\Pr(s<2h)\)，从而
\(\mathbb E |s-\beta|^{-1/2}\le 2\)。
由本节首式 \(\sqrt{s}/|r_y|\le A_0^{-1}|s-\beta|^{-1/2}\)。于是
\[
 \mathbb E\log(1+N_u)
   =\mathbb E\log\big(\sqrt{s}(1+N_u)\big)
   \le\log(\sqrt2+2Q/A_0).
\]
振幅差的期望至多 \(2\sqrt{D A_0}\)。代入 (3) 的同一 Poisson 论证再令 \(\delta\downarrow0\) 即得 (5)。还可保留
\[
    Q\sum_{t\in T_u}\log\frac{2Q+t}{2Q-t}\le C_* ,
\]
并按实际零阶计数。在整片单位模壁上的切触，若射线方向就在切平面，至少贡献二阶。该加强由独立 AI 在反查 (1) 时提出，主线复核了根的梯度、折叠概率和系数。

## 4　物理常数和严格排除

若内件对原点严格星形，\(w=x\cdot\nu>0\)，可取
\[
 Q=\frac1{2\pi}
   \left(\int_{\partial I}\frac{dA}{w}\right)^{1/2}
   \left(\int_{\partial I}\frac{1+4k^2|x|^2}{w}\,dA\right)^{1/2}.
\]
对真实出射修正用 [458 §1](scalar-458.md) 单件通量式，任意 \(k\) 取 \(M=x\cdot\nabla+1-ik|x|\)。得 \(\int w|q|^2<2\Re\int\bar q Mp\)，由加权 Cauchy 两次即得。定向试验可用 \(|Mp|^2=1+k^2(x\cdot d-|x|)^2\)。星形性仅用于这个先验例。

**严格性。** 固定任意光滑合法内件、任意 \(k\) 和一个全方向上界 \(Q\)。选择内点作原点，使 \(A=\max_{\bar I}|x|>0\)，取极大点 \(Av\)，故 \(h=A\)。取 \(0<\epsilon<\min(A,Q)/10\)，构造实解析外壁的径向图
\[
       \rho_n(\theta)=A+\epsilon+(\epsilon/4)T_n(\theta\cdot v),
       \qquad T_n(\cos\alpha)=\cos(n\alpha).
\]
它严格包含内件，净距至少 \(3\epsilon/4\)。固定一条横距 \(|u|=\epsilon\) 的平行线。在线上取
\[
 \sqrt{(A+7\epsilon/8)^2-\epsilon^2}
   < v\cdot x <
 \sqrt{(A+9\epsilon/8)^2-\epsilon^2}.
\]
这是固定非空区间，其中 \(\epsilon/2<t<2\epsilon\)，且 \(|x-Av|<3\epsilon<Q\)，单点距离估计没有排除这些点。极角严格单调地扫过一段长度 \(\Delta>0\) 的区间。连续极值处径向差异号，至少有 \(n\Delta/\pi-2\) 个不同交点。故只要
\[
      \frac{\epsilon}{2}(n\Delta/\pi-2)> C_*
\]
就由 (5) 排除全方向。每个这样的 \(n\) 给一对固定真几何。极值处留有严格余量，保留有限个符号和内件包含的任意足够小径向扰动都允许，外件不需保留旋转对称。内件、频率和尺度从未作小量假设。

**边界。** 这里只用真实出射势的模，甚至放宽成任一有给定总变差上界、支在内壁的单层。与 [319](projection-319.md) 的入射下游接触面积、[386](height-386.md) 的全局高度分类、[426](ray-426.md) 的单射线导数阈值及 [606](normal-606.md) 的支撑差下界分开。没有假设这些例子恰好调到壳重根，也未断言先前其它几何判据无法排除它们。凸外件或少次返回常不足以违反 (5)。在 X 只数真正公开且超过另一件支撑的部分，隐藏口袋一概不数。纸笔证明。
