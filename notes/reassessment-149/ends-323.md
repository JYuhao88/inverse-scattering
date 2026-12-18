# 第 323 轮　凸顶图的二进分片、端点误差和一阶导数

[第 322 轮固定截断](transfer-322.md) · [第 319 轮凸顶图](convex-319.md)

## 1　几何输入与结论

波数一，取凸体 \(H\) 的一条直径 \(0,Le\)。实单位入射方向 \(d\)，\(\beta=d\cdot e\ge0\)，\(\theta=\sqrt{1-\beta^2}\)。取横向最远点 \(z_*e+Rw\)，以 \(e,w,n\) 为正交标架。沿用第 322 轮的 \(+n\) 侧顶图
\[
 X(z,u)=ze+uw+f(z,u)n,\qquad
 T_*=\min(L,\theta^{-2}),\qquad \ell=\log(T_*/R^2).
\]
约定 \(\theta=0\) 时 \(\theta^{-2}=+\infty\)。只要求
\[
             L\ge16,\qquad R\ge \pi/2,\qquad R^2\le L,\qquad \theta R\le1 .
                                                                    \tag{1}
\]
特别适用于 \(R^2/L+\theta^2 R^2=o(1)\)，此时 \(\ell\to\infty\)，不设 \(\ell/\log L\) 的正下界。不假定任何源的总变差、能量或相位性质。§6 将主项取正部后还可去掉 (1) 的后两项。

下节将在真实外壁上选正测度 \(\sigma\)，纵坐标的推前密度介于零和一，在 \([2,L-2]\) 上为一，故 \(\sigma(\partial H)=L+O(1)\)。写
\[
 \begin{aligned}
 K(y)&=\int e^{-id\cdot(X-y)}\frac{e^{i|X-y|}}{|X-y|}\,d\sigma(X),\\
 K_0(y)&=\int e^{-id\cdot(X-y)}
           \frac{e^{i|X-y|}-e^{-|X-y|}}{|X-y|}\,d\sigma(X),\\
 D(t)&=\max(0,\min(t,L-t)),\qquad
 W(t)=1+\log_+\frac{L}{1+D(t)},\qquad t=e\cdot y .
 \end{aligned}
\]
在 \(-1\le t\le L+1,\ |y-te|\le R+1\) 上有一致估计
\[
       \boxed{\quad |K(y)-\ell|+|K_0(y)-\ell|+|\nabla_y K_0(y)|
                       \le C W(t).\quad}                              \tag{2}
\]
覆盖 \(\operatorname{dist}(y,H)\le1\)。导数作用在带 \(e^{id\cdot y}\) 的整个核上。全空间的另一部分满足
\[
 Y(x)=\frac{e^{-|x|}}{4\pi|x|},\qquad
 \boxed{\quad
    \|Y*(e^{-id\cdot X}\sigma)\|_{H^1(\mathbb R^3)}^2
                 \le C\,\frac{L}{R}(1+\log R)\le C' L .
 \quad}                                                               \tag{3}
\]
因 \(K-K_0=4\pi e^{id\cdot y}Y*(e^{-id\cdot X}\sigma)\)，同阶上界也控制 \(K-K_0\) 的全空间 \(H^1\) 范数平方。以下常数只依赖固定的截断函数和数值常数。

## 2　纵向分片与横带

设 \(s_j=2^{-j}L/2\)，从 \(j=0\) 取到 \(J\) 使 \(1\le s_J<2\)。取固定光滑非减函数 \(a\)，在 \((-\infty,1/2]\) 为零，在 \([1,\infty)\) 为一。令
\[
 \eta_j(z)=a(z/s_j)a((L-z)/s_j),\qquad
 \chi_0=\eta_0,\qquad \chi_j=\eta_j-\eta_{j-1}\quad(1\le j\le J).
\]
各项非负，总和为 \(\eta_J\)。在第 \(j\) 片支撑上，
\[
 s_j/2\le D(z)\le2s_j,\qquad
 \|\chi_j'\|_\infty\le C/s_j,\qquad
 \|\chi_j\|_\infty+\operatorname{Var}\chi_j\le C.
\]
取 \(b_j=R s_j/(16 L)\)，\(J_j=[b_j,2b_j]\)，定义
\[
 \int h\,d\sigma
    =\sum_{j=0}^J\frac1{b_j}\int_{J_j}\int_0^L
                 \chi_j(z) h(X(z,u))\,dz\,du .                        \tag{4}
\]
在 \(\chi_j(z)=0\) 处被积函数按零定义，不求图值。这里使用投影面积。由 \(0,Le,z_*e+Rw\) 的投影三角形，对 \(u\in J_j\)，可用的纵区间至少包含 \([s_j/8,L-s_j/8]\)。在 \([s_j/2,L-s_j/2]\) 上，由 \(|f|\le R\) 和沿纵向的凹性，\(p_0=\partial_z f\) 有单调代表，满足
\[
         \|p_0\|_\infty+\operatorname{Var}p_0\le C R/s_j .           \tag{5}
\]
分片最窄处 \(b_j\) 可以趋于零。下文所有横带积分均除以它自己的宽度。

记 \(s=z-t,\ h=X-y-se,\ r=|X-y|\)，则 \(|h|\le 2R+1\le3R\) 且
\[
                   r\ge\sqrt{s^2+(u-y_u)^2},\qquad y_u=w\cdot y .
\]
对任意 \(A,b>0\)、任意长度为 \(b\) 的区间 \(J'\)，有
\[
 \frac1b\int_{J'}\int_{-A}^A
         \frac{ds\,du}{\sqrt{s^2+(u-y_u)^2}}
                   \le C(1+\log_+(A/b)).                              \tag{6}
\]
先积 \(s\) 得 \(2\operatorname{arsinh}(A/|u-y_u|)\)，再对横带积分。用关于 \(y_u\) 居中的区间只会增大积分，缩放后用 \(\int_0^1|\log v|\,dv=1\) 即得。特别地 \(K\) 的积分绝对存在。

## 3　只在与源点同尺度的片上用振荡

先给三个量 \(K,K_0,\nabla K_0\) 的粗界 \(C(1+\log L)\)。对 \(K\) 用 \(1/r\) 控制被积函数，对后两者用 \(C/(1+r)\)。后者因为
\((e^{ir}-e^{-r})/r=1+i+O(r)\) 在 \(r=0\) 有有界径向导数，在 \(r\ge1\) 处函数和导数均为 \(O(1/r)\)。这个径向核在空间原点 Lipschitz，\(\sigma\) 无点质量，故可在积分内逐分量求导，且导数连续。对 \(|s|\ge1\) 用 \(\sum\chi_j\le1\) 和 \(1/|s|\) 积分。在 \(|s|\le1\) 只会遇有界个 \(j\)，因为 \(D\) 是 1-Lipschitz，\(s_j\ge1\) 且在支撑上与 \(D(z)\) 可比。每片用 (6)，其中 \(b_j\ge R/(16L)\)。这就给出粗界。因 \(0\le\ell\le\log L\)，当 \(D=D(t)\le C_0R\) 时已得 (2)，这里 \(C_0\) 是下文取定的大常数，且 \(R\le\sqrt L\)。

现设 \(D>C_0R\)。在 \(|s|>D/2\) 上三种核均直接按绝对值求和，代价至多
\[
          C\int_{D/2<|s|\le L+1}\frac{ds}{|s|}\le C W(t).
\]
这个估计包括所有远处端片的反向部分，不逐片累加分部积分的常数。在 \(|s|\le D/2\) 上，
\[
      D/2\le D(z)\le3D/2,\qquad
      D/4\le s_j\le3D\quad\text{若 }\chi_j(z)\ne0.
\]
故最多遇绝对常数个局部片，且 \(\sum_j\chi_j(z)=1\)。各局部片 \(b_j\asymp RD/L\)，(5) 右边可换成 \(CR/D\)。在 \(|s|\le R\) 用 (6) 给 \(C(1+\log(L/D))\le C W(t)\)。

在余下的 \(R\le|s|\le D/2\) 内，\(e^{-r}/r\) 和带相位的一阶导数直接用 \(Ce^{-|s|}/|s|\) 控制。因此只需处理出射核及其去相位导数。写
\[
  \phi=r-\beta s-(d-\beta e)\cdot h,\qquad v=(X-y)/r .
\]
对 \(K\) 的被积函数及其梯度，分别要估计
\[
      \chi_j(z)\frac{e^{i\phi}}r M,\qquad
          M=1\quad\text{或}\quad M=i(d-v)+v/r .                      \tag{7}
\]
梯度式用了 \(\nabla_y r=-v\)。横带在一片内与 \(z\) 无关。

## 4　局部片上的两侧积分

固定局部片和 \(u\in J_j\)，略去单点 \(u=y_u\)，记 \(\delta=\min(1,|u-y_u|/R)\)。在 \(T\le |s|\le 2T,\ R\le T\le D/2\) 的任一单侧子区间上，和第 \(j\) 片的纵区间、\(|s|\le D/2\) 取交。下文 \(\|\cdot\|_*\) 表示该段的上确界与总变差之和。由 (5) 有
\[
   \|h/|s|\|_*\le CR/T,\qquad
   \|v\|_*\le C,\qquad \|\chi_j M/r\|_*\le C/T .
\]
逐段分部积分所用的界是[第 322 轮 (7)](transfer-322.md)。若 \(|\phi'|\ge m>0\)，本段的积分模至多
\[
          \frac C T\left(\frac1m+\frac{\operatorname{Var}\phi'}{m^2}\right).
                                                                        \tag{8}
\]
这里 \(\phi'=s/r-\beta+E\)，其中 \(E=((h\cdot n)/r-d\cdot n)p_0\)。反向 \(s\le-R\) 时 \(s/r\le-1/\sqrt{10}\)，取 \(C_0\) 足够大，\(|E|\le CR/D\) 保证负导数离零，变差为 \(O(1)\)。每段 \(O(1/T)\)，从 \(T=R\) 开始二进求和为 \(O(1/R)\)。这只对有界个局部片求和，远片已由 §3 处理。

在正段有
\[
 \phi'=1-\beta-F+E,\qquad F=1-s/r,\qquad
 F\ge c\delta^2 R^2/T^2,\quad
 \|F\|_*\le C R^2/T^2,\quad
 \|E\|_*\le C(R/T+\theta)R/D .                                       \tag{9}
\]
这里用 \(F=1-(1+|h/s|^2)^{-1/2}\) 和 \(|h|\ge\delta R\)。\(1-\beta\) 在 \(\theta^2/2\) 和 \(\theta^2\) 之间。

* 取 \(A=\min(D,R^2)\)。在 \(R\le s\le c_1\delta^4 A\) 上，\(T/D\le c_1\delta^4\)，且由 \(\theta R\le1\) 得 \(\theta T/R\le c_1\delta^4\)。因而 \((1-\beta+\|E\|_*)/(R^2/T^2)\le (\theta T/R)^2+C(1+\theta T/R)T/D\)。固定充分小的 \(c_1>0\)，(8) 可取 \(m=c\delta^2 R^2/(2T^2)\)，每段至多 \(C\delta^{-4}T/R^2\)。求和为 \(O(1)\)，空区间不花代价。
* 在 \(C_1\theta^{-2}\le s\le D/2\) 上，从 \(T=C_1\theta^{-2}\) 起切段，\(\theta=0\) 时本段为空。由 \(R/D\le R/T\le \theta/C_1\)，只要 \(C_1\) 固定充分大，(9) 给 \(m=\theta^2/4\)，变差 \(O(\theta^2)\)。每段至多 \(C/(T\theta^2)\)，求和仍为 \(O(1)\)。
* 中间保留主段 \(R^2\le s\le U_*=\min(D/2,T_*)\)，若下限超过上限则为空。因 \(D\le L/2\)，这个局部主段有正长度当且仅当 \(D>2R^2\) 且 \(\theta R<1\)，等号产生的单点不计。除主段及两端已估计部分外，按 \(ds/s\) 的长度至多 \(C(1+|\log\delta|)\)。确实小端到 \(\min(D/2,R^2)\) 只跨至多 \(1/(c_1\delta^4)\) 倍，大端从 \(\theta^{-2}\) 至多跨 \(C_1\) 倍。这个上界在 \(D/2<R^2\) 时同样有效。

按 \(u\) 平均最后一项，因 \(b_j\asymp RD/L\) 有
\[
 \frac1{b_j}\int_{J_j}(1+|\log\delta|)\,du
           \le C(1+\log_+(R/b_j))\le C W(t).                          \tag{10}
\]
这一步保留了窄横带的全部代价。于是即使对 \(|u-y_u|\) 不设任何正下界，主段以外也满足所需估计。

主段上 \(r-s\le C R^2/s,\ |r^{-1}-s^{-1}|\le C R^2/s^3,\ |\phi|\le C(R^2/s+\theta^2s+\theta R)\)。因 \(\theta^2 T_*\le1\) 和 \(\theta R\le e^{-\ell/2}\)，将 (7) 中 \(M=1\) 的核换成 \(\chi_j(z)/s\)，总代价 \(O(1+\theta R\ell)=O(1)\)。对于梯度，
\[
 |d-v|\le C(\theta+R/s),\qquad
 \int_{R^2}^{U_*}\left(\theta+\frac{R+1}{s}\right)\frac{ds}{s}
                      \le C(\theta\ell+1/R)\le C
\]
在主段非空时成立。最后把各片相加，因主段在 \(|s|\le D/2\) 内，主项恰为
\[
          \log_+(U_*/R^2),\qquad
    0\le\ell-\log_+(U_*/R^2)\le\log(2L/D).
\]
连同 (10) 和 §3，得到 (2)。从未在每个二进片上单独以整根轴的长度作主项。

## 5　Yukawa 部分的全空间能量

只需估计
\[
           \iint Y(X-y)\,d\sigma(X)d\sigma(y).                       \tag{11}
\]
确实对 \(\nu=e^{-id\cdot X}\sigma\)，光滑情形由 \((1-\Delta)Y=\delta_0\) 得 \(\|Y*\nu\|_{H^1}^2=\int(Y*\nu)\,d\bar\nu\)。一般情形可将 \(\nu\) 与光滑非负径向紧支概率核卷积，核半径趋零。二重配对中的两次平滑所得核由 \(C/|X-y|\) 控制（牛顿球壳公式），由 (6) 和支撑有界对此固定 \(L\) 可积。故可传极限，弱下半连续性给所需上界。

固定 \(y\) 在测度支撑上，记 \(D=D(t)\)。若 \(D\le4\)，§3 的粗界给 \(C(1+\log L)\) 的绝对核积分，在 (11) 中只占有界长度。若 \(D>4\)，\(|s|>D/2\) 用 \(Ce^{-D/2}\) 控制积分。在 \(|s|\le D/2\) 只有有界个局部片，\(b_j\asymp RD/L\)。若 \(b_j\le1\)，对 \(|s|\le1\) 用 (6)，其余用指数尾。若 \(b_j>1\)，直接将平面核 \(e^{-\sqrt{s^2+(u-y_u)^2}}/\sqrt{s^2+(u-y_u)^2}\) 在全平面积分再除以 \(b_j\)。因此总贡献至多
\[
       C\left[e^{-D/2}+M(RD/L)\right],\qquad
       M(v)=
       \begin{cases}
          1+\log(1/v),&0<v\le1,\\
          1/v,&v>1 .
       \end{cases}
\]
用 \(d\sigma(y)\) 的纵向密度至多一，对 \(D\) 作积分。代换 \(v=RD/L\) 给出 (11) 至多
\[
         C\left(1+\log L+\frac L R(1+\log R)\right)
                       \le C'\frac L R(1+\log R)
\]
因为 \(R\le\sqrt L\)。这证明 (3)。

## 6　任意偏角和横径的正部版本

只保留 \(L\ge16,\ R\ge\pi/2\)。由直径知 \(R\le L\)。在 (2) 的两处 \(\ell\) 都换成 \(\ell_+=\max(0,\ell)\) 后，该式与 (3) 仍成立，包括 \(R^2>L\) 或 \(\theta R>1\)。对 (3)，只须注意末步 \(1+\log L\le (L/R)(1+\log R)\)，由 \((1+\log r)/r\) 在 \(r\ge1\) 上非增给出。对 (2) 分述改动。

* \(D=D(t)\le4\) 时用粗界即可。若 \(4<D\le C_0 R\)，先和 §3 一样对 \(|s|>D/2\) 直接求和。余下有界个局部片用 (6) 取 \(A=D/2\)，得 \(C(1+\log_+(L/R))\le C' W(t)\)，且 \(\ell_+\le\log(L/R)\)。
* \(D>C_0 R\) 时只需看 §4 的正段。取 \(A=\min(D,R^2,R/\theta)\)，大端从 \(C_1 B\) 开始，\(B=\max(\theta^{-2},R/\theta)\)。小端估计所需 \(\theta T/R,T/D\le c_1\delta^4\) 与 \(A\le R^2\) 仍成立，大端所需 \(R/T\le\theta/C_1\) 与 \(B\theta^2\ge1\) 在 \(\theta>0\) 时也成立。若 \(\theta R>1\)，则 \(A=\min(D,B)\)，故余段按 \(ds/s\) 至多 \(C(1+|\log\delta|)\)，\(\ell_+=0\)，不需主段。若 \(\theta R\le1\) 但 \(R^2>L\)，则 \(A=D\)，同样成立。两种情况都用 (10) 完成横带平均。

综上，正段实际保留的对数长度与全轴主项之差在 \(D>C_0R\) 时统一满足
\[
 0\le \ell_+ - \log_+\!\frac{\min(D/2,T_*)}{R^2}
           \le \log(2L/D)\le C W(t),
\]
因为正部映射是 1-Lipschitz。\(D\le C_0R\) 时全轴主项本身已由 \(CW(t)\) 控制。\(C_0,c_1,C_1\) 依次按绝对常数和所选截断固定，所有结论在 \(\theta R=1,\ R^2=L\) 两侧均一致。

本稿只给核和相应测度的估计。若把 (2) 的值误差与一般带符号法导直接配对，仍须另外控制靠近轴段两端的贡献。未由这些估计单独推出真实同测排除。
