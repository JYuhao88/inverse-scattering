# 第 1409 轮　向北极收缩的纬带与全方向密度的代价

[双圆固定带证明](rhigh-1409.md) · [高阶交叉](high-1409.md) · [组合层转移](audit-meridian-1068.md)

## 一　量词和结论

沿用 [双圆稿前两节](rhigh-1409.md) 的归一化。取 \(k=1,\ p=e^{iy}\)，内外截面半径 \(0<a<b\)，定义
\[
 h=\min(1,b-a),\quad \eta=1-a/b,\quad 0<\delta<2,\quad
 A=a\min(1,\sqrt\delta/\eta),\qquad
 E=A\sqrt\delta=a\min(\sqrt\delta,\delta/\eta).
\]
这里 \(\delta\) 可随 a,b 变化。以下 \(c,\epsilon,E_0>0\) 为绝对常数。假设 \(E\ge E_0\)。

平面坐标取 \(x+iy=r e^{i(\varphi+\pi/2)}\)，频谱变量 \(w=e^{-i\psi}\)。以
\[
 p+\int e^{ir\cos(\varphi-\psi)}
       \left(d\nu_0+d\nu_1+g(\psi)\frac{d\psi}{2\pi}\right)
\]
入射，\(\nu_0,\nu_1\) 是有限复测度，仅要求 \(\nu_1\) 支于 \(\cos\psi\le1-\delta\)。内圆真实外总场为 U，圆周范数取归一角测度。则
\[
 \boxed{\displaystyle
 \frac{\sqrt{b/A}}h\|U(b,\cdot)\|_2
 +\|\nu_0\|_{\rm TV}+e^{-cE}\|\nu_1\|_{\rm TV}
 +\frac{\|g\|_2}{\sqrt A}\ \ge\ \epsilon.}                         \tag{S1}
\]

三维以 y 为旋转轴，截面坐标 \(x=\rho-R\)。对**每个已固定的** \(a,b,\delta\)，存在 \(R_0=R_0(a,b,\delta)\) 和两圆的 \(C^2\) 法图邻域，满足以下结论。取任意 \(R\ge R_0\) 和邻域中的两条光滑图，旋转成严格嵌套的实心环体 I、O。可预先缩小邻域并增大 \(R_0\)，保证每对均连通、外域连通、远离轴。允许三维入射
\[
 p+\int_{S^2} e^{i\omega\cdot X}
       \big(d\mu_0(\omega)+d\mu_1(\omega)+f(\omega)\,dS(\omega)\big),
 \qquad \operatorname{supp}\mu_1\subset\{\omega:\omega_y\le1-\delta\}.
\]
测度有限，\(f\in L^2(S^2,dS)\)，三者均无旋转对称要求，任一项可为零。记 \(m_R\) 为 I 的真实外总场在 O 整壁按法图角和方位角取的归一均方根，无半密度。置
\[
  \beta(t)=\sqrt{1-t^2},\qquad
  N_R(\mu)=\int_{S^2}(1+R\beta(\omega_y))^{-1/2}\,d|\mu|(\omega).
\]
则适当减小绝对常数 \(\epsilon\) 后，
\[
 \boxed{\displaystyle
  \frac{\sqrt{b/A}}h\,m_R+N_R(\mu_0)
          +e^{-cE}N_R(\mu_1)+\frac{\|f\|_2}{\sqrt{RA}}
   \ \ge\ \epsilon.}                                                \tag{S2}
\]
同测时由 Rellich 定理和外域唯一延拓有 \(m_R=0\)。令 \(\mu_0\) 为近北极帽内的漏入、\(\mu_1\) 为帽外部分，即可检验同一辅助谱在两个区域的联合代价。特别地，

* 仅用 \(\mu_1\)，且支撑上 \(\beta\ge\beta_*\ge0\)，同测必有
\[
          \|\mu_1\|_{\rm TV}\ge
               \epsilon\sqrt{1+R\beta_*}\,e^{cE}.                   \tag{S3}
\]
* 仅用 f，取 \(\delta=1\)，此时 \(A=E=a\)。对充分大 a，所有方向可用时仍有
\[
           \frac{\sqrt{b/a}}h\,m_R+
                         \frac{\|f\|_2}{\sqrt{Ra}}\ge\epsilon .       \tag{S4}
\]
这里取 \(\delta=1\) 只选择证明中的权，f 的支撑没有限制。实际上增大绝对常数 \(E_0\) 并减小 \(c,\epsilon\) 后，对每个固定 a,b 可对全部允许的 \(\delta\) 共用门槛和邻域，见第四节末。

## 二　截面指标上的有限差分

记 \(D_z''+(1-(z^2-1/4)/r^2)D_z=0,\ D_z(a)=0,\ D'_z(a)=1\)，令 \(F(z)=D_z(b)/h\)。正弦核 Volterra 迭代中，自由项在整段至多 h。保留
\(\int_a^b r^{-2}dr=\eta/a\)，得到整函数界
\[
            |F(z)|\le \exp((|z|^2+1/4)\eta/a).                     \tag{S5}
\]
\(F\) 在实轴为实。若
\[
 c_m=1+\int w^m(d\nu_0+d\nu_1+g\,d\psi/(2\pi)),\qquad
 H_m=J_m+iY_m ,
\]
则对正整数 m，角向分离和 Wronskian 给出 [双圆稿 (R3)](rhigh-1409.md)
\[
 |\widehat U_m(b)|=\frac{2h|F(m)c_m|}{\pi\sqrt{ab}\,|H_m(a)|}.       \tag{S6}
\]
以下权在共振角阶自动消失，无需除以 \(F(m)\)。

固定 \(B=8\)，取足够小的绝对常数 \(\gamma>0\)，使
\[
  \gamma\le1/256,\qquad 2(3+B)^2\gamma<(\log2)/4 .
\]
取整数
\[
 H=\left\lceil\frac8{\sqrt{2\delta}}\right\rceil,\qquad
 n=\left\lfloor \gamma a\min\!\left(\frac1H,\frac1{H^2\eta}\right)\right\rfloor,
 \qquad L=nH .
\]
注意 H 与 Hankel 函数 \(H_m\) 的区别。
因 \(4\le H\le8/\sqrt\delta\)，增大 \(E_0\) 可使 \(n\ge100\)，并有
\[
 n\asymp E,\quad L\asymp A,\quad
 \tfrac{\gamma a}2\min(1,1/(H\eta))\le L\le\gamma a,\qquad
                 \eta L^2/a\le\gamma n .                           \tag{S7}
\]
例如取整前 n 至少为 \(\gamma E/64\)。以下比较常数允许含已固定的 \(\gamma\)。

取独立均匀整数 \(q\in[L,2L-1]\) 及 \(j_1,\ldots,j_n\in[0,H-1]\)。用 \(m=q+S,\ S=\sum_i j_i\) 的分布 \(\omega_m\) 作非负权。其支撑在 \([L,3L]\)，总质量一，单点质量至多 \(1/L\)。且在 \(I_L=[7L/4,2L]\) 的每个整数上
\[
                         \omega_m\ge1/(2L).                         \tag{S8}
\]
确实 \(\mathbb ES=(L-n)/2\in[3L/8,L/2]\)，\(\operatorname{Var}S\le nH^2/12\)。偏离均值至多 \(L/8\) 的事件有概率至少一半，这时 \(S\in[L/4,5L/8]\)，每个上述 m 的 \(m-S\) 都是允许的 q。

**带外衰减。** 令 \(P(T)=H^{-1}\sum_{j=0}^{H-1}T^j\)，差分 \(\Delta u(q)=u(q+1)-u(q)\)。固定 \(w=e^{-i\psi}\) 且 \(\cos\psi\le1-\delta\)。由 \(|1-w|\ge\sqrt{2\delta}\) 得 \(|P(w)|\le1/4\)。对每个 q，
\[
  \mathbb E_S[w^S F(q+S)^2]=P(w(1+\Delta))^n(F^2)(q).
\]
写 \(P(w(1+T))^n=\sum_k d_k T^k\)。差分的逐次积分公式以及半径 BL 的 Cauchy 圆给
\[
 |\Delta^k(F^2)(q)|\le \frac{k!}{(BL)^k}
     \exp\!\left(2(3+B)^2\eta L^2/a+\eta/(2a)\right),
       \qquad 0\le k\le n(H-1).
\]
这里实积分中心在 \([q,q+k]\subset[L,3L]\)。需要区分两段阶数。

1. \(0\le k\le n\) 时 \(k!\le n^k\)。单因子 \(P(w(1+T))\) 的第 j 个正次系数模至多
\(H^{-1}\binom H{j+1}\le H^j/(j+1)!\)。故
\[
   \sum_{k=0}^n |d_k|\frac{k!}{(BL)^k}
       \le\left(\frac14+\sum_{j\ge1}\frac{B^{-j}}{(j+1)!}\right)^n
       \le 2^{-n}.
\]
2. \(k>n\) 时直接用 \(d_k=\mathbb E_S[w^S\binom Sk]\)，因 \(S\le L\) 有
\[
   \sum_{k>n}|d_k|\frac{k!}{(BL)^k}
           \le\sum_{k>n}B^{-k}.
\]

由 (S7) 和 \(\gamma\) 的选择，指数误差被上述衰减吸收。乘 \(w^q\) 再平均有
\[
  \sup_{\cos\psi\le1-\delta}
           \left|\sum_m\omega_m F(m)^2w^m\right|\le e^{-cE}.         \tag{S9}
\]
单纯在所有阶数上以 \(k!\le L^k\) 估计会丢掉这里的 H 尺度。

## 三　原子信号与整圈误差

下面证明绝对常数界
\[
          \sup_{L\le m\le3L} |F(m)|\le C,\qquad
          M=\sum_m\omega_m F(m)^2\ge c_0>0                         \tag{S10}
\]
其中 m 取整数。若 \(b-a\le1\)，Volterra 核和自由项非负，\(F(m)\ge\sin(1)\)。由 (S5) 和 \(a\eta\le b-a\) 得上界。

对整个支撑，在 \(r\ge a\) 上 \(p_m(r)=\sqrt{1-(m^2-1/4)/r^2}\ge0.9\)。令 \(\Phi_m=\arg H_m\) 连续取相位，则
\[
 |H_m(r)|\asymp r^{-1/2},\qquad
 \Phi_m(b)-\Phi_m(a)=G(m)+O(1/a),\qquad
 G(m)=\int_a^b p_m(r)\,dr .
\]
这也用于薄层情形的 (S6)。理由是[高阶稿第二节](high-1409.md)的变量
\(z=r+\int_r^\infty(1-p_m)\,dt,\ v=p_m^{1/2}\sqrt r H_m\)
满足 \(v_{zz}+v=(p_m''/(2p_m^3)-3(p'_m)^2/(4p_m^4))v\)。扰动系数在此半线上相对 \(dz\) 的一范数至多 \(C m^2/a^3=O(1/a)\)，因为 \(|p'_m|\le C m^2/r^3,\ |p_m''|\le C m^2/r^4\)。从无穷处用正弦核迭代，v 与常模 \(\sqrt{2/\pi}\) 的出射波一致相差 \(O(1/a)\)，给出所述模与相位差。无需将 z 展成低阶幂。

以下 \(b-a\ge1\)，于是 \(h=1\)，
\[
 F(m)=\tfrac{\pi}2\sqrt{ab}\,|H_m(a)H_m(b)|
                 \sin(\Phi_m(b)-\Phi_m(a)).
\]
立得上界。为证下界，把 \(G\) 按实 m 定义在 \(I_L\) 上。置 \(\tau=\eta L^2/a\)，有
\[
  \tau/L\le -G'(m)=\int_a^b\frac{m}{r^2 p_m(r)}\,dr\le3\tau/L,
 \qquad
 \tau\ge\tfrac{\gamma^2}4\min(a\eta,a/(H^2\eta))
          \ge\gamma^2/8 .
\]
最后一步用 \(a\eta\ge a/(a+1)\ge1/2\)，\(a/(H^2\eta)\ge E/64\)。
另有 \(\tau/L\le\gamma\)。令 \(\alpha=1/128\)，剔除
\(\operatorname{dist}(G(m),\pi\mathbb Z)<\alpha\min(1,\tau)\)
的整数。整个相位区间长度至多 \(3\tau/4\)，涉及的坏区间至多 \(2+\tau\) 个。每个原像长度至多 \(2\alpha L\min(1,1/\tau)\)，故剔除个数至多
\[
    (2+\tau)(1+2\alpha L\min(1,1/\tau))
                  \le 2+\tau+6\alpha L<L/8 .
\]
至少 \(L/10\) 个整数留下，实际相位差到 \(\pi\mathbb Z\) 的距离在增大 \(E_0\) 后至少为 \(\alpha\min(1,\gamma^2/8)/2\)，因为 \(E\le\sqrt2 a\)。结合 (S8) 即得 (S10)。这同时覆盖相位总变化有界与无界两种情况。

置 \(K(w)=\sum_m\omega_m F(m)^2 w^m\)。由 (S10)、最大权和 Parseval，
\[
 \|K\|_\infty\le M\le C,\qquad
 \|K\|_2^2=\sum_m\omega_m^2 F(m)^4\le CM/L .
\]
另一方面由 (S6) 和 \(\sqrt a |H_m(a)|\le C\) 得
\[
 \left|\sum_m\omega_m F(m)^2 c_m\right|
 \le \sqrt M\left(\sum_m\omega_m|F(m)c_m|^2\right)^{1/2}
 \le C\sqrt M\,\frac{\sqrt{b/L}}h\|U(b,\cdot)\|_2 .
\]
将 \(c_m\) 展开，分别用 K 的全圆上界、(S9) 和二范数界控制三项，再用 (S7)、(S10) 即得 (S1)。

## 四　真实三维转移

先绕轴取平均。I、O 旋转不变，平均与解外问题可交换，指定波不变，外壁均方根不增。把 \(\mu_j\) 沿 \(t=\omega_y\) 推前得 \(\lambda_j\)，相应带权总变差不增。球面元为 \(dt\,d\chi\)，f 的推前为 \(u(t)dt\)，其中 \(u(t)=\int_0^{2\pi} f(t,\chi)d\chi\)，故
\(\|u\|_{L^2(dt)}\le\sqrt{2\pi}\|f\|_2\)。
轴对称谱的核是 \(J_0((R+x)\beta)e^{ity}\)。

固定 \(a,b,\delta\)。若 (S2) 对预定的小绝对常数 \(\epsilon\) 不成立于任何邻域和门槛组合，则可取 \(R_j\to\infty\) 和 \(C^2\) 收敛到两圆的法图，使左端始终小于 \(\epsilon\)。下述谱与场可沿此列变化。于是两个 \(N_R\) 和 \(\|f\|_2/\sqrt R\) 在此列有界，界可依赖已固定的 \(a,b,\delta\)。可抽取子列令左端各项分别收敛。还注意
\[
 \int_{-1}^1\frac{|u(t)|\,dt}{\sqrt{1+R\beta(t)}}
 \le \|u\|_2\left(\frac1R\int_{-1}^1\frac{dt}{\sqrt{1-t^2}}\right)^{1/2}
 \le C\|f\|_2/\sqrt R .
\]

如[双圆稿第二节](rhigh-1409.md)，在每个固定截面盒内用至多两个实方向的平面波替换核。具体令 \(z=R\beta\)。当 \(z\ge\sqrt R\)，以
\[
 (2\pi z)^{-1/2}\sum_{\pm} e^{\pm i(z-\pi/4)}e^{i(\pm\beta x+ty)}
\]
替换。当 \(z<\sqrt R\)，取 \(J_0(z)e^{i(\beta x+ty)}\)。前一段用固定阶大自变量展开，后一段用 \(\beta\le R^{-1/2}\) 和
\(|J_0(z)|+|J_0'(z)|\le C(1+z)^{-1/2}\)，均有误差
\(C_{\rm box}R^{-1/2}(1+z)^{-1/2}\)。每条分支的系数 \(\alpha_\pm(t)\) 受绝对常数乘 \((1+R\beta)^{-1/2}\) 控制。于是积分后的局部误差趋零。每条分支沿 \(\cos\psi=t,\ -\sin\psi=\pm\beta\) 推前。对 \(\lambda_j\) 得平面测度，保留支撑条件，范数至多 \(C N_R(\mu_j)\)。

对 \(u(t)dt\)，用 \(|dt|=\beta|d\psi|\)。单分支推前相对于 \(d\psi/(2\pi)\) 的密度为 \(2\pi\beta\alpha_\pm u\)，其平方范数为
\[
       2\pi\int_{-1}^1\beta |\alpha_\pm|^2 |u|^2dt
              \le C R^{-1}\|f\|_2^2 .
\]
这个换元保留了全向二范数界，极点无需截去。平面测度抽取弱星极限、密度抽取二范数空间的弱极限后，各自极限范数至多上述界的下极限。频谱空间紧，平面波核随实点连续且在固定盒上等度连续，所以入射在实紧集一致收敛。

最后使用[组合层转移第五节](audit-meridian-1068.md)及[双圆稿 (R6) 的证明](rhigh-1409.md)。半密度因子 \(\sqrt{\rho/R}\) 在固定盒上一致趋一。法图在 \(C^2\) 收敛，组合层外迹的近对角核受可积对数上界，离对角一致收敛，故拉回连续函数空间后按算子范数收敛。极限圆的组合层外迹可逆，外圈与内圈有已固定的正距。由此平均场的外壁均方根收敛到平面极限的 \(\|U(b,\cdot)\|_2\)，至多为未平均的 \(m_R\) 的极限。把上述极限代入 (S1)，其左端至多是 (S2) 左端极限的绝对常数倍。取三维 \(\epsilon\) 小于平面常数除以该倍数即得矛盾。这里没有对 \(R_0\) 的增长或法图邻域的缩小速度作估计。

**固定 a,b 后的统一性。** 以本节已证明的门槛常数 \(E_0\) 为准，要求 \(E(\delta)\ge2E_0\)。取 \(\delta/2<\delta'\le\delta\) 为二的整数次幂。则
\[
 E(\delta')\ge E(\delta)/2,\qquad A(\delta')\ge A(\delta)/\sqrt2 .
\]
原测度的支撑也满足 \(\delta'\) 的限制。因 \(E(\delta')\le a\sqrt{\delta'}\)，对固定 a,b 可能用到的 \(\delta'\) 只有有限个。把这些门槛取最大、图邻域取交，再把指数常数减半、右端常数除以 \(2^{1/4}\)，即得所称统一性。此步骤允许在给定两件后再按辅助谱选角度。它没有使门槛对 a,b 一致。

## 五　高阶交叉列上的解释

在[高阶交叉列](high-1409.md)上 \(a\asymp s^7,\ b-a\asymp s^6,\ \eta\asymp s^{-1}\)。预先给定 \(0<\delta_s<2\)，则
\[
 A\asymp s^7\min(1,s\sqrt{\delta_s}),\qquad
 E\asymp\min(s^7\sqrt{\delta_s},s^8\delta_s).
\]
若辅助方向离北极的最小角为 \(\theta_s\to0\)，取 \(\delta_s=1-\cos\theta_s\)，指数尺度即
\(\min(s^7\theta_s,s^8\theta_s^2)\)。所以 \(s^4\theta_s\to\infty\) 时指数趋无穷。若方向全在北半球，\(\beta_*\) 可取 \(\sin\theta_s\)，(S3) 的前因子相应为 \(\sqrt{1+R\sin\theta_s}\)。对不受支撑限制的全向二范数密度，(S4) 给同测必要条件
\[
                         \|f\|_2\gtrsim \sqrt R\,s^{7/2}.
\]
每个 s 先定半径和所需角度，再要求图足够近、R 足够大，可同时满足高阶构造的窗口条件。以上没有给出任意预设轴距列上的一致结论，也没有排除以任意大密度实现混束同测。它排除的是在这些近圆和轴距范围内，把相应辅助项降至上述代价以下并保持完整复零外壁。
