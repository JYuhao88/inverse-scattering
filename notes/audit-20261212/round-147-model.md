# 第 147 轮　双球源可跨过角谱截点，并精确消去任意指定有限次数

[双球传递](round-144-model.md) · [高阶矩校正](round-145-model.md) · [固定外迹邻域的障碍](round-146-model.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　结论和尺度

波数一，指定一束 \(e^{id\cdot x}\)，\(d\) 为任意实单位向量。取充分大的整数 \(m\equiv2\bmod4\)，任意整数 \(K\ge m\)。这次将球距与**测试次数**联系起来，记
\[
 M=m+K,\qquad \lambda=M/m,\qquad
     r=\pi-1/M,\quad R=\pi+1/M,\qquad \Gamma_s=\partial B_s .
\]
存在两张光滑复密度给出的连续总场
\[
 W=e^{id\cdot x}-G*S,\qquad G(x)=\frac{e^{i|x|}}{4\pi |x|},\qquad
              S=\sigma_r\,dS_{\Gamma_r}+\sigma_R\,dS_{\Gamma_R},
\]
实部在整个闭外球为零，且对两张球面分别有
\[
       \int_{\Gamma_s} p(x)\sigma_{s,i}(x) W_j(x)\,dS_x=0
 \quad(i,j=1,2,\quad \deg p\le K).                                  \tag{1}
\]
下标指实部、虚部，\(p\) 为任意三元实多项式。两球内外离壁均满足真实 Helmholtz 方程，散射部分出射。选好两张实虚部迹中的虚部函数后，沿用[第 144 轮 §7](round-144-model.md) 的固定非局部壁条件，保留互易与完整散射算子幺正。加权消去只对指定入射成立。

用球 Bessel 函数 \(j_l,y_l,h_l=j_l+i y_l\)，设
\[
 H=\sqrt{4\pi(2m-3)}\,|y_{m-2}(R)|,\qquad
 \mathfrak n(S')=\|S'\|_{\rm TV}+\||G|*|S'|\|_\infty,\qquad
 n=\mathfrak n(\Re S),\quad N=\mathfrak n(S).
\]
下列界的常数及 \(m\) 的起始阈值均与 \(K,d\) 无关。设 \(A\) 为指定入射的远幅，\(\Pi_{<m}\) 保留严格低于 \(m\) 阶的球谐，则
\[
 \begin{split}
  n&\asymp\sqrt m/|y_m(R)|,\qquad N\asymp\|W\|_{L^2(B_5)}
                                  \asymp \lambda M H,\qquad
                               nN\asymp \lambda^2,\\
  \|A-2\pi i\Pi_{<m}(\delta_d+\delta_{-d})\|_\infty&\lesssim m^{-3/2}.
 \end{split}                                                       \tag{2}
\]
于是对任何固定倍数 \(K/m\) 都可超过[上轮](round-146-model.md) 的 \(m-3\) 次障碍，且 \(nN\asymp1\)（此处两侧常数允许依赖固定倍数）。更强地，沿任意 \(\log\lambda=o(m\log m)\) 的列，令 \(Z=\log(1/n),\ D=\log(2+N)\)，有
\[
                  \frac{\|A\|_2\log Z}{Z},\quad
                  \frac{\|A\|_2\log D}{D}\longrightarrow\sqrt{2\pi}. \tag{3}
\]
例如 \(K=\lceil e^m\rceil\) 亦可，但不再声称 \(nN\) 有界。这些是可达上界的构造，不声称 \(\lambda^2\) 代价必要。

**限制。** 外迹含一个远高于 \(m\) 的主分量，未落入上轮的固定邻域。两壁虚迹均非零，(1) 的次数虽可逐个指定，却每次都要重造模型。没有构造光滑声软障碍物的同测反例。

## 2　真实传递和待解的三组方程

全部密度绕 \(d\) 轴对称。在单位球面以面积配对 \(\langle\ ,\ \rangle\)，写 \(t=d\cdot\omega=\cos\theta,\ E_l=\sqrt{(2l+1)/(4\pi)}P_l(t)\)，\(P_l\) 为 Legendre 多项式。令 \(\mathcal P_j\) 为 \(t\) 多项式次数不超过 \(j\) 的实空间，\(\Pi_{\le j}\) 表示相应投影。三元权绕轴平均后在每张球上都属于 \(\mathcal P_K\)。

外球虚迹和内球虚荷为
\[
      T=H U,\qquad F=r^2\sigma_{r,2}(r\,\cdot)=M H X .
\]
取外球实迹、内球实荷均零，内域实部恒零。令
\[
 \begin{split}
 q_l+i b_l^0&=-i\,i^l\sqrt{4\pi(2l+1)}/h_l(R),\quad D_l^0=|h_l(R)|^{-2},\\
 \tau_l&=j_l(r)/j_l(R),\quad
 \delta_l=j_l(r)^2\left[y_l(r)/j_l(r)-y_l(R)/j_l(R)\right],\\
 C_l&=\frac{R^2}{M}\left(\Re(h'_l(R)/h_l(R))-j_l'(R)/j_l(R)\right),\\
 Q&=q-D^0 H U,\qquad B=C U+b^0/(M H).
 \end{split}
\]
\(C,\delta,\tau,D^0\) 表示对角乘子，\(q,b^0\) 是 \(E_l\) 基中的系数列。由[第 144 轮 (3)](round-144-model.md)，外壁面积加权实荷为 \(Q\)，面积加权虚荷为 \(M H(B-\tau X)\)，内壁虚迹为 \(H(\tau U+M\delta X)\)。这里 \(M\) 只替代壳厚和虚荷缩放，\(H\) 仍由第 \(m-2\) 阶定义。求解
\[
 \begin{split}
       &\langle p U,Q\rangle=0,\\
       &\langle p U,B-\tau X\rangle=0,\\
       &\langle p X,\tau U+M\delta X\rangle=0
                         \qquad(p\in\mathcal P_K).
 \end{split}                                                        \tag{4}
\]
由同一传递公式，解出有限展开 \(U,X\) 即得到 §1 的场，无需再假定积分方程可解。

以下分工。低于 \(m\) 的外迹系数固定为
\[
      U_-=\sum_{l<m}\frac{q_l}{D_l^0 H}E_l
                    = E_{m-2}+O_{\mathcal C}(m^{-2}),\qquad
             \|f\|_{\mathcal C}=\sum_l|f_l| .                        \tag{5}
\]
因为 \(m\equiv2\bmod4\)，最高的低偶阶系数恰为一，前面偶阶按阶乘比衰减，奇阶总和是 \(O(1/H)\)，见[第 145 轮 (3)](round-145-model.md)。另取远离这些阶的外迹带，使
\[
  U=V+A_0 Z_1,\qquad V\in\mathcal P_{6M},\quad\Pi_{<m}V=U_-,
   \qquad A_0=a_0\lambda.                                         \tag{6}
\]
\(a_0\ge1\) 为事后选定的绝对大数。§§3–4 只要求 \(Z_1\) 的阶落在 \([10M,C_* M]\) 内且 \(\|Z_1\|_\infty\le C_*\)，其中 \(C_*\) 为固定常数。将证明第一组可精确解出，并有
\[
             \|V\|_1\lesssim1,\quad\|V\|_\infty\lesssim\lambda,
           \quad |V_m|\lesssim m^{-3/2}.                             \tag{7}
\]
\(V_m\) 为单个系数。这里的常数最终独立于 \(a_0,C_*\)，但充分大阈值允许依赖这两个固定数。由 (5) 高于 \(m\) 的外迹可以很大，却只经急剧变小的乘子 \(D^0\) 影响第一组。

## 3　随荷移动的求积节点

先令 \(V\) 遍历 (6) 的仿射空间中 \(\|V\|_1\le C_0\) 的闭球截面，\(C_0\) 固定充分大。写
\[
                    q^*=Q/q_m,\qquad q^\flat=\Pi_{\le 2M}q^* .
\]
此处 \(q_m\) 始终指球的固定实系数，非零。由 (5) 低于 \(m\) 的 \(q^*\) 系数全零。对其余阶，一致有
\[
 \begin{split}
 |(q^*)_m-1|&\lesssim_{C_0} m^{-3/2},\\
 \sum_{l>m}(1+l/m)|(q^*)_l|&\lesssim_{C_0}m^{-2},
          \qquad \|q^*-q^\flat\|_\infty\le m^{-M/2}.                \tag{8}
 \end{split}
\]
具体地，[第 143 轮 (6)](round-143-model.md) 的大阶式对 \(r,R\) 所在紧区间一致，故对 \(l\ge m\)
\[
 \frac{H D_l^0}{|q_m|}\le C m^{-2}(C/m)^{2(l-m)},\qquad
 \frac{|q_l|}{|q_m|}\le C\sqrt{(l+1)/m}\,(C/m)^{l-m}.
\]
\(l=m+1\) 为奇阶，分子中的 \(|y_l|\) 可换成 \(|j_l|\)，此项快于任意负幂。又 \(|V_l|\le C C_0\sqrt{l+1}\)。\(A_0 Z_1\) 的系数至多 \(C a_0 C_*\lambda\)，只出现在 \(l\ge10M\)。在 \(l>2M\) 上 \(l-m\ge3l/4\)，所有固定多项式损失均可吸收进阶乘尾，得 (8)。这一步对任意大 \(K\) 一致。

**定位节点。** 令 \(\theta_i\in(0,\pi)\) 为 \(E_m(\cos\theta)\) 的 \(m\) 个根，按角度排序。\(q^\flat\) 也恰有 \(m\) 个根 \(\theta_i'\)，均简单，且
\[
                 |\theta_i'-\theta_i|\le C_{C_0}m^{-3}.             \tag{9}
\]
以下给出不靠固定次数扰动的证明。令 \(s=\sin\theta,\ g_l=\sqrt s E_l(\cos\theta)\)。由[第 146 轮 §4](round-146-model.md)，\(\|g_l\|_\infty\lesssim1\)，且
\[
       g_l''+q^{(l)}g_l=0,\qquad
       q^{(l)}=(l+1/2)^2+1/(4s^2).
\]
在两端各长 \(c/m\) 的区间，\(c>0\) 固定充分小，由 \(|P_m'|\le m^2\) 有 \(|E_m|\gtrsim\sqrt m\)；(8) 给 \(q^\flat\) 同一下界，其余项一致至多 \(C_{C_0}m^{-3/2}\)。在剩余部分，\(q^{(m)}\lesssim m^2\)，且 \(g_m'^2+q^{(m)}g_m^2\) 在赤道最小，因其导数为 \((q^{(m)})'g_m^2\)。赤道初值得最小值 \(\gtrsim m^2\)。故在 \(|g_m|<c_1\) 内 \(|g_m'|\gtrsim m\)，可取 \(c_1\) 使这些小区间远离上述两端的截点。各区间都单调跨零。根距至少 \(c_2/m\)，由两根间的方程及 Poincaré 不等式即得。

另一方面赤道最大的量 \(g_l^2+g_l'^2/q^{(l)}\) 给 \(|g_l'|\lesssim l\) 于剩余部分、\(l\ge m\)。由 (8)，\(\sqrt s q^\flat-(q^*)_m g_m\) 在此处的函数和导数分别是 \(O_{C_0}(m^{-2}),O_{C_0}(m^{-1})\)。所以每个小区间保留唯一根，别处无根，(9) 成立，且新根连续依赖输入 \(V\)。

**原求积与移动后的权。** 取 \(E_m\) 的 Gauss–Legendre 求积权 \(w_i\)，按 \(2\pi\,dt\) 归一。对原节点，次数至多 \(2m-1\) 精确。确实先按 \(E_m\) 除法再对余式插值即可，对 Lagrange 基函数的平方积分给权严格正。于是
\[
 T_0:\mathcal P_{m-1}\longrightarrow\ell^2(w),\qquad
           T_0 f=(f(\cos\theta_i))_i
\]
等距且满，\(w_i^{-1}=\sum_{l<m}E_l(\cos\theta_i)^2\le m^2/(4\pi)\)。令 \(T'\) 在新节点采样，权仍用 \(w_i\)。有
\[
                \|T'-T_0\|\le C_{C_0}/m.
\]
因为 \(\|\partial_\theta E_l\|_\infty\lesssim(l+1)^{3/2}\)（见上轮的能量界和极点导数界），对每列使用 (9)，再平方相加，\(\sum_i w_i=4\pi\)。特别 \(\|(T')^{-1}\|\le2\)。

取 \(c=((T')^*)^{-1}U_-\)，权内积用于伴随。则 \(\|c\|_{\ell^2(w)}\le 2\|U_-\|_2\)，并且
\[
                  \max_i |c_i|\le C_{C_0}.
\]
确实 \(c-T_0 U_-\) 在加权二范数中至多 \(C_{C_0}/m\)，由 \(w_i\) 下界可逐点控制。原节点处 \(U_-\) 一致有界，因 \(E_m=0\)，\(E_{m-2}-E_m\) 一致有界见[上轮 (10)](round-146-model.md)，再用 (5)。

令 \(\nu\) 是新纬圈上均匀分布的正测度，各圈质量 \(w_i\)，\(\nu_c\) 则用有向质量 \(w_i c_i\)。对任意弦半径 \(u\) 有
\[
                    \nu(B(x,u))\lesssim (u+1/m)^2 .                \tag{10}
\]
先对原纬圈证明。绕轴平均后原求积对球面总次数至多 \(2m-1\) 的多项式精确。以 \(x\) 为极点的投影核
\(
 D_x(y)=\sum_{l<m}(2l+1)P_l(x\cdot y)/(4\pi)
\)
满足 \(\int D_x^2=m^2/(4\pi)\)，且弦半径 \(1/(2m)\) 内 \(D_x\gtrsim m^2\)，由 \(|P_l'|\le l^2\) 即知。对平方精确求积给出小帽质量 \(O(m^{-2})\)，再用覆盖得一般半径。由 (9) 移到新圈时只需给半径增加 \(1/m\)。

对 \(0<u\le1/m\) 还能改为 \(\nu(B(x,u))\lesssim u/m\)。确实，令 \(s_i=\sin\theta_i'\gtrsim1/m\)，用 \(O(ms_i)\) 个弦半径 \(1/m\) 的帽盖住整条新纬圈，由 (10) 得 \(w_i\lesssim s_i/m\)。半径 \(u\) 的帽因根距下界只交 \(O(1)\) 条纬圈，每条所取弧长比例至多 \(C u/s_i\)，由圆上弦长公式即得。此处使用了各圈的均匀分布。

## 4　第一组的精确解

令 \(\mathcal J\) 为球谐乘子 \(\chi(l/(3M))\)，其中光滑实函数 \(\chi\) 在 \([0,1]\) 为一，在 \([2,\infty)\) 为零。其核满足
\[
     |\mathcal J(x,y)|\le C M^2(1+M^2|x-y|^2)^{-2}.                  \tag{11}
\]
用[第 145 轮 §5](round-145-model.md) 的两次差分证明即可。乘 \(1-t\) 把乘子列 \(b_l\) 换为
\(b_l-[l b_{l-1}+(l+1)b_{l+1}]/(2l+1)\)，低阶常数段完全消去（含零阶），故两次后只在 \(l\asymp M\) 处有 \(O(M^{-4})\) 的系数。由 \(|P_l|\le1\) 及直接求和得 (11)。核对球面积绝对行列积分有界，对 \(\nu\) 的积分由 (10) 和§3 末的小帽改进在 \(1/M\) 及二倍环求和得 \(O(\lambda)\)。故
\[
 \begin{split}
 V^0&=\mathcal J\nu_c\in\mathcal P_{6M},\qquad
         \|V^0\|_1\le C,\qquad \|V^0\|_\infty\le C_{C_0}\lambda,\\
 \|f\|_{L^2(\nu)}&\le C\sqrt\lambda\|f\|_2
                         \qquad(f\in\mathcal P_{3M}).               \tag{12}
 \end{split}
\]
第一行的一范数只用 \(\sum_i w_i |c_i|\le C\)，故常数独立于 \(C_0\)。第二行对 \(f=\mathcal J f\) 用 Schur 估计。由构造，
\[
 \Pi_{<m}V^0=U_-,\qquad
            \langle p q^\flat,V^0\rangle=0\quad(p\in\mathcal P_K).
\]
后式因 \(p q^\flat\) 次数至多 \(3M\)，故等于该多项式对 \(\nu_c\) 的积分。又 \(|(V^0)_m|\le C_{C_0} m^{-3/2}\)，由 (9)、原节点 \(E_m=0\) 与导数界即得。

**无穷尾的改正。** 上述正交只对 \(q^\flat\)，实际荷的尾即使极小也不能舍去。先证对所有 \(p\in\mathcal P_K\)
\[
 \|q^\flat p\|_2\gtrsim \lambda^{-1}\|p\|_2,\qquad
 \|\Pi_{[m,3M]}(q^\flat p)\|_2\gtrsim\lambda^{-3/2}\|p\|_2 .           \tag{13}
\]
在角区间删去两端及各新根旁半径 \(\eta/M\) 的小段，\(\eta\) 固定充分小。余处 \(|\sqrt s\,q^\flat|\gtrsim\eta m/M\)。在 §3 的低值区由新根旁的一致斜率得到，在靠极点处用 \(|q^\flat|\gtrsim\sqrt m\) 和 \(s\gtrsim\eta/M\)。被删段至多占 \(p(\cos\theta)\) 的 \(d\theta\) 平方质量一半。确实可在同中心放两两不交的半径 \(c_3/M\) 段（两端用单侧），\(c_3\) 是由根距固定的小常数。在每个大段 \(I\) 上
\[
 \sup_I |p|^2\lesssim M\int_I |p|^2d\theta+
                         M^{-1}\int_I|\partial_\theta p|^2d\theta .
\]
乘 \(2\eta/M\) 求和，三角多项式的导数二范数至多 \(K\) 倍原二范数，由余弦展开即可。取 \(\eta\) 小给出所需质量。于是
\(\int |p|^2|\sqrt s q^\flat|^2 d\theta
 \gtrsim\lambda^{-2}\int|p|^2d\theta\)，得首式。为得第二式，将 \(q^\flat p=f_-+f_+\) 分成 \(m\) 以下和其余两部分。新根上 \(f_-=-f_+\)，故
\[
       \|f_-\|_2\le2\|T'f_-\|_{\ell^2(w)}=
            2\|f_+\|_{L^2(\nu)}\le C\sqrt\lambda\|f_+\|_2 .
\]

记 \(\mathcal L\) 是从 \([m,3M]\) 轴对称球谐到 \(\mathcal P_K\) 的算子
\[
                  \mathcal L f=\Pi_{\le K}(q^* f).
\]
由 (13) 及 (8)，其伴随下界至少 \(c\lambda^{-3/2}\)，故有随 \(V\) 连续的右逆
\(\mathcal L^\dagger=\mathcal L^*(\mathcal L\mathcal L^*)^{-1}\)，范数 \(O(\lambda^{3/2})\)。取
\[
 f=-\mathcal L^\dagger
       \Pi_{\le K}\big[(q^*-q^\flat)(V^0+A_0 Z_1)\big] .
\]
由 (8)、(12)，
\[
  \|f\|_\infty\lesssim M\|f\|_2
                 \le C_{C_0,a_0,C_*} M\lambda^{5/2} m^{-M/2}
                 \le m^{-M/3}.
\]
第一步为球谐加法定理。由于 \(Z_1\) 与全部 \(p q^\flat\) 正交，恰有
\[
             \Pi_{\le K}\big[q^*(V^0+f+A_0 Z_1)\big]=0 .
\]
注意这里的 \(q^*\) 仍由**输入** \(V\) 计算。最后令 \(V\mapsto V^0+f\)。先由 (12) 的绝对一范数界和 \(\|U_-\|_1\le C\) 选 \(C_0\)，再取 \(m\) 充分大；此映射连续且把非空有限维紧凸截面映入自身。由 Brouwer 有不动点。至此 (6)–(7) 和 (4) 第一组全都精确成立。不需随后的步骤对这一不动点作连续选择。

## 5　两个高阶带所用的矩估计

以下只用绝对固定的比例。记
\(\|p\|_{1,*}=\tfrac12\int_{-1}^1|p|dt\)，在 \(\mathcal P_K\) 上以此为范数，对偶范数记作 \(\|\cdot\|_*\)，\(\mathcal I(p)=\tfrac12\int_{-1}^1 p\,dt\)。取整数
\[
              n_1=C_1 M,\qquad L_1=C_2 n_1,\qquad L_2=3L_1
\]
其中 \(C_1,C_2\) 为足够大的绝对整数。取[第 145 轮 §5 (12)](round-145-model.md) 的非负归一化圆周核 \(J_{n_1}\)，即将
\(\big|\sum_{j=0}^{\lfloor n_1/2\rfloor-1}e^{ij\theta}\big|^4\)
按积分归一。写
\[
 \begin{split}
 P_y(\cos\theta)&=(J_{n_1}*y)(\theta),\qquad
              a(\theta)=\sqrt{(\pi/2)|\sin\theta|},\\
 Z_i&=E_{L_i} P_a,\qquad
 \gamma=-M\delta_{L_2},\qquad
                      \mathcal D_l=-M\delta_l/\gamma .
 \end{split}
\]
\(y\) 为圆周上任意实偶有界函数。\(P_y\) 为次数至多 \(n_1\) 的多项式，\(\|P_y\|_\infty\le\|y\|_\infty\)。\(Z_i\) 的阶落在 \(L_i\pm n_1\)，乘 \(P_y\) 后在 \(L_i\pm2n_1\)，由乘 \(t\) 的三项递推。这两个大带相距超过 \(K\)，第一个的左端也超过 \(10M\)。\(\gamma\) 有固定正上下界，\(\|Z_i\|_\infty\) 有固定上界，均允许依赖两个已选绝对整数。

需要以下两个推论。

1. 每个泛函 \(\ell\) 都可精确表示成
\[
             \ell(p)=\langle p Z_1,Z_1 P_y\rangle,\qquad
                                    \|y\|_\infty\le 2\|\ell\|_* .     \tag{14}
\]
2. 存在绝对 \(\epsilon_*>0\)，若 \(\|\mathcal R-\mathcal I\|_*\le\epsilon_*\)，则有 \(\|z\|_\infty\le1\) 使得
\[
         \langle p Z_2(1+P_z),\mathcal D[Z_2(1+P_z)]\rangle
                                     =\mathcal R(p).                 \tag{15}
\]

为说明这些推论的统一性，复核[第 145 轮 §§5–6](round-145-model.md) 的适用范围。那里的 \(m\) 在核与球乘子估计中一律换成 \(M\)。只在测试时用 \(K\le M\)，没有用 \(K=M-3\)、\(M\) 的奇偶性或关于低阶外迹的假设。

具体地，设 \(L\) 为 \(L_1,L_2\) 之一，\(Z=E_L P_a\)，\(\xi=n_1/L\)。对 \(\|y\|_\infty\le1\) 记 \(Z(y)=Z(1+P_y)\)。令 \(\mathcal A\) 在第一带为恒等，在第二带为 \(\mathcal D\)。按该轮 (13)–(15)，
\[
 \left\|\big[p\mapsto\langle p Z(y),\mathcal A Z(y)\rangle\big]
   -\big[p\mapsto\mathcal I(p(1+P_y)^2)\big]\right\|_*
         \le C(\sqrt{\xi}+\sqrt{M/n_1}).                            \tag{16}
\]
关键步骤为 \(|Z(y)|\lesssim\sqrt{(s+1/n_1)/(s+1/L)}\) 和
\(\|(\mathcal A-1)Z(y)\|_\infty\lesssim\sqrt\xi\)。后者第一带无需估计，第二带用该轮 (14)，其证明对任意 \(L/n_1\) 足够大一致。由 \(\int |p|d\theta\lesssim M\|p\|_{1,*}\)，有 \(\int_{S^2}|p|Z(y)^2\lesssim\|p\|_{1,*}\)，故可先换成恒等乘子。再用
\[
  2\pi s E_L^2=\pi^{-1}(1+\sin((2L+1)\theta))+O((1+Ls)^{-1}).
\]
余项损失 \(O(M/n_1)\)，振荡项对 \(p P_a^2(1+P_y)^2\) 一次分部损失 \(O(n_1/L)\)，用圆周一阶导一范数至多次数乘原一范数的固定常数。以 \(a\) 代 \(P_a\) 损失 \(O(\sqrt{M/n_1})\)，均以测试一范数计。这就给 (16)。

令 \(\mathcal B y(p)=\tfrac12\int_0^\pi p(\cos\theta)y(\theta)\sin\theta\,d\theta\)。由 Hahn–Banach 每个泛函有原像，范数不超过泛函范数。将 \(y\) 换为 \(J_{n_1}*y\) 的算子误差 \(O(M/n_1)\)，因为将卷积移到 \(p|\sin\theta|\) 后，其弱导数一范数为 \(O(M\|p\|_{1,*})\)，而核的一阶矩为 \(O(1/n_1)\)。在第一带对 (16) 用 \(y,-y\) 之差除四，得到 (14) 的线性映射距 \(\mathcal B\) 小于 \(1/2\)。逐次对残差取 \(\mathcal B\) 的原像，几何级数即给 (14)。在第二带，(16) 的左侧二次映射的常数项近于 \(\mathcal I\)，线性项近于 \(2\mathcal B\)，二次双线性项由极化一致有界。先取固定小半径使二次项在该球内的 Lipschitz 常数小于 \(1/4\)，再定 \(C_1,C_2\) 使线性误差小于 \(1/4\)，常数误差小于该半径的 \(1/4\)。取 \(\epsilon_*\) 为半径的 \(1/4\)，从零起逐次对残差取 \(2\mathcal B\) 的原像，每步修正至多残差的一半，下一残差至多原残差的 \(1/4\)，且都留在原球内，得 (15)。

## 6　全带宽上一致的传递估计

置 \(J_b=L_1+2n_1\)，\(J_*=L_2+2n_1\)。在次数至多 \(J_*+K\le c_*M\) 的多项式上，乘子
\[
                   C,\quad \tau,\quad\tau^{-1},\quad M\delta
\]
的一致范数算子界只依赖固定的 \(c_*\)。这里需要覆盖从零到最高阶的整个区间。

证明如下。对 \(1\le l\le c_*M,\ x=l/M\)，在 \([r,R]\) 上
\(j_l'/j_l=l/s+O(1),\ h_l'/h_l=-(l+1)/s+O(1)\)，由[第 146 轮 §3](round-146-model.md) 的大阶估计及固定正角阶在 \(\pi\) 处 \(j_l\ne0\)。故
\[
 \begin{split}
 C_l&=-2\pi x+O_{c_*}(M^{-1}),\\
 \tau_l^{\pm1}&=\exp(\mp2x/\pi)+O_{c_*}(M^{-1}),\\
 M\delta_l&=-\pi^{-2}\int_0^2 e^{-2xz/\pi}\,dz+O_{c_*}(M^{-1}).
 \end{split}                                                       \tag{17}
\]
末式由 Wronskian 直接把 \(M\delta_l\) 写为
\(-M\int_r^R [j_l(r)/j_l(s)]^2s^{-2}\,ds\)，再置 \(s=r+z/M\)。特别地 §5 的 \(\gamma\) 有固定正下界。零阶单算，有
\[
 \tau_0=-R/r,\qquad d_M:=M\delta_0
       =2M\sin(1/M)\cos(1/M)/r^2\longrightarrow2/\pi^2,\qquad
 (C)_{l=0}=-R^2\cot(1/M)/M .
\]
因此只需另加有界的零阶投影。

(17) 各余项在二范数算子意义是 \(O_{c_*}(M^{-1})\)，而该带内从二范数升至一致范数至多损失 \(O_{c_*}(M)\)，故余项已够用。对每个主项 \(f(l/M)\) 先减去标量 \(f(0)\)，余下的函数在 \(x>c_*\) 光滑截至 \(2c_*\) 以外为零。对 \(l\ge1\) 作光滑二倍分解，在 \(l\asymp h,\ h=1,2,4,\ldots\le4c_*M\) 的每一块上，按 \(l/h\) 变量的前四阶导数及函数本身都为 \(O_{c_*}(h/M)\)，因在零处消失。用 (11) 的两次差分论证，核的绝对行积分至多 \(C_{c_*}h/M\)，有界小 \(h\) 也可直接求和。求和给一致界。这一步不要求球谐硬截断在一致范数上有界。

## 7　两张壁的虚部方程

令 \(B^\sharp=\Pi_{\le J_b}B\)。这里仅 \(b^0\) 会被截断，其系数有阶乘衰减，所有截断均一致有界。由 (6)、(7) 和 §6，
\[
             \|B^\sharp\|_\infty+\|\tau U\|_\infty
                   \lesssim (1+a_0)\lambda .
\]
置 \(T_*=b_*\lambda\)，\(b_*\) 为另一个待定绝对大数。先取
\[
         X_{\rm lo}=T_* E_0+Y,\qquad
         Y=\tau^{-1}[B^\sharp+T_* Z_1 P_y].
\]
对 \(p\in\mathcal P_K\)，\(pU\) 次数至多 \(J_b\)，且 \(pV\) 与 \(Z_1P_y\) 正交，\(pZ_1\) 与 \(E_0\) 正交。因此
\[
 \langle pU,B-\tau X_{\rm lo}\rangle=
         -T_*[\tau_0\langle pV,E_0\rangle+
                      A_0\langle pZ_1,Z_1P_y\rangle].
\]
由 (14) 取 \(y\) 使右侧全为零，且
\(\|y\|_\infty\lesssim\|V\|_\infty/A_0\lesssim 1/a_0\)。
\(X_{\rm lo}\) 的次数至多 \(J_b\)，故 §6 给
\[
 \|\tau U\|_\infty+\|Y\|_\infty+\|M\delta Y\|_\infty
                \lesssim T_*\epsilon,\qquad
          \epsilon=(1+a_0)/b_*+1/a_0 .                              \tag{18}
\]
这些常数可依赖两个固定带宽比例，与 \(a_0,b_*,m,K\) 无关。

考虑余下的泛函
\[
      \mathcal R(p)=
       \frac{\langle pX_{\rm lo},\,\tau U+M\delta X_{\rm lo}\rangle}
             {T_*^2 d_M}.
\]
两因子中的零阶主项相乘恰给 \(\mathcal I(p)\)，其余由 (18) 得
\(\|\mathcal R-\mathcal I\|_*\lesssim\epsilon+\epsilon^2\)。
先选 \(a_0\) 再选 \(b_*\) 充分大，使该误差至多 \(\epsilon_*\)，且 \(|Y_0|\le T_*/2\)。至此所有带宽比例和幅度常数都已固定；§§3–4 的 \(m\) 阈值可最后选定，与 \(K\) 无关。用 (15) 取 \(z\)，置
\[
                  X=X_{\rm lo}
                  +T_*\sqrt{d_M/\gamma}\,Z_2(1+P_z).                \tag{19}
\]
增加的带与 \(pU\) 正交，故保留第二组。第三组的交叉项因阶差超过 \(K\) 全零，增加的自配对恰为
\(-T_*^2 d_M\mathcal R(p)\)。第一组不含 \(X\)。这就解出 (4) 全部精确等式。

## 8　强度、远幅和反向检验

由 (18)、(19) 和 §6，
\(\|X\|_\infty+\|\tau X\|_\infty+\|B\|_\infty\lesssim T_*\)，且 \(X_0\ge T_*/2\)。由 (8)，
\(\|Q/q_m-E_m\|_\infty\lesssim1/m\)。
\(\|E_m\|_3\) 一致有界（用 \(\sqrt{\sin\theta}|E_m|\lesssim1\)），故由二范数归一知其一范数有正下界。球面密度的三范数由 Hölder 控制总变差与绝对牛顿势，反向用 \(X_0\) 和 \(Q\) 的一范数得
\[
                n\asymp|q_m|,\qquad N\asymp MHT_* .
\]
由于 \(|q_m|H\asymp m|y_{m-2}(R)/y_m(R)|\asymp1/m\)，得 \(nN\asymp\lambda^2\)。内球虚迹的零阶系数是
\(H(\tau_0 U_0+d_M X_0)\asymp HT_*\)，因 \(U_0=O(1/H)\)。在球内此模再乘 \(j_0(\rho)/j_0(r)\)，\(j_0(r)\asymp M^{-1}\)，故给出 \(\|W\|_{L^2(B_5)}\) 所需下界，上界由势直接得到。

低于 \(m\) 阶，由 (5)，奇阶总场恰为对应入射项，偶阶恰为
\(-i\,i^l\sqrt{4\pi(2l+1)}\,y_l(\rho)E_l\) 于外球之外。减去入射取出射远幅即为 (2) 中的低阶投影。其余阶先取外球声软解，远幅尾一致为 \(O((C/m)^{2m})\)，见[第 143 轮 (9)](round-143-model.md)。再加外迹 \(iHU\) 对这些阶的贡献，其远幅一致范数至多
\[
 \frac{C H\sqrt m}{|h_m(R)|}
     \sum_{l\ge m}\sqrt{(l+1)/m}\,(C/m)^{l-m}|U_l|
                         \lesssim m^{-3/2}.
\]
前因子是 \(O(1/m)\)，和式的首项由 (7) 是 \(O(m^{-3/2})\)，其余的 \(V\) 用 \(|V_l|\lesssim\sqrt{l+1}\) 求和给 \(O(m^{-1/2})\)。新增的高带从 \(10M\) 之后才开始，足以吸收 \(\lambda\) 损失。于是 \(\|A\|_2^2\sim2\pi m^2\)，且
\(Z=m\log m+O(m),\ D=m\log m+O(m)+2\log\lambda\)，得到 (2)、(3)。

最后作三个范围核对。

* (16) 取第一带及 \(y=0\) 给 \(\|Z_1\|_2\gtrsim1\)。因此与[上轮](round-146-model.md) 的 \(E_{m-2}-E_{m+2}\) 相比，仅高带就给 \(\#\) 距离下界 \(cA_0\sqrt{L_1/m}\)。外迹和球距都改过，固定邻域结论不受影响。
* 内球上 \(p=X(\tau U+M\delta X)\) 已是次数至多 \(2J_*=O(m+K)\) 的多项式。两因子的零阶系数皆非零，故乘积非零。以它作权，(4) 第三组变为严格正的平方积分，除以它的一致范数仍然如此。该权在内球上取 \(t=d\cdot x/r\) 即可。故本构造中首次能检出非零配对的次数在 \(K+1\) 与 \(2J_*\) 之间，数量级恰为 \(K\)。
* 置 \(T_s=W_2(s\,\cdot)\)。两张函数均非零，按[第 144 轮 §7](round-144-model.md) 固定它们，要求新场的迹分别落在 \(\mathbb C T_s\)，相应荷与 \(T_s\) 配对为零。该处秩一公式只需双壁常权条件和非零外迹，故给出 §1 所述完整幺正性。它没有给出其他入射的高阶消去。这里两张壁仍是有跳跃源的非局部模型，(1) 也不能替代原题的逐点 Dirichlet 条件。

## 9　反向界。固定低阶外迹时，原球距不允许无界倍数和有界乘积并存

现在将 \(M\ge m\) 与 \(K\ge m\) **独立选取**，仍用 \(r,R,H\) 和 (4) 的缩放。保留球内实部为零和低阶条件 \(\Pi_{<m}U=U_-\)，但放开外迹其余部分和内球虚荷，允许任意光滑函数，包括非轴对称项。投影及范数改在全部球谐上。只要求 (4) 的第一组对全部轴对称次数 \(\le K\) 的权成立，另两组只要求常权。则绝对一致地有
\[
 N\ \gtrsim\ mH\sqrt{M/m}\,\min(K/m,L_m),\qquad
 L_m=\begin{cases}
       m/(\log(2m))^{1/4},&\text{一般情形},\\
       m,&U\text{ 绕 }d\text{ 轴对称}.
     \end{cases}                                                   \tag{20}
\]
第二种情形仍允许内球虚荷不对称。特别在 \(n\asymp |q_m|\) 的尺度，固定原球距 \(2/m\) 且 \(nN=O(1)\) 时必有 \(K=O(m)\)。若按 §1 缩短球距，则在 \(m\le K\le mL_m\) 有 \(nN\gtrsim (K/m)^{3/2}\)，与构造的二次上界还有差距。本节没有放开低阶固定条件。

记
\[
     \|U\|_+^2=\sum_{l\ge0}(1+l/m)\|\Pi_l U\|_2^2
\]
其中 \(\Pi_l\) 投影至单阶，\(\|\cdot\|_-\) 用倒数权。按[上轮 §§2–3](round-146-model.md)，各方位用同一乘子，后两组常权相加给
\[
             d_M X_0^2=\sum_{l\ge1}(-M\delta_l)\|\Pi_l X\|_2^2
                                       -\langle U,B\rangle .
\]
右侧和式非负。正阶 \(-MC_l=R(2l+1)+O(1)\)，零阶 \(C_0<0\)。固定小正阶的 \(U\) 系数为 \(O(1/H)\)，而 \(U_{m-2}=1\)，整个低阶部分二范数有界。故
\(-M\langle U,B\rangle\gtrsim m\|U\|_+^2\)，其中 \(b^0/H\) 的贡献至多 \(C\|U\|_+/H\)。于是
\[
              N\gtrsim MH|X_0|\gtrsim\sqrt{mM}\,H\|U\|_+ .          \tag{21}
\]
另记 \(\eta=Q/q_m-E_m\)，对球面函数 \(h\) 置
\(\mathcal H_m(h)^2=\|h\|_2^2+m^{-2}\|\nabla_{S^2}h\|_2^2\)。有
\[
 \mathcal H_m(\eta)\lesssim m^{-2}(1+\|U\|_+),\qquad
 \mathcal H_m(\Pi_{>m}\eta)\lesssim m^{-2}+m^{-4}\|U\|_+ .          \tag{22}
\]
确实，低于 \(m\) 的阶已精确消去。入射项 \(q/q_m-E_m\) 在 \(l\ge m\) 部分的首阶为零，\(m+1\) 阶由奇性快于任意负幂，余项用 §3 在 (8) 后的阶乘比，连同权 \(1+l/m\) 求绝对和仍是 \(O(m^{-2})\)。另一项在每个 \(l\ge m\) 上为 \(-(HD_l^0/q_m)\Pi_l U\)。将乘子模乘 \(1+l/m\)，上界在 \(l=m\) 为 \(Cm^{-2}\)，在 \(l>m\) 为 \(Cm^{-4}\)。因此按全体球谐正交求和即得 (22)，此处不要求 (6)，也不需要控制每阶内的方位数。

**构造有小负半阶范数的余式。** 取
任意整数 \(2\le J\le m,\ 5mJ\le K\)。稍后按两种情形选 \(J\)。令 \(w=E_m(t)\)，\(s=\sin\theta=\sqrt{1-t^2}\)，
\[
 A=c s^2 w^2,\quad
 R_J(a)=\left[\frac{\sin(J\arcsin\sqrt a)}{J\sqrt a}\right]^4,
 \qquad
 G_J=\frac{t(1-t^2)}{m}\,wR_J(A),\qquad f_J=G_J'(t).
\]
固定 \(c>0\) 足够小使 \(0\le A\le1/2\)。\(R_J\) 在零处取一，是次数 \(2(J-1)\) 的多项式，由正弦倍角公式和奇偶性可知。在 \([0,1/2]\)
\[
 |R_J(a)|\lesssim(1+J^2a)^{-2},\qquad
 |aR_J'(a)|\lesssim\min(J^2a,(1+J^2a)^{-3/2}).
\]
后一界的大参数段直接求导，小参数段用 Markov 不等式。由
\((1-t^2)P_m'=m(P_{m-1}-tP_m)\) 和三项递推，
\[
 f_J=c_m E_{m-2}+w p,\qquad
 c_m=\frac{m-1}{2m-1}\sqrt{\frac{2m+1}{2m-3}}\longrightarrow\tfrac12,
 \qquad \deg p\le5mJ\le K,\qquad \|p\|_\infty\lesssim J .            \tag{23}
\]
确实，先将 \(R_J\) 换成一，令 \(L=t(1-t^2)\)，所得商为
\(p_0=L'/m+m/(2m-1)-t^2\)。余下项均被 \(w\) 整除，因 \(R_J(A)-1\) 被 \(w^2\) 整除。具体有
\[
 f_J=\frac1m\big[L'w R_J(A)+Lw'(R_J(A)+2A R_J'(A))
                            -2t^2 w A R_J'(A)\big].
\]
在 \(\sin\theta\gtrsim1/m\) 上由 §3 的 \(g_m,g_m'\) 界得
\(|L w'|/m\lesssim\sqrt{s}\)，端部由 \(|P'_m|\le m^2\) 也得同一界。又
\((|R_J(A)-1|+|A R_J'(A)|)/|w|\lesssim J\)，得商的一致范数界。

记 \(\psi=(1+J^2 A)^{-3/2}\)，则
\[
      |f_J|\lesssim\psi,\qquad
      |G_J|/s\lesssim (mJ)^{-1}\psi,\qquad
                           \int_0^\pi\psi^2d\theta\lesssim1/J .    \tag{24}
\]
前两项由上式及 \(|w|/m\lesssim1\) 直接得到。末项先除去 §3 的两端 \(O(1/m)\) 小段，代价至多 \(C/J\)。其余处 \(A=c s\,g_m^2\)，在 \(|g_m|\ge c_1\) 上积分至多 \(C/J^2\)。在每个围绕原根 \(\theta_i\) 的小值区间，\(s\asymp\sin\theta_i\)，因该段长 \(O(1/m)\) 且距极点至少固定常数乘 \(1/m\)。用 \(|g_m'|\gtrsim m\) 换元，代价至多 \(C/(mJ\sqrt{\sin\theta_i})\)。根距下界给 \(\sum_i(\sin\theta_i)^{-1/2}\lesssim m\)，证毕。

由 (24) 有 \(\|f_J\|_2\lesssim J^{-1/2}\)。另 \(G_J\) 两端为零，故对任意光滑球面函数 \(v\)，先绕轴平均再分部积分，
\[
  |\langle f_J,v\rangle|\le\|G_J/s\|_2\,\|\nabla_{S^2}v\|_2
                                  \lesssim (m J^{3/2})^{-1}
                                               \|\nabla_{S^2}v\|_2 .
\]
因此 \(f_J\) 常数阶为零，且以 \(1/[l(l+1)]\) 为权的平方和至多 \(C/(m^2 J^3)\)。与无权平方和用 Cauchy 不等式即得 \(\|f_J\|_-\lesssim 1/J\)。

以 (23) 的 \(p\) 检验第一组，因 \(\langle U,E_{m-2}\rangle=1\) 得
\[
 c_m=\langle U,f_J\rangle+\langle U,p\eta\rangle,\qquad
               |\langle U,f_J\rangle|\lesssim \|U\|_+/J .          \tag{25}
\]
仅用 \(\|p\|_\infty\lesssim J\) 和 (22) 的二范数界，第二项绝对值就至多 \(CJm^{-2}\|U\|_+(1+\|U\|_+)\)。当 \(J\le m^{2/3}\) 时若 \(\|U\|_+<c'J\)，取充分小绝对 \(c'>0\) 即矛盾。由此已得将 (20) 中 \(L_m\) 换成 \(m^{2/3}\) 的较弱结论。以下进一步利用商在零点两侧的抵消。

**根旁的局部积分。** 以下 \(p(\cos\theta)\) 简记为 \(p\)。取原根 \(\theta_i\) 为中心，记 \(s_i=\sin\theta_i\)，令
\[
 I_i=\{|\theta-\theta_i|\le a_0'/m\},\qquad
 I_{ij}=\{|\theta-\theta_i|\le a_0'/(jm)\}\quad(j\ge1),
\]
其中 \(a_0'>0\) 是充分小的绝对常数。由 §3 的根距及两端截点估计，可使 \(I_i\) 互不交、远离极点至少 \(c/m\)，且在其上
\[
      s\asymp s_i,\qquad |g_m|\asymp m|\theta-\theta_i|.
\]
事实上每个低值区间的根到两端的距离都至少 \(c/m\)，由阈值 \(c_1\) 固定及 \(|g_m'|\lesssim m\) 即得。在这些 \(I_i\) 外有 \(|p|\lesssim1\)。为验证这一点，置
\[
      \Phi(a)=R_J(a)+2aR_J'(a)-1,\qquad
      \Psi(a)=\int_0^a\Phi(v)\,\frac{dv}{v}.
\]
由 (23) 的求导式，
\[
 p=p_0+\frac{L'}m(R_J(A)-1)-\frac{2t^2}m A R_J'(A)
                  +\frac{Lw'}{mw}\Phi(A).
\]
前三项一致有界。末项的模至多 \(C\sqrt s/|w|=Cs/|g_m|\)，因 \(|\Phi|\le C\)。在 §3 的两端短段直接用 \(|w|\gtrsim\sqrt m\)，其余 \(I_i\) 外用 \(|g_m|\gtrsim1\)，后者在低值区间由斜率下界得出。因此
\[
 |p|\lesssim\min\{J,(m|\theta-\theta_i|)^{-1}\}\quad(\theta\in I_i),
 \qquad
                 \left|\int_{I_{ij}}p\,d\theta\right|\lesssim1/m .  \tag{26}
\]
第二式是有符号界。确实 \(\Phi(0)=0\)，且
\[
 \frac{Lw'}{mw}\Phi(A)=
       -\frac{ts}{2m}\,\partial_\theta\Psi(A)+\frac{t^2}{m}\Phi(A)
\]
在根处也按连续延拓成立。令 \(a_+\) 为 \(A\) 在 \(I_{ij}\) 右端点的值。由 \(A=c s g_m^2\)，两端的 \(A\) 均可比于 \(s_i/j^2\)。故 \(\Psi(A)-\Psi(a_+)\) 在两端有界，在内部除根外由
\[
 |\Psi(A)-\Psi(a_+)|\le C|\log(A/a_+)|
       \le C'\bigl(1+|\log(jm|\theta-\theta_i|/a_0')|\bigr)
\]
控制。其绝对积分至多 \(C/(jm)\)。在角导数内先减去常数 \(\Psi(a_+)\) 再分部，用 \(|ts|+|\partial_\theta(ts)|\le2\) 即得 (26)。这里不使用 \(\Psi\) 在整个区间上的一致有界性。

**分频配对。** 对任意光滑球面函数 \(h\) 证明
\[
             \|ph\|_-\lesssim \sqrt{\log(2J)}\,\mathcal H_m(h).
                                                                    \tag{27}
\]
令 \(v_j\) 支于次数至多 \(2jm\) 的球谐，暂取任意 \(j\ge1\)。我们先证
\[
       |\langle ph,v_j\rangle|
          \lesssim \sqrt{\min(j,J)}\,\mathcal H_m(h)\,\|v_j\|_2 .     \tag{28}
\]
固定方位角 \(\varphi\)，所有下列区间积分都用 \(d\theta\)。记
\[
 \begin{split}
   A_i^2&=m\int_{I_i}|h|^2+m^{-1}\int_{I_i}|\partial_\theta h|^2,\\
   B_{ij}^2&=jm\int_{I_{ij}}|v_j|^2+(jm)^{-1}
                                      \int_{I_{ij}}|\partial_\theta v_j|^2 .
 \end{split}
\]
一维缩放 Sobolev 不等式给 \(\sup_{I_i}|h|\lesssim A_i,\ \sup_{I_{ij}}|v_j|\lesssim B_{ij}\)。又由各段不交、\(s\asymp s_i\) 和球谐梯度的二范数界，
\[
 \int_0^{2\pi}\sum_i\frac{s_i}m A_i^2\,d\varphi\lesssim \mathcal H_m(h)^2,\qquad
 \int_0^{2\pi}\sum_i\frac{s_i}{jm} B_{ij}^2\,d\varphi\lesssim \|v_j\|_2^2 .
                                                                    \tag{29}
\]
第二式只用 \(\|\nabla_{S^2}v_j\|_2\lesssim jm\|v_j\|_2\)。由 (26)
\[
     \int_{I_i}|p|^2\,d\theta\lesssim J/m,\qquad
     \int_{I_i\setminus I_{ij}}|p|^2\,d\theta\lesssim j/m .
\]
因此 (29) 首式及各 \(I_i\) 外的有界性给 \(\|ph\|_2\lesssim\sqrt J\,\mathcal H_m(h)\)，若只在所有 \(I_{ij}\) 的并集之外取二范数，则可将 \(\sqrt J\) 换为 \(\sqrt j\)。

在 \(I_{ij}\) 内记 \(b=s h v_j\)，取实函数即可。由一维微积分基本定理及 Cauchy，
\[
 |b(\theta_i)|\lesssim s_i A_i B_{ij},\qquad
 |b(\theta)-b(\theta_i)|
        \lesssim s_i A_i B_{ij}\sqrt{jm|\theta-\theta_i|}.
\]
对 \(s\) 的变动用 \(s_i\gtrsim1/m\)。对常数项使用 (26) 第二式，对差值项使用第一式中的 \(1/(m|\theta-\theta_i|)\)，得到
\[
                 \left|\int_{I_{ij}}p b\,d\theta\right|
                              \lesssim \frac{s_i}m A_i B_{ij}.
\]
由 (29) 对 \(i,\varphi\) 作 Cauchy 即得内段的 \(\sqrt j\) 界，合并外段和全域的 \(\sqrt J\) 界得 (28)。

最后将任意光滑 \(v\) 分解为 \(v_1=\Pi_{<2m}v\) 及 \(v_j=\Pi_{[jm,2jm)}v\)，\(j=2,4,8,\ldots\)。于是 \(\sum_j j\|v_j\|_2^2\asymp\|v\|_+^2\)，且这些二倍指标满足 \(\sum_j\min(j,J)/j\lesssim\log(2J)\)。对 (28) 求和并用 Cauchy，再取对偶，即得 (27)。证明没有对 \(h,v\) 的方位作任何限制。

**选择次数。** 一般情形用 (22)、(25)、(27)，得到
\[
 c_m\le C\|U\|_+/J+
        C\,m^{-2}\sqrt{\log(2J)}\,\|U\|_+(1+\|U\|_+).
                                                                    \tag{30}
\]
取 \(J=\min(\lfloor K/(5m)\rfloor,\lfloor L_m\rfloor)\)，这里用 (20) 的第一种 \(L_m\)。若 \(J<2\)，(21) 与 \(\|U\|_+\ge1\) 已足够。否则 \(J\asymp\min(K/m,L_m)\)，\(J\le m\)，且 \(J^2\sqrt{\log(2J)}\le m^2\)。若 \(\|U\|_+<c'J\)，(30) 右端至多 \(C(c'+(c')^2)\)，与 \(c_m\to1/2\) 矛盾，只需 \(c'\) 取充分小的绝对数。故 (21) 给出 (20)。

若 \(U\) 绕 \(d\) 轴对称，则可直接在 (25) 前消掉整个 \(m\) 阶误差。此时
\[
 Q/q_m=(1+\varepsilon)w+\eta_{>m},\qquad
 |\varepsilon|\lesssim m^{-2}\|U\|_+,\qquad
 \|\eta_{>m}\|_2\lesssim m^{-2}+m^{-4}\|U\|_+ ,
\]
其中 \(\varepsilon=-HD_m^0 U_m/q_m\)，末式用 (22)。使用 \(L_m=m\) 选取同样的 \(J\)。仍只需考虑 \(J\ge2,\ \|U\|_+<c'J\)，此时充分大 \(m\) 给 \(|1+\varepsilon|\ge1/2\)。将第一组矩等式先除以 \(q_m(1+\varepsilon)\)，再用 (23) 和 \(\|p\|_\infty\lesssim J\) 得
\[
 c_m\le C\|U\|_+/J+
                   C J\|U\|_2\big(m^{-2}+m^{-4}\|U\|_+\big).
\]
由 \(J\le m\) 同样矛盾。这里不需要 (27)，也未使用内球虚荷的任何对称性。
