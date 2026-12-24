# 第 874 轮　非包含时一个实投影识别整个差室的复本征迹

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [472 光滑单壁](tangent-472.md) · [473 符号判据](onesign-473.md) · [474 内孔](hole-474.md) · [395 口袋](pocket-395.md) · [871](slices-871.md)

## 一　整室单射

固定合法互不包含的 \(D,E\)，记 \(G\) 为无界公共外域，\(W\) 为 \(X_D\setminus\bar G\) 的任一连通分量。也可用这些分量的任意非空并。允许无口袋、多口袋、边界重合片和未知接触，不要求先同测。固定 \(k>0\)，令
\[
 \mathcal E=\ker(-\Delta_W^{\rm Dir}-k^2),\quad
 L v=(-\Delta-k^2)\tilde v,\qquad v\in\mathcal E .
\]
取复 Dirichlet 空间，以 \(H^1_0(W)\) 定义，波浪号是在整个空间补零。\(Lv\in H^{-1}(\mathbb R^3)\) 是带定向的外法导分布。无需在交线先定义逐点法导。则
\[
 \boxed{\displaystyle
 \inf_{\substack{\omega\in S^2,\ t\in\mathbb R\\ v\in\mathcal E,\ \|v\|_2=1}}
 \|\Im(e^{-i(t+k\omega\cdot x)}Lv)\|_{H^{-1}(\mathbb R^3)}>0 .}         \tag{1}
\]
无核时取空下确界。等价地，写 \(p=e^{ik\omega\cdot x}\)，有
\[
                         L\mathcal E\ \cap\ p^2 L\mathcal E=\{0\}.
\]
所以指定任一辅助方向的法导实投影，在这个复线性迹空间上作为实线性映射可以恢复整个模，任意重数。域依赖的正下界不承诺在所有候选上共同成立。对比 472，这里不能一开始就把整室当作光滑无孔域。下面只用两块开集上的调和性，避免分析其余补分量的光滑结构。

## 二　从公开片跨过本件

取 \(D\setminus\bar E\) 的内点，在连通的 \(X_E\) 内走向无穷，尾段取为远处直线。最后离开 \(\bar D\) 的点在 \(X_E\cap\partial D\)。小盒避开 \(\bar E\)，\(D\) 外半盒连通并遇到 \(G\)，故全属 \(G\)。缩小此盒后即使连同中间的开壁片也不遇 \(\bar W\)。另有
\[
                  \partial W\subset\partial D\cup\partial G .
\]
确实 \(X_D\) 内且不在 \(\partial G\) 的点，或在 \(G\) 内，或有小球全属同一个差室。尤其不必假定某个隐藏口袋与无穷远相连。

设 (1) 有非零核，吸收常相后写
\(e^{-i(t+k\omega\cdot x)}\tilde v=A+iB\)，两列为实紧支 \(H^1\) 函数。于是全空间分布意义下
\[
 -\Delta A+2k\partial_\omega B=\mu,\qquad
 -\Delta B-2k\partial_\omega A=0,
\]
其中 \(\mu\) 是实分布，支于 \(\partial W\)。置 \(\Psi=N A\)，\(N\) 为 Newton 势。由衰减及全空间调和性 \(B=2k\partial_\omega\Psi\)。在远球外 \(\partial_\omega\Psi=0\)，先沿避开球的平行线用衰减得零，再用调和延拓得 \(\Psi=0\) 于 \(G\)。在 \(D\) 内和上面的公开小盒中 \(A=0\)，所以 \(\Psi\) 在三者的连通开并集调和。故
\[
             \Psi=0\text{ 于 }D\cup G,\qquad
             \Psi=\nabla\Psi=0\text{ 于 }\partial W .
\]
第二条用紧支及 \(-\Delta\Psi=A\in H^1\) 给 \(\Psi\in H^3\subset C^1\)。这里只传播了一个辅助调和函数，没有传播两份散射场。

## 三　伸缩配对没有漏缝

令 \(Y=x\cdot\nabla\)。由于 \(Y\Psi\) 连续、在 \(\partial W\) 为零且全空间 \(H^2\)，其限制属于 \(H^1_0(W)\)。确实用正负小值截断得到室内紧支的强 \(H^1\) 逼近，再磨光即可。故
\[
                \langle\mu,Y\Psi\rangle=0 .
\]
此处直接按 \(Lv\) 的定义将调制后的测试限制到 \(W\)，只用室内弱方程。没有将一般 \(H^{-1}\) 分布当作面积测度。另一方面
\[
 (\Delta^2+4k^2\partial_\omega^2)\Psi=\mu,\qquad
 0=\tfrac12\|\Delta\Psi\|_2^2+2k^2\|\partial_\omega\Psi\|_2^2 .
\]
最后是全空间配对，用 \([\Delta,Y]=2\Delta,\ [\partial_\omega,Y]=\partial_\omega\)，可先紧支光滑逼近。因此 \(v=0\)。紧嵌入给固定有界开集的有限维性，方向、相角和单位模球紧，故 (1)。若 \(\lambda\in L\mathcal E\cap p^2 L\mathcal E\)，则 \(p^{-1}\lambda\) 和它的共轭都在 \(p^{-1}L\mathcal E\)，故实部和虚部亦在其中。由 (1) 两者均零。反向由实值直接得。

## 四　真场的符号和 871 的无权版本

现在才假设同测，取 \(v=U_D|_W\)。这时 \(\tilde v\) 在全空间为 Lipschitz，室内梯度由单件场在有界闭外域的光滑性控制，过边界用零值。记 \(\Gamma\) 为 \(\partial W\) 中的光滑单侧片之并。则
\[
                  Lv=(\partial_{\nu_W} U_D)\,dS_\Gamma.            \tag{2}
\]
说明为何无缝隙贡献。\(X_D\) 内的界点在 \(\partial G\) 上，局部是 \(E\) 的一张光滑图。若 \(\partial D\) 上的界点没有被这种界点逼近，则小盒中的 \(D\) 外半盒连通且遇到 \(W\)，必全属 \(W\)，故也是普通壁点。剩余点必有 \(X_D\) 内的零点趋近。沿 \(\partial D\) 的法向把 \(U_D\) 写成有符号距离乘光滑函数，这些点处 \(\nabla U_D=0\)。由 [873 §三](newton-873.md)，\(|Lv|\le\Delta|\tilde v|+\rho B\)。在半径 \(r\) 小球用二倍球截断分部，测度至多
\(C r^2\sup_{W\cap B_{2r}}|\nabla U_D|+C k^2 r^3\sup_{W\cap B_{2r}}|U_D|\)。
剩余点处一致为 \(o(r^2)\)，该集在固定光滑壁上有有限二维面积，球覆盖即给零测度。这也说明 (2) 不借助对交集的有限分层假设。

令 \(q=\partial_{\nu_W}U_D\)。对每个 \(\omega,t\)，
\(h_{\omega,t}=\Im(e^{-i(t+k\omega\cdot x)}q)\)
在 \(\Gamma\) 上必同时有正、负开片。因为拿整平面波测试紧支 \(Lv\) 得 \(\int_\Gamma e^{-ik\omega\cdot x}q=0\)，而 (1)、(2) 排除实投影恒零。因此
\[
   \min_{\omega,t}\int_\Gamma (h_{\omega,t})_+
    =\min_{\omega,t}\int_\Gamma (h_{\omega,t})_->0.
\]
最小值由紧性和连续性得到。等价地每个辅助方向的去相位压力值的凸包内部都含原点。于是 871 式 (4) 中即便取 \(a=1\)，相角密度在所有辅助方向及相角上仍有共同正下界，无需二次横向权。取任意一个室即可，未混合不同室的法导。

**边界。** 要用本件及公开界两类壁片的合并投影。只检查对侧公开片不够。N 中没有接通 \(D\) 与 \(G\) 的公开盒，内孔调和迹可留下 [474](hole-474.md) 的非仿射项。X 的判据也适用于抽象完整室模，尚未从真实外部入射推出与之冲突的统一上界。第 472 轮已覆盖光滑单壁无孔的代数主步，本轮增加粗糙 X 的完整弱空间及真场法导的符号结论。独立 AI 论证后主线复核，不是完整唯一性证明。
