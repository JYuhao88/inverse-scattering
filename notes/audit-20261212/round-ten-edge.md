# 第十轮　真实单波的负同相分量与逐角排除

[上一轮分区](round-nine-edge.md) · [严格外壁判定](round-nine-closure.md) · [原有散射质量界](../traveling-chamber-scattered-mass.md) · [物理流困集](../physical-current-trapping.md)

固定任意非空有界连通光滑声软域 \(I\subset\mathbb R^3\)，外域 \(X=\mathbb R^3\setminus\overline I\) 连通。只用一次 \(k>0,\ d\in S^2\) 实的实验，取
\[
 p=e^{ikd\cdot x},\qquad U=p+s,\qquad U|_{\partial I}=0,
 \qquad (\Delta+k^2)U=0\ \text{于 }X ,
\]
\(s\) 满足 Sommerfeld 出射条件。设
\[
 \rho=|U|,\quad a+ib=\bar pU,\quad A=(-a)_+,\qquad
 J=\Im(\bar U\nabla U),\quad e=|J|^2/\rho^2 .
\]
在零点把 \(e\) 定为零。记 \(C_0\) 为 \(\{U\ne0\}\) 的无界分支，\(C\) 泛指其有界分支，数目为 \(m\)。

**结论。** 每一个有界分支都必须出现 \(a<0\)，而且负同相分量 \(A\) 在室内有定量下界。由 \(A\le (|s|-1)_+\)，只测算散射振幅超过入射振幅 1 的部分也足以给出排除条件。更一般地，每个室都要在每个旋转半平面里占有一定体积。对任意短的角弧也有体积下界，但允许任意光滑空间相移后，最优的角弧通量检验恰好回到物理流困集的一项能量。

尚未证明所有真实单波场都满足排除阈值，因而没有证明 \(\overline C_0\) 必与 \(\partial I\) 相交。最后给出一个精确的有界域模型，说明横向尺度不能从局部不等式中任意删去。

**证据范围。** 第 1 至 4 节对应[合并送审原文](../../experiments/danus/signed-runs/round10-phase/proposal.json)和 [Danus 事实 eacb70296f2d4cd8](../../experiments/danus/signed-runs/round10-phase/eacb70296f2d4cd8.md)，独立 AI 审稿通过，见[回执 4c0c763a98f8a5ae](../../experiments/danus/signed-runs/round10-phase/receipt.json)及[逐步复核](../../experiments/danus/signed-runs/round10-phase/verification.json)。第 1、2 节的单独初稿曾两次遇到网关错误，[首次](../../experiments/danus/signed-runs/round10-edge/gateway-error/receipt.json)和[再次](../../experiments/danus/signed-runs/round10-edge/gateway-error-2/receipt.json)均无事实号，未计作接受。第 5 节未送审。本文未给出完整的 Lean 内核证明。

## 1　可直接用于一次正问题的条件

取任意垂直于 \(d\) 的单位方向 \(u\)。在 \(\overline X\) 中，\(\{|s|=1\}\) 包括物理壁，且由远区衰减是紧集。取沿 \(u\) 包含此集的闭板带，宽为 \(W\)。每个有界分支都在带内，因为它的边界满足 \(U=0\)，线性坐标 \(u\cdot x\) 的极值在边界。记
\[
 \delta=\frac{\pi^2}{k^2W^2},\qquad c=\left(\frac{\delta^3}{820}\right)^2,
 \qquad v=2|B_{\pi/k}|=\frac{8\pi^4}{3k^3}.
\]
若 \(\delta\ge1\)，则没有有界分支。否则每个有界分支都满足
\[
 \boxed{
 \|A\|_{L^2(C)}>c\,\|U\|_{L^2(C)},\qquad
 \sup_C A > \frac{\delta^3}{420}\left(\frac{\int_C |U|^2}{|C|}\right)^{1/2} .
 \ }                                                       \tag{1}
\]
板带也可逐室选取。常数来自下述统一估计，没有主张最优。

* **全局排除。** 对每个 \(0<\gamma<1\)，
  \[
  m v\ \le\sum_C|C|\ \le\ \gamma^{-2}
       \left[\int_X(\gamma^2-\rho^2)_+ + c^{-2}\int_X A^2\right].       \tag{2}
  \]
  两项均由远区衰减而只有有界支撑。若右端小于 \(v\)，则 \(m=0\)，所有匹配体都包含于 \(I\)。若物理壁有一个非解析点，则对任意可容许比较体唯一。
* **触壁排除。** 取任何非空连通开集 \(B\subset\{U\ne0\}\)，使其闭包遇到物理壁，且 \(\int_B\rho^2\) 有限。若 \(\int_X A^2\le c^2\int_B \rho^2\)，则 \(B\subset C_0\)，排除所有严格包围 \(\overline I\) 的匹配体。此结论仍允许横交。
* 因 \(a=1+\Re(\bar p s)\)，以上两个充分条件中均可把 \(A\) 换成更大的 \((|s|-1)_+\)。

式 (2) 对 (1) 逐室求和即可。体积下界来自 **d8352ab801b2abc0** 的双符号论证。两实相位在室内线性独立，否则延拓到远区与同一入射的正弦、余弦振荡矛盾。取变号实组合，各符号域给出一个商为 \(k^2\) 的 Dirichlet 试函数，使用 Faber–Krahn 不等式。比较体结论来自 [dad617b65e58d1f2](round-nine-edge.md)。触壁结论直接由 (1) 反证。若存在严格包围体，其壁在 \(X\) 中是零面，把 \(C_0\) 与物理壁隔开一个正距离。

## 2　定量下界的证明

以下积分限于固定 \(C\)。令 \(M=\int_C\rho^2\)。由零边界值及有界导数，\(\Re U,\Im U,\rho,a,b\in H^1_0(C)\)。可对每个实函数截去绝对值不超过 \(\epsilon\) 的部分，在其余两段分别减去相应端点，再令 \(\epsilon\downarrow0\)。这些函数支撑紧含于 \(C\)，在 \(H^1\) 收敛，参见 [2896cdc8c6e1033b](conductance.md)。无需假设零集正则。

### 2.1　相对相位上的常密度

只在局部写 \(U=\rho e^{i\varphi}\)，令 \(\alpha=\varphi-kd\cdot x\bmod 2\pi\)。相位的梯度及周期函数在整个 \(C\) 上有定义。下标 \(d\) 表示方向导数或向量的 \(d\) 分量。用 \(U\) 和 \((d\cdot x)U\) 测试方程得
\[
 \int|\nabla U|^2=k^2 M,\qquad \int J_d=0 .
\]
写 \(E=\int e=\int\rho^2|\nabla\varphi|^2,\ h=E/(k^2M)\)。横向一维 Poincaré 不等式给出
\[
 k^2\delta M\le\int|\partial_u\rho|^2,\quad
 \int\rho_d^2\le k^2(1-\delta)M-E .
\]
因补零后的非零 \(L^2\) 函数不可能沿 \(d\) 方向恒定，故 \(\delta<1\)。

有符号测度 \(J\cdot\nabla\alpha\,dx\) 由 \(\alpha\) 推到圆上，恰为 \(E\,dt/(2\pi)\)。其总质量为 \(E-k\int J_d=E\)。用周期测试 \(F(\alpha)\) 乘一个 \(\rho\le\epsilon\) 时为零、\(\rho\ge2\epsilon\) 时为一的截断，代入 \(\operatorname{div}J=0\)。由 \(|J|\le\rho|\nabla U|\)，截断误差受常数乘 \(\int_{0<\rho\le2\epsilon}|\nabla U|^2\) 控制，趋于零。因此推前消去一切周期导数，得到常密度。特别地
\[
 k\int F'(\alpha)\rho^2\varphi_d=\int F'(\alpha)\rho^2|\nabla\varphi|^2.       \tag{3}
\]

### 2.2　沿入射方向完成平方

取 \(\lambda=\sqrt{1-2\delta/3}\)，\(\theta=\pi/2+\delta/8\)。在 \(|t|\le\theta\) 取 \(F(t)=-\lambda\tan(\lambda t)\)，在余弧 \(N=[\theta,2\pi-\theta]\) 线性接回，周期延拓。因
\[
  \pi/2-\lambda\theta\ge(\pi/6-1/8)\delta>\delta/3,
\]
有 \(|F|\le3/\delta\)，线性段斜率不超过 \(3/\delta\)。在线性段之外 \(F^2+F'+\lambda^2=0\)。全圆有
\[
 F^2+F'+\lambda^2\le13\delta^{-2}1_N,\qquad -1-F'\le9\delta^{-2}.
\]
先取光滑 \(F\)，交叉项分部积分后用 (3) 得
\[
 0\le\int|\rho_d+k\rho F(\alpha)|^2
 =\int\rho_d^2 + k^2\int\rho^2(F^2+F')(\alpha)
       -\int F'(\alpha)\rho^2|\nabla\varphi|^2 .
\]
分部积分可用前述截断，误差为 \(O(\epsilon\int_{\epsilon<\rho<2\epsilon}|\nabla U|)\)。再对分段光滑函数作对称周期光滑化，在角点取左右导数均值，两个上界仍成立。合起来得到
\[
 \delta^3\le39 M^{-1}\int_{\alpha\in N}\rho^2+27h .
\]
在 \(N\) 上 \(-\cos\alpha\ge\sin(\delta/8)\ge\delta/9\)。故无论取
\(\eta=\eta_2=\|A\|_2/\sqrt M\) 或 \(\eta=\eta_\infty=\sup_C A\sqrt{|C|/M}\)，均有
\[
                    \delta^3\le3159\,\eta^2/\delta^2+27h .                \tag{4}
\]

### 2.3　负相位弧控制 \(h\)

对上确界取 \(\epsilon=\sup_C A\)。弧 \(2\pi/3\le\alpha\le4\pi/3\) 上 \(\rho\le2\epsilon\)。将两个实相位各自截到 \([-t,t]\) 后作测试，得
\[
 \int_{\rho\le t}|\nabla U|^2
 \le k^2 t\int(|\Re U|+|\Im U|)\le\sqrt2 k^2 t\sqrt{|C|M}.
\]
由第 2.1 节，此弧上的有符号积分为 \(E/3\)。用
\(J\cdot\nabla\alpha\le|\nabla U|^2+k\rho|\nabla U|\)，得 \(h\le15\eta_\infty\)。若 \(\eta_\infty\le\delta^3/420\)，式 (4) 将给出 \(1\le3159\delta/420^2+405/420<1\)。

对 \(L^2\) 界，利用真实平面波满足
\[
 \Delta a=2k b_d,\qquad \Delta b=-2k a_d,\qquad
 \int|\nabla a|^2=\int|\nabla b|^2=k^2 M .
\]
最后一式由两个方程分别测试知两项相等，再用 \(\int J_d=0\) 得其和。第一式用 \(A\) 测试，第二式用 \(T=\max(-A,\min(b,A))\) 测试。记 \(H=\{a<0,\ |b|<A\}\)，得到
\[
 \begin{aligned}
 \int|\nabla A|^2&=2k\int A b_d\le2\eta_2 k^2 M,\\
 \int_H|\nabla b|^2&\le 2k\|A\|_2\|a_d\|_2+
                   \|\nabla A\|_2\|\nabla b\|_2
          \le (2\eta_2+\sqrt{2\eta_2}) k^2 M.
 \end{aligned}
\]
这里在 \(H\) 内 \(\nabla T=\nabla b\)，其余地方几乎处处为 \(\pm\nabla A\)。在 \(H\) 上
\[
 J\cdot\nabla\alpha=\rho^2|\nabla\alpha|^2+k(a b_d-b a_d)
       \le|\nabla a|^2+|\nabla b|^2+kA(|a_d|+|b_d|).
\]
这条弧长为 \(\pi/2\)，故 \(h/4\le6\eta_2+\sqrt{2\eta_2}\)，从 \(0\le\eta_2\le1\) 得 \(h\le30\sqrt{\eta_2}\)。若 \(\eta_2\le(\delta^3/820)^2\)，式 (4) 将给出 \(1\le3159\delta^7/820^4+810/820<1\)，完成 (1)。

## 3　所有旋转半平面和更窄的扇区

取 \(R\) 充分大，\(\overline I\subset B_R\)，在 \(|x|\ge R\) 有 \(\rho\ge1/2\)。所有 \(C\) 均在 \(B_R\)。固定任意实 \(\beta\) 和 \(0\le\tau<c\)，在 \(X\cap B_R\) 内取开集
\[
 N_{\beta,\tau}=\{\rho>0:\operatorname{dist}_{S^1}(\alpha,\beta+\pi)<\pi/2-\tau\}.
\]
则至少有 \(m\) 个**不同的连通分支** \(D\) 分别满足
\[
 \lambda_1(D)<\Lambda_\tau,\qquad
 |D|>|B_{\pi/\sqrt{\Lambda_\tau}}|,\qquad
 \Lambda_\tau=k^2\frac{(\sqrt{2c}+\tau)^2}{(c-\tau)^2}.                    \tag{5}
\]
取 \(\tau=0\) 得 \(\Lambda_0=2k^2/c\)。再取 \(\beta=0\)，因负半面包含于 \(\{|s|>1\}\)，后者的 Dirichlet 谱在 \(2k^2/c\) 严格以下至少有 \(m\) 个计重特征值。扩到较大开集后不能据此断言这些分支仍互不连通。

证明时仅把第 2 节的室内解改写成 \(e^{-i\beta}U\)，仍以 \(p\) 为比较波，得到相应的 \(a,b,A,\eta_2\)。这一步不需要新的散射实验。令 \(H=(A\cos\tau-|b|\sin\tau)_+\)。则 \(0\le A-H\le\tau\rho\)，
\[
 \|H\|_2\ge(\eta_2-\tau)\sqrt M,\qquad
 \|\nabla H\|_2\le k\sqrt M(\sqrt{2\eta_2}+\tau).
\]
由 \(\eta_2>c\)，商严格低于 \(\Lambda_\tau\)。在 \(H>0\) 的每个连通分支上，截断给出 \(H^1_0\) 性质，至少一个分支的商严格小于界。扇区避开全部零点，不能连通两个不同的 \(C\)，故逐室所选分支不同。再用 Faber–Krahn 即得 (5)。

## 4　任意短弧和空间相移

写 \(K=\overline B_R\setminus I\)，并定义只用实际场的下界
\[
 D(u)=\sup_{0<t<k^2}\left(tu-\int_K(t-e)_+\right).
\]
开外域内 \(J\) 解析，远处趋于 \(kd\)，故 \(J\ne0\) 几乎处处。可用存在某定向非零有限阶导数的可数个盒子覆盖，逐纤维用 Rolle 定理和 Fubini。于是 \(e>0\) 几乎处处，支配收敛给 \(t^{-1}\int_K(t-e)_+\to0\)。因此 \(u>0\) 时 \(D(u)>0\)，每个体积至少为 \(u\) 的可测子集上 \(\int e\ge D(u)\)。

取任意整数 \(n\ne0\)，实函数 \(\psi\in C_c^\infty(\mathbb R^3)\)，任意正长 \(\ell\) 的圆弧 \(B\)。在非零点定义
\[
 \Theta=n\alpha+\psi\bmod 2\pi,\qquad
 L=J\cdot\nabla\Theta/n=e-kJ_d+J\cdot\nabla\psi/n .
\]
零点处令 \(L=0\)。由 \(e\le|\nabla U|^2\)，\(L\) 在 \(K\) 有界。每个 \(C\) 都满足
\[
 \int_{C\cap\{\Theta\in B\}} L
       =\frac{\ell}{2\pi}\int_C e\ge\frac{\ell D(v)}{2\pi}.
\]
若存在有界分支，它在每条弧中占据的体积因而至少为 \(\ell D(v)/(2\pi\|L\|_{L^\infty(K)})\)。

**任意平移优化的限度。** 令 \(T\) 为 \(J\) 的整条轨迹始终留在 \(K\) 的点集。对每个固定 \(n,B\) 都有
\[
 \boxed{\quad
 \inf_{\psi\in C_c^\infty(\mathbb R^3;\mathbb R)}
 \frac{2\pi}{\ell}\int_{K\cap\{\Theta\in B\}}(L)_+
      =\int_T e \ \ge\ D(mv).\quad}                                  \tag{6}
\]
因此任意一次测试值低于 \(D(v)\) 就能排除所有有界分支。将 \(n\) 和 \(B\) 换成更大的倍数和更短的弧，在允许全部空间平移后仍得到同一个最优值。

证明使用 [80e6ed2f72523a96 的流与极小极大公式](../physical-current-trapping.md)。\(J\) 在实体上补零，给出保体积完备流。物理壁和内部零点都是平衡点，轨迹不可能在有限时间触及后又离开。因此每个 \(C\) 和 \(T\) 都不变。对其中任一个不变集 \(V\)，沿流微分有 \(\int_V J\cdot\nabla\psi=\int_V J_d=0\)。对周期光滑 \(F\)，令 \(F(\Theta)\) 在零点为零，沿每条非平衡轨迹的导数是 \(n F'(\Theta)L\)，一致有界。于是支配收敛和不变性给 \(\int_V F'(\Theta)L=0\)，有符号推前的密度必为 \(\int_V e/(2\pi)\)。这同时证明逐室断言及 (6) 的下界，因 \(T\) 包含所有 \(C\)。

反向对任意 \(\psi\) 在 \(K\) 邻域加常数，外面用紧支截断。\(L\) 不变，而圆周平均使弧指示函数在非零点的均值为 \(\ell/(2\pi)\)。所求下确界至多为 \(\inf_\psi\int_K(e-kJ_d+J\cdot\nabla\psi/n)_+\)。在 \(K\) 上 \(\psi/n-kd\cdot x\) 的梯度可以取遍紧支光滑实函数的梯度。应用前述公式取权 \(e\)，恰得 \(\int_T e\)。这里没有把困流集 \(T\) 等同于有界非零分支之并。

## 5　进一步检验和反向对照，未列入送审

### 5.1　窄板带内的常数改进

当 \(\delta>3/4\)，第 2.2 节可改取 \(\lambda=1/2,\ \theta=2\pi/3\)。此时余弧的线性段斜率为 \(3\sqrt3/(2\pi)\)，整个圆周 \(F'\ge-1\)。因而完成平方后与相位能量相乘的项 \(-1-F'\) 非正，可整项丢弃。在余弧上 \(-\cos\alpha\ge1/2\)，得到
\[
 \frac{\|A\|_2}{\sqrt M}
 \ge\frac12\sqrt{\frac{\delta-3/4}{1+3\sqrt3/(2\pi)}} .
\]
这比统一下界在例如 \(\delta=0.9\) 时大得多。非严格不等号在转用严格谱阈值时须留余量。

### 5.2　横向尺度无法从室内论证中删掉

下面的精确例子有两个独立实相位。固定整数 \(j\ge2\)，取 \(L_j^2=(j^2-1)\pi^2/3,\ k_j^2=4+6/(j^2-1)\)。在盒子 \((0,L_j)^2\times(0,\pi)\) 中令
\[
 \delta_j=\pi^2/(k_j^2L_j^2),\quad
 P=\sin(\pi x/L_j)\sin(\pi y/L_j),\quad
 Q=\sin(j\pi x/L_j)\sin(\pi y/L_j),\quad
 U_j=i P\sin(2z)+\delta_j^3 Q\sin z .
\]
两项的 Dirichlet 特征值恰为 \(k_j^2\)。内部共同零集只是 \(z=\pi/2,\ x=l L_j/j\) 上的有限条线段，去掉后仍连通，因为 \(xz\) 截面是去掉有限点的矩形。比较波取 \(p_j=e^{ik_j z}\)。主项的相对实部为 \(P\sin(2z)\sin(k_j z)\)。两正弦符号相反时，绝对值之和至多 \((k_j-2)\pi=O(\delta_j)\)，这些 \(z\) 的总长度为 \(O(\delta_j)\)。故负部的上确界为 \(O(\delta_j^2)\)，相对 \(L^2\) 比为 \(O(\delta_j^{5/2})\)。第二项振幅 \(O(\delta_j^3)\) 不改变这两个上界，且 \(\|U_j\|_2/\sqrt{|C|}\) 有统一正下界。

甚至 \(\sup(|U_j-p_j|-1)_+=O(\delta_j^2)\)。将模平方减一后，主项至多为
\[
  P[-\sin^2(2z)+2|\sin(2z)|\,|\sin(2z)-\sin(k_jz)|]
       \le P\pi^2(k_j-2)^2.
\]
第二项的影响仍为 \(O(\delta_j^3)\)。如需同一波数，可作等比例缩放，不改变这些无量纲比率。

所以仅靠有界室、两实相位独立和 Helmholtz 方程，无法要求一个与横向尺度无关的正比例下界。盒子模型没有提供光滑内障碍物与出射修正，不能据此判断真实散射中 \(\overline C_0\) 会不会避开物理壁。
