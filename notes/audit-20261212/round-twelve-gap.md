# 第十二轮　实方向附近的统一排除和四维差项的正下界

[第三轮四维差项](round-three-gap.md) · [本轮半径二定理](round-twelve-double.md) · [Danus 事实 26d621191657a29e](../../experiments/danus/signed-runs/round12-cone/26d621191657a29e.md) · [独立审稿](../../experiments/danus/signed-runs/round12-cone/verification.json) · [Lean 标量部分](../../InverseScattering/ComplexDirectionGap.lean) · [四项公理检查](../../experiments/devcloud/20261212T093644Z-9da9eda0/lean-target-axioms.log)

固定 \(k>0\)。令 \(D,D'\) 为非空有界连通光滑三维声软体，各自外域连通。假设 \(D\) 装在半径 \(2/k\) 的闭球内。取 \(z=X+iY,\ X,Y\in\mathbb R^3,\ z\cdot z=1\)（双线性）。用辅助入射 \(e^{ikz\cdot x}\)，两次总场各自零迹，修正均满足 Sommerfeld 条件。则
\[
 \boxed{\quad |Y|\le10^{-5},\quad A_D(\cdot,z)=A_{D'}(\cdot,z)
                            \ \Longrightarrow\ D=D'.\quad}
\]
常数与比较体的位置和大小无关。\(Y\ne0\) 的辅助问题仅用来约束稳定线。原题实验仍固定实单位方向 \(d\)，没有把复照明加入观测。

## 1　能量比较允许指数增长

把包含球心平移至零，长度乘 \(k\)，两场同除以原球心处的非零复入射值。现在 \(k=1,\ \bar D\subset\bar B_2\)。记 \(t=|Y|\)，与第三轮用来表示积分的字母分开。以下记号用[半径二证明第 6 节](round-twelve-double.md)的概率归一球面测度。对 \(r>2\)，
\[
 U(r\omega)=\sum_{\ell\ge0}(A_\ell j_\ell(r)+B_\ell h_\ell^{(1)}(r)),\quad
 A_\ell=(2\ell+1)i^\ell P_\ell(z\cdot\omega),\quad
 \|A_\ell\|_2^2=(2\ell+1)P_\ell(1+2t^2).
\]
当 \(t>0\) 时令 \(e_1=X/|X|,\ e_2=Y/t,\ u=\operatorname{arsinh}t\)。对平面波各阶投影把 \(\cos\alpha\, e_1+\sin\alpha\,e_2\) 中的角度延拓至 \(iu\)，对球谐加法定理在双线性形式下分别延拓两个角度至 \(iu,-iu\)，得到上式。由 Legendre 的积分式，对 \(x\ge1\)，
\[
 P_\ell(x)=\pi^{-1}\int_0^\pi (x+\sqrt{x^2-1}\cos\theta)^\ell\,d\theta .
\]
将被积式按生成变量求和，再以半角正切积分得到 \((1-2xh+h^2)^{-1/2}\)，即可核验。因此 \(P_\ell(1+2t^2)\le(\sqrt{1+t^2}+t)^{2\ell}\le 1.0001^\ell\)。

写 \(W_\ell=1-y_\ell(2)/j_\ell(2)>0,\ c_\ell=(2\ell+1)/W_\ell,\ V_\ell=|r h_\ell^{(1)}(r)|^2\)。空球填充的实能量比较和虚部零配对对复入射仍成立。取从外向 2 的半径极限，用加权 Cauchy–Schwarz 得
\[
 \sum W_\ell\|B_\ell\|^2\le
 \Re\sum(-1+i)\langle A_\ell,B_\ell\rangle
 \le \sqrt{2D_t}\left(\sum W_\ell\|B_\ell\|^2\right)^{1/2},
 \qquad D_t=\sum c_\ell P_\ell(1+2t^2).
\]
这里内积第一变量共轭。严格地先对左端取有限部分和，右端仍取全和。右端绝对收敛要用强于光滑衰减的事实。在外球 \(r_0>2\) 上散射投影 \(h_\ell^{(1)}(r_0)B_\ell\) 的范数有界。正多项式 \(V_\ell\) 的最高项给出
\(|r_0 h_\ell^{(1)}(r_0)|\ge(2\ell-1)!!\,r_0^{-\ell}\)，故 \(B_\ell\) 比任何指数都衰减得快。左端全和有限后再用 Cauchy–Schwarz。

用第 6 节的 \(c_\ell\) 有理上界表至 6 阶，以 \(c_7 V_7(\sqrt{20})\le0.0000015\cdot81\) 和相邻比值 \(0.46\) 控制尾部，有
\[
 D_t\le\sum_{\ell=0}^6 c_\ell^{\rm up} 1.0001^\ell+
 \frac{0.0000015\cdot81\cdot1.0001^7}{1-0.46\cdot1.0001}<4.90 .
\]

## 2　用一条射线和一个球面消去未知的外体半径

令 \(F=r e^{-ir}(U-e^{iz\cdot x})\)。当 \(r\ge10\)，利用每阶求值范数 \(\sqrt{2\ell+1}\)、\(V_\ell\) 单调性及第 6 节的 \(Q=\sum c_\ell m_\ell^2 V_\ell(\sqrt{20})<37\)，有
\[
 |F|^2\le2D_t\sum c_\ell V_\ell(\sqrt{20})
 \le2\cdot4.90(1.845+1.663\cdot1.05+37/9)<81 .
\]
末项用了 \(\ell\ge2\) 时 \(m_\ell\ge3\)。在球面 \(r=10\) 入射模至少 \(1-10t>0.9\)。沿 \(-Y/t\) 的射线入射模至少一，\(t=0\) 时取任一射线即可。故总场在整球面和这条向外半射线上均非零。

若存在匹配体，其闭包不能遇到该半射线。否则最后交点可由无穷远沿射线到达，Rellich 和唯一延拓给出公共无界外域两场相等，取极限与非零性矛盾。从这个射线起点沿球面走到任何候选交点，第一次碰到闭体时同样矛盾。故比较体闭包与球面不交。

由连通性，比较体闭包全在球内或全在球外。后者也需排除。此时 \(U'\) 解方程于整个球内，且球内去掉 \(\bar D\) 的任一点均可在 \(D\) 的外域中取通向无穷远的道路，到首次出球为止都避开比较体。沿球面和已知射线可再接至无穷远。于是 \(U'\) 在 \(\partial D\) 上零迹，因 \(\lambda_1(D)\ge\pi^2/4>1\)，在 \(D\) 内恒零，继而在比较体的连通外域恒零，与自由射线上的入射和衰减修正矛盾。故比较体的最远半径 \(R<10\)。

## 3　保留二阶估计的严格余量

若 \(R\ge4.48\)，在比较体最远点 \(R\omega\) 仍有第 6 节曲率方程，\(\eta\ge0\)。其出射贡献满足
\[
 |F_{rr}+(2i+\eta)F_r|^2
 \le \frac{2\cdot4.90}{4.48^4}(4\cdot37+40.5\eta^2)
 <0.99(3.8+\eta^2).
\]
记 \(\mu=z\cdot\omega,\ \mu_0=X\cdot\omega/|X|,\ L=\sqrt{3.8+\eta^2}\)。对
\[
 \mathcal L(\mu)=R(1-\mu^2)+2i\mu+\eta(1-iR(1-\mu))
\]
实方向的平方配方给 \(|\mathcal L(\mu_0)|\ge L\)。由 \(|\mu-\mu_0|\le2t,\ |\mu|\le1+2t\) 得
\[
 |\mathcal L(\mu)-\mathcal L(\mu_0)|\le(8+2\eta)Rt\le0.001L .
\]
而入射指数模至少 \(1-Rt\ge0.9999\)。故入射贡献模至少 \(0.998L\)，平方严格大于 \(0.99L^2\)，无法抵消。于是 \(R<4.48\)。

共球内两相 Dirichlet 试探空间仍适用。若实部与虚部有非平凡实线性关系，在相关障碍物的连通外域延拓后，沿 \(X\) 的射线上入射项由于 \(X\perp Y,\ |X|\ge1\) 仍是单位模行波，不可能与衰减修正满足该关系。遂由第二特征值排除不同体。

## 4　回到四维差项

取 \(D=I\Subset O=D'\)，夹层连通，全部实 Dirichlet 本征空间在 \(k^2\) 处恰二维，两个外壁法向迹的出射单层势在 \(O\) 内张成的空间之共同微分稳定核复维一。按[第三轮的双壁拼接](round-three-transfer.md)，其稳定指数 \(e^{ikz\cdot x}\) 产生辅助复方向匹配。由上面对所有比较体的排除，必有 \(t=|Y|>10^{-5}\)。

取[校准和矩阵的原定义](round-three-gap.md)，其中 \(\tau=\int h_0\ne0\)，\(M\) 由二次试验的跨壁配对确定且可逆。令 \(\epsilon=10^{-10}\)。于是
\[
 \boxed{\quad
 G_*=\max_{\substack{\|B\|_F=1,\ B=B^{\mathsf T}\\
          \operatorname{tr}B=\operatorname{tr}(MB)=0}}\mathfrak g(B)
 \ \ge\ \frac{2|\tau|\,s_{\min}(M)^2}{\|M\|_F^2}(1+t^2)t^2
 \ >\ \frac{2|\tau|\,s_{\min}(M)^2}{\|M\|_F^2}(1+\epsilon)\epsilon>0 .
 \quad}
\]
这将未知的 \(t\) 从最后下界中消掉。二次型秩一，\(\mathcal J\not\equiv0\)。对任意一组四维标准正交基，至少一项严格大于末项的四分之一。没有声称全部方向严格正，也没有给出对所有几何统一的正数，校准量会随几何和模态基变化。

**未解范围。** 参考体装进半径 \(2/k\) 的闭球是额外假设。支持这个假设的空球能量与球谐估计不能直接用于任意尺寸。测量判据只对给定一束的方向和远场成立，若未同时排除所有实方向，也不能独自推出给定双壁的 \(\mathfrak g\) 非零。
