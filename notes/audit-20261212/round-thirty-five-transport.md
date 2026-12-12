# 第三十五轮　差异室的有限次法导输运与混合算子

[前轮实方向轨道](round-thirty-four-orbit.md) · [复指数三线论证](round-thirty-four-complex.md) · [完整双壁二次积分](round-thirty-four-tensor.md) · [复稳定线](round-thirty-four-stable.md)

## 1　结论及其在原问题中的位置

令 \(D_1,D_2\subset\mathbb R^3\) 为两个不同的非空有界连通光滑声软域，各自外域连通。设同一束 \(P=e^{ikd\cdot x}\)，\(k>0,\ d\in S^2\) 实，给出相同的完整复散射远场，总场 \(U_i\) 具有零 Dirichlet 迹和 Sommerfeld 出射修正。第 2 至 6 节还允许用满足 \(z\cdot z=1\) 的复方向 \(z\) 代替 \(d\)，点积取复双线性。第 7、8 节只讨论真实验。

令 \(G\) 为无界公共外域，\(D\) 为任选一侧，\(U\) 为对应总场，取
\[
       L\text{ 为 }\operatorname{int}(\mathbb R^3\setminus G)
                           \setminus\bar D\text{ 的任一非空连通分量}.
\]
记 \(E\) 为 \(L\) 上 \(k^2\) 的完整 Dirichlet 复本征空间，约定零迹为 \(H^1_0(L)\)，\(m=\dim E\)。不预设嵌套、横交或室边界正则。取由下式唯一确定的**实对称矩阵场** \(K\) 及算子 \(H\)，
\[
 \begin{split}
 n\cdot K(x)n&=(x\times n)\cdot A(x\times n)+2(x\times n)\cdot Cn+n\cdot Bn,\\
 H&=\operatorname{div}(K\nabla),\qquad
 A=A^\mathsf T,\ B=B^\mathsf T,\quad C\text{ 任意，三者为常实矩阵}.
 \end{split}                                                     \tag{1}
\]
对称性不能省去，随位置变化的反对称部分会在 \(H\) 中增加一阶项。以下须有两种额外输入之一。

* \(HE\subseteq E\)，只在室内微分。若为光滑夹层，可以逐个检验任一组基的两壁法导输运。带棱角的室需另查模态正则性。
* 对实际总场，\(H^jU\) 在 \(\partial L\) 上为零，\(1\le j\le\lfloor m/2\rfloor\)。在稠密相对开光滑片上只需验证相应次数的输运。这个版本不要求一般模态光滑到棱角。

增量在于，当两壁都不满足 \(K\nu\parallel\nu\) 时，仍可直接检验室面几何。先由任意重数的一个室得到开面上的几何恒等式。若一项二阶几何条件不成立，则整个实际总场必是 \(H\) 的本征场，另两项三、四阶几何条件须在两张完整壁上成立。若 \(A=0\)，不需要附加二阶条件就得到这项全壁结论。

**范围。** 一般两个固定光滑域未必具有满足这些输入的非标量 \(K\)。光滑双壁的保法线判据要求比输运更强，不能把[前轮完整双壁分类](round-thirty-four-tensor.md)直接套到只有输运的情形。下文给出实对称重根混合块的分类，也列出三单谱及非对称块的例外。没有把原题改为假定存在额外算子的命题。

## 2　只用一个室中一半次数的迭代

Rellich 引理和唯一延拓给两总场在 \(G\) 上相等。\(U\) 在本壁上为零，\(\partial L\) 上不在本壁的点位于本体外域且在 \(\partial G\) 上，必为另一壁的点。从 \(G\) 取极限得零值。内域方向的线性距离界与薄带截断给 \(U|_L\in H^1_0(L)\)，且它非零。刚体生成元的二次组合 \(H\) 与 Laplace 算子交换，每个 \(H^jU\) 光滑至自己的物理壁，可作为函数局部光滑延拓。若给定其连续零边值，同样的距离截断给 \(H^jU|_L\in E\)。反过来若已知 \(E\) 不变，只需弱零迹，不能额外断言任意不规则边界点的值。

令 \(N=\lfloor m/2\rfloor\)。任意有限组 \(H^j U\) 张成的复空间和自身共轭只交于零。若有
\[
                  p(H)U+\widetilde p(H)\bar U=0
\]
在室中成立，延拓到整个 \(D\) 的外域。选 \(n\cdot\Re z\ne0\) 的射线，若 \(\Im z\ne0\) 另取 \(n\cdot\Im z<0\)。刚体微分保持修正项在无穷远的 \(O(1/r)\) 阶。除掉公共增长因子，以最高次数逐次比较两个相反频率的多项式振荡，用径向均方平均分开。两份入射项在开锥上各自消失。余下的纯出射与纯入射项相消，只能各自为零。故 \(m\ge2\)，并且 \(U,\ldots,H^N U\) 至多张成 \(N\) 维。

第一次线性相关使 \(U\) 的循环空间 \(\mathcal C\subseteq E\) 在 \(H\) 下不变。在任何这样的有限维不变空间内，因算子为实对称散度形式，利用 \(H^1_0\) 稠密逼近作分部积分，可得限制自动 Hermitian。循环空间上的每个本征值均为单重，因为每个谱投影只由 \(U\) 的一个投影生成。

\(\mathcal C\) 上特征多项式 \(g\) 给 \(g(H)U=0\)，同样的延拓和无穷远比较给 \(g(H)P=0\)。[实方向次数论证](../../experiments/danus/signed-runs/round34-orbit/fc4bd0ac0c49e444.md)和[复方向三线论证](../../experiments/danus/signed-runs/round34-complex/01d2089cc7274af6.md)都在进入支撑点证明之前给出
\[
                            HP=\lambda P,\qquad
                   g(\lambda)=0,\quad \lambda\in\mathbb R .        \tag{2}
\]
复方向的三条线缺一不可。前驱中的第三条线用于消除两个整数，不能从前两条单独断言升一次项消失。

在 \(\mathcal C\) 上取各本征值 \(\theta\) 的实 Lagrange 投影多项式 \(p_\theta\)，令 \(u_\theta=p_\theta(H)U\)。每个非零投影都延拓至本体外域，满足 \(H u_\theta=\theta u_\theta\) 和 Helmholtz 方程。它在室的光滑面上有零迹。\(u_\lambda\) 有原入射，其他项为纯出射场。它们在完整 \(E\) 中各自与共轭张成至少二维，不能把循环空间中的单重与完整空间中的单重混为一谈。

若 \(HE\subseteq E\) 且 \(H|_E\) 至多有一个重本征值，例如 \(m\le3\)，则只有 \(\lambda\) 投影，故
\[
                            HU_i=\lambda U_i,\qquad i=1,2 .        \tag{3}
\]
由一体的全外域等式，通过 \(G\) 与延拓转到另一体。以下情形也给出 (3)。

* 严格嵌套且 \(L\) 为整个连通夹层。此时 \((H-\lambda)U\) 在内体外域出射且在完整内壁上为零。
* 两壁交点均横交或两壁不相交，且同一 \(H\) 保持双侧所有室的本征空间。对任一壁上不在另一壁的点，若隐藏在 \(\operatorname{int}(\mathbb R^3\setminus G)\) 内，从本侧室给 \((H-\lambda)U_i\) 零迹。若公开，从另一侧室得到另一体相应场的零迹，再通过 \(G\) 取极限。横交线由连续性覆盖，最后用外域唯一性。这里须给完整的两侧室条件。

## 3　法导输运和第二个壁上方程

在任一相对开光滑室面上取单位法向 \(\nu\)。令
\[
 \begin{gathered}
 S=D\nu,\qquad h=\operatorname{tr} S,\quad
 a=\nu\cdot K\nu,\quad W=(K\nu)_{\tan},\quad B_0=K_{\tan}-a\mathrm{Id},\\
 Q=\nu\times W,\qquad D_0=B_0 Q,\qquad
 \Delta_0=Q\cdot D_0 .
 \end{gathered}                                                     \tag{4}
\]
\(K_{\tan}\) 表示切平面压缩。除 \(H\) 和 Helmholtz 方程外，本节微分均为曲面微分。令 \(u=u_\theta\) 或在 (3) 下取完整壁上的 \(U_i\) 和 \(\theta=\lambda\)，令 \(q=\partial_\nu u\)。则
\[
 \begin{split}
 Tq&=0,\qquad T=2W\cdot\nabla+\operatorname{div} W,\\
 L_0 q&=\theta q,\qquad
 L_0=\operatorname{div}(B_0\nabla)+(hW-\tfrac12\nabla a)\cdot\nabla
                     -\tfrac12\Delta a-W(h)-k^2a .
 \end{split}                                                       \tag{5}
\]

取法向坐标 \(x=y+\rho\nu(y)\)，点记号为固定曲面坐标对 \(\rho\) 求导，切向向量写成坐标分量，平行面的体积密度对数导数为 \(h\)。由 (1)，\(n\cdot K(x+t n)n\) 与 \(t\) 无关，因此
\[
                         \dot a=0,\qquad \dot W=-\tfrac12\nabla a.
\]
第二式需计入切基变化，\(\dot W=((\partial_\nu K)\nu)_{\tan}-SW\)。极化得 \(2v\cdot(\partial_\nu K)\nu=-\nu\cdot(\partial_vK)\nu\)，且 \(v(a)=\nu\cdot(\partial_vK)\nu+2W\cdot Sv\)，故两项合并如上。

在各平行面，展开散度并用 Helmholtz 方程消去法向二阶导，得到
\[
            Hu=T\dot u+\operatorname{div}(B_0\nabla u)
                      +(\tfrac12\nabla a+hW)\cdot\nabla u-k^2 a u .
\]
在壁上只剩 \(Tq\)。这也是第 1 节第二种输入的实际检验方法，对 \(j=0,\ldots,N-1\) 要求 \(T(\partial_\nu H^jU)=0\)，由连续性归纳得下一阶完整零迹。若是一般模式的逐列检验，须保证所取基光滑延伸到室闭包、在全边界零值，才可用此方法处理棱角。对光滑夹层这由椭圆正则性满足。

再对显示式求法向导数，用 \(\ddot u=-h q\)、\(T(-h q)=-2W(h)q\) 以及
\(\dot{\operatorname{div}W}=-\tfrac12\Delta a+W(h)\)。纯切向项的系数导数乘在零迹的切导数上而消失，得 (5)。

## 4　几何闭合与第四阶障碍

切向流 \(j=\Im(\bar q\nabla q)\) 不在任何开片上恒零。若某片 \(q\) 为零，由 Cauchy 唯一性得矛盾。若 \(q\ne0\) 的更小片上 \(j=0\)，相位恒定，\(u\) 的一个非零实投影有零 Cauchy 数据，与第 2 节场与共轭的独立性矛盾。此处也适用于纯出射投影。

在 \(W\ne0\) 处由 (5) 有 \(W\cdot j=0\)，故 \(j=bQ\) 对某个实函数 \(b\) 成立。将 \(j\) 视为一形式 \(\Im(\bar q\,dq)\)，由 \(W(q)=-q\operatorname{div} W/2\)，它沿 \(W\) 的 Lie 导数为 \(-(\operatorname{div}W)j^\flat\)。而 \(Q^\flat\) 是面积形式沿 \(W\) 的内积，Lie 导数为 \((\operatorname{div}W)Q^\flat\)。再将 (5) 第二式乘 \(\bar q\) 取虚部，得到
\[
   W(b)=-2(\operatorname{div}W)b,\qquad
   D_0(b)=(\tfrac12\nabla a\cdot Q-\operatorname{div}D_0)b .
\]
当 \(\Delta_0\ne0\) 时 \(W,D_0\) 独立。定义实一形式
\[
          \omega(W)=-2\operatorname{div} W,\qquad
          \omega(D_0)=\tfrac12\nabla a\cdot Q-\operatorname{div}D_0 .
\]
则 \(db=b\omega\)，故 \(b\) 在每个这样的连通分量处处非零，否则沿路径恒零。于是
\[
                   \omega=d\log|b|,\qquad d\omega=0,\qquad
                         \oint_\gamma\omega=0
\]
对其中所有闭路成立。若开片上 \(W\ne0,\ D_0=rW\)，则由 \(b\ne0\) 的稠密性得到
\[
              \tfrac12\nabla a\cdot Q-\operatorname{div}D_0
                                  +2r\operatorname{div}W=0 .
\]

取局部流坐标 \(W=\partial_s\)，另一坐标 \(t\) 沿流恒定，取任一正函数 \(\sigma\) 满足 \(T\sigma=0\)。写 \(q=\sigma g(t)\)，令
\[
        \sigma^{-1}L_0(\sigma g)=A_0g''+B_1g'+C_0g,\qquad
                       A_0=\nabla t\cdot B_0\nabla t .
\]
若 \(\Delta_0\ne0\)，两实分量 Wronskian 非零，故它们唯一确定归一化二阶方程的两个实系数，得到
\[
                  W(B_1/A_0)=0,\qquad W((C_0-\theta)/A_0)=0 .
\]
若 \(W\ne0\) 且 \(\Delta_0\) 在开片恒零，则 \(B_1=0,\ C_0=\theta\)，先在 \(j\ne0\) 的稠密集成立，再连续延拓。

这些是对壁本身的实质限制。以点的切平面为图坐标，保留较低各阶，改变第三阶图项 \(-(Q\cdot y)^3/6\)。这里的 \(Q\) 固定为基点值。由于 \(S=D\nu\)，有 \(\delta\nabla_vS=(Q\cdot v)Q\otimes Q\)。在
\(\nabla_vW=((\partial_vK)\nu)_{\tan}+B_0 Sv\)
中取迹，得 \(\delta D_0(\operatorname{div}W)=\Delta_0^2\)。\(\omega(D_0)\) 只依赖二阶壁信息，其 \(W\) 导数变化为零，因为 \(W\cdot Q=0\)。Lie 括号项也不变，因而
\[
                         \delta d\omega(W,D_0)=2\Delta_0^2 .
\]
另取第四阶图改动 \(-(Q\cdot y)^4/24\)，保留至三阶。固定初始横截曲线及其上 \(\sigma,t\) 的值，两者的二阶导数仍相同。\(A_0,W(A_0),C_0\) 不变，\(L_0\) 的各系数和它们的 \(W\) 导数也不变，因其中最高阶变化必有一项 \(Q\cdot W\)。计算 \(W(C_0)\) 唯一可能变动的是 \(B_0\) 与 \(\sigma\) 的坐标 Hessian 的 \(W\) 导数配对，再除以 \(\sigma\)。将 \(W\) 移过二阶导数只产生至二阶的 \(W,\sigma\) 项，均不变。用 \(W(\sigma)=-\sigma\operatorname{div}W/2\)，有
\[
    \delta\nabla^2(\operatorname{div}W)=\Delta_0 Q\otimes Q,\qquad
    \delta\big[W(C_0)-(C_0-\theta)W(A_0)/A_0\big]=-\tfrac12\Delta_0^2 .
\]
以上核查仅说明条件并非任意光滑图自动具备，没有假设形变后还保持共振或匹配。

## 5　一点二阶检验何时足以把方程推到两张整壁

第 3、4 节可直接用于每个投影在室开面上的法导。若有非零 \(\theta\ne\lambda\) 投影，两种特征值须使用同一流坐标和同一 \(\sigma\)。将 \(W((C_0-\theta)/A_0)=0\) 与 \(\lambda\) 的相应式相减，得 \(W(A_0)=0\)。且不可能在 \(W\ne0\) 的开片有 \(\Delta_0\) 恒零，否则同一个 \(C_0\) 要等于两个不同实数。

写定向面积形式为 \(\rho\,ds\wedge dt\)，则 \(Q^\flat=\rho\,dt\)，\(A_0=\Delta_0/\rho^2\)，而 \(W(\log\rho)=\operatorname{div} W\)。故只要另有非零投影，就在每张光滑面上都有
\[
                 W(\Delta_0)-2\Delta_0\operatorname{div} W=0 .      \tag{6}
\]
先在 \(\Delta_0\ne0\) 上成立，再用连续性，\(W=0\) 点直接成立。若一点违背 (6)，或一开片满足 \(W\ne0,\ \Delta_0\equiv0\)，则只剩 \(\lambda\) 投影，故 (3) 成立。将基点图改动 \(-(Q\cdot y)^2/2\) 使 \(\delta S=Q\otimes Q\)，\(W(\Delta_0)\) 不变而 \(\operatorname{div} W\) 增加 \(\Delta_0\)，故 (6) 左侧改变量为 \(-2\Delta_0^2\)。

注意，**(6) 失败本身不排除匹配**。它排除附加出射投影，只有再以其他壁点违背 (5) 的几何后果等条件，才真正排除所给匹配。

## 6　任意重数下的混合项，角流排除第二个出射投影

本节设 \(A=0\)，允许 \(C\) 非对称。第 1 节两种额外输入取其一即可。球面向量场记为
\[
                           Z(\omega)=(C\omega)\times\omega .
\]
对任意实光滑乘法势 \(V\)，一阶角算子
\[
                 ik(2Z\cdot\nabla_{S^2}+\operatorname{div}_{S^2}Z)+V
\]
不可能有两个不同的实特征值各自带非零实解析特征函数，函数值允许为复数。

若 \(Z=0\)，直接用两个非零开集的交。否则假定 \(f,g\) 分别有实特征值 \(\lambda\ne\theta\)。乘以各自共轭取虚部，并在非零处相除，得
\[
               \operatorname{div}(|f|^2 Z)=0,\qquad
               Z(g/f)=\frac{\theta-\lambda}{2ik}\frac gf .
\]
球面单连通，面积形式与 \(|f|^2 Z\) 收缩给出的闭一形式为某个 \(d\psi\)。取 \(f,g,Z\) 均不为零的一小片，\(d\psi\ne0\)，故其函数值包含一个区间。按 Sard 定理选取全局正则值。经该片的对应连通等值线是光滑紧圆周，沿其 \(Z\) 无零，\(f,g\) 由一阶方程也不会中途消失。用 \(\nabla\psi/|\nabla\psi|^2\) 的流得到相邻圆周构成的环带。\(Z\) 的周期沿这族圆周连续变化，因为它是速度倒数的弧长积分。相位商方程又要求周期为 \(4\pi k/|\theta-\lambda|\) 的正整数倍。因此在开环带上有共同正周期 \(T\)。时间 \(T\) 的流映射实解析，在整个球面必为恒等。

这与非零 \(Z\) 不相容。令 \(n\) 为实特征值 \(b\) 的实单位特征向量。此点是固定点，切向线性化 \(J_0\) 为 \(C-b\mathrm{Id}\) 的切面压缩再右叉乘 \(n\)。压缩的两个特征值由分块三角形可知是其余两个谱差。

* 若 \(C\) 有一对非实根，该压缩不对称，乘四分之一转动后的迹不为零，故 \(e^{TJ_0}\ne\mathrm{Id}\)。
* 若 \(C\) 全实，按重数取中间特征值，\(\det J_0\le0\)。此时 \(e^{TJ_0}=\mathrm{Id}\) 只能有 \(J_0=0\)，包括幂零情形。在整段周期上平均流拉回的圆球度量，得到每个流时刻都保持的正定光滑度量。各时刻都固定 \(n\)，微分为恒等。由测地线唯一性，流在该点附近恒等，进而全局恒等，矛盾。

将此作用于第 2 节的投影。纯出射投影非零，故远场非零。即使 \(u_\lambda\) 的出射部分也不能消失，否则 \(P\in H^1_0(L)\)，乘以在该有界集上光滑有界且导数有界的 \(P^{-1}\) 会给 \(1\in H^1_0(L)\)，违反 Poincaré 不等式。对出射部分取远场，平移导数对应 \(ik\omega_j\)，旋转导数对应球面的同一旋转场。故所有远场服从上面同一角算子的本征方程，其中 \(V=-k^2\omega\cdot B\omega\)。没有其他本征值可用，所以 (3) 在**任意重数下**成立。

## 7　单壁镜面对称的严格范围

只取一个实际光滑声软体和一个实入射方向 \(d\)。设 \(M x=x-2(d\cdot x)d\)，\(\Pi=\{d\cdot x=a\}\)。若对散射修正 \(s\) 的远场 \(f\) 在任一非空开观测片上有
\[
               f(\omega)=\epsilon e^{-2ika\,d\cdot\omega}f(M\omega),
                       \quad \epsilon\in\{-1,1\},
\]
则只能是偶对称 \(\epsilon=1\)，且平面必须穿过实体内部。在 \(\Pi\) 中去掉闭实体，取无界连通分量，其相对边界是非空有限条光滑闭横交线。每一条上
\[
               \alpha=\arccos|\nu\cdot d|\in(0,\pi/2)
\]
为常数，且对某个正整数 \(m'\) 有 \(2m'\alpha\) 为 \(\pi\) 的奇数倍。

由远场解析性和变换 \(x\mapsto Mx+2ad\) 的径向相位，Rellich 与延拓给原体和镜像体的无界公共外域内 \(s(x)=\epsilon s(Mx+2ad)\)。平移原点并归一入射相位，使 \(\Pi\) 为 \(x_3=0\)，入射为 \(e^{ikx_3}\)。若闭实体不碰平面，由连通性整个实体严格位于一侧。另一侧全自由，沿平面有完整自由带，按给定奇偶性反射出全空间正则出射解，只能为零，与实际壁值矛盾。

若平面碰到闭实体，取上述平面无界分量的任一相对边界点 \(p\)。分量中的每一点都能沿平面逃逸，周围有整个小球在无界公共外域。若修正为奇，沿分量趋向 \(p\) 会得 \(s(p)=0\)，矛盾。偶对称时，在分量上 \(\partial_3s=0\)，故
\[
                    q(p)\nu_3(p)=\partial_3U(p)=ik .
\]
这说明 \(\nu_3\ne0\)。**首稿误把它推成法向竖直。** 局部 Helmholtz 对照 \(e^{ikx_3}-e^{ikx_1}\) 在倾斜平面 \(x_3=x_1\) 上为零，修正关于 \(x_3\) 偶，恰好反驳这一局部推理。该修正不是出射波，不能充当原题反例。

令 \(w=\Re U\)。在上述自由平面分量上 \(\partial_3 w=0\)，故它在 \(p\) 的全部水平导数也为零。取 \(w\) 在 \(p\) 首项非零齐次 Taylor 多项式 \(H_0\)，有限阶理由见下。它调和，在实际壁切面上零值，在水平面上法导为零。由平面 Cauchy 数据的调和多项式递推，\(H_0\) 在第一个平面反射下奇，在第二个平面反射下偶，因此两面不能重合。这就给出横交。两次反射的乘积是绕交线转 \(2\alpha\) 或 \(-2\alpha\)，使 \(H_0\) 变号。取一条限制不恒零的圆周，非零 Fourier 阶必须得到乘子 \(-1\)，即上述量化条件。

由横交，局部平面截痕是一条分隔内外的光滑弧，外侧局部连通并遇到无界分量，故小弧全属于该相对边界。相对边界为紧致光滑一维无边流形，只有有限条闭线。角度连续而容许值至多可数，所以在每条曲线上恒定。

### 有限阶的自足核查

四维调和提升 \(e^{kt}w(x)\) 在光滑乘积壁上为零。用基点正交的法向坐标压平，再奇延拓函数 \(v\)。矩阵 \(A_0\) 取度量逆乘体积密度，因法切交叉块为零，可将其余两块偶延拓。由法向通量匹配，\(\operatorname{div}(A_0\nabla v)=0\) 弱成立，且 \(A_0\) 实对称、一致椭圆、Lipschitz，在原点为单位阵。\(v\) 为 \(C^1\) 且两侧分别光滑至壁。若原场在壁点全平坦，则 \(v\) 各阶超代数衰减。

写 \(n=x/r,\ \mu=n\cdot A_0n,\ Z=A_0x/\mu,\ F=n\cdot A_0\nabla v\)，维数 \(N=4\)，
\[
         H_r=\int_{\partial B_r}\mu v^2,\qquad
         D_r=\int_{B_r}\nabla v\cdot A_0\nabla v
             =\int_{\partial B_r}v F .
\]
二者为正，否则小球上为常数零，与远处实入射振荡和延拓矛盾。有 \(\mu=1+O(r)\)、\(\nabla\mu=O(1)\)、\(Z=x+O(r^2)\)、\(DZ=\mathrm{Id}+O(r)\)、\(Z\cdot n=r\)。于是几乎处处
\[
 \begin{split}
 H_r'&=(N-1)H_r/r+2D_r+O(H_r),\\
 D_r'&=(N-2)D_r/r+2\int_{\partial B_r}F^2/\mu+O(D_r).
 \end{split}
\]
第一式将 \(\mu\partial_r v\) 换成 \(F-(A_0 n-\mu n)\cdot\nabla v\) 并在球面作切向分部积分，切向量为 \(O(r)\) 且散度有界。第二式对
\(Z(\nabla v\cdot A_0\nabla v)-2(Z\cdot\nabla v)A_0\nabla v\)
取散度积分，二阶导数抵消，体项为 \((N-2)\nabla v\cdot A_0\nabla v+O(r)|\nabla v|^2\)，边界项为 \(r\nabla v\cdot A_0\nabla v-2rF^2/\mu\)。可沿压平的界面分开积分再相加。Cauchy 不等式给 \(D_r^2\le H_r\int F^2/\mu\)，所以正频率函数 \(rD_r/H_r\) 的对数导数有常数下界。趋近零时该频率有上界，进而 \(H'_r/H_r\le C/r\)，给出 \(H_r\) 的正幂次下界，矛盾。

## 8　实入射下混合块的分类及例外

继续设 \(A=0\)，并固定 \(d\in S^2\) 为真实入射。在第 6 节的条件下，(2)、(3) 给
\[
 Cd\parallel d,\qquad C|_{d^\perp}\ \text{的双线性型对称},\qquad
 ik(2Z\cdot\nabla f+(\operatorname{div} Z)f)
                         =(\lambda+k^2\omega\cdot B\omega)f .       \tag{7}
\]
前两项来自入射的线性项和本征值的虚部，其中 \(\lambda=-k^2d\cdot Bd\)。从 \(C\) 减去恒等阵的倍数不改变 \(K\)。平移原点至 \(h\) 在 \(\omega\cdot B\omega\) 上添加 \(2(h\times\omega)\cdot C\omega=-2h\cdot Z\)。远场和入射相位需同步换坐标。

### 8.1　对称 \(C\) 有重根

若 \(C\) 为标量，(7) 在非零开片立即给 \(B\) 标量。否则可令 \(C=c\,n\otimes n,\ c\ne0\)，平移消掉 \(B\) 相对 \(n\) 和 \(n^\perp\) 的两个混合项。写 \(s=n\cdot\omega\)，\(\varphi\) 为方位角，则
\[
             2ikcs\,\partial_\varphi f=(\lambda+k^2\omega\cdot B\omega)f .
\]
在赤道附近因子分出最低公共 \(s\) 幂。非零解析远场保证该阶有限，首项在某开弧非零。比较首阶，得乘法势在赤道恒零。故 \(B=\beta\mathrm{Id}+\eta n\otimes n,\ \lambda=-k^2\beta\)。每个方位阶 \(j\) 满足
\[
                 (-2kcjs-\eta k^2s^2)f_j(s)=0 .
\]
因此 \(\eta=0\) 且只有零阶。用[第四轮有限方位谱定理](../../experiments/danus/signed-runs/round4-cylindrical/63bb1c478263b96b.md)得 \(d\parallel n\) 并且两体都绕这条轴旋转不变。这一步不能只由第 7 节的偶对称必要条件推出。

还原原点，唯一容许的非标量形式为
\[
         K=\beta\mathrm{Id}+c(V\otimes d+d\otimes V),\qquad
                  V=d\times(x-h).
\]
这是实际可见的输运结构。若两体绕同一轴且入射沿轴，则 \(R_d U=0\)，混合导数 \(R_d\partial_d U=0\)。\(K\nu\) 的切向部分可正是非零的 \(c(d\cdot\nu)V\)，同时法导在旋转方向恒定。此处仅说明单壁方程和输运允许这种结构，未构造两体匹配。

### 8.2　对称 \(C\) 有三个单根

取正定向本征标架 \(c_1<c_2<c_3\)，平移原点到唯一能消掉 \(B\) 三个非对角元的位置。各交项对应一个非零本征值差。此时 \(\operatorname{div}Z=0\)。令 \(\omega=(x,y,z)\)，在中间轴正极 \(y=\sqrt{1-x^2-z^2}\) 附近，记 \(a_0=c_3-c_2,\ b_0=c_2-c_1\)，
\[
 \begin{split}
 x&=\sqrt{a_0}(r+s),\qquad z=\sqrt{b_0}(s-r),\\
 Z\cdot\nabla&=y(-a_0 z\partial_x-b_0 x\partial_z)
                 =y\sqrt{a_0 b_0}(r\partial_r-s\partial_s).
 \end{split}
\]
将 (7) 写成
\[
      (r\partial_r-s\partial_s)f
         = i(g_0+g_1 x^2+g_3 z^2)f/y
\]
其中 \(g_j\) 实。首项比较左侧的实整数特征值与右侧的纯虚倍数，故 \(g_0=0\)，且首项为 \((rs)^N\) 的非零常数倍。逐阶比较得完整形式级数被 \((rs)^N\) 整除，因为右边同次项来自更低阶，左侧自由的对角系数也已被整除。除去这项并取剩余单位级数的形式对数，得 \((g_1x^2+g_3z^2)/y\) 的全部对角系数必须为零。

先比较 \(rs\) 得 \(g_1 a_0=g_3 b_0=h_0\)，此时分子为 \(2h_0(r^2+s^2)\)。再比较 \(r^2s^2\)，从 \(1/y\) 的二次项得到 \(2h_0(a_0+b_0)=0\)。所以 \(B\) 为标量，且 \(Z\cdot\nabla f=0\)。

在任一坐标轴正极附近，用另外两坐标 \(u,v\) 参数化。除以非零的轴坐标后，角流化为 \(\alpha v\partial_u+\beta u\partial_v,\ \alpha\beta\ne0\)。其齐次多项式不变量只能是 \(\beta u^2-\alpha v^2\) 的幂的常数倍，这可从两个相反的非零复特征值看出。故 \(f\) 的解析展开对两个变量各自为偶。三根轴轮流使用并由解析性延拓，得 \(f\) 对三个本征坐标反射都为偶。

由于 \(d\) 必为本征方向，**垂直于 \(d\) 且经过上述唯一原点的平面必须穿过两个实体内部**。对每个实体，所有第 7 节所述的公开平面交线必须满足常角量化条件。若一体单侧，或一条公开截线的角度变化，即可排除。本分支尚未全排除。

### 8.2 补注　非 \(45^\circ\) 截线与首项升阶

本段是书面推论和局部反驳，未单独送审。在第 8.2 节归一化后以 \(d=e_3\)，从 \(C\) 减去标量阵并写成 \(\operatorname{diag}(b,a,0)\)，\(a,b,0\) 两两不同。此时 \(B\) 为标量阵。在截面 \(x_3=0\) 上，\(K\) 的非标量部分为
\[
        G\otimes d+d\otimes G,\qquad G=(a x_2,-b x_1,0).
\]
这里只在补注中用 \(G\) 表示平面向量场。沿公开截线 \(q=ik/\nu_3\) 为纯虚数，故 \(W\) 必与截线相切。否则从一小段截线沿 \(W\) 的流扫过一个开壁片，由 \(T(\Re q)=0\) 得 \(\Re q\) 在该片恒零。实总场已有零值迹，Cauchy 唯一性与无穷远入射余弦矛盾。

必要时局部换法向，写 \(\nu=\sin\alpha\,n+\cos\alpha\,d\)，\(n\) 为截线的平面单位法向。沿壁面内垂直截线的单位方向 \(\cos\alpha\,n-\sin\alpha\,d\)，\(W\) 的分量为 \(\cos(2\alpha)G\cdot n\)。故若 \(\alpha\ne\pi/4\)，\(G\) 必处处切于这条闭线。于是 \(b x_1^2+a x_2^2\) 沿线为常数。在 \(G=0\) 的原点该二次型的梯度也为零。异号时没有包含光滑嵌入闭线的等值集。故 \(ab>0\)，截线是以归一原点为中心的椭圆。特别地，若 \(d\) 属于中间特征值，则每条公开截线的角度只能是 \(\pi/4\)。

**为何在 \(45^\circ\) 处不能直接假定横向最低阶固定。** 取局部直角坐标 \((r,s,z)\)、入射 \(e^{ikz}\)、壁面 \(z=r\)。有精确局部 Helmholtz 对照
\[
 U=s(\cos kr-\cos kz)+i(\sin kz-\sin kr) .
\]
它有零壁值，修正 \(U-e^{ikz}\) 在 \(z\) 上偶。取法向 \((-1,0,1)/\sqrt2\)，法导为
\[
 q=\sqrt2 k(s\sin kr+i\cos kr),\qquad
 F=\Re q/\Im q=s\tan kr .
\]
在原点附近的壁坐标 \((r,s)\) 中取
\[
       W=(\cos kr)^{-2}(F_r\partial_s-F_s\partial_r).
\]
面积密度为常数，直接有 \(W(F)=0,\ \operatorname{div}((\Im q)^2 W)=0\)，所以两列法导都满足 \(Tq=0\)。沿 \(r=0\) 却有 \(W=ks\partial_s\)，而 \(\partial_r\Re q=\sqrt2 k^2 s\)。切向速度和横向首系数在同一点同时为零，实法导的全 Taylor 消失阶从一升到二。这只反驳由角度与一阶输运直接推出速度没有孤零的推理。这个 \(W\) 没有被证明来自 (1)，局部修正不满足出射条件，也没有构造有界实体。

### 8.3　非对称 \(C\) 的奇数比例外

由 (7)，取 \(e_3=d\)，减去 \(d\) 对应的实特征值倍恒等阵，水平旋转对角化压缩，可令
\[
 C=\begin{pmatrix} b&0&0\\0&a&0\\u&v&0\end{pmatrix},\qquad
                         \operatorname{div} Z=-u\omega_2+v\omega_1 .
\]
在单重严格极端实特征值对应的单位特征向量处，角流线性化 \(J_0\) 的行列式为正，故迹必须为零。否则 \(\operatorname{div}(|f|^2Z)=0\) 的首项 \(P_0\) 满足
\[
           P_0(e^{tJ_0}\xi)=e^{-t\operatorname{tr}J_0}P_0(\xi),
\]
沿收缩方向不可能有界。故 \(a,b\) 异号时，分别使用 \((1,0,u/b)\)、\((0,1,v/a)\) 的方向得 \(v=u=0\)。若 \(b>a\ge0\)，同理给 \(v=0\)。可交换坐标和整体变号覆盖反序情形。

若 \(b=a\)，转动令 \(v=0\)，则 \(Z=(u\omega_1-b\omega_3)(e_3\times\omega)\)。若 \(b>a=0,\ v=0\)，则 \(Z=\omega_1((b,0,u)\times\omega)\)。在各自的转动圆上，前面的因子乘 \(|f|^2\) 必为常数。\(u\ne0\) 时，靠近对应赤道的整带圆周上因子都变号，迫 \(f\) 在开片上为零，矛盾。

剩余的唯一非对称可能为
\[
                     b>a>0,\quad v=0,\quad u\ne0.
\]
在 \(e_2\) 处，以 \(x=\omega_1,z=\omega_3\) 作坐标，角流线性化为
\(\left(\begin{smallmatrix}-u&a\\b-a&0\end{smallmatrix}\right)\)，实特征值 \(\lambda_+>0>\lambda_-\)。在本征坐标中取 \(f\) 的最低非零齐次项的任一非零系数，单项式次数记 \(p,q\)。将 (7) 除以 \(ik\) 后比较该系数，得
\[
            (2p+1)\lambda_++(2q+1)\lambda_-=0,\qquad
                         \lambda+k^2B_{22}=0 .                     \tag{8}
\]
由于迹为 \(-u\ne0\)，常数项不能非零。在 \(-e_2\) 处线性化变号，同样给出 \(f(\pm e_2)=0\)。

还有 \(B_{22}=B_{33}\)。由
\[
                  Z=(a y z-u x y,\ u x^2-b x z,\ (b-a)xy)
\]
可先消掉 \(yz,xz\)，再消掉 \(xy\) 项，得到 \(\lambda+k^2\omega\cdot B\omega=\delta x^2\)。光学定理 \(4\pi\Im f(d)=k\int|f|^2>0\) 保证 \(d\) 附近 \(f\ne0\)。无散场 \(|f|^2 Z\) 在 \(d\) 有线性化行列式 \(ab|f(d)|^4>0\)，故其局部流函数有非退化极值。相邻水平线是收缩到该点的周期轨，Morse 坐标下弧长为 \(O(r)\)，速度有正的 \(r\) 倍下界，故周期有界。在这样的轨上，(7) 给相位变化为 \(-\delta\int x^2\,dt/(2k)\)。它须为 \(2\pi\) 的整数倍，却趋于零，而积分严格为正。故 \(\delta=0\)，即平移后的 \(B\) 仍是标量。式 (8) 只留下奇数比共振，未证明它可由真实壁实现。

## 9　证据与退回应对

以下是 Danus 独立 AI 审稿的记录。这里的 Helmholtz 归约、曲面算子和角流论证仍为书面推导，不计作 Lean 内核验证。

| 论证 | 已入图事实 | 核验 | 原始记录 |
|---|---|---|---|
| 两相法导和高阶几何条件 | [92c8d13a22aae7c6](../../experiments/danus/signed-runs/round35-transport/92c8d13a22aae7c6.md) | [6bcf1f49d1fda7c9](../../experiments/danus/signed-runs/round35-transport/verification.json) | [提案](../../experiments/danus/signed-runs/round35-transport/proposal.json) · [回执](../../experiments/danus/signed-runs/round35-transport/receipt.json) |
| 有限迭代与投影分离 | [f3ee4a52c04079f0](../../experiments/danus/signed-runs/round35-project/f3ee4a52c04079f0.md) | [3cdc74740aeb89d0](../../experiments/danus/signed-runs/round35-project/verification.json) | [提案](../../experiments/danus/signed-runs/round35-project/proposal.json) · [回执](../../experiments/danus/signed-runs/round35-project/receipt.json) |
| 混合角算子的单一谱值 | [21b98b885dff9caa](../../experiments/danus/signed-runs/round35-angular/21b98b885dff9caa.md) | [2be23fdfc086b045](../../experiments/danus/signed-runs/round35-angular/verification.json) | [提案](../../experiments/danus/signed-runs/round35-angular/proposal.json) · [回执](../../experiments/danus/signed-runs/round35-angular/receipt.json) |
| 单壁镜面奇偶与常角限制 | [e46447fb30e40277](../../experiments/danus/signed-runs/round35-mirror/e46447fb30e40277.md) | [1d92f97b7e82af4b](../../experiments/danus/signed-runs/round35-mirror/verification.json) | [提案](../../experiments/danus/signed-runs/round35-mirror/proposal.json) · [回执](../../experiments/danus/signed-runs/round35-mirror/receipt.json) |
| 实混合块分类 | [a0017e9c69fcb299](../../experiments/danus/signed-runs/round35-mixed2/a0017e9c69fcb299.md) | [79f79589e677b96c](../../experiments/danus/signed-runs/round35-mixed2/verification.json) | [提案](../../experiments/danus/signed-runs/round35-mixed2/proposal.json) · [回执](../../experiments/danus/signed-runs/round35-mixed2/receipt.json) |

[角算子首稿退回 b7af719bb29b2e0e](../../experiments/danus/signed-runs/round35-angular/original/verification.json) 指出式 (1) 的二次型不能确定反对称部分。修订稿已明确 \(K\) 为实对称矩阵场。[修订首投网关错误](../../experiments/danus/signed-runs/round35-angular/gateway-error/receipt.json) 未入图，保留原始记录。

[镜面对称首稿退回 f82b988283ee1a49](../../experiments/danus/signed-runs/round35-mirror/original/verification.json) 指出第 7 节的倾斜平面反例。修订稿放弃一般偶对称不可能的主张，证明必须有常角横截，并给出调和提升后的完整有限阶论证。因此第 8.2 节保留量化交线例外。
