# 第 126 轮　用入射方向控制两个角算子和真实源的相位方差

[第 125 轮角向分散](round-125-optical.md) · [第 45 轮径向 Kato 核和光学恒等式](round-forty-five-optical.md) · [第 28 轮双室及壁源](round-twenty-eight-balanced.md)

**本轮最强界见 §6。** §§1–5 先证 \(3/5\)，并给出任意源强的有向估计。§6 用同测所需的源强及角方差将阈值提高到 \(151/250\)。

## 1　单体定理

对三维原题的两件光滑有界声软实体，内外各自连通，固定 \(k>0\) 和实单位方向 \(d\)，**一束**平面行波的全方向复散射远场相同。则
\[
    D_1\ne D_2\quad\Longrightarrow\quad
      k\min_i\operatorname{cap}(\bar D_i)>\frac35.                   \tag{1}
\]
容量以单位球为一。没有限制尺寸、容器、相对位置、对称或谱。关键是对同一角核保留**入射波本身**的 Rayleigh 商。这个量小时，两种角算子的范数同时受限。这个量大时，混合项中与入射同向的部分符号有利，余下的部分只能用源的相位方差。所用径向权与第 125 轮完全相同。

下文也给出单个物理场的有向估计 (9)，适用于任意壁源强度。特别地，前向远幅的实部和 Kato 不等式丢掉的正测度都保留在判据中。第 45 轮无多支情形的交集推论也可沿用 (1) 的常数，见 §5。

## 2　归一、光学相位及两种角核

以下缩放到 \(k=1\)。只选一个实体 \(D\)，令 \(Y\) 是总场向 \(D\) 内补零，\(p(y)=e^{id\cdot y}\)。外法导 \(q\) 从实体指向外域。令
\[
 d\mu=|q|dS/(4\pi),\quad S=\mu(\partial D),\quad s=S^{-1},\quad
 \nu=\mu/S,\quad\alpha=q/|q|,\quad c=\alpha\bar p.
\]
在 \(\nu\) 零集上可任选单位相位。采用概率球面积 \(d\omega\)，定义
\[
  v(\omega)=\int e^{-i\omega\cdot y}\alpha(y)\,d\nu(y),\quad
  H_v(y)=\int e^{i\omega\cdot y}v(\omega)\,d\omega,\qquad h=sp-i H_v .
\]
远幅为 \(-Sv\)。单层表示 \(Y=p-S(e^{ir}/r)*(\alpha\nu)\)，其中 \(r\) 表示距离。由于 \(Y=0\) 于自身壁源支撑，在那里除以 \(S\)，乘 \(\bar\alpha\) 并按 \(\nu\) 平均得
\[
  s\,\overline{v(d)}
    =\iint \frac{e^{i|y-z|}}{|y-z|}\bar\alpha(y)\alpha(z)\,d\nu(y)d\nu(z).
\]
交换 \(y,z\) 可知余弦核和正弦核的配对分别为实数。正弦核是球面平均的 Gram 核。因此写
\[
       \int c\,d\nu=v(d)=b-ix,\qquad x=S\|v\|_2^2\ge0,\quad
       \int |c-v(d)|^2d\nu=1-b^2-x^2.                               \tag{2}
\]
这一步也可用真实外场的光学定理。实数 \(b\) 等于除以 \(s\) 的余弦核配对。

取[第 125 轮 §1](round-125-optical.md)的同一离散径向测度 \(\eta\)，半径分布 \(d\lambda\)，总量 \(a<1.61\)。写
\[
 W(\omega,\theta)=\int\operatorname{sinc}(r|\omega-\theta|)\,d\lambda(r),
 \quad w(\omega)=W(\omega,d),\quad
 m=\int w\,d\omega,\quad
 d\sigma_0=d\omega,\qquad d\sigma_1=w\,d\omega/m .
\]
该核非负，有球谐特征值 \(\lambda_l^*=\int j_l(r)^2d\lambda(r)\)。令
\(P=\lambda_1^*,\, Q=\lambda_2^*\)，则
\[
 \lambda_0^*=m\in(0.6660,0.6661),\quad
 P\in(0.2445,0.2446),\quad Q\in(0.0376,0.0377).
\]
除常模外特征值至多 \(P\)，且 \(P/m<3/8\)。记
\(\phi_j(\xi)=\int e^{i\omega\cdot\xi}d\sigma_j(\omega)\)。本轮用到的比较是，对所有 \(\xi\in\mathbb R^3\) 和 \(j=0,1\)，
\[
       1-|\phi_j(\xi)|^2\ \ge\
          \frac23\left(1-\Re(e^{-id\cdot\xi}\phi_1(\xi))\right).    \tag{3}
\]
§4 给出解析两端和中间紧区间的算术核验。这个比较不需要牛顿能量上界。

## 3　入射 Rayleigh 商与交叉项

复内积取第一槽共轭。令
\(A_j:L^2(\sigma_j)\to L^2(\nu)\) 为 \(A_j f(y)=\int e^{i\omega\cdot y}f(\omega)d\sigma_j(\omega)\)。\(A_j A_j^*\) 的核是 \(\phi_j(y-z)\)。在 \(L^2(\nu)\) 定义
\[
       L=\bar p A_1 A_1^* p,\qquad u=\langle1,L1\rangle,\qquad
                           t=\sqrt{(1+2u)/3}.
\]
两边的 \(p,\bar p\) 表示乘法。由非负性和核模至多一得 \(0\le u\le1\)。对 (3) 取 \(\xi=y-z\) 并按 \(\nu\otimes\nu\) 平均，右边即 \(2(1-u)/3\)，故
\[
 \|A_j\|^2\le\|A_j A_j^*\|_{\mathrm{HS}}\le t,\qquad
 \|L1-u\|_2^2=\langle1,L^2 1\rangle-u^2\le u(t-u).                  \tag{4}
\]
末步用 \(0\le L\le t\)。这把入射波从整个算子估计中单独取了出来。

令 \(T=\iint |h(y+z)|^2d\eta(z)d\nu(y)\)。先看 \(H_v\) 的平方项。固定 \(y\) 时，该项按 \(\eta\) 积分是 \(W\) 在 \(v_y(\omega)=e^{i\omega\cdot y}v(\omega)\) 上的二次型。分出常模后再平均 \(y\)，由 (4) 可得
\[
 \iint |H_v(y+z)|^2d\eta(z)d\nu(y)
 \le P\|v\|_2^2+(m-P)\|A_0v\|_2^2
 \le msx\,D(t),\qquad D(t)=\frac{3+5t}{8}.                        \tag{5}
\]
混合项为
\[
 \begin{split}
 2s\Im\iint \overline{p(y+z)}H_v(y+z)d\eta(z)d\nu(y)
       &=2ms\Im\langle1,Lc\rangle\\
       &\le 2ms\left[-ux+\sqrt{u(t-u)}\sqrt{1-b^2-x^2}\right].
 \end{split}                                                       \tag{6}
\]
等号用 \(\int e^{i(\omega-d)\cdot z}d\eta(z)=w(\omega)\) 和 \(pc=\alpha\)。不等式将 \(L1\) 与 \(c\) 都减去各自均值，用 (2)、(4)。由于 \(h=sp-iH_v\)，交叉项确为正的两倍虚部，均值贡献为负。

合并两项，因为 \(x\ge0\)，得到
\[
 \begin{split}
 T &\le as^2+ms\left[(D(t)-2u)x+2\sqrt{u(t-u)}\sqrt{1-b^2-x^2}\right]\\
   &\le as^2+ms\sqrt{1-b^2}
              \sqrt{(D(t)-2u)_+^2+4u(t-u)}
    \le as^2+\frac45 ms\sqrt{1-b^2}.                              \tag{7}
 \end{split}
\]
最后一个纯标量界也在 §4 核验。与单独上界两种算子相比，此处用同一个 \(u\) 限制两项，不需要预先把 \(s\) 限制在一段区间内。

## 4　核验 (3) 和 (7)

记 \(\ell=|\xi|>0,\ z=d\cdot\xi/\ell\)。由共轭对称性可取 \(z\in[0,1]\)。记 \(B=1-\Re(e^{-id\cdot\xi}\phi_1(\xi))\)。

* 当 \(\ell\le1/2\)，由 \(1-\cos x\le x^2/2\)，有 \(B\le0.319\ell^2\)。事实上二次型 \(\mathbb E_{\sigma_1}[(\omega-d)\otimes(\omega-d)]/2\) 在轴向和横向的特征值分别为 \(((1+2Q/m)/3+1-2P/m)/2,\ (1-Q/m)/6\)。由[第 125 轮 §2](round-125-optical.md)，\(1-|\phi_0|^2\ge \ell^2/3-2\ell^4/45\)，\(1-|\phi_1|^2\ge0.235\sin^2\ell\)。再用 \(\sin\ell/\ell\ge1-1/24\) 即够。
* 对任意 \(\ell\)，有
\[
  \phi_1(\xi)=j_0(\ell)+3i(P/m) j_1(\ell)z
          -5(Q/m) j_2(\ell)(3z^2-1)/2+E,\qquad
      |E|\le0.013\min(1,\ell^3/6).                                  \tag{8}
\]
  确实 \(w/m\) 在二阶以外（从三阶起）的二范数至多
  \((a-m-3P-5Q)/(\sqrt7\,m)<0.013\)，由 \(\sum(2l+1)\lambda_l^*=a\) 得到。平面波对应尾项的二范数至多一，减去二次 Taylor 多项式后又至多 \(\ell^3/6\)。由正交性及 Cauchy 得 (8)。当 \(\ell\ge7\) 时由递推依次有 \(|j_0|\le1/7,\ |j_1|\le(1+1/7)/7,\ |j_2|\le1/7+3(1+1/7)/49\)。分别计实部和虚部后加回尾项得 \(|\phi_1|\le1/3\)，故两项左边均至少 \(8/9\)，右边至多 \(8/9\)。
* 当 \(1/2\le\ell\le7\)，[核验程序](../../experiments/optical_incident.py)用 128 位 Arb 球算术覆盖 \((\ell,z)\) 的闭矩形。先把长度按半单位切开，每个盒中从径向中点按 \(|j_l'|\le1\) 外推 \(j_0,j_1,j_2\)，该导数界直接由平面波的 Legendre 积分得到。按 (8) 分别包围实部、虚部，验证两条不等式，未通过则四等分。程序在深度 8 内覆盖全域。对 (7) 最后一行的根号平方，在 \(u\in[0,1]\) 上作 4096 等分，逐段上界严格低于 \(16/25\)。其余末步比较均用有理数。

[DevCloud 完整回执](../../experiments/devcloud/20261215T211338Z-ddceae13/run.log) · [运行快照三脚本哈希](../../experiments/devcloud/20261215T211338Z-ddceae13/source-sha256)。本轮程序导入第 125 轮的有理常数校验。\(a,C\) 的上界及 \(W\ge0\) 仍依赖[第 45 轮第一组核的回执](../../experiments/devcloud/20261213T035328Z-05155176/run.log)，未重新求解核优化。球谐恒等式、Kato 步骤及算子配对是纸笔推导。

## 5　保留 Kato 损失，再转回单方容量

写 \(N(r)=1/r,\ J(r)=|\cos r|/r,\ f=|Y|\)，
\[
  g(t)=\int_{r>t}\frac{\sin(r-t)}{rt}\,d\lambda(r),\qquad
  \chi=\frac{(\Delta+1)f}{4\pi}-\mu,\qquad
  E_\nu=\iint N(|y-z|)\,d\nu(y)d\nu(z).
\]
由[第 28 轮的补零 Kato 不等式](round-twenty-eight-balanced.md)，\(\chi\) 为正测度。取
\[
  \mathcal D=\frac1S\int(g*\nu)\,d\chi+
       \iint\left[J*\nu+|h|-f/S\right]\!(y+z)\,d\eta(z)d\nu(y).
\]
两项均非负。第二项由余弦单层表示 \(Y/S=h-(\cos r/r)*(\alpha\nu)\)。第一项保留了模长的体内损失，在 \(Y\ne0\) 的外域中 \(d\chi=|Y||\nabla\arg Y|^2 dx/(4\pi)\)，并可有零集上的额外正测度。因 \(g-N\) 连续、壁源牛顿势连续，\(g*\nu\) 连续紧支。由 \((\Delta+1)g=4\pi(\eta-\delta_0)\) 得
\(g*\chi=\eta*f-f-g*\mu\) 的分布恒等式。与 \(\nu\) 配对可先光滑化 \(\nu\)，右侧连续，左侧换序后 \(g*\nu\) 一致逼近，故无需假定 \(\chi\) 的点势在壁上有迹。

在自身壁上 \(f=0\)，从上述等式精确得到
\[
       E_\nu+\mathcal D
       =\iint(N-g+\eta*J)(y-z)d\nu(y)d\nu(z)
                            +\iint |h(y+z)|d\eta(z)d\nu(y).
\]
第 45 轮给出 \(N-g+\eta*J\le1.047\)。由容量的能量定义、Cauchy 和 (7)，单个物理场满足
\[
 \boxed{\quad
  \frac1{\operatorname{cap}(\bar D)}+\mathcal D
  \le E_\nu+\mathcal D
  \le1.047+\sqrt{a\left(as^2+\tfrac45ms\sqrt{1-b^2}\right)} .
 \quad}                                                            \tag{9}
\]
公式中 \(b=-\Re A(d)/S\)，远幅的空间相位固定为 \(e^{ir}/r\)。若有严格外包同测体 \(O\)，在 \(\partial O\) 可另读出
\(d\chi\ge2|q_O|\,dS/(4\pi)\)，因为该面两侧都是同一 \(Y\)，其非零法导处的模长有两侧斜率跳跃，在法导为零处右边为零。没有假定对所有几何都能给这部分损失统一正下界。

最后，若有不同同测体，[第 28 轮 §1](round-twenty-eight-balanced.md)对任选一件都给 \(S\ge2^{1/3}\pi>3.958\)。故
\[
 \frac1{\operatorname{cap}(\bar D)}
    \le 1.047+\sqrt{1.61\left(\frac{1.61}{3.958^2}
                    +\frac{4\cdot0.6661}{5\cdot3.958}\right)}
    <\frac53 .
\]
恢复长度单位得 (1)。

对第 45 轮的多体拼接，若 \(P=\varnothing\)（该文的口袋记号），全空间 \(f=|Y|\)，故只用 \(f\ge0\) 略去壁项并舍去 \(\mathcal D\) 即可。此时 (2) 的虚部恒等式从共同远幅的光学定理取得，毋须另断言拼接支撑上的 \(Y=0\)。第 45 轮 §§1–3 的其余输入不变，结论为所有闭体交集的容量严格大于 \(3/(5k)\)。有未消去的多支口袋时未作该推广。

## 6　有同测伙伴时再用出射强度和角分布

保留 §§1–5。在有不同同测伙伴的假设下，还可利用 \(s\le 1/3.958\) 得到更强结论
\[
           \boxed{\quad k\min_i\operatorname{cap}(\bar D_i)>
                      \frac{151}{250}=0.604 .\quad}                  \tag{10}
\]
这里仍只需一方的几何量。§5 末段无多支口袋时的交集结论可同步提高到 \(151/(250k)\)。对任意单独物理场仍可用不要求 \(s\) 上界的 (9)。

**对同一个交叉项施加第二个上界。** 记 \(C=\Im\langle1,Lc\rangle\)。由 \(L\) 半正定及 \(pc=\alpha\)，
\[
 C\le \sqrt{u\langle c,Lc\rangle},\qquad
             \langle c,Lc\rangle=\int\frac wm|v|^2d\omega
                         \le\frac am s x .                           \tag{11}
\]
末步仅用 \(w\le a\) 和光学定理。这在 \(x\) 很小时改进 (6)。

只用 (11) 的最后一个界，\(a s/m<0.611\)，\(P/m<0.368\)，故 (5)、(6) 及 (11) 已给
\[
 T\le as^2+ms\left[(0.368+0.632t)x+
       2\min\left\{-ux+\sqrt{u(t-u)(1-x^2)},\sqrt{0.611ux}\right\}\right].
\]
中括号在 \(u,x\in[0,1]\) 上至多 \(0.761\)，下述程序有单独核验。

**对两个平方项同时控制。** 若 \(x=0\)，则 \(v=0\)，只剩 \(T=as^2\)。否则定义
\[
       F=|v|/\|v\|_2,\qquad
        \rho=\left(\int F\,d\omega\right)^2,\qquad z=\min(t,\rho).
\]
在 (5) 中 \(\|A_0v\|_2^2\le \|v\|_1^2\)，故该项还能上界为
\(msx(0.368+0.632z)\)。同时，由 (8) 的球谐尾估计和正交性，
\[
 \|w/m-1\|_2^2\le (3P^2+5Q^2)/m^2+0.013^2<0.65^2,\qquad
                          w/m\le a/m<2.42.
\]
把 \(F=\sqrt\rho+(F-\sqrt\rho)\) 平方后与 \(w/m\) 配对，混合项用零均值和 Cauchy，得
\[
 \begin{split}
   \int (w/m) F^2\,d\omega
    &\le \rho +1.30\sqrt{\rho(1-\rho)}+2.42(1-\rho)\\
    &\le 3.72-2.395\rho \le 3.72-2.395z .
 \end{split}
\]
第二步用 \(\sqrt{\rho(1-\rho)}\le1-3\rho/4\)，即在 \(4/5\) 处取切线。令
\[
        R(z)=\min\{0.611,\ 0.253(3.72-2.395z)\}.
\]
因 \(s<0.253\)，由 (11) 第一式和 (6)，
\[
 \begin{split}
  T &\le as^2+ms\Big[(0.368+0.632z)x+
       2\min\big\{-ux+\sqrt{u(t-u)(1-x^2)},\sqrt{R(z)ux}\big\}\Big]\\
    &\le as^2+0.756\,ms .                                            \tag{12}
 \end{split}
\]
这里两个上界都来自同一组 \(u,x,z\)。若 (7) 的有向上界更好，可再取两者中的较小者。

**纯有理核验。** [独立脚本](../../experiments/optical_strength.py)分别覆盖 \(0\le u,x\le1\) 的方形和另加 \(0\le z\le t=\sqrt{(1+2u)/3}\) 的区域。对端点下标为 \(-,+\) 的盒，取 \(t_+\) 为由 \(u_+\) 得到的上界，若 \(z_->t_+\) 可丢弃该盒。对角项用 \(x_+\) 以及 \(t_+\) 或 \(\min(z_+,t_+)\)。第一个混合上界用
\[
        -u_-x_-+\sqrt{u_+(t_+-u_-)(1-x_-^2)} ,
\]
第二个用 \(\sqrt{0.611 u_+x_+}\) 或 \(\sqrt{R(z_-)u_+x_+}\)。任一上界合格即可，否则所有边二等分。坐标分母为 \(2^{24}\)，值的比较分母取其平方。根号用被开方数按相应尺度向下取整后作整数平方根再加一，上界始终向外。两次覆盖分别在深度 12、17 内完成。末步为
\[
    1.047+\sqrt{1.61\left(\frac{1.61}{3.958^2}
                      +\frac{0.756\cdot0.6661}{3.958}\right)}
                         <\frac{250}{151}.
\]
代入 §5 的容量估计即证 (10)。[远端回执](../../experiments/devcloud/20261215T211808Z-f1eb6bf0/run.log) · [四脚本哈希](../../experiments/devcloud/20261215T211808Z-f1eb6bf0/source-sha256)。该程序以上文已认证的角矩区间为输入，没有重算角核或物理场。
