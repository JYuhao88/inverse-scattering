# 第 126 轮　三室极限中一次实相切割的频移与传递

[三室和第四谱隙](round-125.md) · [真实相的正锥](round-125-three.md) · [双模的相角能量](round-sixty-one-volume.md)

## 1　从原题取出的输入

取 \(k=1\)。考虑[第 125 轮三室稿 §§5.1–5.3](round-125-three.md)的序列，允许互不包含，取其中一个切割标号。即在 \(\lambda_2(K)<\lambda_3(K)=1\) 的极限容器问题中，有固定的单体容量缺口，方向避开该稿 §5.2 所列有限条轴并留在紧集。选定三室子列后省略序号。用 \(\mathcal L\) 记移动容器，\(r=1-\lambda_3(\mathcal L)\)，用 \(\Omega\) 记实际差室。以下只用这些输入。

* \(\Omega\) 连通，\(\lambda_1(\Omega)=1-\delta,\ 0<\delta\le Cr\to0\)，\(\lambda_2(\Omega)=\lambda_3(\Omega)=1,\ \lambda_4(\Omega)\ge1+c_0\)。
* \(\psi\) 是正单位首模，\(U=(f,g)\) 是实际场两条实列的质量正交归一换基。三列均属 \(H^1_0(\Omega)\)。按零延拓并固定实平面中的坐标，\(f,g,\psi\) 强 \(H^1\) 趋于三个支撑几乎不交的非负单位首模 \(e_1,e_2,e_3\)。令
  \[
      R=|U|,\qquad L=\int_\Omega\psi R,\qquad
       0<L\le C\exp(-c/\sqrt r).
  \]
  此处 \(L\) 只表示重叠量，\(U\) 的坐标不再是原始物理振幅。

取 \(b=(\cos\beta,\sin\beta)\)，\(0<\beta<\pi/2\)，以及
\[
    y=b\cdot U,\qquad z=b^\perp\cdot U,\qquad
    b^\perp=(-\sin\beta,\cos\beta),\qquad
    \Omega^\pm=\{\pm y>0\}.
\]
这里 \(\Omega^-\) 是承接隐藏室的**实际**负侧。置 \(\theta=\arg(f+ig)\)，
\[
   \kappa=\int_\Omega R^2|\nabla\theta|^2,\qquad
   \Delta_+=\lambda_2(\Omega^+)-1 .
\]
角度只按圆周值使用，零点的能量按零计。下面证明
\[
 \boxed{\quad
    c\,\frac{\kappa^2}{\delta L^2}
       \le\Delta_+
       \le \frac{(1+o(1))\kappa}{2\pi\cos\beta\sin\beta},\qquad
           0<\kappa\le\delta L^2 .
       \quad}                                                       \tag{1}
\]
还给出不需角能量上下同阶的标量二阶展开，见 (11)。负侧两列的传递则满足
\[
    \|y^-\|_2\asymp L,\qquad
    \|z-\tau y\|_{H^1(\Omega^-)}\le C\sqrt{\Delta_+},\qquad
                        |\tau|\le C .                              \tag{2}
\]
常数可在任意固定的闭子区间 \(0<\beta_0\le\beta\le\beta_1<\pi/2\) 上统一。与第 125 轮仅得 \(\Delta_+\) 指数小相比，(1) 直接给出相对于实际重叠平方的额外因子 \(\delta\)，(2) 给出隐藏室内相对于小振幅 \(L\) 的秩一估计。不用管道截面或两室之间的固定分隔面。

## 2　角变量和第一扇区的两列

记 \(Q(u,v)=\int_\Omega(\nabla u\cdot\nabla v-uv)\)，省略第二变量时取平方型。设 \(\mathcal H\) 是 \(H^1_0(\Omega)\) 中按质量正交于 \(\psi,y,z\) 的空间。由第四谱隙，\(Q\) 在 \(\mathcal H\) 上是与 \(H^1\) 一致等价的内积，以下其范数记为 \(\|\cdot\|_Q\)。写 \(P_>\) 为删去这三列的质量正交投影。

由[第 61 轮 §2](round-sixty-one-volume.md)的角能量公式，对连续分段光滑的周期 Lipschitz 函数 \(F,G\) 有
\[
  Q(RF(\theta),RG(\theta))=
       \frac{\kappa}{2\pi}\int_0^{2\pi}(F'G'-FG)\,dt .              \tag{3}
\]
这里两列没除以 \(\sqrt2\)，因而 \(\kappa\) 与左侧都取该轮的两倍。可用 \(f,g\) 乘光滑角函数交叉测试得 \(R^2|\nabla\theta|^2dx\) 的角推前为均匀测度，再由同侧测试并极化得 (3)。齐次一次 Lipschitz 角映射保留零迹。因 \(f,g\) 独立，\(\kappa>0\)，否则一个非零小球内两相成比例。取 \(F=1\) 或 \(F=|\cos(t-\beta)|\) 得
\[
    \|P_>R\|_Q^2=\delta L^2-\kappa,\qquad
    \|P_>|y|\|_Q^2=\delta\langle\psi,|y|\rangle^2 .
                                                                    \tag{4}
\]
更一般地
\[
 Q(|b\cdot U|,|b'\cdot U|)
            =-\frac{2\kappa}{\pi}|\det(b,b')| .                    \tag{5}
\]
确实 \((\partial_t^2+1)|\cos(t-\beta)|\) 是两个对径零点上权二的原子测度。对非单位向量由齐次性补齐。因而即使 \(L\) 已很小，仍可按不同方向给出更紧的上界
\[
     \kappa|\det(b,b')|
       \le \pi\delta\langle\psi,|b\cdot U|\rangle
                      \langle\psi,|b'\cdot U|\rangle .
\]
这是将 (4) 的第二式用于两列并以 \(Q\) 在高模上作 Cauchy 估计。

取弧 \((\beta-\pi/2,\beta+\pi/2)\)。在端点和两中间点 \(0,\pi/2\) 上分别规定
\[
      F_1=(0,1,0,0),\qquad F_2=(0,0,1,0).
\]
每段按 \(F''+F=0\) 插值，弧外取零并作周期延拓。\(H_i=RF_i(\theta)\) 非负，属于 \(H^1_0(\Omega^+)\)，因其在补零后连续、在正室外为零，可截去小正水平再逼近。实际场两列由光滑壁解切出，故有此连续性。仅用抽象 Dirichlet 模时，也可用 \(|H_i|\le C y^+\) 的支配和零迹。每段长 \(s\)，端值 \(A,B\) 的能量积分是 \((A^2+B^2)\cot s-2AB/\sin s\)。从而有精确矩阵
\[
   \big(Q(H_i,H_j)\big)_{i,j=1}^2
       =\frac{\kappa}{2\pi}
          \begin{pmatrix}\tan\beta&-1\\-1&\cot\beta\end{pmatrix},
        \qquad \cos\beta\,H_1+\sin\beta\,H_2=y^+ .                 \tag{6}
\]
因两室极限，\(H_1,H_2\) 依次强二范数趋于 \(e_1,e_2\)，质量矩阵为 \(I+o(1)\)。极小极大给出 (1) 上界。

每个符号分支给一个支撑于该分支的首模，首值一。分支总数若超过二，取两支组合正交掉 \(\psi\) 就得到在第三支消失的第二模，不可能。故正负侧各连通。由 (6)，若负侧第二值也趋一，则两侧合给四个近临界模。精确地，对充分晚的项有
\[
                        \lambda_2(\Omega^-)\ge1+c_0 .             \tag{7}
\]
因为切开后的第四值至少是未切的第四值，而正室已占据其中两个严格较小的位置，负室首模再占一个。

## 3　正锥内的负部泄漏按方向近似线性

记 \(y_b=b\cdot U,\ \ell_b=\|y_b^-\|_2,\ t_b=y_b^-/\ell_b,\ a_b=\langle\psi,y_b^-\rangle\)。此节也允许非单位 \(b\) 落在开正象限的固定紧集内。则
\[
   \ell_b\asymp L,\qquad
   \|t_b-\psi\|_{H^1}\le C(\sqrt\delta+L),\qquad
   \ell_b=b\cdot\gamma+O((\delta+L^2)L) .                         \tag{8}
\]
其中 \(\gamma\in\mathbb R^2\) 可对各方向取同一个，\(|\gamma|\asymp L\)，任一 \(\gamma/L\) 的极限位于闭正象限。未要求两坐标同阶。

首先，\(t_b\) 的能量为零，故 \(\|P_>t_b\|_{H^1}\le C\sqrt\delta\)。其任一二范数极限非负，并与 \(y_b^+\) 的极限正交，后者在前两室严格正。故 \(t_b\to e_3\)，\(\langle\psi,t_b\rangle\to1\)，其中方向可先取收敛子列。于是
\[
       \ell_b\le2a_b=\langle\psi,|y_b|\rangle\le |b|L .
\]
再取 \(b_\pm=b\pm t b^\perp\)，\(t>0\) 足够小并固定，使两者仍在开正象限内的固定紧集。在 \(A_b=\{y_b<0\}\) 上有
\[
             |b^\perp\cdot U|\le t^{-1}(y_{b_+}^-+y_{b_-}^-) .
\]
从而 \(\|U\|_{L^2(A_b)}\le C L\)。\(t_b\) 对两条真实列的质量投影系数均为 \(O(L)\)。结合高模估计、单位质量及首模正性得
\[
       \|t_b-\psi\|_{H^1}\le C(\sqrt\delta+L),\qquad
             a_b=\ell_b(1+O(\delta+L^2)).
\]

令 \(\zeta=\delta+L^2\)。对任何两个这样的方向 \(b,d\)，有
\(\|\psi\|_{L^2(A_d^c)}+\|t_b\|_{L^2(A_d^c)}\le C\sqrt\zeta\)。
在 \(A_b\cap A_d\) 上相加负部没有误差，其余损失由 Cauchy 控制，故
\[
       0\le a_b+a_d-a_{b+d}\le C\zeta(\ell_b+\ell_d).
\]
取 \(b_+,b_-\) 为这两方向，由它们构成一致非退化的基底，
\(L\le C(a_{b_+}+a_{b_-})\)，故 \(a_b\ge cL\)。

固定 \(b_0=(1,1)/\sqrt2\)，置 \(\gamma=-\int_{A_{b_0}}\psi U\)。则 \(a_b-b\cdot\gamma\) 是两项之和，即 \(A_{b_0}^c\) 上的 \(\psi y_b^-\) 积分，及 \(A_{b_0}\) 上的 \(\psi y_b^+\) 积分。第一项至多 \(C\zeta L\)。第二项仅在 \(A_b^c\) 才有贡献，而在 \(A_{b_0}\) 上 \(y_b^+\le t^{-1}y_{b_0-tb}^-\)，缩小固定 \(t\) 即可保证 \(b_0-tb\) 在开正象限内。再用同一估计得 (8)。对每个固定开正象限方向 \(b\) 均有 \(b\cdot\gamma\ge c_b L\)，这给出所述极限约束。

## 4　沿真实节面切割后的标量方程

取单位 \(b\)，简写 \(a=\|y^+\|_2\)，\(\ell=\ell_b\)，
\[
     p=y^+/a,\quad n=y^-/\ell,\quad
     w=\ell p+a n,\qquad
     \mathcal V=H^1_0(\Omega^+)\oplus H^1_0(\Omega^-).
\]
按零延拓，\(\mathcal V\) 是 \(H^1_0(\Omega)\) 的闭子空间。\(y=ap-\ell n,\ w\) 是切开后 \(Q\) 的正交归一零模，因而 \(Q(w,\mathcal V)=0\)。由 (8) 及 \(\|U\|_{L^2(\Omega^-)}\le CL\)，
\[
      \langle\psi,w\rangle=1+O(\delta+L^2),\quad
      |\langle z,w\rangle|\le C L,\quad
                     \|P_>w\|_Q\le\sqrt\delta .                     \tag{9}
\]
最后一式用 \(Q(w)=0\)。

令
\[
     S=\min\{Q(h):h\in\mathcal H,\ z+h\in\mathcal V\},
          \qquad \chi=\arg\min,\qquad
     \mathcal Z=\mathcal H\cap\mathcal V .
\]
存在可行元。事实上取 \(v=-\sin\beta H_1+\cos\beta H_2\)，其极限与 \(z\) 一致。减去 \(cw\)，\(c=\langle v,\psi\rangle/\langle w,\psi\rangle=o(1)\)，再减去 \(y\) 分量，所得列的 \(z\) 系数为 \(1+o(1)\)。同除以该系数即可写成 \(z+h\)，\(h\in\mathcal H\)。由 (6) 及零模性质，这也给 \(S\le C\kappa\)。可行集是 \(\mathcal Z\) 的闭仿射平移，故极小元唯一，\(Q(\chi,\mathcal Z)=0\)。

定义
\[
  \sigma=\langle z+\chi,w\rangle,\quad
  u_0=z+\chi-\sigma w,\quad
  m_0=\|u_0\|_2^2=1+\|\chi\|_2^2-\sigma^2,\quad
  Th=h-\langle h,w\rangle w\quad (h\in\mathcal Z).
\]
从 (9) 与 \(S\le C\kappa\) 得 \(|\sigma|\le C L,\ m_0=1+O(L^2)\)。
在以 \(Q\) 为内积的 \(\mathcal Z\) 中定义非负有界自伴算子 \(B\) 和向量 \(g_0\)，满足
\[
         Q(Bh,k)=\langle Th,Tk\rangle,\qquad
         Q(g_0,h)=\langle u_0,Th\rangle .
\]
有 \(\|B\|\le1/c_0\)。因 \(\langle u_0,Th\rangle=\langle\chi,h\rangle-\sigma\langle w,h\rangle\)，由 (9) 得
\[
                     d_0=\|g_0\|_Q^2\le C(S+\delta L^2)
                                             \le C'\delta L^2 .
\]

**精确式及二阶展开。** 记 \(\epsilon=\Delta_+\)。则
\[
       S=\epsilon m_0+
            \epsilon^2 Q((1-\epsilon B)^{-1}g_0,g_0),               \tag{10}
\]
\[
       \boxed{\qquad
       \epsilon=\frac{S}{m_0}-\frac{d_0 S^2}{m_0^3}
                               +O(d_0 S^3)=(1+O(L^2))S .
       \qquad}                                                     \tag{11}
\]
这里保留实际的 \(m_0\)。用一替代它时未必还能辨认第二项。

证明如下。任意 \(v\in\mathcal V\) 先减去适当的 \(w,y\) 分量使之正交于 \(\psi,y\)，再减去 \(z+\chi\) 的适当倍数使其正交于 \(z\)。故在切割空间的 \(y,w\) 正交补上，每个元唯一写成 \(a' u_0+Th\)，其中 \(h\in\mathcal Z\)。唯一性由 \(w\) 有非零 \(\psi\) 系数及 \(z+\chi\) 的 \(z\) 系数为一得到。能量是
\[
                         (a')^2 S+Q(h).
\]
该正交补上的最小移位值由 (6)–(7) 知为 \(\epsilon<c_0\)，故相应本征元必有 \(a'\ne0\)。取 \(a'=1\)。分别用 \(Tk\) 和 \(u_0\) 作测试，得
\[
       h=\epsilon(1-\epsilon B)^{-1}g_0,\qquad
            S=\epsilon(m_0+Q(g_0,h)).
\]
这给出 (10)。逆算子与恒等的差范数至多 \(C\epsilon\)，于是 \(S=\epsilon m_0+\epsilon^2 d_0+O(\epsilon^3d_0)\)，反解即 (11)。切开后正室首值单纯，故 \(\epsilon>0\)。

## 5　节面上的横向代价

令 \(\mathcal D=\operatorname{dist}_{H^1_0(\Omega)}(z,\mathcal V)\)，以全 \(H^1\) 范数度量。则
\[
   \frac{2\kappa}{\pi\sqrt{\delta+\delta^2}\langle\psi,|y|\rangle}
                 \le \mathcal D,\qquad
     c\mathcal D^2\le S\le C\mathcal D^2.                           \tag{12}
\]
这不需要节面是光滑界面。确实非负泛函
\(\Lambda(\varphi)=-Q(|y|,\varphi)\)
定义在 \(H^1_0(\Omega)\) 上，正性由正负部截断得出。在 \(\mathcal V\) 上它恒等于零。对 \(v\in\mathcal V\)，\(|v|\in\mathcal V\)，故
\[
 \Lambda(|z-v|)=\Lambda(|z|)=2\kappa/\pi
\]
由三角不等式及 (5) 可知。另一方面，按首模、高模分解并用 (4) 得
\[
 \big|\Lambda(\varphi)\big|
 \le \langle\psi,|y|\rangle
       \big(\delta|\langle\psi,\varphi\rangle|+
                                  \sqrt\delta\,\|P_>\varphi\|_Q\big)
 \le \sqrt{\delta+\delta^2}\langle\psi,|y|\rangle\|\varphi\|_{H^1}.
\]
用 \(\varphi=|z-v|\) 得第一式。此处只用取绝对值保持单列一阶范数。

由 \(z+\chi\in\mathcal V\)，有 \(\mathcal D\le C\sqrt S\to0\)。反向，取 \(v\in\mathcal V\) 距 \(z\) 至多 \(2\mathcal D\)，按 §4 构造可行元。从 \(v\) 减去的 \(w,y\) 系数均为 \(O(\mathcal D)\)，余下的 \(z\) 系数为 \(1+O(\mathcal D)\)。所得高模一阶范数至多 \(C\mathcal D\)，即得 (12)。结合 (11) 及 \(\langle\psi,|y|\rangle\le L\) 证明了 (1)。

现在看隐藏室的传递。记 \(u_0^-=u_0|_{\Omega^-}\) 为限制，此处上标不表示负部。它在负室零迹，且因 \(u_0\perp y,w\) 也有 \(u_0^-\perp n\)。由 (7) 及正室上 \(Q\ge0\)，
\[
      c\|u_0^-\|_{H^1}^2\le Q_{\Omega^-}(u_0^-)\le Q(u_0)=S .
\]
在负室 \(w=-a y/\ell\)，所以
\[
       \left\|z+\frac{a\sigma}{\ell}y\right\|_{H^1(\Omega^-)}
          \le \|u_0^-\|_{H^1}+\|\chi\|_{H^1}\le C\sqrt S .
\]
由 (8) 及 \(\sigma=O(L)\)，这就是 (2)。特别是割面上的横向代价不仅控制正室第二值，还控制负室中两条真实列的角偏差。该误差除以负室振幅 \(L\) 后至多 \(C\sqrt\delta\)，不需比较 \(\delta\) 和 \(L\) 谁更小。

## 6　任意位于负室的中间截面

设 \(\mathcal T:H^1(\Omega^-)\to\mathscr Y\) 为到实 Hilbert 空间的线性读取，范数至多 \(A\)。允许随项改变。由 (2)，以 \(f,g\) 为两列的矩阵 \(M_{\mathcal T}\) 满足
\[
      s_1(M_{\mathcal T})\le C A L,\qquad
      s_2(M_{\mathcal T})\le C A\sqrt{\Delta_+},\qquad
      s_1s_2\le C A^2 L\sqrt{\Delta_+}.                           \tag{13}
\]
其中 \(s_1\ge s_2\) 为奇异值。确实 \(\|y\|_{H^1(\Omega^-)}=\sqrt2\ell\)，而同一条 \(z-\tau y\) 对全部读取都有效。可以同时取几个不相交的截面，或取同一个截面上的几种测试。

例如一组直截面 \(S_i\) 各有厚度 \(t_i\le1\) 的单侧法向柱 \(S_i\times(0,t_i)\) 在负室中，截面本身取内迹。若柱子重叠次数至多 \(N\)，则
\[
            \mathcal T v=(\sqrt{t_i}\,v|_{S_i})_i,\qquad
            \mathscr Y=\bigoplus_i L^2(S_i)
\]
可取 \(A\le C\sqrt N\)，由一维迹不等式
\(t_i\|v(0)\|_2^2\le 2\|v\|_2^2+2t_i^2\|\partial_s v\|_2^2\)
逐柱相加即得。柱截形状与宽度无需统一。若有两个单位长度的截面测试，在此加权下给出归一列矩阵的行列式绝对值至少 \(D_*>0\)，则
\[
          \Delta_+\ge c D_*^2/(N^2 L^2),\qquad
          D_*\le C N\sqrt\delta\,L^2 .
\]
另一种读取是 \(v\mapsto Q_{\Omega^-}(v,\varphi_i)\)，其范数由测试的一阶范数控制。若测试仅遇到实际壁的光滑单片、远离其余边界及内部节面，Green 公式给出真实法导的配对。没有这种支撑条件时它仍是体内读取，不能直接当作公开壁通量。

若取原始物理场的实虚列，设该场在 \(\Omega\) 的质量奇异值为 \(M\ge m>0\)，则 (13) 末式的右侧要再乘 \(Mm\)，第二式的右侧至多再乘 \(M\)。这来自二阶外积与矩阵范数。未对原始两列的条件数作限制。

## 7　隐藏室的外壁正迹迫使正室保留容量

以下回到实际场，恢复序号 \(j\)。用 \(I_j\) 表示切割标号的实体，\(V_{\bar I_j}\) 为平衡势，\(w_j^I=1-V_{\bar I_j}\)，取局部弱 \(H^1\) 极限 \(w^I\)。设 \(\Gamma=\partial K\)，\(S_I=\{w^I|_\Gamma>0\}\)。按第 125 轮三室稿 §5，\(S_I\) 的平衡测度质量至少为固定缺口 \(\eta\)，且几乎全邻接第三室的正则外壁。记其法导为 \(\partial_\nu e_3\)，它在这些片上为同一非零常数乘极限全域模的法导。记 \(q=\partial_\nu U_K^d\) 为极限容器外场的两列法导。

在固定正锥方向下，\(\Omega_j^+\) 在这些正则片的充分小固定邻域内体积为 \(O(r_j)\)，归一场 \(y_j^+\) 的最大值指数小。这是第 125 轮三室稿 §5.1 的 Hardy 估计和分层。这里证明对同一个正室，仍有正面积的 \(S_*\subset S_I\) 满足
\[
   \liminf_{j\to\infty}
       \operatorname{cap}\!\left(\overline{\Omega_j^+\cap B_\rho(x)}\right)
         \ge c\rho                                                     \tag{14}
\]
对 \(S_*\) 的每个面积密度点 \(x\) 和所有充分小的固定 \(\rho>0\) 成立。允许先取一次系数极限子列。若在任何正面积上均无第 125 轮所述的常系数匹配，可取 \(S_*=S_I\) 至零测集。此时还有
\[
           \operatorname{cap}\big(\overline{I_j\cup\Omega_j^+}\big)
                      \longrightarrow\operatorname{cap}(\bar K).        \tag{15}
\]
这里先固定小球、再取序列下极限，未声称小球可随序列任意收缩。

**迹的消失。** 写 \(U_j=D_j^\top(U_{I_j}-W_j)\)，其中 \(U_j=(f_j,g_j)\)，\(W_j\) 是补零的公共外场。设 \(d'_j=\ell_j+|D_j b|\)，取子列使 \(\ell_j/d'_j\to\alpha,\ D_jb/d'_j\to B\)，\(\alpha+|B|=1\)。对任一局部 \(H^1\) 有界、在 \(\Omega_j^+\) 几乎处处为零的实列 \(v_j\)，设 \(v_j\rightharpoonup v\)。则
\[
         w^I v(\alpha\partial_\nu e_3+B\cdot q)=0
                                    \quad\text{在 } S_I .             \tag{16}
\]
确实先截断 \(v_j\) 到 \([-1,1]\)，由局部二范数强收敛可识别截断后的弱极限，截断不改变迹的零集。取正则片附近光滑紧支测试 \(\varphi\)。将 \(\varphi w_j^I v_j\) 代入 \(b\) 所对应的完整物理方程，除以 \(d'_j\)。乘积有界于 \(H^1\)，且在 \(I_j\) 上为零，因实体光滑可作测试。正部一项**严格为零**，因为测试在其正集为零，梯度在那里也为零。故
\[
 Q\left(-\frac{\ell_j}{d'_j}t_b+
               \frac{D_jb}{d'_j}\cdot W_j,\ \varphi w_j^I v_j\right)=0
\]
在整个空间上成立。由 (8)，\(t_b\to e_3\) 强于 \(H^1\)，而公共场补零后局部强趋于 \(U_K^d\)。测试由二范数收敛识别弱极限，内外分部积分即得 (16)。

取 \(S_*\) 为 \(S_I\) 中括号非零的部分。若其面积为零，任一系数独自非零时违反法导有限阶，二者均非零则在整个 \(S_I\) 给出同一个实相的常系数匹配，违反第 125 轮三室稿 §5.2 的有限轴排除。故 \(S_*\) 有正面积，且每个这样的 \(v\) 在其上迹为零。

**容量推论。** 用牛顿核 \(1/|x|\)。固定 \(x,\rho\) 并取实现 (14) 下极限的子列。选取闭集 \(\overline{\Omega_j^+\cap B_\rho(x)}\) 的平衡势 \(P_j\)，其齐次一阶能量为容量的 \(4\pi\) 倍。该闭集在球内，故能量一致有界。取弱极限 \(P\)。对 \(1-P_j\) 乘一个在半径 \(\rho/2\) 内为一、支于该球的截断，所得列满足 (16)，故 \(P\) 在 \(S_*\cap B_{\rho/2}(x)\) 上迹为一。局部缩放迹不等式及全空间 Sobolev 不等式给
\[
   c\rho^2\le\int_{\Gamma\cap B_{\rho/2}(x)}P^2\,dS
      \le C\big(\rho^{-1}\|P\|_{L^2(B_\rho(x))}^2+
                               \rho\|\nabla P\|_2^2\big)
      \le C'\rho\|\nabla P\|_2^2 .
\]
这里首式用密度点性质。弱下半连续性给 (14)。对 (15)，改取 \(\overline{I_j\cup\Omega_j^+}\) 的平衡势并以 \(1-P_j\) 作同一测试。若 \(S_*=S_I\) 至零测集，极限 \(P\) 在 \(S_I\) 上迹为一，在余下外壁也为一，因为 \(0\le1-P_j\le w_j^I\)。故其能量至少为 \(4\pi\operatorname{cap}(\bar K)\)，上界由移动容器给出。该结论对每个系数子列成立。

**还可截去极小振幅。** (14)–(15) 中的 \(\Omega_j^+\) 均可替换为
\(\{y_j>(d'_j)^2\}\)。确实对固定小正则壁盒取非负截断 \(\xi\)，在测试支撑上恒为一。令 \(s=(d'_j)^2\)，用 \(\xi\min(y_j^+,s)\) 测 \(y_j\) 的方程。交叉项按原函数
\(\int_0^{y_j^+}\min(t,s)\,dt\le s y_j^+\)
分部，得
\[
    \int \xi|\nabla\min(y_j^+,s)|^2
       \le s\int(\xi+|\Delta\xi|)y_j^+=o(s).
\]
末步因盒内正部强二范数趋零，截断可选支于稍大正则盒。现在 (16) 的测试仅在 \(y_j>s\) 上为零，余下正部配对可换成 \(\min(y_j^+,s)\) 的配对，除以 \(d'_j\) 后仍为 \(o(1)\)。这里 \(d'_j\to0\) 由上轮放大界和 (8) 得出。后续证明不变。

**边界。** 本稿控制同一个真实相正负侧之间的谱关系，允许实际节面和传播路径随几何改变。未证明 \(\kappa\) 对 \(\delta L^2\) 有统一正比例下界，也没有从单束行波推出必有一个负室内截面的两路信号超过 (13)。尤其 (14) 允许开集体积趋零而容量不趋零。以上均为书面推导，未作 Lean 或数值核验。
