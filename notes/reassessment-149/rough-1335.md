# 第 1335 轮　固定真件的微小起伏能独立调节三个伸缩读数

[近纯平移的伸缩识别](dilation-1332.md) · [解析类中的稳定性](stability-1328.md) · [有限表的精确校正](body-1327.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　命题与量词

固定任一原题真件 D 和指定单束 \((k_0,d_0)\)。取坐标原点在 D 内，记 \(\Gamma=\partial D\)，\(\nu\) 为实体外法向，U 为总场，\(q=\partial_\nu U\) 取流体侧。若不另记实验参数，均取指定单束。采用 [1332](dilation-1332.md) 的读数
\[
 C_D(t,c)=\int_\Gamma |q|^2|\nu\cdot(t+c x)|\,dS,\qquad
 F_D=\frac1{2\pi}\left.\frac{d}{dc}\right|_{c=0}
                \int_{S^2}t\,C_D(t,c)\,dt
     =\int_\Gamma |q|^2(x\cdot\nu)\nu\,dS .                         \tag{1}
\]
球上用面积测度。最后一式由 \(\int_{S^2}t\,\operatorname{sgn}(t\cdot\nu)\,dt=2\pi\nu\) 与支配收敛得到。实际上当 \(|c|\sup_\Gamma |x|<1\)，对 \(b=x\cdot\nu\) 有
\[
      \int_{S^2}t\,|t\cdot\nu+c b|\,dt
                         =2\pi\nu\big(cb-(cb)^3/3\big).
\]
故即使只读两个任意小的不同正伸缩率处的这份角积分，也可线性取出 \(F_D\)。

**甲　任意真件。** 给定任意 \(\eta>0\)。存在 \(\rho>0\)，使给定任意向量序列 \(|v_j|\le\rho\)，都能取实光滑非负法图 \(h_j\) 得到真件 \(E_j=D_{h_j}\)，满足
\[
 \|h_j\|_\infty\to0,\qquad
 \|h_j\|_{C^1(\Gamma)}\le\eta,\qquad
 \sup_j\int_{\partial E_j}|q_{E_j}|^2\,dS<\infty,\qquad
                       F_{E_j}=F_D+v_j .                           \tag{2}
\]
各图可支于六个互不相交的小片内。各件和 D 环境微分同胚，保留材料与外域连通性。对足够小的 \(\eta\)，法图的面积元与原面积元一致可比。没有统一曲率或统一解析领的要求。

**收敛。** 所有这些 \(E_j\) 的补零总场在 \(H^1_{\rm loc}(\mathbb R^3)\) 中强收敛到 D 的补零总场。在 D 的开外域中还于任一紧集逐阶光滑收敛。完整复远幅在整个观察球逐阶光滑收敛。三项收敛均可在每个紧正频带、所有实入射方向上一致，并连同频率与入射方向的每个固定阶导数一起成立。压力二范数界也可在上述每一参数紧集上一致取。等式 (2) 中被精确指定的三维向量只针对最初的 \((k_0,d_0)\)。\(\rho\) 允许依赖该实验、D 和 \(\eta\)。

**乙　另锁定有限表。** 若 D 为旋转体且轴平行 \(d_0\)，还可在第 j 步预先指定**任意有限表**的原外域点处空间射流及远幅的观察角射流，使 \(E_j\) 在该表上的复读数逐项等于 D。表可逐步增加或改变，仍只在指定单束上要求精确相等。此项除甲的六片外另用一条与它们分离的离轴开环带，环带内的法移可取两号且在 \(C^\infty\) 中趋零。乙不要求 \(D\subset E_j\)，也不要求 \(E_j\) 保持旋转对称。其余 (2) 及全部收敛仍成立。此项使用 [1327 单体调壁 §六](body-1327.md) 的有限维参数族，甲独立于该结果。

可见即便原件为球，允许小而固定的斜率界时，读数 (1) 也不能由对远场数据连续的规则恢复。取 \(v_j\) 为固定非零向量即可。这里是实际压力且其二范数有界，区别于 [1222](four-1222.md) 的共振放大。与 [1328](stability-1328.md) 的一致解析法图类不同，当次法图的高阶导数可以随 j 变大。本稿未断言法图在 \(C^1\) 中趋零时仍有这种现象。

## 二　一个显式周期图及其调和函数

先在一块真壁图上作构造。取光滑实函数 p，\(J=|\nabla_\Gamma p|>0\)，\(\theta=\nabla_\Gamma p/J\)。工作在相对紧的图内，J 有正下界且 p 是一个局部坐标。取紧支于图内的光滑实振幅 \(0\le a(s)\le a_*<1\)，s 表示真壁点。令
\[
 \begin{gathered}
       X=p(s)/\varepsilon,\qquad u-a(s)\sin u=X,\qquad
       h_\varepsilon(s)=\frac{\varepsilon a(s)}{J(s)}(1+\cos u),\\
       D_0=1-a\cos u,\qquad G=a\sin u,\qquad W=D_0^2+G^2 .
 \end{gathered}                                                     \tag{3}
\]
因 \(D_0\ge1-a_*\)，u 实且唯一，随 X 增加 \(2\pi\) 也增加 \(2\pi\)。图高非负，补零至整壁光滑。微分得
\[
                 \nabla_\Gamma h_\varepsilon
                            =-G\theta/D_0+O(\varepsilon).           \tag{4}
\]
所有小量估计对固定有限个互不相交的图求和仍成立。也允许振幅取自固定紧支、光滑拓扑中的紧族。

固定 a，取复平面上的
\[
       \Phi_a(w)=w+i a e^{iw},\qquad
       H_a(X,Y)=\Im\Phi_a^{-1}\big(X+i(Y-a)\big).
\]
上半平面中 \(\Phi_a-\operatorname{Id}\) 的导数模至多 \(a_*<1\)，闭上半平面凸，故 \(\Phi_a\) 单射且有双边 Lipschitz 界。边界为 \(X=u-a\sin u,\ Y-a=a\cos u\)。映射与恒等之差有界，故像为该图的整个上方，确实它在此连通区域内开闭且含高点。\(H_a\) 在图上为零，在上方调和。在边界处由逆矩阵得到
\[
                   (H_{a,X},H_{a,Y})=(G,D_0)/W .                  \tag{5}
\]
并且
\[
       H_a(X,Y)-Y=-a+R_a(X,Y),\qquad
       |\partial_{X,Y,a}^\gamma R_a|\le C_\gamma e^{-Y}.           \tag{6}
\]
此处 \(H_{a,X}\) 表示固定参数 a 的 X 导数。确实 \(w=\Phi_a^{-1}(X+i(Y-a))\) 的虚部与 Y 差有界，\(1-a e^{iw}\) 一致离零，逐次微分逆方程给出 w 的正阶导数界。对 \(-ia e^{iw}\) 微分则保留指数衰减。边界导数按局部逆延拓解释。\(a=0\) 时 \(H_0(X,Y)=Y\)。

以下 D 的外法管记为 \(x=s+r\nu(s)\)，\(r\ge0\)。\(g(s,r)=U(s+r\nu(s))/r\) 光滑延至 \(r=0\)，值为 q。取光滑截断 \(\chi(r)\) 在 0 附近为 1，支于该管内。在新流体 \(r>h_\varepsilon(s)\) 上令
\[
 U_\varepsilon^{\rm app}
     =U+\chi(r)\frac{\varepsilon g(s,r)}{J(s)}
                  \big[H_{a(s)}(X,Y)-Y\big],
               \qquad Y=J(s)r/\varepsilon .                       \tag{7}
\]
管和图外就用 U。新壁上的迹精确为零，因为 \(\chi=1,\ H_a=0\) 且 \(\varepsilon gY/J=U\)。在新壁附近 (7) 即为 \(\varepsilon g H_a/J\)。

令 \(L=\Delta+k^2\)。则
\[
    |LU_\varepsilon^{\rm app}|
           \le C\varepsilon+C(1+r/\varepsilon)^2 e^{-c r/\varepsilon},
    \qquad \|LU_\varepsilon^{\rm app}\|_{L^2}\le C\sqrt\varepsilon .
                                                                    \tag{8}
\]
第一项包含 (6) 中的 \(-a\) 所给的光滑修正。为验其余项，在法坐标中
\(\Delta=\partial_r^2+b(s,r)\partial_r+\Delta_{\Gamma_r}\)，平行面逆度量与原面之差为 \(O(r)\)，一阶系数有界。\(X\) 的切导是 \(dp/\varepsilon\)，无 r 导数。\(Y_r=J/\varepsilon\)，Y 的切导与切二阶导均为 \(O(r/\varepsilon)\)。只保留可能不带 r 的 \(\varepsilon^{-1}\) 级项，恰为
\[
      \chi g J\,\varepsilon^{-1}
                   (\partial_X^2+\partial_Y^2)R_a=0 .
\]
度量差项至多 \(Cr\varepsilon^{-1}e^{-Y}\)，带 Y 的切导、a 的导数、截断与振幅导数的其余项均满足 (8)。同理 (7) 的修正项在新流体内 \(H^1\) 范数为 \(O(\sqrt\varepsilon)\)。D 与新件之差的薄层内，旧场及其一阶导数有界，层体积 \(O(\varepsilon)\)。

## 三　统一外域估计和真实壁压

记新真场为 \(U_\varepsilon\)，则 \(V=U_\varepsilon-U_\varepsilon^{\rm app}\) 出射、真壁零迹，源为 (8) 的负值。对任意足够大的固定球 \(B_R\)，有
\[
            \|V\|_{H^1(B_R\setminus\bar E_\varepsilon)}
                            \le C_R\sqrt\varepsilon .               \tag{9}
\]
说明逆估计的统一性。球上取精确出射 DtN 算子 \(\Lambda_R(k)\)。将内部零迹函数补零，变分空间取 \(H^1(B_R)\) 中在新件上为零的闭子空间。变分型为
\[
     \int_{B_R}(\nabla V\cdot\nabla\bar\phi-k^2 V\bar\phi)
                        -\langle\Lambda_R(k)V,\phi\rangle .
\]
在每个紧正频带有统一 Gårding 界，加上 \(C\|V\|_2^2+C\|V\|_{L^2(\partial B_R)}^2\) 即控制 \(H^1\) 范数。事实上球谐的 DtN 本征值为 \(k(h_l^{(1)})'(kR)/h_l^{(1)}(kR)\)，高阶为 \(-(l+1)/R+O(1)\)，有限阶在正实轴无极点。此估计也在频带的小复邻域一致，且 DtN 在 \(H^{1/2}\to H^{-1/2}\) 算子范数中全纯。可由 [1328 §二](lock-1328.md) 的有限 Hankel 和看出，除以最高负幂项及外指数后，剩余多项式在复紧集一致趋于 \(e^{-iz}\)，Cauchy 估计同时给出导数收敛。因此高阶没有零点，余下有限阶共同缩小复邻域即可。

若实频带上逆范数无界，取归一试探列，范数为一，对偶残差趋零，沿子列频率趋于某个正值。弱极限在 D 内为零，由内支测试和外球附近的测试通过变分式，得原外域零迹齐次出射解。具体测试可取在 \(\bar D\) 附近恒零、允许在外球非零的光滑函数，此类在原零迹空间稠密，且逐个最终为新空间所允许。唯一性给极限为零。体内与外球迹的二范数紧性配合 Gårding 界即矛盾。实频各级可逆由出射唯一性及 Fredholm 理论得到。该论证只需新件从内外两侧在趋零厚度内夹逼原件，因而也适用于下文乙的变形。由算子范数连续及实轴上的统一逆界，用 Neumann 级数在频带共同复邻域仍有统一逆界。于是有 (9)。

内区任意固定外部紧集的导数收敛可对真实场之差用齐次内估计。远幅及角导数由固定外球 Green 公式得到，因管外 (7) 等于 U。结合第二节的薄层估计，得到补零强收敛。以上也适用于频率和入射角的所有固定阶导数。事实上在上述小复邻域及方向球面的局部复化上，旧场由同一球截断变分式和解析入射数据全纯给出，固定光滑领内的有限阶范数由边界椭圆估计控制。因而 (7)–(9) 可在复参数紧邻域上先估，再于实参数用 Cauchy 估计。补零区域不随这些实验参数变动。

以下只在实频率考虑压力。取固定光滑乘子向量场 b，在小管内为延出旧壁的法向，在固定球外缘为零。由 (4)，\(b\cdot\nu_\varepsilon\ge c_*>0\) 在新壁上一致成立。对
\[
     2\Re((b\cdot\nabla\bar V)\nabla V)
                 +b(k^2|V|^2-|\nabla V|^2)
\]
在截断外域求散度并积分。新壁上 V 零迹且流体外法向是 \(-\nu_\varepsilon\)，故边界项为 \(-\int(b\cdot\nu_\varepsilon)|\partial_{\nu_\varepsilon}V|^2\)。体项由
\(C(\|V\|_{H^1}^2+\|LV\|_2\|V\|_{H^1})\) 控制，常数只用乘子的固定一阶界及频带。每级真壁光滑，分部积分合法。由此
\[
       \|q_{E_\varepsilon}-\partial_{\nu_\varepsilon}
               U_\varepsilon^{\rm app}\|_{L^2(\partial E_\varepsilon)}
                                    \le C\sqrt\varepsilon .         \tag{10}
\]

由 (4)、(5)、(7)，在旧壁坐标有
\[
 \begin{split}
      \nu_\varepsilon&=(D_0\nu+G\theta)/\sqrt W+O(\varepsilon),\\
      dS_\varepsilon/dS&=\sqrt W/D_0+O(\varepsilon),\\
      \partial_{\nu_\varepsilon}U_\varepsilon^{\rm app}
                         &=q/\sqrt W+O(\varepsilon).                \tag{11}
 \end{split}
\]
确实 \(\varepsilon\nabla X=J\theta+O(\varepsilon)\)，
\(\varepsilon\nabla Y=J\nu+O(\varepsilon)\) 在新壁上成立，且 \(H_a=0\)，故 (7) 的梯度主项为 \(q(G\theta+D_0\nu)/W\)。这些主项有界，(10) 给出所称真实压力二范数界。

## 四　读数极限

以 \(\langle\cdot\rangle\) 表示 u 在一周期上的平均。对任意固定 \(t,c\)，令 \(Z=t+cx\)，由 (10)–(11) 得
\[
 C_{E_\varepsilon}(t,c)\ \longrightarrow\
       \int_\Gamma |q|^2
          \left\langle\frac{|D_0\nu\cdot Z+G\theta\cdot Z|}{W}
                                                       \right\rangle dS .
                                                                    \tag{12}
\]
图外按 \(a=0\) 取原被积式。具体地，先用二范数界和 Cauchy–Schwarz 将真实平方换成主项。误差趋零。再在 p 坐标中对 \(X=p/\varepsilon\) 取周期平均。连续周期被积函数可统一用有限个 Fourier 项逼近，各非零频由一维 Riemann–Lebesgue 引理消失。换元 \(dX=D_0\,du\) 给 (12) 所示权。这对 \(t,c\) 的紧集及振幅的紧族一致。作为核验，\(\langle D_0/W\rangle=1,\ \langle G/W\rangle=0\)，由 \(1/(1-a e^{iu})\) 的几何级数即得，所以去掉绝对值时的有向项不变。

对 F 直接在 (1) 末式平均，无需交换导数与极限。用 \(x_\varepsilon=x+O(\varepsilon)\) 及奇项平均为零，得到
\[
 \begin{split}
 F_{E_\varepsilon}-F_D &\longrightarrow \mathcal D(a),\\
 \mathcal D(a)
      &=\int_\Gamma |q|^2
          \big[(A(a)-1)(x\cdot\nu)\nu+B(a)(x\cdot\theta)\theta\big]\,dS,\\
 A(a)&=\langle D_0^2/W^{3/2}\rangle,\qquad
 B(a)=\langle G^2/W^{3/2}\rangle .                                  \tag{13}
 \end{split}
\]
由 \(D_0/W\) 的平均为 1 及 \(D_0/\sqrt W=(1+G^2/D_0^2)^{-1/2}\)，
\[
                 A(a)=1-a^2/4+O(a^3),\qquad
                 B(a)=a^2/2+O(a^3).                                \tag{14}
\]
这解释为何场在一阶能量中强收敛仍能留下固定的伸缩导数差。真壁的法向和压力模在同一小周期内一起变化。

## 五　用六个小片取得精确三维读数

固定三个正交单位方向 \(e_i\)。对每个 \(\pm e_i\) 选一处外支撑点。六点互异，因为壁光滑且法向唯一。在这些点 \(x\cdot\nu\) 有共同正下界，因为原点在 D 内。由真压力非零点稠密，在各点旁选六个非零压中心，法向可任意接近所指定方向。在每个中心选单位切向 \(\theta\) 垂直于该点位置 x，并以局部坐标 p 实现此中心方向的梯度。缩片后仍有 J 的正下界。每片选一个非零光滑紧支非负函数 \(\psi_i\)，令 \(a=\sqrt{\lambda_i}\psi_i\)，现在 i 编号六片，\(\lambda_i>0\)。由 (13)–(14)，
\[
 \mathcal D(a)=L\lambda+O(|\lambda|^{3/2}),\qquad
 L_i=\int_{\Gamma_i}|q|^2\psi_i^2
            \left[-\tfrac14(x\cdot\nu)\nu+
                           \tfrac12(x\cdot\theta)\theta\right]dS,   \tag{15}
\]
其中 \(L_i\) 是矩阵 L 的第 i 列。选择中心再缩片，使六列归一方向任意接近三对正负坐标轴。于是 L 满秩，存在 \(\lambda^0\) 各分量严格正且 \(L\lambda^0=0\)。例如先把各列归一，以六个全 1 系数作和，偏差任意小，用前三个接近正交基的列反解此偏差，再撤销归一化。

取实线性右逆 N，选 \(b>0\) 使 \(\lambda^0+Nz\) 对 \(|z|\le b\) 各分量均正。取固定小 \(\tau>0\)，置 \(\lambda=\tau(\lambda^0+Nz)\)。由 (4) 可使所有充分小周期的法图在 \(C^1\) 内满足给定阈值，且可预留一半余量。图高趋零，管内用法坐标沿 r 作截断平移即可给出环境微分同胚。由 (15) 及紧参数一致收敛，先取 \(\tau\) 小、再取 \(\varepsilon\) 小，使
\[
          \sup_{|z|\le b}|F_{E_{\varepsilon,z}}-F_D-\tau z|
                                                        <\tau b/2. \tag{16}
\]
每个固定 \(\varepsilon\) 的真实读数关于 z 连续，由光滑形变拉回和固定外球问题的可逆性即得。取 \(\rho=\tau b/4\)。对 \(|v|\le\rho\)，连续映射
\[
            z\longmapsto z-\tau^{-1}(F_{E_{\varepsilon,z}}-F_D-v)
\]
将闭 b 球送入自身。由 Brouwer 定理取得精确的 \(F_{E_{\varepsilon,z}}=F_D+v\)。对任意给定目标序列逐级取周期趋零，得甲。

## 六　有限表的同时校正

以下只在乙的原型上工作。六片可先选在离轴的六个小邻域，并避开另一非空开环带 P。确实前述非零压中心可任意靠近支撑点且不在轴上。它们只占有限条纬圈，取另一条纬圈的窄带后再相应缩小六片。在 P 内使用 [1327 §六](body-1327.md) 的有限表参数构造，目标取原件的真场。点射流按 Helmholtz 方程去掉冗余，观察角用局部球面坐标去重。第 j 级的原表记为 \(\mathcal R_j(D)\)，复值按实虚分开。

准确地，先不作 (3) 的周期图。由所引构造可取 P 内的光滑改图 \(b_{j,\zeta}\)，\(\zeta\) 在表的实维数所对应的单位闭球内，参数连续，基准件记为 \(D_{j,\zeta}\)。存在 \(\sigma_j>0\) 使
\[
 \sup_{|\zeta|\le1}
   |\mathcal R_j(D_{j,\zeta})-\mathcal R_j(D)-\sigma_j\zeta|
                                                   \le\sigma_j/4 . \tag{17}
\]
并能使 \(\sup_\zeta\|b_{j,\zeta}\|_{C^j}\to0\)，每一级在固定支撑内对各光滑阶是紧族。为见 (17)，1327 的参数球半径为 \(t^N\)，将参数写成 \(t^N\zeta\)。该处目标变化为 \(t^{N+1}\zeta+O(t^{N+2})\)，实施误差可通过多展开一阶控制为 \(o(t^{N+1})\)，取 \(\sigma_j=t^{N+1}\)。每级先使 N 和形变展开阶数足够大，再让该级 t 足够小。空表可省去此参数。点若靠近旧壁，只需每级分别保证法管变化小于表内各点到旧壁距离的固定小比例。

现在将六片图加到每个 \(D_{j,\zeta}\) 上。六片几何保持不变，(7) 以该成员的真场为旧场。在每个固定 j，第二至四节的估计对 \(\zeta,z\) 一致。相应的 (13) 只将六片的 q 换成 \(D_{j,\zeta}\) 的真压力。由基准法图的光滑收敛，这些压力在六片上一致趋于原压力，且 \(F_{D_{j,\zeta}}\to F_D\) 一致。可逐级把基准形变取足够小，再把周期取足够小，使 (16) 对新件 \(E_{j,\zeta,z}\) 成立，同时由第三节的点迹与角迹收敛，
\[
     \sup_{\zeta,z}
        |\mathcal R_j(E_{j,\zeta,z})-\mathcal R_j(D_{j,\zeta})|
                                                    <\sigma_j/4 .  \tag{18}
\]
每级的 \(\sigma_j\) 在选择周期以前已经固定，无需统一控制各级校正所需的周期与读数误差之比。额外要求在第 j 级控制前 j 阶实验导数和紧集穷竭上的误差趋零也可同时满足。基准形变的压力界在任一固定紧正频带上一致，由光滑收敛和第三节的固定球逆估计可得。叠加图上，(10) 的乘子可统一用原真壁延出的法向，故仍有第一节的压力界。

在两参数闭球的乘积上，用第五节的映射作 z 分量，另一分量取
\[
       \zeta\longmapsto\zeta-
                \sigma_j^{-1}(\mathcal R_j(E_{j,\zeta,z})
                                      -\mathcal R_j(D)).
\]
(16)–(18) 保证两分量都在各自闭球内。Brouwer 不动点同时给出 (2) 和整份表的精确值。两处变形支撑分离，法高与法向的小量条件及拓扑条件均保留。乙得证。

**限制。** 乙不含一般有限个非局部泛函，也没有锁定不同频率、不同入射下的精确数据。尤其光学定理在固定基准远幅处给出特殊的实线性泛函，其等值约束已可迫使完整远幅相同，不能由有限点表推广到任意线性表。这里即使将有限表逐步穷竭，也只是每步用不同真件达到所选读数。没有一对不同真件的完整复远幅精确相等。本稿排除连续恢复 (1) 及上述有限点表的充分性，未排除利用单次完整数据的不连续恢复。
