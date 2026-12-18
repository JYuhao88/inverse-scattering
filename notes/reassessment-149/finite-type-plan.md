# 有限指数增长的第二个整波　待审方案

**状态。本文是尚未独立核查的推导方案，未计入任何一轮的研究成果。** 以下按拟证顺序保留细节，供逐段反查。依赖 [第 345 轮整除](division-345.md) 与 [第 348 轮球面分布论证](tempered-348.md)。没有把物理外域场假定成整波，也没有处理任意超指数增长的整波。

## 1　拟证命题与准备

取实单位向量 \(d\)，\(X=y+zd,\ y\cdot d=0\)，复坐标中的点积作双线性延拓，范数仍取通常的欧氏范数。固定
\[
 C(z)=\cos(kz+\alpha),\qquad
 H(X)=\int_{S^2}e^{ik\omega\cdot X}h(\omega)\,dS_\omega,\qquad
 R(X)=C(z)+H(X)
\]
其中 \(k>0,\ \alpha\in\mathbb R\)，\(h\) 实解析，\(H\) 在实空间实值且不恒为零。设 \(R\) 和第二个全空间解
\[
       (\Delta+\ell^2)U=0,\qquad \ell>0,\qquad
       |U(x)|\le C_0 e^{A|x|}\quad(x\in\mathbb R^3)
\]
在同一非空有界光滑体的整张壁上为零。拟推出 \(U=0\) 或 \(\ell=k,\ U\in\mathbb C R\)。增长假设仅在实空间给出。

以下取 \(U\ne0\)。先把 \(U\) 延拓为整函数。对实中心 \(x\) 取半径 \(T\) 的球，在 Green 公式中把观察点复化到 \(|X-x|<T/3\)。对球面点 \(a\)，平方距离 \((X-a)^2\) 实部正，取正实部平方根 \(r\)，有 \(|\Im r|\le|\Im X|\)，由平方根的实虚部公式及 Cauchy 不等式直接得到。核 \(e^{i\ell r}/(4\pi r)\) 和一阶法向导数在 \(T\ge 1\) 时由 \(C e^{\ell|\Im X|}\) 控制。以原点为中心令球增大，延拓由实开集吻合。其他实中心所得局部延拓自动相容。取 \(T=4(1+|\Im X|),\ x=\Re X\)，用实内点导数估计可得粗界 \(\log^+|U(X)|=O(1+|X|)\)。

依第 345 轮取 \(L=1\)，或在唯一可能的固定水平零面存在时取 \(L=z-z_0\)。置
\[
           W=LU,\qquad Q=W/R,\qquad P_\ell=\Delta+\ell^2 .
\]
则 \(Q\) 整，\(P_\ell^2W=0\)，因 \(P_\ell W=2L'\partial_z U\)。用第 348 轮 §1 的圆均值法仍得 \(\log^+|Q(X)|=O(1+|X|)\)。具体地，沿 \(X_0+\lambda(X-X_0)\) 取 \(R(X_0)\ne0\)，在 \(|\lambda|=2\) 上 \(\log|R|\) 均值有固定下界，\(\log^+|W|\) 与 \(\log^+|R|\) 有粗上界，遂控制 \(\log^+|Q|\) 均值，再以 Poisson 核估 \(\lambda=1\)。

后面要用实点附近的局部估计。对每一固定导数阶 \(b\) 有常数 \(M_b,C_b\) 使
\[
 \sum_{|\gamma|\le b}(|\partial^\gamma W(x)|+|\partial^\gamma Q(x)|)
             \le C_b\sup_{|t-x|\le M_b,\ t\ {\rm real}}|W(t)|.                \tag{1}
\]
常数可依赖这份解。先在固定大小的复球上控制 \(W\)。令
\(\Phi_\ell=e^{i\ell r}/(4\pi r)\)，则 \(P_\ell\Phi_\ell=-\delta_0\)，
\(E=\partial_{\ell^2}\Phi_\ell\) 满足 \(P_\ell E=-\Phi_\ell,\ P_\ell^2 E=\delta_0\)。
取实截断 \(\chi\) 在以 \(x\) 为心的足够大定半径球内为一，支于两倍球，写
\(\chi W=E*P_\ell^2(\chi W)\)。右边源在环带上，由内点估计控制至三阶导数。与上面的距离根选支相同，该式在所需固定复球上给出由较大实球上确界控制的整延拓。

对 \(Q\) 用轴向矩形。实部两端取余弦极值点，包住 \(x\cdot d\) 并在两侧都留定宽，可多取两个极值间隔。虚高取固定正负值。矩形边界上 \(|C|\) 一致有正下界。横坐标再允许小定宽复扰动，因 \(H\) 在有界虚带内随实点趋于无穷一致衰减，充分远时 \(|R|\) 亦有下界。用整性和最大模控制矩形内的 \(Q\)，再用 Cauchy 估计。剩余实紧集可放大常数，因为非零 \(W\) 在任一实开球的上确界为正。这样得到 (1)。

按实增长率
\[
                  \rho=\limsup_{|x|\to\infty}\frac{\log|W(x)|}{|x|}
\]
分情形。若 \(\rho<0\)，则 \(W\in L^2\)，而 Fourier 谱支于零体积球面，矛盾。因此 \(0\le\rho<\infty\)。若 \(\rho=0\)，则 \(U\) 也实次指数增长。在 \(|L|<1\) 且 \(L=z-z_0\) 时用 \(\partial_z W\) 的积分和 (1) 即可。前面的 Green 公式遂给每个 \(\epsilon>0\)
\[
           |W(X)|\le C_\epsilon e^{\ell|\Im X|+\epsilon |X|}.                \tag{2}
\]
这里实球估计中的增长参数可先取成 \(\epsilon\) 的充分小倍数，以吸收球面积和 \(L\) 的因子。

## 2　实次指数情形的复增长差

此节只取 \(\rho=0\)。目标是对每个 \(\epsilon>0\) 得到
\[
         |Q(X)|\le C_\epsilon e^{(\ell-k)|\Im X|+\epsilon |X|}.             \tag{3}
\]
定义
\[
  u(Z)=\limsup_{t\to+\infty,\ Z'\to Z} t^{-1}\log|Q(tZ')| .
\]
它上半连续、正一次齐次，且由粗界有 \(u(Z)\le C|Z|\)。对任一复直线方向，在逼近中心上极限的序列上取平行圆的次均值，用一致上界及反向 Fatou 得到 \(u\) 的圆次均值不等式。故在复直线上次调和或恒为 \(-\infty\)。

先处理定义中允许复扰动的问题。固定实 \(X\ne0\)，沿 \(d\) 将 \(tX\) 有界平移到最近余弦极值，写成 \(tX_t\)。则 \(X_t\to X,\ |R(tX_t)|\ge 1/2\) 对充分大 \(t\) 成立。\(X=0\) 时取固定的 \(tX_t\) 使分母非零。在 \(\mathbb C^3\) 看作实六维的以 \(X_t\) 为心、固定半径 \(r>0\) 的球上，\(\log|R(t\,\cdot)|\) 的球面平均有固定下界，正部至多 \(krt+O(1)\)。故其绝对值平均为 \(O_r(1+t)\)。在趋于 \(X\) 的点取归一化 Poisson 核，它一致为 \(1+o(1)\)。用 \(\log|Q|=\log|W|-\log|R|\) 的边界平均和 (2) 得 \(u(X)\le\ell r\)，先令增长余量趋零，再令 \(r\downarrow0\)，故 \(u(X)\le0\)。

同理对任意实单位 \(n\)，取非极方向 \(n'\) 满足 \(|n'-n|<r^2,\ h(-n')\ne0\)，这由解析性可取。固定 \(n'\) 后，端点积分给
\[
        R(itn')\sim (2\pi/k)h(-n')e^{kt}/t .
\]
以 \(in'\) 为心取半径 \(r<1/4\) 的球。分母对数平均至少 \(kt-O_{n'}(\log t)\)，正部至多 \(k(1+r)t+O(1)\)。趋于 \(in\) 的点对应的归一化 Poisson 核为 \(1+O(r)+o(1)\)，其与常数一之差乘分母对数的平均误差除以 \(t\) 后上限为 \(O(r)\)，这里 \(O(r)\) 的系数不依赖 \(n'\)。于是 \(u(in)\le\ell-k\)。两处球平均的对数奇点可用次调和性和正部上界控制，乘积等式在球面几乎处处成立。

对固定实 \(x,n,\ |n|=1\)，令 \(f(\lambda)=u(x+\lambda n)\)。由齐次性和上半连续性，
\(\limsup_{T\to\infty} f(iT)/T\le\ell-k\)。故
\(f(\lambda)-(\ell-k+\epsilon)\Im\lambda\) 在上半平面的两条实半轴和正虚轴有上界，且增长至多线性。逐象限应用最大原理，先减去
\(\delta\Re(e^{-3i\beta/2}\lambda^{3/2})\)，\(\beta\) 为象限中心角，取该象限的连续辐角。大弧被压住，再令 \(\delta\downarrow0\)。得到上半平面有界上界后，对整个上半平面以中心角 \(\pi/2\)、幂 \(1/2\) 再做一次，实轴边值上界为零，故全域上界为零。令 \(\epsilon\downarrow0\) 得 \(u(x+iY)\le(\ell-k)|Y|\)。从上极限的定义及复单位球面紧性得到 (3)。

若 \(\ell<k\)，在 \(Q(X)\ne0\) 处沿 \(X+\lambda d,\ |\lambda|=r\) 取 \(\log |Q|\) 均值，(3) 给上界 \(-2(k-\ell)r/\pi+\epsilon r+O_{X,\epsilon}(1)\)，矛盾。以下分三个情形讨论，其一包含此已排除的低频子情形。

## 3　平移、截断与远场归一化

本节供情形一及三共用。取 \(Y_j=r_j\theta_j\) 实，\(r_j\to\infty,\ \theta_j\to\theta,\ W(Y_j)\ne0\)，取实向量 \(\beta_j\to\beta\)。定义
\[
 \widetilde W_j(X)=e^{-\beta_j\cdot X}\frac{W(Y_j+X)}{W(Y_j)},\qquad
 \widetilde Q_j(X)=e^{-\beta_j\cdot X}\frac{Q(Y_j+X)}{W(Y_j)} .
\]
两者除以同一数。置 \(P_j=(\nabla+\beta_j)^2+\ell^2\)，有 \(P_j^2\widetilde W_j=0\)。写
\[
 C_j=C(d\cdot Y_j+z)=a_j e^{ikz}+b_j e^{-ikz},\qquad H_j=H(Y_j+X)
\]
抽列 \(a_j\to a,\ b_j\to b\)，均非零。乘同一实截断 \(g_j\) 后记 \(W_j=g_j\widetilde W_j,\ Q_j=g_j\widetilde Q_j\)。恒有
\[
                 W_j=C_j Q_j+ H_j Q_j.                                    \tag{4}
\]

在下述两种选点下，\(W_j,Q_j\) 全实空间一致有界，局部光滑抽列收敛，也在温和分布中收敛。极限满足
\[
              W_\infty=C_\infty Q_\infty,\qquad W_\infty(0)=1 .
\]
Fourier 变换采用 \(e^{iX\cdot\xi}\) 合成。记
\[
       \Sigma_\beta=\{\xi\in\mathbb R^3:\ |\xi|^2=\ell^2+|\beta|^2,\
                                             \beta\cdot\xi=0\}.
\]
对任意 \(\delta>0,\ A,B>0\)，拟用下述界
\[
  \sup_{\operatorname{dist}(\xi,\Sigma_\beta)\ge\delta}
              (1+|\xi|)^B |\widehat W_j(\xi)|=O_{\delta,A,B}(r_j^{-A}).     \tag{5}
\]
具体的截断尺度为 \(S_j\asymp r_j^{1/2}\) 或 \(S_j=r_j^{1/3}\)。展开 \(P_j^N(g_j\widetilde W_j)\) 时，每次作用或在波上留下 \(P_j\)，或至少有一阶导数落在截断上，由
\[
 P_j(gv)=gP_jv+2\nabla g\cdot(\nabla+\beta_j)v+(\Delta g)v
\]
且各常系数算子交换。非零项至多一次留下 \(P_j\)，故至少 \(N-1\) 阶落在截断上。下文的实导数界给
\(\|P_j^NW_j\|_1=O_N(S_j^{3-(N-1)})\)。在 (5) 所述区域，充分大 \(j\) 时符号 \(\ell^2+|\beta_j|^2-|\xi|^2+2i\beta_j\cdot\xi\) 的模至少为 \(c_\delta(1+|\xi|)^2\)，由有界区紧性和高频二次项可见。取足够大 \(N\) 即得 (5)，特别 \(\widehat W_\infty\) 支于 \(\Sigma_\beta\)。

还需 [第 348 轮 §4](tempered-348.md) 的归一化。设 \(p\) 为 \(h\) 在 \(\theta\) 的有限消失阶，允许 \(p=0\)。有正数 \(c_j\gtrsim r_j^{-p-1}\) 使抽列后
\[
   H_j/c_j\longrightarrow H_\infty(X)
          =e^{ik\theta\cdot X}P(X)+e^{-ik\theta\cdot X}\overline{P(X)}
                     \quad (X\ {\rm real}),                                \tag{6}
\]
局部一致，且左边有全实空间统一多项式界，\(P\) 是非零多项式。为核对幂次，正指数的球面端点展开为
\(e^{ikr}r^{-1}\sum_{n=0}^p r^{-n}h_n(\omega)\)，\(h_0=2\pi h/(ik)\)，负指数共轭，余项 \(O(r^{-p-2})\)。设 \(s=r_j^{-1}\)，写
\[
 B_j(Y)=\sum_{n=0}^p s^n|\theta_j+Y|^{-n-1}
                     h_n((\theta_j+Y)/|\theta_j+Y|),\qquad
 D_j=\max_{|\gamma|\le p}s^{|\gamma|}
                          |\partial^\gamma B_j(0)|/\gamma! .
\]
在 \(|Y|\le1/2\) 一致光滑，极限有某个 \(p\) 阶导数非零，故 \(D_j\gtrsim s^p\)。取 \(c_j=sD_j\)，Taylor 展开 \(B_j(sX)/D_j\) 的余项为 \(O(s|X|^{p+1})\)，系数归一后有非零极限多项式，振荡常相可并入。外部 \(|X|>r_j/2\) 用 \(H\) 有界即可。此步也允许 \(\theta\) 落在密度零点。

## 4　情形一　\(\rho=0,\ \ell\ne k\)

由 §2 只剩 \(\ell>k\)。先在锥 \(|y|\ge|z|\) 取 \(x_j\)，使 \(R_j=|x_j|\to\infty\)，\(|W(x_j)|\ge e^{-o(R_j)}\)。否则该锥内 \(W\) 一致指数衰减。于是每个固定实 \(z\) 的横向 Fourier 变换 \(\widehat W_y(\xi,z)\) 对实 \(\xi\) 实解析，且对每个实 \(\xi\) 在 \(z\to\pm\infty\) 次指数增长。后者在 \(|y|\le|z|\) 用实次指数上界乘圆盘面积，其余用锥内衰减。它满足
\[
        (\partial_z^2+\ell^2-|\xi|^2)^2\widehat W_y(\xi,z)=0 .
\]
将紧支 \(z\) 测试与带大圆盘截断的横向指数代入弱方程，截断误差由锥内衰减趋零，故逐实 \(\xi\) 成立。对 \(|\xi|>\ell\) 两端增长条件迫使 ODE 解为零，解析性遂迫使 \(W=0\)，矛盾。

选 \(Y_j\) 最大化 \(|W(Y)|e^{-|Y-x_j|^2/R_j}\)。由次指数界和在 \(x_j\) 的下界，\(|Y_j-x_j|=o(R_j)\)，故 \(r_j\sim R_j,\ \theta\ne\pm d\)，且 \(|W(Y_j)|\ge e^{-o(R_j)}\)。取
\[
     \beta_j=2(Y_j-x_j)/R_j\to0,\qquad
     g_j(X)=e^{-2|X|^2/R_j}\quad(X\ {\rm real}).
\]
最大性给 \(|\widetilde W_j(X)|\le e^{|X|^2/R_j}\)。由 (1)，固定阶的两份平移函数导数至多 \(C_b e^{(|X|+M_b)^2/R_j}\)。乘截断导数后，可留一个 \(e^{-|X|^2/(2R_j)}\) 因子，每阶截断导数给 \(R_j^{-1/2}\) 和缩放变量的多项式。故 §3 的一致界、局部抽列及 (5) 成立。

置 \(D=\ell-k>0\)。在 \(|\xi|\ge D+\delta\)，由 (3) 有 \(\widehat Q_j(\xi)=O_\delta(e^{-c_\delta R_j})\)。具体地，将 Fourier 积分中的实变量平移至 \(X-i cR_j \xi/|\xi|\)，高斯按双线性平方复化。由 (3) 和高斯衰减可逐个坐标移线。绝对值估计中指数的上界为
\[
 \begin{split}
 &-cR_j(|\xi|-D)+2c^2R_j
       +\epsilon(r_j+cR_j)+o(R_j)\\
 &\hspace{15mm}-2|X|^2/R_j+(\epsilon+|\beta_j|)|X| .
 \end{split}
\]
积分后至多再加 \(O((\epsilon+|\beta_j|)^2R_j)+O(\log R_j)\) 到首行。先取 \(c>0\) 远小于 \(\delta\)，再取 \(\epsilon\) 充分小即可。故 \(\eta_\infty=\widehat Q_\infty\) 支于 \(\bar B_D\)。

由 (5) 及 \(W_\infty=C_\infty Q_\infty\)，其谱支于 \(\ell S^2\) 与 \((kd+\bar B_D)\cup(-kd+\bar B_D)\) 的交，故只在 \(\pm\ell d\)。按第 348 轮 §3，令 \(\tau_v\) 为谱向 \(v\) 平移，从两端分别反代
\(a\tau_{kd}\eta_\infty+b\tau_{-kd}\eta_\infty=\widehat W_\infty\)。
紧支迫使两个间距 \(2k\) 的序列相交，遂 \(\ell=mk,\ m\ge2\) 为整数倍，且
\[
 x_l'=(m-1-2l)kd,\qquad
 \eta_\infty=\sum_{l=0}^{m-1}(-b/a)^l\tau_{x_l'}T,
\]
其中 \(T\ne0\) 支于零点。

取 \(\xi_l=k\theta+x_l'\)。各点严格在 \(\ell S^2\) 以内，而 \(k\theta\pm mkd\) 严格在 \(\bar B_D\) 以外，均用 \(\theta\ne\pm d\)。在同一充分小零点球上把 (4) 的 Fourier 等式分别从 \(\xi_l\) 平移回来，乘 \((-a_j/b_j)^l\) 后求和。来自 \(a_j\) 的第 \(l\) 项与来自 \(b_j\) 的第 \(l+1\) 项在相同位置相消。只剩 \(k\theta\pm mkd\) 两端的 \(\widehat Q_j\)，有上述指数小界。左边 \(\widehat W_j\) 由 (5) 任意幂小。故除以 \(c_j\) 后这些项都趋零。

由 (6) 及统一多项式界，余下乘积趋于 \(H_\infty Q_\infty\) 的对应各项。负支因横向频率不同不入球，正支的每一项平移、加权后都相同，为多项式 \(P\,\mathcal F^{-1}T\) 的 Fourier 变换，支于原点且非零。这些项之和不可能为零。

## 5　情形二　\(\rho=0,\ \ell=k\)

此时 (3) 给 \(Q\) 最小指数型。令 \(V=Q/L=U/R\) 为亚纯函数。由两份 Helmholtz 方程，有整恒等式
\[
 \begin{split}
 0={}&a_0e^{ikz} L^3(\Delta+2ik\partial_z)V
      +b_0e^{-ikz} L^3(\Delta-2ik\partial_z)V\\
    &+H L^3\Delta V+2\nabla H\cdot L^3\nabla V ,
 \end{split}
\]
这里 \(a_0=e^{i\alpha}/2,\ b_0=e^{-i\alpha}/2\)。乘 \(L^3\) 后的一、二阶导数项都是 \(Q\) 及其导数的多项式系数组合，由 Cauchy 估计仍为最小指数型。

对任意固定复点 \(X\) 和横向实单位向量 \(e\)，沿 \(X+t(e\pm i d)\) 有
\[
              |H|+|\nabla H|\le C_X e^{(k-c)t}\qquad(t>0)
\]
其中 \(c>0\)。拟直接变形球面。实解析 \(h\) 在复二次曲面 \(\omega^2=1\) 的实球邻域有全纯延拓，面积形式延拓为复体积形式与径向场收缩后在二次曲面上的限制。被积二形式全纯闭合，因而可沿小同伦变形。取 \(v=e-(e\cdot\omega)\omega\)，把 \(\omega\) 送到
\[
                \frac{\omega+i\delta v}{\sqrt{1-\delta^2 |v|^2}} .
\]
指数实部除以 \(kt\) 的可变主项为
\((\mp d\cdot\omega-\delta |v|^2)/\sqrt{1-\delta^2|v|^2}\)。
对充分小固定正 \(\delta\)，它严格小于一。若 \(|v|>0\)，用 \(1-\delta |v|^2<1-\delta^2|v|^2\)，若 \(v=0\) 则 \(d\cdot\omega=0\)。紧性给统一余隙，导数只添有界因子。

故在正号射线上 \(L^3(\Delta-2ik\partial_z)V\) 指数衰减，在负号射线上另一系数指数衰减。所用一维断言是最小指数型整函数 \(f(t)\) 在正实轴指数衰减必恒零。确实其 Laplace 积分延拓到 \(\Re\lambda>-c'\)，在 \(\Re\lambda>0\) 它等于
\(\sum_{n\ge0} f^{(n)}(0)\lambda^{-n-1}\)。Cauchy 估计取半径 \(n/\epsilon\) 给 \(\limsup |f^{(n)}(0)|^{1/n}=0\)，故逐项积分绝对收敛，此级数在穿孔平面解析，又在零点可去，在无穷远趋零。于是所有系数为零。沿两支分别应用并取 \(t=0\)，任意基点 \(X\) 上两系数都为零。

从而 \(V\) 与 \(z\) 无关，取一个 \(L\ne0\) 的水平截面可见 \(V\) 在横向整，\(\Delta_y V=0\)，且 \(\nabla_y H\cdot\nabla_y V=0\)。若 \(V\) 非常数，取其实部或虚部在实横平面上的非常数实调和函数 \(v_0=\Re f\)，其中 \(f\) 是一复变量 \(y_1+i y_2\) 的整函数。因 \(H\) 实值，在 \(f'\ne0\) 的局部共形坐标中有 \(H=A(t,z),\ t=\Im f\)。方程变为
\[
               |f'|^2 A_{tt}+A_{zz}+k^2 A=0 .
\]
若 \(A_{tt}\) 在该开片恒零，则 \(\partial_z^2 H+k^2H=0\) 由实解析性传播，轴向衰减迫使 \(H=0\)。故可再缩片使 \(A_{tt}\ne0\)，固定其中一个 \(z\) 可见 \(|f'|\) 仅依赖 \(t\)。在共形坐标中 \(\log|f'|\) 调和，遂为 \(a t+b\)，\(a,b\) 实。故 \(f'=C e^{-iaf}\)，由恒等原理全平面成立。若 \(a\ne0\)，则 \(e^{iaf}\) 是非恒定仿射函数却无零点，矛盾。若 \(a=0\)，则 \(H\) 沿固定横向直线方向平移不变，也与其衰减矛盾。故 \(V\) 为常数。

## 6　情形三　\(0<\rho<\infty\)

取 \(\epsilon_j\downarrow0,\ R_j\to\infty,\ \epsilon_jR_j\to\infty\)，使半径 \(R_j\) 球面上有
\(|W|\ge e^{(\rho-\epsilon_j/4)R_j}\)。令
\[
     F_j(t)=(\rho+\epsilon_j)t-2\epsilon_jR_j\log(1+t/R_j).
\]
取 \(Y_j=r_j\theta_j\) 最大化 \(|W(Y)|e^{-F_j(|Y|)}\)。每个固定 \(j\) 在无穷远趋零，且
\(F_j(R_j)=(\rho-(2\log2-1)\epsilon_j)R_j\)，故最大值趋无穷，\(r_j\to\infty\)。抽列 \(\theta_j\to\theta\)。置
\[
       \beta_j=F_j'(r_j)\theta_j\to\rho\theta,\qquad
       S_j=r_j^{1/3},\qquad g_j(X)=\chi(X/S_j),
\]
其中实光滑截断 \(\chi\) 支于单位球且原点附近为一。因 \(F_j'=\rho+O(\epsilon_j),\ |F_j''(t)|\le C/t\)，径向权在 \(|X|\le2S_j\) 平移球上的 Hessian 为 \(O(1/r_j)\)。最大性和 Taylor 展开给 \(|\widetilde W_j(X)|\le e^{C|X|^2/r_j}\) 于此球。由 (1) 两份平移函数在截断支撑上各固定阶导数一致有界，每阶截断导数给 \(S_j^{-1}\)。于是 §3 的所有界成立。

极限 \(\widehat W_\infty\) 支于圆
\[
                  \theta\cdot\xi=0,\qquad |\xi|^2=\ell^2+\rho^2 .
\]
它是紧支有限阶分布，乘充分高次 \((\theta\cdot\xi)^M\) 为零，故 \(W_\infty\) 沿 \(\theta\) 为多项式，有界性使其平移不变。它在 \(C_\infty\) 的每个零平面都消失。若 \(\theta\cdot d\ne0\)，每条该方向实直线都穿过零平面，矛盾。因此 \(\theta\perp d\)，且 \(Q_\infty\) 也沿 \(\theta\) 平移不变，由非零面上的相除及连续性可知。

还需保证 \(Q_\infty\) 在零平面上的限制不恒零。取 \(z_n=z_*+n\pi/k\) 为 \(C_\infty\) 的实零点。在二维平面 \(\theta^\perp\) 内以 \(d\) 为轴，记横频为 \(\mu\)，轴频为 \(\lambda\)。将 \(W_\infty\) 视作此平面上的有界函数，谱 \(T\) 支于 \(\mu^2+\lambda^2=\ell^2+\rho^2\)。把 \(e^{iz_*\lambda}T\) 按轴频模 \(2k\) 推至圆柱，所有整数 Fourier 系数都零，因为它们正是 \(W_\infty(\cdot,z_n)=0\) 的横向 Fourier 变换，故圆柱分布为零。无其他原像落在支撑圆上的点附近，推前可逆，故 \(T\) 只能支在圆与非零轴向 \(2k\) 整数平移圆的交点。此为有限集，且各点 \(\lambda\in k\mathbb Z\setminus\{0\}\)。

用光滑谱截断逐点分离，卷积保持有界，故各点只有常数倍平面波。对同一横频，两端轴频相反，因在 \(z_*\) 消失，成对后是
\[
                 c_\mu e^{i\mu u}\sin(m_\mu k(z-z_*)),
       \qquad m_\mu\in\mathbb N_{>0},
\]
其中 \(u\) 是该二维平面中的横坐标。不同横频独立，至少一项非零，故每个 \(z_n\) 上 \(\partial_z W_\infty\) 都不恒零。由简单零点可知 \(Q_\infty\) 在每张该平面上也不恒零。

最后在移动零平面上采样。取 \(z_{*,j}\to z_*\) 对应 \(C_j\) 的零点，置
\[
     \Lambda_j=\sum_{n\in\mathbb Z}\delta(z-z_{*,j}-n\pi/k),\qquad
     \Lambda=\sum_{n\in\mathbb Z}\delta(z-z_n).
\]
由 (4) 有温和分布恒等式
\[
           c_j^{-1}\Lambda_j W_j=\Lambda_j(H_j/c_j)Q_j .                   \tag{7}
\]
右边由 (6)、局部一致收敛和全局多项式控制趋于 \(\Lambda H_\infty Q_\infty\)，对 Schwartz 测试可逐平面积分再一致控制尾部。因 \(\theta\perp d\)，\(\Lambda Q_\infty\) 沿 \(\theta\) 平移不变，乘多项式不会扩大其谱支撑，再乘两指数得到支撑在 \(\theta\cdot\xi=\pm k\)。此极限非零。非零多项式 \(P\) 只能在有限多个平行整平面恒零，在其他平面上沿 \(\theta\) 的两指数乘多项式独立，故 \(H_\infty\) 不恒零。其与同平面上解析且不恒零的 \(Q_\infty\) 的乘积亦不恒零。

另一方面，由梳状分布的 Fourier 展开，(7) 左边的 Fourier 变换为
\[
       \frac{k}{\pi c_j}\sum_{m\in\mathbb Z}
              e^{-2imkz_{*,j}}\widehat W_j(\xi-2mkd).
\]
对与 \(\theta\cdot\xi=0\) 不交的任一紧测试窗，所有平移窗到 \(\Sigma_{\rho\theta}\) 的距离有同一正下界。由 (5) 取 \(B>1,\ A>p+1\)，可求和并抵消 \(c_j^{-1}\)，故该窗内趋零。于是极限谱又必须支于 \(\theta\cdot\xi=0\)，与右边非零且支于另外两平面矛盾。

## 7　后续审计清单

1. 逐项复查 (1) 的复球延拓和矩形下界，尤其固定水平零面附近的导数控制。
2. 复查 (3) 的球平均控制是否覆盖所有复扰动，及两次 Phragmén–Lindelöf 步骤中的上半连续性和边界值。
3. 对情形一独立检查非极点选取、高斯移线与 \(c_j\) 的相对尺度，确认格点相消使用的是每个 \(j\) 的系数。
4. 对情形二检查球面变形的全纯邻域、最小指数型的一维断言和横向调和函数分类。
5. 对情形三检查径向权选点、有界极限的谱阶、圆柱推前及移动平面采样，尤其 (5) 的无穷频率求和。

以上步骤未经独立审定。即使全部通过，也只处理第二份解为有限指数增长全空间解的情形。将其用于原始两障碍物问题仍须另证所需全空间延拓及增长条件。
