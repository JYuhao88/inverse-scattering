# 第 495 轮　无对称双壁同时实现三向复平移压力、八项实矩和光学

[486 基础构造](jets-486.md) · [451 两种压力](work-451.md) · [460 验收条件](reverse-460.md)

## 1　结论及归一化

固定原题任一束，按 486 旋转缩放至 \(k=1,\ d=e_3,\ p(X)=e^{id\cdot X}\)。存在严格嵌套 \(I\Subset O\)，两件均严格凸、实解析、各自无非平凡欧氏对称，壁距正。夹层 Dirichlet 根一恰二重，原两件在一均无 Dirichlet 或 Neumann 根。可在夹层取实基 \(w_1,w_2\)，使 \(w_1+iw_2\) 的两份法导 \(q\)（均取相应实体的外法向 \(n\)）在两壁给出同一试验远幅
\[
 A_{\rm far}(\omega)=-\frac1{4\pi}\int e^{-i\omega\cdot X}q(X)\,dS_X .
\]
两实列辐射独立。按普通面积置
\(t=\int |A_{\rm far}|^2,\ M=\int\omega |A_{\rm far}|^2,\ C=\int\omega\omega^T|A_{\rm far}|^2\)。
则光学 \(\Im A_{\rm far}(d)=t/(4\pi)\) 和以下各式在两件上同时精确成立，
\[
\begin{aligned}
 \int n|q|^2&=2(M-td),\\
 \int\operatorname{sym}\big[n\otimes\Im(\bar q\nabla_\Gamma q)\big]
   &=C-tdd^T,\\
 \int n q^2&=2\int q\nabla p=-8\pi i d A_{\rm far}(-d).              \tag{1}
\end{aligned}
\]
最后一行是 451 的**全部三个平移方向**的复双线性压力。这里 \(\operatorname{sym}\) 取与转置的平均。未要求转动压力。三行都能在内壁计算。第一、二行的两壁相等见 486 §5，第一行的平移 Green 配对改取双线性即给第三行左端两壁相等。确切地用 \(w=w_1+iw_2\) 和 \(\partial_jw\) 在夹层配对，边值分别为零和 \(n_j q\)，夹层法向在内壁反号。右端同一远幅由平面波配对得到。

试验场 \(p-Sq\) 的出射修正在两件外部有同一远幅，但 \(|S_Iq(0)|\) 可任意大，真实声软匹配仍失败。本轮只增强 486 的严格反查。真实压缩代表的零阶方程和全部内部导数矩并未实现。

以下先用未缩放的 \(q=u+iv\)，其中 \(u,v\) 表示夹层两列的**法导**。取内件球 \(B_e\)，\(e>0\) 很小，球平均记 \(\langle\cdot\rangle\)，\(\theta=(x,y,z)\in S^2\)。定义
\[
\begin{aligned}
 F(\omega)&=-A_{\rm far}(\omega)/e^2
       =\langle q(\theta)e^{-ie\omega\cdot\theta}\rangle,\quad F_\pm=F(\pm d),\\
 T&=\langle|F|^2\rangle,\quad m=\langle\omega|F|^2\rangle,\quad
 N=\langle\omega\omega^T |F|^2\rangle,\\
 P&=e^{-2}\langle\theta |q|^2\rangle,\quad Q=e^{-2}\langle\theta q^2\rangle,\quad
 P_v=e^{-2}\langle\theta v^2\rangle,\\
 L&=e^{-3}\langle\operatorname{sym}[\theta\otimes
                   (u\nabla_Sv-v\nabla_Su)]\rangle .
\end{aligned}                                                        \tag{2}
\]
后三行对应的普通面积积分除以 \(4\pi e^4\)。实矩为 \(P=2(m-Td),\ L=N-Tdd^T\)，共同乘 \(\gamma\ne0\) 保持这两式。复压力要求
\(\gamma Q=2ie^{-2}d F_-\)。在 \(Q_z F_-\ne0\) 时取
\[
 \gamma=2ie^{-2}F_-/Q_z,\qquad
 \mathcal D=T+\tfrac12\Re(Q_z\overline{F_+}/F_-).                     \tag{3}
\]
此时 \(\Im(-e^2 F_+/\bar\gamma)=e^4T\) 恰为 \(\mathcal D=0\)。横向复压力 \(Q_b=0\)（\(b=x,y\) 表示坐标）在实矩已满足时等价于
\[
 e^{-2}\langle b u v\rangle=0,\qquad m_b-(P_v)_b=0.                  \tag{4}
\]
故消去复缩放后恰需另解五个实方程。

## 2　外件奇扰动和孔上各阶

取 486 §§2–4 的实心球 \(B_R\)，\(R\) 是 \(j_2\) 第一正根，\(c=j_2'(R)=j_1(R)=-j_3(R)\ne0\)。记 \(A=P_2(z),\ B=x^2-y^2\)，\(P_j\) 为 Legendre 多项式，\(\Pi_j\) 为球谐正交投影。保留该文的
\[
 Z=A-\tau B+r_1xy+r_2xz+r_3yz,\qquad H_s ,
\]
其中 \(s\) 是实对称二阶矩阵。用 \(H=H_{s=0}\)，有 \(\langle HZ\rangle=0,\ \langle HB\rangle\) 近一。只把外体支撑函数改成 \(R+\eta(H_s+G)\)，其中 \(\eta>0\) 很小，
\[
 \begin{aligned}
 J_b&=\Pi_5(b A^2),\qquad b=x,y,\\
 G&=zA+\mu P_5(z)+
     \sum_{b=x,y}(\alpha_b b B+\kappa_b b A+\sigma_b J_b)
                    +P_7(x)+P_9(y)+P_{11}(z).                        \tag{5}
 \end{aligned}
\]
\(J_x,J_y\) 均非零，因为五次最高齐次部分为非零常数乘 \(b z^4\)，不被 \(x^2+y^2+z^2\) 整除。两者按反射奇偶正交。三个高阶标记如 486 §3 分别固定三条正坐标轴，所有其他项次数至多五，故外件无对称。

所有控制在下述主零点的固定小闭邻域。\(G\) 为奇，不改五维簇的一阶压缩。由 486 §§2–4，实心域消去后三个坐标后的 Schur 补（已除以 \(\eta\)）为
\(-4\pi R^2c^2 s+O(\eta)\)，有小根 \(s_*=O(\eta)\)。穿孔后先固定 \(\eta\)，当 \(e\to0\) 补矩阵一致趋向实心补矩阵，闭谱零集上 \(s-s_*=o_\eta(1)\)。在此集上以续自 \(j_2 Z,j_2 B\) 的两列为基。以下 \(o_\eta(1)\) 指固定 \(\eta\) 后随 \(e\to0\) 的一致小量，单写 \(O_\eta\) 允许常数依赖 \(\eta\)。选定 \(\eta\) 前使用的 \(O(\eta^j)\) 在控制邻域上一致。

实心根处续自 \(j_2 F_0\) 的列 \(w_{F_0}\)，\(F_0=Z,B\)，一阶形导数边值为 \(-c(H+G)F_0\)，见 486 §3。因频率不动，固定球心附近按 \(j_j(r')\) 乘第 \(j\) 阶球谐展开，记系数为 \(a_j\)。特别地
\[
 \begin{aligned}
 w_{F_0}(0)&=-\eta c\langle H F_0\rangle/j_0(R)+O(\eta^2),\\
 a_1&=-3\eta\,\theta\cdot\langle\theta G F_0\rangle+O(\eta^2),\\
 a_3&=\eta\,\Pi_3(G F_0)+O(\eta^2).
 \end{aligned}                                                       \tag{6}
\]
第一阶的因子三来自 \(\Pi_1 f=3\theta\cdot\langle\theta f\rangle\)，即 \(a_1=3\theta\cdot\nabla w_{F_0}(0)\)。三阶正号用 \(j_3(R)=-c\)。高阶标记均不进入 (6)。\(\langle zGB\rangle=0\)，而在 \(\tau=r=\alpha=\kappa=0\) 有 \(\langle zGZ\rangle=11/105\)，所以中心值与纵导两行仍独立。

取 486 §4 的相同选基，令 \(u\) 的均值一、一次部分的 \(z\) 系数恰为 \(e^2a\)。令 \(v\) 为 \(Z\) 列扣去 \(B\) 列的适当倍数使均值零，再乘 \(\lambda e^2\)。这里 \(a,\lambda\) 分别近 \(-3,-5\)。穿孔后法导第 \(j\) 阶为 \(-a_j/(e^2 y_j(e))\)，固定阶系数 \(a_j\) 趋向相应实心值。对 \(j\ge1\) 乘子为 \(e^{j-1}(1+O_j(e^2))/(2j-1)!!\)。使用**实际各阶**写
\[
 \begin{aligned}
 u&=1+u_1+e^2 U_2+e^3 U_3+O_\eta(e^4),\\
 v&=e^2 l+e^3 V_2+e^4 V_3+O_\eta(e^5),\qquad l=D\cdot\theta ,
 \end{aligned}                                                       \tag{7}
\]
下标标明纯角阶，余项只含四阶以上（含四），角 \(C^1\) 范数满足所示估计。这里沿用 486 §4 的球谐尾估计，把截止角阶提高一阶即可。具体地在固定小半径取光滑有界的列迹，高阶 \(j_j\) 的比值提供几何衰减，法导乘子比固定半径的 \(j_j\) 多至多一个角阶多项式因子和 \(e^{-1}\)，另乘选基尺度 \(O_\eta(e)\) 或 \(O_\eta(e^2)\)。

先有 \(u_1=e D_u\cdot(x,y)+e^2 az\)，其中
\[
 \begin{aligned}
 (D_u)_b&=\frac{3j_0(R)}{j_1(R)\langle HB\rangle}\langle b G B\rangle
                         +O(\eta)+o_\eta(1),\\
 D&=-3\lambda\eta\langle\theta G Z\rangle+O(\eta^2)+o_\eta(1),\\
 V_2&=\lambda Z/3+O(\eta)+o_\eta(1),\\
 V_3&=(\lambda\eta/15)\Pi_3(GZ)+O(\eta^2)+o_\eta(1).
 \end{aligned}                                                       \tag{8}
\]
确实 \(v\) 中扣去的倍数为 \(O(\eta)+o_\eta(1)\)，三阶乘子首系数为 \(1/15\)。对 \(u/e\)，先令孔趋零，中心值一、纵导零的实心组合在 \(B\) 列系数为 \(-j_0(R)/(\eta c\langle HB\rangle)+O(1)\)，在 \(Z\) 列系数为 \(O(1)\)。因 (6) 的三阶本身 \(O(\eta)\)，有 \(U_3=O(1)+o_\eta(1)\)，而 \(U_2\) 只用 \(O_\eta(1)\)。

## 3　前十项与横向一次控制

沿用 486 的八个残差
\[
 R_P=\operatorname{diag}(e,e,1)[(P-2m)/T+2d],\qquad
 R_L=(L-N)/T+dd^T ,
\]
后者为对称无迹五维。再取 \(E_b=e^{-2}\langle b u v\rangle/\eta\)，\(b=x,y\)。写 \(Z=\theta^T T_Z\theta\)。由 486 §5、(7)–(8)，前十项的主部为
\[
 \begin{aligned}
 (R_P)_b&:\ \frac{2j_0(R)}{j_1(R)\langle HB\rangle}\langle bG B\rangle,\qquad
 (R_P)_z:\ 2a/3+2,\\
 R_L&:\ \frac{2\lambda}{15} T_Z-\mathrm{Id}/3+dd^T,\qquad
 E_b:\ -\lambda\langle b G Z\rangle .                               \tag{9}
 \end{aligned}
\]
误差 \(O(\eta)+o_\eta(1)\)。在 \(L\) 中两个一次分量的对称贡献恒为零，下节也会直接计算。主部与 \(\mu,\sigma_x,\sigma_y\) 无关，因次数五以上与三次以下正交。

控制 \((a,\lambda,\tau,r,\alpha,\kappa)\) 的主零点为
\((-3,-5,0,0,0,0)\)。\(a\) 控纵项，\((\lambda,\tau,r)\) 控五维 \(R_L\)，均如 486 §5 可逆。其后在每个横向 \(b\) 上，\(((R_P)_b,E_b)\) 对 \((\alpha_b,\kappa_b)\) 的导数是 \(bB,bA\) 的 Gram 矩阵逐行乘非零常数。这两个球函数线性独立，且两横向按奇偶不混合。故主零点简单，选小闭盒使其中仅此一零。前十项精确零集上，这十个控制离主零点 \(O(\eta)+o_\eta(1)\)。

## 4　为什么必须算到五阶

本节只在谱及前十项**已经精确为零**的闭集上计算。由横向实压力和起初的 \(u_1=O_\eta(e)\)，有 \(u_1=O_\eta(e^2)\)。确实 \(P_b=2m_b\) 有界，\(\langle b u_1^2\rangle=\langle bU_2\rangle=0\)，其余非线性项为 \(O_\eta(e^3)\)，故 \(\langle b u_1\rangle=O_\eta(e^2)\)。又 \(E_b=0\) 给 \(D_b=O_\eta(e^2)\)（\(b=x,y\)）。保留 \(D_z\) 的实际值。记 \(B_0=\langle z^2V_2\rangle\)。

**球谱。** 由球平均平面波展开，第 \(j\) 阶积分乘 \((-i)^j j_j(e)\)。因
\(j_0(e)=1-e^2/6+O(e^4),\ j_1(e)=e/3-e^3/30+O(e^5)\)，有
\[
 \begin{aligned}
 T&=1-e^2/3+O_\eta(e^4),\qquad N=T\,\mathrm{Id}/3+O_\eta(e^4),\\
 m&=(2e^3/9)(1-4e^2/15)D+O_\eta(e^6),\\
 \overline{F_+}/F_-&=1+(2e^3/3)(1+e^2/15)D_z
                         +ie^5 B_0+O_\eta(e^6).                      \tag{10}
 \end{aligned}
\]
前两行中与单极配对的一次实部来自 \(e^2j_1(e)l\)，\(u_1\) 的一次像为纯虚，其他非零阶相互配对至多 \(O_\eta(e^6)\)。最后一行写 \(C_u=\langle u\cos(ez)\rangle,\ S_u=\langle u\sin(ez)\rangle\)，对 \(v\) 同理。则
\[
 \frac{\overline{F_+}}{F_-}
 =\frac{C_u+S_v+i(S_u-C_v)}{C_u-S_v+i(S_u+C_v)}.
\]
这里 \(C_u=j_0(e)+O_\eta(e^4),\ S_u=O_\eta(e^3),\
 S_v=e^2j_1(e)D_z+O_\eta(e^7),\ C_v=-e^5 B_0/2+O_\eta(e^7)\)。这也核对了虚部正号。

**二阶实矩。** 对任意实线性函数 \(b(\theta),h(\theta)\)，用同字母表示对应向量。纯角阶 \(U_i,V_j\) 对 \(e^3 L(b,h)\) 的贡献，暂不计 (7) 中各自的尺度，为
\[
 \tfrac12\langle\nabla_S(bh)\cdot(U_i\nabla_S V_j-V_j\nabla_S U_i)\rangle
   =\frac{j(j+1)-i(i+1)}{2}\langle b h U_iV_j\rangle .
\]
这是球上分部积分。同阶项全消，奇偶不同也消。取 \(h=l\)，则单极配四极给 \(3\langle blV_2\rangle\)，三阶配一次给 \(-5 e^2\langle bl^2 U_3\rangle\)。单极与四阶以上的配对因 \(bl\) 至多二次而为零。其他项均为 \(O_\eta(e^3)\)。故
\[
 3\langle blV_2\rangle-5e^2\langle bl^2 U_3\rangle
 = (D_b/3-b_z D_z)(1-e^2/3)+O_\eta(e^3),                              \tag{11}
\]
其中 \(D_b=b\cdot D,\ b_z=b\cdot d\)。同理取两次 \(z\)，得 \(B_0=-2/9+O_\eta(e^2)\)。

**复压力剩余量。** 直接用 (7)，
\[
 (P_v)_b=2e^3\langle b l V_2\rangle+2e^5\langle b V_2 V_3\rangle+O_\eta(e^6).
\]
四阶以上与 \(l\) 的配对为零，\(V_2^2,lV_3\) 配 \(b\) 由奇偶消失。对横向 \(b=x,y\)，(10)–(11) 给出
\[
 \frac{m_b-(P_v)_b}{e^5}
   =\frac{2}{135}D_b-\frac{10}3\langle b l^2U_3\rangle
                 -2\langle b V_2V_3\rangle+O_\eta(e).                \tag{12}
\]
纵向用 \(\Re Q_z=2m_z-2T-2(P_v)_z,\ \Im Q_z=2D_z/3+O_\eta(e^2)\)。代入 (3)、(10) 得
\[
 \begin{aligned}
 \mathcal D
 &=m_z-(P_v)_z-\tfrac23e^3D_z(1-4e^2/15)-e^5D_zB_0/3+O_\eta(e^6),\\
 \frac{\mathcal D}{e^5}
 &=\frac{2}{45}D_z-\frac{10}3\langle z l^2U_3\rangle
                  -2\langle z V_2V_3\rangle+O_\eta(e).               \tag{13}
 \end{aligned}
\]
第二行用 (11) 的纵向式。三阶系数完全相消，五阶中单独乘 \(D_z\) 的系数为 \(16/135-4/27+2/27=2/45\)。因此不能从原取定的光学缩放不满足复压力，直接推出其他光学缩放也不满足。

## 5　三项五次控制

在前十项零集，由 (8)–(9) 可用主零点替换其中十个控制，保留 \((\sigma_x,\sigma_y,\mu)\)。下列各式省略 \(o_\eta(1)\)，写 \(G_*=G|_{\alpha=\kappa=0}\)。有
\[
 D_z=15\eta\langle z^2 A^2\rangle+O(\eta^2)
      =\tfrac{11}7\eta+O(\eta^2),\quad D=O(\eta),\quad
 V_2=-5A/3+O(\eta),\quad V_3=-\tfrac{\eta}3\Pi_3(G_* A)+O(\eta^2).
\]
\(U_3=O(1)\)，故 (12)–(13) 中含 \(l^2\) 的项均为 \(O(\eta^2)\)。对 \(b=x,y\)，
\[
 \langle b V_2 V_3\rangle
 =\tfrac{5\eta}{9}\langle A\Pi_3(bA)G_*\rangle+O(\eta^2)
 =\tfrac{5\eta}{9}\sigma_b\langle J_b^2\rangle+O(\eta^2).
\]
因为 \(bA\) 仅有一、三阶，\(\Pi_5[A\Pi_3(bA)]=\Pi_5(b A^2)=J_b\)，其余配对由奇偶或次数为零。

对纵向，只需 \(V_3\) 的轴对称 \(P_3(z)\) 系数。由
\[
 \langle P_3 z A^2\rangle=2/35,\quad
 \langle P_3 P_5 A\rangle=10/231,\quad
 \langle z A P_3\rangle=3/35
\]
（代入 Legendre 多项式积分），此系数为
\(-\eta(2/15+10\mu/99)+O(\eta^2)\)。故
\[
 \frac{2}{45}D_z-2\langle zV_2V_3\rangle
 =\eta\left[\frac{22}{315}-\frac27\left(\frac2{15}+\frac{10}{99}\mu\right)\right]
      +O(\eta^2).
\]
最终以 \(\eta e^5\) 除 (4) 的后两横项和 (3) 的纵项，得到
\[
 \left(\frac{m_x-(P_v)_x}{\eta e^5},\
       \frac{m_y-(P_v)_y}{\eta e^5},\
       \frac{\mathcal D}{\eta e^5}\right)
 =
 \left(-\frac{10}{9}\langle J_x^2\rangle\sigma_x,\
       -\frac{10}{9}\langle J_y^2\rangle\sigma_y,\
       \frac2{63}-\frac{20}{693}\mu\right)
       +O(\eta)+o_\eta(1).                                           \tag{14}
\]
主零点 \((0,0,11/10)\) 简单。顺带，原 486 奇扰动含 \(P_5(x)\) 而无 \(P_5(z)\)，其 \(P_5(x)\) 与 \(P_3(z)A\) 正交，故纵向主项为 \(2/63\)。这一纵向计算只用八实矩，未用 \(E_b=0\)。这只针对原 486 球孔在局部控制盒内的谱及八实矩联合零集，先取充分小的固定正 \(\eta\)，再取充分小的正 \(e\)。在该集上任意非零共同复缩放均不能使纵向复压力和光学同时成立。式 (5) 调整的正是这一缺项。

## 6　正尺度回收和内件去对称

围绕 (14) 主零点选小三维闭盒，另取 (9) 的十维闭盒及 486 的三维 \(s\) 闭球。各自主部在相应边界与零的距离为正。先选小固定 \(\eta>0\)，再选小固定 \(e>0\)，使三组误差在各自适用的闭集上小于对应边界间距。\(F_-=1+o_\eta(1)\) 在谱零集上一致，因而 (3) 的 \(\mathcal D\) 已有定义，尚无需除 \(Q_z\)。将十项及末三项在闭谱零集上的实际连续残差按 Tietze 定理延到全乘积，Schur 三项原本就定义在全乘积。

1. 先仅将末三项直线同伦到 (14) 的仿射主部。联合零点必须仍在谱零集且前十项精确为零，故可用 (14)。三个因子边界分别由谱估计、(9)、(14) 避零。
2. 再将前十项直线同伦到 (9)，这次联合零点仍须在谱零集，已足够。末三项保持主部。
3. 最后把 Schur 补同伦到实心补，再到 \(-4\pi R^2c^2s\)，边界仍均避零。终点为三个独立简单主零点的乘积，十六维度为 \(\pm1\)。

故原方程有联合零点。这里的顺序允许 (14) 只在前十项精确成立时使用，也无需对穿孔后的二重根选光滑单值分支。在联合零集上 \(\Re Q_z=-2+o_\eta(1)\)，\(\Im Q_z=O(\eta)+o_\eta(1)\)。取 (3) 的 \(\gamma\)，则 (1) 和光学全部成立。由 (7) 的精确均值，\(S_I q(0)=e\,e^{ie}\) 在缩放前成立，\(|\gamma|\asymp e^{-2}\)，缩放后中心模可任意大。

最后固定上述两个正尺度，把内体支撑函数改为
\(e[1+\delta(P_7(x)+P_9(y)+P_{11}(z))]\)。
任意充分小 \(\delta>0\) 保持严格凸、解析、正间距，并使内件也无对称。固定尺度的变域连续性及 486 §6 的单件谱间隙论证适用。具体地，在含 \(\delta=0\) 的联合闭谱零集上用拉回坐标选同一法导基。将 (2) 中的 \(F\) 定义为实际远幅除以 \(-e^2\)，将 \(P,Q,P_v,L\) 改用相应实际壁积分除以 \(4\pi e^4\)，\(E_b\) 用 \(\int n_b u v/(4\pi\eta e^4)\)。这样 (3)、(4) 与 (1) 的代数关系不变。各选基分母和 \(F_-\) 的非零性由紧性保持。把残差在含 \(\delta\) 的乘积上一次延出，在零端仍有相同度，因为谱零集上数值完全相同。若有趋零的 \(\delta\) 产生边界联合零点，紧性将给出零端边界联合零点，矛盾。故小正 \(\delta\) 仍有解，\(Q_z\ne0\) 和缩放后中心模的预定严格下界同样保留。

两单件在一的 Dirichlet、Neumann 缺谱及辐射独立性用 486 §6。外件实心相邻两根严格低于穿孔后同序号的两根，其他根在固定 \(\eta\) 的孤立窗外。内件小尺度缺谱。若内壁一列的辐射为零，单层外零、内零，跳跃及夹层 Cauchy 唯一性使原列为零。另一方面，若缩放后的内壁有真实复零迹，内件 Dirichlet 缺谱将给 \(S_I(\gamma q)=p\) 于内体，与中心模下界大于一矛盾。

## 7　单独检查零阶投影

中心失配能否定完整复迹。仅靠该点并不能否定 [451 的零阶投影](work-451.md)。对后者在球孔联合零集上取未缩放的 \(q\) **自身**作双线性测试，记两壁荷 \(q_O,q_I\)。对每个在外件内部解方程且光滑到壁的 \(g\)，夹层 Green 公式给
\(\int_{\partial O}q_Og=\int_{\partial I}q_Ig\)。
这适用于 \(p\) 及 \(S_Oq_O\)。夹层表示给内体中 \(S_Oq_O=S_Iq_I\)，迹连续，故
\[
 \begin{aligned}
 (4\pi e^2)^{-1}\int_{\partial O}q_O\,S_Oq_O
   &=\langle q_I S_Iq_I\rangle=e+O_\eta(e^2),\\
 (4\pi e^2)^{-1}\int_{\partial O}q_O\,p&=F_-=1+o_\eta(1).
 \end{aligned}
\]
第一式用 \(q_I=1+O_\eta(e^2)\) 和球面常数荷的静单层值 \(e\)，核的动态修正积分为 \(O(e^2)\)。第一行乘 \(\gamma\) 后模为 \(e^{-1}\) 量级，第二行为一量级。故此荷已在零阶失败。按两个严格分离的模界选尺度，§6 同一紧性论证保持到小正 \(\delta\)。再对 \(S_O(\gamma q_O)-p\) 的内侧二阶导数矩求迹，得负的零阶差，故不可能通过完整内导数矩。这一论证只淘汰构造给的缩放，未淘汰同个二重空间中任意另选的复列。

**适用边界。** 构造在同一对固定正距的原壁、同一份实际夹层列及同一次复缩放上通过 (1) 和光学。只实现有限项积分约束，未实现纯束激发的真实声软荷。没有从这些反查推出一般固定 N 对都失配，也未声称完成原题。
