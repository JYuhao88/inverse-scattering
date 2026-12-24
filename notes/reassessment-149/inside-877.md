# 第 877 轮　有内孔时的法导调制、室内正交与真实出射导数

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [474 内孔项](hole-474.md) · [874 非包含](whole-874.md) · [876 §五](rank-876.md)

## 一　不延拓穿孔内的调和函数

设 \(W\) 为任意有界光滑连通开集，允许任意多个内孔。置
\(\mathcal E=\ker(-\Delta_W^D-k^2)\)，取全复空间，\(q_u=\partial_{\nu_W}u\)。固定单位向量 \(e\)，\(z=e\cdot x\)，\(h\ne0\) 实。若
\[
                 q_v=e^{ihz}q_u,\qquad u,v\in\mathcal E,             \tag{1}
\]
则
\[
 F_u=2i\partial_e u-hu,\qquad
 \int_W e^{ihz} F_u\bar H=0
 \quad\text{对每个 }H\in L^2(W),\ (\Delta+k^2)H=0 .               \tag{2}
\]
这里 \(H\) 只在 \(W\) 内解方程，不必穿入孔中。事实上 \(w=v-e^{ihz}u\) 零 Cauchy，且
\[
                  (-\Delta-k^2)w=h e^{ihz}F_u.
\]
零 Cauchy 给 \(w\in H^2_0(W)\)，用室内紧支逼近即可。反向也成立。算子 \(-\Delta-k^2:H^2_0(W)\to L^2(W)\) 有闭像，由零延拓的全空间椭圆估计、紧嵌入及无非零紧支齐次解得。像的正交补正是 (2) 的测试空间。解出 \(w\) 再加回原项，得 \(v\in\mathcal E\) 和 (1)。没有除以内 Dirichlet 谱隙。用整空间平面波代替全部 \(H\) 时，在有孔情况下不能照此反推。

## 二　可排除的量词

\(F_u\) 自身为同频解。它非零，除非 \(u=0\)，因为沿每条内部轴向开弦解一阶齐次方程并用一个端值即可。因此非零共用法导必须满足
\[
 \int_W e^{ihz}|F_u|^2=0,\qquad
               |h|(\sup_W z-\inf_W z)>\pi .                        \tag{3}
\]
等号也由开集内余弦严格为正排除。对任意 \(a\in\mathbb R\)，
\[
 \frac{\int_W(z-a)^2 |F_u|^2}{\int_W |F_u|^2}>
 \frac{\pi^2}{4 h^2},\quad
 \frac{\int_{\{|h(z-a)|>s\}}|F_u|^2}{\int_W |F_u|^2}>
                \frac{\cos s}{1+\cos s}\quad(0<s<\pi/2).             \tag{4}
\]
第一条由 \(\cos t\ge\pi/4-t^2/\pi\)，仅 \(|t|=\pi/2\) 取等。对正半轴取导数并用 \(\sin t/t\) 在 \((0,\pi)\) 严格递减即可。第二条由内带余弦至少 \(\cos s\)、外部至少负一，等号集体积零。完整匹配子空间中所有两两交叉项也由 (2) 消失，故其中每个非零复线性组合都须满足这些分布条件。

若 \(|h|\operatorname{width}_e(W)<\pi\)，还可不预设 (1)，直接对任意 \(u,v\in\mathcal E\) 写出
\[
 \|q_v-e^{ihz}q_u\|_{2,\partial W}\,\|F_u\|_{2,\partial W}
 \ \ge\ |h|\cos(|h|\operatorname{width}_e(W)/2)\,\|F_u\|_{2,W}^2 .
\]
用 Green 公式保留 \(w\) 的法导即可。特别对
\(R_bu=\Im(e^{-ib\cdot x}q_u)\)，取 \(u\) 与共轭模作 (1) 两端，\(h=2|b|\)，给所有满足 \(0<2|b|\operatorname{width}_{b/|b|}(W)\le\pi\) 的调制实投影单射。此时任一复重数均可。复法导与一阶模的端值均有限维且对方向连续，故同样给 \(b\to0\) 时线性尺度的下界。更精确地，876 式 (5) 的证明在此可以用
\[
      q_{B_0}=zq_A\quad\Longrightarrow\quad
 (-\Delta-k^2)(B_0-zA)=2\partial_e A
\]
和零 Cauchy 测试 \(\partial_e A\) 消去非零解。有限维紧性及展开照旧。876 §四的“(2) 的零边逼近”指 [875 式 (2)](circle-875.md)，本节不使用该处的开补集连通性。

## 三　真实入射时要求同一出射场消去

取 N 的 \(W=O\setminus\bar I\)。同测且在两张真壁有同一个常相 \(\alpha\) 使 \(e^{-i\alpha-ikd\cdot x}q\) 实。记 \(U=u_I\)，则在 (1) 可取 \(u=U,\ v=e^{2i\alpha}\bar U,\ h=-2k,\ e=d\)。此时
\[
                F_u=2i(\partial_d-ik)u_I^s .
\]
所以 (2) 中的整项已由一个实际出射场给出。不必知道孔内调和势。对该出射导数 (4) 的轴向方差下界为 \(\pi^2/(16k^2)\)，并有全部带外份额下界。若某一条失败，就排除这类完整锁相。没有把某个任取本征模的分布当作实际出射场分布。

**局限。** 对 \(h=-2k\)，单纯的几何宽度界被本征值的一维试验支配，不作新增物理覆盖。一般同测并未给出两张真壁调制后同时实值。对真实实调制还能推导三次法向压力矩，但代回已有切向动量恒等式即可恢复，故不另列突破。下一步优先从一件物体的单层出射表示独立检验锁相，不把有孔问题归约成无孔。
