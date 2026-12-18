# 第 127 轮　两层负余弦核的相位损失与单方容量 \(61/100\)

[第 126 轮光学相位和角方差](round-126-optical.md) · [第 45 轮径向核](round-forty-five-optical.md) · [第 28 轮壁源](round-twenty-eight-balanced.md)

## 1　结论

设 \(D_1,D_2\) 为三维原题的有界光滑声软实体，内外各自连通。固定 \(k>0\) 及实单位方向 \(d\)。若同一束 \(e^{ikd\cdot x}\) 的全方向复远场相同，则
\[
             D_1\ne D_2\quad\Longrightarrow\quad
           k\min_i\operatorname{cap}(\bar D_i)>\frac{61}{100}.         \tag{1}
\]
容量用 \(1/|x|\) 核。一件通过即可，无直径、星形、嵌套或谱假设。也适用于[第 45 轮](round-forty-five-optical.md)无未消去多支口袋的闭体交集，见 §4。

本轮保留原来估计余弦单层时丢掉的三角损失。若这一损失小，两份独立壁源的相位在某些共同球面上必须接近。由光学定理，这又要求有足够多的壁源点对相距较远，使径向核偏离上界。具体地，式 (7) 说明两个损失之和一致超过 \(0.0121\)。例如径向核的平均值达到 \(1.041\) 时，**仅余弦项的三角损失**就超过 \(0.0061\)。没有对单独的 Kato 正测度假设或证明统一正下界。

## 2　单体输入与相位方差

缩放到 \(k=1\)。任选实体 \(D\)，写 \(p=e^{id\cdot y}\)，\(Y\) 为总场的零延拓，\(q\) 为向外域的法导，
\[
 d\mu=|q|dS/(4\pi),\quad S=\mu(\partial D),\quad s=1/S,\quad
 \nu=\mu/S,\quad \alpha=q/|q|,\quad
 v(\omega)=\int e^{-i\omega\cdot z}\alpha(z)d\nu(z).
\]
球面积取概率测度。第 126 轮 (2) 给
\(x=S\|v\|_2^2=-\Im v(d)\in[0,1]\)。用 \(\mathbb E\) 表示对所列源点按 \(\nu\) 独立抽样。令 \(a_\nu=\int\alpha\,d\nu\)，则
\[
 \begin{split}
 1-|a_\nu|^2
  &=\mathbb E_{z,z'}[1-\Re(\overline{\alpha(z)}\alpha(z'))]\\
  &\ge \mathbb E_{z,z'}\operatorname{sinc}|z-z'|-sx .                 \tag{2}
 \end{split}
\]
确实把第一行被积函数乘以 \(\operatorname{sinc}|z-z'|\le1\) 后，带相位的一项恰为 \(\|v\|_2^2\)。这里是**绝对**法导相位 \(\alpha\)，没有先除以 \(p\)。

保留第 126 轮的同一个径向测度 \(\eta\)。它的 \(0.3,0.5,\ldots,1.9\) 各层球面概率测度分别乘整数权
\((3843,6165,7898,9252,10319,11097,10359,8146,93877)\)，再同除以各权乘 \(\operatorname{sinc}\) 半径的和。半径分布记为 \(\lambda\)，总量 \(a<1.61\)。令
\[
 \begin{split}
  J_0(t)&=\cos(t)/t,\qquad J=|J_0|,\qquad N(t)=1/t,\\
  g(t)&=\int_{r>t}\sin(r-t)/(rt)\,d\lambda(r),\qquad C=N-g+\eta*J,\\
  h(y)&=sp(y)-i\int e^{i\omega\cdot y}v(\omega)d\omega,\qquad
  T=\iint |h(y+w)|^2d\eta(w)d\nu(y).
 \end{split}
\]
以 \(D_{\cos}\) 记非负损失
\[
    D_{\cos}=\iint \big[J*\nu-|J_0*(\alpha\nu)|\big]\!(y+w)\,d\eta(w)d\nu(y).
\]
由 \(Y/S=h-J_0*(\alpha\nu)\) 和[第 126 轮 §5](round-126-optical.md)的 Kato 配对，记 \(E_\nu=\mathbb E_{y,z}N(|y-z|)\)，则
\[
     \frac1{\operatorname{cap}(\bar D)}\le E_\nu
          \le\mathbb E_{y,z} C(|y-z|)-D_{\cos}+\sqrt{a T}.            \tag{3}
\]
因为该轮的三角损失逐点包含这里的一项，舍去了非负的其余项。

## 3　同一观察点上的两份负核

先在任意观察点 \(X\) 固定 \(A>0\)。令
\[
 l_z=\min\{A,(-J_0(|X-z|))_+\},\quad m_X=\mathbb E_z l_z,\quad
                       b_X=\mathbb E_z l_z\alpha(z).
\]
在 \(X=z\) 时可定义 \(l_z=0\)。从余弦单层取出带相同负号的这一部分，其余部分用三角不等式，得
\[
 \begin{split}
 (J*\nu-|J_0*(\alpha\nu)|)(X)
     &\ge m_X-|b_X|\ge\frac{m_X^2-|b_X|^2}{2A}\\
     &\ge \tfrac12\mathbb E_{z,z'}\big[(l_z+l_{z'}-A)
                          (1-\Re(\overline{\alpha(z)}\alpha(z')))\big].
 \end{split}                                                           \tag{4}
\]
最后一步展开平方，用 \(l_zl_{z'}\ge A(l_z+l_{z'}-A)\)。右边可带符号。特意先在同一点作不等式，未将两次观察独立化。

在 \(\eta\) 中只用下表两份子测度。其余质量上的 \(D_{\cos}\) 被积函数非负。

| 半径 \(R\) | 截断 \(A\) | 保留的质量 \(b_R\) |
|---|---|---|
| 1.9 | 0.215 | 0.938 |
| 1.7 | 0.075 | 0.081 |

令 \(L_A(r)=\min\{A,(-J_0(r))_+\}\)，零点取零。对任意固定单位向量 \(e\) 定义
\[
    \delta(t)=\sum_R b_R\left(\int L_A(|R\omega-te|)d\omega-A/2\right).
\]
取 \(X=y+R\omega\)，在 (4) 对 \(\omega\) 和三个独立源点 \(y,z,z'\) 积分。由交换 \(z,z'\)，得到
\[
 \begin{split}
 D_{\cos}
 &\ge\mathbb E_{y,z,z'} \delta(|y-z|)
                        (1-\Re(\overline{\alpha(z)}\alpha(z')))\\
 &\ge \beta(1-|a_\nu|^2)-2\mathbb E_{y,z}(\beta-\delta(|y-z|))_+\\
 &\ge\mathbb E_{y,z}\left[\beta\operatorname{sinc}|y-z|
                      -2(\beta-\delta(|y-z|))_+\right]-\beta sx       \tag{5}
 \end{split}
\]
对任意 \(\beta\ge0\) 成立。第二步只用相位损失在 \([0,2]\) 内，第三步用 (2)。因此同一对真实源的相位方差既进入三角损失又进入光学定理。

取 \(\beta=0.046\)。§5 逐区间验证
\[
       C(t)-\beta\operatorname{sinc}t+2(\beta-\delta(t))_+
                         \le1.0232\qquad(t>0).                      \tag{6}
\]
第 45 轮原有 \(C\le1.047\)。壁源能量有限，独立取两点时对角无质量，故
\[
       \boxed{\quad 1.047-\mathbb E_{y,z}C(|y-z|)+D_{\cos}
                           \ \ge\ 0.0238-0.046sx . \quad}            \tag{7}
\]
这对任意源强都成立。若有不同同测伙伴，第 28 轮 §1 给出 \(S>3.958\)，所以 \(s<0.253\)，右边严格大于 \(0.0121\)。

## 4　与同一光学相位联合

将 (5)–(6) 代入 (3)，只剩
\[
                  E_\nu\le1.0232+\sqrt{aT}+0.046sx .                \tag{8}
\]
最后两项有共同变量 \(x\)，需保留到比较结束。设 \(m=\int\operatorname{sinc}^2 r\,d\lambda(r)<0.6661\)，令 \(u\) 为[第 126 轮 §3](round-126-optical.md)入射向量的 Rayleigh 商，\(\tau=\sqrt{(1+2u)/3}\)。在同测假设下合用该轮 (5)–(6) 和 §6 的 (12)，有
\[
 \begin{split}
    T&\le a s^2 + ms F(u,x),\\
    F(u,x)&=\max\left(0,\min\left\{0.756,\,
       (0.368+0.632\tau-2u)x+2\sqrt{u(\tau-u)(1-x^2)}\right\}\right).
 \end{split}
\]
这里 \(P/m<0.368\)，所以常模分离后可用 \(0.368+0.632\tau\)。非负截断只为便于代入上界。对整个 \((u,x)\in[0,1]^2\) 有
\[
  \sqrt{1.61\big(1.61\cdot0.253^2+0.6661\cdot0.253 F(u,x)\big)}
                              +0.046\cdot0.253 x\le0.616 .          \tag{9}
\]
于是 \(E_\nu\le1.6392<100/61\)，恢复单位得 (1)。

在第 45 轮已拼接到单支的情形，仍用共同远幅取得光学定理，在 (3) 略去非负的自身迹项即可。故该轮口袋集 \(P=\varnothing\) 时，所有闭实体的交集容量也必须严格大于 \(61/(100k)\)。若仍有不同支的口袋，模长之和未必等于和的模长，(3) 不能直接沿用。本稿没有在这一情形声称新界。

## 5　区间核验

[整数核验脚本](../../experiments/optical_loss.py) · [DevCloud 运行日志](../../experiments/devcloud/20261215T212816Z-0bfe5079/run.log) · [五脚本 SHA256](../../experiments/devcloud/20261215T212816Z-0bfe5079/source-sha256)

* 程序导入[第 45 轮脚本](../../experiments/optical_capacity.py)，重验其核常数、正弦及 \(|\cos|\) 原函数的有理界。对 \(0<t\le4\)，网格宽度 \(1/N=10^{-4}\)。在节点使用该轮 §5 的 \(tC(t)\) 公式。每一开格内部二阶导的绝对值至多 10，故第 \(n\ge1\) 格的 \(C\) 上界可用两端上界的最大值加 \(5/(Nn)\)。事实上 \(tC\) 的线性插值误差至多 \(5/N^2\)，而除以 \(t\) 后两个端点系数仍是凸权。近零直接用 \(1.047\)。
* 对 \(t>0\)，球面均值等于
\[
     \int L_A(|R\omega-te|)\,d\omega
                 =\frac1{2Rt}\int_{|R-t|}^{R+t} r L_A(r)\,dr .
\]
  在所需的 \(0\le r\le5.9\) 上，被积函数只在 \([\pi/2,3\pi/2]\) 非零。该段为凹函数 \(\min(Ar,-\cos r)\)，故可用节点下界的折线作下界。节点从 \(1.5710\) 到 \(4.7120\)，余处节点置零，两端过渡段仍在凹区间。余弦取 48 次 Taylor 多项式并按 49 次余项外包。原点 \(t=0\) 直接用 \(L_A(R)\)。\(L_A\) 的 Lipschitz 常数至多 \(4/5\)，因可能变化的部分有 \(r\ge\pi/2\)，导数绝对值至多 \(\sqrt{1+r^2}/r^2\)。故 \(\delta\) 的 Lipschitz 常数小于一，\(\operatorname{sinc}\) 的也至多一，每格可各从左端下调 \(1/N\)。完成 (6) 在 \(t\le4\) 的核验。更远处用 \(C(t)\le(1+a)/t\)、\(|\operatorname{sinc}t|\le1/t\) 及 \(\delta\ge-\sum b_R A/2\) 即够。
* 对 (9)，逐盒取 \(\tau\) 的上界。正对角项取 \(x\) 上端，负项 \(-2ux\) 取两下端，根号内取 \(u\) 上端、\(\tau\) 上端减 \(u\) 下端、\(1-x^2\) 用 \(x\) 下端。将右端减去 \(0.046\cdot0.253x\) 的下界平方后作整数比较。坐标用分母 \(2^{20}\)，平方根上界由整数平方根加一得到。未通过则四等分，实际共 3793 个通过盒，最大深度 11。程序将上一轮的 \(0.756\) 及角矩界作为输入，其独立回执见[第 126 轮 §§4、6](round-126-optical.md)。本轮没有重做角核的二维区间证明或 Lean 全形式化。
