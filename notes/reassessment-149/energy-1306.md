# 第 1306 轮　折回壁压的实变分检验与两件复压缩的自动等号

[1304 镜像](mirror-1304.md) · [1305 实荷](real-1305.md) · [1287 差室计数](probe-1287.md) · [536 远场收缩](joint-536.md)

固定原题的 \(k,d\) 和一对待检几何。先说明为什么只在室模空间内做复单层方程的 Galerkin 检验会给假阳性。再给出取实相、先在全壁消去另一相的自伴检验。后者的二阶实矩阵差只有两种可能，同测时为零，不同测时严格正定。即使任一实体内部有 \(k^2\) 的 Dirichlet 共振，结论也成立。文末给出至多两列实探针和有限子空间的严格排除办法。

强制化、Schur 补和变分投影用常规方法。此处针对单束的部分是两侧压缩完全一致的原因，包括隐藏口袋的交叉项，以及**任一实相取等即两实相同时取等**。这些结论不保证每对不同几何都有严格差。

## 一　几何与实壁压空间

取不同的合法体 \(D_1,D_2\)，假设 \(D_1\cap D_2\) 含非空开球。用 [1287 §一](probe-1287.md) 的几何记号
\[
 \Gamma_i=\partial D_i,\quad X_i=\mathbb R^3\setminus\bar D_i,\quad
 G=(X_1\cap X_2)_\infty,\qquad Q_i=X_i\setminus\bar G,
\]
\[
 A_i=\Gamma_i\setminus\partial G,\qquad
 E_i=(\Gamma_{3-i}\cap\partial G)\setminus\Gamma_i .
\]
要求公开交线为空或为有限条光滑横交闭曲线，各非空室 \(Q_i\) 有界 Lipschitz，除零面积的棱外由 \(A_i,E_i\) 围成。包括严格嵌套 N 和满足这些条件的交叉 X，允许隐藏口袋。严格嵌套 \(D_1\Subset D_2\) 时 \(Q_2=\varnothing\)。不要求已知同测。下文 Γ 上的密度作空间分布时均乘相应面元。

设 \(L=\Delta+k^2\)。每侧取实 \(u_i\in H^1_0(Q_i)\)，\(Lu_i=0\) 于室内，弱室外法导在整边界属 \(L^2\)。空侧记零。取
\[
 w_i|_{A_i}=-\partial_{n_{Q_i}}u_i,\qquad
 w_{3-i}|_{E_i}=\partial_{n_{Q_i}}u_i .
\]
这样每张真壁恰好计一次。写 \(W\) 为所有 \(w=(w_1,w_2)\) 的实线性空间，
\(\mathcal X_i=H^{-1/2}(\Gamma_i;\mathbb R)\)，\(\mathcal X=\mathcal X_1\oplus\mathcal X_2\)。W 是 \(\mathcal X\) 的有限维子空间。不需假设全部室模都有 \(L^2\) 法导，只用上述子空间。以波浪号表示向室外补零，有
\[
  L\widetilde u_i=1_{A_i}w_i-1_{E_i}w_{3-i},\qquad
  L(\widetilde u_1-\widetilde u_2)=w_1-w_2 .                        \tag{1}
\]

令 \(U_i\) 为真实总场、实体补零，\(q_i=\partial_{\nu_i}U_i\)，法向从实体指向流体。记 \(q=(q_1,q_2)\)，对 \(b=(b_1,b_2)\in\mathbb R^2\) 设 \(P_b z=\Re[(b_1-i b_2)z]\)。则
\[
 \boxed{\quad D_1,D_2\ \text{同测}
       \ \Longleftrightarrow\ P_b q\in W\ \text{对某个 }b\ne0
       \ \Longleftrightarrow\ P_b q\in W\ \text{对所有 }b .\quad}   \tag{2}
\]
同测时取 \(u_i=P_b U_i|_{Q_i}\)，公开壁按 G 给出另一件的法导，得到所需两列。反之，若一列满足 (1)，则
\[
       P_b(U_1-U_2)-\widetilde u_1+\widetilde u_2
\]
是全空间分布齐次解，因为 \(LU_i=q_i\)。它在共同材料内为零，故处处为零。球外两入射相消，出射场之差的一实相恒零，沿每条射线取 \(kr\) 相差 \(\pi/2\) 的两列半径即得完整复远幅相等。这里共同材料的开集用于消去整解。

**有序镜像的一件版本。** 在 [1304 §五](mirror-1304.md) 的全部假设下只用 D 的 \(\mathcal X_D\)，用该节 (6) 的两面符号和反射把一份实室模的法导折回到 D，所得空间记 \(W_D\)。仍可只取有 \(L^2\) 法导的实模。单件的 \(P_b q_D\in W_D\) 对某个 \(b\ne0\) 即等价于镜像同测。下文第四、五节可把 \(\mathcal X,W\) 直接换为 \(\mathcal X_D,W_D\)。两件版本则允许两侧室模独立选择。

## 二　同时去掉两个内共振的歧义

在实空间上取对偶配对，复化时按双线性延拓，t 表示这一转置。令
\[
 \Phi(Z)=\frac{e^{ik|Z|}}{4\pi|Z|},\quad
 V_i h=\Phi*(h\,dS_{\Gamma_i}),\quad
 S_i h=(V_i h)|_{\Gamma_i}=C_i h+iY_i h.
\]
\(C_i,Y_i\) 为实对称算子 \(\mathcal X_i\to\mathcal X_i^*\)。全篇用
\(\langle F,h\rangle\) 表示对偶元 F 作用于 h。取球 \(B_0\Subset D_1\cap D_2\)，把两实体内 \(k^2\) 的全部实 Dirichlet 本征函数限制到 \(B_0\)，合并张成一个实空间，取其 \(L^2(B_0)\) 正交单位基 \(\psi_j\)。无共振时该空间为零。对同一个 \(P=e^{ikd\cdot X}\) 置
\[
 B_i h=\left(\int_{B_0}\psi_j V_i h\right)_j,\qquad
 c=\left(\int_{B_0}\psi_j P\right)_j .
\]
对充分大的共同实数 \(\gamma>0\) 定义
\[
 \mathcal A_i=(1-i\gamma)S_i+B_i^t B_i=H_i+iT_i,\qquad
 F_i=(1-i\gamma)P|_{\Gamma_i}+B_i^t c .                            \tag{3}
\]
由声软单层表示 \(V_i q_i=P-U_i\)，故真实压力满足 \(\mathcal A_i q_i=F_i\)。在 (3) 中 \(B_i^t\) 没有复共轭。下证 \(H_i\) 强制，从而解唯一，未放宽为任一边界方程代表。

略去编号。静态单层 \(S_0\) 以 \(1/(4\pi|Z|)\) 为核，给 \(\mathcal X_i\) 上的等价平方范数。确实静态势的全空间梯度平方积分为 \(\langle S_0 h,h\rangle\)，也是荷作为齐次一阶能量空间对偶元的平方范数。迹定理、三维 Sobolev 界及固定管内的有界迹提升给它与 \(H^{-1/2}(\Gamma)\) 范数的双向控制。先对光滑荷积分再取稠密极限即可。\(C-S_0\) 与 Y 都紧。前者的核 \((\cos(k|Z|)-1)/(4\pi|Z|)\) 在两壁变量上 Lipschitz，后者核光滑。壁乘积上的 \(H^1\) 核属于两份 \(H^{1/2}\) 的 Hilbert 张量积，由两边 Laplace–Beltrami 本征展开和
\((1+\lambda)^{1/2}(1+\mu)^{1/2}\le 1+\lambda+\mu\)
可见，故给出紧算子。出射单层对 \(H^{-1/2}\) 荷在空间局部属 \(H^1\)，可由静态势及同一核差在有界空间与壁的乘积上取一阶空间导数后验证。具体地该导数有界，其再对壁变量求一阶导至多 \(C/|X-Z|\)，在三维 X 上局部平方可积。由此也得到共用的单层迹。

傅里叶表示给
\[
 \langle Yh,h\rangle=\frac{k}{16\pi^2}
        \int_{S^2}|\widehat{h\,dS}(k\omega)|^2\,d\omega
             \qquad(h\ \text{实}).
\]
其零空间 \(\mathcal N\) 正是实体内实本征函数的外法导空间。若右端为零，则由 Rellich，\(Vh\) 在连通外域为零，内部迹零；又 \(\Im Vh\) 为相同球谱给出的零整波，故内部是实模。由 \(LVh=-h\,dS\) 得其外法导就是 h。反向若 \(\phi\) 是内模，则 \(L(1_D\phi)=-(\partial_\nu\phi)dS\)，故 \(V(\partial_\nu\phi)=1_D\phi\)。于是 C 在 \(\mathcal N\) 上为零，\(B_I=\Im B\) 在其上为零，\(B_R=\Re B\) 在其上单射。末项由球内矩读出内模在 \(B_0\) 的整份限制，结合唯一延拓得出。

现在
\[
                H=C+\gamma Y+B_R^t B_R-B_I^t B_I .
\]
若任意大的 \(\gamma\) 仍无统一正下界，取 \(\gamma_j\to\infty\) 及静态范数为一的 \(h_j\rightharpoonup h\)，使对应二次型至多 \(1/j\)。有界性给 \(\langle Yh_j,h_j\rangle\to0\)，于是 \(h\in\mathcal N\)。除去非负的 \(\gamma_jY\) 项，静态项保留一，固定紧扰动取极限，得到下极限至少
\[
                    1-\|h\|_{S_0}^2+|B_R h|^2>0 .
\]
这与选取矛盾。故两侧可取同一个充分大的 \(\gamma\)，\(H_i\) 强制。\(T_i\) 实对称，复方程按通常共轭配对取实部亦强制。该论证未断言强制常数对变化几何一致。

## 三　为何只用室模做复压缩会失效

任取 \(w,v\in W\)，分别由 \(u_i,z_i\) 给出。由 (1)
\[
        V_1w_1-V_2w_2=-\widetilde u_1+\widetilde u_2 .
\]
故 \(B_1w_1=B_2w_2\)，且两侧试验荷同远幅。另有
\[
 \begin{split}
   \langle S_1 w_1,v_1\rangle-\langle S_2 w_2,v_2\rangle
     &=\langle V_1w_1,v_1-v_2\rangle
                       +\langle V_1w_1-V_2w_2,v_2\rangle\\
     &=\langle \widetilde z_2,w_1\rangle
                       -\langle\widetilde u_1,v_2\rangle=0 .         \tag{4}
 \end{split}
\]
第一行在空间中对面荷配对。第二行先把 \(L\) 从 \(\widetilde z_1-\widetilde z_2\) 移到 \(V_1w_1\)，用 \(LV_1w_1=-w_1\)，并用各室模在本件壁的零迹。最后的等号来自
\(\langle L\widetilde u_1,\widetilde z_2\rangle=\langle\widetilde u_1,L\widetilde z_2\rangle\)。
两边 E 面上的项皆零，因两份室模在公开边界都零。这里不能在有口袋时擅自将最后两个交叉项各自置零。以上分部用紧支 \(H^1\) 函数与弱导数配对，必要时以固定截断截去无穷远。

由 (1) 对任意整 Helmholtz 入射 P 有 \(\langle P,v_1-v_2\rangle=0\)。合并 (3)、(4) 得
\[
 \langle\mathcal A_1 w_1,v_1\rangle=\langle\mathcal A_2 w_2,v_2\rangle,\qquad
 \langle F_1,v_1\rangle=\langle F_2,v_2\rangle .                    \tag{5}
\]
取实部和 \(v=w\)，强制性表明 W 投向任一侧的坐标映射均单射。令 \(W_i\) 为对应像。故用共同实基投影，各自求解
\[
 \zeta_i\in (W_i)_{\mathbb C},\qquad
 \langle\mathcal A_i\zeta_i,v_i\rangle=\langle F_i,v_i\rangle
                                           \quad(v_i\in W_i)
\]
必有唯一解且两侧系数完全相同。这对任何整入射都成立，因而两侧压缩解总给同一试验远幅。只有在两个真壁的全空间方程上也成立才得到物理解。这里的等距性甚至在内共振时仍成立，关键是两件共用同一个球与同一个体矩空间。

**镜像中的另一组自动等号。** 对第一节有序镜像的一件版本，取 \(B_0\) 球心在镜面，体矩空间同时包含两件内模限制，因而在镜反射下不变。在 D 壁上令 \(Jw=\operatorname{sgn}(x)w\)，仅对 \(L^2\) 的 \(w\in W_D\) 使用。则
\[
   \langle\mathcal A_D w,Jv\rangle=0,\qquad
   \langle F_D,Jv\rangle=0\qquad(w,v\in W_D).                        \tag{6}
\]
确实按 [1304 §五](mirror-1304.md) 令 \(u\) 为 w 的正侧室模，则
\(L\widetilde u=1_{\{x>0\}}(w-S_*w)\)。于是 \(V_Dw\) 在 G 反射对称，在 \(B_0\) 中为偶，\(V_D(Jw)\) 在 \(B_0\) 中为奇，后者用
\(Jw+S_*(Jw)=L(\widetilde u+\widetilde u\circ S)\)。
故体矩项消去。对单层项，将负侧的积分反射到正侧，利用 \(V_D w\) 在 G 的对称迹，得到负的室外法导与 \(V_Dw\) 在两面上的配对。因 \(V_Dw\) 在正侧室内齐次，这一配对为零。同样适用于镜偶入射 P。从而把复试探空间从 \(W_D\) 加大到 \(W_D+JW_D\) 仍不会改变压缩解，不能用这次加大验证物理匹配。

## 四　先在整壁上实消元

取两件的直和 \(H,T,F\)，镜像的一件版本只保留本件。对 \(b\in\mathbb R^2\) 写
\[
 F_{R,b}+iF_{I,b}=(b_1-i b_2)F,\qquad
 K=H+TH^{-1}T,\qquad g_b=F_{R,b}+TH^{-1}F_{I,b}.
\]
消去转相后压力的虚部得到
\[
                         K P_b q=g_b .                              \tag{7}
\]
K 实对称，且 \(K\ge H>0\)。这里 \(H^{-1}\) 取在**整壁**上，若先压缩再消元，即回到第三节的自动等号。

任取闭实子空间 \(V\subset\mathcal X\)，定义二阶实对称矩阵 \(M_V\) 为
\[
       b^t M_V b=\max_{h\in V}
              \left(2\langle g_b,h\rangle-\langle Kh,h\rangle\right).
\]
极大元是 \(P_b q\) 到 V 的 K 正交投影。有限实基 \(e_j\) 下写 \(K_V=(\langle Ke_l,e_j\rangle)_{jl}\)，\(G_V=(\langle g_{\epsilon_l},e_j\rangle)_{jl}\)，\(\epsilon_1,\epsilon_2\) 是实二维标准基，则 \(M_V=G_V^tK_V^{-1}G_V\)，零空间取零矩阵。有
\[
 b^t(M_{\mathcal X}-M_W)b
     =\operatorname{dist}_{K}(P_b q,W)^2 .
\]
由 (2) 得到
\[
 \boxed{\quad M_{\mathcal X}-M_W=
      0\ \text{若同测},\qquad M_{\mathcal X}-M_W>0\ \text{若不同测}.\quad} \tag{8}
\]
第二个不等号指正定。一般的二列投影只给半正定，秩一缺口在这里由真实单束的整解延拓排除。

因此任一个实探针 \(h\ne0\) 及一个方向 b 若给出
\[
             \langle g_b,h\rangle^2>
                    (b^t M_W b)\langle Kh,h\rangle                  \tag{9}
\]
就足以排除同测。反过来，不同测时对每个 \(b\ne0\) 都有这种探针。更可取至多两列张成 V，使 \(M_V-M_W\) 正定。取任一递增稠密的有限维实空间列 \(V_n\)，由 K 投影收敛得 \(M_{V_n}\to M_{\mathcal X}\)，故最终严格正定。对这时的 \(V_n\)，只取两个标准方向的极大元张成 V，其所有实组合已经给出 \(M_V=M_{V_n}\)。对单个给定 V，若仅有半正定且非零的 \(M_V-M_W\)，同样足以排除同测，因有某个 b 严格超过。

## 五　实探针的有限上下界

为使 (9) 的使用不预先要求真实压力或精确计算整壁逆，设有已证的强制下界 \(\langle Hh,h\rangle\ge c_0\|h\|_{\mathcal X}^2\)，取静态范数。第二节已证正下界存在，实际检验还须给出常数。一个办法是写成静态 Riesz 坐标中的 \(H=I+C_*\)，\(C_*\) 紧自伴。对静态正交有限秩投影 \(P_N\) 取
\[
   c_0=\min\{1,\lambda_{\min}((I+P_N C_*P_N)|_{\operatorname{ran}P_N})\}
                           -\|C_*-P_N C_*P_N\| .
\]
算子尾范数可用任一严格上界代替。对强趋恒等的此类投影，精确尾范数趋零。此处未为具体几何计算数值证书。

对给定 h 置 \(z=F_{I,b}-Th\)。在任一辅助有限实空间 U 中求 \(y_U\) 使 \(\langle H y_U,v\rangle=\langle z,v\rangle\) 对 \(v\in U\) 成立。则
\[
 l_U(z)=\langle H y_U,y_U\rangle\le\langle z,H^{-1}z\rangle
 \le l_U(z)+c_0^{-1}\|z-Hy_U\|_{\mathcal X^*}^2=:u_U(z).
\]
两界之差由投影误差和强制性得到。对任一有限 V 考察
\[
  \max_{h\in V}\left\{
       2\langle F_{R,b},h\rangle-\langle Hh,h\rangle
                           -\langle z,H^{-1}z\rangle\right\}
   =b^t M_V b-\langle F_{I,b},H^{-1}F_{I,b}\rangle .                  \tag{10}
\]
将末个被减的 z 二次型换为 \(u_U\) 得下界，换为 \(l_U\) 得上界。两次极大化都是有限严格凹二次问题。若 V 的下界超过 W 的上界，公共常数消去，得到严格排除。若对所有 b 的差矩阵正定，则只保留 V 下界问题的两个标准方向极大元也足够。

固定 V、W 后，所有 z 落在一个固定有限维空间。辅助空间递增稠密时，上下二次型在该有限维空间的单位球上一致收敛，由投影逼近及残差界即可。极大元对 \(|b|\le1\) 一致有界，因为负的 H 项强制，零试验给一致下界。因此真有严格差的有限探针最终也能在 (10) 中看见。实际验证须控制算子积分、余量和对偶范数，不能把辅助求解残差当作零。没有证明任一非对称镜像件或任一不同 N、X 对都存在严格差，因而尚无一般唯一性或合格反例。
