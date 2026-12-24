# 第 1361 轮　用守恒旋量补足正应力片中的径向相切

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1360 外壁两侧配权](normal-1360.md) · [1340 旋量](spin-1340.md)

## 一　固定对的判据

沿用 [1360 第一节](normal-1360.md) 的记号。设 \(I\Subset O\) 为合法光滑件，I 关于原点严格星形（全内壁 \(n\cdot\nu>0\)），\(R>\max_{\bar I}r,\ r=|x|,\ n=x/r,\ l=r/R\)，入射方向 d 固定。在两壁取实体外法向 \(\nu\)，写
\[
 \gamma=n\cdot\nu,\quad z=d\cdot\nu,\quad y=\gamma+z,\qquad
 B=1-n\cdot d+2\gamma z,\quad W=1-z^2 .
\]
仍假定
\[
                 B+W\le C\gamma y\qquad\text{于内壁}.               \tag{1}
\]
例如内件半径 a 满足 \(|\nabla_{S^2}\log a|^2\le(1+n\cdot d)/4\) 时可取 \(C=26\)。

如前在 \(\mathbb R^3\setminus O\) 取局部 Lipschitz 实函数 \(\chi\)，在 \(r<R\) 梯度为零，在 \(r>R\) 满足 \(r|\nabla\chi|\le1/8\)，导数条件均按几乎处处。在外壁 \(\chi\ne0\) 处要求
\[
            l>2,\qquad \chi\gamma>0,\qquad
                         \sqrt{1-\gamma^2}\le1-2/l .
\]
在这些点令 \(Q=l-1,\ \tau=\sqrt{1-\gamma^2}/|\gamma|\)，定义
\[
 M=\frac{2\tau^2}{Q-1+\sqrt{(Q-1)^2-4Q\tau^2}},\qquad
 D=|1-e^{-\chi}|\,|\gamma|(1-M)(lB+l^{-1/4}W).
\]
在 \(\chi=0\) 处取 \(D=0\)。

**新条件。** 在闭壳 \(\bar O\setminus I\) 取 Lipschitz 实函数 g，在 \(r\le R\) 取零，在 \(r>R\) 几乎处处满足
\[
           |\nabla g|^2\le R^{-1}\partial_r g
       \quad\text{即}\quad
           |\nabla g-n/(2R)|\le1/(2R) .                            \tag{2}
\]
若在整个外壁
\[
                         D+2g z\ge C y ,                            \tag{3}
\]
则指定方向 d 的每个正波数下均排除同测。允许 \(y>0,\ \gamma=0\)，此时只须 \(g\ge C/2\)。当 \(z>0,\ \gamma<0\) 且 \(y>0\) 时，\(g=C/2\) 也已足够，不需要在这些点截住径向双源核。反之 \(z<0\) 处须把有符号的改变量计入，不能仅保留增益。

有一项可选推广。允许 g 在 \(r<R\) 非零，改在那里要求 \(r|\nabla g|^2\le 2\partial_r g\)，并把内壁 (1) 替换为
\[
                     B+W+2g\gamma z\le C\gamma y.                  \tag{4}
\]
此时 (2)(3) 仍照用。还可在 \(\bar X_O\) 加一份局部 Lipschitz 实函数 \(g_o\)，在充分大球外为零，\(r<R\) 时梯度为零，在 \(r>R\) 满足
\[
       |\nabla g_o|^2\le \frac{7e^{-\chi}}{8R}\,\partial_r g_o.
\]
此时仅将 (3) 中的 g 换为 \(g-g_o\)。两份修正可以在不同流体段分别选取。

## 二　旋量的负行通过径向单调性消去

若同测，内件总场 \(U=e^{ikd\cdot x}+V\) 在两壁为零，\(q=\partial_\nu U\)，V 出射。用 [1340 第二节](spin-1340.md) 的矩阵 \(\Sigma\) 及满足 \(\Sigma(d)c=c\) 的单位列 c，定义
\[
 \psi=(\Sigma(\nabla)-ik)U c=(\Sigma(\nabla)-ik)V c,
              \qquad S\cdot v=\psi^*\Sigma(v)\psi .
\]
\((\Sigma(\nabla)+ik)\psi=0\)，故 \(\operatorname{div}S=0\)。壁上 \(\psi=q\Sigma(\nu)c\)，直接得
\[
                  S\cdot\nu=z|q|^2 .                              \tag{5}
\]
在 n 标架内记正行和负行为 \(\alpha,\beta\)。则
\[
          S\cdot n=|\alpha|^2-|\beta|^2,\qquad
                    |S_T|=2|\alpha\beta| .
\]
对任意实向量 p，\(p_r=n\cdot p>0\) 时有
\[
               p\cdot S\le \frac{|p|^2}{p_r}|\alpha|^2,             \tag{6}
\]
因为 \(-p_r|\beta|^2+2|p_T||\alpha\beta|\le |p_T|^2|\alpha|^2/p_r\)。当 \(p=\nabla g,\ p_r=0\) 时梯度条件使 p 为零。由此只需用正行的第零矩耗散支付 \(\operatorname{div}(gS)\)，没有对负行加远场或相位假设。

确切地，记 J 为 [1360 第二节](normal-1360.md) 对一阶列的角矩流，\(H=\log_+ l,\ Q=e^H-1\)，壳内的一阶流是 \(e^H J\)。其矩 \(a_0=\alpha\)，\(K_j=(2a_{j+1}\bar a_j,|a_j|^2-|a_{j+1}|^2)\) 在 n 标架中解码，\(J=\sum_{j\ge0}Q^j K_j\)。由该节 (6) 及随后的散度展开，写 \(A_j=|a_j|^2\)，在 \(r>R\) 有
\[
 \begin{split}
 -r e^{-H}\operatorname{div}(e^H J)
    &=\sum_{j\ge0}Q^j(A_j+A_{j+1})
        +(1+Q)\sum_{j\ge1}j Q^{j-1}(A_j+A_{j+1})\\
    &\ge|\alpha|^2 .
 \end{split}
\]
在 \(r<R\) 有 \(-r\operatorname{div}J=2(A_0+A_1)\)，且流在 \(r=R\) 连续。于是
\[
            \operatorname{div}\big(e^H J+g S\big)\le0
                         \quad \text{在壳内}.                        \tag{7}
\]
外域仍用原 \(e^{H-\chi}J\)。若加 \(g_o S\)，在 \(r>R\) 时 \(r|\nabla\chi|\le1/8\) 使上式第一和每项括号至少保留 \(7/8\) 倍，因 \(|K_j|=A_j+A_{j+1}\)。于是由 (6) 有
\[
  -\operatorname{div}(e^{H-\chi}J)
       \ge \frac{7e^{-\chi}}{8R}|\alpha|^2\ge \operatorname{div}(g_o S).
\]
外球上 \(g_o=0\)。两份横向标量导数 \(\partial_e U\)（e 遍历 \(d^\perp\) 的正交基）仍用 [1360](normal-1360.md) 原权，无额外项。

在两开区分别积分并按原式将一阶流乘二。内壁取稍大的同心缩放面再回到真壁，S 本身光滑至壁。外壁只多了 (5) 的贡献，最大外球的通量仍非负。故原稿 (8) 变成（若用 \(g_o\)，只在左端把 g 换成 \(g-g_o\)）
\[
        \int_{\partial O}(D+2gz)|q|^2\,dS
              \le \int_{\partial I}\left(\frac{B+W}{\gamma}
                                           +2gz\right)|q|^2\,dS .
\]
与壳内 \(X=n+d,\ A=1/r\) 的真实 Rellich 恒等式
\[
       \int_{\partial O}y|q|^2-\int_{\partial I}y|q|^2
              =2\int_{O\setminus\bar I} r^{-1}
                          |\nabla U-n\partial_r U|^2>0
\]
矛盾，严格性由唯一延拓及单束在无穷远的非径向性。证明中没有把 g 放进角矩级数；它只乘一份不依赖源表示的守恒流。

## 三　一个可直接检查的方向分区

任取球面上 \(0\le f\le1\) 的 Lipschitz 函数，\(\|\nabla_S f\|_\infty\le K\)。令
\[
                g=\frac{(l-1)_+ f(n)^2}{1+4K^2} .                 \tag{8}
\]
确实在 \(r>R\)，\(R\,\partial_r g=f^2/(1+4K^2)\)，且
\[
   R^2|\nabla g|^2=
    \frac{f^4+4(1-1/l)^2 f^2|\nabla_S f|^2}{(1+4K^2)^2}
                \le R\,\partial_r g .
\]
若有 \(z_0>0\) 使外壁在 \(f(n)>0\) 处均满足 \(z\ge z_0\)，则这里的改动不会增加任何负项。在 \(f=1\) 的区域只要
\[
                       l\ge 1+C(1+4K^2)/z_0                       \tag{9}
\]
就自动有 (3)，因为 \(y\le2\)。该区域可以全部取 \(\chi=0\)，不检查 \(\gamma\)。在其它地方仍可用 [1360 第四节](normal-1360.md) 的原判据。例如 \(\chi\) 的壁支集处有 \(|\gamma|\ge\eta>0,\ \chi\gamma>0\)（仅对非零值要求符号），\(l>2,\ l\ge 4/\eta^2\)，而在 \(f<1,\ y>0\) 处还有 \(|\chi|\ge\delta>0\) 和
\[
          (1-e^{-\delta})(\eta/2)\min(l/2,l^{3/8})\ge C .
\]
这由 \(1-M\ge1/2\) 与 \(y\le B+\sqrt{2BW}\) 即得。并不要求一般的 g 只按方向选择，(2) 可以在真实壳中直接检查。

## 四　正应力片上任意多次径向回折

以下构造让 [1360](normal-1360.md) 的原角条件在正应力片上确实失败。取 \(d=e_3\)，由北向南用 \(u\in[0,\pi]\) 参数化旋转壁母线
\[
       \Theta=\Theta_0(u)+2N^{-1}\chi_0(u)\sin(Nu),\qquad
                       \log(r/L)=s(u),
\]
其中 \(\Theta\) 为极角，L 为尺度。取严格嵌套的开区间
\[
       J_0\Subset J_1\Subset J_2\Subset J_3
                     \Subset(\pi/4,\pi/3).
\]
取光滑非负 \(\chi_0\le1\) 支在 \(J_0\) 内，在更小开区间为一。取光滑非减的 \(\Theta_0\)，在该更小区间内的一条非空闭子段上恒为 \(\Theta_*\)，在 \(J_0\) 以外等于 u，导数在 \([0,2]\)。例如把导数一在小段平滑降至零，并在两侧等积分补回，取零段及过渡带足够小。取 \(0\le s'\le12\)，在 \(J_3\) 上 \(s'=12\)，两极附近 s 分别为常数。选定足够大的整数 N。母线在 \(J_0\) 上半径严格增加，其余处极角为 u，故嵌入。旋转得到包围原点且外域连通的光滑球型实体。

法向满足
\[
       \gamma=\frac{\Theta'}{\sqrt{\Theta'^2+s'^2}},\quad
       z=\frac{\cos\Theta\,\Theta'+s'\sin\Theta}
                                      {\sqrt{\Theta'^2+s'^2}} .
\]
对所有充分大 N，\(J_0\) 的角像包含于 \(J_1\)，\(J_3\) 内有 \(|\Theta'|\le5\)。故在 \(J_3\) 上 \(z\ge(12/\sqrt2-5/\sqrt2)/13>1/3\)。在平段上同一极角 \(\Theta_*\) 的射线每逢 \(Nu\in\pi\mathbb Z\) 横穿一次，横穿总次数无界。相邻横穿点间有 \(\gamma=0\) 的切点，每个切点均有 \(y=z>1/3\)，且其一侧有 \(\gamma<0,\ y>0\)。以此同一中心，1360 的 (4) 在这些切点上无论如何选 \(\chi\) 都不成立。

取 f 是极角的光滑函数，在 \(\bar J_2\) 上为一，支于 \(J_3\)。取 \(\chi\) 也是极角的函数，在 \(\bar J_1\) 上为零，至 \(J_2\) 外为常数 \(\delta>0\)，两者之间光滑过渡，选 \(\delta\) 小使球面导数不超过 \(1/8\)。于是 \(f>0\) 的壁点都在参数 \(J_3\) 内，\(\chi\ne0\) 的壁点都在 \(J_0\) 以外，此时 \(\gamma\ge1/\sqrt{145}\)。取 L 一次足够大使 O 包住半径 R 的闭球，并在全壁以 \(\eta=1/\sqrt{145},z_0=1/3\) 满足第三节的数值条件。由两权的选择，新判据同时覆盖所有充分大 N 和共用 R、C 的全部内件，不需要统一壁曲率。可将两极球帽换为略有起伏的正径向图，控制 \(C^1\) 使 \(\gamma>1/2\)，也可在 \(J_1\) 内避开所保留平段作小的非旋转扰动，保持 \(\chi=0\) 及 \(z>1/3\)。本文只比较同中心下的正应力相切条件，未主张其他大尺度判据不能处理这些例子。

**限制。** (2) 要求沿径向非减，(3) 中 g 在 \(z<0\) 处可能不利。一般折回壁在同一射线上交替出现异号 z 时，未能保证所需 g 存在。本稿保留内壁条件，未判定一般唯一性。
