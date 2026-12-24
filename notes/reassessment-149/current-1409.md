# 第 1409 轮　真壁的两相间隙及双壁传递的条件数

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [联合控制](steer-1406.md) · [固定对装配](fixed-1368.md) · [近秩一数值观察](numeric-1409.md) · [低阶流矩的限制](complex-495.md)

## 一　固定真壁上消除辅助入射的一个障碍

固定任一原题障碍物 D，写 \(\Gamma=\partial D\)，法向 \(\nu\) 由实体指向外域，\(H=\operatorname{div}_\Gamma\nu\)。取实 \(k>0,\ d\in S^2\)。设入射为
\[
 p_d+\int_{S^2}p_\omega\,dh(\omega),\qquad
 p_\omega(x)=e^{ik\omega\cdot x},
\]
其中 h 为有限复测度，\(q\) 为真总场外向法导。定义
\[
 M(q)=\max_{\alpha\in\mathbb R}\|\Re(e^{-i\alpha}q)\|_{L^2(\Gamma)},\qquad
 m(q)=\min_{\alpha\in\mathbb R}\|\Re(e^{-i\alpha}q)\|_{L^2(\Gamma)} .
\]
它们是从实二列系数到壁上压力的最大和最小奇异值。下面构造只用 D、k、d 的常数 \(L_D\ge1,C_D>0\)，使
\[
       M(q)\le L_D m(q)+ C_D\!\int_{S^2}|\omega-d|\,d|h|(\omega).
                                                            \tag{1}
\]
常数用整壁出射 Dirichlet 到 Neumann 映射给出，无须输入指定纯束的压力、远幅或任何室模。可对 d 一致选取。取 \(h=0\) 时排除两相奇异比小于 \(1/L_D\) 的全部压力。式 (1) 也容许辅助入射和主束相消，这时要保留下文的振幅归一。

墙上直接流矩只用了真流的一部分信息。确实若 \(U\) 为总场，\(J=\Im(\bar U\nabla U)\)，则 \(\operatorname{div}J=0\)，在外法距 t 的平行面上把切向量投回原切平面，
\[
       J_\parallel=t^2\Im(\bar q\nabla_\Gamma q)+O(t^3),\qquad
       J_\nu=-\tfrac13 t^3\operatorname{div}_\Gamma
                       \Im(\bar q\nabla_\Gamma q)+O(t^4).
\]
第一式由零迹展开，第二式由平行面坐标的散度公式积分，面积因子为 \(1+O(t)\)。近秩一时压力相位可能在小区间内快速转动。单凭闭轨或绕数无法直接估计 m。下面保留三个平移导场的**完整出射条件**，不对相位求除法。

## 二　一个实算子的正下界

设 \(\Lambda=A+iB\) 为出射外域 Dirichlet 到 Neumann 映射，沿上述 \(\nu\) 取导，实部和虚部在实函数上定义再作复线性延拓。对实 a 置
\[
      Ta=\nabla_\Gamma a-H\nu a-A(\nu a),\qquad
      K_da=kd\,a+B(\nu a).
\]
括号内向量按三个直角坐标逐项作用。用 \(H^{-1}(\Gamma)\) 及三份直和，范数取非负 Laplace 算子加一的负二分之一次幂作用后的二范数。则
\[
     \mu_D(d)=\inf_{a\ne0}
                   \frac{\|K_da\|_{-1}}{\|a\|_{-1}}>0.            \tag{2}
\]

说明所用的标准边界算子事实。光滑紧壁上 \(\Lambda\) 是一阶经典伪微分算子，\(B\) 具有光滑核。前一事实也可由局部层势参数子得到，边界单层的主符号为 \(1/(2|\xi|)\)，外解迹 g 满足 \(S\Lambda g=(-1/2+K)g\)，K 为双层的主值部分，故外映射的主符号为 \(-|\xi|\)。这里用参数子即可，不要求 S 可逆。后一事实可由出射和入射两种映射的边界式相减得到，因两种基本解之差的核在对角线也光滑。具体地，减式后 \(S^+(\Lambda^+-\Lambda^-)\) 光滑，左乘参数子并利用两种映射的 Sobolev 连续性即可。另由 Green 恒等式，对非零光滑实 g 有
\[
     \int_\Gamma g B g=k\int_{S^2}|w_g^\infty|^2>0,
\]
其中 \(w_g\) 为迹 g 的出射外解，远幅按 \(e^{ikr}/r\) 归一。严格性用 Rellich 及外域连通。

若 \(K_da=0\)，沿 d 分量先给 a 光滑。每个 \(v\perp d\) 上均有 \(B((v\cdot\nu)a)=0\)，由严格性可知 \((v\cdot\nu)a=0\)。于是 a 在 \(\nu\notin\{d,-d\}\) 处为零。这一集合含非空开片，例如取一个垂直于 d 的线性坐标在实体闭包上的最大点附近。即使壁有整片法向为 d 或 \(-d\)，取 \(g=(d\cdot\nu)a\)，实场 \(\Im w_g\) 在全壁零迹，法导 \(Bg=-ka\) 在上述开片为零。零 Cauchy 唯一性给 \(\Im w_g=0\) 于整个外域，故 \(Bg=0,\ a=0\)。

若 (2) 失败，取单位列 \(a_j\) 使 \(K_da_j\to0\)。由 B 光滑化及沿 d 的方程，\(a_j\) 有强收敛子列，矛盾。算子范数连续性和球面紧性给 d 一致下界。等价地 \(\mu_D(d)^2\) 是 \(K_d^*K_d\) 的谱底，此处取负一阶内积的伴随。该算子等于 \(k^2 I\) 加一个光滑化紧算子，故验证时可用有限秩截断和算子范数尾界，不能只取有限矩阵最小奇异值。

## 三　带全残差的估计

以下对任意复 \(q\in L^2(\Gamma)\) 成立，定义 \(R=(T-iK_d)q\in H^{-1}(\Gamma)^3\)。令 \(\Pi\) 为到切平面的正交投影，输出用一形式的 Hodge Laplace 算子定义负一阶范数。设
\[
\begin{split}
  c &=\|\Pi[A,\nu]\|_{-1\to-1},\qquad
  b=\|\Pi K_d\|_{-1\to-1},\qquad p=\|\Pi\|_{-1\to-1},\\
  t_0&=\|T\|_{0\to-1},\qquad
  L_D=\max\{1,(1+c)t_0/\mu_D(d)+b\},\qquad
  C'_D=(1+c)/\mu_D(d)+p .
\end{split}
\]
交换子 \([A,\nu]a=A(\nu a)-\nu Aa\) 为零阶，故上述常数均有限。标量梯度与一形式 Laplace 算子交换，因而
\(\|a\|_0^2=\|a\|_{-1}^2+\|\nabla_\Gamma a\|_{-1}^2\)，也可逐个标量特征函数核对。旋转相位写 \(q=a+if\)，令 \(\|a\|_0=M(q),\|f\|_0=m(q)\)，R 同转。虚部和实部依次给
\[
 \mu_D(d)\|a\|_{-1}\le t_0\|f\|_0+\|R\|_{-1},\qquad
 \nabla_\Gamma a=\Pi[A,\nu]a-\Pi K_df+\Pi\Re R .
\]
代入得到 \(M(q)\le L_Dm(q)+C'_D\|R\|_{-1}\)。

若 \(q_\omega\) 是纯束 \(p_\omega\) 的真压力，\((\nabla-ik\omega)U_\omega\) 是出射解向量，迹为 \(\nu q_\omega\)。法导为
\(\nabla_\Gamma q_\omega-H\nu q_\omega-ik\omega q_\omega\)，因为 \(\partial_{\nu\nu}U_\omega=-H q_\omega\)。所以
\[
       (T-iK_d)q_\omega=ik(\omega-d)q_\omega,\qquad
       q_\omega=ik(\omega\cdot\nu)p_\omega-\Lambda(p_\omega|_\Gamma).
\]
积分即可取
\[
      C_D=C'_D k\,(k+\|\Lambda\|_{0\to-1})\,|\Gamma|^{1/2}.
\]
相同公式允许把 (1) 的误差项直接换成
\(C'_D k\|\int(\omega-d)q_\omega\,dh(\omega)\|_{-1}\)，保留相消。这些结论不需要两件可连续变形。

## 四　两壁共享一个实平面

取原题严格嵌套 \(I\Subset O\)，壳 \(W=O\setminus\bar I\) 的实 Dirichlet 核为 E，谱值 \(k^2\)。两壁外向压力映射记为 \(P_D:E\to L^2(\partial D)\)。两者均单射，由壳连通和 Cauchy 唯一性。壳连通可看作在 O 中绕行内壁外领，内壁连通来自 I 和外域均连通。若同一混合入射下有完整同测，内件真场在 W 的限制为 \(e+if,\ e,f\in E\)，两壁真压力均为 \(P_D(e+if)\)。这一点对外壁由 Rellich 后的外侧相等和内件真场跨壁光滑得到。

若 \(\delta=\|h\|_{\mathrm{TV}}<1\)，取任一 \(x_D\in D\)，令
\[
       F_D=\sqrt{2}\,\|\Phi_k(x_D,\cdot)\|_{L^2(\partial D)},\qquad
       \eta_D=\frac{2 C_D F_D\delta}{1-\delta},
       \qquad \Phi_k(x,y)=\frac{e^{ik|x-y|}}{4\pi|x-y|}.
\]
内点单层表示 \(S_D q=p_d+\int p_\omega\,dh\) 与 Cauchy 不等式给 \(M(q)\ge (1-\delta)/F_D\)。因此若 \(\max_D\eta_D<1\)，两列必须独立且
\[
       \frac{M(q_D)}{m(q_D)}\le\frac{L_D}{1-\eta_D}.
\]
对 \(V=\operatorname{span}_{\mathbb R}\{e,f\}\)，令
\[
       X_V:P_I V\to P_O V,\qquad P_I v\longmapsto P_O v .
\]
以两壁原面积的二范数度量，条件数 \(\kappa(X)=\|X\|\,\|X^{-1}\|\)。在同一组 e、f 系数下，X 是两份压力列映射之商，故
\[
 \boxed{\displaystyle
      \kappa(X_V)\le\frac{L_I L_O}{(1-\eta_I)(1-\eta_O)} .}         \tag{3}
\]
特别是实核恰二重时，V 已经固定。只用两个实法导 Gram 矩阵，广义特征值之比开方就是左侧，无需找到正确的复系数。如果 \(\kappa(X_E)>L_I L_O\)，则任何完整同测的辅助入射都满足
\[
    \|h\|_{\rm TV}\ge \frac{s}{2\max_D(C_D F_D)+s},\qquad
    s=1-\sqrt{L_I L_O/\kappa(X_E)}>0 .
\]
这由反设严格小于右侧使两份 \(\eta_D<s\) 得到。对只允许对称入射且真场必属某个实不变子空间时，可对该子空间应用同一二重检验。

**适用边界。** 对任意固定非嵌套对，前面三节依然适用于各件的完整真压力，不能只在公开壁片上代替整壁算子。高重数时若只取所有二维 V 的最小条件数，(3) 无排除力。确实在 \(P_I\) 度量中对角化 \(P_O\) 的平方型，取三条正交特征向量，再以最小和最大特征向量的单位组合配平中间特征值，即得某个 \(\kappa=1\) 的平面。仍须由完整匹配或额外对称性指定 V。常数依赖壁形，未证在变细、变大或接触退化时一致，也未给任何数值候选认证 (2) 的下界。仅观察压力列近秩一不能推出正驻值。本稿未排除一般固定异对，亦未构成纯束反例。
