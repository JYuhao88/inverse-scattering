# 第 146 轮　双球 \(m-2\) 次权的固定邻域障碍

[第 145 轮 §8](round-145-model.md) · [双球传递式](round-144-model.md) · [球函数估计](round-143-model.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　定量结论

波数一，实单位向量 \(d\)，\(m\equiv2\bmod4\) 为充分大的正整数。取
\[
 r=\pi-1/m,\quad R=\pi+1/m,\quad \Gamma_s=\partial B_s,\quad
 G(z)=e^{i|z|}/(4\pi|z|).
\]
考虑两球面上的任意光滑复密度
\[
 W=e^{id\cdot x}-G*S,\qquad S=\sigma_r\,dS_{\Gamma_r}+
                                  \sigma_R\,dS_{\Gamma_R}.
\]
总场连续，散射部分满足出射条件。按原模型先取外迹纯虚
\(W(R\omega)=iT(\omega)\)，不要求角展开有限，也不要求绕 \(d\) 对称。下标 2 表虚部，令 \(F(\omega)=r^2\sigma_{r,2}(r\omega)\)，它含面积因子。即使内球有实荷，以下推导仍适用。§7 还允许外迹有实部。

单位球面用面积内积，\(\Pi_l\) 在本稿表示**单独第 \(l\) 阶**全部实球谐的正交投影。写 \(f_l=\Pi_l f\)，常数阶也可用其在 \(E_0=1/\sqrt{4\pi}\) 上的标量系数表示。以 \(t=d\cdot\omega\) 定义
\[
 E_l(t)=\sqrt{\frac{2l+1}{4\pi}}P_l(t),\qquad
 U_*=E_{m-2}-E_{m+2},\qquad
 H=\sqrt{4\pi(2m-3)}\,|y_{m-2}(R)|,\qquad
 U=T/H,\quad X=F/(mH),
\]
其中 \(P_l\) 为 Legendre 多项式，\(y_l\) 是球 Neumann 函数。记
\[
 \|f\|_\#^2=\sum_{l\ge0}(1+l/m)\|f_l\|_2^2,\qquad
 \|f\|_{\#,*}^2=\sum_{l\ge0}\frac{\|f_l\|_2^2}{1+l/m}.
\]
这是以 \(m\) 为尺度的半阶范数及其对偶。在球面上检验的三个实数记为
\[
  J_s=\int_{\Gamma_s}\sigma_{s,2}W_2\,dS,\qquad
  J_R(p)=\int_{\Gamma_R}p(d\cdot x/R)\sigma_{R,2}W_2\,dS.
\]
取固定整数 \(k=4096\)，所用的多项式与 \(T,F\) 无关。
\[
   p=p_m=\frac1{32}\left(E_{m-2}
              -\frac1k\sum_{j=1}^k E_{m-2-2j}\right).                 \tag{1}
\]
对充分大的 \(m\) 有 \(\deg p=m-2,\ \sup_{[-1,1]}|p|\le1\)。

**结论。** 存在绝对 \(m_0\)，使所有上述 \(m\ge m_0\) 及所有方向上，
\[
 \boxed{\quad
 \|U-U_*\|_\#\le 10^{-6}\quad\Longrightarrow\quad
 \max\{|J_R+J_r|,\ |J_R(p)|\}
          \ \ge\ 10^{-6}mH^2(1+\|X\|_{\#,*}).\quad}                 \tag{2}
\]
所以即使只消去两壁无权配对的**和**，这一个外壁有界权已有固定量级的残差。不限制内荷大小、阶数、方位或调节方法。若较低阶的外壁加权配对已全为零，则还恰有 \(32J_R(p)=J_R(E_{m-2})\)，因为 (1) 中扣除的项次数都不超过 \(m-4\)。两个 \(10^{-6}\) 是保守的绝对常数，\(m_0\) 未数值化。这里只需三项虚荷与虚迹的配对，不用其余实虚组合。

[上轮 (5)](round-145-model.md) 的精确消去解外迹至多 \(2m\) 阶，系数一范数误差 \(O(1/m)\)，故最终在该固定邻域内。上轮能令四种实虚配对在各壁对所有总次数不超过 \(m-3\) 的权精确消失。因此在这里的外迹类，全部加权消去的可达次数上限确为 \(m-3\)。并未断言该类每一张外迹都能达到这一上限。

## 2　两壁传递与无权配对的消项

用球 Bessel 函数 \(j_l\)，球 Hankel 函数 \(h_l=j_l+i y_l\)。下列实数乘子对同一角阶的任意方位作用相同。
\[
 \begin{aligned}
 \tau_l&=j_l(r)/j_l(R),\\
 \delta_l&=j_l(r)^2\big[y_l(r)/j_l(r)-y_l(R)/j_l(R)\big],\\
 C_l&=\frac{R^2}{m}\left(\Re\frac{h_l'(R)}{h_l(R)}
                              -\frac{j_l'(R)}{j_l(R)}\right),\\
 b^0&=\sum_{l\ge0}
      \Im\left(\frac{-i\,i^l\sqrt{4\pi(2l+1)}}{h_l(R)}\right)E_l,
          \qquad B=B(U)=C U+\frac{b^0}{mH}.
 \end{aligned}                                                       \tag{3}
\]
\(C,\tau,\delta\) 表示对应对角算子。球内虚部满足
\[
 W_2(r\omega)/H=\tau U+m\delta X,\qquad
          R^2\sigma_{R,2}(R\omega)/(mH)= B-\tau X.                  \tag{4}
\]
为查符号，环内任意第 \(l\) 阶虚部系数为
\[
 \frac{T_l j_l(\rho)}{j_l(R)}
    +F_l j_l(r)\left[y_l(\rho)-\frac{y_l(R)}{j_l(R)}j_l(\rho)\right],
        \qquad \rho=|x|.
\]
由内球内正则性和 \(j_l y_l'-j_l' y_l=1/\rho^2\)，外减内的面积加权径向跳跃为 \(F_l\)。在 \(R\) 处内侧法导的荷项为 \(\tau_l F_l/R^2\)。外侧是声软球解加迹 \(iT_l\) 的出射波，得 (3)–(4)。这是[第 144 轮 (3)](round-144-model.md) 的逐阶推导，与方位无关。\(j_0\) 在两端非零，正角阶的首根均大于 \(R\)，因 \(j_1\) 首根严格超过 \(\pi\) 且首根随角阶增大。

记
\[
  \gamma=m\delta_0,\qquad d_l=-m\delta_l\ (l\ge1),\qquad
  a=\sqrt\gamma\, |X_0|,\qquad b=\Big(\sum_{l\ge1}d_l\|X_l\|_2^2\Big)^{1/2}.
\]
两类权都正，见 §3。令 \(V=p U\)。无权混合项严格相消，得到
\[
 \begin{aligned}
  J&=(J_R+J_r)/(mH^2)=\langle U,B\rangle+a^2-b^2,\\
  J_p&=J_R(p)/(mH^2)=\langle V,B\rangle-\langle V,\tau X\rangle .
 \end{aligned}                                                       \tag{5}
\]
所以在 \(\langle U,B\rangle\) 严格负时，若 \(J\) 小，零阶的平方项必须大于全部正阶荷的加权平方和。下文用 \(J_p\) 检出这个零阶。

## 3　全部尾模的界

下述极限或最终不等式均对充分大的 \(m\) 成立。正角阶无需假设 \(l/m\) 有上界。先有
\[
 \begin{gathered}
 \tau_0=-R/r\longrightarrow-1,\qquad
 \gamma=\frac{2m\sin(1/m)\cos(1/m)}{r^2}\longrightarrow 2/\pi^2,
 \qquad 1/5<\gamma<1/4,\\
 \|C\|_{\#\to\#,*}\le10,\qquad
 \|b^0/(mH)\|_{\#,*}=o(1),\qquad
                   B(U_*)=-2\pi U_*+o_{L^2}(1).                    \tag{6}
 \end{gathered}
\]
零阶用 \(j_0=\sin x/x,\ y_0=-\cos x/x\)，所以 \(C_0=-R^2\cot(1/m)/m\to-\pi^2\)。对正阶在 \([r,R]\) 上，
\[
 \frac{j_l'}{j_l}=\frac l x-\frac{j_{l+1}}{j_l}=\frac l x+O(1),\qquad
 \frac{h_l'}{h_l}=-\frac{l+1}{x}+\frac{h_{l-1}}{h_l}
                            =-\frac{l+1}{x}+O(1).
\]
由[第 143 轮 (6)](round-143-model.md) 的固定紧区间大阶式，余项对大 \(l\) 甚至是 \(O(1/l)\)，有限正阶单独界定。于是 \(C_l=-R(2l+1)/m+O(1/m)\)，除以 \(1+l/m\) 后绝对值上确界至多 \(2\pi+o(1)\)。同一大阶式给出 \(\|b^0\|_2=O(1)\) 和 \(H\to\infty\)。

正阶由 Wronskian 有
\[
 \begin{aligned}
  d_l&=m\int_r^R\frac{j_l(r)^2}{x^2 j_l(x)^2}\,dx,\qquad
  w_l:=\frac{\tau_l^2}{d_l}
       =\left(m\int_r^R\frac{j_l(R)^2}{x^2j_l(x)^2}\,dx\right)^{-1}.
 \end{aligned}
\]
有绝对常数 \(C'\) 使
\[
 \frac{1}{32(1+l/m)}\le d_l\le\frac{C'}{1+l/m},\qquad
 |\tau_l|\le C'e^{-l/(2m)},\qquad
 \limsup_{m\to\infty}\sup_{l\ge1} w_l\le \pi^2/2 .                   \tag{7}
\]
事实上 \(3<r<R<4\)，且 \(l/4-O(1)\le j_l'/j_l\le l/3\)，上界由 \(j_{l+1}>0\)。在 \(d_l\) 中只积靠 \(r\) 的长度 \(1/(m+l)\)，被积函数至少 \(e^{-2/3}/16>1/32\)（不计前置 \(m\)）。另一侧用
\(j_l(r)/j_l(x)\le \exp[(-l/4+C')(x-r)]\)
在全段积分，给出上界和 \(\tau_l\) 界。在 \(w_l\) 中 \(j_l(R)/j_l(x)\ge e^{-2C'/m}\)，故分母至少 \(2e^{-4C'/m}/R^2\)。另对 \(l/m\to c\in[0,\infty)\) 有
\[
              w_l\longrightarrow w(c)
          =\left(\pi^{-2}\int_0^2 e^{2cz/\pi}\,dz\right)^{-1}.       \tag{8}
\]
令 \(x=R-z/m\)，对数导数积分即得。后文只对特殊基准函数的两个频带用 (8)，全部扰动一律用 (7)。

**乘权界。** 对任意次数至多 \(m\) 的球面多项式 \(p\)，即便不绕轴对称也有
\[
                       \|pf\|_\#\le3\|p\|_\infty\|f\|_\#.             \tag{9}
\]
令 \(f^{(j)}\) 只取 \(jm\le l<(j+1)m\) 的阶。乘 \(p\) 后最多到相邻两块和原块，这是多项式次数及把乘法移到配对另一侧的直接推论。每个输出块至多三项。故
\[
 \|pf\|_\#^2\le3\sum_{j\ge0}\|pf^{(j)}\|_\#^2
     \le3\|p\|_\infty^2\sum_{j\ge0}(j+3)\|f^{(j)}\|_2^2
     \le9\|p\|_\infty^2\|f\|_\#^2 .
\]
由 (6)–(9)，(4)–(5) 中所有配对的球谐级数在 \(\|U\|_\#+\|X\|_{\#,*}<\infty\) 绝对收敛，亦可由截断取极限。尤其 \(\tau\) 从对偶空间映入原空间，因为 \(\sup_l (1+l/m)|\tau_l|<\infty\) 一致。无需把高阶内荷先按任一共同上限截断。

## 4　有界的精确权

写 \(s=\sin\theta,\ t=\cos\theta,\ \Phi_l=(l+1/2)\theta-\pi/4\)。先记录用于固定阶平移的三个估计。
\[
 \begin{aligned}
 E_l(\cos\theta)&=\frac{\cos\Phi_l}{\pi\sqrt s}+O_\eta(1/m)
                                      &&(s\ge\eta>0),\\
 E_{l-1}-E_{l+1}&=\frac{2\sqrt s}{\pi}\sin\Phi_l+O(m^{-1/2})
                                      &&(0\le\theta\le\pi),\\
 U_*&=\frac4\pi\sqrt s\,t\sin\Phi_m+O(m^{-1/2})
                                      &&(0\le\theta\le\pi).
 \end{aligned}                                                       \tag{10}
\]
\(l=m+O_k(1)\)。这些是[上轮 (7b) 与 §6](round-145-model.md) 的推导。简述端点控制。\(g_l=\sqrt{s}E_l\) 一致有界，因 \(g_l''+q g_l=0,\ q=(l+1/2)^2+1/(4s^2)\)，\(g_l^2+(g_l')^2/q\) 在赤道最大。用中心二项式和 \(P_l'(0)=lP_{l-1}(0)\) 求赤道初值，\(g_l,g_l'/(l+1/2)\) 与 \(\cos\Phi_l/\pi,-\sin\Phi_l/\pi\) 在赤道相差 \(O(1/m)\)。从赤道作常系数变易，误差至多 \(C/(ms)\)。用 Legendre 恒等式
\[
 P_{l-1}-P_{l+1}=\frac{2l+1}{l(l+1)}(1-t^2)P_l'
\]
并处理相邻归一化系数差，由 \(g_l'\) 得 \(s\ge1/m\) 上第二式误差 \(O(1/(m\sqrt s))\)。当 \(s<1/m\)，用 \(|P_l|\le1,\ |P_l'|\le l^2\)，归一化后差直接是 \(O(m^{-1/2})\)。相加即得第三式。特别
\[
                 \limsup\|U_*\|_\infty
             \le\frac4\pi\sqrt{\frac{2}{3\sqrt3}}<1 .               \tag{11}
\]

现在核查 (1)。在 \(s\ge 1/k\) 上，(10) 第一式以及
\(\left|\cos\phi-\cos(\phi-2j\theta)\right|\le2\min(1,js)\)
给
\[
  |32p|\le\frac{\min(2,(k+1)s)}{\pi\sqrt s}+o(1)
            \le\frac{\sqrt{2(k+1)}}{\pi}+o(1)<32 .
\]
在 \(s<1/k\) 上，每个 \(E_{m-2}-E_{m-2-2j}\) 写成 \(j\) 个相邻偶阶差之和，故由 (10) 第二式
\[
             |32p|\le (k+1)/(\pi\sqrt k)+o(1)<32.
\]
\(k\) 已固定，所有误差均随 \(m\to\infty\) 消失。最高次系数来自第一项。这里用平均减去 \(k\) 个低阶项，是为了既去掉端点的大值又少动二范数，特别保留
\[
                \|32p-E_{m-2}\|_2=k^{-1/2}=1/64 .                 \tag{12}
\]

## 5　零阶与全部正阶之间的余量

对实球面函数定义
\[
 \mathcal M(V)=\left(\sum_{l\ge1}w_l\|V_l\|_2^2\right)^{1/2},
 \qquad \Delta(V)=|\tau_0 V_0|-\sqrt\gamma\,\mathcal M(V).
\]
注意 \(\Delta\) 在非负倍乘下齐次。由 (6)–(7)，\(\mathcal M(V)\le3\|V\|_2\)，\(\sqrt\gamma\,\mathcal M\) 的二范数 Lipschitz 常数上极限至多一。

**先以 \(E_{m-2}\) 作基准。** 取 \(V^\circ=E_{m-2}U_*\)。为了给出定量余量，复算[上轮 (18)](round-145-model.md) 所需的比值。由 (10)，
\[
 \begin{aligned}
 V^\circ &= V^{\rm lo}+V^{\rm hi}+o_{L^2}(1),\\
 V^{\rm lo}&=\frac4{\pi^2}t^2\sqrt{1-t^2},\qquad
 V^{\rm hi}=\frac2{\pi^2}t\,\sin((2m-1)\theta-\pi/2).
 \end{aligned}
\]
在避开极点处直接用 \(\cos(\Phi_m-2\theta)\sin\Phi_m\) 即得。没有极点质量损失，因 \(s\ge1/m\) 时 \(E_{m-2}=O(s^{-1/2}),\ U_*=O(\sqrt s)\)，其余处分别为 \(O(\sqrt m),O(m^{-1/2})\)。由积分和正交性，
\[
  \|V^{\rm lo}\|_2^2=\frac{128}{35\pi^3},\qquad
  \|V^{\rm hi}\|_2^2\to\frac8{3\pi^3},\qquad
              (V^\circ)_0=(V^{\rm lo})_0=\frac1{\sqrt{4\pi}} .
\]
\(V^{\rm hi}\) 的二范数质量集中在 \(l/m\to2\)。具体地，乘以任意固定的避极光滑截断后，用 \(-\Delta_{S^2}-4m^2\) 作用，二范数为 \(O(m)\)，因子午主振荡的二阶项已消去。故在 \(|l/m-2|\ge\epsilon\) 的投影趋零。再缩掉截断所损的小帽即可。低项固定，用有限阶逼近。这样 (7)–(8) 使两带的加权交叉项也趋零，且各带可分别使用 \(w(0),w(2)\)。于是
\[
 \frac{\gamma\mathcal M(V^\circ)^2}{|\tau_0(V^\circ)_0|^2}
 \ \longrightarrow\
      \frac{512}{35\pi^2}-1+\frac{256}{3\pi^3(e^{8/\pi}-1)}
                                                   <\frac34 .
\]
粗界 \(3.14<\pi<22/7,\ e^{5/2}>12\) 已够。因此
\[
   \liminf \Delta(V^\circ)
       \ \ge\ (1-\sqrt{3/4})/\sqrt{4\pi}>0.037 .                     \tag{13}
\]

**换到 (1)。** \(32pU_*\) 与 \(V^\circ\) 的零阶完全相同，因为减去的每项都与 \(U_*\) 正交。故由 (11)–(13)，
\[
  \liminf\Delta(pU_*)\ge\frac{0.037-1/64}{32}>0.00065 .              \tag{14}
\]
还须控制这个权对外场固定项的配对。有
\[
                  \langle p U_*, B(U_*)\rangle\to0 .                \tag{15}
\]
由 (6) 只需证 \(\int p\, U_*^2\to0\)。在去掉固定小极帽后，(10) 中 \(p\) 的有限个主频都是 \(m+O_k(1)\)，\(U_*^2\) 的主频为零和 \(2m+O(1)\)，所以积分趋零，可在紧角区间逐项分部积分。极帽上的损失由两函数一致有界而趋零。仅用 (12) 的粗界不会自动给出 (15)。

## 6　固定扰动和定量残差

设 \(\varepsilon=10^{-6},\ \|U-U_*\|_\#\le\varepsilon\)。由 \(\|U_*\|_\#=2\) 和 (6)，有
\[
 \|U\|_\#\le3,\qquad \|B(U)\|_{\#,*}\le31,\qquad
             \|B(U)-B(U_*)\|_{\#,*}\le10\varepsilon.
\]
因此无权配对距基准至多 \(51\varepsilon\)，按 (9) 加权配对距基准至多 \(153\varepsilon\)。又 \(\|V-pU_*\|_2\le\varepsilon\)，故 \(\Delta\) 的变化至多 \(4\varepsilon\)，由 \(|\tau_0|\le2\) 和 (7)。综用 (6)、(14)–(15)，对所有充分大的 \(m\) 一致得到
\[
 \langle U,B\rangle\le-12,\quad
 |\langle V,B\rangle|\le 2\cdot10^{-4},\quad
 \Delta(V)\ge6\cdot10^{-4},\quad
 \mathcal M(V)\le9 .                                                \tag{16}
\]
这里无权基准为 \(-4\pi+o(1)\)。所有足够大阈值只涉及基准和一致乘子界，无须先指定扰动或内荷序列。

现在证明稍强的一式
\[
                  \max(|J|,|J_p|)\ge10^{-5}(1+a+b).                 \tag{17}
\]
若 \(|J|<10^{-5}(1+a+b)\)，由 (5)、(16) 必有 \(a+b>3\)，否则 \(a^2-b^2\le9\) 不够抵消。进而
\[
 b-a=\frac{\langle U,B\rangle-J}{a+b}\le 2\cdot10^{-5},\qquad
                      a>1.49,\quad 1+a+b\le3a .
\]
按球谐阶分开零阶，所有正阶仅用一次加权 Cauchy 不等式，
\[
 \begin{aligned}
 |J_p|&\ge|\tau_0 V_0|\, a/\sqrt\gamma
                       -\mathcal M(V)b-|\langle V,B\rangle|\\
       &\ge \frac{\Delta(V)}{\sqrt\gamma}a
                       -9\,(2\cdot10^{-5})-2\cdot10^{-4}\\
       &\ge 0.0012 a-0.00038 >10^{-5}(1+a+b).
 \end{aligned}
\]
这就证明 (17)。因 (6)–(7) 给
\(a^2+b^2\ge\|X\|_{\#,*}^2/32\)，恢复 (5) 中的尺度，得 (2)。特别任意高阶内荷即使二范数极大，也只能通过同一个负号的平方和参与无权配对，其余的作用被逆权 (7) 同时控制。

## 7　实迹、模型强度及适用边界

若允许 \(W(R\omega)=A(\omega)+iT(\omega)\)，其中 \(A\) 为实函数，此处不用 \(A\) 表远幅，则 (3) 的 \(B\) 需增加
\[
              D^0 A/(mH),\qquad D_l^0=|h_l(R)|^{-2}.
\]
理由是外侧出射解的径向导数虚部乘 \(R^2\) 对实迹给出的乘子正是 \(R^2\Im(h_l'/h_l)=|h_l|^{-2}\)，内场的虚部方程与实部无关。若
\[
                         \|D^0 A/(mH)\|_{\#,*}\le10^{-6},
\]
则 (2) 仍成立。事实上 (16) 之前的无权、有权误差只需各加 \(3\varepsilon,9\varepsilon\)，不改变 (16)。\(D^0\) 在高阶按阶乘平方衰减，不要求对实迹作角截断。

对上轮精确解有 \(N\asymp mH\)，所以这里的 \(mH^2\) 与 \(N^2/m\) 同阶。对任意重调的荷，本稿未给 \(N\lesssim mH\)，不能将 (2) 直接写成关于任意 \(N\) 的同阶下界。本稿也没有由远幅的两个对数常数反推 \(\|U-U_*\|_\#\) 小。若外迹离开固定邻域或两球传递关系改变，本证不排除更高次消去。

最后，原题每张实际声软壁的总场迹本来就逐点为零，不能把这里大的虚迹当成实际夹层的迹。第 144 轮的非局部壁条件可保幺正和互易，却没有提供这种局部零迹。本稿只限制上述双球源的调节方式，原题一般嵌套仍未决。全部为纸笔推导，未跑构建或数值扫描。
