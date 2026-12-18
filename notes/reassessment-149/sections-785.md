# 第 785 轮　任意同测对的远平面面积上界

[整平面出射迹](planes-784.md) · [截面零流](volume-646.md) · [角权体积](tail-648.md) · [任意形状的远球界](scale-642.md) · [780 审计](strategy-780.md)

## 一　只用一个球的读数

取任意合法光滑声软体 \(I,O\) 及指定 \(k>0,d\in S^2\)，同一纯束的全方向复远场相同。令 \(G\) 为无界公共外域，\(H=\mathbb R^3\setminus G\) 包括全部隐藏口袋。取坐标使 \(\bar I\subset B_R,\ kR\ge1\)，除尽平移产生的入射常相位，写 \(u_I=p+V,\ p=e^{ikd\cdot x}\)，\(M=\int_{\partial B_R}|V|^2\)。

对任意单位向量 \(e\) 及 \(|t|\ge8R\)，记 \(A\) 为 \(H\) 在 \(e\cdot x=t\) 上的二维面积，\(m=d\cdot e\)。则
\[
                 \boxed{\quad |m|^4 A\le121 M .\quad}                 \tag{1}
\]
无星形、嵌套、光滑交缝、统一内球、局部曲率、非俘获或另一件直径假设。球上读的是同一频率同一方向的真实场。倾斜截面只改变积分方向。对 \(m=0\) 不提供直接面积估计。

## 二　相位消元用到完整复零迹

翻转 \(e,t\) 可令 \(t>0\)。用 [646 §二](volume-646.md) 的补零室模 \(w\)。其在 \(\operatorname{int}H\setminus\bar I\) 等于 \(p+V\)，在其余处为零。只在 \(G\) 先使用两总场相等。在公开外边界由连续性得零迹。截面上
\[
                 \int_{H\cap\Pi}\Im(\bar u_I\,\partial_e u_I)=0 .    \tag{2}
\]
证明可先以 \(\chi(e\cdot x)w\) 测弱方程取虚部，得几乎处处截面净流为零。远平面带上通量密度补零连续，因为碰到边界时 \(u_I=0\)，梯度在远离内件的紧集上有界。故逐面成立。即便边界和切面有正面积交集，其贡献也为零。

写 \(r=|x|,\ n=x/r,\ \mu=t/r,\ B=e^{-ikr}V\)，下标 \(T\) 为投影到此固定平面。设 \(\phi=r-d\cdot x\)。关键是逐点恒等式
\[
 m^2=\mu^2+(n_T+d_T)\cdot\nabla_\Pi\phi .
\]
令 \(f=\Im(\bar p V)\) 在截面 \(H\cap\Pi\) 上取值并在补集置零。它在相对边界为零，因为 \(V=-p\)；因此是紧支 Lipschitz 函数，沿任一线段在过界点截开即可估计。切面边界可能有正面积，其上两个光滑侧的切向导数几乎处处都为零，故可直接积分下面的式子。用
\[
       \nabla_\Pi\Im(\bar p V)
       = k\nabla_\Pi\phi\,\Re(\bar p V)
           +\Im(e^{ik\phi}\nabla_\Pi B)
\]
及 \(\operatorname{div}_\Pi(n_T+d_T)=(1+\mu^2)/r\)，得到（以下积分均在 \(H\cap\Pi\)）
\[
 m^2\int\Re(\bar p V)
  =\int\mu^2\Re(\bar p V)
    -\frac1k\int\frac{1+\mu^2}{r} f
    -\frac1k\int(n_T+d_T)\cdot\Im(e^{ik\phi}\nabla_\Pi B).            \tag{3}
\]
由 784 (1) 和 Cauchy，三项绝对值之和至多
\[
           \sqrt{3AM}\left(1+\frac{2}{kt}+2\right)
                    \le6\sqrt{AM}.                                   \tag{4}
\]
前两项使用 \(\mu\) 权以及 \(1/r=\mu/t\)，末项用倒权。这里未除以切向相位梯度，不需排除驻相点。直接估 \(\int|V|\) 会在远端失去这一步。

## 三　净流给面积

将 (2) 展开得
\[
     0=mA+m\int\Re(\bar p V)
              +\frac1k\Im\int(\bar p+\bar V)\partial_e V .
\]
末项绝对值至多 \(\sqrt{12AM}+6M\)，因为 \(\bar V\partial_e V\) 正好可在两种相反权重间配对。故乘 \(|m|^3\) 并用 (4)，令 \(x=m^2\sqrt A,\ y=\sqrt M\)，
\[
                  x^2\le(6+\sqrt{12})xy+6y^2\le10xy+6y^2.
\]
若 \(x>11y\) 立即矛盾。证得 (1)。

## 四　不要求滚动的任意内球与局部体积

若 \(H\) 含某个半径 \(h\) 的球，球心任意，取 \(e=d\)。通过球心的垂直截面若未达到阈值，就把它移至较近的 \(t=\pm8R\)；位移至多 \(8R\)。于是
\[
                    h^2\le64R^2+121M/\pi .                           \tag{5}
\]
不要求球内切于壁，不要求其他点也有这样的球。另对任意测试球 \(B_\ell(z)\)，取三个正交方向均与 \(d\) 点乘 \(1/\sqrt3\)。在三组中央平带的交立方体外用 (1) 分别乘 \(2\ell\)，立方体内用任一组切片，得
\[
  |H\cap B_\ell(z)|\le (512 R^2+6534M)\ell .                           \tag{6}
\]
对于单组任意远斜平带，可直接用 (1) 乘实际带宽。

特别地取 \(a=\operatorname{diam}I,\ b=B_I a\)，\(B_I\) 如 642，可允许强俘获。若 \(ka\ge1/2\)，用 \(R=2b\)，642 给 \(M\le12\pi b^2\)。由 (5) 得
\[
                        h\le42 B_I a .
\]
若 \(ka\le1/2\)，[646 §四](volume-646.md) 已给整个 \(H\) 在 \(39b\) 球内，一般形状可取 \(B_I=160\)，故同一界也成立。若 \(I\) 凸，高频用 639 的 \(M_{2a}\le72\pi a^2\)，两频段合用给 \(h\le95a\)。若有 642 的单次试验常数，可直接替换。没有推出 \(B_I\) 在一切变化的俘获形状上有共同上界。

## 五　为何保留这条路线

早期 [112](../audit-20261212/round-112-tilt.md) 的包围球和 [373](slice-373.md)、[376](slicemode-376.md) 的截面试验也限制远伸。646 的全体积含总直径，648 的横向权在两极退化。若全壁都有统一内滚球，646 配合长径方向多球堆放已能推到线性尺度。这里的增量是**按每张远平面、单个球面二范数线性控制、不问截面其余部分能延伸多远**。允许只有一个厚腔、连接它的通道任意细，允许远端靠近入射正反轴。

等式 (3) 依赖纯束和真复相位。637 只有两壁单位模，不能提供这一截面零延拓。该结论仍无法排除近区内的孤立同测或截面满足 (1) 的细长分支。

## 六　再利用一次球面散度，统一改善斜率因子

实际有
\[
                         |m|^2 A\le121M .                             \tag{7}
\]
以下取 \(h=|m|>0\)，把 \(d\) 的平面分量固定，把法向分量取为负，令
\[
 a_-=d_T-he,\qquad \delta=1-n\cdot a_-,\qquad
 X=\frac{h n+\mu a_-}{\delta}.
\]
这是沿平面的实向量场，\(2\delta=|n_T-d_T|^2+(h+\mu)^2\)。直接微分和点乘给
\[
 X\cdot\nabla_\Pi\phi=h-\mu,\quad
 r\,\operatorname{div}_\Pi X=(h+\mu)/\delta,\qquad
 X\cdot n=(h+\mu)/\delta-\mu .
\]
例如散度中分子微分给 \(h(1+\mu^2)-\mu n_T\cdot d_T\)，乘 \(\delta^{-1}\) 求导的部分在统一分母 \(\delta\) 下贡献 \(\mu(2-\delta)\)。由此
\(|X\cdot n|\le2/\mu,\ |X-(X\cdot n)n|=\mu\sqrt{2\delta-\delta^2}/\delta\le2\)。

记 \(\mathcal D=\operatorname{div}_{S^2}L(V)\)，则 \(r\partial_r B=-B-e^{-ikr}\mathcal D\)。以 \(X\) 替换 (3) 的乘子，散度项与径向导数中的 \(-B\) 合并，得到
\[
 h\int\Re(\bar p V)=\int\mu\Re(\bar p V)
   -\int\frac{\mu}{kr}f
   +\int\frac{X\cdot n}{kr}\Im(\bar p\,\mathcal D)
   -\int\frac{1}{kr}\Im(\bar p\,X\cdot\nabla_{S^2} V).
\]
这里 \(\nabla_{S^2}\) 固定半径。由 784 (2) 对三转动一起求和，\(Q-1\ge14/\mu^2\) 是因为 \(t/s\ge4\)。于是
\[
  \int_\Pi\left(\mu|\nabla_{S^2}V|^2+\frac7\mu|\mathcal D|^2\right)
                                  \le180(kR)^2 M .
\]
对最后两项共同用 Cauchy，系数的对偶平方和至多
\(4\mu(1+1/7)/(kt)^2\)。故全部四项的绝对值之和至多
\[
       \left((1+1/8)\sqrt3+\tfrac28\sqrt{180(1+1/7)}\right)\sqrt{AM}.
\]
加上净流中的 \(\sqrt{12AM}\)，总系数小于 10。用 §三的二次式，这次 \(x=h\sqrt A\)，即得 (7)。从而 (6) 中 6534 可降至 2178。这里只是用同一个相位分部处理入射具有非零法向分量的所有切片，不能把 \(h=0\) 时的零左端解释成面积约束。

[DevCloud 回执](../../experiments/devcloud/README.md) 的六项代数覆盖 782 转向合并、784 单源散度的代入、两个相位乘子、面积二次式和一般形状的 42 常数。没有形式化驻相、积分、层势或偏微分方程。独立 AI 复核了原位和反射方向的相位消元。
