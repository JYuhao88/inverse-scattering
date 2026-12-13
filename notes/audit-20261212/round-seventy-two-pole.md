# 第七十二轮　临界双模的真实极点偏移、宽度与相位

[上轮二重极点计数](round-seventy-one-phase.md#7恰二重中心的真实外域极点) · [上轮物理放大](round-seventy-one-amplify.md) · [全实相的频率导数](../frequency-jet-mismatch.md)

## 1　可以排除什么

设 \(D,I_n,J_n\) 为三维非空光滑有界连通域，外域连通，闭包包含于固定的 \(B_L\)，\(\bar J_n\subset I_n\)。在每个 \(n\) 上只用同一束 \(e^{ik_n d_n\cdot x}\)，\(k_n>0\)、\(d_n\) 为实单位向量。总场取零 Dirichlet 迹，散射修正满足 Sommerfeld 条件，远幅按 \(e^{ik_n r}/r\) 归一。假设两体在这一束下完整复远幅相同，记为 \(A_n\)。

延用[临界极限](../../experiments/danus/signed-runs/round70-critical/1e1d22365b4cf6f6.md)的屏蔽测度。\(V_X\) 在闭实体上取一，在外域解 \((-\Delta+1)V_X=0\) 且衰减，\(4\pi\mu_X=(-\Delta+1)V_X\)，含体积项。本篇假定
\[
 \begin{gathered}
    \mu_{I_n}\rightharpoonup\mu_D\quad\text{于 }\overline{B_L},
   \qquad \limsup k_n^2\le\lambda=\lambda_2(D)=\lambda_3(D)<\lambda_4(D),\\
    Q_n=I_n\setminus\overline J_n,\qquad
    M_n=\inf_{|b|=1}\|\Re(b U_{J_n})\|_{L^2(Q_n)}\ \longrightarrow\infty.
 \end{gathered}                                                       \tag{1}
\]
谱按重数从一开始。这里要求的是**中心的完整二重性和物理两相都发散**。由[第 71 轮固定中心有限方向障碍](../../experiments/danus/signed-runs/round71-phase-gap/c955d22a63f4493a.md)，\(d_n\) 趋于有限个例外之外的方向时发散条件自动成立。两张移动壁不需共同正则性界，中心也不需实解析、凸性或旋转对称性。

固定 \(R>L\)。考察内障碍物 \(J_n\) 对应的真实外域出射预解算子，体源和观测限制在 \(B_R\setminus\bar J_n\)。在正波数 \(\sqrt{\lambda}\) 附近取能量坐标 \(\tau=z^2\)。[上轮计数证明](../../experiments/danus/signed-runs/round71-phase-poles/062e9614aad7d851.md)已给固定小盘内按留数秩计恰两维，且 \(|\tau-k_n^2|\le C M_n^{-2}\)。本篇给每个极点更强的必要条件。记
\[
            \chi=k_n^2-\Re\tau,\qquad \eta=-\Im\tau .
\]
则
\[
         0<\eta=o(\chi),\qquad 0<\chi=o(M_n^{-2}).                    \tag{2}
\]
所以两枚极点必须都在实验能量的低侧。即使在该侧，宽度若与偏移同阶也不行。相反，宽度也不能任意小。令
\(L_0(t)=1+\log(2+t)/\log(2+\log(2+t))\)，则
\[
              \eta\ \ge\
       \frac{c\,\chi^2 M_n^2}{L_0(1/(\sqrt\chi M_n))^2}.              \tag{3}
\]
第 4 节给出逐个极点随其实际相位变化的加强式。第 5 节将两枚极点合在一起检验，使用共同远场和球面上的极点场。所有结论都只是匹配的必要条件。没有得出一般光滑体的唯一性。

## 2　为什么法导在整座外域能量空间中都变小

[严格偏移事实 79a77688b4eaa3ed](../../experiments/danus/signed-runs/round72-pole/79a77688b4eaa3ed.md) · [审稿 f0ec8c96211dd0f2](../../experiments/danus/signed-runs/round72-pole/verification.json)

以下将 \(n\) 从场和系数中略去，\(t=k^2\) 为实测能量，\(\delta=1/M_n\)，\(\Gamma=\partial D\)。取
\[
 X_n=\{v\in H^1(B_R;\mathbb C):v=0\text{ a.e. on }J_n\}.
\]
取夹层实正交规范基 \(f_i=\Re(c_i U_J)|_{Q_n}\)，\(i=1,2\)，向夹层外补零，则 \(|c_i|\le\delta\)。记 \(W_n=\operatorname{span}_{\mathbb C}\{f_1,f_2\}\)，\(Z_n=X_n\cap W_n^{\perp_{L^2}}\)。沿任意子列还可取子列，使 \(f_i\) 强 \(H^1\) 收敛于中心的第二特征空间的整组基 \(f_i^0\)，且 \(t\to\lambda\)。夹层基态的能量一致小于 \(\lambda\) 一个正数。

### 2.1　弱极限的迹为零

任取 \(X_n\) 中有界列，假设 \(v_n\rightharpoonup v\) 弱于 \(H^1(B_R)\)。下证 \(v\) 在 \(\Gamma\) 的迹为零。这一小步不需完整二重性，只要有一列规范模态在极限给出非零本征函数，且该列的 \(c_i\to0\)。

取 \(V_{J_n}\) 的弱 \(H^1\) 极限 \(V\)。其有界性来自屏蔽能量公式及固定截断。令 \(w_n=1-V_{J_n}\)，\(w=1-V\)。沿用[第 70 轮屏蔽证明](../../experiments/danus/signed-runs/round70-screen/8199038135a27bfb.md)的弱测试，外域同测使
\[
 \Re(c_i U_{J_n})=f_i+\Re(c_i U_{I_n})\to f_i^0
                      \quad\text{局部强于 }H^1 .
\]
这里总场在各自实体内补零，用到了[外体物理稳定性](../../experiments/danus/signed-runs/round69-center/9b94add94ea1cd6c.md)。用 \(w_n\phi\) 测试左边的方程，\(\phi\) 是任意紧支光滑函数。极限给 \((\operatorname{Tr}_\Gamma w)\partial_\nu f_i^0=0\)。由于极限的外场系数已经为零，不需要解析壁上的恒等原理。[光滑壁有限阶论证](../../experiments/danus/signed-runs/round55-counter-phase/6bd9767f74e71dd8.md)在 \(D\) 内侧适用，非零 Dirichlet 模态的法导几乎处处非零，故 \(w\) 在 \(\Gamma\) 的迹为零。又 \((-\Delta+1)w\le1\)，比较 \(D\) 内右端一、零边值的光滑解得
\[
                0\le w(x)\le C\operatorname{dist}(x,\Gamma)
                    \qquad (x\in D).
\]

取固定截断 \(\psi\) 在 \(\bar D\) 邻域恒一、紧支于 \(B_R\)，置 \(b_n=\psi v_n\)。在 \(J_n\) 外以 \(|b_n|^2/(w_n+\rho)\) 测试 \((-\Delta+1)w_n=1\)，\(\rho>0\)。可先截断 \(b_n\) 到有界再取极限。完成梯度平方给
\[
   \int_{B_R}\frac{|b_n|^2}{w_n+\rho}
      \le\int_{B_R} (|\nabla b_n|^2+|b_n|^2).
\]
这里 \(b_n\) 在 \(J_n\) 上为零，\(0\le w_n/(w_n+\rho)\le1\)。先取逐点几乎处处收敛子列，再令 \(\rho\downarrow0\)，得内领圈上 \(\int |v|^2/\operatorname{dist}(x,\Gamma)<\infty\)。几乎每条法线上的绝对连续性迫使迹为零。

### 2.2　两张移动壁共用的法导

写固定大球上的形式
\[
 B_n(\tau)(u,v)=\int_{B_R}(\nabla u\cdot\nabla\bar v-\tau u\bar v)
                      -\langle T(\tau)\operatorname{Tr}u,\operatorname{Tr}v\rangle,
\]
其中 \(T\) 是增大半径方向的精确出射球面 DtN。\(Z_n\) 块在固定盘上一致可逆，见[上轮第 7 节](round-seventy-one-phase.md#72补空间不再有近核)。对 \(v\in Z_n\) 定义
\[
 L_i(v)=B_n(\tau)(f_i,v)
       =\int_{\partial I_n}\Re(c_i q_{I_n})\bar v,\qquad
 q_{I_n}=\partial_\nu U_{I_n},
\]
法向从 \(I_n\) 指向外域。因质量正交且模态的球面迹为零，两交叉块不随 \(\tau\) 改变，\(B_n(\tau)(v,f_i)=\overline{L_i(v)}\)。

事实上 \(\|L_i\|_{Z_n^*}=o(\delta)\)。若不然，取反例单位测试列、\(c_i/\delta\) 的极限与实验收敛子列。固定截断后，\(q_{I_n}dS=(\Delta+t)U_{I_n}\) 在球内 \(H^1\) 的对偶中强收敛为中心壁上的光滑密度。第 2.1 节给测试弱极限在该壁上迹为零，矛盾。另一方面，每个固定 \(n\) 上，\(a\mapsto L_a=\sum a_iL_i\) 单射。若它在 \(Z_n\) 上为零，壁面积分还自动消去 \(W_n\)，因此在整个 \(X_n\) 为零。严格内含容许给定任意光滑外壁迹，得到对应模态的零 Cauchy 数据，矛盾。

## 3　移频和宽度的符号

在极点处取本征态 \(u=f_a+y\)，\(f_a=\sum a_i f_i,\ |a|=1,\ y\in Z_n\)。上轮 Schur 补消元保证可作此规范化。对 \(Z_n\) 中的 \(v\) 有 \(B_n(\tau)(y,v)=-L_a(v)\)。因而
\[
 s=\|y\|_{H^1}>0,\qquad s=o(\delta),\qquad
 t-\tau=-\overline{L_a(y)}=\overline{B_n(\tau)(y,y)}.                 \tag{4}
\]
末项先测试 \(f_a\)，再测试 \(y\)，共轭不能省去。特别有 \(|t-\tau|\le Cs^2\)。

置 \(v_n=y/s\)。任取弱 \(H^1\) 极限 \(v\)。在 \(D\) 外测试要避开可能伸出的细部。取支撑远离 \(\bar D\) 且可至大球边界的光滑 \(\phi\)，改用
\[
                   \phi_n=\phi(1-V_{I_n})/(1-V_D).
\]
它强 \(H^1\) 趋于 \(\phi\)，在 \(I_n\) 中全为零，因此属于 \(Z_n\) 且 \(L_a(\phi_n)=0\) **精确成立**。不能仅用该配对趋零，因为还要除以极小的 \(s\)。于是 \(v\) 在 \(D\) 外满足自由方程与大球的出射条件。由第 2.1 节及外域唯一性，\(v=0\) 于 \(D\) 外，故 \(v_n\) 的大球迹在 \(L^2\) 强趋零。\(T(\lambda)\) 的虚部在球面 \(L^2\) 上有界，\(T(\tau)-T(\lambda)\) 从 \(H^{1/2}\) 到 \(H^{-1/2}\) 的范数趋零，所以
\[
                  \Im B_n(\tau)(v_n,v_n)\to0.
\]

另有 \(\Re B_n(\tau)(v_n,v_n)\ge c>0\)。否则取上极限非正的子列，球面高阶乘子实部为负、低阶迹趋零，故
\[
        \limsup A(v_n)\le0,\qquad
        A(h)=\int_{B_R}(|\nabla h|^2-\lambda |h|^2).
\]
单位 \(H^1\) 规范化与 \(L^2\) 强极限给 \(v\ne0\)。取夹层规范基态 \(g_n\) 向外补零，\(A(g_n)\le-b<0\)，并有 \(g_n\in Z_n,\ L_a(g_n)=0\)。所以 \(A(v_n,g_n)\to0\)。取极限 \(g\)，由 \(|I_n\setminus D|\to0\) 和 \(L^6\) 界知 \(g,v\in H^1_0(D)\)。任意复数 \(c\) 有
\[
                    A(v+c g)\le-b|c|^2,\qquad A(g)<0 .
\]
取 \(c\) 消去 \(D\) 的基态分量，第二特征值的变分原理强迫 \(c=0\)，所以 \(v\) 是第二本征函数。它又与两列极限模态正交，因完整二重性只能为零，矛盾。

由 (4) 得 \(\chi\asymp s^2\)、\(\eta=o(s^2)\)。真实出射极点在下半平面严格成立，于是得到 (2)。并且 \(\|\operatorname{Tr}_{\partial B_R}y\|_2=o(\sqrt\chi)\)。整个过程可沿任意违例子列应用，不要求两个极点的本征向量基一致良态。

## 4　两个实频读数决定极点允许有多窄

[相位与宽度事实 4b64bb9c5e82dffc](../../experiments/danus/signed-runs/round72-pole-phase/4b64bb9c5e82dffc.md) · [审稿 3bd32dcfa2da8f91](../../experiments/danus/signed-runs/round72-pole-phase/verification.json)

仍将极点本征态投影到 \(W_n\) 的系数 \(a\) 规范到长度一。设
\[
 \gamma_i=\int_{Q_n} f_i U_{J_n},\qquad
 \Pi=\sqrt{|\gamma^T a|^2+|\bar\gamma^T a|^2},\qquad
 C=[\Re\gamma,\Im\gamma].
\]
由 \(U_{J_n}=\sum\gamma_i f_i\) 在夹层中精确成立，实矩阵 \(C\) 的最小奇异值为 \(M_n\)。所以 \(\Pi=\sqrt2|C^T a|\ge\sqrt2 M_n\)。令 \(B\) 为在真实验频率 \(k=k_n\) 下、以极点场的大球面迹作为 Dirichlet 值的自由球外出射解的远幅。这不要求把复频极点的远场当成实频型波。令 \(A=A_n\)，\(d=d_n\)。两个相位公式为
\[
 \begin{aligned}
       4\pi B(-d)&=(\tau-t)\gamma^T a+O(\chi^{3/2}),\\
       4\pi B(d)-2ik\int_{S^2}B\bar A
                 &=(\tau-t)\bar\gamma^T a+O(\chi^{3/2}) .
 \end{aligned}                                                       \tag{5}
\]
第二行必须扣除共轭总场的入射球面波贡献。

事实上，逐个用 \(f_i\) 测试极点方程，再对测试函数一侧分部积分，得到
\[
     \int_{\partial I_n} y\,\partial_\nu f_i=(\tau-t)a_i .
\]
这里 \(y\perp W_n\)，夹层内壁迹为零。把 \(U_{J_n}\) 的模态展开取到外壁的法导处，利用同测，得到 \(q_{I_n}=\sum_i\gamma_i \partial_\nu f_i\)。因此有精确的双线性恒等式
\[
 \int_{\partial I_n} y q_{I_n}=(\tau-t)\gamma^T a,\qquad
 \int_{\partial I_n} y \bar q_{I_n}=(\tau-t)\bar\gamma^T a.          \tag{6}
\]
对 \(y/\sqrt\chi\) 用第 2.1 节及 \(q_{I_n}dS\) 的强对偶收敛可知左边都是 \(o(\sqrt\chi)\)。所以 \(\sqrt\chi\,\Pi\to0\)，没有用到 \(C\) 的条件数上界。

取 \(\phi=U_{I_n}\) 或 \(\overline{U_{I_n}}\)。在 \(B_R\setminus\bar I_n\) 上，\(y\) 就是极点解，故
\[
 \int_{\partial I_n} y\partial_\nu\phi
 =\int_{\partial B_R}(y\partial_r\phi-\phi\partial_r y)
         -(\tau-t)\int_{B_R\setminus\bar I_n}y\phi .
\]
体积项含系数后为 \(O(\chi^{3/2})\)。在球面项内把 \(T(\tau)\operatorname{Tr}y\) 换为 \(T(t)\operatorname{Tr}y\) 也是同阶误差。于是可以对实频解在无穷远计算球面项。与入射平面的配对给 \(4\pi B(-d)\)，两个出射修正配对为零。对共轭总场，平面项方向变成 \(d\)，另有出射和入射修正配对 \(-2ik\int B\bar A\)。结合 (6) 得 (5)。

由 \(\|A\|_2\) 一致有界，(5) 给
\[
       \chi\Pi\le C_0\big(|B(-d)|+|B(d)|+\|B\|_2\big).
\]
需要将点值转成 \(L^2\) 下界。球面迹到远幅的第 \(l\) 阶乘数是 \(1/(k i^{l+1}h_l^{(1)}(kR))\)，绝对值至多 \(C(C/l)^l\)。用球谐加法公式，低至 \(N\) 阶的评价范数为 \((N+1)/\sqrt{4\pi}\)，高阶用迹范数 \(O(\sqrt\chi)\) 得
\[
 \|B\|_\infty\le C(N+1)\|B\|_2+C\sqrt\chi(C'/N)^N .
\]
令 \(w=1/(\sqrt\chi\,\Pi)\to\infty,\ N=\lceil4L_0(w)\rceil\)。则 \((C'/N)^N=o(1/w)\)，所以 \(\|B\|_2\ge c\chi\Pi/L_0(w)\)。

最后用 \(h=\operatorname{Tr}_{\partial B_R}u\)，\(k'=\sqrt{\Re\tau}\)，\(B'\) 为在 \(k'\) 取同一迹 \(h\) 的远幅。极点形式取虚部给
\[
      \eta\|u\|_2^2=\Im\langle T(\tau)h,h\rangle
                         = k'\|B'\|_2^2+O(\eta\chi).
\]
选择 \(\Re\tau\) 作中间能量，才使这一误差与未知的 \(\eta\) 成正比。固定球的远幅乘数解析有界，故
\(\|B'-B\|_2=O(\chi^{3/2})=o(\|B\|_2)\)，末步用刚得的下界及 \(\Pi\ge1\)。因 \(\|u\|_2^2=1+O(\chi)\)，得
\[
            \eta=(1+o(1)) k\|B\|_2^2
              \ge \frac{c\,\chi^2\Pi^2}{L_0(1/(\sqrt\chi\,\Pi))^2}.   \tag{7}
\]
利用 \(L_0\) 递增即得 (3)。

## 5　两个极点共同满足的强度等式

[共同强度事实 e110753df8d1ec1e](../../experiments/danus/signed-runs/round72-pole-gram/e110753df8d1ec1e.md) · [审稿 8242d406e717ddb2](../../experiments/danus/signed-runs/round72-pole-gram/verification.json)

这一步可直接在球内取 \(L^2\) 单位极点场，不必知道投影到夹层规范基的长度。两维按下列方式选取。

- 两个相异极点各取一列本征态。
- 一个留数秩二的单极点取两列独立本征态，要求 \(\int_{B_R\setminus\bar J_n}u_1u_2=0\)，不取共轭。这样的列存在，因为投影到 \(W_n\) 是同构，提升实正交基后的双线性型矩阵为 \(I+O(\chi)\)，非退化。
- 一个二阶极点把**同一个本征态取两次**。不将广义本征向量当作第二列。

记相应能量为 \(\tau_j\)，低侧偏移为 \(\chi_j\)。按第 4 节定义各自的球外实频远幅 \(B_j\)，写
\[
 F_j=\frac{4\pi B_j(-d)}{\tau_j-t},\qquad
 G_j=\frac{4\pi B_j(d)-2ik\int B_j\bar A}{\tau_j-t},\qquad
 m_j=\begin{pmatrix}(F_j+G_j)/2\\ (F_j-G_j)/(2i)\end{pmatrix}.
\]
令 \(H=C^TC\)，即 \(\Re U_{J_n},\Im U_{J_n}\) 在夹层的实 \(L^2\) Gram 矩阵。则
\[
                    m_1m_1^*+\overline{m_2m_2^*}=H+o(1).              \tag{8}
\]
误差按矩阵的**绝对范数**趋于零，虽然右端最小特征值 \(M_n^2\) 趋于无穷。特别有不含夹层模态的必要条件
\[
            (|F_1|^2-|G_1|^2)-(|F_2|^2-|G_2|^2)=o(1).                 \tag{9}
\]

### 5.1　无需极点间距下界

证明时先将球内本征态改回投影规范，系数为单位列 \(a_j\)。设 \(v_j=C^T a_j\)。由 (5)、(6)，有
\[
 \sqrt{\chi_j}|v_j|\to0,\qquad m_j=v_j+O(\sqrt{\chi_j}).
\]
改回球内规范只乘 \(1+O(\chi_j)\)，所以两种规范都有 \(m_jm_j^*=v_jv_j^*+o(1)\)。

关键的双线性估计是
\[
               |a_1^T a_2|\le C_0\sqrt{\chi_1\chi_2}.                \tag{10}
\]
不同极点时，用对应的两个极点方程互相测试并相减，不取共轭。球面算子在实球谐基中对角，故双线性对称。得到
\[
 (\tau_1-\tau_2)\int_{B_R}u_1u_2
       =-\int_{\partial B_R}
                  \bigl[(T(\tau_1)-T(\tau_2))h_1\bigr]h_2 .
\]
差商由解析导数界一致控制。球面迹各有 \(O(\sqrt{\chi_j})\) 的 \(H^{1/2}\) 界，体内再减去 \(\int y_1y_2\) 即得 (10)。留数秩二单极点情形由选列条件直接得到。

二阶极点 \(\tau_*\) 处，记真实球内预解算子的 Laurent 负次系数为 \(C_{-2},C_{-1}\)。[上轮消元](../../experiments/danus/signed-runs/round71-phase-poles/062e9614aad7d851.md)给出本征线恰为 \(C_{-2}\) 的像。取体源 \(b\) 使 \(C_{-2}b=u\)，置 \(w=C_{-1}b\)。比较 Laurent 系数得
\[
 B_n(\tau_*)(w,\cdot)+B_n'(\tau_*)(u,\cdot)=0.
\]
取测试 \(\bar u\)，第一项由双线性对称性为零，得到 \(\int u^2=-\int h\,T'(\tau_*)h=O(\chi)\)。因此同一列重复时也满足 (10)。

### 5.2　不要求两实相的条件数受控

记 \(J(x_1,x_2)^T=(-x_2,x_1)^T\)，\(a=a_1\)。\(Ja,\bar a\) 为厄米正交规范基。可写
\[
      a_2=\alpha Ja+e\bar a,\quad e=a_1^Ta_2,\qquad
      |\alpha|^2=1-|e|^2.
\]
令 \(w=C^TJa\)，则 \(v_2=\alpha w+e\bar v_1\)，且充分大 \(n\) 时
\(|w|\le 2(|v_2|+|e||v_1|)\)。所以 \(v_2v_2^*-ww^*\) 的范数至多为常数乘
\[
    |e||v_1||v_2|+|e|^2(|v_1|^2+|v_2|^2)=o(1) .
\]
最后用 (10) 与 \(\sqrt{\chi_j}|v_j|\to0\)。将
\(aa^*+\overline{(Ja)(Ja)^*}=I\) 左右乘实矩阵 \(C^T,C\)，即得 (8)。

若 \(m_j=(X_j,Y_j)^T\)，则 \(|F_j|^2-|G_j|^2=4\Im(X_j\bar Y_j)\)。由 (8) 的虚部得 (9)。二阶极点时 \(H=2\Re(m_1m_1^*)+o(1)\)，主项行列式为 \(4\Im(X_1\bar Y_1)^2\)。因 \(\lambda_{\min}(H)=M_n^2\)，此时
\[
         \big||F_1|^2-|G_1|^2\big|=(2+o(1))\sqrt{\det H}.
\]
所以二阶极点的后向读数与经入射球面波校正的前向读数不能等强，差的绝对值至少按 \(M_n^2\) 量级发散。

### 5.3　与旧频率导数恒等式的关系

在固定每对几何与方向的前提下，令 \(W\) 为 \(A_{J_n}-A_{I_n}\) 在 \(t=k_n^2\) 处的能量导数。由[旧的频率导数公式](../frequency-jet-mismatch.md)并结合不取共轭的双线性配对有
\[
 \operatorname{tr}H=4\pi W(d)-2ik\int W\bar A,\qquad
 H_{11}-H_{22}+2iH_{12}=4\pi W(-d).
\]
具体地，外域原场差为零，故导数差为齐次出射解，振幅 \(W\)，在 \(\partial I_n\) 的值为 \(\dot U_{J_n}\)。夹层中 \((-\Delta-t)\dot U_{J_n}=U_{J_n}\)，分别配 \(U_{J_n},\bar U_{J_n}\)，再用外侧 Green 公式即得。这里没有要求对邻近频率也给定同测。新结论是第 5 节的两极点读数之和以绝对小误差重建 \(H\)，并在取虚部后留下独立于 \(H\) 的检验。

本篇三项原生结果均经 Danus 独立 AI 文字审查，未作 Lean 内核验证。极点本征态、球面迹或频率导数需由候选几何另算，单束远场读数本身不直接给出这些数据。若两极点同时满足全部条件，本篇没有证明它们能或不能产生精确同测。
