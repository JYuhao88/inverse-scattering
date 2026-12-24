# 第 1529 轮　不限制零曲率集的凸体覆盖概率

[上轮的随机选层](mix-1528.md) · [两端曲率](curvature-1528.md) · [过渡段估计](bands-1529.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**目标。** 给任意光滑有界凸参考对 \(I_0\Subset O_0\)，允许两边有任意零曲率集。证明存在与 k,d 无关的光滑邻域，使对里面每对仍然内件凸的 I,O，都有[1528 式 (8)](mix-1528.md)的覆盖表示。外件可非凸。本稿设 \(C^{12}\) 法图邻近，预留有限阶导数。以下构造中体始终包含整个内件。第三维使球面上的小圆帽概率恰为线性。

## 一　径向坐标和固定常数

用外零、内一的调和高度 t。记等高面正径图为 \(r=1/P(\theta,t)\)，置
\[
 P_0(\theta)=P(\theta,0),\quad
 p(\theta,t)=P(\theta,t)-P_0(\theta),\quad
 b(\theta)=P_t(\theta,0),\qquad
 {\cal A}[f]=\nabla_S^2 f+f\gamma
\]
其中 \(\gamma\) 是球面度量。这里 \(P_0\) 为所考察**实际**外壁的函数，参考对的量用上标 ref。由[上轮曲率稿](curvature-1528.md)，在固定参考邻域内有
\[
   c\le P,P_t\le C,\qquad \|P\|_{C^8(S^2\times[0,1])}\le C .
\]
用同一拉回论证取 \(H^{10}\to H^8\) 的正向算子，\(H^{10}\) 嵌入三维 \(C^8\)，原环与映射的 \(C^{12}\) 资料足够。参考环有
\({\cal A}[P^{\rm ref}(\cdot,t)]\ge c\min(t,1-t)\gamma\)。
故在任一正下限 \(t_*>0\) 选定后，可再缩邻域，使
\[
 {\cal A}[P(\cdot,t)]\ge c_1 t\gamma\quad(t_*\le t\le1/2),
   \qquad {\cal A}[P(\cdot,t)]>0\quad(1/2\le t<1),                  \tag{1}
\]
\(c_1\) 与 \(t_*\) 无关。靠内壁用 I 凸及上轮 (7)。另外可让 \({\cal A}[P_0]\ge-\xi\gamma\)，\(\xi>0\) 可在所有尺度选定后任取。

以下仅用统一常数、球面和参考对。先取固定正小参数 \(\alpha,\delta\)，再取尺度上端 \(s_+>0\) 足够小。最后选大 L，记 \(s_-=s_+e^{-L}\)，取一个更小正高度 \(t_*=\epsilon_0 s_-\)。其中 \(\epsilon_0\) 由早先常数选择，允许很小。凡下文尚未选 \(t_*\) 时用到的界，均对所有充分小的 \(t_*\) 一致。最后才使用 (1) 及 \(\xi<s_-/4\)。

## 二　让小帽的概率等于预定函数

取 \(j(t)\) 在 \(t\le t_*\) 为零，其导数从零光滑单调增到一。该导数在 \(t\ge2t_*\) 恒为一，并在 \((t_*,2t_*)\) 为正。明确地，取固定光滑函数 \(\chi_0\)，在一以下为零、二以上为一、中间严格递增，令 \(j(t)=\int_0^t\chi_0(v/t_*)\,dv\)。置
\[
          F(t)=t-\alpha j(t), \qquad 0<\alpha<1/4 .
\]
则 \(1-\alpha\le F'\le1,\ |F''(t)|\le C\alpha/t\)。其逆 \(J\) 在正半轴有
\[
 |J(v)-v|\le C\alpha v,\quad |J'(v)-1|\le C\alpha,
                          \quad |J''(v)|\le C\alpha/v .              \tag{2}
\]
近零处 J 恒等。取 \(y\in S^2\)，\(d=1-\theta\cdot y\)，\(\sigma\) 为归一面积。记
\[
 M(\theta,d)=\int_{1-\theta\cdot y'\le d}\frac{2}{b(y')}\,d\sigma(y'),
 \qquad m_0=M(\theta,2)=\int_{S^2}\frac2b\,d\sigma .
\]
\(M_d\) 在正常数之间，且 \(M=d/b(\theta)+O(d^2)\)。这里余量求至两次 \(\theta\) 导、l 次 d 导仍为 \(O(d^{2-l})\)，\(0\le l\le2\)。具体将球面旋到以 \(\theta\) 为极，固定局部光滑正交标架，以纬度 \(1-d\) 的圆周均值求 \(M_d\)。半径为 \(\sqrt{2d-d^2}\)，对半径的奇次项由圆周平均消去。一次 d 导的表面奇性用平均后的一阶差商消去。靠近二同理。上述一致界只用 b 至固定有限阶，例如六阶。

## 三　实际抽取的凸体

对 \(s_-\le s\le s_+\)，令 \(\chi(d)=\chi_1(d/\delta)\)，其中 \(\chi_1=1\) 至一，二以上为零，光滑且值在 \([0,1]\)。置
\[
 B_s(\theta,d)=s d+\chi(d)\{p(\theta,J(s M(\theta,d)))-s d\}.      \tag{3}
\]
取 \(s_+\) 充分小，使 J 的所有输入都落在 \(J(sM)\le1/4\) 的范围。用正径图倒数
\[
                    P_{s,y}(\theta)=P_0(\theta)+B_s(\theta,1-\theta\cdot y)
\]
取整个层体。对固定 s，此族使用正测度 \(2s\,d\sigma(y)/b(y)\)，质量 \(m_0 s\)。它是最后概率测度的一部分。

检验凸性。把 \(E_s=B_s-s d\) 视为 \((\theta,d)\) 的函数，在 \(0<d\le2\delta\) 上
\[
 \big|\nabla_\theta^j \partial_d^l E_s\big|
        \le C s(\alpha+\delta)d^{1-l},\qquad j+l\le2.              \tag{4}
\]
事实上 \(p(\theta,v)=b v+O(v^2)\) 并可取相同的偏导余量界。令 \(J\) 暂取恒等，\(b s M=s d+O(s d^2)\)，在固定 d 的角导下首项仍与 \(\theta\) 无关。恢复 J 后用 (2)，\(\partial_\theta(sM)=O(s d)\)，\(\partial_d(sM)=O(s)\)，最坏的两个 d 导只要 \(C\alpha s/d\)。截断导在 \(d\asymp\delta\) 也符合 (4)。式 (4) 在 \(d=0\) 的 Hessian 应先复合再取连续极限。这里所有数据实际上光滑至极点，因圆周平均是半径的光滑偶函数，且 J 在零附近恰为恒等。

由 \(|\nabla_S d|\le \sqrt{2d},\ \nabla_S^2 d=(1-d)\gamma\)，复合后
\[
 \|{\cal A}[E_s(\theta,1-\theta\cdot y)]\|_\infty
           \le C s(\alpha+\delta),\qquad {\cal A}[s d]=s\gamma .
\]
先取 \(\alpha,\delta\) 小到误差不超过 \(s/4\)，且 \(\partial_d B_s\in[s/2,2s]\)。由 \(\xi<s_-/4\) 得
\[
                {\cal A}[P_{s,y}]\ge (s/2)\gamma .                  \tag{5}
\]
这就是使用 \(1-\theta\cdot y\) 的原因。每个凸体均在 y 方向接触 O 的真实边界。所有方向的径向缩进非负且至多 \(2s\)，故这些层都严格包含 I，且在 \(\bar O\) 内。

## 四　每个尺度的实际覆盖率

对实际高度 \(0\le t\le1\)，若 \(p(\theta,t)<2s\)，以 \(d_s(\theta,t)\) 表 \(B_s(\theta,d_s)=p(\theta,t)\) 的唯一根。若大于等于 \(2s\)，置 \(d_s=2\)。抽取体覆盖该点的测度为
\[
                    H_s(\theta,t)=s M(\theta,d_s).
\]
小圆帽端点等位集面积零。可取与 s、L 无关的 \(0<c_2<C_2\)，使
\[
 \begin{array}{ll}
 t\le c_2 s &\Longrightarrow H_s(\theta,t)=F(t),\\
 t\ge C_2 s &\Longrightarrow H_s(\theta,t)=s m_0 .
 \end{array}                                                       \tag{6}
\]
第一行因 \(d_s\le\delta\)，(3) 就给 \(t=J(sM)\)，第二行因 \(p\ge2s\)。可再取 \(C_2s_+<1/4,\ m_0s_+<1/2\)，以及 \(0<2\epsilon_0<c_2\)。这样 t 处于 \(0\) 和 \(2t_*\) 之间时所有尺度的覆盖率均为同一个 F。正是要留出余下的 \(\alpha j(t)\)，使中间带的消去能在保持单调的条件下完成。参见[余量稿](bands-1529.md)。
