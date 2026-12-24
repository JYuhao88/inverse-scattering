# 第 932 轮　法向薄势近极限厚度时，真压力电流必须在壁面无散

[931](spill-931.md) · [152 常值势垒的第一阶](barrier-152.md) · [815](loops-815.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　适用于任意固定真件的仿制判据

固定合法 \(J\)、单束 \(k,d\)，可预置 \(D\Subset J\)，亦可无 \(D\)。在 \(D\) 外取有界非负实势 \(Q_j\) 和原束真实解 \(u_j\)，势支撑在 \(J\) 的外平行加厚 \(J_{a_j}\) 的闭包，\(a_j\to0\)。假定每级都与 \(J\) **精确同测**。取 931 的
\[
      \epsilon=\|Q_j\|_\infty^{-1/2}\to0,\qquad
      \sigma=\sigma_j\to0,\qquad \gamma=\sigma+\epsilon .
\]
下略 \(j\)。令 \(\Sigma=\partial J,\ q=\partial_\nu U_J\)，外法向凸球主曲率为正，\(H=\kappa_1+\kappa_2,\ K=\kappa_1\kappa_2\)。

**结论。** 必有 \(a\ge\epsilon-C\epsilon^3\)。若另有
\[
               (\sigma+\epsilon)^2(a-\epsilon)_+=o(\epsilon^3),     \tag{1}
\]
则
\[
          \operatorname{div}_\Sigma\Im(\bar q\nabla_\Sigma q)=0.     \tag{2}
\]
特别当 \(\sigma=O(\epsilon)\) 时，外扩 \(a\le(1+o(1))\epsilon\) 已够。任一非零压力连通分量有单值相位即违反 (2)。若 \(A=\liminf (a-\epsilon)/\epsilon^3\) 有限，无需另设 (1)，沿取到下极限的子列就有 (2)，且对每个单位实相 \(p=\Re(\xi q)\) 逐点有
\[
       p(Ap+L_0 p/6)\ge0,\qquad
       L_0=-\Delta_\Sigma-k^2+K-H^2/4.                               \tag{3}
\]
在 \(q\ne0\) 处这等价于 \(Aq+L_0q/6=g q,\ g\ge0\) 实。因两个实线性泛函之积对所有向量非负，后一泛函必为前者的非负倍数。

此处对任意形状的真壁使用实际压力，势可以完全不对称。不假设原题的同测对可被这样仿制。若另有外件 \(O\) 满足 931 的假设，在本轮近极限厚度下 \(\mu=O(\epsilon)\)，故 931 已给 \(J,O\) 同测，此判据便适用于该反例路径。

## 二　精确的法管比较

法距 \(t\) 向外为正，管密度 \(m(t)=(1+t\kappa_1)(1+t\kappa_2)\)。把平行面按法线拉回，在固定面元上写
\[
 h=m^{1/2}U_J,\quad H_t=\partial_t\log m,\quad
 L_t=m^{1/2}(-\Delta_{\Sigma_t})m^{-1/2}
        -k^2+\tfrac12\partial_t H_t+\tfrac14 H_t^2 .
\]
由法坐标方程 \(h''=L_t h\)，且 \(\tfrac12 H'_0+\tfrac14 H^2=K-H^2/4\)。故
\[
 h(a)=a q+a^3 L_0 q/6+O(a^4),\qquad
 h'(a)=q+a^2 L_0 q/2+O(a^3)
\]
在所需任意固定切向阶成立。对实投影沿用 \(h\)，以 \(p\) 替代 \(q\)。

由于 \(J_a\) 外连通，外场精确给面 \(t=a\) 的两项数据，内侧法导以弱意义取同一数值。取试验 \(z\) 在 \(J_a\) 内满足
\[
       m^{1/2}z=\chi(t)e^{(t-a)/\epsilon} h(a)
\]
并在深处截零，截断固定于法管，避开 \(D\)。写 \(u\) 为对应实相，\(w=z-u\) 在 \(J_a\setminus\bar D\) 两端零迹。用 \(B_Q\) 表示该域的能量减 \(k^2\) 质量，\(M=\epsilon^{-2}\)。有
\[
 \begin{split}
 B_Q(w,w)+\int(M-Q)z^2
       &=B_M(z,z)-B_Q(u,u)\\
       &=B_M(z,z)-B_0(U_{J,\xi},U_{J,\xi};0<t<a).
 \end{split}                                                        \tag{4}
\]
由 \(\sigma\) 和从外端零迹向内的一维估计，\(\|w\|_2\le C(\sigma+a)a_Q(w,w)^{1/2}\)，其中 \(a_Q\) 为 931 的正型。故左侧控制 \(\frac12 a_Q(w,w)\)。

在共轭变量中两边相同的面项 \(-\frac12\int H_a h(a)^2\) 消掉。右侧为
\[
 \epsilon^{-1}\|h(a)\|^2+\tfrac{\epsilon}{2}\langle h(a),L_0 h(a)\rangle
        -\langle h(a),h'(a)\rangle+O(\epsilon(a+\epsilon)a^2).
\]
第一项来自法导与势项的两个指数积分；第二项用光滑系数及 \(\int_{-\infty}^a e^{2(t-a)/\epsilon}|t|\,dt\le C\epsilon(a+\epsilon)\)。当 \(0<a\le2\epsilon\) 时展开为
\[
 a(a/\epsilon-1)\|p\|^2+
  \left(\frac{a^4}{3\epsilon}+\frac{\epsilon a^2}2-\frac{2a^3}3\right)
           \langle p,L_0p\rangle+O(\epsilon^2 a^2).                  \tag{5}
\]
若 \(a=0\)，内侧零迹和强制性迫其零，与非零真实压力冲突。取一相，除以 \(a\) 得所述厚度下界；\(a>2\epsilon\) 时此下界自动成立。在 (1) 下 \(a/\epsilon\to1\)，且
\[
 a_Q(w,w)=O((a-\epsilon)_++\epsilon^3),\qquad
                  \|w\|_2=o(\epsilon^{3/2}).                       \tag{6}
\]
关键是二范数的小量；(1) 未给梯度同等精度。

## 三　两实列共同的势消掉大的切向误差

取 \(q\ne0\) 的小片，转相使 \(p_1\) 在片上有正下界，记两列下标为 1、2。法管中 \(z_2=R z_1\)，
\(R(y)=h_2(a,y)/h_1(a,y)\) 有一致切向各阶界，沿法线不变。取固定光滑截断 \(\zeta\) 支在片上法管，内端截掉，近壁沿法线恒定。令 \(e=\zeta(u_2-Ru_1)\)。它在外端也为零迹。则
\[
                           \|e\|_{H^1}=o(\epsilon^{3/2}).            \tag{7}
\]
确实 \(\|e\|_2=o(\epsilon^{3/2})\) 由 (6)。把 \(-\Delta+Q-k^2\) 作用于 \(e\)，仅余与 \(\zeta,\zeta R\) 的交换子，每项形如 \(-2\nabla b\cdot\nabla u_i-(\Delta b)u_i\)。其中 \(z_i\) 的贡献在二范数中为 \(O(\epsilon^{3/2})\)，因只取切向导或在深处指数小。余项对 \(e\) 测试并分部，界为 \(C\|w_i\|_2\|e\|_{H^1}\)。由同一强制性即得 (7)。

记 \(J(u)=u_1\nabla u_2-u_2\nabla u_1\)。取任意小片内实测试 \(\eta(y)\)，在法管近壁沿法线延常，深处截零，延拓的支撑落在 \(\zeta=1\) 处。则
\[
       \int_{J_a\setminus\bar D} \nabla\eta\cdot[J(u)-J(z)]
                                                            =o(\epsilon^3).
\]
交叉项含 \(\nabla w\) 时分部到 \(z,\eta\)，由外端 \(w=0\)、(6) 和 \(\nabla\eta\cdot\nabla z_i\) 的二范数 \(O(\epsilon^{3/2})\) 得到。对自流，\(w_2=R w_1-e\)，故
\[
        J(w)=w_1^2\nabla R-w_1\nabla e+e\nabla w_1 .
\]
最后一项再分部，(6)、(7) 即够。若只用梯度界直接估 \(J(w)\)，会错误地多要求一份小量。

同一实势使 \(J(u)\) 无散。分部在 \(t=a\) 有相同外端数据，深处无贡献，故其测试积分等于自由层 \(0<t<a\) 内 \(J(U_J)\) 的相应积分。后者首项为
\(\frac13 a^3\int_\Sigma \nabla\eta\cdot\Im(\bar q\nabla q)\)，误差 \(O(a^4)\)。指数试验的相同积分首项为 \(\frac12\epsilon a^2\) 乘同一个面分，误差 \(O(\epsilon^4)\)。因 \(1/3\ne1/2\)，得 (2) 于小片。零点上 \(\Im(\bar q\Delta_\Sigma q)=0\) 自明。

## 四　三阶厚度时的逐点不等式

沿取到有限 \(A\) 的子列，\(a=\epsilon+O(\epsilon^3)\)，(6) 另给 \(\|\nabla w\|_2=O(\epsilon^{3/2})\)。取任意非负光滑面测试 \(\eta\)，同上延拓。对每一实相，
\[
 B_Q(z,\eta z)-B_Q(u,\eta u)
   =B_Q(w,\eta w)+\int\nabla\eta\cdot(u\nabla w-w\nabla u)
   \ \ge -o(\epsilon^3).
\]
首项保留非负梯度与势项，余项用 (6)。末积分换 \(u=z-w\) 后分部如上。左侧把 \(Q\) 在试验上增至 \(M\) 只增大，\(B_Q(u,\eta u)\) 仍为相同的自由层端项。共轭计算中切向项分部成 \(\langle\eta h,L_t h\rangle\) 的相应部分，法向测试导数只在指数尾出现。因而 (5) 中系数逐项加权，除以 \(\epsilon^3\) 后得到
\(\int\eta(Ap^2+p L_0p/6)\ge0\)，即 (3)。

## 五　排除范围

若 \(\{q\ne0\}\) 的一个连通分量有单值光滑辐角 \(\theta\)，取 \(\arctan\theta\) 乘在 \(|q|\le r\) 为零、\(|q|\ge2r\) 为一的光滑截断，在其余分量延零，测试 (2)。过渡项至多 \(C\int_{0<|q|\le2r}|\nabla q|^2\to0\)。由非负性得该分量上 \(|q|^2|\nabla\theta|^2/(1+\theta^2)=0\)，一实相在开片 Cauchy 双零，与真实纯束冲突。故每个非零分量必须有非零相位绕数。特别排除真压力无零的单连通壁和轴向球壁（非零纬带上的相位可沿纬度区间提升）。

一般曲面或涡点使相位未必可提升。[815](loops-815.md) 的 \(G=\Im(\bar q\nabla q)\) 与这里相同，(2) 要求它对每个梯度测试都为零。尚未由原题假想同测直接推出 (2)，也没有证明所有真实压力都会违反它。此项限制针对经薄正势实现的方向。证据为纸笔和 AI 复算。

### 补充反查　内侧质量消失较慢时

第三节其实只须 (6) 的二范数结论和 \(a/\epsilon\to1\)。可将 (1) 放宽为
\[
           \gamma\epsilon [1+\log(\gamma/\epsilon)]
                       (a-\epsilon)_+=o(\epsilon^3).
\]
当 \(\gamma/\epsilon\) 有界直接用原证，否则可按子列设它趋无穷。令 \(\ell=\epsilon\log(\gamma/\epsilon)=o(\gamma)\)，\(r=(a-\epsilon)_++\epsilon^3\)。仍有 \(a/\epsilon\to1,\ \|\nabla w\|^2=O(r)\)。从外端零迹得在内深 \(\ell\) 处
\[
 F(\ell):=\int_{t=-\ell}|u|^2
 \le C[(a+\ell)r+\epsilon^2 e^{-2\ell/\epsilon}].
\]
记 \(N\) 为该面以深的 \(u\) 二范数平方。对更深的平行面，向深处增加 \(s=-t\)，内域分部得 \(F'(s)\le C F(s)+2k^2N\)，因为内域外法导的边界项等于梯度加势能减 \(k^2\) 质量，而 \(F'\) 含该项的负二倍。取从 \(\ell\) 至 \(\ell+\gamma\) 上升到一的截断 \(\chi_1\)。用 \(\sigma\) 和
\[
 a_Q(\chi_1u,\chi_1u)=(1+k^2)\|\chi_1u\|^2+\int|\nabla\chi_1|^2 u^2
\]
得 \(N\le C\int_\ell^{\ell+\gamma}F(s)ds\le C\gamma F(\ell)+C\gamma^2N\)。吸收后 \(N=o(\epsilon^3)\)。更浅处的 \(w\) 质量至多 \(C(a+\ell)^2r=o(\epsilon^3)\)，而 \(z\) 的深部指数尾也是 \(o(\epsilon^3)\)，故仍得 (2)。此补充不改变第三阶的 (3)。
