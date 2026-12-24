# 第 1523 轮　一般叶的独立合稿

固定三维光滑有界连通声软体、连通外域、实 k 正、一个实际平面波。用 F 表示总场实部和虚部的同根复化二列，q 为朝流体真压力二列。取物理直角坐标 \((x,y,t)\)。真壁为
\[
     Y(s,t)=(f(s,t),y(s,t),t),\quad b=y_s>0,\quad
        f(s,t)=\varphi(y(s,t),t),\qquad x>\varphi\text{ 为流体}.
\]
假设原图 f 和 y 关于实 s 光滑，在统一小 t 盘全纯，各固定阶在内缩盒有界。取垂直 \(Y_t\) 且与 \(Y_s\) 点积正的壁内单位切向 e。假设中心点和 e 附近的单位切圆丛开集给出光滑
\(w=a+\zeta(\nu+i e)\)，\(\zeta\ne0\)，复特征圆 \((w-z)^2=0\) 与闭材料只在 a 相碰，流体有号距离沿圆非退化极小。有实际无碰侧同一连续根支的 \(F(w)=0\)，实参环境射流光滑，满足形式 Cauchy–Riemann 方程。取外法向 \(\nu\)，要求
\(\det(q,dF(w)[\nu+i e])\ne0\) 于中心。则在内缩盒真实物理坐标 \((y,t)\) 下 \(\varphi,q\) 有某有限阶 Gevrey 界。

本证明只复化 t、独立的目标及剖面变量，从不对 \(s,\sigma\) 作全纯延拓。所有阶数在物理 y 方向数。特别地，s 的任意光滑重标不会成为待估的高阶未知量。

## 1　固定资料

先证 q 在较小固定 t 盘全纯、实 s 光滑。取一小光滑有界流体帽，帽底含真壁开片，其余光滑接圆，帽够小令 Dirichlet 首根高于 \(k^2\)（小包围盒比较）。在坐标 \(Y(s,t)+v(1,0,0)\) 中把 t 变成 \(t+c\eta(s,t,v)\)，\(\eta\) 在中心为一，光滑紧支于坐标片并避开其余帽边。实小 c 给保持帽的微分同胚。拉回系数对复 c 在每个所需固定有限阶范数解析，因为 t 的复盘统一、低阶雅可比行列式离零。记拉回 Helmholtz 算子为 \(P_c\)。真解在物理帽上为 U，则实参数拉回解减 U 有齐次 Dirichlet 数据且右端 \(-P_c U\)。用光滑域上经典 Dirichlet 正则性，\(P_0:H^3\cap H^1_0\to H^1\) 为有界同构（先用强制弱逆，再升到三阶）。\(P_c-P_0\) 在同一算子范数中为 \(O(|c|)\)，故 Neumann 级数在固定 c 盘给 \(H^3\) 解析依赖。三维 \(H^3\hookrightarrow C^1\) 及一阶逆 Jacobian 读回 \(\partial_\nu U(Y(s,t+c))\)。在实 t 的重叠小盘由一元唯一性相合，取实虚两行分别延拓。

若须令所有固定 s 阶在同一 t 盘全纯，对 s 内部截断作 Fourier 级数。系数在整个 t 盘有界，在实径上由实光滑性为每个 m 有 \(O_m((1+|l|)^{-m})\)，l 为频率。上、下半盘用对数模的调和测度估计，在内缩盘仍有 \(O_m((1+|l|)^{-c_0 m})\)，因为实径调和测度有固定正下界。对每个固定 s 阶取 m 足够大。此处没有使用 s 的 Gevrey 界。

设 \(E_0=(\varphi_y,1,0), T=Y_t,\ G=|T|,\ W=(1+\varphi_y^2+\varphi_t^2)^{1/2}\)，所有物理函数先拉回 Y。置
\[
 m=Wq,\quad M=bm,\quad {\cal D}=b^{-1}\partial_s,\quad
 \varphi_y={\cal D}f,\quad \varphi_t=f_t-y_t{\cal D}f .
\]
\(\nu=(1,-\varphi_y,-\varphi_t)/W\)。\(E_0\) 投影到 \(T^\perp\) 后为 \(K e,\ K=W/G\)，由平行四边形面积即得。标 \(\epsilon=\pm1\)，取
\[
 N_\epsilon=(\nu+i\epsilon e)/(\nu_x+i\epsilon e_x),\qquad
 a_\epsilon=N_\epsilon\cdot E_0,\qquad
 a_\epsilon^{-1}=e_x/K-i\epsilon/(WK)=r_0-i\epsilon s_0 .
\]
可取中心 x 轴沿法向，t 轴沿叶切线，再在叶内重参数化。因此 \(N^2=N\cdot T=0,\ N_x=1\) 能以 T 单独解析求解，在中心另两个分量为 \(i\epsilon,0\)。用 \(w_\epsilon=Y+\lambda_\epsilon N_\epsilon\)，负号取共轭点的共轭根。各处复点积均为双线性。


## 2　指定根的叶积分

将物理 U 在材料内置零，分布 \((\Delta+k^2)U=q_U\,dS\)，\(q_U\) 为复压力。减去入射再用出射基本解即得整空间表示 \(U=\exp(ikd\cdot X)-S^+q_U\)。取实虚两行，正弦核并入整项，余下为
\[
        -\int\frac{\cos(k\sqrt Q)}{4\pi\sqrt Q}
                    M(\sigma,\tau)\,d\sigma\,d\tau,\qquad
        Q=(X-Y(\sigma,\tau))^2
\]
加片外积分。实端用正根，复端用指定同根。片外没有交点，贡献对 X 全纯。单触时，取固定实短 \(\tau\) 段并以 \(\sigma\) 为剩余实参数。目标 X 在 \(Y(s,t)\) 或 \(w_\epsilon(s,t)\) 附近。记 \(Q_\tau(\tau_*)=0,\ D=Q(\tau_*),\ d_*=Q_{\tau\tau}(\tau_*)/2\)。在 \(\sigma=s\) 的相应目标，\(\tau_*=t\)，\(d_*\) 分别为 \(G^2\) 与 \(G^2-\lambda_\epsilon N_\epsilon\cdot Y_{tt}\)。后者满足 \(\Re(d_*/\zeta)>0\)。确实取实特征圆的参数速度 T，由圆的复方程二次求导得 \((\nu+i\epsilon e)\cdot C''=G^2/\zeta\)，距离二阶导数为 \(\nu\cdot(C''-Y_{tt})\)。故可用解析 Morse 变换
\[
       p=(\tau-\tau_*)\sqrt{(Q-D)/(d_*(\tau-\tau_*)^2)}
\]
取近一根。

令 \(r=\sigma-s\) 为实数。从目标 \(X=w_\epsilon+\delta\nu\) 入径，有
\(D/d_*=(2\zeta/d_*)(\delta-i\epsilon bKr)+O((\delta+|r|)^2)\)。
前因子的实部严格正，故首项与闭负实轴有固定角距，模可比 \(\delta+|r|\)。p 的实源路径为
\(p=(\tau-t)+O((\tau-t)^2+\delta+|r|)\)。直移到短实段时，平方误差至多 \(C(|\tau-t|+\delta+|r|)((\tau-t)^2+\delta+|r|)\)，故不会穿根，端点短接全纯。实端 \(X=Y\pm\delta\nu\) 直接有
\(D=\delta^2+b^2K^2 r^2+O((\delta+|r|)^3)\)，使用实 Morse 坐标。

设解析振幅
\(V(p)=\cos(k\sqrt Q)M(\sigma,\tau(p))\partial_p\tau(p)\)，记 \(V_j=[p^j]V\)。叶段积分含场负号可写为
\[
 I=A\log D+B,\qquad
 A=\frac{\kappa}{4\pi\sqrt{d_*}}
           \sum_{j\ge0}(-1)^j\binom{2j}j4^{-j}(D/d_*)^j V_{2j}.     \tag{1}
\]
实端 \(\kappa=1\)，复端由根支选定同一符号。A 与 B 关于 X 全纯。为验证，取实段长度小于振幅解析半径四分之一，令 \(|D/d_*|\) 小于段半长平方的四分之一。积分 \(I_j\) 的核为 \(p^j/\sqrt{p^2+D/d_*}\)。\(I_0\) 在端差中为 \(-\log(D/d_*)\) 加全纯项，\(I_1\) 是两端根差，
\(j I_j=[p^{j-1}\sqrt{p^2+D/d_*}]_{\rm ends}-(j-1)(D/d_*)I_{j-2}\)。
故奇次无对数，偶次逐项给 (1)，全纯余量由同一递推的几何级数控制。常数支差并入 B。

实端在边上用 \(2\log|r|+\log(D/r^2)\)，复端用 \(\log(r+i\epsilon0)+\log(D/r)\)。两商连续至零，分别为 \(b^2K^2,-2\lambda_\epsilon b a_\epsilon\)，入径固定对数常数。实 s、复 t 时这些商仍一致非零，对于 \(X=Y+\lambda N_\epsilon\) 也可让 \(\lambda\) 在固定复小盘独立变化。故相应场值对 t 和 \(\lambda\) 全纯而对 s 光滑，近段改用 r 积分即可。由失配有一行的 \(\partial_\lambda F\ne0\)，隐函数定理给 \(\lambda_\epsilon(s,t)\) 的统一 t 盘。其环境一阶导 \(R_\epsilon=dF(w_\epsilon)\) 同样对 t 全纯，由 (1) 求导只多一个 \(1/(r+i\epsilon0)\)，扣掉对角值即为可积核。由于 \(N\cdot w_s=ba\ne0,\ N\cdot w_t=0,\ T\cdot w_t=d_*\ne0\)，两个切向复独立，双零给 R 秩一。故有一行 \(\Pi_\epsilon\) 对 t 全纯、s 光滑，
\[
             \Pi_\epsilon R_\epsilon=0,\qquad\Pi_\epsilon q\ne0 .
\]


## 3　物理方向的有限阶位移

令 \(\theta\) 为**物理 y** 平移，置
\[
 Y_\theta=(\varphi(y(s,t)+\theta,t),y(s,t)+\theta,t),\qquad
 M_\theta=b(s,t)m_{\rm phys}(y(s,t)+\theta,t).
\]
仍在同一真壁上。\(T_\theta=\partial_tY_\theta\)，\(N_{\epsilon,\theta}\) 用第 1 节的代数方程从 \(T_\theta\) 求得。方向会改变，故用所给圆丛开集取真实双零
\(w_{\epsilon,\theta}=Y_\theta+\lambda_{\epsilon,\theta}N_{\epsilon,\theta}\)。设
\[
 X_j=\frac{{\cal D}^j f}{j!},\qquad Z_j=\frac{{\cal D}^{j-1}m}{j!},
            \qquad L_j^\epsilon=[\theta^j]\lambda_{\epsilon,\theta},
             \quad j\ge1 .
\]
X、Z 各阶全纯于固定 t 盘。记 \(e_x^{\rm vec}=(1,0,0)\)，则正阶输入**恰为**
\[
 \begin{split}
 [\theta^j]Y_\theta&=(X_j,{\bf1}_{j=1},0),\\
 [\theta^j]T_\theta&=(\partial_t X_j,0,0),\\
 [\theta^j]M_\theta&=\partial_s Z_j,\qquad
       \partial_s Z_j=(j+1)b Z_{j+1},\quad
       \partial_s X_j=(j+1)b X_{j+1}.                              \tag{2}
 \end{split}
\]
所有 b、\(y_t\) 的正阶 \(\theta\) 系数严格为零。特别 \(\partial_t X_j\) 是对**整个已知低层函数**作 t 盘 Cauchy 估计，没有将 \(\partial_t{\cal D}^j\) 展成含高阶 b 的展开。\(L_j\) 的 t 全纯性由未投影的行归纳取得。

### 临界对数项的局部输运

以 \(\sigma,\tau\) 表源坐标。每次只算到有限阶 n。对固定目标 X，把局部短叶段上的有符号层积分
\[
 I_\theta(X,\sigma)=-\int
    \frac{\cos(k\sqrt{Q_\theta})}{4\pi\sqrt{Q_\theta}}
                            M_\theta(\sigma,\tau)\,d\tau,
 \qquad Q_\theta=(X-Y_\theta(\sigma,\tau))^2
\]
的系数用 \(Y_\theta,M_\theta\) 在零的 Taylor 多项式计算。取到 \(n+1\) 阶即可。源段端点不随 \(\theta,\sigma\) 移动。加波浪线表示把 \(M_\theta\) 换为 \(M_\theta/b\)。对离开奇集的 X，以下关系在零处逐阶成立
\[
                   \partial_\theta I_\theta
                        =\partial_\sigma\widetilde I_\theta .        \tag{3}
\]
因为去掉 b 的被积函数为物理 y 变量平移，\(\partial_\sigma=b\,\partial_\theta\) 作用在此函数上。只在取系数后用叶解析性。多项式代理在实 \(\theta\ne0\) 时不必满足这个关系。

取上式 (1)的解析 Morse 分解
\[
       I_\theta=A_\theta\log D_\theta+B_\theta,\qquad
       S_\theta=A_\theta\log D_\theta ,
\]
其中 \(D_\theta=Q_\theta(X,\sigma,\tau_{*,\theta})\) 取对应临界值，波浪号积分有同一 D。对任意固定阶，允许为代理缩小 \(\theta\) 邻域。由 (3) 得
\[
        \partial_\theta A_\theta=\partial_\sigma\widetilde A_\theta,
 \qquad \partial_\theta D_\theta=
          \frac{\partial_\sigma D_\theta}{b(\sigma,\tau_{*,\theta})}. \tag{4}
\]
第一式可在无碰侧先取系数。除了乘 \(\log D_0\) 的项，其余均为单值亚纯项。绕 \(D_0=0\) 的正则点一圈取增量即得系数相同。实端恰在二重零处时，可在同一盒中用邻近的正则点。确实临界流形可参数为 \(X=Y(\sigma,\tau_*)+v,\ v\perp Y_\tau\)，对固定 \(\sigma\) 在中心为局部坐标，此时 \(D_0=v^2\)，两复直线分支上非顶点均正则。复端在中心 \(D_X=2\lambda N\ne0\)。从分解的初始扇域到所用小环，沿 \(D_0\ne0\) 解析延拓，A、B 之系数已在全盒单值。第二式由临界方程与 \(\partial_\sigma Y_\theta=b\,\partial_\theta Y_\theta\) 得出，先对实 \(\tau\) 函数取系数再延拓到临界点。

于是逐阶有
\[
 \begin{split}
       \partial_\theta S_\theta&=\partial_\sigma\widetilde S_\theta+C_\theta,\\
 C_\theta&=\left(\frac{A_\theta}{b(\sigma,\tau_{*,\theta})}
                    -\widetilde A_\theta\right)
                              \frac{\partial_\sigma D_\theta}{D_\theta}.
 \end{split}                                                       \tag{5}
\]
**此处 C 对 X 全纯。** 括号是 Morse 振幅乘以
\(1/b(\sigma,\tau_{*,\theta})-1/b(\sigma,\tau)\) 后的对数系数。偶项展开的常数项严格为零，余下每项都含因子 \(D_\theta\)。这在独立改变叶剖面和目标时仍然成立，所用 b 在固定小盘无零点。此处不对含叶端点的 \(B_\theta\) 作高阶估计。

固定基准 \(s,t,n\)，用下节的小尺度 \(\rho\) 和截断 \(\beta=\beta((\sigma-s)/\rho)\)，在 \(\theta\) 变化中保持不动，\(\beta'=\partial_\sigma\beta\)。定义 \({\cal H}_\beta(X)=F(X)-\int\beta S_0(X,\sigma)\,d\sigma\)，右边通过固定源的整项、远段与 \(B_0\) 计算。真壁的内外侧与两个复端分别使用相应分解。由 (5) 分部得到以下固定 X 的 Taylor 恒等式
\[
 F(X)={\cal H}_\beta(X)+\int\beta S_\theta(X,\sigma)\,d\sigma
     +\int_0^\theta\!\int
       \left(\beta'\widetilde S_\eta(X,\sigma)
                    -\beta C_\eta(X,\sigma)\right)d\sigma\,d\eta .   \tag{6}
\]
最后的积分在 \(\eta\) 上按幂级数逐项取原函数。等式先在固定无碰小开集成立，故也可在那里代入依赖 \(\theta\) 的 X 取系数。式 (6) 是在局部替换高阶源变化的关键。若对全部 \(B_\theta\) 使用变叶，其完整叶段上的高阶资料不在递推盒内。


### 回到真壁和实际复端

要把 (6) 分别代入 \(X=Y_\theta(s,t)\) 及 \(X=w_{\epsilon,\theta}(s,t)\)，需证明导数的取法与无碰侧相容。在实底先代
\[
      X=Y_\theta(s,t)\pm\delta\nu_\theta
       \quad\hbox{或}\quad X=w_{\epsilon,\theta}+\delta\nu_\theta,
                 \qquad \delta>0 .
\]
这里 \(\nu_\theta\) 为真壁在新参数点的实单位法向。接触圆的非退化极小和单触保证第二种代入确在无碰侧，同一根支可用材料内点连续标定。对固定小 \(\delta\) 只在 \(\theta=0\) 取到 n 阶。

左端的系数在 \(\delta\downarrow0\) 时全趋零。实端用物理解光滑至壁和另一侧恒零。复端使用假设中的环境光滑延拓。体势与表面势的根在材料上用同一连续取法，Green 公式在无碰侧对复目标仍逐项成立，因核关于材料变量无源。环境延拓在闭包上和实际各阶边值一致。极限左端为所给真零片沿真实平移的导数。

右端的 \({\cal H}_\beta\) 对 X 在目标附近全纯，\(\beta'\) 支上离开对角，余下的 C 由 (5) 对 X 全纯。只需核查 \(\int\beta S_\theta\)。以实 \(\theta\) 的 Taylor 多项式代理替换源和密度，目标的 \(Y,T,\nu,N\) **按代理图重新精确计算**，\(\lambda\) 用实参数的 Taylor 多项式。替换在固定 \(\delta\) 不改变所取的前 n 阶。代理可取小到保持实图浸入、实法向、复非退化及距离根初始扇区。这些性质只用有限低阶的连续性，允许所取参数区间依赖 n。

写 \(r=\sigma-s\)。实端的临界值满足
\[
      D_\theta=\delta^2+b_\theta^2 K_\theta^2 r^2
                       +O((\delta+|r|)^3),
\]
其中 \(b_\theta K_\theta\) 是代理图在源第一方向垂直于叶切向的投影长度。复端记
\(\zeta_\theta=\lambda_{\epsilon,\theta}N_{\epsilon,\theta}\cdot\nu_\theta\)，有
\[
      D_\theta=2\zeta_\theta
                \big(\delta-i\epsilon b_\theta K_\theta r\big)
                       +O((\delta+|r|)^2).
\]
在两式中，所写零阶消失以及第一式的一阶消失对实 \(\theta\) 恒成立。故任一所需固定阶的 \(\theta\) 导数在实端为 \(O_n(\delta^2+r^2)\)，在复端为 \(O_n(\delta+|r|)\)。原函数模分别有同阶下界。小段内对数所取支的幅角统一有界，实端对称极限与复端入径如第 2 节。因此所有所需的导数以 \(C_n(1+|\log|r||)\) 支配。现在可先令 \(\delta\downarrow0\)，随后在 \(\theta=0\) 取系数。得到 (6) 在两个实际端的合法逐阶版本，左端为零，右端使用
\[
             2\log|r|+\log(D_\theta/r^2)
     \quad\hbox{与}\quad
             \log(r+i\epsilon0)+\log(D_\theta/r).
\]
以上并不把任一非零 \(\theta\) 时的代理当成物理散射解。


## 4　箱、分布与高阶槽

取 s 的 \(C^{1/2}\) 范数，在 t 盘取上确界。全线 E 再加 \(L^2\) 范数。用
\(H z(s)=\pi^{-1}{\rm pv}\int z(\sigma)/(\sigma-s)\,d\sigma\)。
H 在 E 有界，二范数由乘子 \(i\,\mathrm{sgn}\,\xi\)，\(H^2=-1\)。上确界在单位近段扣中心值，远段用二范数。估两点距离 h 的差，距离 \(3h\) 内扣各自中心，至多 \(C h^{1/2}\) 乘 Hölder 半范数。在较外段同时扣同一个值，用两核差 \(O(h/|r|^2)\) 乘 \(O(|r|^{1/2})\) 积分，内端常数差在截去两核小段的非对称区间只再乘固定常数。单位外段用核差的二范数。若使用半径 \(\rho\) 的偶型光滑截断 \(H_\beta\)，允许损失 \(C\rho^{-C}\)。向量或剖面输入时可逐复参数值取同一界，再取上确界。对角连续线性泛函可与主值交换，因为对称差后为绝对可积核。

令 \(D_n=J_n\times B_n\) 为实区间和复盘的积，半径各为固定正数加 \(c/(n+1)\)，\(D'_n\) 为与下一盒的中间半径。设
\[
 P_n=A^{\max(n-2,0)}(n!)^p,\quad
 \|X_n\|_{D_n}+\|Z_n\|_{D_n}\le C_0P_n,\quad
 \|\partial_t X_n\|_{D'_n}+\sum_\epsilon\|L_n^\epsilon\|_{D'_n}
                            \le C_0(n+1)^4P_n.                     \tag{7}
\]
先定 \(C_0\) 覆盖前两阶，选充分大的固定整数 p，最后定 \(A\ge1\)。从 \(D'_{n-1}\) 到 \(D_n\) 的两方向余量至少 \(c_1n^{-2}\)，可在其中安置实截断 \(\chi\)，等于一于 \(J_n\)，支在前一盒，内外各余固定比例。各固定阶截断导至多 n 的固定幂。取 \(d=c_2 n^{-2},\rho=c_3 d^6\)，常数小，\(t\in B_n\) 的 \(4d\) 盘仍在前一盒。取 \(\beta=\beta_0(r/\rho)\)，偶光滑，\(|r|\le\rho\) 上为一，\(|r|\ge2\rho\) 为零。在 (6) 中两截断都不随物理位移而变。

**核的实差与全纯泛函。** 固定实 s、实 \(r=\sigma-s\)。以 \(z=\tau-t\) 表剖面变量。在同步的 \(\beta S_\theta\) 中，把
\[
  g_0=(Y_\theta(s+r,t)-Y_\theta(s,t))/r,\quad
  g_1=(T_\theta(s+r,t)-T_\theta(s,t))/r,\quad
  V(z)=\frac{Y_\theta(s+r,t+z)-Y_\theta(s+r,t)-zT_\theta(s+r,t)}{z^2}
\]
和 \(T_\theta(s,t),\lambda_{\epsilon,\theta},M_\theta(s+r,t+z)\) 视为独立槽，剖面取 \(|z|\le2d\) 的盘代数。这些取值作为实 \(s,r\) 的函数先只读零阶，实际中心均有界。考虑**另一个**纯标量变量 \(\xi\)，在固定槽取值下令
\[
       Q^\#(z)=(\lambda N(T)-\xi g_0-z(T+\xi g_1)-z^2V(z))^2 .
\]
实端令 \(\lambda=0\)。这里没有 \(f(s+\xi),y(s+\xi)\) 或 \(M(s+\xi)\) 这样的表达式。只有这个多项式的 \(\xi\) 可取复数。最后代入 \(\xi=r\)。

在实际零阶槽的固定小范数球取 \(|\xi|\le4\rho\)。临界根 \(z_*=O(\xi)\)，\(d_*\) 一致离零。具体在 \(|z|\le c_4d\) 上，由盘代数 Cauchy 估计，\(z^2V(z)\) 二阶导与 \(2V(0)\) 之差为 \(O(c_4)\)，故小 \(c_4\) 时一阶导数的零点由线性部分收缩求出，Morse 正逆映射保持半径 \(c_5d\)。在 \(\xi=0\) 有 \(Q^\#(0)=Q^\#_z(0)=0\) 由 N 恒等式。实端 \(Q^\#(0)=O(\xi^2)\)，故实临界值可除 \(\xi^2\)，复端可除 \(\xi\)。两商在零的值分别为 \(g_0^2-(T\cdot g_0)^2/T^2\)、\(-2\lambda N\cdot g_0\)。临界点代回，\(z_*/\xi\) 一致有界，且与原点一阶系数之差 \(O(|\xi|/d)\)，故两商可取一致有界的解析对数。式 (1) 的级数由 \(|D|\le C\rho\ll d^2\) 一致收敛。

单独对乘奇对数的 A，改用原始槽 X 和两个剖面 \(Y(\sigma,t+z),M(\sigma,t+z)\)，允许复扰动 \(c d^{10}\)。不用临界值能除，仍有同一小 Morse 盘和一致有界级数。这一步防止出现奇对数再乘高阶差商。在 (6) 的 \(\beta'\) 上用原始槽半径 \(c\rho^2 d^{10}\)，因 \(|D|\ge c'\rho^2\)。在 C 上用 (5) 与 (1)，把 \(V\) 的振幅乘 \(1/b(\sigma,\tau_*)-1/b(\sigma,\tau(p))\)，其 \(p^0\) 系数为零，故除 D 只使估计多 \(O(d^{-2})\)。另加原始槽 \(\partial_\sigma Y_\theta\) 计算 \(\partial_\sigma D_\theta=-2(X-Y_\theta(\sigma,\tau_*))\cdot\partial_\sigma Y_\theta(\sigma,\tau_*)\)。

由一元 Cauchy 和极化，所有这些泛函的 l 阶归一 Taylor 多线性系数至多 \((Cn^C)^{l+1}\)。实际中心对**实** s,r 至三次微分仍有同一形式的界。确实对系数泛函应用普通有限次链式法则，只需至 \(l+3\) 的槽导以及至三次的中心导数。固定阶实际差商用实线段一阶积分，剖面余式用 t 盘；故只需固定阶真实光滑界，b 最多也只需固定阶。凡 \(\xi\) 的导数单独对多项式泛函取、随后代实 r。正阶输入的任意高导始终由 (2) 给出。这个估计没有假定真实源在第一参数上全纯。


## 5　两个主项与降阶

取 n 大于四。第 n 阶线性项指归一链式公式中单个正阶 n 的输入，先不计其余。合并 (6) 的所有单个目标变化，实端取两侧平均，梯度 \(q\nu^t/2\) 由内侧恒零。复端取无碰侧 \(R_\epsilon\)。核中源的单个变化只出现在 \(\beta S_\theta\)。为核对，实端的平均入径将对数导数 \(1/r\) 给对称主值，因为 \(D=\delta^2+b^2K^2r^2+O((\delta+|r|)^3)\)，奇核首项按对称主值，\(\pm\delta\) 首项相消，余项有界。复端给 \(1/(r+i\epsilon0)={\rm pv}(1/r)-i\epsilon\pi\delta_0\)。同步移动下把两端变化拆开是合法的，实端源与目标在对角同位移，复端 \(N\cdot(\dot w-\dot Y)=0\) 由 N 的零长恒等式，故拆出的两奇项总零阶分子消失。

记 \(V_n=Z_n-r_0m X_n,\ B_0=G/W\)，\(H_\beta\) 为上节局部 Hilbert 变换。对 X 源位移，
\(\dot D=-2(X_x-f(\sigma,\tau_*))X_n(\sigma,\tau_*)\)，临界方程消去 \(\dot\tau_*\)。实端源减目标为 \(bKer+O(r^2)\)，故 \(\dot D/D\) 首项为 \(2r_0 X_n(\sigma,t)/(br)\)。复端首项为 \(X_n(\sigma,t)/(b a_\epsilon(r+i\epsilon0))\)。乘 A 的对角值 \(\kappa bm/(4\pi\sqrt{d_*})\)。荷位移为 \(\partial_\sigma Z_n\)，对 \(\sigma\) 分部，主项各为 \(-2Z_n/r,-Z_n/(r+i\epsilon0)\) 乘 \(\kappa/(4\pi\sqrt{d_*})\)。实端目标项为 \(qX_n/(2W)\)，复端经 \(\Pi_\epsilon\) 后单个目标变化全部消失。用 \(s_0m=B_0 q\)，所得为
\[
 H_\beta V_n=B_0q X_n+\mathrm{Err},\qquad
 \Pi_\epsilon(H_\beta-i\epsilon)
                    (V_n+i\epsilon B_0q X_n)=\mathrm{Err}.           \tag{8}
\]
这里光滑系数在积分内外的交换只差下面估计的降阶项。

**线性余项。** \(\dot A\log D\) 为光滑算子核乘至多一个对数。对 \(\dot D/D\) 扣首项，\(z_*=\tau_*-t=O(r)\)，求值算子差 \(\Phi(z_*)-\Phi(0)\) 可除 r，用剖面 \(|z|\le2d\)，代价 \(O(1/d)\)。其它差全为光滑系数差。荷项分部后，扣首项亦只剩光滑算子核或乘单个对数，\(\beta'\) 已离开对角。每一余核的固定至二阶导由第 4 节控制。对 \(X_n,Z_n\) 分别再用
\(X_n=(nb)^{-1}\partial_\sigma X_{n-1},\ Z_n=(nb)^{-1}\partial_\sigma Z_{n-1}\)，在 \(\sigma\) 分部一次。盘剖面时 b 的倒数作为固定解析剖面乘子。核导数最坏是主值与点质量。普通核在固定 r 积分用 Hölder 代数界，主值核减对角值后是普通核，对角部分逐剖面点用 H 有界性。点质量直接取值。必要时乘较大实截断使输入在全线 E，截断代价为 n 的固定幂。故所有这类余项乘 \(\chi\) 后 E 范数至多 \(Cn^CP_{n-1}\)，未作投影的复端行亦然。

**定位与交换。** 固定光滑系数在全线可用同一光滑实回缩映射到小盒，保持可逆性与代数关系。对 (8) 乘 \(\chi\)，将 \(\chi H_\beta z\) 换为 \(H(\chi z)\)，差核
\[
          \frac{\chi(s)\beta_0((\sigma-s)/\rho)-\chi(\sigma)}
                                      {\pi(\sigma-s)}
\]
在对角光滑，固定阶导代价至多 \(Cn^C\)，\(\sigma\) 位均留在前一盒，远 s 有 \(C n^C/(1+|s|)\) 界。交换 H 和固定乘子 a 作用于 \(\chi z\) 用
\((a(\sigma)-a(s))\chi(\sigma)/(\pi(\sigma-s))\)，局部型再乘 \(\beta\)。这些差核先对输入 \(X_n,Z_n\) 或乘固定系数者分部一次如上。余下核及其一阶 s 导的同一界给全线 E 费用 \(Cn^CP_{n-1}\)。点质量因与乘子交换不产生任何余项。

## 6　其它项与闭合

\({\cal H}_\beta\) 的 n 阶展开只含目标变化。固定源 B、整项和片外项全纯，非局部对数支在 \(|r|\ge\rho\) 用目标扰动半径 \(c\rho^2\)，模至多 \(C(1+|\log\rho|)\)，一次真实 s 导含截断导数只增 n 的幂。故如同第 4 节，每项含 l 个正阶输入的系数总费用至多 \((Cn^C)^{l+1}\)，包括按归一 Taylor 展开分配正阶、选槽、乘截断。同步 \(\beta S_\theta\) 中，阶数 \(j\le n-2\) 的普通槽用 \(C n^C P_j\)，二阶叶余式用 t 盘多 \(Cd^{-2}\)。差商由
\[
   (X_j(s+r,t)-X_j(s,t))/r
         =(j+1)\int_0^1 b(s+\ell r,t)X_{j+1}(s+\ell r,t)d\ell
\]
及其 t 导，荷由 (2)，均用 \(Cn^C P_{j+1}\)。

若单个 \(n-1\) 阶槽和另一一阶槽相乘，普通项直接估。高阶差商只出现在 A 乘正规化对数，不与奇对数相乘。把差写为 \(z(s+r)-z(s)\) 除 r，z 为 \(X_{n-1}\) 或 \(\partial_tX_{n-1}\)，其它低阶系数光滑，扣对角值后按第 5 节的主值方法。高阶荷为 \(\partial_\sigma Z_{n-1}\)，分部一次，低阶系数导数只多 n 的固定幂。均得 \(C n^C P_{n-1}\)。
(6) 最后一项正阶总和 \(n-1\)，因 \(\eta\) 原函数添一阶。若有单个 \(n-1\) 阶输入为 \(\partial_\sigma Y_\eta\) 或荷，分别为 \((\partial_\sigma X_{n-1},0,0)\) 或 \(\partial_\sigma Z_{n-1}\)，分部一次即可。其它项照前估，可添一个形式一阶输入以计阶数。

一般乘积正整数 \(j_i\le n-2,\sum j_i=n,l\ge2\)，用 \(\prod P_{j_i+1}\)，其 A 次数 \(n-l\le n-2\)。若 \(l=2\)，则 \(\prod(j_i+1)!\le3!(n-1)!\)。若 \(l\ge3\)，有 \(\prod(j_i+1)!\le 2^{l-1}(n-l+2)!\)。两式由将小数向大数移一单位至最小允许阶得。最大的 \(l-2\) 个下降因子的几何平均不小于 \(n/e\)。故全部常规项相对于 \(P_n\) 至多
\[
 (C n)^{2C'}(6/n)^p+
    \sum_{l=3}^n(Cn)^{C'l}\left(2^{l-1}(e/n)^{l-2}\right)^p .
\]
取充分大固定 p，趋零。单个 \(P_{n-1}\) 的费用至多 \(Cn^{C-p}\)。所有界对 \(A\ge1\) 一致，故 (8) 中全部余项乘 \(\chi\) 后为 \(o(P_n)\)。估计用到的 C 只依固定低阶、\(C_0\)、盒和截断，与 p、A 无关。


投影方程先在实底消去 \(L_n\)，其余各精确表达式延到所用 t 盘，以上界在复盘直接取得。按第 5 节全线定位后，在 E 中
\[
 H(\chi V_n)=B_0q\chi X_n+o(P_n),\quad
 \Pi_\epsilon(H-i\epsilon)(\chi V_n+i\epsilon B_0q\chi X_n)=o(P_n).
\]
第一式再用 H，得 \(\chi V_n=-H(B_0q\chi X_n)+o(P_n)\)。在第二式先用第一式替换 \(H(\chi V_n)\)，再代此值和交换子界得
\(2 B_0(\Pi_\epsilon q)(\chi X_n+i\epsilon H(\chi X_n))=o(P_n)\)。
分别除以非零系数再相加，得 \(\chi X_n=o(P_n)\)，再得 \(\chi V_n,\chi Z_n=o(P_n)\)。未投影行的源主项由此已是小量，目标只余
\[
        R_\epsilon\big((X_n,0,0)+N_\epsilon L_n^\epsilon+
                  \lambda_\epsilon dN_\epsilon(T)
                                      [(\partial_t X_n,0,0)]\big)=o(P_n).
\]
由一行 \(R_\epsilon N_\epsilon\ne0\) 在实底解出 \(L_n\)，右边给全纯延拓。由 \(D_n\) 到 \(D'_n\) 的 Cauchy 估计给 \(o(n^2P_n)\)。低阶开始时，\(X_j,Z_j\) 各有限阶已有同一盘全纯性，依次用 (6) 的未投影行解出 \(L_j\)。它的低阶项均只在目标 t 求值，原始剖面的 \(\tau_*\) 位在更大的已知固定盘，故对各固定阶可用同一小盘。这样先取 \(C_0\)，再取 p，归纳在超过与 A 无关的某个阈值时成立。最后调 A 覆盖其余有限层。(7) 成立。

## 7　物理导数

在实内缩点 \((y_0,t_0)\) 选唯一**固定值** \(s_*\) 使 \(y(s_*,t_0)=y_0\)。对任意邻近实 t，在 \(y_*(t)=y(s_*,t)\) 作物理 y 的有限 Taylor 公式
\[
 \varphi(y,t)=\sum_{j=0}^n X_j(s_*,t)(y-y_*(t))^j+
 (y-y_*(t))^{n+1}
 \int_0^1\frac{(1-v)^n}{n!}
      \partial_y^{n+1}\varphi(y_*(t)+v(y-y_*(t)),t)\,dv ,
 \qquad X_0=f .
\]
余项是 \(n+1\) 个同时在基点为零的光滑因子乘光滑函数，**总阶**至 n 的所有实偏导在基点均消失，无需控制最后积分的大小。有限和对独立的 y,t 在固定二元复盘全纯，由 (7) 和 \(y_*(t)\) 的零阶界，模至多 \(C^{n+1}(n!)^p\)。故 Cauchy 估计给 \(\varphi\) 的真实混合导数界 \(C_1^{n+1}(n!)^{p+1}\)。没有在 t 变化时去求 \(s(y,t)\)。同理以 \((j+1)Z_{j+1}\) 替 \(X_j\) 得 \(m_{\rm phys}\) 的界。多出的 n 的固定幂吸入指数底数。最后 \(q=m_{\rm phys}/\sqrt{1+\varphi_y^2+\varphi_t^2}\) 是有界资料在固定正则邻域内的解析复合。归一 Taylor 乘积中 \(\prod j_i!\le(\sum j_i)!\)，分配偏指标及选槽只需指数项，故同阶界保持。证毕。

