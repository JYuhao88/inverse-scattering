# 第 319 轮补充　非凸长体的分段覆盖和入射偏角

[凸填充体的长轴估计](convex-319.md) · [填充外壁相位](phase-314.md) · [下游面的缺口](projection-319.md)

## 1　固定形状的估计

沿用凸填充体稿的 \(H,S,C\)，这里允许 \(H\) 非凸。可以取单件 \(H=\overline D\)，或不同同测对的填充并体，任选一件提供 \(S\)。全篇按 \(k=1\) 写。物理坐标下应将下文的 \(L,a,b,S,C\) 同时乘 \(k\)，尤其对数中的 \(N/a\) 要读成 \(N/(ka)\)。

对 \(K=\operatorname{conv}H\) 取相同的直径坐标 \(0,Le\)，\(d\cdot e\ge0\)，最远横向点 \(z_*e+aw\)，\(n\) 为另一个正交单位向量。凸包没有改变直径或最大轴距。记
\[
     M=L/a,\qquad \theta=|d-(d\cdot e)e|,\qquad
     0<\epsilon<1/8,\qquad K_\epsilon=4/\epsilon,\qquad M\ge16K_\epsilon .
\]
这里 \(\theta\) 是与轴线夹角的正弦。用凸包的顶图 \(X(z,u)=ze+uw+f(z,u)n\)，取
\[
 I=[\epsilon L,(1-\epsilon)L],\quad
 J=[\epsilon a/4,\epsilon a/2],\quad b=|J|,\quad
 E=\{(z,u)\in I\times J:X(z,u)\in H\},\qquad
            \beta=\frac{|E|}{(1-2\epsilon)Lb}.
\]
若几乎每个 \(u\) 上的切片 \(E_u\) 至多由 \(N(u)\) 个区间组成，允许相差一维零测集，取任一可测整数上界 \(N(u)\ge1\)。也可取 \(N(u)=+\infty\) 表示无此输入。记 \(\langle\cdot\rangle\) 为 \(J\) 上的归一平均，\(\log_+ t=\max(0,\log t)\)，定义
\[
 \begin{split}
   A(u)&=\min\{\log M,\ \log_+(N(u)/a)\},\\
   B(u)&=\min\left\{\log M,\
        \log\left[16K_\epsilon\max\left(\theta^{-1},
                                      \frac{N(u)}{a\theta^2}\right)\right]\right\},\\
   D_\epsilon&=2\sqrt{80\pi/\epsilon}+44 .
 \end{split}
\]
当 \(\theta=0\) 时约定 \(B=\log M\)。则
\[
 \boxed{\quad
 \frac SC\ \ge\
 \frac{2(1-2\epsilon)\beta\,\operatorname{arsinh}(\epsilon M)}
      {(1+2\epsilon)[D_\epsilon+\langle A+B\rangle]} .
 \quad}                                                          \tag{1}
\]
不需沿人工凸包缺口给零迹。\(A\) 来自逆着入射纵向分量的半段，\(B\) 来自另一半段。

## 2　近场及统一的分段分部积分

在 \(E\) 上按投影面积积分第 314 轮 (3)。顶图属于 \(H\) 的点均为实际填充外壁点，因为沿 \(n\) 稍向上即在凸包外。固定源点 \(y\in H\)，记
\[
 s=z-y\cdot e,\quad r=|X-y|,\quad v=(X-y)/r,\qquad
        \phi=r-d\cdot X,\qquad p=f_z .
\]
对 \(|s|\le10a\)，取整个小矩形作绝对值估计，\(1/r\) 至多为投影距离的倒数。由面积至多 \(20ab\)，归一到除以 \(b\) 后至多 \(2\sqrt{20\pi ab}/b=2\sqrt{80\pi/\epsilon}\)。这也保证原积分可交换次序。

余下固定 \(u\)，写 \(N=N(u)\)。沿 \(I\) 有
\[
 |p|\le P_0=K_\epsilon/M\le1/16,\qquad
 \operatorname{Var}p\le2P_0,\qquad \int_I |p|\,dz\le4a .           \tag{2}
\]
这由凸填充体稿 §2 的三角形余量、\(f\) 凹且 \(|f|\le a\) 得到。\(p\) 取单调代表。以下变差一律先估整个连续轴段，再限制到 \(E_u\)。写 \(v_e=v\cdot e,\ v_n=v\cdot n,\ d_e=d\cdot e,\ d_n=d\cdot n\)。在任一 \(s>T\) 或 \(-s>T\) 的长段，\(T\ge10a\)，有
\[
 \phi'=v_e-d_e+(v_n-d_n)p,\qquad
 |v'|\le 2a/s^2+|p|/|s|,\qquad |(1/r)'|\le 2/s^2 .
\]
确实 \(v'=(I_3-v\otimes v)(e+pn)/r\)，横向差至多 \(2a\)。故 \(\operatorname{Var}v\le6a/T\)，幅度 \(1/r\) 的上界、变差分别至多 \(1/T,2/T\)。

若 \(|\phi'|\ge c>0\) 且 \(\operatorname{Var}\phi'\le V\)，则这一长段内在 \(E_u\) 的积分满足
\[
    \left|\int_{E_u\ \text{在该段内}} e^{i\phi}\frac{dz}{r}\right|
         \le \frac{2N+2}{T c}+\frac{V}{T c^2}.                    \tag{3}
\]
对各区间以 \(1/(ir\phi')\) 乘 \((e^{i\phi})'\) 分部积分。每个端点项至多 \(1/(Tc)\)，所有区间的变差合计至多整段变差，倒数的变差由 \(V/c^2\) 控制。端点按单侧极限取值。下面对 \(N<\infty\) 使用此式，若 \(N=\infty\)，两半段各按绝对值估至 \(\log M\)。

## 3　两半段的不同截点

**负半段。** 取 \(T_-=\max(10a,N)\)。在 \(10a<-s\le T_-\) 上直接用 \(1/|s|\) 给至多 \(A(u)\)。在 \(-s>T_-\) 上
\[
        \phi'\le-1/\sqrt{1+4/100}+2P_0\le-1/2,\qquad
        \operatorname{Var}\phi'\le(1+P_0)6a/T_-+4P_0<1 .
\]
代入 (3) 得至多 \(12N/T_-\le12\)。

**正半段。** 若 \(0\le\theta<16P_0\)，则 \(B(u)=\log M\)，直接估全部 \(s>10a\)。若 \(16P_0\le\theta\le1\)，取
\[
                   T_+=\max(16a/\theta,\ N/\theta^2).
\]
在 \(10a<s\le T_+\) 上按绝对值积分，至多 \(B(u)\)。若 \(T_+\ge L\)，已无余段。否则在 \(s>T_+\) 上
\[
      |v_n|\le2a/s\le\theta/8,\qquad
      v_e\ge1-2a^2/s^2,\qquad d_e=\sqrt{1-\theta^2}\le1-\theta^2/2 .
\]
用 \(|d_n|\le\theta,\ P_0\le\theta/16\) 得
\[
          \phi'\ge\theta^2(1/2-1/128-9/128)\ge\theta^2/4 .
\]
这里还需要变差有同阶小量。由 \(v_e'=(1-v_e^2-pv_e v_n)/r\) 得
\[
 \begin{split}
    \operatorname{Var}v_e
        &\le 2a^2/T_+^2+2a P_0/T_+,\\
    \operatorname{Var}((v_n-d_n)p)
        &\le 6a P_0/T_++(9\theta/8)2P_0 .
 \end{split}
\]
因 \(a/T_+,P_0\le\theta/16\)，相加小于 \(\theta^2\)。在 (3) 中取 \(c=\theta^2/4,\ V=\theta^2\)，得余段至多 \(32N/(T_+\theta^2)\le32\)。这包括垂直入射 \(\theta=1\)，也允许 \(\theta\) 随形状趋零。

合并各段、取 \(u\) 平均再对 \(y\) 积分，得
\[
        (1-2\epsilon)\beta L
              \le S[D_\epsilon+\langle A+B\rangle].
\]
凸填充体稿 §2 的容量上界只用 \(N\sigma\le1\) 及支撑在半径 \(a\)、长 \(L\) 的柱内。此处 \(N\sigma\) 表示牛顿势。沿延长轴积分仍给 \(2C\operatorname{arsinh}(\epsilon M)\le (1+2\epsilon)L\)，证明 (1)。

## 4　覆盖率和方向约束

设 \(M\to\infty\)，每个形状允许自选直径。先固定 \(\epsilon\)。若
\[
    \liminf\beta\ge\beta_0>0,\qquad
    \limsup\frac{\langle\log_+(N/a)\rangle}{\log M}\le\gamma<\infty ,
\]
则不限制方向也有
\[
        \liminf S/C\ge
        \frac{2(1-2\epsilon)\beta_0}
             {(1+2\epsilon)(1+\min(1,\gamma))}.
\]
特别地右侧大于一便得严格的渐近比例间隔。若另有 \(\theta\) 一致离开零，则 \(\langle B\rangle\le O_\epsilon(1)+\langle\log_+(N/a)\rangle\)，常数还依赖角度下界。在 \(\gamma=0\) 时此方向上的 \(S/C\) 必趋于无穷。

若 \(H\) 凸，取 \(\beta=N=1\)，再设 \(a\) 有正下界。对真同测对，非空差室的 Dirichlet 模及横向区间 Poincaré 不等式即给 \(2a\ge\pi\)。若 \(\limsup S/C\le B_*<\infty\)，则
\[
    \boxed{\qquad
         \liminf\frac{\log(1/\theta)}{\log M}\ \ge\ \frac{1}{B_*}.
          \qquad}                                               \tag{4}
\]
轴向 \(\theta=0\) 的该商按 \(+\infty\) 计。事实上 \(A=O(1)\)，\(B\le \log(16K_\epsilon)+2\log(1/\theta)+O(1)\)。代 (1)，对固定 \(\epsilon\) 先取极限，再令 \(\epsilon\downarrow0\)，即得 (4)。特别是 \(S/C\to2\) 时必须有 \(\theta\le M^{-1/2+o(1)}\)。若还满足 \(a\ge M^\xi,\ \xi>0\)，则此时甚至有
\[
             \liminf\frac{\log(1/\theta)}{\log M}
                              \ge\min\{1,(1+\xi)/2\}.
\]
因为沿该商趋于有限值 \(t\) 的子列，\(B/\log M\) 上极限至多 \(\min\{1,\max(t,2t-\xi)\}\)，而 (1) 对每个固定 \(\epsilon\) 及随后 \(\epsilon\downarrow0\) 迫此上界至少为一。

这些是对填充体及真实复迹位置的条件，没有证明任意非凸真对的覆盖率或切片复杂度自动达标。本文为项目内纸笔推导，未做完整 PDE 形式化或外部同行评审。
