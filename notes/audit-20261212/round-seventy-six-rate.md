# 第七十六轮　局部静态唯一性阈值的定量下界

[双相能量与局部排除](round-seventy-six-energy.md) · [均值乘积 ff6177d2cfb8adb9](../../experiments/danus/signed-runs/round76-energy/ff6177d2cfb8adb9.md) · [局部紧性版本 c99ca68df3818325](../../experiments/danus/signed-runs/round76-energy-local/c99ca68df3818325.md)

## 1　量词和误差尺度

取三维中任意非空有界光滑连通声软实体 \(X,Y,D\)，各自外域连通。记 \(V_Z\) 为 \(\overline Z\) 上等于一、外部满足 \((-\Delta+1)V_Z=0\) 且无穷远衰减的屏蔽势。取
\(w_Z=1-V_Z,\ \mu_Z=(-\Delta+1)V_Z\)，后者为整空间分布。任选下列一个误差
\[
 \begin{aligned}
 \delta_1&=\max_{Z=X,Y}\sup_x \fint_{B_1(x)}|V_Z-V_D|,\\
 \delta_2&=\max_{Z=X,Y}\sup_{x,\varphi}
                    |\langle\mu_Z-\mu_D,\varphi\rangle|,
 \end{aligned}
\]
其中 \(\varphi\in C_c^\infty(B_1(x);\mathbb R)\)，\(\|\varphi\|_\infty+\|\nabla\varphi\|_\infty\le1\)。下文写 \(\delta\) 表示所选者。

令 \(E\) 为公共开外域的无界分支，\(Q=\mathbb R^3\setminus(\overline X\cup\overline E)\)。对 \(0<\tau\le1/8\)，\(T\) 为 \(\{w_D>\tau\}\) 的所有有界分支的并，\(T^r\) 为开 \(r\) 邻域，空集的邻域仍为空集。定义域 \(H^1_0\) 的 Dirichlet 谱从一开始计重，缺失项按正无穷处理。

**一致估计。** 存在绝对常数 \(C>0,\ 0<a<1\)，使得
\[
 \delta\le \exp[-C\tau^{-2}\log(2/\tau)],\qquad r=a\tau^2
 \quad\Longrightarrow\quad
 \frac1{1+\lambda_j(T^r)}\ge\frac1{1+\lambda_j(Q)}-2\tau
 \quad(j\ge1). \tag{1}
\]
若 \(D=X\)，将 \(T^r\) 换成 \(T\)，将 \(2\tau\) 换成 \(\tau\)。本估计给出关于 \(\tau\) 的充分误差尺度，未给数值常数，也不声称最优。与紧性版本比较，结论的一般情形使用较大的邻域 \(a\tau^2\)，关键进展是对允许误差的下界作定量控制。

若 \(\overline Y\not\subset\overline X\)，且两体在同一束 \(e^{ikd\cdot x}\) 下复远幅完全相等，其中 \(0<k\le1,\ |d|=1,\ d\) 实，取零总场 Dirichlet 条件和出射修正，则 \(Q\) 有有限个分支 \(M\ge1\)，(1) 左端在 \(j=3M\) 至少为 \((1+k^2)^{-1}-2\tau\)。特别地，若 \(D\) 星形，或某坐标系下 \(\overline D\) 的每条非空竖直纤维都是关于高度零对称的区间，则 (1) 的误差条件保证任意不同两体都可由每个这样的实验区分。被比较的两体本身无须具备这些对称性。频带 \(0<k\le K\) 用 \(KX,KY,KD\) 的屏蔽势及波数 \(k/K\) 表述。

[原生事实 cf088a7b71658afe](../../experiments/danus/signed-runs/round76-rate/cf088a7b71658afe.md) · [核验 ce281ab8447a70cb](../../experiments/danus/signed-runs/round76-rate/verification.json) · [回执](../../experiments/danus/signed-runs/round76-rate/receipt.json)。这是 Danus 文字审稿，未作 Lean 核验。

## 2　为什么选最小值

首先 \(\delta_1\le C\delta_2\)。给任意支于 \(B_1(z)\) 的光滑测试 \(f\)，\(|f|\le1\)。令 \(\psi\) 是 \(f\) 与 \(e^{-|x|}/(4\pi |x|)\) 的卷积。核及一阶导数局部可积，故
\[
         |\psi(x)|+|\nabla\psi(x)|\le C e^{-c|x-z|}.
\]
用分布逆算子得到 \(\int(V_Z-V_D)f=\langle\mu_Z-\mu_D,\psi\rangle\)。取固定格点单位球的光滑单位分解，每块支集紧含球中，重叠数与一阶导数一致有界。指数尾可求和，配对绝对值至多 \(C\delta_2\)。对 \(f\) 取上确界即可。这个估计不涉及实体的外接球。

设
\[
 P=\min(w_X,w_Y),\qquad A=P\,1_{\mathbb R^3\setminus E},
 \qquad B=P\,1_E.
\]
因 \(P\) 在 \(\partial E\) 上连续且等于零，用 \((P-h)_+\) 分割后令 \(h\downarrow0\)，可知 \(A,B\in H^1_{\rm loc}\)，非负、不超过一，\(AB=0\)。几乎处处
\[
 |\nabla A|+|\nabla B|\le|\nabla w_X|+|\nabla w_Y|,\qquad
 |P-w_D|\le |w_X-w_D|+|w_Y-w_D|.
\]
此选法保留与 \(\tau\) 同阶的信号。只对各 \(w_Z\) 使用分布不等式 \(-\Delta w_Z\le1\)。若直接对 \(P,A,B\) 宣称相同不等式，分界面上的分布项就没有得到控制。

固定任意中心并平移为零。用同一个光滑截断将 \(A,B\) 局部化到 \(B_4\)，使它们在 \(B_2\) 不变，记所得函数为 \(U,V\)，记 \(\mathcal W(x)=|x|^{-1}\)。由双相能量引理中的单函数加权测试应用于 \(w_X,w_Y\)，以及外环上的普通截断测试，
\[
        \int\mathcal W(|\nabla U|^2+|\nabla V|^2)\le C. \tag{2}
\]

## 3　从有限多个尺度中找一对低串扰平滑函数

对 \(s=2^{-j}s_0,\ j\ge0\) 令 \([U]_s(x)=\fint_{B_s(x)}U\)。有
\[
       \sum_s s^{-2}\int\mathcal W[U]_s[V]_s\le C. \tag{3}
\]
为证此式，取 \(F=|\nabla U|+|\nabla V|\)，\(H\) 为其中心极大函数。由 (2)，\(\int\mathcal W H^2\le C\)。确切说，在高度 \(\ell>0\) 对平均 \(F1_{\{F>\ell/2\}}\) 超过 \(\ell/2\) 的球作五倍覆盖。因
\(\int_{5B'}\mathcal W\le C|B'|\inf_{B'}\mathcal W\)，
得 \(\int_{\{H>\ell\}}\mathcal W\le (C/\ell)\int_{\{F>\ell/2\}}F\mathcal W\)。乘 \(\ell\) 积分即可。

球 Poincaré 不等式与向 Lebesgue 点逐级缩小的均值相减给
\[
  \fint_{B_h(x)}(|U(y)-U(x)|+|V(y)-V(x)|)\,dy\le C h H(x).
\]
对 \(|x-y|\le2s,\ U(x)V(y)>0\)，几乎处处有 \(V(x)=U(y)=0\)。用两个相交球比较得
\[
      U(x)+V(y)\le Cs(H(x)+H(y)).
\]
于是至少有 \(U(x)\le CsH(x)\) 或 \(V(y)\le CsH(y)\)。把 (3) 两个均值展开，积分掉两个球的公共中心后，保留的权重至多为
\(Cs^{-3}1_{\{|x-y|\le2s\}}/(s+|x|)\)，也可换成 \(y\)。在第一种情形，用 \((s+|x|)^{-1}\le\mathcal W(x)\) 及 \([V]_{2s}(x)\le CsH(x)\)，每档至多贡献
\[
             C\int_{\{0<U\le CsH\}}\mathcal W\, UH/s .
\]
固定 \(x\) 对 \(s\ge U/(CH)\) 求几何和，得到 \(C\mathcal W H^2\)。另一情形交换 \(x,y\) 即得 (3)。

取
\[
     r=a\tau^2,\qquad \rho=\tau/1024,\qquad s_0=r^3,\qquad
     J=\lceil C_1\tau^{-2}\log(2/r)\rceil .
\]
在前 \(J\) 档选取 (3) 单项不超过 \(C/J\) 的 \(s\)。这个 \(s\) 可以随中心变动，最终用来标记分支的 \(r\) 是固定的。取支于 \(B_s\) 的标准非负平滑核，记卷积为 \(U_s,V_s\)。因 \(U\ge0\)，有
\[
       U_s\le C[U]_s,\qquad |\Delta U_s|\le Cs^{-2}[U]_s,
\]
\(V_s\) 同理。比较 \(P\) 与 \(w_D\) 的卷积，\(B_1\) 内
\[
          -\Delta(U_s+V_s)\le1+C\delta_1s^{-5}\le2.
\]
第二个不等式只需 \(\delta_1\le c(r^3 2^{-J})^5\)。二阶核在三维的上确界放大 \(s^{-5}\)，这一步决定最终误差尺度。

令 \(u=(U_s-\rho)_+,\ v=(V_s-\rho)_+\)。凸截断给
\[
 \begin{aligned}
 -\Delta u&\le 2+|\Delta V_s|,\qquad
      \int_{B_1}\mathcal W u|\Delta V_s|\le C/J,\\
 \int_{B_1}\mathcal W|\nabla u|^2&\le C,\qquad
       |\{u>0,v>0\}\cap B_1|\le Cs^2/(J\rho^2).
 \end{aligned} \tag{4}
\]
对 \(v\) 有同样估计。第一行的积分和最后的重叠界来自 (3) 的选定项。梯度界用 Jensen 作用于卷积后的弱梯度，再用 \([\mathcal W]_s\le C\mathcal W\)。

## 4　低能量时直接控制球面均值

要证明任意中心都有
\[
         \min\left(\fint_{B_r}A,\fint_{B_r}B\right)\le\tau/128. \tag{5}
\]
反设两均值均更大。平滑对半径 \(r\) 球内均值的影响至多为 \(Cs/r\)，因为平移后的球只改变厚度 \(s\) 的薄壳。再扣除至多 \(\rho\) 的截断误差，取 \(a\) 足够小，得 \(u,v\) 在 \(B_r\) 上的均值均超过 \(\tau/256\)。

对 \(u\) 及几乎每个 \(t\in[r,1]\) 记
\[
 I(t)=\int_{B_t}\mathcal W|\nabla u|^2,\qquad
 D(t)^2=t^{-2}\int_{\partial B_t}u^2,\qquad
 p(t)=\frac{|\{u=0\}\cap\partial B_t|}{|\partial B_t|}.
\]
此处 \(D(t)\) 只用作球面范数。对 (4) 用 \(u\) 乘截断的 \(\mathcal W\) 和球截断作测试，沿用均值乘积引理中单函数的估计。令 \(\gamma=51p/50\)，得到
\[
 \begin{aligned}
  I &\le t^{-1}\int_{\partial B_t}u\,\partial_r u + D^2/2
                           +Ct^2(D+\sqrt I)+C/J,\\
  t I'&\ge\int_{\partial B_t}|\partial_r u|^2+
                    [\gamma(1+\gamma)+p/20]D^2 .
 \end{aligned}
\]
首式新增项来自 \(\int\mathcal W u|\Delta V_s|\)。第二式仅涉及单函数，投影到零次及一次球谐的角估计在前驱中已证，不要求当前两函数精确分离。首式乘 \(2\gamma\)，对球面通量用 Young 不等式，得
\[
 \begin{aligned}
 t I'&\ge 2\gamma I+(p/20)D^2-Cpt^2(D+\sqrt I)-Cp/J\\
     &\ge(2+c_0)p I-Ct^4-Cp/J ,
 \end{aligned} \tag{6}
\]
其中 \(c_0>0\) 绝对，第二步只用掉 \(2(\gamma-p)I\) 的一部分。保留缺陷项中的 \(p\) 很重要。

对 \(r\le t\le1\)，沿每条射线从 \(h<t\) 积到 \(t\)，用径向权 \(\ell\,d\ell\) 的 Cauchy–Schwarz，不带权的导数积分多出因子 \(\sqrt{\log(t/h)}\)。对角变量和 \(0<h<r\) 的概率权 \(3h^2\,dh/r^3\) 平均，
\[
       \fint_{B_r}u\le \fint_{\partial B_t}u+
                           C\sqrt{I(t)\log(2/r)} .
\]
于是有两个分支。

* 若 \(I(t)<c_1\tau^2/\log(2/r)\)，取 \(c_1\) 充分小，球面均值大于 \(\tau/512\)，故 \(D^2\ge I\)。此时仅用球面第一非零本征值二及常值投影的 Cauchy–Schwarz 界，便有 \(tI'\ge2pD^2\ge2pI\)。
* 否则取 \(C_1\) 充分大，\(C/J\le c_0 I\)。(6) 给 \(tI'\ge2pI-Ct^4\)。

令 \(J_u(t)=I(t)+C_2t^4\)，\(C_2\) 充分大，均有 \(tJ_u'\ge2pJ_u\)。对 \(v\) 同理。记球面上正集重叠比例为 \(h(t)\)，两个零集比例之和至少为 \(1-h(t)\)，且由 (4)
\[
             \int_r^1 h(t)\frac{dt}{t}\le
                       \frac{Cs^2}{J\rho^2 r^3}\le C .
\]
积分两式的对数导数，利用 \(I_u(1),I_v(1)\) 一致有界，得 \(I_u(r)I_v(r)\le Cr^2\)。

设 \(B_r\) 内两个正集体积比例为 \(\theta_u,\theta_v\)。重叠估计给
\[
 \theta_u+\theta_v\le1+e,\qquad e=\frac{Cs^2}{J\rho^2 r^3}
                                      \le \frac{Cr^3}{\rho^2}.
\]
取小 \(a\) 使 \(e<\tau/1024\)，同时两个正集比例都大于 \(\tau/256\)，因为两个函数均介于零和一且有上述均值下界。故 \(1-\theta_u\ge\theta_v/2\)，反向同理。球 Poincaré 和正集上的 Cauchy–Schwarz 给
\[
       C I_u(r)\ \ge\ \fint_{B_r}|u-\fint_{B_r}u|^2\
        \ge\left(\fint_{B_r}u\right)^2\frac{1-\theta_u}{\theta_u}.
\]
第一步用 \(\int_{B_r}|\nabla u|^2\le rI_u(r)\)，第二步的乘子在交换两函数后与原乘子相乘至少为 \(1/4\)。从而两均值的乘积至多 \(Cr\)。取 \(a\) 充分小，与两个均值均超过 \(\tau/256\) 矛盾。(5) 得证。

## 5　逐点分支标签、扭转函数和物理后果

要求 \(16\delta_1/r^3\le\tau/128\)，则任意半径 \(r\) 或 \(r/2\) 的球上，\(|P-w_D|\) 和 \(|w_X-w_Y|\) 的均值都至多为 \(\tau/128\)。当 \(w_D(x)>\tau\) 时，\(w_D+|\,\cdot-x|^2/6\) 次调和，故 \(B_r(x)\) 中 \(w_D\) 均值至少为 \(\tau-r^2/6\)。由此 \(A,B\) 的均值和大于 \(3\tau/4\)。结合 (5)，在每个中心用均值较大的相作标签。标签沿 \(\{w_D>\tau\}\) 的每个连通分支保持不变。理由是固定半径球均值对中心连续，不能经过平分点。无界分支标签是 \(B\)，因为 \(A\) 有界支撑。

令 \(G=(-\Delta_Q+1)^{-1}1\)，补零。由前驱，\(0\le G\le w_X\)，整空间分布意义 \(-\Delta G\le1\)。因 \(Q\) 与 \(E\) 不交，
\[
                         G\le A+|w_X-w_Y|\quad\text{几乎处处}.
\]
若 \(x\in Q\) 且 \(G(x)>2\tau\)，则半径 \(r/2\) 球内 \(G\) 均值超过 \(2\tau-r^2/6\)。由 \(G\le w_X\) 及局部误差界，其中有点 \(y\) 满足 \(w_D(y)>\tau\)。因 \(B_{r/2}(x)\subset B_r(y)\)，
\[
        \fint_{B_r(y)}A\ge (2\tau-r^2/6-\tau/128)/8>\tau/128.
\]
故 \(y\) 的标签是 \(A\)，必在有界分支，即 \(x\in T^r\)。若 \(D=X\) 且 \(G(x)>\tau\)，直接有 \(w_D(x)>\tau\)，在 \(B_r(x)\) 作同一估计可知 \(x\in T\)。

最后用局部紧性版本中已证的预解式比较。对 \(S=\{x\in Q:G(x)>l\}\)，\(R_Q,R_S\) 是 \(-\Delta+1\) 的 Dirichlet 逆算子，在 \(L^2(Q)\) 上补零。有
\[
     0\le(R_Q-R_S)1\le l,\qquad
                      \|R_Q-R_S\|_{2\to2}\le l.
\]
关键是比较原理给保正性，先控制无穷范数，再用自伴性和插值，任意开集均可。取 \(l=2\tau\) 或 \(\tau\)，由上述包含及极小极大原理得到 (1)。

若有实体精确同测，[差室引理 a6247b687b954fa5](../../experiments/danus/signed-runs/round74-work/a6247b687b954fa5.md) 给出每个分支上两个实线性独立的 \(k^2\) 模。每个连通分支的第一本征值简单，故总计至少 \(3M\) 个本征值不超过 \(k^2\)。任意两不同实体可交换次序使外伸假设成立。对于星形或 Steiner 对称中心，由径向拉伸或过水平面的反射比较，\(w_D\) 的每个超水平点都可在同一超水平内通往无穷远，\(T\) 为空，而 \((1+k^2)^{-1}-2\tau>0\)，得到矛盾。

参数次序为先固定足够小的绝对 \(a\)，再取足够大的 \(C_1\)，最后把 (1) 的 \(C\) 增大。所需误差条件中最小尺度的一项取对数只损失 \(5J\log 2+15\log(1/r)+O(1)\)，故所列阈值满足全部要求。

**书面推论，未另送审。** 对任意事先固定的 \(p\ge2\)，还可改用 \(r=a\tau^p\)，将阈值中的常数改为依赖 \(p\) 的 \(C_p\)。第 3、4 节中比值 \(s/r,\ r^3/\rho^2\) 和最终均值乘积上界只会减小。取相同公式的 \(J\)，新增代价至多是 \(\log(2/r)\) 中 \(p\) 的倍数。第 5 节的常数条件仍能满足。特别地，局部紧性版本用的 \(\tau^4\) 邻域也可给出同型误差下界。
