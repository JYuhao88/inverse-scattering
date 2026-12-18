# 第 474 轮　双壁时缺少的孔内项和真实总场的静态条件

[单壁伸缩](tangent-472.md) · [压力](bilinear-469.md) · [两种物理分案](reverse-460.md)

## 1　不假设相位锁定

取 \(I\Subset O\)，假设指定波匹配。置 \(W=O\setminus\bar I\)，\(U\) 为室中的总场，\(M=\int_W|U|^2>0\)。用任意实单位 \(\theta\)，\(p_\theta=e^{ik\theta\cdot x}\)，\(w=U/p_\theta\) 补零到全空间。记 \(N\) 为 Newton 卷积，\(X=(x-c)\cdot\nabla\)，原点 \(c\) 任意。则
\[
 \mu=(-\Delta-2ik\partial_\theta)w
 =\bar p_\theta(q_O\,dS_O-q_I\,dS_I),\qquad
                         q_i=\partial_{\nu_i}U .
\]
两个法向均从各自实体向外。对固定真实两列，定义静态势 \(H=N\mu\)，有
\[
 \boxed{\quad {M\over2}=\Re\langle\mu,X Nw\rangle
              =-\Re\int_W\bar w(X+1)H,\qquad
       \Re\int_W\bar w\,\nabla H=0 .\quad}                            \tag{1}
\]
配对共轭第一项。此处对内外两份复荷同时施一次实核，无需有任何一个无零实相。对每个 \(\theta\) 可先从两份荷计算，消去对中心的选择给
\[
     M\ \le\ 4\min_{c\in\mathbb R^3}\int_W |(X+1)H|^2.              \tag{2}
\]
最小值在有限维实仿射空间中取得。真实 \(M\) 由压力矩差除以 \(2k^2\) 给出，亦可由壳谱定标。此式对一般室模也成立，故只作一致性与尺度估计。

**证明。** \(-\Delta X=(X+2)(-\Delta)\) 给第二个等式。第一个等式的 Laplace 项是 \(\Re\langle w,(X+2)w\rangle=M/2\)。令 \(T=-2ik\partial_\theta N\)，漂移项实部是 \(\Re\langle w,(X+1)T w\rangle=0\)。事实上 \(T\) 自伴，\([X,T]=T\)，而 \(X^*=-X-3\)，所以 \((X+1)T\) 反自伴。可先在光滑紧支上计算，自伴性用纯虚奇卷积核，交换子用其负二次齐次性，不需零频点上有界乘子。再用固定大球内的 \(H^1\) 逼近，\(Nw\) 在紧集上以 \(H^3\) 收敛，故所有原配对通过极限。中心自由给最后一式。

## 2　双壁同时有实调制时必有非平凡横向孔场

条件为 \(e^{-i\alpha}\mu\) 是实测度，对同一 \(\theta,\alpha\) 两壁同时要求。写 \(e^{-i\alpha}w=A+iB\)，\(r_i=e^{-i\alpha}\bar p_\theta q_i\) 实。则同 472 有
\[
                  \psi=N A,\quad B=2k\partial_\theta\psi .
\]
在 \(O\) 外 \(\psi=0\)，而在 \(I\) 内仅知 \(\Delta\psi=\partial_\theta\psi=0\)。由 (1) 或直接用四阶伸缩，得
\[
          \boxed{\quad -\int_{\partial I} r_I X\psi=M/2>0,\qquad
                         \int_{\partial I}r_I\nabla\psi=0.\quad}     \tag{3}
\]
因此横向孔场不能为常数或仿射函数。不能把双壁问题的内孔直接填零。

设 \(I\) 每条平行 \(\theta\) 的直线截面均为区间或空集，\(\pi\) 为正交投影。有 \(\psi=h\circ\pi\) 于 \(I\)，\(h\) 在平面域 \(\pi I\) 调和。于是 (3) 必须给一份调和见证
\[
   \int_{\partial I} r_I \nabla h(\pi x)=0,\qquad
   \int_{\partial I} r_I\,(\pi x-\pi c)\cdot\nabla h(\pi x)<0 .
\]
导数在闭投影上以 \(\psi\) 的极限解释。若边界纤维可能分裂，公式仅按原壁逐点取内迹，不擅自指定同一闭投影点的单一值。

**可证伪的条件。** 若有 \(y_0\in\pi I\) 使带权投影满足单点调和求积
\[
    \int_{\partial I} r_I f(\pi x)\,dS_x
                  =f(y_0)\int_{\partial I}r_I\,dS
\]
对每个连续至闭投影的调和函数成立，且 \(I\) 为凸体，则不存在这样的双壁锁相模。取 \(c\in I,\ \pi c=y_0\)。对 \(0<t<1\)，
\[
        f_t(y)=(y-y_0)\cdot\nabla h(y_0+t(y-y_0))
\]
在闭投影附近调和（伸缩导数保持调和），且 \(f_t(y_0)=0\)。由于 \(c+t(x-c)\in I\)，\(f_t(\pi x)=(x-c)\cdot\nabla\psi(c+t(x-c))\) 在整内壁一致趋于 \(X\psi(x)\)，用到 \(H^3\) 嵌入 \(C^1\)。求积与 (3) 矛盾。这一项不需要对竖直壁段作二阶迹假设。

例如内件为绕 \(\theta\) 的凸旋转体、\(r_I\) 旋转不变时，圆均值给上述条件，无须外壁对称。对真实匹配若取 \(\theta=d\)，调制实性还会要求 \(r_I\) 的总量非零，由前向光学得。这里只否定两壁法导同一调相后同时为实的子类。P1 的整实相、P2 的两列辐射都没有给出这种实性，亦不强制上述求积。

## 3　止损

主要增量是 (3) 的强制非仿射孔场，及其在单点调和求积下的排除。原题不能由 (1) 直接得到矛盾，也不能把非辐射的实部当成调相后的实密度。下一轮应试验同一壁压力照射与真实像联用，不继续只做一般室模恒等式。
