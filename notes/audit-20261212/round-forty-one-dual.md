# 第四十一轮　从近零解提取实方向，直接构造严格正定证书

[精确半正定检验和完整量词](round-forty-one-cross.md) · [零位移的反向检查](round-forty-one-zero.md)

**两个不同的问题。** 第一，如果求得的半正定解只有近零成本，是否一定存在一条接近可行的实方向，即使半正定矩阵有许多极小特征值？第 2 至 4 节给出肯定的定量答案。第二，什么情况下可以直接写出严格证书，排除一个固定几何上所有实方向？第 5 至 7 节给出从角向展宽和一根轴的法向载荷出发的构造。两部分均允许辐射映射有核，均不需要预选相位平面。

## 1　固定输入

使用[事实 aa5b8f07c45e8026](../../experiments/danus/signed-runs/round41-cross/aa5b8f07c45e8026.md)的设定。\(k>0\)，两个不同的三维有界连通光滑声软实体，外域各自连通。原题仍是同一束 \(e^{ikd\cdot x}\)，\(d\) 实单位，总场取零 Dirichlet 值、散射修正出射，按 \(e^{ikr}/r\) 归一的完整复远场相同。设公共外域的无界分支为 \(G\)，\(K=\mathbb R^3\setminus\overline G\) 连通，且无暴露共同开片。在[两壁完整拼接](round-thirty-eight-assembly.md)得到的复空间 \(E\simeq\mathbb C^m\) 上计算，\(m>0\) 为完整拼接维数。

任选一张原壁 \(\Gamma=\partial D\)，法向指向实体外部。以 \(q_z\) 为坐标 \(z\) 产生的完整壁密度，\(f_z=S_D^+q_z|_D\) 为对应的内侧单层场。记
\[
   P=\nabla/(ik),\qquad Bz=\mathcal R\gamma f_z,\qquad
               T_jz=\mathcal R\gamma P_j f_z .
\]
\(\gamma\) 表示内侧值迹。可取 \(\mathcal R=-G_D\)，其中 \(G_D\) 把出射 Dirichlet 数据送到远幅，读数可限于任意开角窗或主稿中分离各列空间的采样。也可直接取 \(\mathcal R=I\) 用壁面面积 \(L^2\) 范数。置
\[
 M=B^*B+\sum_j T_j^*T_j\succ0,\qquad K_j=B^*T_j+T_j^*B,\qquad
 \|z\|_M^2=z^*Mz .
\]
令 \(X,Y_j\) 为厄米矩阵，考虑
\[
 H_X=\begin{pmatrix}
 X&Y_1&Y_2&Y_3\\Y_1&X&0&0\\Y_2&0&X&0\\Y_3&0&0&X
 \end{pmatrix}\succeq0,\quad
 \operatorname{Tr}(MX)=1,\quad p=1-\sum_j\operatorname{Tr}(K_jY_j).
\]
真实匹配给出 \(p=0\)。证书是一个 \(4m\) 阶厄米正定矩阵 \(Z\)，满足
\[
                \sum_{i=0}^3 Z_{ii}=M,\qquad Z_{0j}+Z_{j0}=-K_j.       \tag{1}
\]
由于 \(\operatorname{Tr}(ZH_X)=p\)，若 \(Z\succeq c\,\operatorname{diag}_4(M)\)，则 \(p\ge4c\)。这里 \(\operatorname{diag}_4\) 表示四个相同对角块。

## 2　近零成本迫使体内出现近似一阶方程

取 \(\mathcal U=\{f_z\},\ \mathcal W=\mathcal U+\sum_jP_j\mathcal U\)，用体积 \(L^2(D)\) 范数。记
\[
 \begin{gathered}
 a=\min_{\|z\|_M=1}\|f_z\|_D>0,\qquad
 A=\max(1,\sqrt3\,\|P:\mathcal W\to L^2(D)^3\|),\qquad
 R=\max_{\bar D}|x|,\\
 b=\max_{1\le j\le3}\ \sup_{0\ne h\in\gamma(\mathcal U+P_j\mathcal U)}
                  \frac{\|h\|_{L^2(\Gamma)}}{\|\mathcal R h\|},
 \qquad H=\max\{1,(b/a)\sqrt{2/k+5R}\},\\
 C=4+16 e^4 m A^{2m-1}.
 \end{gathered}
\]
\(a>0\) 来自内场单射性。\(b\) 在三个分离读数的有限维迹空间上有限，直接用壁面时取 \(b=1\)。这些常数可随几何而变。

**提取界。** 设 \(r=\operatorname{rank}X\)。存在非零 \(z\in\operatorname{ran}X\) 和实单位方向 \(d\)，使
\[
              \boxed{\quad
  \frac{\|(P-d)f_z\|_D}{\|f_z\|_D}
                \le (1+A)C H^{1/(2r)}p^{1/(8r)}.\quad}                \tag{2}
\]
不需要对 \(X\) 的最小正特征值作任何下界假设。误差是一个内场在**同一**实方向上的残差，而非对三个坐标分别选取一个组合。

### 2.1　壁面误差

按[主稿第 3 节](round-forty-one-cross.md)分解
\[
 X=C_0 C_0^*,\qquad Y_j=C_0 D_j C_0^*,\qquad
       D_j^*=D_j,\quad E_0=I-\sum_jD_j^2\succeq0,
\]
其中 \(C_0\) 满列秩 \(r\)。将 \(C_0\) 的列对应的内场排成一行 \(f\)，置 \(e_j=P_j f-f D_j\)。矩阵、向量的 \(L^2\) 范数均对全部分量取平方和。由
\[
          p=\sum_j\|T_j C_0-BC_0D_j\|_{\rm HS}^2+
                             \|BC_0 E_0^{1/2}\|_{\rm HS}^2
\]
得到
\[
 \begin{aligned}
   \|f\|_D&\ge a,\qquad \|f\|_\Gamma^2+\|P f\|_\Gamma^2\le b^2,\\
   \|e\|_\Gamma^2+\|f E_0^{1/2}\|_\Gamma^2&\le b^2 p .
 \end{aligned}                                                        \tag{3}
\]

### 2.2　保留全部边界项的 Rellich 等式

置 \(E'=ik e\)，\(B_0=\Re\int_\Gamma(\partial_\nu f)f^*\)。按主稿取
\(J_\ell^{(j)}=\Im[(\partial_\ell f)D_j f^*]\)。不再将边界误差置零。由 Green 公式、无散度守恒流和三维应力张量分别得到
\[
 \begin{aligned}
   \|\nabla f\|_D^2&= k^2\|f\|_D^2+B_0,\\
   k\int_D\sum_jJ_j^{(j)}
      &=\Re\int_\Gamma(\partial_\nu f)
                         [x\cdot(\nabla f-E')]^*,\\
   2\Re\int_\Gamma(\partial_\nu f)(x\cdot\nabla f)^*
      &=2k^2\|f\|_D^2-B_0+
                   \int_\Gamma(x\cdot\nu)(|\nabla f|^2-k^2|f|^2).
 \end{aligned}
\]
代入体内平方残差展开即得
\[
 \begin{aligned}
 \|e\|_D^2+\|f E_0^{1/2}\|_D^2
    ={}&2B_0/k^2-\int_\Gamma(x\cdot\nu)(|P f|^2-|f|^2)\\
       &+\frac2{k^2}\Re\int_\Gamma(\partial_\nu f)(x\cdot E')^* .
 \end{aligned}                                                        \tag{4}
\]
由于 \(D_j\) 厄米，\(B_0\) 中 \(ik(\sum\nu_j fD_j)f^*\) 没有实部。故第一项和最后一项分别至多 \(2b^2\sqrt p/k\)、\(2Rb^2\sqrt p\)。中间项先将 \(|P f|^2\) 与 \(\sum|fD_j|^2\) 比较，再利用
\(|f|^2-\sum |fD_j|^2=|fE_0^{1/2}|^2\)，得上界 \(Rb^2(2\sqrt p+p)\)。当 \(p\le1\) 时，
\[
                        \eta=\|e\|_D/\|f\|_D\le H p^{1/4}.            \tag{5}
\]

## 3　不求 \(C_0\) 的逆，提取同一条方向

### 3.1　带内场权的交换子

令 \(g=f/\|f\|_D\)。由于 \(P_iP_j=P_jP_i\)，把 \(gD_i\) 换成 \(P_i g\) 加残差，残差各列仍属于 \(\mathcal W\)，所以
\[
                          \|g[D_i,D_j]\|_D\le 4A\eta .
\]
令 \(L_i\) 是 \(P_i\) 后接回到 \(\mathcal U\) 的正交投影，则 \(\|L_i\|\le A,\ \|gD_i-L_i g\|_D\le\eta\)。若 \(w\) 是由 \(D_j\) 作成的长度 \(l\) 的矩阵乘积，逐次把最左因子穿过 \(g\)，余下因子均为收缩，故
\[
 \|g w [D_i,D_j]\|_D
      \le 4 A^{l+1}\eta+2\eta\sum_{s=0}^{l-1} A^s
      \le 4m A^{2m-1}\eta\qquad(l\le2m-2).
\]
以上均保留左侧的场 \(g\)。直接消去它再估计交换子本身，会引入不受控的小奇异值倒数。

### 3.2　实平移的 Fourier 提取

写 \(U_j(t)=e^{itD_j}\)，\(U(t)=U_1(t_1)U_2(t_2)U_3(t_3)\)。若 \(|t|\le T,\ T\ge1\)，每个 \(U_j(t)\) 都可写为 \(D_j\) 的次数至多 \(r-1\) 的多项式，系数绝对值之和至多 \(e^2 T^{r-1}\)。在互异的实特征值上作 Newton 插值。\(s\) 阶差商模至多 \(|t|^s/s!\)，先乘单位相位把该差商转成正实数，再对实部用 Rolle 定理即可。节点都在 \([-1,1]\)，Newton 基多项式的系数和至多 \(2^s\)，求和给出此界。不需要特征值的分离度。

用 \(U_{<j}\) 表示 \(U_j\) 之前的因子乘积。展开 \([D_j,U_{<j}]\)，对每个指数项积分
\(U_i(s)D_jU_i(t_i-s)\) 的导数。被积式在 \([D_i,D_j]\) 左边至多有两个指数因子，换成刚才的插值多项式时总次数至多 \(2r-2\)，右边的酉因子不增范数。于是
\[
        \|g[D_j,U_{<j}]\|_D
              \le8e^4m A^{2m-1}\eta T^{2r-1}.
\]

在 \([-1,1]^3\) 取 \(\chi(t)=\prod_j\cos(\pi t_j/2)\)，向外补零。它属于 \(H^1\)，范数 \(\|\chi\|_2=1,\ \|\nabla\chi\|_2=\sqrt3\pi/2<3\)。取
\[
                   \Psi(x,t)=T^{-3/2}\chi(t/T)\,g(x) U(t).
\]
其联合 \(L^2\) 范数为一。对 \(U_j\) 求导后出现 \(iD_jU_j\)，正好与 \(P_jg\) 的首项相消，误差来自残差、前置因子交换子和截断导数。因此
\[
        \|(P_j+i\partial_{t_j})_{j=1}^3\Psi\|_2
            \le \eta+3/T+8\sqrt3 e^4m A^{2m-1}\eta T^{2r-1}.
\]
当 \(0<\eta\le1\)，取 \(T=\eta^{-1/(2r)}\)，上界为 \(C\eta^{1/(2r)}\)。按 \(e^{-it\cdot\xi}\) 对 \(t\) 作酉 Fourier 变换，算子变成 \(P_j-\xi_j\)。由 Plancherel，必有一个实 \(\xi\) 和一个非零列 \(v=f_z\)，\(z\in\operatorname{ran}C_0=\operatorname{ran}X\)，使
\[
                  \|(P-\xi)v\|_D\le C\eta^{1/(2r)}\|v\|_D.
\]
否则对每一非零列的平方反向严格不等式积分即矛盾。

Helmholtz 方程给 \(P\cdot P v=v\)，因而
\[
  |1-|\xi|^2|\,\|v\|_D
   \le (A+|\xi|)\|(P-\xi)v\|_D .
\]
这里对 \((P_j-\xi_j)v\) 再用行算子 \(\sum_j(P_j+\xi_j)\)，定义 \(A\) 时的 \(\sqrt3\) 正是用于行范数。将 \(\xi\) 径向投到单位球，零向量时任取单位方向。用 \((A+|\xi|)/(1+|\xi|)\le A\)，投影后残差至多增加到原来的 \(1+A\) 倍。结合 (5) 得 (2)。若 \(\eta=0\)，让 \(T\to\infty\) 并在归一化有限维场和实单位方向中取收敛子列。若 \(H p^{1/4}\ge1\)，则平凡的 \(1+A\) 上界已够。

## 4　把几何下界换成证书裕量

令 \(\mu\) 为 (2) 左端在所有非零 \(z\) 和实单位 \(d\) 上的最小值。若已知 \(\mu\ge u>0\)，则
\[
 p\ge H^{-4}\!\left[\frac{u}{(1+A)C}\right]^{8r}
      \ge \delta,\qquad
              \delta=H^{-4}\!\left[\frac{u}{(1+A)C}\right]^{8m}.
\]
由于未归一化的非零正半定块矩阵必有 \(\operatorname{Tr}(MX)>0\)，线性泛函
\[
         (1-\delta/2)\operatorname{Tr}(MX)-
                    \sum_j\operatorname{Tr}(K_jY_j)
\]
在这些矩阵上严格正。由[主稿第 5 节](round-forty-one-cross.md)的分离证明，该泛函可用正定矩阵作迹配对表示。加回 \((\delta/8)\operatorname{diag}_4(M)\) 即得 (1) 的证书，且
\[
                         Z\succ(\delta/8)\operatorname{diag}_4(M).
\]

下面两项条件直接给 \(u\)，只涉及内场各列的积分。

* **低阶 Neumann 模态占比。** 任取有界连通 Lipschitz 子域 \(V\subseteq D\)，取 \(\Lambda>k^2\)。若特征值低于 \(\Lambda\) 的 Neumann 谱投影 \(E_{\rm low}\) 对所有 \(f\in\mathcal U\) 有
  \(\|E_{\rm low} f\|_V\le t\|f\|_V\)，其中 \(t<\sqrt{1-k^2/\Lambda}\)，则可取
  \[
      u=\left(\frac{\sqrt{\Lambda(1-t^2)}}k-1\right)
                 \min_{f\in\mathcal U\setminus\{0\}}\frac{\|f\|_V}{\|f\|_D}.
  \]
  最小比值由有限维及唯一延拓而正。Neumann 能量展开给出导数下界，再用反三角不等式即可。
* **分区能量差。** 取有限个不相交正体积区域 \(V_i\subset D\)，若实权 \(|c_i|\le1\)，\(\sum c_i|V_i|=0\)，且对所有 \(f\in\mathcal U\) 有
  \(\sum_i c_i \|f\|_{V_i}^2\ge t_0\|f\|_D^2\)，其中 \(t_0>0\)，则可取
  \(u=t_0\sqrt{\lambda_1^N(D)}/(2k)\)，\(\lambda_1^N\) 是第一个正 Neumann 特征值。事实上取 \(v=e^{-ikd\cdot x}f\)，\(v_0\) 为体积平均，\(c=\sum c_i\mathbf1_{V_i}\)，则
  \[
     t_0\|f\|_D^2\le\int_D c(|v|^2-|v_0|^2)
       \le2\|f\|_D\|v-v_0\|_D
       \le\frac{2k}{\sqrt{\lambda_1^N(D)}}\|f\|_D\|(P-d)f\|_D .
  \]

[定量提取与裕量事实 a377b5bb929136e1](../../experiments/danus/signed-runs/round41-dual/a377b5bb929136e1.md) · [审稿 1f1bfd629cdd5bf2](../../experiments/danus/signed-runs/round41-dual/verification.json) · [原生回执](../../experiments/danus/signed-runs/round41-dual/receipt.json)

## 5　先试简单的投影证书

**本节的 \(Q_\lambda\) 及 \(\mu_b\) 公式为书面推论，未另送审。** 以下取 \(\mathcal R=-G_D\) 及完整观察球面。对 \(B=0\)，\(K_j=0\)，直接用 \(\operatorname{diag}_4(M)/4\)。否则写 \(\Pi\) 为正交投影到 \(\operatorname{ran}B\)，令
\[
  Q_\lambda=M-\lambda B^*B-\lambda^{-1}\sum_j T_j^*\Pi T_j,
              \qquad \lambda>0 .
\]
若 \(Q_\lambda\succ0\)，直接取
\[
 Z=\operatorname{Gram}\big[\sqrt\lambda B,
           -\Pi T_1/\sqrt\lambda,-\Pi T_2/\sqrt\lambda,
           -\Pi T_3/\sqrt\lambda\big]+\tfrac14\operatorname{diag}_4(Q_\lambda).
\]
这里 \(\operatorname{Gram}[A_i]=[A_i^*A_j]_{ij}\)，由 \(\Pi B=B\) 可逐块核对 (1)。

选任一实单位轴 \(b\)，以下 \(b\) 与第 2 节的范数常数无关。沿 \(b\) 取第一坐标，则
\[
 T_1=(\omega\cdot b)B-R_b,\quad R_b z=G_D((\nu\cdot b)q_z)/(ik),
 \quad \gamma_b=\sup_{\|z\|_M=1}\|R_b z\|_2 .
\]
令
\[
       \mu_b=\inf_{\substack{u\in\operatorname{ran}B\\\|u\|_2=1}}
                           \|(I-\Pi)((\omega\cdot b)u)\|_2 .
\]
若 \(\gamma_b<\mu_b/\sqrt2\)，则对充分小的 \(s>0,\ \lambda=1+s\) 均有 \(Q_\lambda\succ0\)。事实上取 \(\|z\|_M=1,\ t=\|Bz\|_2\)，
\[
          \lambda z^*Q_\lambda z
             \ge s[1-(2+s)t^2]+(\mu_b t-\gamma_b)_+^2 .
\]
可在 \(\gamma_b/\mu_b\) 与 \(1/\sqrt2\) 之间固定一个切分点。其下由第一项给正下界，其上由第二项给固定正下界，压过至多 \(s(1+s)\) 的负项。

上述 \(\mu_b\) 可以为零，例如某个非零 \(u\) 与 \((\omega\cdot b)u\) 都属于辐射像。下面的证书消去此限制。

## 6　角向展宽与近切向载荷

仍取 \(B\ne0\)，定义
\[
 \ell_b=\inf_{\substack{\|u\|_2=1,\ u\in\operatorname{ran}B\\ t\in\mathbb R}}
            \|(\omega\cdot b-t)u\|_2,
 \qquad
 J=\sup_{\substack{\|u\|_2=1\\u\in\operatorname{ran}B}}\|u\|_\infty .
\]
有 \(\ell_b\ge\mu_b\)，且总有 \(\ell_b>0\)。具体地，\(J<\infty\) 由有限维与远幅连续性给出。带状区域 \(|\omega\cdot b-t|\le l\) 的面积至多 \(4\pi l\)。取 \(l=1/(8\pi J^2)\)，其中含有的能量至多一半，故 \(\ell_b\ge 1/(8\sqrt2\pi J^2)\)。

**充分条件。** 若
\[
                           \gamma_b<\ell_b/\sqrt2,                     \tag{6}
\]
则可直接构造严格正定证书，排除所有实方向。这里不需要 \(\mu_b>0\)。

例如在一段壁 \(P_0\) 上有 \(|\nu\cdot b|\le\epsilon\)，令
\(Q_U=\sup_{\|z\|_M=1}\|q_z\|_{L^2(U)}\)，取 \(C_D\) 控制 \(G_D\) 在 \((\nu\cdot b)q_z\) 张成空间上的 \(L^2\) 算子范数。若
\[
       \sqrt{\epsilon^2 Q_\Gamma^2+Q_{\Gamma\setminus P_0}^2}
                                  < k/(16\pi C_D J^2),
\]
则分区估计法向载荷即得 (6)。这一条件同时约束壁面法向、载荷在剩余壁面的大小以及辐射的角向集中程度。仅凭存在近切向壁片还不能作排除。

实际只需更弱的单轴条件。设 \(0<\theta<1/2,\ 0<\eta\le1\)，满足
\[
 \begin{gathered}
    \|z\|_M=1,\quad \|Bz\|_2^2\ge\theta,\quad
                   t\in\mathbb R,\quad |t|\le1/\sqrt\theta\\
             \Longrightarrow\qquad
                   \|(T_1-tB)z\|_2\ge\eta .                          \tag{7}
 \end{gathered}
\]
由三角不等式，(6) 对任取
\((\gamma_b/\ell_b)^2<\theta<1/2\) 给出 (7)，此时可取
\(\eta=\min(1,\ell_b\sqrt\theta-\gamma_b)\)。对固定 \(z\)，左端平方在
\(\Re\langle T_1z,Bz\rangle/\|Bz\|_2^2\) 最小，其绝对值至多 \(1/\sqrt\theta\)，故 (7) 事实上对全部实 \(t\) 成立。

## 7　从一根轴构造正定矩阵

取
\[
   h=(1-2\theta)/4,\qquad s=\min(h,\eta^2/4),\qquad\lambda=1+s,
   \qquad D_0=s[(2+s)B^*B-(1-h)M].
\]
矩阵二次式
\[
         Q(t)=(T_1-tB)^*(T_1-tB)-D_0
                   \succeq\min(2hs,\eta^2/2)\,M
                 \qquad(t\in\mathbb R)                               \tag{8}
\]
有一致正下界。因为对 \(M\) 单位列，若 \(\|Bz\|^2<\theta\)，则
\(z^*D_0 z\le s[(2+s)\theta-(1-h)]\le-2hs\)。反之用 (7) 和
\(z^*D_0 z\le s(1+s+h)\le\eta^2/2\)。

### 7.1　消去辐射的核

目标是用有限矩阵运算写出 \(Q(t)=(V-tU)^*(V-tU)\)。沿
\((\ker B)^\perp\oplus\ker B\) 分块。若核非零，右下块 \(C_1\) 与 \(t\) 无关，且 \(C_1\succ T_0^*T_0\)，其中 \(T_0=T_1|_{\ker B}\)，因为 \(D_0\) 在该核上严格负定。写左下块为 \(L(t)\)，它是一次式，线性项为 \(-T_0^*B_1\)，\(B_1=B|_{(\ker B)^\perp}\)。减去下列块行的 Gram 平方
\[
             \left[\ C_1^{-1/2}L(t),\ C_1^{1/2}\ \right]
\]
后只剩左上 Schur 补。它逐点正定且二次项为
\(B_1^*(I-T_0C_1^{-1}T_0^*)B_1\succ0\)，因为
\(\|T_0 C_1^{-1/2}\|<1\)。若 \(B\) 单射，直接跳过这一步。

### 7.2　用上半平面广义特征空间作平方分解

以二次项的逆平方根作合同变换，剩余矩阵化为
\(t^2I+tE_1+A_1\)，对所有实 \(t\) 正定，\(E_1,A_1\) 厄米。构造
\[
     \mathcal H=\begin{pmatrix}0&I\\-A_1&-E_1\end{pmatrix},\qquad
     \mathcal J=\begin{pmatrix}E_1&I\\ I&0\end{pmatrix}.
\]
由分块消元，\(\mathcal H\) 的特征多项式为
\(\det(t^2I+tE_1+A_1)\)，实系数且没有实根。若约化大小为 \(n\)，上半平面的广义特征空间合计 \(n\) 维。以列基 \(W_+\) 写
\(\mathcal H W_+=W_+\mathcal H_+\)。由
\(\mathcal H^*\mathcal J=\mathcal J\mathcal H\) 知
\(\mathcal H_+^*(W_+^*\mathcal J W_+)=(W_+^*\mathcal J W_+)\mathcal H_+\)。
两侧作用矩阵谱不交，故中间矩阵为零，可代入前者的特征多项式直接看出。再由不变性有 \(W_+^*\mathcal J\mathcal H W_+=0\)。

因 \(\mathcal J\mathcal H=\operatorname{diag}(-A_1,I)\)，上半平面广义特征空间中首坐标块为零的向量只能为零，故该空间是某矩阵 \(S\) 的图。代入两个零配对得到
\[
                       S+S^*=-E_1,\qquad S^* S=A_1.
\]
于是 \((S-tI)^*(S-tI)=t^2I+tE_1+A_1\)。还原合同变换，再叠上前一步移走的块行得到 \(V-tU\)。这个构造允许重根和非平凡 Jordan 块。

### 7.3　完成证书

比较 (8) 的系数，
\[
 U^*U=B^*B,\qquad U^*V+V^*U=K_1,\qquad V^*V=T_1^*T_1-D_0 .
\]
以等距映射 \(Uz\mapsto Bz\) 识别两者的像，将其正交补送入额外的正交直和空间，其他映射补零。仍把变换后的第二个映射记作 \(V\)，则 \(B^*V+V^*B=K_1\)。最终取
\[
 \boxed{\quad
   Z=\lambda^{-1}\left[
      \operatorname{Gram}[\lambda B,-V,-T_2,-T_3]
             +\frac{s h}4\operatorname{diag}_4(M)\right]
          \succeq\frac{s h}{4(1+s)}\operatorname{diag}_4(M).\quad}     \tag{9}
\]
三个非对角和满足 (1)。Gram 项的对角和为
\(M+(\lambda^2-1)B^*B-D_0\)，再加 \(s h M\) 恰为 \(\lambda M\)。因而 (9) 是严格证书。若最初使用旋转后的坐标轴，将后三个块按原正交变换转回即可。

[展宽与显式证书事实 d4fd9b7e80fee817](../../experiments/danus/signed-runs/round41-width/d4fd9b7e80fee817.md) · [审稿 1ff0d0f9a59d2973](../../experiments/danus/signed-runs/round41-width/verification.json) · [原生回执](../../experiments/danus/signed-runs/round41-width/receipt.json)

两项主证明均通过 Danus 独立 AI 文字审稿，未作 Lean 内核验证。第 5 节的简单投影版与第 6 至 7 节已审版本分开标注。当前仍缺少对任意候选几何自动保证这些分离或展宽不等式的理由。特别是近零成本只能提取近似实方向，不能由浮点接近零宣判真实反例。
