# 第 90 轮　曲壁横交的保角坐标与圆交线上的周期约束

[第 89 轮一点条件](round-eighty-nine-wall.md) · [原 60° 空间交线公式](../sixty-degree-bishop-edge.md) · [正交情形](../orthogonal-edge-resonance.md)

**新增范围。** 在可达横交线上，用每个法截面内随弧长变化的保角多项式，把低阶壁形从边值移入方程。第 1 节给出 60° 空间交线的首共振式，撤去两壁前两阶角偏差为零的假设。第 2 节对 60°、45° 的圆交线给出更简单的周期约束。可任意指定两壁各自沿圆恒定的低阶法截面系数，允许首个共振阶的壁形沿圆任意变化。第 3 节给出三类严格凸实解析例子，均不满足第 89 轮的低阶反射条件。第三类在一个正波数恰好有一个周期常数解，由两实相位的独立性排除。

固定任意 \(k>0,d\in S^2\)，沿用原题的两物理总场和同一入射 \(e^{ikd\cdot X}\)。下面均从全复远场相等出发。可达指两体共同外侧的局部开楔属于公共外域的无界分支。由 [第 89 轮第 2 节](round-eighty-nine-wall.md)，两场在楔内相等，从各自一侧到达交线的 Taylor 数据满足两壁零迹和 Helmholtz 方程。任一非零实相位组合在每一点有有限消失阶。这里只使用这些已推导的输入，无须假设穿壁解析延拓或整场的旋转对称。

## 1　60° 空间交线，允许任意两壁的截面曲率

取弧长 \(s\)，法平面标架 \(N_1,N_2\) 沿两楔射线选定，使其角坐标分别为 \(0,\alpha=\pi/3\)。记曲率向量在标架中的分量为 \(\kappa\)，\(\tau=N_1'\cdot N_2\)，\(J(x,y)=(-y,x)\)，\(H=\kappa'+\tau J\kappa\)。物理点为 \(\gamma(s)+xN_1+yN_2\)，记 \(z=x+iy\)。引入保角坐标
\[
 z=\Phi(s,\zeta)=\zeta+c(s)\zeta^2+e(s)\zeta^3,\qquad
 \zeta=r e^{i\theta}.
\]
唯一选取 \(c,e\) 使两壁变为
\[
 \theta_i(s,r)=\theta_i^0+\beta_i(s)r^3+O(r^4),\qquad
 \theta_-^0=0,\quad\theta_+^0=\alpha,\qquad B=\beta_-+\beta_+ .
\]
确实，在已处理较低次数后加入 \(c_j\zeta^{j+1}\)，两壁逆像的第 \(j\) 次角系数分别减去
\(\Im c_j,\Im(c_j e^{ij\alpha})\)。这来自新坐标位移的法向分量除以 \(r\)，径向重参数化对较低次已消去的偏差没有贡献。对 \(j=1,2\)，行列式非零，因而系数光滑且只用两壁数据。

取一个非零实相位 \(u\)，置 \(a=1-\kappa\cdot(x,y)\)，\(W=(\sqrt a\,u)\circ\Phi\)，这里复合保留 \(s\)。沿一段连通开弧取第一个系数不恒零的横向次数 \(n\)。有限消失阶保证存在这样的 \(n\)，否则整段所有混合导数为零。同样可在一点取系数为纵向形式级数的第一个非零横向次数。首项由横向调和性和零迹给出
\[
 W_n=A(s)r^n\sin(n\theta),\qquad n\in 3\mathbb N_{>0}.
\]
下标表示横向齐次项。记
\[
 C=(\Re c,-\Im c),\quad b_1=i\tau c-c',\quad
 \eta=(\sin\alpha,-1-\cos\alpha),\quad
 \xi=(1+\cos\alpha,\sin\alpha),\quad
 \chi(v)=\eta\cdot(\Re v,-\Im v).
\]
定义两个实向量
\[
\begin{aligned}
 L_s={}&2\kappa(A''-n^2\tau^2 A)+2H A'
       +\tfrac12(H'+\tau JH+|\kappa|^2\kappa)A\\
       &+4C\big[A''-n^2\tau^2 A+(k^2+|\kappa|^2/4)A\big],\\
 L_c={}&-2n\kappa(2\tau A'+\tau' A)-2n\tau H A
               -4n C(2\tau A'+\tau' A).
\end{aligned}
\]
同测要求
\[
\boxed{\begin{aligned}
 16(n+1)(n+2)B A={}&\eta\cdot L_s+\frac{3n+4}{n}\xi\cdot L_c\\
   &+4(n+1)\chi\big(2b_1 A'+[b_1'-i(2n+1)\tau b_1]A\big).
\end{aligned}}                                                     \tag{1}
\]

**推导。** 在原坐标，令 \(D=\partial_s-\tau\partial_{\arg z}\)，\(w=\sqrt a\,u\)。度量为 \(a^2ds^2+|dz+i\tau z\,ds|^2\)。由体积元 \(a\) 及 \(D\) 对坐标体积的零散度，Laplacian 为 \(a^{-1}\operatorname{div}_\perp(a\nabla_\perp)+a^{-1}D(a^{-1}D)\)。代入 \(a^{-1/2}w\) 得
\[
 \Delta_z w+a^{-2}D^2 w-2a^{-3}(Da)Dw+
 \left(k^2+\frac{|\kappa|^2}{4a^2}-\frac{D^2a}{2a^3}
                   +\frac{5(Da)^2}{4a^4}\right)w=0 .
\]
其中 \(Da=-H\cdot(x,y)\)，\(D^2a=-(H'+\tau JH)\cdot(x,y)\)。在保角坐标中乘 \(|\Phi_\zeta|^2\) 后首项为 \(\Delta_\zeta W\)，其余项带乘子 \(1+4C\cdot(\Re\zeta,\Im\zeta)+O(r^2)\)。拉回的 \(D\) 在 \(\zeta\) 上取值
\[
 \frac{-i\tau\Phi-\Phi_s}{\Phi_\zeta}
          =-i\tau\zeta+b_1\zeta^2+O(r^3).
\]
故拉回算子的前两项为 \(D_0=\partial_s-\tau\partial_\theta\) 和使横向次数增加一的 \(T=b_1\zeta^2\partial_\zeta+\overline{b_1\zeta^2}\partial_{\bar\zeta}\)。其余项至少增加两次。

\(W_{n+1}\) 是两射线零迹调和项，必为零。故求 \(W_{n+3}\) 时，只需除 \(\Delta_\zeta\) 以外算子的一次增阶部分作用在 \(W_n\)。写 \(\Delta_\zeta W_{n+3}=-r^{n+1}F(\theta)\)。将各系数的一次项乘入，得
\[
 F=(L_s\cdot e_\theta)\sin(n\theta)+(L_c\cdot e_\theta)\cos(n\theta)
           +n\Im(v e^{i(n+1)\theta}),\qquad e_\theta=(\cos\theta,\sin\theta),
\]
其中 \(v=2b_1 A'+[b_1'-i(2n+1)\tau b_1]A\)。最后一项来自
\((D_0 T+T D_0)W_n=n\Im(v\zeta^{n+1})\)，特别包含沿线变化的保角坐标修正。三次坐标系数 \(e\) 只通过边值 \(\beta_i\) 出现。

对角向频率 \(n+1,n-1\)，从右端求 \(W_{n+3}/r^{n+3}\) 时分别除以 \(D_+=4(n+2),D_-=8(n+1)\) 并取负号。令 \(\Lambda f=f(0)+\cos(n\alpha) f(\alpha)\)，则它消去全部 \(n+3\) 次调和自由项。两壁零迹要求 \(\Lambda(W_{n+3}/r^{n+3})=-nBA\)。由于
\[
 \Lambda\sin((n\pm1)\theta)=\pm\sin\alpha,\qquad
 \Lambda\cos((n\pm1)\theta)=1+\cos\alpha ,
\]
积化和差得
\[
 nBA=\tfrac12(D_+^{-1}-D_-^{-1})\eta\cdot L_s+
      \tfrac12(D_+^{-1}+D_-^{-1})\xi\cdot L_c+nD_+^{-1}\chi(v),
\]
即 (1)。令 \(c\equiv0\) 恢复旧的旋转标架公式，此时仍可有 \(e\ne0\)。

## 2　圆交线上的两种角度

本节直接重算。以交圆半径为长度单位，\(k\) 相应换成原波数乘半径。令圆为 \(\rho=1,Z=0\)，\(s\) 为方位角。取 \(\alpha=\pi/b,\ b\in\{3,4\}\)，两射线在 \((\rho-1,Z)\) 平面的角为 \(\theta_-,\theta_-+\alpha\)，两角恒定。假设两壁在每个法截面的图至 **\(b\) 次** 系数分别沿圆恒定，不要求两壁互为反射。只取一段开弧也可得下面的局部方程。按第 1 节的方法递推至 \(j=b-1\)，得到与 \(s\) 无关的坐标
\[
 \rho-1+iZ=E\Phi(\zeta),\quad E=e^{i\theta_-},\quad
 \Phi=\zeta+\sum_{j=1}^{b-1} c_j \zeta^{j+1} .
\]
这里记 \(c=c_1,\ e=c_2\)。也可在其后另加任意固定高次项。逆像两角为
\[
 \beta_-(s) r^b+O(r^{b+1}),\qquad
 \alpha+\beta_+(s)r^b+O(r^{b+1}),\qquad B(s)=\beta_-(s)+\beta_+(s).
\]
第 \(b+1\) 次坐标改动对两个角系数的影响相反，故不改变 \(B\)。

令 \(l=b-2\)，定义常数
\[
\begin{array}{c|cc}
 l &U_*&V_*\\ \hline
 1&4c-2E&4c\\
 2&6e-6Ec+\tfrac32 E^2&6e
\end{array}\qquad
 P=\cos(l\alpha/2)\Im(e^{il\alpha/2}U_*),\qquad
 Q=\cos(l\alpha/2)\Im(e^{il\alpha/2}V_*).
\]
同测要求存在 \(n\in b\mathbb N_{>0}\) 和不恒零的光滑实 \(A(s)\)，满足
\[
 \boxed{\quad
 C_n B(s)A=P(A''+A/4)+k^2 Q A,\qquad
 C_n=\frac{4(b-1)(n+1)(n+b-1)}{b-2} .\quad}                          \tag{2}
\]
若全圆可达且满足假设，则 \(A\) 为 \(2\pi\) 周期函数。

**推导。** 由柱坐标 Laplacian，将 \(u\) 乘 \(\sqrt\rho\) 后再拉回，得到
\[
 \Delta_\zeta W+U(\partial_s^2+1/4)W+k^2 V W=0,\qquad
 V=|\Phi'|^2,\quad U=\frac{V}{(1+\Re(E\Phi))^2}.
\]
两系数横向 \(l\) 次项去掉径向部分后分别为 \(r^l\Re(U_*e^{il\theta})\)、\(r^l\Re(V_*e^{il\theta})\)，由上式直接展开可得表中数值。沿整段取最低横向次数，则 \(W_n=A(s)r^n\sin(n\theta)\)，\(W_{n+1}=0\)。对 \(b=4\) 还需
\[
 W_{n+2}=-\frac{A''+(1/4+k^2)A}{4(n+1)}r^{n+2}\sin(n\theta),
\]
因 \(n+2\) 不共振且两射线在该阶零迹。求 \(W_{n+b}\) 时，所有径向乘子作用于这些项只产生 \(\sin(n\theta)\)，经横向 Laplacian 求特解后仍在两射线为零。其余只剩 \(l\) 次非径向系数作用于 \(W_n\)。

具体地，置 \(G=U_*(A''+A/4)+k^2 V_* A\)。相应角因子
\[
 \sin(n\theta)\Re(G e^{il\theta})=
 \tfrac12\Im\big(G e^{i(n+l)\theta}+\bar G e^{i(n-l)\theta}\big).
\]
对这两项，Laplacian 的分母为 \(D_+=4(n+b-1),D_-=4(b-1)(n+1)\)。沿用第 1 节的 \(\Lambda\)，它在 \(n+b\) 次调和项上为零，在括号内两虚部上的值分别为 \(\pm 2\cos(l\alpha/2)\Im(e^{il\alpha/2}G)\)。比较两壁零迹便有
\[
 n B A=(D_+^{-1}-D_-^{-1})[P(A''+A/4)+k^2 Q A].
\]
约去 \(n\) 得 (2)。对 \(b=3\)，取第 1 节的 \(\tau=0,\ \kappa=-(\cos\theta_-,-\sin\theta_-)\)，\(c\) 恒定，(1) 同样给出 (2)。

**单相位排除。**

* 若 \(P=0\)，则 \(C_n B(s)=k^2 Q\) 必须沿整段成立。这里不能从一个非零 \(A\) 直接约去其零集。严格理由是 \(A\) 非零的开集上成立。若 \(B\) 非常数，另取 \(B'\ne0\) 的开子弧，在其上重选最低横向次数，必有非空开集使 \(B\) 恒定，矛盾。故 \(B\) 恒定，再由原来的非零开集确定常数。特别地，\(Q\ne0\) 且 \(B Q\le0\) 于某一点时也可排除。
* 若 \(P\ne0\) 且整圈符合假设，乘 \(A/P\) 积分得
\[
 \int_0^{2\pi}\left\{|A'|^2+
     \left(C_n B/P-1/4-k^2 Q/P\right)A^2\right\}ds=0 .
\]
若 \(B/P\ge0\) 且 \(C_b B/P\ge 1/4+k^2 Q/P\) 处处成立并在一点严格，则矛盾。特别地，\(Q/P<0,\ C_b B/P\ge1/4\) 排除每个正波数。这里 \(C_b\) 表示在 \(C_n\) 取 \(n=b\)，因 \(C_n\) 随 \(n\) 递增。

**两实相位加强。** 设 \(P\ne0\)，全圆符合假设。令
\[
 V_0=B/P,\qquad \mu=1/4+k^2Q/P,\qquad
 \mathcal K_n=\{A\in C^\infty(\mathbb R/2\pi\mathbb Z;\mathbb R):
               -A''+C_n V_0 A=\mu A\}.
\]
必要条件为
\[
           \sum_{n\in b\mathbb N_{>0}}\dim_{\mathbb R}\mathcal K_n\ge2 .
                                                                    \tag{3}
\]
若左边至多一，任意非零实相位只能在同一个 \(n\) 起步，且其首系数沿整圈为同一实函数的常数倍。取两独立相位的常系数实组合将首项消去。此组合仍有有限消失阶，却只能从更高横向次数起步，矛盾。此处沿整圈使用同一个法截面标架和坐标，绝不按方位角逐点选取相位。

令 \(m=\min V_0\ge0\)。则
\[
 \boxed{\quad \mu<\min\{1+C_b m,\ C_{2b}m\}\quad}                     \tag{4}
\]
足以排除同测。事实上，所有 \(n\ge2b\) 的核由积分正性排除。若 \(\mathcal K_b\) 有两个独立解，取非零实线性组合使其圆周平均值为零。按 Fourier 展开有 \(\int |A'|^2\ge\int |A|^2\)，故 \(\mu\ge 1+C_b m\)，仍矛盾。以上无需入射方向平行于圆轴，也无须绕轴分解物理入射。

## 3　三类真实光滑障碍物

固定 \(0<\beta<\alpha/2\)，取 \(\theta_\pm=\beta\pm\alpha/2\)，\(h_\pm=\cot\theta_\pm\)。环境坐标为 \(X,Y,Z\)，\(T=X^2+Y^2-1\)。记 \(S(T)\) 为 \((\sqrt{1+T}-1)^2\) 在零点至 \(b+1\) 次的 Taylor 多项式。考虑
\[
 F_\pm=T+Z^2-2h_\pm Z-\varepsilon(S(T)+Z^2)
                  +\delta_\pm(X,Y) Z^{b+1}.
\]
在一个固定充分大的开球 \(B_R(0)\) 中取 \(F_\pm<0\) 为两体，其中 \(R>1+\max_\pm(|h_\pm|+\sqrt{1+h_\pm^2})\)。取 \(\varepsilon\ge0\) 和两个一次多项式 \(\delta_\pm\) 的系数充分小。球面上 \(F_\pm>0\)，原点为内点，闭球内 Hessian 正定，这些均由未扰动时严格成立及紧性得到。因而两体严格凸、边界紧且实解析、外域连通。由
\[
 F_+-F_-=Z[-2(h_+-h_-)+(\delta_+-\delta_-)Z^b]
\]
知共点均在 \(Z=0\)。其上 \(T-\varepsilon S(T)=0\) 只可能 \(T=0\)，因 \(S(T)/T\) 为闭球上有界多项式。整圆一阶数据未变，公共外楔的两射线正是所选角度。沿 \(Z=0\) 的径向向外均可达无穷。

置 \(a_0=1-\varepsilon\)，\(\lambda=E\zeta\)。至 \(b+1\) 次，两图的未加 \(\delta_\pm\) 部分在 \(z_0=\rho-1+iZ\) 坐标中为
\(2\Re z_0-2h_\pm\Im z_0+a_0|z_0|^2\)，余项 \(O(|z_0|^{b+2})\)。取
\[
 z_0=\frac{\lambda}{1-a_0\lambda/2}.
\]
代入后上述二次式恰为 \(2(\Re\lambda-h_\pm\Im\lambda)/|1-a_0\lambda/2|^2\)，因而至所需阶已拉直。沿角度 \(\theta_i\) 的增角单位法向，一次式导数为 \(-2/\sin\theta_i\)，给出
\[
 \beta_i(s)=\tfrac12\delta_i(\cos s,\sin s)\sin^{b+2}\theta_i .
\]
设 \(M_l=\cos(l\alpha/2)\sin(l\beta)>0\)。代 \(c=a_0 E/2,\ e=a_0^2 E^2/4\) 回表有
\[
 P=(l+1)2^{1-l}(-\varepsilon)^l M_l,\qquad
 Q=(l+1)2^{1-l}a_0^l M_l .
\]

1. **低阶球面，允许两种夹角。** 取 \(\varepsilon=0\)，则 (2) 迫使
\[
 (n+1)(n+b-1)B=
     \frac{k^2(b-2)}{2^{b-1}}\cos((b-2)\alpha/2)\sin((b-2)\beta).
\]
例如取 \(\delta_-=\eta X,\ \delta_+=\eta Y\)，任意充分小 \(\eta>0\)，则 \(B\) 非常数，所有单波均可区分。
2. **低阶已经偏离球面，使用周期积分。** 取 \(b=3,\ \varepsilon>0\)，\(\delta_-=\sqrt\varepsilon(2+X),\ \delta_+=-\sqrt\varepsilon(2+Y)\)。则 \(B\le-\sqrt\varepsilon(|\sin\theta_-|^5+\sin^5\theta_+)/2<0\)，\(P=-2\varepsilon M_1<0<Q\)。取 \(\varepsilon\) 足够小，\(C_3 B/P\) 一致大于 \(1/4\)。于是任意单波均可区分。此时 (2) 在局部是正则二阶常微分方程，本身允许局部非零解。

3. **只剩一个常数解。** 保持 \(b=3,\ \varepsilon>0\)，取常数 \(1/(4C_6)<m_0<1/(4C_3)\)，令
\[
 \delta_-=\frac{2Pm_0}{\sin^5\theta_-}+\varepsilon X,\qquad
 \delta_+=-\varepsilon X\frac{\sin^5\theta_-}{\sin^5\theta_+}.
\]
此时 \(B/P=m_0\)，两多项式的系数随 \(\varepsilon\) 趋于零。因 \(Q/P<0\)，所有正波数都满足 (4)。特别在
\[
                  k^2=(1/4-C_3 m_0)(-P/Q)>0
\]
时，\(\mu=C_3 m_0\)。此时 (2) 在 \(n=3\) 恰有一维周期常数解，所有更高次数的核为零。单相位首共振检验本身允许这一行，(3) 排除了它。这里未声称该常数解延伸为任意更高阶的形式解。

三例的共同连续旋转轴若存在，必保持交圆，故只能是 \(Z\) 轴，但两壁的高阶项均随方位角变化。低阶反射条件在公共外楔平分面处已因交圆曲率向量不平行于平分线而失效。事实上反射后两壁若有相同二阶图，则局部交线的二阶系数也必被该反射固定，由两壁横截的隐函数展开即得。对 45° 的补角，另一平分线也不平行于该曲率向量。

**边界与下一步。** 上述推导为纸笔必要条件，尚无 Lean 或独立签收。没有排除通过 (2)、(3) 的所有周期解，也没有解决任意横交或严格嵌套。\(b\ge5\) 时，首共振已可同时用到较早的非径向特解和纵向导数，不能照搬 (2)。优先在 \(b=5\) 的圆交线算出这些项，另查 (3) 仅剩同一次数的二重周期特征值时，第二个共振阶会否强迫两个相位有不相容的边值。
