# 第 1341 轮　全频同测排除的间距与逐矩流的限度

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [逐矩散度](transfer-1341.md) · [上一轮斜率判据](slope-1340.md)

## 一　更近的两张实际壁

在 [1340 径向稿](slope-1340.md) 的记号下，取三维光滑严格星形正半径图 \(a<b\)，实单位方向 d，写
\[
 u=d\cdot n,\quad d_T=d-un,\quad L_f=\nabla_{S^2}\log f,\quad
 \gamma_f=(1+|L_f|^2)^{-1/2},\quad \sigma_f=\gamma_f|L_f|.
\]
取 \(R\ge\max a\)，外壁上置
\[
     t=b^2/R^2,\quad Q=2(t-1),\quad
     M=\frac{2|L_b|^2}{Q-1+\sqrt{(Q-1)^2-4Q|L_b|^2}},
\]
若 \(Q=1,\ L_b=0\) 取 \(M=0\)。若存在 \(0\le c\le1\)，使得处处有
\[
 \begin{split}
        &(1-u)|L_a|^2\le c^2(1+u),\qquad
                        d_T\cdot L_b\le(1-u)|L_b|^2,\\
        & Q\ge(1+\sigma_b)/(1-\sigma_b),\qquad
                        t\gamma_b^2(1-M)\ge1+c,
 \end{split}                                                       \tag{1}
\]
则所有正波数下两件沿 d 的完整复远幅均不同。第一条仍允许内壁斜率平方积分无界。第三条在外法向为径向时只需 \(b/R\ge\sqrt{3/2}\)。第四条是另一个压力系数条件，不能忽略。

取[逐矩式 (3)](transfer-1341.md) 中 \(m=1\)。对壳内全部点写 \(t=r^2/R^2\)，\(Q=2(t-1)_+\)，取
\[
                 \mathcal J=\sum_{j\ge0}tQ^j K_j .
\]
当 \(t>1\)，负散度中 \(|a_j|^2\) 的系数除以 \(2/r\) 是
\[
    (j+1)w_j-tw'_j+jw_{j-1}+tw'_{j-1},\qquad
                 w_j=tQ^j,\quad w_{-1}=0.
\]
在 \(j=0,1\) 皆为零，在 \(j\ge2\) 为 \(2(j-1)t Q^{j-2}\)。当 \(t<1\) 负散度为 \(4t|a_1|^2/r\)。折面处连续。此处允许 \(R=\max a\)，因 \(t>1\) 时
\[
             Q|\zeta_y|^2
        \le 2(t-1)/(\sqrt t+\sqrt{t-1})^2<1/2 .
\]
在去掉薄内领的闭壳上，南极仍由严格星形排除，故可合法求散度与积分。对逐项乘 Q 权直接作 [1340 §四](spin-1340.md) 的配方，内端用 \(Q=0\) 的极限值。如平行薄领处 Q 略正，使用该处的内端配方并由严格星形及 \(Q\to0\) 取极限。若同测，记两壁实际压力为 p，\(z=\nu\cdot d,\ B=1-u+2\gamma z\)。得到
\[
 \int_{\partial O} t\gamma(1-M)B |p|^2
          \le \int_{\partial I}t(B/\gamma)|p|^2 .                   \tag{2}
\]

内壁有 \(0\le B/\gamma\le(1+c)(\gamma+z)\)。确实
\[
    B/\gamma^2=2(1+u-d_T\cdot L_a)
                             -\{1+u-(1-u)|L_a|^2\} .
\]
大括号至少 \((1-c^2)(1+u)\)，而
\(0\le 1+u-d_T\cdot L_a\le(1+c)(1+u)\)，乘回即得。内端 \(t\le1\)。外壁由 [1340 (3) 的计算](slope-1340.md) 得 \(B\ge\gamma(\gamma+z)\)，与 (1) 及 \(B\ge0\) 给
\(t\gamma(1-M)B\ge(1+c)(\gamma+z)\)。这使 (2) 与同稿 (4) 的严格 Rellich 等式矛盾。

## 二　前一轮同心的任意允许权都不能覆盖的例子

取 \(d=e_3,\ y=1-u,\ f=n_1^2-n_2^2\)，有
\[
 \log a_\epsilon=\tfrac1{50}\cos\log(y+\epsilon)+f/500,\qquad
 \log b=\log(33/25)+y/100+
       \frac{\sin(2048y)}{500\cdot2048}+f/1000,\qquad 0<\epsilon<1 .
\]
这是两张实解析图。由 \(|\nabla_S f|\le2\sqrt{y(2-y)},\
d_T\cdot\nabla_S f=-2uf\) 得
\[
 \begin{split}
  |L_a|&\le(1/50+y/250)\sqrt{(2-y)/y},\\
  |L_b|&\le 0.014,\qquad
  d_T\cdot L_b\le(-0.01+0.002+0.002)y(2-y)\le0 .
 \end{split}
\]
在 \(y=0\) 用原不等式。取 \(c=1/20,\ R=1.03\)，有
\(a\le e^{0.022}<R,\ b>1.318,\ t>1.63,\ Q>1.26,\ M<0.002\)，故 (1) 成立。两壁均关于两竖直坐标面对称但赤道半径非常数，排除绕 d 的旋转性。内件斜率平方积分发散且充分小 \(\epsilon\) 时非凸，与[上一例](slope-1340.md)同一积分给出。外件在近赤道 \(0.99<y<1.01,\ \sin(2048y)=-1\) 的第一坐标经线上，\(\log b\) 的角二阶导大于四，故同样违反支撑平面条件。

对任意趋零的 \(\epsilon\)，取 \(y+\epsilon\in[\sqrt\epsilon,e^{2\pi}\sqrt\epsilon]\) 使 \(\sin\log(y+\epsilon)=1\)。这条半径上 \(|L_a|\to\infty,\ a\to1,\ b\to33/25\)。若存在 [1340 (2)–(3)](spin-1340.md) 在该中心的径向标架权 H，则
\[
   e^{H(a n)}<2/(1+\sigma_a),\qquad e^{H(bn)}\ge2,\qquad
   H(bn)-H(an)\le2\log(b/a).
\]
最后一步由柱面 Lipschitz 条件，可先在几乎所有射线上积分再用连续性。于是 \(b^2/a^2>1+\sigma_a\)，极限要求 \((33/25)^2\ge2\)，矛盾。故上述全频结论确实越过前稿同中心的全部 H,F 选择。没有排除改变中心或非径向方法。

## 三　间距阈值的反查

只考察如下类的证明。以半径 R 为起点，取局部绝对连续径向权 \(w_j(t)\) 和逐矩流 \(\sum_{j\ge0}w_j K_j\)，要求 \(w_0(1)=1,\ w_1(1)=0\) 且负散度逐个平方系数非负。若在某个 \(T>1\) 的同心球上要求对任意矩列按法向通量控制零阶矩，至少要 \(w_1(T)\ge w_0(T)\)，因为 \(|a_1|^2\) 的法向系数为二者之差。由 [逐矩式](transfer-1341.md) 在 \(j=0,1\) 的条件，
\[
   t w'_0\le m w_0,\qquad
   t(w'_1-w'_0)\le(m+1) w_1+w_0.
\]
故 \(w_0(t)\le t^m\)，且
\[
     \frac{w_1(T)-w_0(T)}{T^{m+1}}
      \le-1+(m+2)\int_1^T\frac{w_0(t)}{t^{m+2}}\,dt
      \le-1+(m+2)(1-1/T).
\]
必要条件是 \(T\ge1+1/(m+1)\)。特别一阶时的 \(3/2\) 在这个权类内不可再降。此限度用到了初始一阶权为零和各阶独立取符号。实际同测中的矩没有被证明可任意指定，不能据此断言小间距本身阻碍物理唯一性。
