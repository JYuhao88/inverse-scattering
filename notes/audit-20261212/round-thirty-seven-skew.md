# 第三十七轮　用一张壁的三个辐射配对判断稳定方向

[本轮报告](round-thirty-seven.md) · [原始推导](../../experiments/danus/signed-runs/round37-skew/1328372b99243997.md) · [审稿 332084d23c7e01bb](../../experiments/danus/signed-runs/round37-skew/verification.json) · [Lean](../../InverseScattering/RadiationSkew.lean)

## 1　只读取两列实法导

固定 \(k>0\)。三维非空有界连通光滑声软体 \(I\Subset O\)，各自外域和夹层 \(Q\) 连通。设 \(w_1,w_2\) 为 \(Q\) 在 \(k^2\) 的两个独立实 Dirichlet 模态。在任一实体 \(D=I,O\) 的壁 \(\Gamma_D\) 上，取实体外法向 \(\nu\)，令 \(q_i=\partial_\nu w_i\)，
\[
 K_D=\frac{\Lambda_D^+-\Lambda_D^-}{2i}=kG_D^*G_D.
\]
\(\Lambda_D^\pm\) 沿同一法向，分别对应出射和入射外域 Dirichlet 问题。\(G_D\) 是出射 Dirichlet 数据到远场振幅的映射，径向归一化为 \(e^{ik|x|}/|x|\)。[第五轮公式 (3)](round-five-cauchy.md)给出此实对称光滑核，与有界内域是否共振无关。

对 \(V=T_a+R_b\)，\(T_a(x)=a,\ R_b(x)=b\times x\)，令 \(\mu_V=V\cdot\nu\)。计算
\[
 \Omega_D(V,W)=\int_{\Gamma_D}
       (\mu_V q_1)K_D(\mu_W q_2)-(\mu_W q_1)K_D(\mu_V q_2).
\]
它对 \(V,W\) 交替，也对 \(w_1,w_2\) 交替。令 \(H_D\in\mathbb R^3\) 满足
\[
     (b\times c)\cdot H_D=\Omega_D(T_b,T_c).
\]
用 \((b,c)=(e_2,e_3),(e_3,e_1),(e_1,e_2)\) 即可按序得到三个分量。

若完整重数 \(m=2\)，单层内场的微分稳定空间维数 \(r=1\)，则对任一有序实基有
\[
       H_I=H_O,\qquad
       \boxed{\quad H_O\ne0\quad\Longleftrightarrow\quad
                  \mathfrak g\not\equiv0\quad\Longleftrightarrow\quad
                  \Im z\ne0 .\quad}                                  \tag{1}
\]
\(z\) 是归一成 \(P_z=e^{ikz\cdot x}\) 的稳定方向，\(z\cdot z=1\) 双线性。这三个数不需要反求模态组合、入射方向、谱矩校准阶数或不等式的最优常数。要把它们直接用于任意二重夹层排除实匹配，只需一壁的 \(H_D\ne0\)。反向从三个数全零推出实际有实匹配，则**必须**保留 \(r=1\) 或另行证明它。

## 2　符号和定量界

由[上轮的拼接](round-thirty-six-inverse.md)，稳定指数产生共同总场 \(U\)，在夹层写
\[
 U=c_1w_1+c_2w_2,\quad q=\partial_\nu U,\quad
 \delta=\det[\Re c,\Im c],\quad z=X+iY.
\]
\(U,\bar U\) 在夹层独立。否则延拓到内体整个外域，在 \(X\cdot n\ne0\) 且当 \(Y\ne0\) 时 \(Y\cdot n<0\) 的射线上，除去共同增长即得到两个相反频率相消到零，矛盾。故 \(\delta\ne0\)。记散射振幅为 \(A\)，
\[
         t=\int_{S^2}|A|^2,\quad M=\int_{S^2}\omega |A|^2,\quad
         P_D=\int_{\Gamma_D}\nu |q|^2 .
\]
\(t>0\)，否则 Rellich 与外域唯一性使不消失的指数在壁上为零。以下恒等式也适用于任意完整重数中由匹配场确定的实二平面。

实对称性给
\[
 \Im\int\overline{\mu_V q}\,K_D(\mu_W q)=\delta\,\Omega_D(V,W).
\]
而 \((\partial_j-ikz_j)U\) 是边值 \(\nu_j q\) 的出射解，远场为 \(ik(\omega_j-z_j)A\)。故
\[
       \delta H_D=k^3Y\times(M-tX),\qquad
       |\delta|\,|H_D|\ge k^3 t |Y|(|X|-1).                         \tag{2}
\]
后式只用 \(|M|\le t\) 与 \(X\perp Y\)，而 \(|X|^2=1+|Y|^2\)。当 \(Y\ne0\)，右端严格正。联用[第三轮已证的差项判定](round-three-gap.md)即得 (1)。

还可在壁上直接写
\[
                   \delta H_D=\tfrac k2 Y\times P_D.              \tag{3}
\]
事实上 \(\Lambda_D^+\) 的实部和虚部算子都是实对称。将 \(\int\overline{\nu_i q}\,\Lambda_D^+(\nu_j q)\) 对 \(i,j\) 作差，实部为 \(-2\delta\Omega_D(T_{e_i},T_{e_j})\)。从零迹和法向微分又有
\[
 \Lambda_D^+(\nu_jq)=\nabla_{\Gamma,j}q
       -(\operatorname{div}_\Gamma\nu)\nu_j q-ik z_j q .
\]
曲率项相消，梯度项由 \(\nu_i\nabla_\Gamma x_j-\nu_j\nabla_\Gamma x_i\) 的面散度为零消失，剩下 \(k(P_{D,i}Y_j-P_{D,j}Y_i)\)，得到 (3)。

## 3　方向固定时的附加检验

对真实匹配取 \(w_1=\Re U,w_2=\Im U\)，此时 \(\delta=1\)。若 \(V=T_a+sR_d,\ W=T_b+s'R_d\)，则
\[
        \Omega_D(V,W)=-\tfrac14\int_{\Gamma_D}
                    [V,W]\cdot\nu\,|q|^2,
 \qquad [V,W]=(V\cdot\nabla)W-(W\cdot\nabla)V.                     \tag{4}
\]
对 \(V\) 用 \((V\cdot\nabla-ik a\cdot d)U\)，它的入射项消失，法导中来自 \(\partial_\nu V\) 的法向分量为零。取实部的反对称差只剩
\[
 \tfrac12\int(\mu_V W_{\rm tan}-\mu_W V_{\rm tan})
                              \cdot\nabla_\Gamma |q|^2 .
\]
曲面分部积分，利用 \(\operatorname{div}_\Gamma V_{\rm tan}
=-(\operatorname{div}_\Gamma\nu)\mu_V\) 和第二基本形式对称性得到 (4)。特别地 \(\Omega_D(T_d,R_d)=0\)。

对任意完整重数，把两壁的三项平移和各一项指定轴平移、旋转配对视为作用在实模态空间外平方上的八个线性泛函。必须有同一个形如 \(w_1\wedge w_2\ne0\) 的向量落在全部核中。高重数时一般的非零外平方向量未必可分解，也不能为不同的泛函单独选取模态平面。

## 4　验证范围

[五个 Lean 引理](../../experiments/devcloud/20261212T235926Z-3d63b532/lean-target-axioms.log)核验实基换算、方向乘子的虚部、双线性量在 \((Y,X)\) 上的带符号下界、零性等价及交换子系数。它们以边界或辐射公式为输入。这里没有把等价式的右端预设为真。[高度三阶的形变证明](round-thirty-seven-control.md)是在换过几何后取得非零。[对抗模型](round-thirty-seven-fighter.md)检查抽象传递算子是否足以强制严格性。
