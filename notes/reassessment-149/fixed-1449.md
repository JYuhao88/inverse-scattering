# 第 1449 轮　固定异对迫使真实等值闭线的复通量反向覆盖一个圆盘

[值面张量](tensor-1145.md) · [整外域远端](exterior-1146.md) · [投影面积](../audit-20261212/round-115.md) · [逐直线](lines-901.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　只用指定入射的断言

固定任一原题件 I 的真总场 U。令
\[
 X=\mathbb R^3\setminus\bar I,\quad
 f=e^{-ikd\cdot x}U=a+ib,\qquad J(s,t)=(-t,s).
\]
复数与实二列对应。只在 X 上取值，故 f 在无穷端趋于 1。若有一件同测对手有开球突出于 \(\bar I\)，下列结论必成立。任意真实异对总可选取这样的次序。

对 \(f:X\to\mathbb C\) 的非零、非一正则值 z，取其逆像的若干**整条**连通分量，记并集为 \(\Gamma\)，以 \(N=\nabla a\times\nabla b\) 定向。它们是有限条光滑闭线。记
\[
 S_\Gamma=\int_\Gamma\frac{Df\,Df^{\mathsf T}}{|N|}\,ds,\qquad
 W_\Gamma=\frac12\oint_\Gamma(d\times x)\cdot dx,\qquad
 T_\Gamma=S_\Gamma+2k W_\Gamma\,\mathrm{Id}.
\]
对 X 内以 \(\Gamma\) 为定向边界的紧光滑曲面 L，取复通量
\[
       P(z,\Gamma,L)=\int_L \big[\partial_n f+
                           2ik(f-z)d\cdot n\big]dS .                 \tag{1}
\]
允许 L 有多个分量。若换跨面，通量只会改变真实前向幅度 \(4\pi A(d)\) 的整数倍，见末节。

**定理。** 存在 \(b_*>0\)，对平面上几乎每个 \(|p|<b_*\)，都可在这件 I 的真实场中找到 z、\(\Gamma\)、L 使
\[
      P(z,\Gamma,L)=p,\qquad
      \lambda_{\min}(S_\Gamma)<-2kW_\Gamma<\lambda_{\max}(S_\Gamma). \tag{2}
\]
所有见证可取在同一个有界差室中。事实上在所选正则值附近可平滑延续这批曲线和跨面，式 (1) 对 z 的实微分行列式正是 \(\det T_\Gamma<0\)。故由此类负行列式分支给出的通量像在该盘内含一个开稠密满测集。盘心固定为零，不必假定压力相位有宽度。

这里使用 [1145 第二节](tensor-1145.md) 已有的无散张量。该稿第六节另加正射线后考察凸势的梯度像。本稿保留有向投影形成的**不定号**张量，证明它有紧支势，利用该势的极值和梯度映射的度。关键是负行列式的质量能全部回到真正正则值，正行列式则允许在零点或临界值集中。[1146](exterior-1146.md) 指出就连单件的远端闭线也会给出大负投影面积，不能以面积本身识别有界室。这里要求一个二维通量盘的反向覆盖。

## 二　固定差室与推前

G 为两件闭包之外的无界分量，取 \(\Omega=X\setminus\bar G\)，允许不连通。其有界且非空，边界在 \(\partial I\) 或 \(X\cap\partial G\) 上。后一类点在另一件壁上，由 Rellich 和唯一延拓只在 G 内等场即知 U 在整个 \(\partial\Omega\) 上零迹。还有真公开零壁开片位于 X 内。确实从突出球内取 X 中道路至远处，在第一次进入 G 的极限处，附近只有另一件的光滑壁，外半盒连通且遇到 G，故全是 G。该开片上有法导非零点，否则边界 Cauchy 唯一性与真实无穷端矛盾。下面也可只取紧邻此片的一份连通分量为 \(\Omega\)，其余不取。以下采用此选择。

把 \(f|_\Omega\) 向外补零用于室积分，所得紧支 Lipschitz 函数仍记 f。原场在有限范围的流体至壁一阶有界且边界零值，逐线段即可核对。其限制属于 \(H^1_0(\Omega)\)，将实虚部正负分别作小值截断即可。不要求差室边界有正则交线。

真实 f 在 X 上几乎处处实秩二。简证如下。以 \(r=|x|,\ \omega=x/r,\ v=1-d\cdot\omega\) 写
\[
 f-1=r^{-1}e^{ikrv}(A(\omega)+O(1/r)).
\]
括号在逆半径及角上光滑至逆半径零，由紧壁出射势展开即可。前向光学定理给 \(4\pi\Im A(d)=k\int|A|^2>0\)，严格性由 Rellich 和真件壁值。若秩处处小于二，在 d 的小角帽上 \(|f-1|\) 与其辐角微分的外积为零。取径向与一个角向分量，乘 r 趋向无穷，得 \(-k\,d_{S^2}(|A|v)=0\)，在帽心取零而邻点为正，矛盾。实解析性和 X 连通给所述满测性。

在值平面取 \(S=f_*(Df Df^{\mathsf T}dx),\ m=f_*(\partial_d f\,dx)\)，物理积分限于 \(\Omega\)。再取 \(W=f_*(((d\times x)/2)\cdot N\,dx)\)。三者紧支且有 \(L^1\) 密度，因满秩处用局部坐标换元即可。在非零正则值上，前两种几何量 S、W 的密度正是第一节对室内全部逆像的公式。它们在这种值的邻域光滑，由紧纤维上的局部平凡化或分片积分。

记平面变量为 \((s,t)\)。有
\[
  \nabla W=Jm,\qquad \operatorname{Div} S=-2kJm,\qquad
  \operatorname{Div} T=0,\quad T=S+2kW\,\mathrm{Id}.                  \tag{3}
\]
第一式把测试函数 \(h(f)-h(0)\) 与 \(\nabla b\) 或 \(\nabla a\) 作叉乘梯度分部，利用 \(\operatorname{curl}(d\times x/2)=d\)，得到
\(\int h_s W=\int h(f)\partial_d b,\ \int h_t W=-\int h(f)\partial_d a\)。
第二式以 \(V(f)-V(0)\) 测 \(\Delta f=-2kJ\partial_d f\)，常向量与 \(\partial_d f\) 的配对为零。这也说明 \(W\in W^{1,1}(\mathbb R^2)\)。

## 三　紧支势不恒零

由对称和无散，平面上有紧支势 H 满足
\[
                    D^2 H=J^{\mathsf T}T J .                       \tag{4}
\]
具体以非负单位质量紧支光滑核磨光，以下角标 \(\epsilon\) 表示尺度 \(\epsilon\) 卷积。对磨光后矩阵先按行积分无旋场，再由对称性积分一次，减去支撑大圆外同一仿射函数。各势 \(H_\epsilon\) 支撑在同一闭圆盘 \(\bar B_R\)。因 Hessian 在 \(L^1\) 收敛，沿坐标积分得各势在 \(W^{2,1}\) 收敛。更由
\(\|h\|_\infty\le\|h_{st}\|_1\) 对光滑紧支 h 成立，收敛一致。H 在正则值邻域光滑，记 \(B=\nabla H\)。

取前述公开零壁上一小片，法导绝对值有正下界。室侧厚度 \(c r\) 的管中 \(|f|<r\)，梯度有正下界。因此 \(\int_{|z|<r}\operatorname{tr}S\ge c' r\)。但 \(W\in L^2\)，由二维紧支一阶 Sobolev 不等式即得，也可对光滑近似分别沿两轴积分控制平方。因此 \(\int_{|z|<r}|W|=o(r)\)，不可能 \(T=0\)。故 \(M=\|H\|_\infty>0\)。

## 四　负行列式不会在极限中丢失

写 \(S_{11},S_{22}\) 分别为 a、b 的能量推前。前者在 s 轴上的边缘密度、后者在 t 轴上的边缘密度均有一致上界 C。确实对非负光滑 \(\psi\)，以 \(\int_0^a\psi(\sigma)d\sigma\) 测 a 方程，即有
\[
           \int_\Omega\psi(a)|\nabla a|^2\le
                       2k\|\partial_d b\|_1\int_{\mathbb R}\psi .
\]
另一个同理。磨光后同样有效。对任何紧支 \(h\in W^{1,1}\)，两项分别沿 t 与 s 方向用一维积分，得
\[
       \int |h|\operatorname{tr} S_\epsilon
          \le C(\|\partial_t h\|_1+\|\partial_s h\|_1).              \tag{5}
\]
不磨光也成立。由此
\[
               |W_\epsilon|\operatorname{tr}S_\epsilon
                    \longrightarrow |W|\operatorname{tr} S
                          \quad\text{于 }L^1 .
\]
先把两处 W 换为同一个紧支光滑近似，误差由 (5) 和 \(W_\epsilon\to W\) 于 \(W^{1,1}\) 控制，固定近似时用 S 的一范数收敛。

令负部为非负数。因 \(S_\epsilon\ge0\)，
\[
    (\det T_\epsilon)_-\le 2k |W_\epsilon|\operatorname{tr}S_\epsilon .
\]
故左边一致可积，且几乎处处收敛，从而也在一范数收敛。这个符号是关键。\((\det T_\epsilon)_+\) 并未要求一致可积。

## 五　圆盘的反向覆盖

取 \(b_*=M/(4R)\)。每个 \(|y|<b_*\) 及充分小 \(\epsilon\)，\(H_\epsilon(z)-y\cdot z\) 在闭盘 \(\bar B_R\) 上的最大值或最小值必在内部取得。确实取 \(|H|=M\) 点，\(\|H_\epsilon-H\|_\infty<M/4\)，该点的绝对值大于 \(M/2\)，边界小于 \(M/4\)。因此对 \(B_\epsilon=\nabla H_\epsilon\) 的正则值 y，至少一份原像的实 Jacobian 行列式为正，由极值处 Hessian 非奇异得到。非零正则值上的定向总数为零，因为该梯度在远圆上恒零。故还有负行列式原像。

对任意非负连续紧支测试函数 h，面积公式和 Sard 定理于是给
\[
 \int h(B_\epsilon)(\det T_\epsilon)_-\,dz
               \ge \int_{|y|<b_*} h(y)\,dy .
\]
由第四节及 \(B_\epsilon\to B\) 几乎处处（或取子列），得
\[
 \boxed{\displaystyle
 \int h(B)(\det T)_-\,dz\ \ge\ \int_{|y|<b_*}h(y)\,dy .}            \tag{6}
\]
可从左边删去 0、1 和**整份 X 上**的临界值，因它们构成零测集。剩余部分取 \(\det T<0\) 的开集，B 为局部微分同胚。用可数个单射小片覆盖，依次减去此前各片得到不交可测划分后换元，(6) 即说几乎每个盘内 y 至少有一份这种原像。值 z 附近，室内的全部纤维是全域纤维的整分量，因为 z 非零且室壁值为零。每个负行列式点都有 \(W<0\)，且满足 (2) 的严格谱夹逼。

## 六　梯度就是跨面的真实通量

固定上述任一正则值 z。取值面单位向量 e，沿直线段 \(\gamma(u)=z+u e,\ -D\le u\le0\)，D 足够大使起点在一切支撑外。要求线段避开 0、1。对几乎所有 e，负射线的室内原像为光滑紧面 L，端边为 \(\Gamma\)。确实离开 z 后对 \((f-z)/|f-z|\) 应用 Sard 定理，近 z 则为浸没。紧性用线段与零的正距离。先把 L 定向为法向与 \(Df^{\mathsf T}Je\) 同向，诱导的端边方向为 \(-N\)。

以 u 在 L 上作余面积分解。沿线段几乎处处为正则值，由平面零测及极坐标得到。在 L 上 \(Df\) 降秩处也可略去，因为室内降秩集体积零，对同一角映射用余面积公式即知几乎每张所取 L 上它面积为零。用
\( |\nabla_L u|=|N|/|Df^{\mathsf T}Je|\)，该法向下 (1) 得
\[
 \begin{aligned}
 \int_{-D}^0 \left[S(\gamma)Je+
           2kJ(\gamma-z)\,m(\gamma)\cdot Je\right]du
 &=\int_{-D}^0\left[S(\gamma)Je-
           2kJ(\gamma-z)\frac d{du}W(\gamma)\right]du\\
 &=\int_{-D}^0 T(\gamma)Je\,du=J B(z).
 \end{aligned}
\]
沿几乎每条所取射线，W 与 B 的一阶 Sobolev 导数可作普通分部积分。远离 z 用极坐标，近 z 均光滑。端点项因起点在支撑外、终点 \(\gamma-z=0\) 消失。反向 L 即给所需 \(P=-JB(z)\)。固定 e 在 z 的小邻域同步移动线段，紧性与横截性使跨面光滑移动（在紧管内由隐函数定理，管外以正距排除新点）。同一等式对附近值成立，可先取任意附近值并以其几乎处处合格方向逼近 e，再用曲面连续性。因此此支的 \(D_zP=-J D^2H\)，行列式为 \(\det T\)。由 (6) 及圆盘的旋转不变性得定理。

对任意两份同边界跨面，向量场 \(\nabla f+2ik(f-z)d\) 在 X 无散。两跨面之差是闭链，其绕数在连通实体 \(\bar I\) 上为同一整数。按该绕数使用散度定理，通量差为该整数乘
\[
      \int_{\partial I} e^{-ik d\cdot x}\partial_{\nu_I}U\,dS
                     =-4\pi A(d).
\]
常向量项穿闭壁的积分为零。也可把向量场平滑延入实体，对延拓的散度按闭链绕数积分，散度仅在实体内。这解释了为什么仅指定等值线而不指定跨面时应保留离散周期。

**限制。** 覆盖的自变量是复通量，不能改成任意指定场值附近都有负行列式，更没有证明任何单件的全域逆像不可能给出此盘。度数证明需要有界零迹室；它没有把一张非闭合实零芽直接用作室。若仅保留室内方程，许多 Dirichlet 模也有同样的度数机制。要走到原题，还须用真实外部辐射条件排除所有这样的紧支子族，或独立构造其两端完整 Cauchy 数据。没有假定任何复零支到达无穷、解析延过不可达点，亦未把同测对放在变形族中。
