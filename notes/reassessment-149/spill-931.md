# 第 931 轮　精确匹配势趋向真壁时的外溢下界

[929](match-929.md) · [930 逆审](strategy-930.md) · [926](band-926.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　可直接把反例路线闭合的一种充分条件

固定合法 \(D\Subset J\Subset O\)，允许没有 \(D\)。实有界 \(Q_j\ge0\) 在 \(O\setminus\bar D\) 内，区外延零，允许上界随级发散。原束在 \(D\) 外加 \(Q_j\) 的真实解 \(u_j\) 假设在 \(O\) 外已**精确**等于 \(U_O\)。这一步已有 [929](match-929.md) 的有效实现，但下述额外要求并未实现。记 \(t=\operatorname{dist}(x,J)\) 于外部，
\[
 \sigma_j=\sup_{v\in H^1(J),\ v|_D=0,\ v\ne0}
 \frac{\|v\|_{L^2(J)}}{(\|v\|_{H^1(J)}^2+\int_J Q_j|v|^2)^{1/2}},
 \qquad \mu_j=\int_{O\setminus\bar J}t^2 Q_j.
\]
在 \(\partial J\) 不加边界条件。若
\[
                         \sigma_j+\mu_j\to0 ,                        \tag{1}
\]
则 \(J,O\) 本身同测，构成原题反例。内侧 \(Q_j\) 在 \(J\setminus\bar D\) 各内紧集依测度趋无穷已足以使 \(\sigma_j\to0\)，由单位分母列的强二范数子极限可知。外侧允许靠壁的势有不消失甚至发散的总质量。

证法。把 \(u_j\) 向 \(D\) 补零，\(\partial O\) 处零迹，能量给
\[
        \|\nabla u_j\|_2^2+\int_O Q_j|u_j|^2=k^2\|u_j\|_2^2 .
\]
若二范数无界，归一后在 \(O\) 内有强二范数子极限，在 \(J\) 为零；向外接归一后的 \(U_O\)，极限在外部为零。在整个 \(J\) 外紧支测试，包括穿过 \(\partial O\) 的测试，由势能界及
\(\int Q_j|\psi|^2\le C_\psi\mu_j\)
知势项消失。极限为真空解，外域连通使之全零，矛盾。故不归一也能取极限，在 \(J\) 零，因 \(H^1\) 而在 \(\partial J\) 零迹，外部恰为同一束的 \(U_J\)。于是同测。此结论只是一条充分通路；未从假设有真反例推出可以用这些有限势逼近。

下文的定量结论还适用于任一固定 \(J\) 的精确仿制问题。可把上述 \(O\) 外的共同外场直接指定为 \(U_J\)，无需 \(\partial O\) 是零面，\(O\) 只作有界包络。若一开始就是这种指定，以下证明只用差场紧支和 (1)，无需第一段紧性。

## 二　必要的二阶矩代价

取 \(\epsilon_j=\|Q_j\|_\infty^{-1/2}\)，由 (1) 知 \(\epsilon_j\to0\)。令 \(q=\partial_{\nu_J}U_J\)，相位参数 \(|\xi|=1\)，\(v=\Re(\xi U_J)\) 向 \(J\) 内补零，\(p=\Re(\xi q)\)。则
\[
 \boxed{\quad
 \liminf_j\inf_{|\xi|=1}
 \left\{\frac{1}{\epsilon_j}\int_{O\setminus\bar J}Q_j v^2
              -\frac13\int_{\partial J}p^2\right\}\ge0 .\quad}       \tag{2}
\]
亦即实虚两列的 Gram 矩阵下界。真行波的每个投影在无穷远非平凡，由零值和 Cauchy 唯一性，右边的压力项有一致正下界。因此 \(\mu_j=o(\epsilon_j)\) 不可能。无重数、曲率符号、连通水平集或势的切向正则假设。

略去下标，记 \(w=\Re(\xi u_j)-v\) 在大包络外为零，\(E=\int Qv^2\)，
\(B_Q(f,g)=\int(\nabla f\cdot\nabla g+(Q-k^2)fg)\)，\(a_Q=B_Q+(1+k^2)\langle\cdot,\cdot\rangle\)。对零外迹并在 \(D\) 补零的测试，
\[
 B_Q(w,z)=\int_{\partial J}p z-\int Qv z,\qquad B_Q(w,w)=E.          \tag{3}
\]
第一式用 \(J\) 外流体法向为 \(-\nu_J\)。第二式在零外壁时由两解的能量直接相减。一般仿制时在更大球分部，外端值和导数相同。测试 \(w\) 给 \(B_Q(u_{j,\xi},w)=0\)，而 \(B_Q(u_{j,\xi},u_{j,\xi})\) 与 \(B_0(v,v)\) 为同一外球边界项，展开即得。所有量均在固定大球内计算。

令 \(T^2=a_Q(w,w)=E+(1+k^2)\|w\|_2^2\)。\(T>0\)，否则真实内域 \(J\setminus\bar D\) 上的非零实相在开集恒零。\(w/T\) 在 \(J\) 质量趋零。对 \(J\) 外固定紧支测试用 (3)，势项由 \(\sqrt E/T\le1\) 和 \(\int Q|\psi|^2\to0\) 控制。故任意强二范数子极限都是在外部消失的自由解，必零。于是
\[
             \|w\|_2^2=o(T^2)=o(E),\qquad T^2=(1+o(1))E .           \tag{4}
\]
对随级变化的相位也成立。因 \(|v|\le Ct\)，\(E\le C^2\mu\)。以下只需处理 \(E=O(\epsilon)\) 的子列。

## 三　剖面计算及等号

在固定法管内把 \(t\) 延成有符号法距，向外为正，\(y\) 为足点。取 \(s=t/\epsilon\)，\(\rho(y,s)=\epsilon^2 Q(y+\epsilon s\nu_J)\in[0,1]\)，
\[
 \psi(s)=
 \begin{cases} e^{s-1}-s_+,&s\le1,\\0,&s>1,\end{cases}
 \quad z=\epsilon\,p(y)\psi(s)\chi(t).
\]
\(\chi=1\) 在管中段、深处光滑截零，避开 \(D\)。\(z\in H^1\)。以 \(v=t_+p+O(t_+^2)\)、法管密度 \(1+O(|t|)\) 代入
\[
 a_Q(w-z,w-z)=E+(1+k^2)\|w\|^2-2\int_{\partial J}p z+
       2\int Qv z-2(1+k^2)\langle w,z\rangle+a_Q(z,z).
\]
令 \(b(s)=e^{2(s-1)}-s_+^2\) 于 \(s\le1\)，此函数非负且 \(s<1\) 时为正。\(2s_+\psi+\psi^2=b\)，而
\[
          2/e-\int_{-\infty}^1[(\psi')^2+b]\,ds=1/3 .
\]
确实被积式等于 \(2e^{2(s-1)}\) 加上 \(0<s<1\) 内的 \(1-2e^{s-1}-s^2\)（第 932 轮补回解释行的末项）。故
\[
 E=\frac{\epsilon}{3}\int p^2+a_Q(w-z,w-z)
   +\epsilon\int_{\partial J}\!\int_{s<1}(1-\rho)p^2 b\,ds\,dS
   +o(\epsilon).                                                   \tag{5}
\]
内端超出管处 \(\rho\) 可任意延在 \([0,1]\) 内，指数尾可忽略。切向梯度与无权质量均 \(O(\epsilon^3)\)，密度及 Taylor 误差 \(O(\epsilon^2)\)，(4) 控制其余项。得 (2)。

复两列之和若渐取等，则 \(a_Q(w-z,w-z)=o(\epsilon)\) 对两列成立，\(s<1\) 的每个紧区间上 \(\rho\to1\) 于 \(|q|^2 dS\,ds\) 的一范数。取 \(0<s<1\)，已消耗 (2) 的整个主量，故 \(t>\epsilon\) 的 \(\int Q|U_J|^2=o(\epsilon)\)，在 \(s>1\) 的固定紧区间有相同加权意义的 \(\rho\to0\)。没有假设能达到等号。常数来自一维剖面，尚无三维精确构造达到它。

**得失。** 现已排掉“势只在候选真件内部变硬，外侧消得任意快”的精确仿制路径。929 的固定正势带对 (1) 本来就有外侧残留，不能反向拿它声称某个 \(J\) 已满足 (1)。证明为纸笔推导，归一化与系数经独立 AI 复算。
