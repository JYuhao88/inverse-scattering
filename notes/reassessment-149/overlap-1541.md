# 第 1541 轮　任意固定互不包含异对的交集与有界公共流体

[单件估计](estimate-1539.md) · [口袋交叉项](optical-1541.md) · [核及算术审计](audit-1541.md) · [早期判据](../audit-20261212/round-forty-five-optical.md)

## 一　候选定理

三维原题，假定两件互不包含，允许相切和任意隐藏分支。记 \(X_i=\mathbb R^3\setminus\bar D_i\)，\(G\) 是 \(X_1\cap X_2\) 的无界分支，P 为其余开分支之并。令
\[
       K=(\bar D_1\cap\bar D_2)\cup\bar P,\qquad
       H=\mathbb R^3\setminus G .
\]
取 Newton 核 \(1/r\)，球容量为半径。**若指定单束的全方向复远场相等，则**
\[
 \boxed{\quad k\,\operatorname{cap}(K)>2/3 .
      \quad\text{若 P 空，则 }\quad
       k\,\operatorname{cap}(\bar D_1\cap\bar D_2)>89/100 .\quad}    \tag{1}
\]
实际上可从 P 中删去任何已知两件真场完全相等的分支，删后再取闭包。第一项还允许任意两支真场在保留的口袋中相干，角度、大小都不限。两件的直径、体积、相对位置与各自总容量无界。若存在包含，内件的单件结论用 [1539](pair-1539.md) 的 \(41/50\)，不能把互不包含时的 0.89 套给它。

## 二　从两侧各取两份体积

缩放至 \(k=1\)。反设等场。将已知同场且选择删去的分支与 G 合为开集 A，P 改指保留下的分支。可直接取 \(A=G\)。各分支的边界点至少有一件壁到达，A 内两值相同，故两件补零真场 \(U_i\) 在 \(\partial A\) 都为零。无穷多分支时也成立，因为公共流体的任一点都有邻球仅在一个分支内。

取 \(Q_i=X_i\setminus\bar A\)。因互不包含，\(D_{3-i}\setminus\bar D_i\) 非空且含于 \(Q_i\)。其余边界值由 \(\partial Q_i\subset\partial D_i\cup\partial A\) 得到。由[1539 的两份体积证明](pair-1539.md)，对真场 \(U_i\) 分别使用该证明，均有 \(|Q_i|\ge2|B_\pi|\)。而 \(Q_1\cap Q_2=P\)，两室均在 H 中。因此
\[
 |H|\ge 4|B_\pi|-|P|,\qquad
 \operatorname{cap} H\ge(4\pi^3-c^3)^{1/3}>4.97
                         \quad (c=\operatorname{cap} K\le0.89).    \tag{2}
\]
第二式用 \(|P|\le(4\pi/3)c^3\) 与同体积球容量最小。只用 \(\pi>3.1415\) 已足够。没有将两室非正谱维数直接相加。

## 三　一份无穷远数据与两份口袋场

令 \(V={\bf1}_A U_i,\ w_i=U_i-V\)，
\[
       Y=U_1+w_2=U_2+w_1,\qquad f=|U_1|+|w_2|=|U_2|+|w_1| .
\]
在 P 内分别为两件总场的和与两个模长的和，在 P 外 \(f=|Y|\)。在 \(\partial H\) 都为零。在 \(K^c\)，Y 局部就是一件真场。确实可选 \(X_i\) 包含该点，邻域避开 P，里面另一件有定义的公共点都在 A。因真场光滑至各自的壁、A 边界取零、补零各项局部 Lipschitz。\(w_i\) 的零延拓为 \(H^1_0(Q_i)\) 模。

令 \(q=(\Delta+1)Y/(4\pi)\)。对任意单位复常数 \(\gamma\)，有
\[
              (\Delta+1)(f+\Re(\gamma Y))\ge0 .
\]
可在 \(U_1,w_2\) 上分别使用[1540 正部测试](pair-1540.md)并作如下复凸逼近。取
\(g_\epsilon(z)=\sqrt{|z|^2+\epsilon^2}-\epsilon+\Re(\gamma z)\)，再复合凸增的正部平滑近似，后者在负半轴为零，超过 \(\epsilon\) 后斜率一。所得凸函数 \(\phi_\epsilon\) 在 0 处值、导都零，导数有界，且
\(|D\phi_\epsilon(z)z-\phi_\epsilon(z)|\le2\epsilon\)。将其梯度乘非负测试插入向量弱式，Hessian 项非负，令 \(\epsilon\to0\) 即可。正分布是测度，取相反方向和稠密单位相位给
\[
           \operatorname{supp}q\subset K,\quad
           (\Delta+1)f\ge4\pi\mu,\quad \mu=|q|.                    \tag{3}
\]
用支于二倍小球的截断测试，因 f 局部 Lipschitz，\(\mu(B_r(x))=O(r^2)\) 对固定对在紧部一致。牛顿势近场贡献 \(O(r)\)，从而连续且能量有限。

全空间表示 \(Y=p-G_{\rm out}*q\)。在含 K 的大球上分部取虚部，因外球处 Y 是原真场，通量虚部为零，故 \(\Im\int Y\,d\bar q=0\)。这一步可先卷积正则化，局部 H¹ 与连续收敛足够。记
\[
 Z=\int p\,d\bar q=B_0+iX_0,\qquad
 J=\int(G_{\rm out}*q)\,d\bar q=Z+C,\qquad
 C=-\Re\int Y\,d\bar q\ \le\ \int f\,d\mu .
\]
C 是带符号干涉项。由两支能量分部，亦等于
\[
       \frac2{4\pi}\Re\int_P
           \big(\nabla U_1\cdot\nabla\bar U_2-U_1\bar U_2\big).
\]
具体地，\(Q(Y)=\int(|\nabla Y|^2-|Y|^2)\) 在大球上展开为 \(Q(U_1)+Q(w_2)\) 加交叉项，\(Q(w_2)=0\)，交叠只在 P。与外球的 \(U_1\) 通量比较即得。没有正号或负号先验。P 空时 \(C=0\)。

## 四　在粗载体上用屏蔽能量

沿用[1539 (1)](estimate-1539.md)的 \(S_\nu=P_c(\nu), M,\ B=P_c(\sqrt{1+\nu^2}),\ P_c(b)=c(1+bc+(bc)^2/3)\) 与核损失 \(\ell\)。写 \(E=\mathcal D_\nu(G_\nu*q)\)，则
\[
 \begin{split}
 (1-\ell)E&\le B_0+\alpha X_0+C,\\
 B_0^2+X_0^2&\le B E,\qquad (\operatorname{cap} H)^2\le (B+c) E .
 \end{split}                                                       \tag{4}
\]
为严谨处理 K 的粗性，先用光滑紧体 \(K_j\) 在内部包含 K、容量趋于 c，见[1540](flux-1540.md)。可允许多个分支及孔。用 \(K_j\) 代替 1539 中造屏蔽势的实体，不要求其外域连通，因为静电比较在每个有界孔内也成立。把 q 以足够小的正光滑核卷积，支撑在 \(K_j\) 内。基态恒等式 (5) 对该荷仍精确成立，关键为 \(\eta=1\) 在荷支上。取卷积极限，Yukawa 能量及出射配对收敛。具体对 \(1/r\) 取径向正卷积核，双卷积后受 \(1/r\) 控制，由球壳平均得到，有限绝对能量给支配收敛。余下的有界连续差核直接取极限。对 \(p\) 的能量估计保留为对 Z 的界，只有把 J 替换成 Z 时需要 C。对 H 做[1539 第四节](estimate-1539.md)的外光滑逼近和 Newton 平衡测试，利用 \(\partial H\) 上 Y 为零。在每次固定测试势下先取 q 的卷积极限，再取外逼近及容量极限。这样没有把 q 假定成 K 的实体壁压。若 c 为零，从 \(\mu\) 有限能量及容量定义即得 \(\mu=0\)，与 \(\partial H\) 上 \(p\ne0\) 矛盾。

## 五　两类消元

取 \(\nu=3/5,\ \alpha=357/800\) 与[核证书](kernel-1539.md)。当 \(c\le0.89\)，有 \(B\le2.134,\ \ell\le0.439\)。若 \(C\le0\)，(4) 和 (2) 矛盾。因此在此范围要求严格正的干涉，尤其 P 不能空。

当 \(c\le2/3\)，有 \(B\le1.32,\ \ell\le0.28\)。由 \(\partial H\) 上 \(|G_{\rm out}*q|=1\)，以 H 的外逼近平衡测度测试给 \(S=\mu(\mathbb R^3)\ge\operatorname{cap}H>4.97\)。[光学估计](optical-1541.md)和 (3) 给
\(C+0.432B_0\le5.4\)。故
\[
  0.72 E\le0.568 B_0+0.44625 X_0+5.4
      \le (B_0^2+X_0^2)/10 + (5/2)(0.568^2+0.44625^2)+5.4 .
\]
这给 \(E<11.5\)，(2)、(4) 却给 \(E>12.4\)。完成 (1)。
