# 第 951 轮　平面波与共轭荷内场的共同乘子，完整漂移的切向核

[同轮短证](mixed-951.md) · [737 消元](rank-737.md) · [738 轴分类](axis-738.md) · [411](drift-411.md) · [718](walls-718.md)

## 一　命题

沿用同轮记号。\(T=\bar p+(S^+-S^-)\bar q\) 是整解，内值等于 \(S^+\bar q\)，外域
\[
                         T=\bar U+S^+\bar q .
\]
若复函数 \(h\) 在某一小球使 \(ph,Th\) 同为 Helmholtz 解，则 \(h\) 为常数，或真件绕某一平行入射的实轴旋转不变，且在避轴小球
\[
                       h=C+D\theta
\]
为相应方位角的仿射函数。若 \(h\) 在整个原件内部单值且两积都解方程，则即使轴对称也只能为常数。本定理允许小球在原件内部，商的两列并非互为共轭。以下重算双相首项，尤其不能把 738 的模平方行列式照搬到这一问题。

## 二　局部有限维性

取 \(d=e_z,\ R=T/p,\ D_\perp=(\partial_x,\partial_y)\)。在 \(R_z\ne0\) 处置 \(a=D_\perp R/R_z\)。相减得
\[
 \mathscr T h=(\partial_z+a\cdot D_\perp)h=0,\qquad
                \Delta h+2ik h_z=0 .
\]
按 [737 §二](rank-737.md) 得三行水平约束
\(G_j:D_\perp^2h+C_j\cdot D_\perp h=0\)（\(j=0,1,2\)），起始
\[
         G_0=I+aa^t,\qquad C_0=-2ik a-\partial_z a+(a\cdot D_\perp)a .
\]
其余两行对前行用 \(\mathscr T\) 并以第一式消掉运输导数。此处双线性，不取 Hermite 共轭。

取柱坐标 \(\rho,\theta,z\)，\(r=|x|,\ t=z/\rho,\ s=\rho/r,\ c=z/r,\ n=x/r\)。远处
\[
    T=\bar p+r^{-1}\sum_{\sigma=\pm} e^{i\sigma kr} A_\sigma(n)
        +O(r^{-2}),\qquad
    W_\sigma=s A_\sigma(n)e^{i\phi_\sigma},\quad
    \phi_\sigma=k(z+\sigma r).
\]
\(A_-=\overline{A(n)}\) 为真实负相幅，\(A_+=-\overline{A(-n)}\)，二者均不恒零。在 \(sc A_+A_-\ne0\) 的小方向矩形工作，所有展开可在固定有限阶微分。置 \(p_\sigma=\sigma s,\ b_\sigma=1+\sigma c,\ \alpha_\sigma=-p_\sigma W_\sigma/2\)。每点先用固定直角标架微分，再令 \(e_x=e_\rho,\ e_y=e_\theta\)。由
\(R=e^{-2ikz}(1+\rho^{-1}\sum W_\sigma+O(\rho^{-2}))\)
得 \(a_x=\rho^{-1}\sum\alpha_\sigma+O(\rho^{-2})\)，\(a_y=O(\rho^{-2})\)。

对每个相位，第一导行 \((G_{1,xx},C_{1,x})\) 的首项为
\[
        \rho^{-1}\alpha_\sigma(-2ikp_\sigma,\ 4k^2 b_\sigma).
\]
确实 \(C_1\) 的一次项来自 \(\partial_z C_0-\Delta_\perp a\)，系数为
\(k^2[b_\sigma(2+b_\sigma)+p_\sigma^2]=4k^2 b_\sigma\)。第二导行相应乘 \(ik b_\sigma\)。两个导行带 \(y\) 的项均为 \(O(\rho^{-2})\)。取三列 \(h_{yy},h_{xx},h_x\) 的行列式为
\[
               8 k^4 c s^3 W_+ W_- /\rho^2+O(\rho^{-3}).             \tag{1}
\]
\(W_+W_-\) 不是模平方，但模长在闭小矩形上有正下界。将两导行各乘 \(\rho\)，逆阵及一阶导数有界。于是
\((h_x,h_{xx},h_{yy})=L h_{xy}+M_* h_y\)，其中 \(L,M_*=O_{C^1}(\rho^{-1})\)。如 [737 §四](rank-737.md) 对三式分别沿 \(y,y,x\) 微分，含 \(h_{yy}\) 的项代回，得到关于 \(h_{xy},h_{xxy},h_{xyy}\) 的 \(I+O(\rho^{-1})\) 阵。因此所有水平一二阶导数均由 \(h_y\) 决定，其余比值 \(O(\rho^{-1})\)。进而 \(\nabla h,\nabla h_y\) 都由 \(h_y\) 决定。

这些是以 \(p,T\) 有限阶导数为系数的有理恒等式。每一枚固定标架的好子式清分母后在实空间解析，非恒零。故在任意开集都可缩到好球，解由 \(h,h_y\) 的一点值确定，复维数至多二。到远处只传系数，不假设 \(h\) 已有全局延拓。

## 三　找出轴

若有非恒定局部解，按 [738 §二](axis-738.md) 得三个解析商
\[
  E=h_\rho/h_\theta,\quad J=h_z/h_\theta,\quad M=h_{\theta\theta}/h_\theta .
\]
说明换标架的细节。在好球先冻结直角标架，若非恒解在好点 \(h_y=0\)，由齐次一阶组和唯一延拓该解恒定。故逐点再将标架代为柱标架得到的商在一个开集确为解的比值，\(h_{\theta\theta}=\rho^2h_{yy}-\rho h_x\)。相关子式用旋转后的标架也在去轴空间为非零解析芽，因为 (1) 在远锥成立。故清分母后下列相容式传到远锥。
\[
\begin{aligned}
 E_z-J_\rho&=E_\theta J-J_\theta E,\qquad
 J=-a_\rho E-a_\theta/\rho,\\
 M_\rho&=\partial_\theta(E_\theta+EM),\qquad
 M_z=\partial_\theta(J_\theta+JM),\\
 0&=E_\rho+E(E_\theta+EM)+E/\rho+J_z+J(J_\theta+JM)+M/\rho^2+2ikJ .
\end{aligned}                                                       \tag{2}
\]
\(a_\rho,a_\theta\) 为单位标架分量。由 (1) 首项为单个可逆 Laurent 单项式，第二阵首项为单位阵，各阶系数都是两快相的有限 Laurent 多项式。写
\[
 E=\rho^{-2}e_2+\rho^{-3}e_3+\cdots,\quad
 J=\rho^{-3}j_3+\cdots,\quad M=m_0+\rho^{-1}m_1+\cdots .
\]
其中
\[
         j_3=\tfrac12\sum_\sigma
                   (p_\sigma e_2 W_\sigma+\partial_\theta W_\sigma/(ik)).
\]
记 \(P=k\sum b_\sigma\partial_{\phi_\sigma},\
Q=k\sum p_\sigma\partial_{\phi_\sigma}\)。于是
\(\partial_z=P+\rho^{-1}\partial_t,\
\partial_\rho=Q+\partial_{\rho,\rm slow}-t\rho^{-1}\partial_t\)。
先固定 \(c\) 无理，随 \(\rho\) 趋无穷可在两相环面稠密回归，故逐阶比较所有字符有效。再以慢参数连续性补齐有理值。

第一式 \(-2\) 阶给 \(Pe_2=0\)，故 \(e_2\) 无快相，末式同阶给 \(m_0=0\)。第一式 \(-3\) 阶给 \(Pe_3+\partial_t e_2=Qj_3\)，平均得 \(\partial_t e_2=0\)。\(M_z\) 的 \(-1\) 阶及 \(-2\) 阶平均得 \(Pm_1=0,\partial_t m_1=0\)，故 \(M_\rho\) 的 \(-2\) 阶平均给 \(-m_1=e_2''(\theta)\)。最后一式 \(-3\) 阶为
\[
                   Qe_3+(P+2ik)j_3-e_2+m_1=0 .
\]
故 \(e_2=m_1\)，且两个单相系数满足
\(ik(p_\sigma^2/b_\sigma+b_\sigma+2)j_{3,\sigma}=4ik j_{3,\sigma}=0\)。
于是 \(e_2=c_0\cdot e_\theta\)（暂为复水平向量），
\[
                  \partial_\theta A_\sigma=-ik p_\sigma e_2 A_\sigma.
\]

对负相幅，对应复系数角导 \(X_{c_0}=(e_z\times(x-c_0))\cdot\nabla\) 消去 \(\bar U\) 的负相远幅，角解析性、入射 Rellich 与唯一延拓给 \(X_{c_0}\bar U=0\) 于原件外域。在稠密的 \(q\ne0\) 壁点有 \(X_{c_0}\cdot\nu=0\)。虚部是全壁相切的常平移，只能为零。故轴心实，整件在相应旋转流下不变。由真束不变性，\(q,T,p\) 同轴不变，局部 \(1,\theta_{c_0}\) 都是乘子，于是由维数二上界得全分类。若乘子在整个原件内单值，取其内部完整非退化纬圈，\(X_{c_0} h\) 在局部是常数且全内域解析，积分一周即为零。命题得证。

## 四　漂移切向

取 \(F_1=Sa,F_2=Sb,\ H=S f,\ K=S g\)，即使 \(f,g\) 复值也有
\[
   \frac{2(F_1 H+F_2 K)}p=H-iK+T\frac{H+iK}{p}.
\]
任一 \(M\) 满足 \(\mathcal D_d M=0\) 等价于 \(M/p\) 解 Helmholtz 方程。因此若交叉项通过完整漂移，则 \((H+iK)/p\) 是前述乘子，内域单值，故 \(H+iK=Cp\)。由跳跃得 \(f+ig=Cq\)。反向也成立。取实 \(f,g\)，核恰为真实两列的共同缩放和转基；取复 \(f,g\) 且原交叉项恒零，再得 \(H-iK=-CT\)，故 \((f,g)=C'(-b,a)\)，\(C'\in\mathbb C\)。

于是对 [718](walls-718.md) 的实装配空间，只要真实两列已在其中，411 的**秩二正半定矩阵流形**上的漂移映射微分，在模掉总尺度后单射。用 \(aa^\top+bb^\top\) 的变分，转基方向给零矩阵；完整切向零还剩缩放方向。没有假定重数二。不涵盖加新正块的整个半正定锥切锥，也没有从任意两域推出此种矩阵不存在。适用任意光滑真壁及任意内部频率，包括共振。

**证据。** 两条推导分别由主线及独立 AI 对比核算，特别核算双相符号、可能的复轴心、纬圈单值性和任意荷。依赖的解析远区展开与消元为纸笔证明，无外审。

[远端 Lean 记录](../../experiments/devcloud/README.md) 核验 (1) 首项的双相行列式、单相消元和极化三步。快相展开、微分消元、复轴心的实性和散射结论未作形式化。
