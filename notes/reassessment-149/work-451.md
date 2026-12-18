# 第 451 轮　真实压缩列、非辐射核与两种压力的共同残差

[第 450 轮战略](strategy-450.md) · [压缩候选](../compressed-wall-test.md) · [第 39 轮](../audit-20261212/round-thirty-nine-physical.md) · [第一阶矩](self-421.md) · [第 443 轮](balance-443.md)

严格嵌套，固定真实 \(k,d\)。令 \(E\) 为全夹层临界外壁荷复空间，\(K\) 为不辐射子空间。以外件为 \(O\)，壁为 \(\Gamma\)，\(S=C+iJ\) 是出射单层，\(J\) 为实正弦核，\(p=e^{ikd\cdot x}\)。取零阶投影所定的任一 \(q_*\in E\)，使 \(\int_\Gamma u(Sq_*-p)=0\) 对所有 \(u\in E\) 成立。这里配对双线性，\(E,K\) 都对共轭封闭。投影必可解且只差 \(K\)。

写 \(X=(v+\omega\times x)\cdot\nabla,\ m=(v+\omega\times x)\cdot\nu\)，定义
\[
   T_X(u,q)=\int_\Gamma u\,X(Sq-p)^-,\qquad
   L_X(u,w)=\int_\Gamma m u w .
\]
减号表示从实体内侧微分取迹。令 \(q=q_*+c,\ c\in K\)，则
\[
 T_X(u,q)=T_X(u,q_*)+L_X(u,c),\qquad T_X(c',q)=0\quad(c'\in K).
\]
这是因为 \(Sc\) 内部为零迹临界解，内法导为 \(c\)，而 \(X(Sq-p)\) 是内部 Helmholtz 解，与一切 \(c'\) 的配对由 Green 公式消失。特别 \(L_X(K,K)=0\)。

令 \(P_2=\int m q^2,\ P_0=\int m |q|^2\)，则严格有
\[
\begin{aligned}
 P_2-2\int q_*Xp &=2T_X(q_*,q),\\
 P_0-2\Re\int\bar q_*Xp-2i\int q_*XJ\bar q_*&=2\Re T_X(\bar q_*,q).
\end{aligned}                                                       \tag{1}
\]
右边关于同一 \(c\) 实仿射。确实同时移动层核的两点不改变距离，故对称截断后主值导数型反对称。内侧跳跃项为 \(m q/2\)。因此
\(\int u XS^-q+\int q XS^-u=L_X(u,q)\)，这里 \(XS^-q=X(Sq)^-\)。取 \(u=q,\bar q\) 分别给两式，第二式用了 \(S\bar q=\overline{Sq}+2iJ\bar q\)。含 \(c\) 的目标项由 \(Xp\) 整解、\(Jc=0\) 和 \(XJ\bar q_*\) 整解消掉。最后一项为实，因为正弦核的导数型反对称。

任一真匹配 \(Sq=p\) 于 \(O\)，故 (1) 左端均零。逐个 \(X\) 做全部测试荷的 \(T_X=0\) 已保证对应两项压力通过。平移只需 [449](interpolate-449.md) 的未截断一阶矩加零阶，旋转需要相应变系数矩，不能把坐标乘子移出积分。取六个生成元堆叠 (1)，得到向量 \(R_*+\mathcal L c\)。投影到 \(\operatorname{ran}\mathcal L\) 的正交补给代表无关的最小误差，但它仍由全内导数矩拟合误差上界控制。不能用这些压力再次淘汰同一组内导数矩解。第 443 轮的假阳性尚未通过全夹层的矩。独立 AI 复核了正弦项和符号。
