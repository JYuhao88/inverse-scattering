# 第 1053 轮　固定一端的真实远幅变化及不同两件之间的校正

[1051 两端共同趋近](secants-1051.md) · [1050 全角行](angle-1050.md) · [1049 有限表](center-1049.md) · [754 横截零压](vortex-754.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

本稿把 1051 的两个端点都可变改成一个端点完全固定，再把两个不同真件的响应合用。需要一个能逐点反查的附加条件。在假想同测对中，符合条件时可以保持任意给定的有限远场射流相同，同时让两件靠近各自原形，保留原有正净距。未排除原形同测，也未从无同测的初值造出真反例。

## 一　固定端点的条件

固定任意原题真件 \(D\)、\(k>0,d\in S^2\)、非空开壁片 \(P\)。记 \(A=A_D\)，在 \(P\) 中作实光滑法图 \(h\)，\(\nu\) 从实体指向外域。用 \(q=\partial_\nu u_D(d)\)、\(p_\omega=q_D(-\omega)/(4\pi)\)，\(q\ne0\) 处写 \(q=s e^{i\theta},s>0\)。在 \(\mathcal Y=C^\infty(S^2;\mathbb C)\) 上取实拓扑。定义实线性行和一组角函数
\[
 \begin{aligned}
 T_D(a)&=4\pi\Im a(d)-2k\Re\int_{S^2}\bar A a,\\
 V_D(y,e)(\omega)&=-i s(y)^2\,d(p_\omega/\bar q)_y[e]\,d\theta_y[e],
      \qquad y\in P,\quad q(y)\ne0,\quad |e|=1,\quad e\in T_y\partial D.
 \end{aligned}
\]
以下闭包皆在 \(\mathcal Y\) 内。令
\[
    C_D=\overline{A'_D(C_c^\infty(P;\mathbb R))+
                           \operatorname{cone}\{V_D(y,e)\}},
\]
其中锥取所有非负有限和。

**固定端点定理。** 每个 \(b\in C_D\) 都有真实单侧实现
\[
             h_j\to0 \ \text{于 } C^\infty,\qquad \tau_j\downarrow0,\qquad
                 \frac{A_{D_{h_j}}-A_D}{\tau_j}\to b .                    \tag{1}
\]
“单侧”指只改一个端点，法图允许两种符号。若 \(P\) 中有一条光滑闭路，\(q\) 沿路非零，且 \(d\theta\) 作用于路的切向从不为零，则
\[
                  C_D=\ker T_D=\{\text{全部 (1) 中的极限}\}.              \tag{2}
\]
例如实、虚压力对壁坐标的 Jacobi 矩阵在某一共同零点可逆即够，在逆图中取压力圆周即可。没有假定一般真件必有横截零压。只知道沿某条闭路绕数非零而角速度会反向，暂不在该充分条件中。

对任意连续有限实线性表 \(L:\mathcal Y\to\mathbb R^m\)，若 \(L|_{\ker T_D}\) 满射且 (2) 成立，可以同时保持
\[
                      L A_{D_{h_j}}=L A_D
\]
并实现每一个 \(b\in \ker T_D\cap\ker L\)。特别允许在任意有限个观测方向保持任意固定阶的完整角射流。这次保留的是**原件本身的值**。选非零 \(b\)，可以另保证每次完整远幅都不同于 \(A_D\)。零向量由扩大分母得到。

## 二　不同两件合用时的极锥

不预设同测。取任意不同真件 \(D_1,D_2\)，各自独立选可动开片。记 \(C_{12}=\overline{C_{D_1}-C_{D_2}}\)。则其中每个元素可以实现为
\[
 \lim_j\frac{(A_{D_{1,h_j}}-A_{D_{2,g_j}})-(A_{D_1}-A_{D_2})}{\tau_j},
 \qquad h_j,g_j\to0\ \text{于 }C^\infty.                                 \tag{3}
\]
这里不能删去旧差，除非原已同测。对于严格嵌套 \(I\Subset O\)，可取两片独立的法管，所有构造仍严格嵌套，净距至少原值一半。

对任意实线性连续行 \(T(a)=\Im\langle\eta,a\rangle\)，定义伴随法导
\(p_i=\langle\eta(\omega),p_{i,\omega}\rangle\)。两件用**同一分布**。\(T\) 在 \(C_{12}\) 上非负当且仅当在各片的 \(q_i\ne0\) 处有
\[
 \begin{array}{ll}
   p_1=r_1\bar q_1,\qquad r_1\text{ 实}, &
             dr_1[e]\,d\theta_1[e]\le0 \quad\text{对所有切向 } e,\\
   p_2=r_2\bar q_2,\qquad r_2\text{ 实}, &
             dr_2[e]\,d\theta_2[e]\ge0 \quad\text{对所有切向 } e .
 \end{array}                                                             \tag{4}
\]
因为线性子空间 \(A'_i f=-\int f q_i p_{i,\omega}\) 上必恒零，得实比值。再代入 \(V_{D_i}\) 即得符号。反向直接。

在任一片，若有第一节所说的闭路，先看其中一个符号条件。沿闭路 \(\theta\) 的导数符号固定，故 \(r\) 沿路单调又周期，只能恒定。由 \(dr\) 与 \(d\theta\) 共线且 \(d\theta\ne0\)，在路边某个小图上 \(r\) 是相位的函数。缩小小图至相位区间可被路的一段扫完，故整张小图 \(r\) 都是实常数。于是该件的伴随场与 \(\bar u\) 的一个实倍数有同一零 Cauchy 差。按 [1050 §三](angle-1050.md) 的单射性与光学行，\(T\) 只能是 \(T_{D_i}\) 的实倍数。这个证明也适用于单件的极锥。光学行本身在该件的 \(C_{D_i}\) 上恒零，由光学定理和伴随比恒定，或由 (1) 得到。Hahn–Banach 分离给 (2)。

若两件同测，有一件具备该闭路即可得 \(C_{12}=\ker T_{D_1}\)。若两件都具备闭路而不同测，则 \(C_{12}=\mathcal Y\)，因为两光学行在前向点上的奇异部分相同，成实比例只可能相等，而相等蕴含 \(A_{D_1}=A_{D_2}\)。不具备闭路时 (4) 仍提供独立于射流阶数的反查。未证明 (4) 足以限制所有实际形变，它是对所构造的锥的精确描述。

## 三　为什么一个端点已经可以实现非负和

[1051](secants-1051.md) 用了混合二阶导数，无法把其正负号直接搬到固定端点。以下用沿同一速度的二阶导数，另加一项**实的二阶法图修正**来消去全部主发散。

外出射 DtN 记为 \(\Lambda=\Lambda_R+i\Lambda_I\)，按实核分解。实部在双线性意义下对称，虚部核光滑。取 \(f\) 实，支在 \(q\ne0\) 小片。壁上 \(\partial_{\nu\nu}u=-H q\)，这里 \(H=\operatorname{div}_{\partial D}\nu\)。对法图零迹两次求导，得
\[
         \tfrac12 A''[f,f]=\int p_\omega
               (f\Lambda(fq)+\tfrac12 H f^2q) .
\]
选实函数
\[
           g=f\,\Re\frac{\Lambda_R(fq)}q+\tfrac12 H f^2
\]
并在 \(f\) 的支集外延零。记 \(a=p_\omega/\bar q\)。则有精确等式
\[
 R(f):=A'[g]+\tfrac12 A''[f,f]
    = i\int a f\Im(\bar q\Lambda_R(fq))
                + i\int p_\omega f\Lambda_I(fq).                          \tag{5}
\]
第二项对每个固定角阶是 \(O(\|f\|_1^2)\)。第一项中可将 \(a\) 换成 \(a-a(y)\)，因 \(\int f\Im(\bar q\Lambda_R(fq))=0\)。

在 \(y\) 的正交切图置 \(f(\epsilon X)=\epsilon^{-3/2}F(X)\)，\(F\) 实光滑紧支。用 \(q e^{-i\theta(y)}=u_1+i u_2\)，在放大图有 \(u_1\to s(y)\)、\(u_2/\epsilon\to s(y)d\theta_y[X]\) 及 \((a-a(y))/\epsilon\to da_y[X]\)。在 (5) 第一项用 \(\Im(\bar q\Lambda_R(fq))=u_1\Lambda_R(fu_2)-u_2\Lambda_R(fu_1)\)。由 [1049 §二](center-1049.md) 的半空间弱配对，得
\[
 R(f)\longrightarrow
   -\frac{i s(y)^2}{4\pi}
   \iint F(X)F(Y)
      \frac{da_y[X-Y]\,d\theta_y[X-Y]}{|X-Y|^3}\,dX\,dY .                  \tag{6}
\]
确实换元后的 DtN 配对在外乘 \(\epsilon^{-1}\) 下趋于 \(-|D|\) 配对，两个 Taylor 因子恰给 \(\epsilon^2\)，两速度乘积给 \(\epsilon^{-3}\)。极限中的两项差分消去局部对角项，交换 \(X,Y\) 后核的常数为 \(-1/(4\pi)\)。收敛允许任意固定有限阶的角导数，因为 \(p_\omega\) 及各方向导数在原壁上光滑，并在角球紧集一致。该步用的主项在原点局部可积，未把奇 DtN 核当作普通密度。


## 四　兼顾方向、正号和任意多消矩

要求 \(F\) 满足 \(\int X^\alpha F=0,\ |\alpha|\le M\)，这样才可能在 (1) 中压住 \(t A'[f]\)。因此不能照搬非负窄条的对数主项。以下 Fourier 计算在任意固定 \(M\) 仍能单独取出一个切方向。

对 \(K_{ij}(X)=X_iX_j/|X|^3\)，取 \(\widehat F(\xi)=\int e^{-iX\cdot\xi}F(X)dX\)。则
\[
 \widehat K_{ij}(\xi)
     =\frac{2\pi}{|\xi|}\left(\delta_{ij}-\frac{\xi_i\xi_j}{|\xi|^2}\right).
\]
由 \(\widehat{|X|^{-1}}=2\pi/|\xi|\) 和 \(K_{ij}=-X_i\partial_j |X|^{-1}\) 得出。第一式可把 \(|X|^{-1}\) 写成 \(\pi^{-1/2}\int_0^\infty t^{-1/2}e^{-t|X|^2}dt\) 后对 Gaussian 变换。后一式中 \(\partial_{\xi_i}(\xi_j/|\xi|)\) 为局部可积通常导数，小圆周边界项趋零，故无额外点质量。

令第一坐标为需要的 \(e\)，第二坐标与其垂直。取 \(F_\delta(X)=\phi(X_1)\psi(X_2/\delta)\)，\(\phi,\psi\) 为非零实光滑紧支函数，\(\psi\) 为某个鼓包的 \(M+1\) 阶导数。全部指定矩为零。双积分中用 Parseval 和变量 \(\zeta=\delta\xi_2\)，有
\[
 \begin{aligned}
 &\delta^{-2}\iint F_\delta(X)F_\delta(Y)K_{ij}(X-Y)dX\,dY\\
 &=\frac{1}{2\pi}
       \int \frac{|\widehat\phi(\xi_1)|^2|\widehat\psi(\zeta)|^2}
                     {\sqrt{\delta^2\xi_1^2+\zeta^2}}
       \bigl(I-n\otimes n\bigr)_{ij}d\xi_1d\zeta\\
 &\longrightarrow c\, e_i e_j,\qquad
       n=(\delta\xi_1,\zeta)/\sqrt{\delta^2\xi_1^2+\zeta^2},\quad c>0 .
 \end{aligned}
\]
被积式可用分母换为 \(|\zeta|\) 的可积函数控制，因为 \(\widehat\psi(0)=0\)。\(c\) 是换分母并去掉投影后的严格正积分。将 \(F_\delta\) 乘 \(\sqrt{4\pi/c}/\delta\)，先选 \(\delta\) 小再将 \(\epsilon\) 取小，(6) 可任意逼近 \(V_D(y,e)\)。将 \(F\) 乘非负系数的平方根即可合成指定非负倍数。

## 五　同一个端点上的真法图

在阶段 \(n\ge4\) 逼近 \(b\in C_D\) 到 \(C^n\) 意义任意精度，先取 \(A'[w]\) 和有限个上述非负倍数。将中心略动至两两不同，仍在 \(q\ne0\) 的小片中。每中心取 \(M=n+12\)，先固定第四节的窄条，再以共同 \(\epsilon\) 缩放。令 \(f\) 为各中心速度之和。可以取 \(g\) 为各中心单独计算的修正之和。不同中心间的 DtN 离对角核光滑，混合项是 \(O_n(\epsilon)\)，因为各速度的一范数是 \(O_n(\sqrt\epsilon)\)。因此 \(A'[w+g]+\frac12 A''[f,f]\) 逼近所给目标。由消矩，且把曲面面积因子吸进光滑测试中，\(\|A'[f]\|_{C^n}\le C_n\epsilon^{M+3/2}\)。

取
\[
          t=\epsilon^{n+10},\qquad h=t f+t^2(g+w),\quad \tau=t^2 .
\]
对任一固定 \(l\le n\)，有 \(\|f\|_{C^l}\le C_n\epsilon^{-l-3/2}\)，\(\|g\|_{C^l}\le C_n\epsilon^{-l-5}\)。后式由 \(\Lambda_R:H^{l+3}\to H^{l+2}\subset C^l\)、\(\|f q\|_{H^{l+3}}=O_n(\epsilon^{-l-7/2})\) 及乘积法则得到。该 DtN 界只需固定光滑外域解的局部至壁椭圆估计。前述 \(w\) 固定，故 \(h\) 在 \(C^n\) 趋零。由 [1051 §四](secants-1051.md) 的 \(C^1\) 图到 \(C^n\) 远幅三阶余项，
\[
 \frac{A_h-A}{t^2}
   =t^{-1}A'[f]+A'[g+w]+\tfrac12 A''[f,f]+o_{C^n}(1).
\]
混合项的上界为 \(O_n(t\epsilon^{-17/2})\)，纯修正二次项为 \(O_n(t^2\epsilon^{-12})\)，三阶部分为 \(O_n(t\epsilon^{-15/2})\)。首项趋零。按 \(n\) 逐级选小 \(\epsilon\) 得到 (1)。两个不同基件取同一个 \(M,\epsilon,t\)，各自测试可独立，故同样得到 (3)。这里只对各级固定选择要求有界，不作跨阶段一致控制。

## 六　原值有限表和归一差同时精确

假设 \(C_D=\ker T_D\)。取 \(b\in C_D\cap\ker L\)，取 \(b_i\in C_D\) 使 \(L b_i\) 为标准基。对闭单位球中的参数 \(s\in\mathbb R^m\)，同时逼近 \(b+\sum s_i b_i\)。因 \(C_D\) 为线性空间，先分别逼近 \(b,b_i,-b_i\)，再以非负连续系数 \(1,s_i^+,s_i^-\) 相加，作第五节的单个形变。所有中心预先错开，缩放因子仅需连续，平方根在零处无须可微。各阶段误差可做成对 \(s\) 一致。得到 \(B_n(s)=(A_{h_n(s)}-A)/\tau_n\) 满足 \(L B_n(s)=s+o(1)\) 一致，取 \(n\) 大到控制所需有限阶。对 \(s\mapsto s-LB_n(s)\) 用 Brouwer，不动点 \(s_n=o(1)\) 给所需原值。对 (3) 的线性空间情形同理，只要 \(L\) 在该空间满射即可保持原差值。

**审计。** 固定 N 假如同测，一件有横截零压即足以保持对手完全不动并精确匹配预给的全部有限角射流，且按任意预给的光学切向剩余变化。对公开 X 同样可用。该锥反查表明这类局部共同修正没有给出独立于光学的线性分离。相反若能证明存在附加线性分离，必须在同一伴随分布下解释 (4) 的两种反向单调。尚未证明压力必有闭相位路，也没有从 (4) 得到同测时额外的非光学行。此文为 AI 纸笔推导，没有外审或形式化覆盖。

