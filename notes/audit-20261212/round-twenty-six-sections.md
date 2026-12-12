# 第二十六轮　方位抵消给出的单壁截面矩与解析性

[同阶平移迹分类](round-twenty-six-coherent.md) · [两极与光学恒等式](round-twenty-five-poles.md) · [截面矩英文证明](../../experiments/danus/signed-runs/round26-sections/proposal.json)

## 1　从双模例外回到一个真实障碍物

固定 \(k>0\)、实单位向量 \(d\)，并设 \(I\subset\mathbb R^3\) 为非空有界连通 \(C^\infty\) 域，外域 \(X=\mathbb R^3\setminus\bar I\) 连通。真实总场 \(U=P+s\) 在外域解 Helmholtz 方程，在 \(\partial I\) 为零，入射 \(P=e^{ikd\cdot x}\)，散射修正 \(s\) 满足 Sommerfeld 出射条件。\(A\) 是 \(e^{ikr}/r\) 的系数。

在一个固定实正交标架中写 \(x=(x_1,x_2,z)\)，\(\omega_\pm=\omega_1\pm i\omega_2\)，\(A^\#(\omega)=\overline{A(-\omega)}\)。以下都假设存在整数 \(m\ge1\) 及 \(\omega_+^m,\omega_-^m\) 的两个复线性无关的线性组合 \(p,q\)，使
\[
                       pA+qA^\#=0\quad\text{于 }S^2 .                \tag{1}
\]
[同阶平移的例外分支](../../experiments/danus/signed-runs/round26-coherent/37d9d24eefeade40.md)取最低方位阶便满足 (1)。这里的 \(m\) 是方位阶，和夹层重数无关。下文只用单壁真实散射问题。若两个障碍物同远场且都符合基本条件，两壁分别面对同一组检验，无须再假定它们严格嵌套、同轴或对称。

主要限制如下。

* 有一个由远场及入射确定的整场 \(F\)。一阶时它在障碍物的每个完整水平截面上积分为零，包括临界高度和带孔截面。高阶时得到 \(0\le j,l<m\) 的全部矩，须计入壁项。
* 水平切平面的接触阶有一个仅依赖场和 (1) 的有限上界。特别地，存在无限平坦的水平切点就排除相应的方位抵消。
* 写外法向 \(\nu\) 指向 \(X\)，\(g=\partial_\nu U\)，\(\sigma=p(\nu)g+q(\nu)\bar g\)。在 \(\sigma\ne0\) 的点，壁和场都实解析。\(m=1\) 时二者共同解析的相对开集稠密，所以一张没有任何解析子片的开壁片足以排除一阶抵消。

这些是对 (1) 物理可实现性的限制。一般角分支不满足 (1)，以下论证也未排除所有满足 (1) 的场。

## 2　共轭修正和整个实空间的场

[Danus 事实 0d5860fa7b64ae11](../../experiments/danus/signed-runs/round26-sections/0d5860fa7b64ae11.md) · [AI 核验 e1f2a8aed429d767](../../experiments/danus/signed-runs/round26-sections/verification.json)

在两实极点附近用 \((\omega_1^2+\omega_2^2)^{m/2}\) 除 (1)，按不同方位趋向极点。两指数 \(e^{\pm im\varphi}\) 独立，系数矩阵可逆，故两极的 \(A,A^\#\) 皆为零。由[真实散射的光学恒等式](../../experiments/danus/signed-runs/round25-poles/db88ad62dbc0980d.md)
\[
                   4\pi\Im A(d)=k\int_{S^2}|A|^2>0
\]
知 \(d\) 不沿第三轴。将 (1) 在对跖点取共轭，利用齐次性，在 \(A\ne0\) 的开片得到 \(|p|=|q|\)。解析性和齐次性使等式在整个实横平面成立。特别地，\(p(d)q(-d)\ne0\)。

记 \(T=\nabla/(ik)\)，\(S_\pm\) 为核 \(e^{\pm ik|x-y|}/(4\pi|x-y|)\) 的单层势。由 Green 公式
\[
 s=-S_+g,\quad \bar s=-S_-\bar g,\quad
 A(\omega)=-\frac1{4\pi}\int_{\partial I}e^{-ik\omega\cdot y}g(y)\,dS_y .
\]
将 \(\bar s\) 中的核换成出射核后，组合 \(-p(T)S_+g-q(T)S_+\bar g\) 的远场为 (1)，故由 Rellich 和唯一延拓在 \(X\) 为零。剩余项是 \(q(T)(S_+-S_-)\bar g\)。核差等于
\[
             \frac{ik}{8\pi^2}\int_{S^2}e^{ik\omega\cdot(x-y)}\,dS_\omega .
\]
于是整 Helmholtz 场
\[
 F=p(d)P+q(-d)\bar P
     -\frac{ik}{2\pi}\int_{S^2}e^{ik\omega\cdot x}q(\omega)A^\#(\omega)\,dS_\omega
                                                                        \tag{2}
\]
在外域等于 \(p(T)U+q(T)\bar U\)。式 (2) 中 \(\bar P\) 往复域延拓时取 \(e^{-ikd\cdot x}\)。

## 3　无需截面拓扑假设的矩恒等式

将 \(U\) 向 \(I\) 内补零为 \(U_0\)，令
\[
     D=F-p(T)U_0-q(T)\overline{U_0},\qquad x_\pm=x_1\pm ix_2 .
\]
分布 \(D\) 支于 \(\bar I\)。对任意光滑 \(\psi\) 有
\[
       \boxed{\langle D,x_+^j x_-^l\psi(z)\rangle=0,\quad 0\le j,l<m .} \tag{3}
\]
为证此式，零迹给 \((\Delta+k^2)U_0=g\,\delta_{\partial I}\)。用 \(e^{-i\xi\cdot x}\) 的 Fourier 约定，\(|\xi|\ne k\) 处 \(\widehat{U_0}\) 以及 \(\widehat{\overline{U_0}}\) 由紧支源的变换除以 \(k^2-|\xi|^2\) 给出，均光滑。\(\widehat F\) 支于特征球，故球外及球内 \(\widehat D\) 都落在 \((\xi_+^m,\xi_-^m)\) 生成的光滑函数理想。两算子 \(\partial_{\xi_1}\pm i\partial_{\xi_2}\) 各只作用于一支复坐标。在轴 \((0,0,\xi_3)\) 上，\(\xi_3\ne\pm k\) 时，分别作用 \(j,l\) 次所得值为零。\(\widehat D\) 是整函数，补上遗漏的两点，再对剩余一维用 Fourier 唯一性即得 (3)。此处避开了把出射分布直接限制到特征球的操作。

写 \(\partial_\pm=\partial_1\pm i\partial_2\)，\(\nu_\pm=\nu_1\pm i\nu_2\)。对 \(p\) 中每项 \(c\omega_\epsilon^m\) 取 \(f=U\)，对 \(q\) 中每项取 \(f=\bar U\)，\(\epsilon=\pm\)。逐次微分零延拓得到
\[
 D=\mathbf1_I F-\sum_{\rm terms}c(ik)^{-m}
       \sum_{a=1}^{m-1}\partial_\epsilon^{m-1-a}
       \left[\nu_\epsilon(\partial_\epsilon^a f)|_{\partial I}\,
                                  \delta_{\partial I}\right].           \tag{4}
\]
外域函数补零再微分会增加外迹乘以障碍物外法向分量的面分布，首次因零迹而消失。其余各次正是 (4) 的壁项。正则高度下可将微分移到测试函数，以 \(1/\sqrt{\nu_1^2+\nu_2^2}\) 为线元权重用余面积公式读成逐层等式。

当 \(m=1\)，没有任何壁项，所以
\[
              \int_{I_z}F(x_1,x_2,z)\,dx_1dx_2=0
                     \quad\text{对每个 } z\in\mathbb R .             \tag{5}
\]
这里 \(I_z\) 是整个开截面。(3) 先给几乎处处的结论。对任意固定临界高度，壁与该平面的非水平切点部分局部是光滑曲线，平面测度为零。水平切点处，由零迹和横向微分式知 \(F=0\)。故 \(\mathbf1_I F\) 对几乎每个横坐标都在此高度连续，支配收敛补齐 (5)。证明没有把多连通外域的闭形式假定为恰当形式。

## 4　由整场限制水平切点

令 \(e\) 沿 \(d\) 的非零水平分量，取单位长度。式 (2) 中积分项及其 \(e\) 方向导数在实无穷远一致趋零。可先在每个径向标架中对方位积分、对纬度变量用 Riemann–Lebesgue 引理，再用旋转密度族在 \(L^1\) 中的紧性取得一致性。两个离散平面波给出的 \(F,\partial_eF\) 是
\[
 \begin{pmatrix}
 p(d)&q(-d)\\ ik(d\cdot e)p(d)&-ik(d\cdot e)q(-d)
 \end{pmatrix}\binom{P}{\bar P}.
\]
系数矩阵可逆，因而 \(F,\partial_eF\) 在某球外不会同时为零。每张水平面都无界，故 \(F\) 在其上不恒为零。其在点 \(x\) 的纯横向消失阶 \(M(x)\) 处处有限，在球外至多为一，在球内由紧性也有统一有限上界。

水平切点局部以 \(z=h(x_1,x_2)\) 表示。若与切平面接触到 \(L\) 阶，即 \(h-h(x_\perp^0)\) 的消失阶为 \(L\)，由 \(U(x_\perp,h(x_\perp))=0\) 的链式法则，\(U\) 在该点阶数小于 \(L\) 的纯横导全为零。故 \(F\) 阶数小于 \(L-m\) 的纯横导也为零，即
\[
                              L\le m+M(x).                              \tag{6}
\]
无限平坦时同一论证可取任意有限 \(L\)，产生矛盾。上界来自同一个 \(F\)，不依赖比较体的曲率常数。

## 5　一阶逐环判据及极点公式

将 \(p,q\) 视为 \(w=(\omega_1+i\omega_2)^m\) 的实线性函数。它们等模且都可逆，因为共同的非零核向量会使原系数矩阵奇异。故 \(q\circ p^{-1}\) 是实平面等距线性映射。独立性排除旋转，得到 \(q=c\,p^*\)，\(|c|=1\)，星号在原实坐标多项式中共轭系数。

当 \(m=1\) 时，对实线性映射 \(p\) 作奇异值分解。通过横向正交变换、整对系数的公共复倍数以及场与入射的共同相位调整，可取
\[
             p=\tfrac k2(\omega_1-i\beta\omega_2),\qquad
             q=-\tfrac k2(\omega_1+i\beta\omega_2),\qquad\beta>0.
\]
对 \(U\) 乘相位时 \(p,q\) 分别乘反相及同相，故可以配平最后的相位。此时把相应的实整场记为 \(W\)，在外域
\[
                    W=\partial_1\Im U-\beta\partial_2\Re U .
\]
取全空间水平一形式 \(\rho\)，每个系数解 Helmholtz 方程，且 \(d_\perp\rho=W\,dx_1\wedge dx_2\)。入射部分用 \(\beta\Re P\,dx_1+\Im P\,dx_2\)。积分项把 \(q(\omega)=ik(\omega_1 b_2-\omega_2 b_1)\) 换成 \(b_1dx_1+b_2dx_2\)，最后取实部即可。

在 \(X\) 置 \(\alpha=\beta\Re U\,dx_1+\Im U\,dx_2-\rho\)。有 \(d_\perp\alpha=0\)。由
\[
          (\partial_z^2+k^2)\alpha=-d_\perp\operatorname{div}_\perp\alpha
\]
知三维一形式
\[
          e^{\lambda z}\left[(\partial_z-\lambda)\alpha
                    -(\operatorname{div}_\perp\alpha)\,dz\right],
                    \qquad\lambda=\pm ik
\]
都是闭的。设 \(C\) 是正则截面上的简单闭壁线，稍沿水平外侧推入 \(X\) 后在 \(H_1(X;\mathbb R)\) 中为零。此时两个周期均为零，取极限回到壁上，去掉固定高度的指数再相减得 \(\oint_C\alpha=0\)。因 \(U=0\)，有 \(\oint_C\rho=0\)。平面 Stokes 公式给出
\[
                   \int_{\operatorname{int}C} W\,dx_1dx_2=0 .           \tag{7}
\]
这里不挖去内部其他分量。该区域中 \(W\) 必取正负两种符号。若 \(H_1(X;\mathbb R)=0\)，每条正则环均适用。非退化高度极值附近足够小的正则环，其外推包含于单个外侧领口坐标片中，也满足条件。任意逐环断言仍需核对同调，完整截面式 (5) 则始终有效。

在水平切点，令 \(Q=\partial_zU\)，\(H=D^2h\)。先对壁图求切导得 \(W|_{\partial I}=-h_1\Im Q+\beta h_2\Re Q\)。在 \(\nabla h=0\) 处再求导，
\[
             W=0,\qquad \nabla_\perp W=-H\binom{\Im Q}{-\beta\Re Q}.
                                                                        \tag{8}
\]
特别地，若 \(H\) 可逆且 \(Q\ne0\)，该点必为 \(W\) 的正则横向零点。

## 6　用真实法向检验壁面解析性

[Danus 事实 f9dfe842341f4fcc](../../experiments/danus/signed-runs/round26-regular/f9dfe842341f4fcc.md) · [AI 核验 56667d38800f5749](../../experiments/danus/signed-runs/round26-regular/verification.json)

[首次核验 111bcfaaf3e8671e](../../experiments/danus/signed-runs/round26-regular/original/verification.json)因审稿环境无法取得 Morrey 原书而退回，未生成事实编号。核验报告要求复查负边界权、高阶边界导数与 Taylor 正规化，未指出其他推导错误。重送时补充了本机原书扫描件和相应页图。[重送提案](../../experiments/danus/signed-runs/round26-regular/proposal.json)所核对的完整 PDF 的 SHA-256 为 `17fe55816e7533119602c3ddab5544fd8de7eb7dc42654d04abab688fa6117bd`。重审依据原页核对后通过。

回到任意 \(m\) 和原始的 \(U,p,q,F\)。取 \(t\ne0\) 使 \(tc=\bar t\)，写 \(b=tp,\ W=t(ik)^mF\)。于是
\[
              b(\partial)U+b^*(\partial)\bar U=W
\]
在外域及其壁上成立，由解析延拓 \(W\) 在实空间取实值。固定壁点 \(x_0\)，记 \(\nu_0=\nu(x_0),\ g_0=g(x_0)\)。假定
\[
            \sigma(x_0)=p(\nu_0)g_0+q(\nu_0)\bar g_0\ne0 .
\]
实齐次式 \(S(\zeta)=b(\zeta)g_0+b^*(\zeta)\bar g_0\) 在实横向单位圆上为 \(\cos m\varphi,\sin m\varphi\) 的非平凡实线性组合，有 \(m\) 个互异实射影零点。故它分解为 \(m\) 个实线性因子乘常数。因 \(S(\nu_0)=t\sigma(x_0)\ne0\)，每个因子在 \(\nu_0\) 都不为零。对任意非零实切向协向量 \(\xi\)，将其与相应物理切向量等同，每个因子在下式参数处的虚部均非零，从而
\[
                         S(\xi+i|\xi|\nu_0)\ne0 .                     \tag{9}
\]

### 6.1　把未知壁面放进方程

取以 \(x_0\) 为原点、\(r\) 轴沿 \(\nu_0\) 的物理正交坐标 \((y_1,y_2,r)\)。令 \(U=e^{i\theta}(u+iv)\)，选 \(\theta\) 使 \(u_r(x_0)=a=|g_0|>0,\ v_r(x_0)=0\)。零迹使两者的切导消失。以 \(\tau=u/a\) 取代 \(r\)，反解
\[
          r=h(y,\tau),\qquad f(y,\tau)=v(y,h(y,\tau)).
\]
局部这是到 \(\tau\ge0\) 的单侧光滑坐标，物理壁恰对应 \(\tau=0\)。在原点 \(h_\tau=1,\ h_y=0,\ df=0\)。物理导数变为
\[
        D_j=\partial_{y_j}-\frac{h_{y_j}}{h_\tau}\partial_\tau
        \quad(j=1,2),\qquad D_3=\frac1{h_\tau}\partial_\tau .
\]
在 \(b(D)\) 中将此三元组按固定正交变换转回原标架。令 \(V=e^{i\theta}(a\tau+if)\)，\(X(y,h)\) 表示物理点。在半球内以及平底上分别有
\[
 \begin{aligned}
         &(\textstyle\sum D_i^2+k^2)(a\tau,f)=0,\\
         &f=0,\qquad b(D)V+b^*(D)\bar V-W(X(y,h))=0 .
 \end{aligned}
\]
这些方程只含坐标和未知量有限阶导数的解析函数，因为 \(h_\tau\ne0\)。只有变换后的平底预先为解析边界。

### 6.2　线性化与补条件

对 \((h,f)\) 作变分 \((H,J)\)。在固定物理位置计算 \((u,v)\) 的变分，再拉回平底坐标，得到
\[
        \left(-aH/h_\tau,\ J-f_\tau H/h_\tau\right).
\]
微分时只看最高阶导数，在中心得到内方程主部 \((-a\Delta H,\Delta J)\)。随图移动的求值点对正阶方程只产生零阶的 \(H\) 项。边界主部两行为
\[
           (0,1),\qquad (-S(\partial), K(\partial)),\quad
           K=i e^{i\theta}b-i e^{-i\theta}b^*.
\]
使用实微分符号，内主矩阵为 \(L=\operatorname{diag}(-a,1)(\zeta\cdot\zeta)\)，满足适当椭圆性。在 \(\zeta=\xi+z\nu_0\) 处伴随矩阵为 \(\operatorname{diag}(1,-a)(|\xi|^2+z^2)\)。行列式上半平面的因子为 \(L^+=(z-i|\xi|)^2\)。把两行边界符号右乘伴随矩阵并模 \(L^+\)，公因子只消去一个单根，故补条件恰为边界符号在 \(z=i|\xi|\) 处两行独立。这由 (9) 保证。附近点的内主符号仍为可逆三角矩阵乘同一正定度量二次式。上、下半平面各有一个二重根。由连续性和单位切协球的紧性，缩小半球后各检验仍成立。

### 6.3　所用边界定理和阶数

分析输入为 C. B. Morrey, Jr., *Multiple Integrals in the Calculus of Variations*, Springer-Verlag, 1966，第六章[定理 6.7.6′，书页 276–277](https://www.math.sci.hokudai.ac.jp/~jimbo/morrey.pdf#page=144)。这里用的是带撇号的边界定理。其在本题的特例为，在具有解析平底的半球中，两个未知量满足两条二阶解析内方程及两条阶数分别为 \(0,m\) 的解析边界方程。若沿光滑解线性化后内系统适当椭圆，边界主部满足上述补条件，则解在平底中心实解析。

* [定义 6.1.1–6.1.3，书页 210–212](https://www.math.sci.hokudai.ac.jp/~jimbo/morrey.pdf#page=111)给出符号和权重。取列权 \(t_1=t_2=2\)，内行权 \(s_1=s_2=0\)。书中行列式次数的一半在这里是二，与方位阶 \(m\) 无关。
* [式 (6.7.1)–(6.7.5)，书页 266](https://www.math.sci.hokudai.ac.jp/~jimbo/morrey.pdf#page=139)和[式 (6.7.28)–(6.7.31)，书页 271–272](https://www.math.sci.hokudai.ac.jp/~jimbo/morrey.pdf#page=141)采用边界阶数上限 \(t_j-h_r\)。取 \(h_1=2,\ h_2=2-m\)。书页 212、271 明确容许负边界权，所以 \(m>2\) 也适用。(6.7.30) 要求 \(h_0\ge0,\ h_0+h_r\ge1\)，故可取 \(h_0=\max(0,m-1)\)。
* 光滑性保证 \(C^{2+h_0,\mu}\) 正则性，\(0<\mu<1\)。按书页 271 先减去 \(2+h_0\) 阶 Taylor 多项式，余项落入书页 272 定义 6.7.1′ 的零导数空间。展开系数时，内方程不含新未知量的项消失到含 \(h_0\) 阶，边界第 \(r\) 行相应消失到含 \(h_0+h_r\) 阶，因为这些微分至多用到原解 \(2+h_0\) 阶导数。分离冻结线性项后，变系数线性余项在中心为零，余下导数变量项至少二次。这正是带撇号定理所用的正规化。

应用定理，\(h,f\) 在原点都解析。再作解析反演，得到原壁和总场的局部解析性。总场的延拓由解析唯一性继续满足 Helmholtz 方程。

## 7　退化区还能说明什么

若某开壁片没有任何解析子片，第 6 节迫使 \(\sigma\) 在该片恒零。由边界 Cauchy 唯一性，\(g\ne0\) 的点相对开稠密，否则可局部补零延拓，与远处入射场矛盾。法向不竖直的点也相对开稠密，否则有平面开片。二者交集上 \(p(\nu)\ne0\)，故
\[
                       \frac g{\bar g}=-\frac{q(\nu)}{p(\nu)}.        \tag{10}
\]
这是法向迹相位与法向方位之间的必要约束。

若 \(m=1\)，整场 \(W=t(ik)F\) 在壁上等于 \(t\sigma\)。任意 \(\sigma\) 恒零的开壁片包含一张解析子片。事实上，取该片上 \(W\) 的最小全空间消失阶 \(n\)，它有限且至少为一。存在某个 \(n-1\) 阶偏导在达到最小值处梯度非零，并在整个开片为零。解析隐函数定理产生一张包含光滑壁片的解析曲面，同维性给出局部重合。压平该解析曲面后，对两条分离的 Dirichlet 方程用同一边界定理，边界主矩阵为单位阵，即得场也解析。结合 \(\sigma\ne0\) 的点，每个非空开壁片都有共同解析的子片。

当 \(m>1\)，\(\sigma\) 只含法导和主符号，不能直接代表 \(W\) 的壁值。本文没有把 (10) 推为整片解析，也没有据此推出一般单波唯一性。以上证明使用经典分析定理及 Danus 独立 AI 核验，未以 Lean 内核验证这些 PDE 步骤。

## 附录　无解析子片时的非退化水平切点（纸笔推论，未单独送审）

设开壁片没有任何解析子片，\(x_0\) 是其水平切点，且高斯曲率非零。则在 \(x_0\) 有
\[
       \operatorname{ord}_{\partial I}g\ge m,\qquad
                     F=\partial_1F=\partial_2F=0 .                   \tag{11}
\]
因第 4 节中 \(F,\partial_e F\) 在某球外不同时为零，这类点都留在仅依赖固定数据的一个球内。

事实上，此时 Gauss 映射局部可逆，\(\eta=(\nu_1,\nu_2)\) 是以 \(x_0\) 为零点的壁坐标。第 7 节给 \(\sigma=0\) 于整片。若 \(g\) 的首项是次数 \(j<m\) 的非零齐次式 \(G_j(\eta)\)，则
\[
                      p G_j+q\overline{G_j}=0 .
\]
在 \(\mathbb C[\eta_1,\eta_2]\) 中，\(p,q\) 的线性组合给出 \((\eta_1\pm i\eta_2)^m\)，故二者互素。于是 \(q\mid G_j\)，与次数矛盾。

还需核对从壁面消失阶到纯横导的损失。平移 \(x_0\) 至原点，记 \(y=x_\perp,\ t=z-h(y)\)，其中 \(h=O(|y|^2)\)。令 \(u(y,t)=U(y,t+h(y))\)。在 \(t=0\) 有 \(u=0,\ u_t=\nu_3g=O(|y|^m)\)。方程为
\[
 (1+|\nabla h|^2)u_{tt}
   =-\Delta_yu+2\nabla h\cdot\nabla_yu_t+(\Delta_yh)u_t-k^2u.
\]
对 \(t\) 递推，\(u\) 在原点总阶数至多 \(m\) 的导数全为零。其 \(m+1\) 次项的每个单项式又因零迹至少含一个 \(t\)。在有限阶 Taylor 多项式中代入 \(t=-h(y)\)，每项次数至少升到 \(m+2\)。这只是在变换外侧边界导数，无需物理场已定义在内侧。故 \(U\) 在原点纯横向导数直至 \(m+1\) 阶都为零。式 (2) 的外域表达恰取 \(m\) 个横导，再取一个横导仍为零，证得 (11)。
