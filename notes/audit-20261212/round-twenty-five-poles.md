# 第二十五轮　用两条轴线上见到的壁值和梯度检验远场

[总双次数三的对照模型](round-twenty-five-model.md) · [复运动刚性](round-twenty-five-motion.md) · [秩检验](round-twenty-five-rank.md) · [英文两极提案](../../experiments/danus/signed-runs/round25-poles/proposal.json)

## 1　只看三个方位分量

取任意非空有界连通光滑声软障碍物，外域连通。选任意**实**原点和正交标架，除去平移入射产生的常相位。固定 \(k>0\) 和同一实单位入射方向 \(d\)。记总场 \(P+s\) 在壁上为零，其中 \(P=e^{ikd\cdot x}\)，\(s\) 是 Sommerfeld 出射修正，采用
\[
                     s(r\omega)=e^{ikr} A(\omega)/r+O(r^{-2}).
\]
以第三轴为方位角轴，写 \(\omega_\pm=\omega_1\pm i\omega_2\)，\(\Pi_m\) 为方位 Fourier 投影，故 \(\omega_+\) 属于 \(+1\) 模。

[Danus 事实 db88ad62dbc0980d](../../experiments/danus/signed-runs/round25-poles/db88ad62dbc0980d.md) · [独立核验 70de637ffcbdb09e](../../experiments/danus/signed-runs/round25-poles/verification.json)

若
\[
           \Pi_0 A=C\ne0,\quad \Pi_{-1}A=0,\quad
           \Pi_1A=(a+b\omega_3)\omega_+,
\]
记 \(R=|C|,\ K=kR,\ t=1/K\)，则必有
\[
              \boxed{|a|^2(1+t^2)>|b|^2(1+3t^2+9t^4).}                \tag{1}
\]
特别地 \(|b|\ge |a|\) 全部排除，包括两项都为零。交换 \(\omega_+,\omega_-\) 并交换两个方位模，条件不变。所有更高正负方位模均不受此假设限制。这里的 \(C\) 是**逐纬度的常数平均**，只知道全实球上的一个平均数不足以应用。

## 2　沿实轴延拓，确定两个半径

只在足够大的球外作旋转投影。在那里旋转整个圆都位于外域。Helmholtz 方程和出射条件都与投影相容，投影后的远场是同一方位分量。记
\[
    g(x)=\frac{e^{ik|x|}}{|x|},\qquad T_j=\frac{\partial_j}{ik},\qquad
    T_+=T_1+iT_2 .
\]
每个 \(T_j\) 在远场上乘 \(\omega_j\)。由 Rellich 引理，在大球外有
\[
      \Pi_0s=Cg,\qquad \Pi_{-1}s=0,\qquad \Pi_1s=(a+bT_3)T_+g.
\]
在轴点 \(\sigma r e_3,\ \sigma=\pm1,\ r>0\) 处，值与轴导只读第零模。两个横导只读正负第一模，因为横向一次式由 \(x_1\pm i x_2\) 张成。由此得到的各个值和导数恒等式是实变量 \(r\) 的解析恒等式，沿着从无穷远到第一次遇见闭障碍物之前的轴段成立。无需把方位展开本身延至球内。

若一侧在正半径上从未碰壁，沿该侧到原点有 \(|s|=|C|/r\to\infty\)。原点只能是外域点或光滑壁点，均与有界性矛盾。因此每一侧都有初次遇壁点，轴向公式由外侧光滑极限传到该点。壁上 \(s=-P\) 的模为一，故两点恰在 \(\pm R e_3\)，而且
\[
                   C=-R e^{-iK(1-\sigma d_3)},\qquad Kd_3\in\pi\mathbb Z. \tag{2}
\]
若 \(d=\pm e_3\)，取同向一侧得 \(C=-R\)。但在该极点 \(A(d)=C\)，与真出射符号下的光学恒等式
\[
                     4\pi\Im A(d)=k\int_{S^2}|A|^2>0                 \tag{3}
\]
矛盾。该式见[事实 01df25841d4c2bac 的第 5 步末](../../experiments/danus/signed-runs/round25-eigen/01df25841d4c2bac.md)，通量计算只用一个障碍物。故 \(d_1-i d_2\ne0\)。

## 3　壁上的实法向与两个一阶方位模

在两处遇壁点令 \(h_\sigma=\partial_1s/s\)。缺失负第一模给 \(\partial_2s/s=i h_\sigma\)。轴上
\[
 \partial_1T_+g=\frac{g'(r)}{ikr},\qquad
 \frac{\partial_1T_+g}{g}\bigg|_{R}=\frac{1+it}{R},\qquad
 \frac{T_3\partial_1T_+g}{g}\bigg|_{\sigma R e_3}=
                    \frac{\sigma(1+3it-3t^2)}{R}.
\]
所以
\[
         h_\sigma=\frac{a(1+it)+\sigma b(1+3it-3t^2)}{CR}.           \tag{4}
\]
另一方面，\(W=\nabla s/s-ikd=\nabla(P+s)/s\) 在遇壁处为实法向的复倍数。第三分量
\[
                   L_\sigma=\sigma(ik-1/R)-ikd_3
\]
的实部为 \(-\sigma/R\)，必不为零。故 \(W/L_\sigma\) 是实向量。由
\[
 W_1+iW_2=-ik(d_1+i d_2),\qquad
 W_1-iW_2=2h_\sigma-ik(d_1-i d_2)
\]
和这两项各除以 \(L_\sigma\) 后互为共轭，得到
\[
 h_\sigma=ik(d_1-i d_2)\frac{\Re L_\sigma}{\bar L_\sigma}
          =\frac{ik(d_1-i d_2)}{1+iK(1-\sigma d_3)}.                \tag{5}
\]
于是 \(\Re(h_+\bar h_-)>0\)，因为乘积分母实部为 \(1+K^2(1-d_3^2)>0\)，分子实且正。将式 (4) 算出的同一实部乘 \(|CR|^2\)，正好给出式 (1) 左侧减去右侧。这一论证还说明两极不能是零法导点。

## 4　单个加权单项式的所有整函数复合

设 \(\Phi\) 为任意整函数，\(p\ge0,\ q\ge1\) 为整数。以下形式不可能是真实的 \(A\)，
\[
                       A=\Phi\!\left((1\pm\omega_3)^p\omega_\pm^q\right).   \tag{6}
\]
两个符号可独立选，反射实坐标可化成全取正号。[英文扩展提案](../../experiments/danus/signed-runs/round25-powers/proposal.json) · [Danus 事实 524c7dd73aa1f19f](../../experiments/danus/signed-runs/round25-powers/524c7dd73aa1f19f.md) · [独立核验 5a18d7747ecacbcb](../../experiments/danus/signed-runs/round25-powers/verification.json)

若 \(p=0\)，向量 \(b=e_1+i e_2\) 满足 \(b\cdot b=0\)，而 \((b\times\omega)\cdot\nabla A=0\)。这与[单体复运动刚性 6c77869bf7961e37](../../experiments/danus/signed-runs/round25-motion/6c77869bf7961e37.md)要求 \(b\) 为实单位 \(d\) 的非零复倍数矛盾。以下假定 \(p\ge1\)。

### 4.1　零方位平均时在原点的发散

若 \(C=\Phi(0)=0\)，则 \(s\) 沿正第三轴由远区到第一处遇壁点恒零。壁上 \(s=-P\) 不容许此事，所以包含原点的整条闭射线都在外域。若 \(\Phi\) 恒零，直接与 Rellich 及壁值矛盾。否则取首个非零项 \(c w^n\)，记 \(m=qn,\ l=pn\)。投影至 \(m\) 模给
\[
                       \Pi_m s=c(1+T_3)^l T_+^m g
\]
于大球外。沿轴求 \((\partial_1-i\partial_2)^m\) 只读该模，所以导数恒等式沿轴延到任意 \(r>0\)。

写 \(\xi=x_1+ix_2,\ \eta=x_1-ix_2,\ G(v)=e^{ik\sqrt v}/\sqrt v\)，则
\[
             T_+^m g=(2/(ik))^m \xi^m G^{(m)}(r^2+\xi\eta)
             \qquad(x_3=r>0).
\]
指定的横导在轴上取出非零常数乘 \(G^{(m)}(r^2)\)。后者首项来自 \(v^{-1/2}\)，为非零常数乘 \(r^{-1-2m}\)。再施加 \((1+T_3)^l\)，最高轴导使极阶增加 \(l\)，没有低项能消去。与原点处光滑性矛盾。

### 4.2　非零平均时确定入射纬度

设 \(C\ne0\)。若 \(q\ge2\)，两个第一模都缺失，式 (1) 排除。若 \(p=q=1\)，正第一模为 \(\Phi'(0)(1+\omega_3)\omega_+\)，也违反式 (1)。余下 \(p\ge2,\ q=1\)。

式 (2)、(3)、(5) 仅用到常数平均与缺失负第一模，仍成立。记 \(z=i/K,\ c=\Phi'(0)\)。在大球外投影到正第一模得到 \(c(1+T_3)^pT_+g\)。轴上先求横导再实解析延拓给
\[
 \begin{aligned}
 h_\sigma&=c A_\sigma/(CR),\\
 A_\sigma&=\sum_{j=0}^p\binom pj(1+\sigma)^{p-j}\sigma^j
                     (j+1)!\,z^j[1+(j+2)z/2].
 \end{aligned}                                                       \tag{7}
\]
计算中 \(\partial_1T_+g=e^{ikr}(r^{-2}+i r^{-3}/k)\)，去掉指数后 \(1+T_3\) 变为 \(1+\sigma+\sigma(ik)^{-1}\partial_r\)。由式 (5) 得 \(c\ne0\)，且
\[
          \frac{A_+-A_-}{A_++A_-}=\frac{iKd_3}{1+iK}.                 \tag{8}
\]
分母由式 (5) 非零。两边乘 \(1+iK\) 取实部，给出关于 \(K\) 的有理系数有理式为零。该式不恒为零，因为 \(K\to\infty\) 时 \(A_+\to2^p,\ A_-=O(K^{-p})\)，乘完后的实部趋向一。故 \(K\) 为代数数，式 (8) 又给 \(d_3\) 为代数数。利用式 (2) 和 \(\pi\) 的超越性，得到 \(d_3=0\)，于是 \(A_+=A_-\)。

### 4.3　光学上界与交错系数

取球面概率面积 \(d\mu\)，记
\[
  w=(1+\omega_3)^p\omega_+,\qquad F=A/C=\sum_{j\ge0} c_j w^j,\quad c_0=1,\qquad
  M=\int |F|^2d\mu=1+\sum_{j\ge1}|c_j|^2m_j.
\]
最后一式用方位正交，其中 \(m_j=\int|w|^{2j}d\mu\ge m_1^j\)。直接积分得
\[
       m_1=\tfrac12\int_{-1}^1(1+v)^{2p}(1-v^2)\,dv
           =\frac{4^{p+1}}{(2p+2)(2p+3)}\ge\frac{32}{21}.
\]
由于 \(d_3=0\)，有 \(|w(d)|=1\)。利用式 (3) 与 Cauchy–Schwarz，
\[
 K\le\frac{|F(d)|}{M}
       \le\frac{1+\sqrt{(M-1)\,21/11}}{M}
       \le\frac{1+\sqrt{32/11}}2.
\]
最后对 \(\sqrt{M-1}\ge0\) 取最大值。因此 \(x=2K,\ u=x^2\) 满足 \(0<u<15/2\)。

令 \(n=p+1\)。式 (7) 整理为
\[
 \begin{aligned}
 A_+&=\sum_{j=0}^{p+1}2^{p-j}(j+1)!\binom{p+1}j z^j,\\
 A_-&=(-1)^p(p+1)!z^p[1+(p+2)z/2],\\
 \frac{2(A_+-A_-)}{n!z^n}&=E_n(2/z),\qquad
 E_n(W)=\sum_{l=0}^n(n+1-l)\frac{W^l}{l!}-(-1)^{n-1}(n+1+W).
 \end{aligned}
\]
因 \(2/z=-ix\) 且系数实，若 \(A_+=A_-\)，则 \(E_n(ix)=0\)。

若 \(n\ge3\) 为奇数，实部自 \(-(n-1)u/2\) 起交错，后续绝对值之比至多 \(u/12<1\)，故严格负。若 \(n\) 为偶数，则
\[
 \frac{\Im E_n(ix)}x=(n+1)-(n-2)u/6+(n-4)u^2/120-(n-6)u^3/5040+\cdots
\]
按原多项式的次数截断。\(n=4\) 时为 \(5-u/3>0\)。\(n\ge6\) 时，上式至少为写出的四项之和，因剩下各个正负项对均非负。四项之和又至少为
\[
              (n+1)(1-u/6+u^2/120-u^3/5040)+u/2-u^2/24>0.
\]
括号中的三次式在 \([0,15/2]\) 上递减，右端点仍为正。两种奇偶性都与式 (8) 的要求冲突，证明式 (6) 的排除。

## 5　尚未解决的部分

上述检验只在**实中心**下得到物理轴线与壁的相遇。未把任意复指数平移吸收到实坐标。一般原始双次数 \((1,2)\) 或 \((2,1)\) 的输运关系还没有归约为式 (6)。例如，把 \((1+\omega_3)^p\omega_+^q\) 改成两条一般仿射线性形式的幂积，方位平均可能随纬度变化，沿轴的散射场便未必是单极子。本稿不证明一般声软单波唯一性。[PolarOpticalBound](../../InverseScattering/PolarOpticalBound.lean) 在给定矩估计和光学不等式后验证了 \((2K)^2<15/2\)，并验证了偶数情形四项下界及奇数情形两项上界的严格符号。[三条公理检查](../../experiments/devcloud/20261212T183028Z-e53c8d02/lean-target-axioms.log)只含标准三项。沿轴延拓、光学定理、代数性、级数恒等式和余项估计仍为书面证明。
