# 第 511 轮　两份互易幺正算子精确实现投影秩一和物理列双辐射的代数条件

[444 单件模型](unitary-444.md) · [446](false-446.md) · [509](quotient-509.md) · [510](gap-510.md) · [时间反演](../time-reversal.md)

## 1　目标与边界

要反查一种可能的捷径。若共同散射的角输入只有一个实方向原子对，加上一个普通共同通道，且两份算子各自只有唯一的分布无散射方向，能否由此和互易幺正排除真单束？答案是否。以下为**抽象角算子**，有真实的入射点质量和全复角输出，没有声软实体的 Dirichlet 跳跃实现。它给后续物理判据一个更严格的反查对象。

取球概率面积，内积首项反线性，\(\Theta f(\omega)=\bar f(-\omega)\)。沿用 444 的 \(\Theta\) 实非零小球紧源谱 \(g\)，\(\bar\xi g(d)=-\|g\|^2,\ |\xi|=1\)。记
\[
 p=\xi\delta_d,\quad c=(p+\Theta p)/2,\quad
 s=(p-\Theta p)/(2i),\quad H=c+g .
\]
可用 446、490 已调过的 \(g,\xi\)。下面有两个不同的 \(S_j=I+2iF_j\)，均幺正且 \(\Theta S_j\Theta=S_j^*\)，\(F_j\) 均为无限秩光滑核，甚至来自同一小球内光滑紧支双源。它们满足
\[
 \begin{split}
    &\ker_{\mathcal D'} F_j=\mathbb C H,\qquad F_1p=F_2p,\qquad
           \Re_\Theta F_1p,\ \Im_\Theta F_1p\ \text{实独立},\\
    &\dim_{\mathbb C}\ker_{\mathcal D'}(F_1-F_2)=3,\qquad
      \ker_{\mathcal D'}(F_1-F_2)\cap C^\infty=\mathbb C e
 \end{split}                                                          \tag{1}
\]
其中 \(e\) 为光滑的实结构单位向量。特别这对模型不会把无穷多角密度一并变成共同输入。相反纯束 \(\Theta p\) 也不是共同输入。

## 2　两个同号 Cayley 参数

取 [444 §§1–3](unitary-444.md) 中的实结构正交基 \(e_n\)。记
\[
 f_n=\langle e_n,g\rangle>0,\quad
 T_n=\Im(\bar\xi e_n(d)),\quad
       \langle e_n,c\rangle=-f_n,\qquad\langle e_n,s\rangle=-T_n .
\]
前稿旋转给 \(T_1>0\)（初始 \(g_0\) 的虚分量为零，\(T(g_1)<0\)），\(T_n<0\) 对 \(n\ge2\)。各 \(e_n\) 的共同分布零化空间恰为 \(\mathbb C H\)。在 444 已有估计中 \(\mu_n=2f_n/(-f_n-iT_n)\)，故尾部 \(|f_n/T_n|\) 与 \(|\mu_n|\) 比有界，仍有全部光滑双源收敛。固定 \(e=e_1\)，任取 \(\kappa<0\)，定义
\[
 K_1=\kappa e\langle e,\cdot\rangle+
        \sum_{n\ge2}(f_n/T_n)e_n\langle e_n,\cdot\rangle,\qquad
 \lambda=f_1-\kappa T_1>0 .
\]
这是实结构自伴、负半定算子。在分布上有
\[
               K_1 H=0,\qquad K_1s=-g+\lambda e,\qquad K_1e=\kappa e.
                                                                         \tag{2}
\]
单独换第一特征值只改变一个光滑通道。

令 \(W=\operatorname{span}_\mathbb R(H,s,e)\)，在 \(\Theta\) 实光滑球函数中取其零化子的一组光滑拓扑稠密序列 \(u_n\)，每一项是球多项式。确因三泛函独立，球多项式光滑稠密，可先固定三项可逆校正再修正任意逼近。实结构球多项式均有同一小球内实光滑源代表。取 \(\epsilon_n>0\) 充分小使
\[
           D=\sum_n\epsilon_n u_n\langle u_n,\cdot\rangle
\]
在源空间的所有光滑半范数下绝对收敛，例如第 \(n\) 项到 \(n\) 阶双源范数小于 \(2^{-n}\)。由非负配对，分布核恰为 \(W_\mathbb C\)。这里对任意固定分布能用其有限阶估计逐项配对光滑核，二次型为绝对收敛的平方和。

置 \(K_2=K_1-D\)。两者之差半正定，二者的分布核也皆恰为 \(\mathbb C H\)，因为 \(-K_1,D\) 都给非负平方和且 \(H\in\ker D\)。故两者均无限秩。

## 3　相同的三维输入及指定点质量

令
\[
 S_j=(I+iK_j)(I-iK_j)^{-1},\qquad F_j=K_j(I-iK_j)^{-1}.
\]
自伴实结构保证互易幺正。在 \(L^2\) 上逆有界，在分布上对 \(w\) 用 \(w+i(I-iK_j)^{-1}K_jw\) 延拓。因
\(F_j=K_j+iK_j(I-iK_j)^{-1}K_j\)，光滑双源性质保持（两端取源变量，中央配对用有界逆）。且 \(\ker F_j=\ker K_j\)。由
\(w+iF_jw=(I-iK_j)^{-1}w\)，
\[
 \ker(F_1-F_2)=(I-iK_1)W_\mathbb C=(I-iK_2)W_\mathbb C .
\]
光滑部分只来自 \(W_\mathbb C\cap C^\infty=\mathbb C e\)，由两点质量独立即可。

现在取 \(\gamma=-\lambda/(1-i\kappa)\)。由 (2)
\[
 (I-iK_j)(H+i s)=p+\lambda e,\quad
 (I-iK_j)(H+i s+\gamma e)=p,\qquad
              F_jp=-ig+\frac{i\lambda}{1-i\kappa}e .                  \tag{3}
\]
\(e\) 的系数实部为 \(-\lambda\kappa/(1+\kappa^2)\ne0\)，而 \(g,e\) 实独立，故恰有两辐射列。若 \(\Theta p\) 也在共同核内，由原子部分比较只可能由 \(H-i s+\gamma'e\) 产生，但 \((I-iK_j)(H-i s)=\Theta p+2g-\lambda e\)，矛盾。

## 4　精确对接和真正的缺口

在共同输入参数 \(W\) 上，把实部分记为 \(Cw=w\)，正弦谱部分记为 \(Jw=-K_1w\)，则共同入射为 \((C+iJ)w\)，共同散射输出为 \(-Jw\)。这是**角谱模型**中与 509 对应的实线性数据。实际几何中 \(C\) 应为内侧余弦层的谱表示，此处未作这一断言。直接计算得
\[
       \ker J=\mathbb R H,\quad JW=\operatorname{span}(g,e),\quad
       V_0=C^{-1}(JW)=\mathbb R e,\quad
       \dim JW/JV_0=1 .
\]
正是投影秩一但 (3) 两实列独立。校正 \(g\) 这次已经在同一个角模型的 \(JW\) 中。512 要求检查它能否来自同一真实夹层的 \(JP\)，尤其能否由真实边界能量否定这种补全。第 446 轮固定几何的真实 \(JP\) 只有一维且不含 \(g\)，由 510 已不能供给此模型。换入射不合法，这里始终是 \(p\) 乘固定相位。两份物理壁、完整法导、压力及另一相真实零迹均未构造。以上为书面反例，针对算子充分性猜测，未完成原题。
