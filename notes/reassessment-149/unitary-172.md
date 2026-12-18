# 第 172 轮　只有一个近极点时的失谐、辐射强度与投影外相位

[第 170 轮双峰](escape-170.md) · [第 170 轮两相](quadrature-170.md) · [第 44 轮截断预解算子](../audit-20261212/round-forty-four-poles.md) · [第 99 轮远幅界](../audit-20261212/round-ninety-nine.md)

物理坐标。固定不同对，严格嵌套或公开横交。只问出现第 170 轮投影外双峰时，一条孤立共振能否承担两峰。以下是必要条件，不排除所有陷获体。各外域单独应用。同一束实方向的物理场给出远幅列，散射算子的酉性用作真空方程的恒等式。

## 1　条件与结论

沿一列高频匹配 \(k\to\infty,\ d\to d_*\)，取[第 170 轮 (3)–(7)](escape-170.md)的弱实相分支、同一横盘 \(P\Subset d_*^\perp\setminus\pi_* H\)、弱相极限 \(a\)，\(|a|=1\)。记 \(p_0=|P|>0\)。选 \(Y=X_1,X_2,G\) 中任一外域，实体记为 \(K=\mathbb R^3\setminus Y\subset H\)。频率变量记 \(z\)。大球截断外 Dirichlet 预解算子记为 \(L(z)\)，与第 44 轮相同。该轮及第 170 轮保证某固定 \(b_0>0\) 使 \(|z-k|\le e^{-b_0 k}\) 至少有一份极点。

**孤立性假设。** 先由横盘净距按 §4 固定 \(c_*>0\)，取 \(0<\beta<\min(b_0/10,c_*/4)\)。假设较宽盘 \(|z-k|\le r=e^{-\beta k}\) 内所有 Laurent 主部的联合像只有一个复维数。若仅在更窄的盘内知道秩一，以下结论未必适用。该假设给出唯一简单极点
\[
       \kappa=k_0-i\gamma,\qquad
       0<\gamma\le |k-\kappa|\le e^{-b_0 k}.
\]
确实不同极点的最高阶模满足不同的内部方程，不能共线。单点若有高阶主部，次高阶模被 \(-\Delta-\kappa^2\) 作用后等于最高阶模乘 \(2\kappa\)，亦不共线。这里不能把「盘内只有一个几何位置」代入假设。

在 \(L^2(S^2,d\omega)\) 上置 \(Ju(\omega)=\overline{u(-\omega)}\)。令 \(S(z)\) 为 §3 的散射算子。极点出射远幅方向可定相为单位向量 \(u\)，剩下整体正负号，使
\[
 \operatorname{Res}_{\kappa} S
       = -2i\gamma\,\rho\,u(Ju)^*,\qquad
         \rho>0,\qquad |\rho-1|\le C e^{-c k}.
\]
\((Ju)^*g=\int u(-\theta)g(\theta)\,d\theta\)。定义
\[
       s_k=(k-k_0)/\gamma,\qquad b_k=(2\pi/k)u(-d).
\]
则
\[
 \boxed{\qquad
       \frac{p_0}{2}(1+s_k^2)\ \le\ |b_k|^2+o(1),\qquad
       |b_k|\le C,\qquad \gamma\ge e^{-C k} .\qquad}                  \tag{1}
\]
特别地，实频距极点实部至多为半宽 \(\gamma\) 的常数倍，单位辐射方向在 \(-d\) 的点值模至少为 \(k\sqrt{p_0/2}/(2\pi)+o(k)\)。

取子列使 \((s_k,b_k)\to(s,b)\)。令 \(R_d:d_*^\perp\to d^\perp\) 为第 170 轮的随动标架，\(\omega_\pm(\eta)=\pm d\sqrt{1-|\eta|^2/k^2}+R_d\eta/k\)。对 \(k^{-1}u(\omega_\pm(\eta))1_{|\eta|<k/2}\) 分别取弱二范数极限，再作核为 \((2\pi)^{-1}e^{i\eta\cdot X}\) 的幺正逆 Fourier 变换，记为 \(\phi_\pm(X)\)。必有
\[
 \boxed{\qquad \phi_+=\overline{\phi_-}=C_0=\frac{1-is}{2b}
                 \quad\text{几乎处处于 }P,\qquad
              C_0/\overline{C_0}=a^2 .\qquad}                       \tag{2}
\]
因此不只要求极点接近实轴，还要求同一辐射模式在两帽上具有规定的强度、相位和空间分布。§6 给出带有限支撑面积的加强。本文没有把极点、法导和远幅的三种秩混同。

## 2　明确控制极点以外的项

以下 \(k^M\) 允许增加固定幂次，\(r,\beta\) 始终按 §1 选取。按[第 44 轮 §4](../audit-20261212/round-forty-four-poles.md)，在半径介于 \(r/2\) 与 \(3r/4\) 的一条圆上有 \(\|L(z)\|\le e^{k^M}\)。将唯一极点乘掉，最大模原理给内部 \((z-\kappa)L(z)\) 同阶粗界。令 \(w=(z-k)/r,\ D=k^{M+2}\)。在矩形
\[
       |\Re w|\le1/4,\qquad -1/4\le\Im w\le1/D
\]
内对 \((z-\kappa)L(z)\) 乘 \(\exp(-Dw^2-iDw)\)。写 \(w=x+iy\)，权的对数模为 \(D(-x^2+y^2+y)\)。底边和两侧均至多 \(-D/32\)，顶边至多 2。顶边用自伴性
\[
     \|L(z)\|\le |\Im z^2|^{-1}\le D/(kr),\qquad |z-\kappa|\le 2r .
\]
矩形在所取圆内，对矩阵元用最大模，去权后在 \(|z-k|\le r/(2D)\) 上得 \(\|(z-\kappa)L(z)\|\le C k^M\)（幂次可增）。极点距中心远小于 \(r/D\)。由转置对称、秩一及 Cauchy 估计，在 \(|z-k|\le r/(8D)\) 有
\[
 L(z)=\frac{\lambda v v^{\mathsf T}}{z-\kappa}+L_0(z),\qquad
 \|v\|_{L^2(Y\cap B)}=1,\qquad
  |\lambda|+r\|L_0\|+r^2\|L_0'\|\le C k^M .                          \tag{3}
\]
这里 \(B\) 为固定读数大球，转置配对不取共轭。转置对称先在物理半平面分部，再作亚纯延拓。下文若需在支撑离壁的固定小环上取一阶空间导数，用局部方程与内部估计即可。也可在 Cauchy 圆上先对 \((z-\kappa)L(z)\) 用内部估计，再提取主部。

## 3　散射留数与实轴酉性

取实光滑截断 \(\chi\)，等于一于 \(K\) 附近，支于其充分小的固定邻域内，远离 \(\partial B\)。记 \(D_0=-\Delta\)。对任意单位方向 \(\theta\) 和 \(p_{z,\theta}=e^{iz\theta\cdot x}\)，用
\[
 U(z,\theta)=(1-\chi)p_{z,\theta}
                    +L(z)[D_0,\chi]p_{z,\theta}.
\]
以下局部公式只在读数球内使用。出射系数 \(A(z;\omega,\theta)\) 为
\[
 \frac1{4\pi}\int e^{-iz\omega\cdot x}
                  [D_0,1-\chi](U(z,\theta)-p_{z,\theta})(x)\,dx .
\]
由自由核作用于截断散射场的方程，先在物理半平面成立，后亚纯延拓。定义
\[
 P_v(\omega)=\frac1{4\pi}\int e^{-i\kappa\omega\cdot x}[D_0,1-\chi]v(x)\,dx,
 \qquad S(z)=I+\frac{iz}{2\pi}A(z)
\]
其中 \(A(z)\) 按球面积元作积分算子。交换子双线性转置变号，从而
\[
    \int v[D_0,\chi]p_{\kappa,\theta}=4\pi P_v(-\theta),\qquad
    \operatorname{Res}_\kappa S(\omega,\theta)=
               2i\kappa\lambda P_v(\omega)P_v(-\theta).               \tag{4}
\]
写 \(S(z)=B(z)+\mathcal A/(z-\kappa)\)，\(\mathcal A\) 为 (4) 的留数。由 (3) 与截断公式，在缩小一半的盘上
\[
      r\|B-I\|+r^2\|B'\|\le Ck^M .                                 \tag{5}
\]
同样控制积分核上确界。具体地，除 \(L_0\) 贡献外，取出极点后还要保留解析因子的差商。交换子、入射核、输出核以及 \(iz/(2\pi)\) 的固定阶频率导数在该盘只花多项式。更精确地，\(B-I\) 的输出方向依赖来自
\[
       e^{-i\zeta\omega\cdot x},\qquad
       \partial_\zeta e^{-i\zeta\omega\cdot x}
\]
及其沿 \([\kappa,z]\) 的积分，\(x\) 在 \(\operatorname{supp}\nabla\chi\) 上，系数的体积一范数为 \(O(k^M/r)\)，对单个输入方向及单位二范数输入均成立。此处用差商的线段积分，不把整份留数除以可能极小的实频距离。

对实正频率，光滑密度 \(g\) 的平面波叠加在大球上有出射与入射系数 \((2\pi/(ik))g(\omega)\)、\(-(2\pi/(ik))g(-\omega)\)。加上散射修正，两系数的二范数由零壁通量相等，故 \(S(k)\) 等距。它为恒等加紧算子，因而酉。此证明对 \(Y=G\) 的零迹弱解也成立，先用紧截断弱分部再于外球取极限。对实轴邻域延拓得
\[
              S(z) S(\bar z)^*=I .
\]
若 \(\mathcal A\ne0\)，由 (4) 可给 \(P_v/\|P_v\|\) 定相为 \(u\)，使 \(\mathcal A=-2i\gamma\rho\,u(Ju)^*\)，\(\rho>0\)。取上式留数得到 \(S(\bar\kappa)Ju=0\)，即
\[
                     B(\bar\kappa)Ju=\rho u .                       \tag{6}
\]
这是在上半平面共轭点取值。由 (5) 先有 \(\rho\le C k^M/r\)。取 \(k'=k_0+r^4\)，位于上述小盘。\(\|B(k')-B(\bar\kappa)\|\le Ck^M r^2\)，且
\(\|S(k')-B(k')\|\le C k^M\gamma/r^5\)。故由 \(S(k')\) 酉，\(|\rho-1|\le C e^{-c k}\)。这个比较实点只用算子恒等式，无需该频率同测。

## 4　用较小虚高消去解析余项

在 \(P\) 上任取 \(\psi\in C_c^\infty(P)\)。记 \(X'=R_d X\)。取一固定正数 \(t\)，小于 \(R_d\bar P\) 到 \(\pi_d H\) 一致净距的四分之一。用实际实频 \(k\) 测试
\[
 T_k^\pm f=\frac{k}{2\pi}\int_P\psi(X)
       \int_{S^2} e^{ik\omega\cdot X'-kt(1\mp\omega\cdot d)}
                          f(\omega)\,d\omega\,dX .
\]
这两个泛函的二范数一致有界。事实上在对应帽上作 §1 的变量代换，配放大函数的核趋于 \((2\pi)^{-1}\int e^{i\eta\cdot X}\psi(X)dX\)，有任意多项式衰减的控制，帽外指数小。故对有界角函数列的两个弱剖面，极限是各自与 \(\psi\) 的双线性积分。这一结论与[原复图测试](escape-170.md)相同。特别地，对匹配远幅列 \(A_d=A(k;\cdot,d)\)，
\[
           T_k^+A_d\to i\int_P\psi,\qquad
           T_k^+JA_d\to -ia^2\int_P\psi .                            \tag{7}
\]
此处只在读出剖面后换较小虚高，没有改动产生 (7) 所需的复壁图。

取 \(\chi\) 支撑离 \(K\) 足够近。对 §3 的输出核令
\[
    Z=X'\mp it d,\qquad r_x^2=(Z-\zeta x/k)\cdot(Z-\zeta x/k).
\]
对 \(\zeta=k\) 时，平方距离的实部一致为正，并且 \(t-|\Im r_x|>c_*>0\)。后者由[第 168 轮 §2](support-168.md)的根恒等式和紧性得到。对 \(|\zeta-k|\le 1\) 且 \(k\) 足够大同样成立，允许减小 \(c_*\)。因此
\[
  \int_{S^2}e^{ik\omega\cdot X'-kt(1\mp\omega\cdot d)}
               e^{-i\zeta\omega\cdot x}\,d\omega
      =4\pi e^{-kt}\frac{\sin(k r_x)}{kr_x}=O(e^{-c_*k}) .
\]
频率的一阶导数由 Cauchy 估计同样控制。故固定 \(\beta<c_*/4\) 后，\(T_k^\pm(B(z)-I)\) 在 \(z=k,\bar\kappa\) 都指数小，包括逐个输入方向的读数。共轭反向的输出由换 \(\omega\mapsto-\omega\) 并共轭测试权得到。选 \(\int\psi\ne0\)，由 (7) 即知 \(\mathcal A\ne0\)，并且极点对实际远幅列的贡献
\[
     A_{\rm pole}=\frac{2\pi}{ik}\frac{\mathcal A(\cdot,d)}{k-\kappa}
             \qquad\text{满足}\qquad \|A_{\rm pole}\|_2\ge c>0 .       \tag{8}
\]
由 (6)，\(T_k^\pm(Ju-\rho u)\) 指数小。因 \(Ju(\omega_+(\eta))=\overline{u(\omega_-(-\eta))}\)，两份剖面满足 \(\phi_+=\overline{\phi_-}\) 于 \(P\)。

## 5　半宽下界、角截止与两峰归一化

首先说明不会在归一化 \(P_v\) 时丢掉角尺度。由 (3)、(4) 和 \(\rho\to1\)，有 \(|\kappa\lambda|\|P_v\|_2^2=\gamma\rho\)，给出下面的下界，
\[
          \sqrt\gamma/k^M\ \lesssim\ \|P_v\|_2
                  \ \lesssim\ k^M\sqrt\gamma .                       \tag{9}
\]
上界可直接从通量得到。取读数大球内包住截断支撑的固定外球。在其内对 \(v\) 弱分部，
\[
     \Im\int_{\partial B'}\bar v\partial_r v
                   = 2k_0\gamma\|v\|^2_{Y\cap B'}\le 2k_0\gamma .
\]
在外球附近 \(v\) 是自由核在 \(\kappa\) 对源 \([D_0,1-\chi]v\) 的势，由出射表示取最高 Laurent 项即可。该源有多项式一范数。保持源不变，核由 \(\kappa\) 换到 \(k_0\)，外球上函数和一阶导数、远幅在二范数中的变动均为 \(O(k^M\gamma)\)。新势在实频的通量为 \(k_0\) 乘远幅平方范数。比较两式给 (9) 的上界。

实际 \(U(k,d)\) 在读数球内至多 \(e^{Ck}\)，三域均见[同轮实轴界 §2](width-172.md)。由 (3)，从 \(U(k,d)\) 中减去大小至多 \(Ck^M/r\) 的解析部分，留下
\[
        h_k v,\qquad h_k=4\pi\lambda P_v(-d)/(k-\kappa).
\]
故 \(|h_k|\le e^{Ck}\)。按 (4)，\(A_{\rm pole}=(\kappa/k)h_k P_v\)。由 (8) 和 (9) 得 \(\gamma\ge e^{-C'k}\)。因而单位远幅 \(u\) 来自有界支撑、总变差至多 \(e^{Ck}\) 的源，核用复频 \(\kappa\)。将指数核的幂级数截断到充分大常数乘 \(k\) 阶，余项一致为 \(O(e^{-k})\)。球面多项式的点评价范数为 \((N+1)/\sqrt{4\pi}\)，故 \(\|u\|_\infty\le Ck\)。

现在令 \(q_k=-2i/(s_k+i)\)。极点对远幅的贡献精确为
\[
                   A_{\rm pole}=-i\rho q_k b_k u .
\]
由 (8) 与 \(|b_k|\le C\)，有 \(|s_k|\le C\)，\(|b_k|\ge c\)。取 §1 的子列，写 \(q=-2i/(s+i)\)。将上式及其 \(J\) 像代入 (7)，其余项按 §4 消失，得到
\[
          q b\,\phi_+=-1,\qquad
          \bar q\bar b\,\overline{\phi_-}=-a^2
                              \qquad\text{于 } P .
\]
结合 \(\phi_+=\overline{\phi_-}\) 即 (2)。由两角帽不交和弱下半连续，
\[
    1\ge\|\phi_+\|_2^2+\|\phi_-\|_2^2\ge
               2p_0|C_0|^2=\frac{p_0(1+s^2)}{2|b|^2}.
\]
每个收敛子列均如此，证毕 (1)。整体换号使 \(b,C_0\) 同时换号，不改变读数或相位结论。

## 6　将半宽指数也放进失谐界

沿前述子列再取 \(k^{-1}\log(1/\gamma)\to\alpha\)，由 (1) 有 \(b_0\le\alpha<\infty\)。给任意包住 \(K\) 的物理闭球 \(\bar B_R(c)\) 定义
\[
        L_R(\alpha)=\inf_{t>0}\frac{R\sinh t+\alpha/2}{t},
        \qquad V=\pi L_R(\alpha)^2 .
\]
则两份极限剖面均支于以 \(\pi_* c\) 为心、半径 \(L_R(\alpha)\) 的闭盘，故
\[
 \boxed{\quad
   (2|b|^2-V)^2+(1+s^2)p_0(2V-p_0)\le V^2,\qquad
   |s|\le\frac{V-p_0}{\sqrt{p_0(2V-p_0)}} .\quad}                     \tag{10}
\]
若 \(l=\sup_{X\in P}|X-\pi_* c|>R\)，还有
\[
    \alpha\ge 2\left(l\operatorname{arcosh}(l/R)-\sqrt{l^2-R^2}\right).    \tag{11}
\]
这里的球包住的是选定极点所属的那件实体。无需它同时包住两个原件。第 170 轮取在支撑线外的盘总能选到 \(l>R\) 的球。若 \(e\perp d_*\) 且 \(\sup_P e\cdot X>h_K(e)\)，取 \(c=-Me\) 和 \(R=\max_{y\in K}|y+Me|\)，则 \(R=M+h_K(e)+O(M^{-1})\)，固定充分大的 \(M\) 即可。

**支撑证明。** 取 \(\epsilon>0\)，在定义 \(P_v\) 时可将截断支撑选在 \(B_{R+\epsilon}(c)\) 内。更换截断的差为紧支场，源之差的同频 Fourier 读数为零。置 \(u_c(\omega)=e^{i\kappa\omega\cdot c}u(\omega)\)。在任意实正交对 \(e,f\) 定义的复大圆 \(\omega=e\cos w+f\sin w\) 上，\(u_c/k\) 为整函数。实轴上由 §5 一致有界，直线 \(\Im w=t>0\) 上由 (9) 及源的支撑一致有界于
\[
   C_\epsilon k^M\gamma^{-1/2}
          \exp\{(R+\epsilon)(k_0\sinh t+\gamma\cosh t)\} .
\]
对固定 \(t\) 用三线定理。若 \(\eta\in\mathbb C^2\) 位于固定紧集，复化的 \(\omega_\pm(\eta)\) 仍有双线性平方一，其实虚部正交，故可写成上述大圆在
\[
       w=i\operatorname{arsinh}|\Im\omega_\pm(\eta)|,\qquad
       k|\Im\omega_\pm(\eta)|\longrightarrow |\Im\eta|
\]
处的值。大圆允许随参数改变。三线界给出 \(u_c(\omega_\pm(\eta))/k\) 的局部正规性，任一整极限满足
\[
    |F_c(\eta)|\le C\exp\{ |\Im\eta|\,[(R+\epsilon)\sinh t+\alpha/2]/t\}.
\]
右侧的 \(C\) 只需实轴界，顶边固定多项式取 \(O(1/k)\) 次幂后趋于一。先令 \(\epsilon\downarrow0\)，再对 \(t>0\) 取下确界。实平面极限为二范数弱极限的连续代表。由 Fourier 支撑定理，逆变换支于原点的半径 \(L_R(\alpha)\) 闭盘。也可在测试支于 \(X\cdot e>L_R(\alpha)+\delta\) 时将 \(\eta\) 平移 \(iT e\)，测试核经实变量分部有任意多项式衰减和 \(e^{-T(L_R(\alpha)+\delta)}\) 因子，令 \(T\to\infty\) 即得。提取常相位收敛的子列，中心因子在帽内取极限只留下模一常数和 \(e^{i\eta\cdot\pi_* c}\)，故原剖面的支撑中心为 \(\pi_* c\)。公式 (11) 来自 \(l\le L_R(\alpha)\)，取 \(t=\operatorname{arcosh}(l/R)\)。

同一正规性还给出帽心的点值收敛。因此
\[
                   b=\int\phi_-(X)\,dX.
\]
由 (2)，负向剖面在盘外剩余部分所需的平方范数至少为 \(|b-p_0\bar C_0|^2/(V-p_0)\)。于是
\[
        1\ge 2p_0|C_0|^2+\frac{|b-p_0\bar C_0|^2}{V-p_0}.
\]
代入 (2) 化简得 (10)。若 \(V=p_0\)，直接用 \(b=p_0\bar C_0\) 得 \(s=0,\ |b|^2=p_0/2\)。若有多个互不相交的盘且双峰关系中使用同一弱实相，可用面积和替代 \(p_0\)，两份剖面和 \(b,s\) 始终共用。

## 7　能否从酉性直接推出零失谐

单凭实轴酉性、互易、秩一和极限剖面数值还不够。给定任意有限实 \(s\)，选与 \(P\) 不交的有界圆盘 \(Q\)，取
\[
 c_1>0,\quad p_0 c_1^2=1/4,\quad |Q|=p_0(1+4s^2),\qquad
 |Q|c_1\bar z_1=(1-is)/2-1/4 .
\]
令 \(g=c_1 1_P+z_1 1_Q\)。则 \(2\|g\|_2^2=1\)，且 \(c_1\int\bar g=(1-is)/2\)。可取 \(Ju_k=u_k\) 的单位角函数，两帽剖面为 \(g,\bar g\)。具体在正帽置 \(k\widehat g(k\pi_d\omega)\) 乘一张在帽心附近为一的光滑截断，在负帽按 \(J\) 补全，其余为零，最后归一化。这里取固定方向，Fourier 正号的逆变换与 §1 一致，原变换用负号。由变量代换及 Plancherel，归一化因子趋于一，帽心给 \(b=\int\bar g\)。设 \(\gamma>0\) 指数小，\(k_0=k-s\gamma\)。则抽象算子
\[
       I-\frac{2i\gamma}{z-k_0+i\gamma}u_k u_k^*
\]
实轴酉、互易，且其按 §3 反算的远幅列在 \(P\) 上满足第 170 轮的两项极限读数，弱相参数取一。这里没有实现指数级读数精度、指定几何的支撑半径或真空实体。特别地，使用了光滑角截断，不能把它当成真实的解析远幅。下一步要利用实体对极点辐射的额外限制。以上为纸笔推导，未做形式化验证。
