# A　从外部 DtN 的耗散到不依赖入射方向的符号检验

[Danus 2f72644d5bb54554](../../experiments/danus/signed-runs/pivot-flux/2f72644d5bb54554.md) · [模型复核](../../experiments/danus/signed-runs/pivot-flux/verification.json) · [独立反驳](adversarial.md)

仅比较两壁的辐射耗散会把同一远场相减掉。这里保留正项，利用波传播方向是**一个实单位向量**，检验谱模态能否承载该正项。

## 1　物理壁恒等式

取任意实际光滑声软壁，\(U=e^{ikd\cdot x}+s\)，出射远场为 \(A\)，取 \(e^{ikr}/r\) 的归一化。用指向流体的法向 \(\nu\)，写 \(q=\partial_\nu U\)，记
\[
 P=\int_\Gamma\nu |q|^2,\quad
 L=\int_\Gamma\operatorname{sym}\{\nu\otimes\Im(\bar q\nabla_\Gamma q)\},
 \qquad \operatorname{sym} M=(M+M^{\mathsf T})/2.
\]
以下所有球面积分取面积 \(4\pi\) 的 \(S^2\)。有
\[
 \boxed{P=2k^2\int(\omega-d)|A|^2,\qquad
 L=k^3\int(\omega\omega^{\mathsf T}-dd^{\mathsf T})|A|^2.}       \tag{1}
\]

对实向量 \(a\)，取 \(v_a=(\partial_a-ik a\cdot d)U\)。它的纯入射项精确消去，远场 \(B_a=ik\,a\cdot(\omega-d)A\)。可在大球外对固定球面上的 Green 表示求导得到该式及所需径向展开。其 Dirichlet 数据为 \((a\cdot\nu)q\)。沿外法向
\[
 \Lambda^+((a\cdot\nu)q)=\partial_\nu v_a
 =a_T\cdot\nabla_\Gamma q-H(a\cdot\nu)q-ik(a\cdot d)q .
\]
这是法向 Hessian 分解的直接应用，曲率 \(H=\operatorname{div}_\Gamma\nu\)。在内外球之间对 \(U,v_a\) 用第二 Green 公式。内壁配对 \(\int\bar U\partial_\nu v_a-\partial_\nu\bar U\,v_a=-a\cdot P\) 与远球配对相等。后者中平面波项是 \(-4\pi B_a(d)=0\)，由出射场的球面 Green 表示取远场即得。余下为 \(2ik\int \bar A B_a\)，给出第一式。再对 \(v_a,v_a\) 配对除以 \(2i\)。曲率项是实的，得到
\[
 a^\mathsf T L a-k(a\cdot P)(a\cdot d)
 =k^3\int (a\cdot(\omega-d))^2|A|^2 .
\]
代入第一式并极化给出第二式，无需将 \(\Lambda^+\) 与法向乘子交换。

令 \(t=\int |A|^2>0\)，\(b=t^{-1}\int\omega |A|^2\)。非零性由 Rellich 与平面波不可能在声软壁上为零保证。于是
\[
 L-k\operatorname{sym}(P\otimes d)-\frac{PP^\mathsf T}{4kt}
 =k^3\int(\omega-b)(\omega-b)^\mathsf T|A|^2\succ0 .             \tag{2}
\]
非零连续远场在开片上有质量，非零线性函数不可能在球面开片上为常数，故为严格正定。因 \(d\cdot P<0,\operatorname{tr}L=0\)，有
\[
 L|_{d^\perp}\succ0,\quad L|_{P^\perp}\succ0,\quad
 \det L<0,\qquad 0<-e^\mathsf T L e< k|P|,\qquad e=P/|P| .
\]
这些结论对任意光滑几何和任意重数成立。它们不会直接互相矛盾，单独一个实际障碍总满足它们。

## 2　夹层和可达横交使用同一张量

用[统一单层势判据](pure-wave.md)的 \(K,Q_i,A_i\)。为做必要条件检验，取各差异室中到闭包三阶导数连续的全部实 Dirichlet 模态。本来由某个真实光滑障碍解限制而来的模态必满足此条件。令 \(T\) 为在 \(A_{3-i}\) 上取第 \(i\) 个模态对 \(\nu_K\) 的导数所构成的实迹空间。严格嵌套时正是完整夹层的外法向迹空间。

对每个 \(Q_i\)，在上述两个 Green 配对中以模态 \(w_i\) 替换总场。没有无穷远项，所以按差异室法向求和先得 \(P=0\)，再得 \(L=0\)。隐藏壁上法向同原壁法向相反，\(q\) 同时变号，\(|q|^2\) 及切向相位流不变，两个被积张量各变号。在相对的暴露壁片法向相同。Lipschitz 散度公式只在开面上积分，交线无面测度。故隐藏部分的贡献等于对侧暴露部分的贡献。把同侧暴露片补回，\(\partial K\) 上所得 \(P,L\) 恰好等于每张完整物理壁的 \(P,L\)。此步没有假设封闭共外腔中两场相等，也没有在棱边上写光滑 DtN 公式。

匹配要求存在 \(q=f+ig,\ f,g\in T\)，使 (1)、(2) 均成立。因此若多项式
\[
 (f,g)\mapsto \det\int_{\partial K}
 \operatorname{sym}\{\nu_K\otimes(f\nabla_\Gamma g-g\nabla_\Gamma f)\}
\]
在 \(T\times T\) 上恒为零，则这对几何对所有方向都不能匹配。检验只用模态，不需求解外部散射。它不局限于低重数，但未证明任意双壁的该多项式都恒零。实际存在一个非零值时，交换 \(f,g\) 会翻转行列式符号，单测行列式不足以决定问题，还要检查 \(P^\perp\) 上的正性及更强的物理条件。

## 3　消去一个方向变量的补充推导

以下是独立审查后增加的书面推论。固定 \(P\ne0\)、实对称矩阵 \(L\) 和 \(t>0\)，并设 \(L|_{e^\perp}\succ0\)。记 \(c=k|P|\)。存在实单位 \(d\) 满足矩阵不等式 (2) 左端严格正定，当且仅当
\[
 \min_{z\perp e}\big((e+z)^\mathsf T L(e+z)+c\sqrt{1+|z|^2}\big) > |P|^2/(4kt).
\]
必要性由 Cauchy 不等式和最小值可达得到。充分性取唯一最小点 \(z_*\)，令 \(d=-(e+z_*)/|e+z_*|\)。二次型 \(L-k\operatorname{sym}(P\otimes d)\) 在 \(e+z\) 上的值及一阶导在 \(z_*\) 与被最小化的函数相同，且 Hessian 为 \(2L|_{e^\perp}\succ0\)。故减去右侧常数后严格正，齐次性与 \(e^\perp\) 上正性给出全空间结论。这个消元只作用于矩阵不等式。对物理匹配，远场由
\(A(\omega)=-(4\pi)^{-1}\int_{\partial K}e^{-ik\omega\cdot y}q(y)\,dS_y\)
给出，第一矩还唯一规定了 \(d=b-P/(2k^2 t)\)。不能随意取有利方向来冒充这个物理方向。
