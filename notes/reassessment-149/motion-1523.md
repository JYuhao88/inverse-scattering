# 第 1523 轮　任意一族解析叶的真实横移与非自由接触

[平行叶的主项](leafcontact-1523.md) · [导数估计](leafbounds-1523.md) · [一般叶定义](leaves-1502.md) · [实际失配](exchange-977.md)

**推广候选。** 在[接触稿](leafcontact-1523.md)中去掉平行切片条件。允许一张任意的光滑真壁，只要求在所考察触点附近有一套单参数解析图。要求这是真单触，对应的 e 垂直于解析叶，并且有整个附近单位切圆丛上的接触族，如 [977](offset-977.md) 第一节。仍需基点处真压力和复端横击导数的失配。则真实壁及真压力在物理坐标里有局部有限阶 Gevrey 界。只用正则性，不要求所选叶横向的参数化有任何已知 Gevrey 界。证明对族的使用比平行叶多，不能直接以每条叶只给一个选择方向来代替。

要点是只在有限阶用**物理坐标**平移。平移后的叶一般失去解析性，但平移在零点的每一阶系数仍在原来叶盘中解析。临界值对数项的平移导数等于源参数的全导数外加一项正则项，故只在很小的临界点邻域需要较高阶资料。

## 一　坐标、真实位移和需要的系数

取直角坐标 \((x,y,t)\)，x 轴朝流体法向，t 轴为中心叶的切向。可在叶上以第三坐标 t 重新参数化。用 s 标记叶，取方向使 \(b=y_s>0\)。壁图写成
\[
       Y(s,t)=(f(s,t),y(s,t),t)
           =(\varphi(y(s,t),t), y(s,t),t).
\]
f 和 y 在同一复 t 盘内全纯，s 光滑。逆叶参数由带光滑参数的一元全纯隐函数定理给出。并未假设 \(\varphi\) 在固定 y 时对 t 解析。记
\[
 \begin{split}
 {\mathcal D}&=b^{-1}\partial_s,\qquad E_0=(\varphi_y,1,0),
 \quad T=Y_t,\quad G=|T|,\quad W=\sqrt{1+\varphi_y^2+\varphi_t^2},\\
 \nu&=(1,-\varphi_y,-\varphi_t)/W,\quad
 m=Wq,\quad M=bm,\qquad q=\partial_\nu F .
 \end{split}
\]
所有物理变量的值先拉回到 Y。因 \(\varphi_y={\cal D}f,\ \varphi_t=f_t-y_t{\cal D}f\)，这几项在统一 t 盘有全纯延拓，复域的长度均按双线性平方根，非 Hermitian 长度。真实压力的这一性质用 [1502 第二节](leaves-1502.md) 的叶平移。于是 \({\cal D}^j m,{\cal D}^j f\) 每阶在同一盘全纯，尚无一致阶乘界。

令 \(E_0^\perp\) 为 \(E_0\) 在 \(T^\perp\) 的正交投影，
\[
          K=|E_0^\perp|=W/G,\quad e=E_0^\perp/K,\quad
          N_\epsilon=(\nu+i\epsilon e)/(\nu_x+i\epsilon e_x).
\]
N 第一坐标为一，满足 \(N^2=N\cdot T=0\)。在基点附近它作为 T 的函数是**全纯**的。把第一坐标定为一后，另两个坐标在中心分别为 \(i\epsilon,0\)，两个方程的 Jacobian 可逆。因此虽定义中用了 \(\nu\)，求位移导数时只要 T 的变化，不必另微分 \(\varphi_y\)。置
\[
 a_\epsilon=N_\epsilon\cdot E_0,\quad
       \frac1{a_\epsilon}=\frac{e_x}{K}
                            -i\epsilon\frac{1}{WK}=r_0-i\epsilon s_0,
       \qquad s_0m=\frac G Wq .                                     \tag{1}
\]

对小实 \(\theta\) 定义
\[
 Y_\theta(s,t)=
     (\varphi(y(s,t)+\theta,t),y(s,t)+\theta,t),\qquad
 M_\theta(s,t)=b(s,t)m_{\rm phys}(y(s,t)+\theta,t),
\]
其中 \(m_{\rm phys}\) 是以 \((y,t)\) 计的真实面荷。此为同一真壁局部换参。令 \(N_{\epsilon,\theta}\) 由 \(T_\theta=\partial_tY_\theta\) 按上式的两个方程确定。因为新切向通常不同于经过该点的旧叶切向，须用假设给出的单位切圆丛开片。获得
\[
        w_{\epsilon,\theta}=Y_\theta+
                    \lambda_{\epsilon,\theta} N_{\epsilon,\theta}
\]
处的真实两行零值，接触为单一、非退化、同支。比例 \(\lambda_{\epsilon,\theta}\) 实参数光滑，反向取共轭。平移参数仅用于读取固定几何上的不同点和方向，不是同测的变形。

设 \([\theta^j]\) 表示实 Taylor 系数。递推未知量为
\[
     X_j={\cal D}^j f/j!,\qquad
     Z_j={\cal D}^{j-1}m/j!,\qquad
     L_j^\epsilon=[\theta^j]\lambda_{\epsilon,\theta},\qquad j\ge1 .
\]
有
\[
 [\theta^j](Y_\theta)_x=X_j,\quad
 [\theta^j](T_\theta)_x=\partial_t X_j,\quad
 [\theta^j]M_\theta=\partial_s Z_j,\quad
 \partial_s X_j=(j+1)b X_{j+1},\quad
 \partial_s Z_j=(j+1)b Z_{j+1}.                                    \tag{2}
\]
T 导数在固定 s 下取。这里 \(L_j^\epsilon\) 开始只在实底已知，稍后由未投影行逐阶给出全纯延拓。零阶 \(\lambda\) 已如[接触稿第二节](leafcontact-1523.md)由叶积分与 \(\partial_N F\ne0\) 给出。复端秩一在整个小片成立，因为
\[
       N\cdot w_s=b a\ne0,\quad N\cdot w_t=0,\quad
       T\cdot w_t=G^2-\lambda N\cdot Y_{tt}\ne0 .
\]
故有该稿 (5)，\(\Pi_\epsilon q\ne0\)。

## 二　临界对数项的局部输运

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

取[接触稿 (3)](leafcontact-1523.md)的解析 Morse 分解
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

固定基准 \(s,t,n\)，用[估计稿](leafbounds-1523.md)的小尺度 \(\rho\) 和截断 \(\beta=\beta((\sigma-s)/\rho)\)，在 \(\theta\) 变化中保持不动，\(\beta'=\partial_\sigma\beta\)。定义 \({\cal H}_\beta(X)=F(X)-\int\beta S_0(X,\sigma)\,d\sigma\)，右边通过固定源的整项、远段与 \(B_0\) 计算。真壁的内外侧与两个复端分别使用相应分解。由 (5) 分部得到以下固定 X 的 Taylor 恒等式
\[
 F(X)={\cal H}_\beta(X)+\int\beta S_\theta(X,\sigma)\,d\sigma
     +\int_0^\theta\!\int
       \left(\beta'\widetilde S_\eta(X,\sigma)
                    -\beta C_\eta(X,\sigma)\right)d\sigma\,d\eta .   \tag{6}
\]
最后的积分在 \(\eta\) 上按幂级数逐项取原函数。等式先在固定无碰小开集成立，故也可在那里代入依赖 \(\theta\) 的 X 取系数。式 (6) 是在局部替换高阶源变化的关键。若对全部 \(B_\theta\) 使用变叶，其完整叶段上的高阶资料不在递推盒内。


## 三　回到真壁和实际复端

要把 (6) 分别代入 \(X=Y_\theta(s,t)\) 及 \(X=w_{\epsilon,\theta}(s,t)\)，需证明导数的取法与无碰侧相容。在实底先代
\[
      X=Y_\theta(s,t)\pm\delta\nu_\theta
       \quad\hbox{或}\quad X=w_{\epsilon,\theta}+\delta\nu_\theta,
                 \qquad \delta>0 .
\]
这里 \(\nu_\theta\) 为真壁在新参数点的实单位法向。接触圆的非退化极小和单触保证第二种代入确在无碰侧，同一根支可用材料内点连续标定。对固定小 \(\delta\) 只在 \(\theta=0\) 取到 n 阶。

左端的系数在 \(\delta\downarrow0\) 时全趋零。实端用物理解光滑至壁和另一侧恒零。复端使用[965 第二节](rays-965.md)的平坦体源环境光滑延拓，或在单触附近直接沿横向源坐标分部。体势与表面势的根在材料上用同一连续取法，Green 公式在无碰侧对复目标仍逐项成立，因核关于材料变量无源。环境延拓在闭包上和实际各阶边值一致。极限左端为所给真零片沿真实平移的导数。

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
在两式中，所写零阶消失以及第一式的一阶消失对实 \(\theta\) 恒成立。故任一所需固定阶的 \(\theta\) 导数在实端为 \(O_n(\delta^2+r^2)\)，在复端为 \(O_n(\delta+|r|)\)。原函数模分别有同阶下界。小段内对数所取支的幅角统一有界，实端对称极限与复端入径如[接触稿](leafcontact-1523.md)。因此所有所需的导数以 \(C_n(1+|\log|r||)\) 支配。现在可先令 \(\delta\downarrow0\)，随后在 \(\theta=0\) 取系数。得到 (6) 在两个实际端的合法逐阶版本，左端为零，右端使用
\[
             2\log|r|+\log(D_\theta/r^2)
     \quad\hbox{与}\quad
             \log(r+i\epsilon0)+\log(D_\theta/r).
\]
以上并不把任一非零 \(\theta\) 时的代理当成物理散射解。


## 四　主项与估计的变化

实端 \(D=b^2 K^2r^2+O(r^3)\)，临界源与目标差为 \(bE_0^\perp r+O(r^2)\)。复端 \(D=-2\lambda_\epsilon b a_\epsilon r+O(r^2)\)。故对第 n 阶单个 x 源位移，\(\log D\) 的极系数分别为
\[
       \frac{2r_0}{b r}X_n(\sigma,t),\qquad
       \frac{1}{b a_\epsilon(r+i\epsilon0)}X_n(\sigma,t).
\]
振幅的 \(M=bm\) 消去 b。第 n 阶荷变化为 \(\partial_\sigma Z_n\)，一次分部得相应系数 \(-2 Z_n/r,\ - Z_n/(r+i\epsilon0)\)。n 大于一时目标 y 变化只有低阶乘积，x 目标在实端给 \(q X_n/(2W)\)，复端全部单个 n 阶目标变化被 \(\Pi_\epsilon\) 消去。实端平均、复端分布的拆分仍如[接触稿第三节](leafcontact-1523.md)，因为同一变化同时加在目标和源的基本位置，\(\dot N\cdot N=0\)。令
\[
        V_n=Z_n-r_0 m X_n,\qquad B=G/W .
\]
乘截断后，全线 E 中的式子为
\[
      H(\chi V_n)=Bq\chi X_n+o(P_n),\qquad
      \Pi_\epsilon(H-i\epsilon)
             (\chi V_n+i\epsilon Bq\chi X_n)=o(P_n).               \tag{7}
\]
此处 \(s_0m=Bq\)，符号可由 \(Y_\sigma\cdot(\nu+i\epsilon e)=i\epsilon bK\) 核查。

现逐项说明[估计稿](leafbounds-1523.md)的归纳 (8) 如何用于本稿 (2)。

* \({\cal H}_\beta\) 为固定原始源的正则项，对 X 作 Taylor 展开只需半径 \(c\rho^2\)。高阶输入只取目标数据。 \(\beta\) 固定，无额外截断导数。
* 同步的 \(S_\theta\) 仍可使用两套槽。对正规化对数，把[估计稿 (9)](leafbounds-1523.md)中的源减目标基本位置写成
\[
          r\,g_0+z(T_\theta+r\,g_1)+z^2 H_2(z),\quad
          g_0=\frac{Y_\theta(s+r,t)-Y_\theta(s,t)}r,\quad
          g_1=\frac{T_\theta(s+r,t)-T_\theta(s,t)}r,
\]
其中 \(H_2\) 为源的叶二阶余式。复目标另加 \(\lambda_{\epsilon,\theta}N_\epsilon(T_\theta)\)。零长与正交条件作为 T 的解析恒等式保留，故分母的 r 因子、Morse 变元的统一盘及对数正规化全部保留。y 的常数平移在差中消失。A 乘单独的奇对数仍用不取差商的原始槽。因 (2)，控制 \(X_j\) 差商只多一个固定 b，控制 \(\partial_t X_j\) 差商再多一个 \(b_t\)。密度正阶 j 的输入为 \((j+1)b Z_{j+1}\)。线性余核和截断交换项的降阶分部改用
\[
        X_n=\frac{\partial_\sigma X_{n-1}}{n b},\qquad
        Z_n=\frac{\partial_\sigma Z_{n-1}}{n b}.
\]
核为盘上的算子时 \(1/b(\sigma,t+z)\) 随剖面相乘，可连同低阶参数导数一起吸入核。高阶差商恰为 \(j=n-1\) 时则仍直接用差的主值，既不以 \(X_n\) 估也不另损失一个对数。
* 对 (6) 的最后一项，\(\eta\) 原函数提供一阶。把目标的 \(\theta\) 展开也算在内，正阶输入总和至多 \(n-1\)。\(\beta'\widetilde S_\eta\) 离开对角，A 与对数用原始槽，扰动半径取 \(c\rho^2d^{10}\) 已够。对 C，在原始槽中另添 \(\partial_\sigma Y_\eta\) 剖面，通过
\[
       \partial_\sigma D_\eta=-2(X-Y_\eta(\sigma,\tau_*))
                                  \cdot\partial_\sigma Y_\eta(\sigma,\tau_*)
\]
求值。由 (5) 中偶项级数去掉首项再除 D，代价至多 \(C d^{-2}\) 乘一致几何级数。b 及所需固定阶导在同一叶盘有界。故两核第 l 阶归一多线性系数以及固定次核导数的代价仍为 \((C n^C)^{l+1}\)。单个 \(n-1\) 阶的密度或 \(\partial_\sigma Y_\eta\) 输入分别为 \(\partial_\sigma Z_{n-1}\)、\((\partial_\sigma X_{n-1},0,0)\)，分部一次即可，因为两核均无对角奇性。其余 \(n-1\) 阶输入直接估。若最高至多 \(n-2\)，按 \(P_{j+1}\) 估。总和 \(n-1\) 时单个输入为上述例外或较低阶，两个或以上时可在[估计稿第四节](leafbounds-1523.md)的阶乘账中添一个一阶输入，费用只减小。由是 (10) 的小量结论不变。


剩下的单个 n 阶未知量 \(L_n^\epsilon\) 起初仅在实底给出。分解主项、余项时可以先在实底用 \(\Pi_\epsilon\) 消去它。其余资料对 t 已在所用小盘全纯，故投影后 (7) 的实际方程由一元唯一性延至复盘。严格说只对等号中具名的精确积分和系数作延拓，误差界在复盘上用上述估计重新取得。用 \(H^2=-1\) 及交换子降阶，先得
\[
             B(\Pi_\epsilon q)\big(\chi X_n+i\epsilon H(\chi X_n)\big)
                        =o(P_n),
\]
再用两号相加得 \(\chi X_n,\chi Z_n=o(P_n)\)。未投影的复端方程中余下的目标一次项是
\[
        R_\epsilon\big((X_n,0,0)+N_\epsilon L_n^\epsilon+
                  \lambda_\epsilon dN_\epsilon(T)
                                      [(\partial_t X_n,0,0)]\big).
\]
有一行 \(R_\epsilon N_\epsilon\) 不消失，故在实底解 \(L_n^\epsilon\)，右边给出 t 全纯延拓，取到 \(D'_n\) 后用 Cauchy 界得 \(o(n^2P_n)\)。低阶也要先取得同样的全纯盘。可逐个 n 使用 (6) 与同一小窗，X、Z 对每个固定阶已在共同盘全纯，临界点及剖面只牵涉取定的原始共同较大盘，较低阶 L 一律在目标 t 求值而不在 \(\tau_*\) 求值，故可用对所有低阶相同的小盘。这就给出[估计稿第五节](leafbounds-1523.md)所需的起步，闭合递推。

## 五　回到物理坐标

在任意内缩小片，实点 \((y_0,t_0)\) 取 \(s_*\) 使 \(y(s_*,t_0)=y_0\)。求 \(y,t\) 的总阶至多 n 的 Taylor 系数，可精确用
\[
                 \sum_{j=0}^n X_j(s_*,t)
                                  \big(y-y(s_*,t)\big)^j,\qquad X_0=f.
\]
因为实侧沿 y 的 Taylor 余项含 \((y-y(s_*,t))^{n+1}\) 乘光滑函数。没有使用该无穷级数的收敛。有限和中的每项都在固定二元复盘全纯，和的模至多 \(C^{n+1}(n!)^p\)。Cauchy 给 \(\varphi\) 的实混合导数至多 \(C_1^{n+1}(n!)^{p+1}\)。同法用 \((j+1)Z_{j+1}\) 得 \(m_{\rm phys}\) 的界，所多的 n 的固定幂并入指数底数。真实压力 \(m_{\rm phys}/W\) 由正分母及解析复合的阶乘界取得同类结论。无须证明任意挑选的叶标号在横向也满足 Gevrey 界。

**结论的界限。** 所得是物理壁与压力的有限阶正则性。可与已知正则性矛盾时直接排除此类固定接触。未证原题要求的全局唯一性或反例。单触、叶和横向入射于接触的要求尚未普遍获得，未证解析穿越。本稿在物理平移后用到了附近所有切向方向的真实零值，不能将这一步用于仅有一条指定法线截面的数据。

