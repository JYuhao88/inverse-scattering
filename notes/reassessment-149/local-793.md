# 第 793 轮　任意局部过渡的对数代价

[792 秩三实现](layer-792.md) · [149 §4](literature/operators.md)

## 一　只钉住两端

令 \(\Gamma\) 为固定光滑紧闭面，在一个固定双侧领内以 \(t\) 记向内有符号距离。两份实光滑 Helmholtz 场 \(u_+\)、\(u_-\) 分别给在 \(t\le0\)、\(t\ge0\) 一侧至壁，满足 \(u_+|_\Gamma=0\) 且 \(u_-|_\Gamma\) 不恒为零。固定 \(k>0\)。若有弱解 \(u\) 接合两端，在 \(t\le0,\ t\ge\epsilon\) 分别等于这两份场，在整领内满足
\[
 (-\Delta-k^2+V_\epsilon)u=0,\qquad V_\epsilon\in L^\infty,\qquad
 \operatorname{supp}V_\epsilon\subset\{0\le t\le\epsilon\},
\]
则对所有足够小 \(\epsilon\)
\[
 \boxed{\epsilon^2\|V_\epsilon\|_\infty\ge c|\log\epsilon|^{3/2}.}   \tag{1}
\]
长度用固定单位。对单个上述实相的过渡也允许复势和复中间场。对于原始**复场**，若要先取一个实投影得到这两个端值条件，要求乘法势为实。无须势有切向正则性或振荡尺度下限，不指定过渡场的插值公式。

792 取 \(\Re(\xi_I\widetilde U_I)\) 即可套用。外侧投影在壁上为零，内侧 \(\Re(\xi_I F)\) 由相位选择不恒为零。故同样两端的单束不能用任意 \(O(\epsilon^{-2})\) 实标量势替代，即使不限中间场。也适用于外侧完整零迹、深处保持原来不同测内件场的情形。这比 792 §六对指定场的否定多允许了一整个过渡层的自由度。149 对完全同测的弱化模型没有指定深处场，此处不能预设其迹不为零。

## 二　放大并选点

固定略小的闭领。由局部椭圆正则性 \(u\) 有 \(H^2_{\rm loc}\) 和连续代表。取 \(N=1+\max_{0\le t\le\epsilon}|u|\)。若 \(N\) 大取极大点足点，若 \(N\) 有界取 \(u_-|_\Gamma\) 非零处。将足点沿外法线移 \(2\epsilon\) 为原点，空间尺度除以 \(\epsilon\)，场值除以 \(N\)，记所得函数为 \(v\)。在 \(B_8\) 上
\[
 \Delta v=Wv,\quad \|W\|_\infty\le M:=1+\epsilon^2(k^2+\|V_\epsilon\|_\infty),
 \quad |v|\le C,\quad \|v\|_{C^1(B_1)}\le C\epsilon .
\]
实际可用 \(N>2\) 和 \(N\le2\) 分两类。第一类在径向距离二至三有值至少 \(1/2\)，第二类在距离三有值至少某固定正数。小球 \(B_1\) 完全在外侧。内点 \(H^2\) 估计及三维 \(H^2\hookrightarrow C^0\) 给
\[
 \|v\|_{L^2(1<r<5)}\ge c/M,\qquad
 \|v\|_{H^2(B_7)}\le CM .
\]
第一式在取值点周围的固定小球用内点估计，\(r=|X|\) 为放大坐标。

## 三　带凸权的直接证明

令 \(s=\log r,\ w=e^{s/2}v\)。在 \(\log(1/2)<s<\log 8\)，
\[
 P w=e^{2s}W w,\quad P=\partial_s^2+\Delta_{S^2}-1/4,\quad
 \phi=-s+s^2/16 .
\]
\(\phi\) 严格递减且 \(\phi''>0\)。在 \(ds\,d\omega\) 中，对紧支函数
\[
 e^{\tau\phi}Pe^{-\tau\phi}=A+B,\quad
 A=P+\tau^2(\phi')^2,\qquad B=-2\tau\phi'\partial_s-\tau\phi''.
\]
\(A\) 自伴形式对称，\(B\) 反对称。展开平方的交叉项为交换子二次型，
\[
 [A,B]=-4\tau\phi''\partial_s^2+4\tau^3(\phi')^2\phi''
 \ \ge\ c\tau^3 .
\]
无四阶权导余项，因为权为二次。先对光滑函数再由 \(H^2\) 稠密性，有
\(\|e^{\tau\phi}Pz\|_2\ge c\tau^{3/2}\|e^{\tau\phi}z\|_2\)。
取 \(z=\chi w\)，径向截断在 \(1\le r\le6\) 为一，支于 \(1/2<r<7\)。取 \(\tau=C_0 M^{2/3}\) 吸收乘法项，剩下的截断交换子只用一阶导数。第二节的内外环估计给
\[
 c \frac{\tau^{3/2}}M e^{\tau\phi(\log5)}
 \le C\epsilon e^{\tau\phi(\log(1/2))}
       +C M e^{\tau\phi(\log6)} .
\]
加大固定 \(C_0\) 后，最后一项对所有 \(M\ge1\) 均可吸收，因为
\(\phi(\log5)-\phi(\log6)>0\)。于是
\(\epsilon\ge c e^{-C M^{2/3}}\)，整理得 (1)。

此凸权论证由独立 AI 反查提出，已重算共轭算子、端环和指数。并未声称对数幂最优。下一步取消对内侧整场的指定，从实际完整零迹和任意重数的自由夹层出发。
