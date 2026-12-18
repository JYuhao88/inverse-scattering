# 第 466 轮　改用精确场，复平移空隙的整数与两份面积能量

[第 465 轮](energy-465.md) · [总场绕数](../chamber-phase-winding.md) · [第 205 轮](flux-205.md) · [最小清单](reverse-460.md)

重新审视 464–465 的假设。远幅可能有零，波前首项在第一张壁附近可能很差。改用**一份真实总场在整差室内的值**。只需原纯束及任意实试验方向，试验方向不产生第二份测量。以下给精确约束，也标出对一般室模自动成立的部分。

## 1　假定 N 成立时，任意复平移

取 \(k=1,\ W=O\setminus\bar I,\ U=U_I|_W,\ M=\int_W|U|^2\)，实际远幅 \(A(\theta)\) 对应入射 \(d\)。固定任意实单位 \(\theta\)，写 \(w=e^{-i\theta\cdot x}U\)。则
\[
 w|_{\partial W}=0,\qquad \Delta w+2i\theta\cdot\nabla w=0,\qquad
                 \int_W|\nabla w|^2=2M .
\]
末式用 \(\int_W j_U=0\)，\(j_U=\Im(\bar U\nabla U)\) 无散度且壁零，逐一测试线性函数即可。取任意 \(\lambda\notin w(\bar W)\)，特别 \(\lambda\ne0\)，置
\[
 v=w-\lambda,\quad R=|v|,\quad L=\log(v/(-\lambda)),\quad
                  X=\nabla R,\qquad Y=R\nabla\Im L .
\]
此处确有单值对数。把 \(w\) 补零到整个三维实空间后，商是处处非零的连续函数。取 \(L=0\) 在内体，外壁为 \(2\pi i m\)，\(m\in\mathbb Z\)。\(m\) 在每个遗漏值连通分支局部常数，在无界分支为零。壁距可任意，未预设 \(m=0\)。

**恒等式。** 以下乘积没有复共轭，向量范数为普通实范数。
\[
 \begin{split}
  \int_W\frac{\nabla w\cdot\nabla w}{w-\lambda}
                     &=-8\pi^2 i m A(\theta),                          \tag{1}\\
  \int_W X\cdot Y&=0,\\
  \int_W |X|^2 &= M-8\pi^2 m\,\Im(\bar\lambda A(\theta)),\\
  \int_W |Y|^2 &= M+8\pi^2 m\,\Im(\bar\lambda A(\theta)).              \tag{2}
 \end{split}
\]
因此每个有非零绕数的值域空隙要同时通过来自该同一列的复数和实数两项检验。不是仅说有一条总场相位绕行的曲线。

## 2　符号和常数

对第一式用 \(\nabla L=\nabla w/v\) 分部积分。漂移项为 \(2i\int_W\theta\cdot\nabla(v L-v)\)，其边界通量为零，因为每张闭壁上括号分别为常数。边界项是
\[
 2\pi i m\int_{\partial O}\partial_\nu w
     =2\pi i m\int_{\partial O}e^{-i\theta\cdot x}q_O
     =-8\pi^2 i m A(\theta).
\]
这里用了实际夹层外法导和外件真法导相同。

设 \(J=\Im(\bar v\nabla v)+|v|^2\theta\)，这是 \(e^{i\theta\cdot x}v\) 的守恒流。其外壁净通量为
\[
   F=-\Im\left(\bar\lambda\int_{\partial O}\partial_\nu w\right)
       =4\pi\Im(\bar\lambda A(\theta)).
\]
另 \(\int_W\bar v\,\theta\cdot\nabla v=-iM\)，因为实部为边界常模平方的有向通量之半，移位常数乘 \(\int\nabla w\) 为零，虚部再用 \(\int j_U=0\)。记
\[
 P=\int_W\bar v\nabla v\cdot\nabla L=\int_W (X+iY)\cdot(X+iY).
\]
把 \(\bar v\nabla v\) 拆成 \(\nabla|v|^2/2+iJ-i|v|^2\theta\)，三项分别贡献
\[
           P/2+M,\qquad -2\pi m F,\qquad -M .
\]
第一项直接用乘积法则及 \(\int|\nabla w|^2=2M\)，第二项用 \(L\) 的两壁值。故 \(P=-4\pi m F\) 为实。又 \(\int|X|^2+|Y|^2=2M\)，即得 (2)。

两个对角量均严格正。若 \(Y=0\)，则 \(m=0\) 并与 (2) 矛盾。若 \(X=0\)，则 \(e^{i\theta\cdot x}v\) 模长恒定非零，局部相位调和且梯度模一。对梯度模平方取 Laplace 迫 Hessian 为零，场为单一平面波。与外壁上的 \(-\lambda e^{i\theta\cdot x}\) 相等迫两者相同（不同频向时等值集仅为平行平面族），故 \(U=0\) 矛盾。

## 3　真正散射修正与可去的自动项

在 \(\theta=d,\lambda=1\) 时，\(R=|U_I^s|\)。若该散射修正在闭壳上无零，则
\[
 \frac{M-\int_W|\nabla |U_I^s||^2}{8\pi^2\sigma}=m\in\mathbb Z,\qquad
      8\pi^2 |m|\sigma<M,\qquad \sigma=\mathbb E |A|^2>0 .
\]
特别 \(M\le8\pi^2\sigma\) 时，相位差整数为零，振幅能量必须精确等于总场质量。若 \(m\ne0\)，还由 (1) 得
\[
       \operatorname{dist}(\lambda,w(\bar W))
               \le \frac{M}{4\pi^2|m|\,|A(\theta)|}
\]
（分母非零时）。这两项是固定束条件，不要求远幅处处非零。

反查。对任意壳模同样计算，(1)–(2) 只需把 \(A\) 换为其外荷产生的负远谱。对**任意**模态，若 \(m=0\) 这几项完全自动。已指定真实辐射像时，一般整数式不能另算独立的匹配方程。物理特征是前向流量为正且归一取值为真实 \(\sigma\)。\(\lambda=1\) 若在像中则该支失效，不能跨过零线使用全局对数。下一步必须进入有零的情形，或从这些恒等式得到真实幅度与壳质量不相容的估计。
