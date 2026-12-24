# 第 1468 轮　镜移后仍相交时的压力与伸出部分，允许任意隐藏口袋

[反向点与刚体](rigid-1468.md) · [吸收](interior-1461.md) · [容量比较](x-1386.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**纸笔候选。** 下文无轴假设。取同一指定平面波。两个比较量只需参考件 O 的物理解和试验件的形状。原位同测时，试验位置的两件也可以互不包含，试验两件自己的远幅差不设为零。对一般误差给稳定版。

## 一　固定参考件与结论

固定原题光滑 O，\(k>0,\ |d|=1\)，\(A=F_O\delta_d\)。取固定大球 B，物理总场均在各自实体内补零。试验件 K 为球内任意合法光滑体，两件到球面保留固定正距。置
\[
 \begin{split}
 P(K)&=\sup_{\phi\in H^1_0(B),\,\phi|_K=0,\,\|\phi\|_{H^1}\le1}
                  \left|\int_{\partial O}\bar\phi\,q_O\,dS\right|,\\
 L(K)&=\inf\{\|\phi\|_{H^1(B)}:\phi\in H^1_0(B),\
                      \phi|_O=0,\quad \phi|_K=U_O|_K\}.
 \end{split}
\]
限制到开实体指几乎处处。第一项测真压力在不受试验件遮挡处的负阶大小，第二项为在 O 上取零的伸出部分数据的最小延拓范数，截断 \(U_O\) 可用。记
\[
 Y=F_K\delta_d-A,\qquad
 D=4\pi\Re Y(d)+2k\Im\langle A,Y\rangle .
\]
内积第一槽共轭。给定 \(0<v<|B_{\pi/k}|\)。存在 \(\epsilon>0,C<\infty\)，使以下条件下
\[
 \begin{gathered}
 \operatorname{cap}(\bar K\setminus O^{+\epsilon})\le\epsilon ,
 \\
 \text{并且}\qquad
 |O\setminus K|\le\epsilon
 \quad\text{或}\quad
 \big[\, |O\setminus K|\le v,\quad P(K)\le\epsilon\,\big]
 \end{gathered}                                                              \tag{1}
\]
有
\[
  P(K)+\|U_K-U_O\|_{H^1(B)}
                 \ \le C\left(L(K)+\sqrt{D_+}\right).                         \tag{2}
\]
其中 \(O^{+\epsilon}\) 为开邻域，容量取三维 Newton 容量。允许 K 拓扑复杂，曲率、表面积、近邻多重折回均无统一界。常数可依赖固定参数，未做显式数值化。

取任意刚体对合 \(g x=R x+b,\ Rd=d\)，特别是镜面平行于 d 的反射。此时 \(d\cdot b=0\)。令 \(K=gI\)，**不对原位 I、O 的包含关系作要求**。若原位同测，则 \(Y=T_g A-A\)，前向差为零，\(T_g=T_g^*\) 故 D 为零。于是只要试验位置满足 (1)，必有
\[
                         P(gI)\le C L(gI).                                     \tag{3}
\]
若原位有误差 \(e=F_I\delta_d-A\)，则 \(D_+\le4\pi|e(d)|+2k\|A\|_2\|e\|_2\)。特别若镜移后完全含在 O 内，体积差充分小，只要 \(gI\ne O\) 就排除原位同测。允许整片接触。这里 \(gI=O\) 时此检验不作结论。更一般地，在若干满足 (1) 的刚体位置 \(R d=d\) 上，原位同测时若相应 \(T_g\) 的某个非负加权和自伴，至少一个正权位置满足 (3)，因为 D 的相应加权和为零。

## 二　完整补零能量

写 \(w=U_K-U_O\)，在 B 外纯出射，球外 DtN 记 \(\Lambda_B\)。定义
\[
 a(w,\phi)=\int_B(\nabla w\cdot\nabla\bar\phi-k^2 w\bar\phi)
                       -\int_{\partial B}(\Lambda_B w)\bar\phi .
\]
因真壁均为零迹，分布式给
\[
 a(w,\phi)=\int_{\partial O}q_O\bar\phi-\int_{\partial K}q_K\bar\phi .
\]
这同时给 \(P(K)\le C\|w\|_{H^1(B)}\) 和
\(\left|\int_{\partial K}q_K\overline{U_O}\right|\le C L(K)\|w\|_{H^1(B)}\)。
对 \(U_O,\bar U_K\) 用第二 Green 式，
\[
 \int_{\partial O}q_O\overline{U_K}
       -\int_{\partial K}\bar q_K U_O
     =4\pi\overline{Y(d)}+2ik\overline{\langle A,Y\rangle}.
\]
确实只需在外球保留 \(\bar w\) 与 \(U_O\) 的 Wronskian，\(U_O\) 自配对为零，平面波项由出射远幅公式得到。读实部，得
\[
       \Re a(w,w)=D+2\Re\int_{\partial K}q_K\overline{U_O}
                     \ \le D+C L(K)\|w\|_{H^1(B)} .                            \tag{4}
\]
这一步同时使用两件的全部壁压，既没有在公共外域内换场，也没有把口袋体积分删去。

## 三　用固定件吸收负项

若 (2) 不成立，取 \(\epsilon\downarrow0\) 的失败列，令 \(h=w/\|w\|_{H^1(B)}\)。有 \(L/\|w\|\to0,\ D_+/\|w\|^2\to0\)。取弱一阶、强二范数、几乎处处和整圈 \(\partial O\) 强二范数迹极限 H。由 (4) 有 \(\limsup\Re a(h,h)\le0\)。

在 O 外部，H 是无源出射解。任一避开 \(\bar O\) 的光滑测试，允许一直到球面，乘上对 \(\bar K\setminus O^{+\epsilon}\) 的容量截断，使之在集合邻域为零，测试的一阶误差趋零。确实可用趋零梯度的势截至零一之间，乘离开球面的共同截断，局部二范数由六次 Sobolev 控制。由 \(a(h,\cdot)\) 的一致有界性即得弱方程和球 DtN 边界。注意 \(\partial K\) 上缩放后的压力本身不需任何测度上界。

在 O 内 h 几乎处处为零于 \(K\cap O\)。若缺体积趋零，H 在 O 内为零。否则取 (1) 第二支。先证 H 的 \(\partial O\) 迹为零。取实现 L 至误差 \(o(\|w\|)\) 的提升 \(\phi\)，则 \(h+\phi/\|w\|\) 在 K 上为零。乘任一球内紧支光滑函数用于 P 的定义，取极限得
\(q_O\bar H=0\) 在整张 \(\partial O\) 上几乎处处。真压力零点集面积为零，因一非平凡实相的压力在每个光滑壁点有限阶（[1069 第一节](front-1069.md)及零迹法向递推），光滑函数零集正测将给密度点全阶消失。故 H 迹为零。

两种情形 H 在 O 外由出射唯一性为零，内限属 \(H^1_0(O)\) 且非零集体积至多 v，由 Fatou 即得。球 DtN 的负实部非负，见球谐上出射球 Hankel 模平方为正系数的逆半径幂和，故
\[
 \int_O|\nabla H|^2\le k^2\int_O|H|^2.
\]
对 \(|H|\) 补零作球对称递减重排，Faber–Krahn 及 \(v<|B_{\pi/k}|\) 迫 H 为零。再用强二范数与 (4)，梯度也强趋零，违背归一化。证明完成。

## 四　两种直接几何读数

在 (1) 的 \(\epsilon\) 内，若 \(K\subset O^{+h},\ h\downarrow0\)，则 \(L\le C\sqrt h\)。取 \(U_O\) 乘壁外距离在 h 以内为一、两倍 h 以外为零的截断即可，因场离壁线性有界。若另允许在 h 领外有容量 \(\lambda\) 的部分，再用一份截断盖住该部分，合并成 \(1-(1-\chi_h)(1-\chi_\lambda)\)。其中 \(\chi_\lambda\) 的球内一阶范数为 \(O(\sqrt\lambda)\)，两者均介于零一，故 \(L\le C(\sqrt h+\sqrt\lambda)\)。

另一方面若 \(p\in\partial O\)，\(q_O(p)\ne0\)，而 \(B_r(p)\cap K=\varnothing\)，则充分小 r 时 \(P\ge c_p r^{3/2}\)。在该球取固定脉冲缩放为一阶范数一，边界积分的相位由中心真压力固定，面积量级 \(r^2\)，归一幅度量级 \(r^{-1/2}\)。若在一整块固定非零压力壁片沿内法线缺厚度 t 的领，即有一个固定小片的内领完全不遇 K，且在其**外侧**也有厚 t 的自由领，则 \(P\ge c\sqrt t\)。取片内光滑脉冲乘法距 t 尺度截断，其一阶范数至多 \(Ct^{-1/2}\)。因此在镜移对合情形，(1) 下原位同测须分别有
\[
                  r^3\le C_p(h+\lambda),\qquad t\le C(h+\lambda).
\]

例如固定任意光滑非凸 O 和一个保持入射的镜面，取两块不相交壁片。第一片按固定光滑脉冲向内缩 t，第二片向外伸 \(o(t)\)，令 I 是新件 K 的镜像。固定子片上满足上述自由领条件，必要时缩小第一片取得非零压力。试验 K 和 O 确实相交且互不包含。由 (2) 有
\[
 |(F_I\delta_d-A)(d)|+\|F_I\delta_d-A\|_2\ \ge c\,t .
\]
即使 O 有这面镜像对称，I 和 O 都趋向同一真件，结论仍适用。若 O 不对称则原件不必接近。这里只作范围检验，未声称以前其他判据一定不能处理这个例子。

**边界。** 只要 (1) 的小量假设或两侧读数的失衡没有证明，就不能排除同测。特别地，没有说明每一对原题异对都能被某个对合搬到该范围。D 是整列的一个实量，对一般大试验件可以为零而不迫使 (2)。
