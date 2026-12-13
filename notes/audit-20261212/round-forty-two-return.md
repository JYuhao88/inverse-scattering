# 第四十二轮　单壁与双壁的共轭响应能返回几维

[上轮零成本与严格证书](round-forty-one-strict.md) · [完整拼接空间](round-thirty-eight-assembly.md) · [对半正定等价的独立复核](round-forty-one-audit.md) · [代数片上的实相位障碍](round-forty-one-phase.md)

**结论。** 对一个真实匹配方向，若远幅 \(A\) 与 \(A^\#(\omega)=\overline{A(-\omega)}\) 线性独立，考察这两列加上三个共轭响应的秩。单体内 Dirichlet 二重共振时，五列至少四维。第一 Dirichlet 共振时仍是五维。两壁合并的秩损失由完整拼接中不辐射核的维数控制，不需要计算每个差室的形状导数。退回的整场若能取实值，会附带逐截面、逐闭环的加权抵消。

这些是零成本解的必要条件。没有证明每一对不同实体都违反其中之一，尤其无法把五列满秩本身作为排除条件。

## 1　记号及可检验的秩

固定 \(k>0,\ d\in S^2\) 实，\(p=e^{ikd\cdot x},\ z=ikd\)。在三维非空光滑有界连通声软实体 \(D\) 上，假设外域连通，\(\Gamma=\partial D\)，法向 \(\nu\) 从实体指向外域。总场 \(U=p+s\) 的值迹为零，\(s\) 为出射修正，远幅 \(A\) 按 \(e^{ikr}/r\) 归一，\(q=\partial_\nu U\)。设 \(G_D\) 为出射 Dirichlet 到远幅算子，
\[
 B_D a=-\frac{1}{4\pi}\int_\Gamma e^{-ik\omega\cdot y} a(y)\,dS_y,\qquad
 T_{D,j}a=\omega_j B_D a-\frac1{ik}G_D(\nu_j a).
\]
取**同一个实际入射**给出的五列
\[
                     A,\quad A^\#,\quad T_{D,1}\bar q,\quad
                     T_{D,2}\bar q,\quad T_{D,3}\bar q .             \tag{1}
\]
各列允许限制到同一非空开角窗。下文均假设 \(A,A^\#\) 在复常数上线性独立。若给定的是[第四十一轮的零成本箭头](round-forty-one-cross.md)，先按证明分解成实际方向的元组，再对每个满足独立性的方向分别用 (1)。不能从整个拼接空间上 \(B\) 的秩至少二直接假定每个方向都独立。

记 \(n_D\) 为 \(k^2\) 在 \(D\) 中的 Dirichlet 重数，未共振时为零。令 \(s_D=5-\operatorname{rank}_{\mathbb C}(1)\)，则
\[
                  s_D\le2,\qquad 2s_D\le n_D+1 .                     \tag{2}
\]
首次共振更有 \(s_D=0\)。若有非空开壁片包含在某个非零实多项式的零集中，则除非
\[
              A(-d)=0,\qquad \nabla_{S^2} A(-d)\ne0,                 \tag{3}
\]
可将 (2) 的第二条收紧为 \(2s_D\le n_D\)。

两实体同测时把对应列竖直叠成五列，允许各自的开角窗不同。记叠后秩为 \(5-s_{12}\)。在[完整拼接](round-thirty-eight-assembly.md)的连通填充域、无暴露共同壁片条件下，设拼接空间复维数为 \(m\)，共同负单层远幅映射 \(B\) 的复秩为 \(\rho_B\)，则
\[
                           2s_{12}\le m-\rho_B+1 .                  \tag{4}
\]
若任一壁有上述代数片且 (3) 不成立，也可去掉 \(+1\)。特别地，若 \(m=\rho_B\)，则叠后五列全部独立。若 \(m-\rho_B\le2\)，则至少四维。与单取一壁的区别在于叠后用同一套系数同时消去两边，不能分别挑选关系。

[Danus 事实 1b9347a07421fb7f](../../experiments/danus/signed-runs/round42-return/1b9347a07421fb7f.md) · [重审核验 abd93f15e8af5e4b](../../experiments/danus/signed-runs/round42-return/verification.json) · [原生回执](../../experiments/danus/signed-runs/round42-return/receipt.json) · [首轮网关失败](../../experiments/danus/signed-runs/round42-return/gateway-error/receipt.json)

首次文字审查给出正确结论，随后网关 HTTP 500，未入图。重审成功后才得到上述事实和核验编号。第 1 至 6 节为 AI 文字审查范围，未作 Lean 内核验证。第 7 节为另行推导的书面补充。

## 2　从三个共轭响应到整场

令 \(S^\pm\) 为核 \(e^{\pm ik|x-y|}/(4\pi|x-y|)\) 的单层势。在 \(D\) 中
\[
 S^+q=p,\qquad S^+\bar q=f=\bar p+H,\qquad
 H=-\frac{ik}{2\pi}\int_{S^2}e^{ik\omega\cdot x} A^\#(\omega)\,dS_\omega .
\]
为查符号，\(S^-\bar q=\bar p\) 在实体内，核差为
\[
           \Phi^+-\Phi^-=\frac{ik}{8\pi^2}\int_{S^2}
                          e^{ik\omega\cdot(x-y)}\,dS_\omega .
\]
因 \(B_D\bar q=A^\#\)，卷积前式得到 \(H\) 中的负号。\(f\) 由右边定义在全空间。外域中 \(p=U+S^+q,\ f=\bar U+S^+\bar q\)。

五个整场 \(p,f,\partial_j f\) 线性独立。令
\[
                 L(X)=b+c\cdot X,\qquad Y=a p+L(\partial) f ,
\]
其中 \(a,b\in\mathbb C,\ c\in\mathbb C^3\)。若 \(Y\equiv0\)，则 Fourier 变换中的两点原子与球面连续密度分别为零。\(L(ik\omega)A^\#(\omega)=0\) 在球面成立，故仿射多项式 \(L\) 恒零，进而 \(a=0\)。内侧迹经 \(-G_D\) 作用给出 (1)，末三列还须乘 \(ik\)。由远幅解析、Rellich 和外域连通，\(-G_D\) 在迹上单射。这说明
\[
            V_D=\{a p+L(\partial) f : Y|_{\Gamma}=0\},
               \qquad \dim_{\mathbb C}V_D=s_D .
\]
[上轮单壁排除](../../experiments/danus/signed-runs/round41-escape/2f5767d6337c9567.md)已证明 \(s_D\le2\)。这里的量纲计算用的是整场以及被取值迹消去的实际子空间。

## 3　实交集至多一维

设 \(Y\) 实且非零。以 \(\bar L\) 表示**仅把系数共轭**所得多项式。由两原子与连续谱分别比较，
\[
        a=\bar L(z),\qquad L(ik\omega) A^\#(\omega)+
                                      \bar L(ik\omega) A(\omega)=0 . \tag{5}
\]
共轭反转频率，且连续谱系数 \(-i\) 变成 \(+i\)，给出第二式中的加号。

若有两份实解，写 \(L_j=P_j+i Q_j\)，其中 \(P_j,Q_j\) 为实系数仿射式。非零实解的 \(P_j,Q_j\) 必线性独立，否则由 (5) 迫使 \(A,A^\#\) 相关。消去两个远幅，得
\[
                    P_1Q_2-P_2Q_1=0\qquad(X=ik\omega).
\]
实二次以下多项式在此球上为零，比较奇、偶部分可知必为 \(X\cdot X+k^2\) 的实常数倍。引入第四个实变量齐次化，右边的二次型 \(X\cdot X+k^2 t^2\) 正定，左边却在两个实线性形式 \(P_1,Q_1\) 的共同核上消失。这个核含非零向量，故常数倍只能为零。于是 \(P_1Q_2=P_2Q_1\) 是多项式恒等式。\(P_1,Q_1\) 互素且至少一个非常数，唯一分解和次数限制给 \(L_2\) 为 \(L_1\) 的实常数倍。由 (5)，\(a\) 也随该常数变化。

因此 \(V_D\) 中的实成员至多构成一条实直线。\(V_D\cap\overline V_D\) 对共轭封闭，拆分实虚部得
\[
 \dim_{\mathbb C}(V_D\cap\overline V_D)\le1,\qquad
 2s_D-1\le\dim_{\mathbb C}(V_D+\overline V_D)\le n_D .
\]
最后一条来自整个和空间限制到实体后均为零迹本征函数，且整场限制单射。实交集为零时去掉 \(+1\)。

## 4　实返回在壁上的几何代价

仍设有非零实 \(Y\)。利用 (5)，
\[
       Y=\bar L(\partial) U+L(\partial)\bar U \qquad\text{在外域}.   \tag{6}
\]
事实上，\(\bar L(\partial)p=a p\)。在 \(Y\) 中替入第 2 节的外域表示，余项为两项出射层势的微分之和，其远幅是 (5) 第二式的负值，故在连通外域为零。

定义实向量场 \(E_0=2\Re(c\bar q)\)。由 (6) 的零值迹，\(E_0\cdot\nu=0\) 在整壁成立。\(c=0\) 会使 \(p,f\) 的迹相关。若 \(c\) 是某个实向量的复倍数，在法向与该实向量不垂直的支撑帽上，一份固定非平凡实相将有零 Cauchy 数据。唯一延拓和远端入射振荡排除这种可能。因此 \(\Re c,\Im c\) 独立，取实单位 \(e\) 垂直这两向量，取实 \(\rho\perp e\) 满足 \(c\cdot\rho=b\)。

对 (6) 取法导。因总场零迹，切法混合 Hessian 由 \(\nabla_\Gamma q\) 给出，法法项为 \(-(\operatorname{div}_\Gamma\nu)q\)，它的系数因 \(E_0\cdot\nu=0\) 消去。得到
\[
           e^{\rho\cdot x}\partial_\nu Y
                       =\operatorname{div}_\Gamma(e^{\rho\cdot x} E_0). \tag{7}
\]
右边的向量还垂直 \(e\)。乘任意 \(\psi(e\cdot x)\) 在壁上积分为零。再在实体内用 \(e^{\rho\cdot x}\psi(e\cdot x)\) 测试 Green 公式，得截面积分
\[
        u(t)=\int_{D\cap\{e\cdot x=t\}}e^{\rho\cdot x}Y(x)\,dS
\]
在分布意义满足 \(u''+(k^2+|\rho|^2)u=0\)。它有紧支撑，故恒为零。又因 \(Y\) 从 \(D\) 向外补零连续，\(u\) 连续，结论对每个高度成立。

沿每条正则高度闭环，附近可写 \(E_0=l(e\times\nu)\)，其中 \(l\) 光滑实值。形算子对称使 \(\operatorname{div}_\Gamma(e\times\nu)=0\)，于是 (7) 给
\[
           \int_{\text{该闭环}}
              \frac{e^{\rho\cdot x}\partial_\nu Y}{|e\times\nu|}\,ds=0 .
\]
积分在一条闭环上单独成立，不需要用同一截面的其余闭环抵消。此式本身不直接约束临界高度点。

**首次共振。** 若 \(k^2\) 为实体内部第一 Dirichlet 本征值，则其本征空间一维，实首模态在连通实体内定号。非零 \(V_D\) 经过常数倍归一化必含实非零成员，因整场的虚部若在实体内为零就全域为零。对上面的 \(u\) 在全部高度积分却要求正权下总体积分为零，矛盾。

## 5　代数片留下的背向例外

若一片开壁在非零实代数曲面上，非零实 \(Y\) 不能有 \(a\ne0\)。否则除以 \(2|a|\)，即为一份移相余弦加实解析密度的实 Herglotz 波，在整壁为零，由[上轮纵切弧定理](../../experiments/danus/signed-runs/round41-algebraic/13e8ddc50530b074.md)排除。

若 \(a=0\)，由 (5) 得 \(b=ik c\cdot d\)，且
\[
          [c\cdot(\omega+d)]A^\#(\omega)
                  +[\bar c\cdot(\omega-d)] A(\omega)=0 .             \tag{8}
\]
出射归一给 \(4\pi\Im A(d)=k\|A\|_2^2>0\)。若 \(c\cdot d=0\)，则在 \(\omega=d\) 取球面切导数给
\(c A^\#(d)+\bar c A(d)=0\)，与 \(\Re c,\Im c\) 独立及 \(A(d)\ne0\) 矛盾。故 \(c\cdot d\ne0\)。再由 (8) 得
\[
        A^\#(d)=0,\qquad
        \nabla_{S^2} A^\#(d)=
              -\frac{A(d)}{2c\cdot d}(I-dd^T)\bar c\ne0 .
\]
于是必须有 (3)。仅知道背向零值还不够排除这个分支。

## 6　两壁叠后为什么进入同一个不辐射核

同测时两边使用同一 \(p,f\)，叠后的关系空间即为 \(V=V_{D_1}\cap V_{D_2}\)。令 \(G\) 为共同外域的无界分支，\(K=\mathbb R^3\setminus\overline G\)，\(Q_i=K\setminus\overline D_i\)，\(P=-\Delta-k^2\)。对任意 \(Y\in V+\bar V\)，它在两整壁均为零。取
\[
       w_i=Y|_{Q_i},\qquad q_i'=\partial_{\nu_i}Y,\qquad
       W_i=\mathbf1_K Y-\mathbf1_{D_i}Y .
\]
因 \(\partial Q_i\) 在两壁之并中，\(Y\) 在室内受边界距离的常数倍控制。由内距离带截止后磨光可得 \(w_i\in H^1_0(Q_i)\)，\(W_i\) 为它的零延拓。实体平滑边界上的 Green 公式给
\(P(\mathbf1_{D_i}Y)=q_i'\delta_{\Gamma_i}\)。于是 \(PW_i=-q_i'\delta_{\Gamma_i}\) 在 \(K\) 成立，并且
\[
        P(W_1-W_2)=-q_1'\delta_{\Gamma_1}+q_2'\delta_{\Gamma_2}
                       \quad\text{在全空间}.
\]
两处均无需对 \(\partial K\) 取法向。由全空间出射唯一性，紧支场 \(\mathbf1_{D_i}Y=S_i^+ q_i'\)，所以此元组不辐射，且由任一实体内的值可恢复 \(Y\)。这证明 \(V+\bar V\) 单射进入 \(\ker B\)，而其共轭交集维数至多一，从而得 (4)。

## 7　书面补充，未单独送审

### 7.1　三重旋转就能消去实交集

若 \(D\) 在绕某条平行 \(d\) 的轴旋转 \(2\pi/N\) 下不变，\(N\ge3\)，则 \(V_D\) 没有非零实成员。因为 \(p\) 在这项旋转下不变，外域解唯一性保证对应点的 \(q\) 相等。因此第 4 节的向量 \(E_0\) 在对应点取**同一固定坐标向量**。对法向兼有非零轴向和水平分量的点，法向旋转轨道张满三维。该向量与全部这些法向垂直，故为零。这样的一片点存在，可取斜向支撑点附近。因 \(\Re c,\Im c\) 独立，这迫使 \(q\) 在开片为零，违背边界唯一性。因此 (2) 可去掉 \(+1\)。两实体中有一个满足这项条件，(4) 也能去掉 \(+1\)。

### 7.2　代数片上若只剩三维，两个水平导数必须同时消失

取单壁 \(s_D=2\) 或双壁 \(s_{12}=2\)，假设所考察的壁中至少一张有第 5 节的代数开片。用 \(V\) 表示相应的二维关系空间，用 \(N\) 表示单壁的 \(n_D\) 或双壁的 \(m-\rho_B\)。对每个复 \(Y\in V\)，其两个原子系数 \(a,L(-z)\) 必均为零。否则可取常数相位使实部有非零余弦项，仍在该开片所在的整个壁上为零，违反纵切弧定理。故
\[
                Y=(b+c\cdot\nabla) f,\quad b=c\cdot z .
\]
选两独立列 \(Y_1,Y_2\)，其 \(c_1,c_2\) 也独立。在有代数片的实体内，取零值迹函数
\[
            W=(c_2\cdot x)Y_1-(c_1\cdot x)Y_2 .
\]
交换二阶偏导得
\[
          (\Delta+k^2)W=2(b_1Y_2-b_2Y_1).
\]
右边在 Dirichlet 核内，左边由零边值的 Green 公式与这个核正交。故 \(b_1=b_2=0\)。于是 \(c_1,c_2\) 张满 \(d^\perp\) 的复化。对实正交水平标架 \(e_1,e_2\)，有
\[
           V=\operatorname{span}_{\mathbb C}\{\partial_{e_1}H,
                      \partial_{e_2}H\},\qquad
           \nabla_\perp H=0 \quad\text{于所考察的每一张壁}.           \tag{9}
\]
该空间若含实非零列，式 (8) 中会有 \(c\cdot d=0\)，第 5 节已排除。因此两水平导数及其共轭作为整场共四维，均为零值迹。单体限制单射，双壁情形则用第 6 节，故 \(N\ge4\)。

### 7.3　旋转导数与实际闭环

令 \(R_d=(d\times x)\cdot\nabla\)。由 (9)，\(R_d H\) 及其共轭也在所有考察壁上零迹，且仍满足 Helmholtz 方程。以下两个附加限制只在第 7.2 节的假设下使用。

* 若 \(N=4\)，所考察的实体必须全部绕同一根平行 \(d\) 的轴旋转不变。
* 若 \(N\le5\)，所有正则水平闭环必须是整圆，所有圆心向 \(d^\perp\) 的投影落在同一条直线上。特别地，存在一个非圆的正则水平闭环就要求 \(N\ge6\)。

为证这两条，取任一正则水平闭环及其在壁上的相邻闭环带，以 \(t=d\cdot x\) 为高度。这里要求整条环上高度的壁面微分不为零。紧性及高度流给出该带。在这条带上 (9) 使
\[
 H=h(t),\quad \nabla H=h'(t)d,\quad
 \nabla^2 H=h''(t)dd^T+\lambda(t)\nu\nu^T,\quad
 \lambda=-k^2 h-h'' .
\]
第二式由沿壁改变高度得到。将它对任意切向量求导后，Hessian 减去 \(h''dd^T\) 消去整个切面，余系数由方程确定。于是水平导数的法导为 \(\lambda\nu_\perp\)，\(R_d H\) 的法导为 \(\lambda(d\times x)\cdot\nu\)，其中微分旋转系数的一项垂直于 \(d\)。

\(\lambda\) 不可能在任一非空开高度区间内只沿一条过原点的实直线取值，包括恒零。否则某一实相的水平导数在开带上零 Cauchy，由唯一延拓得到四列间的常系数关系，违背第 7.2 节。因此在环带中总能取一段 \(\lambda\ne0\) 且 \(\bar\lambda/\lambda\) 取无限多值的区间。

若 \(N=4\)，有常水平复向量 \(\alpha,\beta\) 使整场满足
\[
          R_d H=\alpha\cdot\nabla H+\beta\cdot\nabla\bar H .
\]
取环上的法导知 \(d\times x-\alpha-\beta\bar\lambda/\lambda\) 的法向分量为零。因此 \(\alpha+\beta\bar\lambda/\lambda\) 必为实向量。确实其虚部水平而与环上所有法向垂直，平面闭环的水平法向张满整个水平平面。每个分量若有非零 \(\beta\) 系数，则无限多个同一圆上的值都落在实轴上，矛盾。故 \(\beta=0\)，\(\alpha\) 实。取 \(d\times c_0=\alpha\)，则 \(H\) 绕 \(c_0+\mathbb R d\) 旋转不变。按第 2 节的球面谱和 Fourier 单射性，\(e^{ik\omega\cdot c_0}A^\#(\omega)\) 在绕 \(d\) 的旋转下不变，取反足共轭后 \(e^{ik\omega\cdot c_0}A(\omega)\) 同样不变。

这还强制每个实体有该旋转对称。绕此轴小幅旋转实体，入射不变，中心重相位后远幅也不变。原实体与旋转体都夹在同一对内外平行壁之间，厚度可任意小。外平行壁以外连通，故若两个实体不同，某个非空差室位于这条薄领中。具体地，外平行壁以外包含于共同外域的无界分支，内平行壁以内包含于两实体。一个差室内有非零物理总场限制，且由[完整拼接](round-thirty-eight-assembly.md)的距离截止论证属于 \(H^1_0\)。将它延零并用三维 Sobolev 不等式及本征函数能量，得 \(1\le C k|\text{差室}|^{1/3}\)，与领圈体积趋零矛盾。故所有小旋转都保持实体，亦即全部旋转都保持它。

若 \(N\le5\)，四个平移导数之外，两个旋转导数至多增加一维。对复依赖式取适当实相，必有常数 \(\eta\ne0\) 及水平复向量 \(a\)，使
\[
             \Re(\eta R_d H+a\cdot\nabla H)=0 .
\]
这是因为旋转项的两复系数不全为零，乘相位后取实部可以使 \(R_d H\) 与其共轭所合成的系数不为零。在任一环带上，\(\Re(\eta\lambda)\ne0\) 的高度开稠密。取法导并相除得
\[
       (d\times x+b(t))\cdot\nu=0,\qquad
           b(t)=\frac{\Re(a\lambda(t))}{\Re(\eta\lambda(t))}.
\]
这里 \(b(t)\) 为实水平向量，落在
\(\Re(a/\eta)+\mathbb R\Im(a/\eta)\) 上。于是环处处与同一平面旋转场相切。该场在紧环上的流完整，非固定点的整条旋转圆轨道包含在环内，故连通光滑嵌入环本身即为此圆。圆心的水平投影为 \(d\times b(t)\)，属于同一固定仿射直线或一点。对遗漏的正则高度沿光滑环带取极限。环上一组非共线三点的外接圆随点连续，故圆性与圆心限制延至该环。不同环带的 \(h,\lambda\) 可以不同，关系中的 \(\eta,a\) 仍取同一组常数。
