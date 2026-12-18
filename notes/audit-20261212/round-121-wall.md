# 第 121 轮　单室的混合能量正性与可见相角区间

[第 120 轮 §§3–4](round-120.md) · [两壁相能量 (1)–(6)](../two-wall-phase-energy.md)

## 1　数据与结论范围

取 \(k=1\)，\(\bar I\subset O\) 为严格嵌套的原题两体。假定单束复远幅完全相同。令
\[
 \Omega=O\setminus\bar I,\quad F=U_I=u+iv,\quad
 A=|F|,\quad N=F/A=e^{i\theta},\quad
 j=u\nabla v-v\nabla u,\quad E=|j|^2/A^2 .
\]
在共同零点把 \(E\) 及下文每个 \(A h(N)\) 置零。\(F\) 在两壁为零，外壁法导是实际 \(q_O=\partial_{\nu_O}U_O\)。实部、虚部在任何开球实线性无关，否则延到无穷远与单束入射和出射条件矛盾。下文允许非零集仅一个连通分支，无对称要求。

称 \(D\) 可见，指已能从外壁的 \(0,q_O\) 唯一读出 \(F|_D\)，且假设的每个匹配都有 \(D\subset\Omega\)。例如事先给 \(\bar I\subseteq\bar K\Subset O\)，\(K\) 有连通外域时，可取 \(D=O\setminus\bar K\)。匹配必给出从外侧到该层的单值延拓。另一办法是在有非零法导的壁片取得内侧场芽后，沿场值始终非零的内侧路径延拓。任何匹配都不可能让路径第一次碰到 \(\partial I\)，因为在那里 \(F=0\)。内侧场芽的存在由匹配保证，唯一性来自过外壁的 Cauchy 唯一性。没有假定任意光滑壁都能向内延拓，也没有稳定重建结论。

记 \(r(s)=\#\{i:\lambda_i(O)<s\}\)，含重数。若 \(H^1_0(\Omega)\) 中某实线性空间在
\[
                  Q_s(w)=\int (|\nabla w|^2-s w^2)
\]
下非正，其维数至多 \(r(s)\)。否则补零后有非零向量正交于全部严格低模，必为 \(O\) 上本征值 \(s\) 的本征函数，却在 \(I\) 消失。下文写 \(Q=Q_1\)，配对用同一记号。

本稿给两种可检验的第四方向障碍。其一是 §§2–4 的有限矩阵，对于所有试验只有一个共同未知量。其二是 §5 的相角区间，连这个未知量也不需要。在 \(\lambda_3(O)<1\le\lambda_4(O)\) 时前者给严格正定条件，后者能凭一段长度 \(2\pi\) 的可见提升相角区间排除匹配。没有证明一般匹配必违反它们。

## 2　角列、可见局部列与同一个标量

令 \(\langle\cdot\rangle\) 为圆周归一平均。旧相能量恒等式给
\[
 \begin{split}
 M&=\int_\Omega E>0,\qquad N_*(E\,dx)= M\,d\theta/(2\pi),\\
 p_h&=A h(N)\in H^1_0(\Omega),\qquad
 Q(p_h,p_l)=M\langle h'l'-hl\rangle .                              \tag{1}
 \end{split}
\]
正性来自两相局部独立性。式 (1) 对实 \(H^1(S^1)\) 函数仍成立，由光滑逼近时一致收敛控制质量，再用能量差控制梯度即可。因此全体单值纯角列的非正指数恰为三，再加一个绝对值不能提高它。可从可见量得到任意多个下界
\[
               M\ \ge\ M_*=\frac{\int_D E H(N)}{\langle H\rangle}
                     \quad(H\ge0,\quad 0<\langle H\rangle<\infty).    \tag{2}
\]

取有限列角函数
\[
 h_0=1,\qquad h_{1,c}=\cos\theta,\quad h_{1,s}=\sin\theta,\qquad
 h_{n,c}=\sqrt2\cos n\theta,\quad h_{n,s}=\sqrt2\sin n\theta
       \quad(2\le n\le N_0),
\]
记其场列为 \(p_i\)，频率为 \(n_i\)。另取独立的实 \(g_j\in C^\infty_c(D\cap\{A>0\})\)，合并为列族 \(W=(p_i,g_j)\)。整族独立，因局部列支集外仍有非空开球，球上相角非常值，三角多项式在区间消失只能恒零。定义
\[
 \begin{split}
 J&=\operatorname{diag}(-1,0,0,3,3,8,8,\ldots),\qquad
 G_{jl}=Q(g_j,g_l),\qquad B_D=\left(\int_D W_iW_l\right)_{il},\\
 C_{ij}&=Q(p_i,g_j)=(n_i^2-1)\int_D g_j(E/A)h_i(N).
 \end{split}
\]
最后一式由非零区内
\((\Delta+1)(A h(N))=(E/A)(h''+h)(N)\)
分部积分得到，尤其 \(u,v\) 两行恒零。也可取可见的 \(H^1_0(D)\) 列，直接用梯度配对求 \(C\)，另查整族独立性即可。

对一切 \(\delta\ge0\) 必有
\[
 \boxed{\qquad
 n_{\le0}\!\left(
      \begin{pmatrix} M J&C\\ C^\top&G\end{pmatrix}-\delta B_D
              \right)\ \le\ r(1+\delta) .\qquad}                     \tag{3}
\]
事实上真实的 \(Q_{1+\delta}\) 矩阵还要减去 \(\delta\) 倍不可见部分的质量 Gram 矩阵。由 §1 立即得到 (3)。各个 \(D,N_0,\delta,g_j,H\) 必须共用同一个 \(M\)，所以取多组试验所得的允许区间可直接求交。这里所有试验使用同一对固定实相。

## 3　消元后的严格正性

记 \(c_i=(C_{ij})_j^\top\)。令 \(\delta=0\)，把 (3) 中两个零行列先提出，再对剩余角列作 Schur 消元。得到
\[
 \begin{split}
 S_{N_0}(M)&=M G+c_0c_0^\top-
       \sum_{n=2}^{N_0}\sum_{\sigma=c,s}
                  \frac{c_{n,\sigma}c_{n,\sigma}^\top}{n^2-1},\\
                    3+n_{\le0}(S_{N_0}(M))&\le r(1).                \tag{4}
 \end{split}
\]
特别 \(r(1)=3\) 时，**每个有限矩阵都要严格正定**。例如取一个 \(g\)，若 \(Q(g)<0\)，便有
\[
 M_* \le M <
 \frac{\displaystyle\left(\int_D g E/A\right)^2-
   \sum_{n=2}^{N_0}\sum_{\sigma=c,s}(n^2-1)
      \left(\int_D g(E/A)h_{n,\sigma}(N)\right)^2}{-Q(g)} .          \tag{5}
\]
若 \(Q(g)=0\)，分子也必须严格为正。更一般地，若有 \(r(1)-2\) 个独立局部列满足 \(G\preceq0,\ S_{N_0}(M_*)\preceq0\)，则由 (4) 排除。高角频的负项来自实际可见的交叉配对。它们逐项降低右侧容许量。

**全频极限。** 对光滑紧支的单列 \(g\) 如上，写
\[
 N_*\!\left(g(E/A)\,dx\right)=R_g\,d\theta/(2\pi).
\]
密度有界，由 (1) 和 \(g/A\) 有界即知。且 \(R_g\in H^1(S^1)\)，因为
\[
 \langle \phi' R_g\rangle=-\int_\Omega \phi(N)j\cdot\nabla(g/A),
 \qquad
 |\langle \phi'R_g\rangle|\le
 \sqrt{M\langle\phi^2\rangle}\,
             \left(\int_\Omega A^2|\nabla(g/A)|^2\right)^{1/2}.
\]
这里将 \(g/A\) 在支集外补零，用了 \(\operatorname{div}j=0\)。于是
\(w=g-p_{R_g/M}\) 与全部角列关于 \(Q\) 正交，且
\[
                   M Q(w)= M Q(g)-\langle |R_g'|^2-|R_g|^2\rangle .
\]
当 \(r(1)=3\) 时，右侧非负。如果 \(g\) 不是全域纯角列，右侧严格为正，否则 \(A,u,v,w\) 就给出四个独立非正方向。一个可见的充分条件是某处
\(\nabla(g/A)\times\nabla\theta\ne0\)，因为在这里能把 \(\theta\) 用作局部坐标。不能仅由有限阶严格不等式在极限中保留严格号。

## 4　利用外体第四谱隙，允许局部列本身有正能量

设 \(\lambda_3(O)<1<\lambda_4(O)\)，取
\(0<\delta\le\lambda_4(O)-1\)，可用右端点。把 \(z^\perp\) 记为 \(z|_D\) 在 \(L^2(D)\) 中扣去到 \(\operatorname{span}(u,v)\) 的正交投影。先消去 (3) 中 \(u,v\) 的严格负块，其余元素恰为
\[
                 Q(z_i,z_l)-\delta (z_i^\perp,z_l^\perp)_D .
\]
这是因为 \(u,v\) 两列的 \(Q\) 配对全零。另取 \(A,g\)，记
\(a=\|A^\perp\|_D^2,\ b=(A^\perp,g^\perp)_D,\ c=\|g^\perp\|_D^2\)。
第三个负主元是 \(-M-\delta a\)，故必须
\[
             Q(g)-\delta c+\frac{(c_0(g)-\delta b)^2}{M+\delta a}>0,
 \qquad c_0(g)=Q(A,g).
\]
只需 \(\delta c>Q(g)\)，即有
\[
                 M<U_g=\frac{(c_0(g)-\delta b)^2}{\delta c-Q(g)}
                              -\delta a .                            \tag{6}
\]
这包括 \(Q(g)\ge0\) 的情形。

反向取 \(z=\sqrt2 A\cos(2\theta-\beta)\) 替换 \(g\)。有 \(Q(z)=3M,\ Q(A,z)=0\)，故
\[
 0<3M-\delta\|z^\perp\|_D^2+
       \frac{\delta^2(A^\perp,z^\perp)_D^2}{M+\delta a}
 \le 3M-\delta\operatorname{dist}_{L^2(D)}^2
                     (z,\operatorname{span}(A,u,v)).
\]
因此对每个 \(\beta\)，若
\[
 U_g\ \le\ \max\!\left\{M_*,
   \frac{\delta}{3}\operatorname{dist}_{L^2(D)}^2
                     (z,\operatorname{span}(A,u,v))\right\}          \tag{7}
\]
则排除匹配。式 (7) 完全消掉了 \(M\)。当 \(D\) 过薄时可能没有任何合格的 \(g\)。第四谱在一时仍有 §3，不能用此处正的 \(\delta\)。

## 5　可见部分的长相角区间能直接增加秩

下面给不涉及 \(M\) 的另一检验。设 \(V\subset D\cap\{A>0\}\) 是开集，场在其上有连续实相角 \(\vartheta\)。取有限开区间 \(J=(a,b)\)，要求

* 某点 \(\vartheta\in J\)，且 \(\nabla\vartheta\ne0\)。
* 对每个 \(J'\Subset J\) 和 \(\epsilon>0\)，
  \(\{x\in V:A(x)\ge\epsilon,\ \vartheta(x)\in\bar J'\}\) 紧含于 \(V\)。
* \(\Omega\setminus V\) 包含非空开球。

第二条允许任意相角碰到真零壁，要求非零侧边不泄漏 \(J\) 的内部相角。第三条在可见层内侧留有未知开区时自动成立。则
\[
                 \boxed{\quad r(1)\ \ge\
                        2+\left\lfloor(b-a)/\pi\right\rfloor .\quad}   \tag{8}
\]
特别是 \(b-a=2\pi\) 已有第四列。无需假设未知侧相角可提升。

**证明。** 取 \(\phi\in C_c^\infty(J)\)，用
\(\phi(\vartheta)\chi_\epsilon(A)\) 检验 \(\operatorname{div}j=0\)，其中截断在 \(\epsilon\) 下为零、\(2\epsilon\) 上为一，导数为 \(O(1/\epsilon)\)。边缘误差不超过
\(C_\phi\int_{V\cap\{\epsilon<A<2\epsilon\}}|\nabla F|^2\to0\)。
故 \(\vartheta_*(E\,dx|_V)\) 在 \(J\) 内导数为零，由第一条，它在那里等于某个 \(c_J\,d\vartheta,\ c_J>0\)。

对 \(h\in C_c^\infty(J)\)，在 \(V\) 取 \(Z_h=A h(\vartheta)\)，其余补零。这属于 \(H^1_0(\Omega)\)，因为乘同样的截断得紧支逼近，梯度中 \(A\chi_\epsilon'(A)\nabla A\) 所产生的平方积分误差仍由上式控制。用 \(u h^2,v h^2\) 同样补零作合法测试，照 (1) 相加扣除相角梯度，有
\[
                   Q(Z_h)=c_J\int_J(h'^2-h^2)\,dt .
\]
由一致收敛和能量控制延至 \(h\in H^1_0(J)\)。该映射单射，因为 \(c_J>0\)。取区间前 \(\lfloor(b-a)/\pi\rfloor\) 个 Dirichlet 模式，再加 \(u,v\)。前者在第三条的开球消失，后者在球上独立。两组 \(Q\) 交叉配对全零，由 §1 得 (8)。

**和正负部分列合用。** 取正整数 \(l\) 以及 \((s,s+l\pi)\subseteq J\)。令
\[
 f=A\sin(\theta-s),\qquad e=A\cos(\theta-s).
\]
把 \(V\) 中 \(\vartheta\in(s,s+l\pi)\) 的部分记为 \(P\)。若在 \(P\) 之外另有两个开球，\(f\) 在其上分别严格正、严格负，则
\[
                               r(1)\ge l+3 .                         \tag{9}
\]
事实上将这 \(l\pi\) 均分，每段取一个正半波并补零，得到 \(l\) 个各自中性、彼此正交的 \(Z_h\)。再取 \(f^+,f^-,e\)。它们彼此的 \(Q\) 配对全零，在两个额外开球上共同独立。每个半波的支撑上 \(f^+,f^-\) 几乎处处分别为 \(0\) 或 \(\pm f\)，而半波在段外的梯度几乎处处为零。所以它和这三列的交叉配对也全零。特别地，若有另一处同号片，单个隔离的 \(\pi\) 长半波已经够用。这里和直接数某个实相的符号分支相容。

**一种只查可见层的使用法。** 取 \(D=O\setminus\bar K\)，\(\bar I\subset K\Subset O\)。若 \(D\cap\{A>0\}\) 某连通分支上的 \(N\) 有到 \(\mathbb R/(2\pi m\mathbb Z)\) 的角提升，且所有在 \(\partial K\) 非零点的提升极限都落在同一闭弧内，取该弧开补集的一个开区间 \(J\)，在其原像上使用实角。紧含性由取收敛子列、排除两壁和分支内部边界即得。提升存在相当于该分支全部闭路的绕数被 \(m\) 整除。再设其中某条闭路绕数非零，提升像就绕满整个长圆，每个开弧都有非空开原像，进而有正相能量。

取 \(m\ge2\)。只要补弧长度至少 \(l\pi\)，\(1\le l\le 2m-2\)，就可用 (9)，因长圆上选取这 \(l\) 段后余下至少 \(2\pi\)，自动提供两个额外开球。例如可见分支有非零绕数且绕数全为偶数时，在 \(4\pi\) 圆上，接触 \(\partial K\) 的提升极限被一段 \(3\pi\) 闭弧盖住就给出第四列，被一段 \(2\pi\) 闭弧盖住给出第五列。无需 \(\lambda_1(K)>1\)。

**全室版本。** 若 \(\{F\ne0\}\cap\Omega\) 连通，且其所有绕数被正整数 \(m\) 整除，可直接在整个 \(2\pi m\) 圆上做截断和 (1)，没有侧边。频率 \(0,1/m,\ldots,m/m\) 给 \(2m+1\) 个非正方向，故 \(\lambda_{2m+1}(O)<1\)。特别 \(r(1)=3\) 时绕数子群必须为整个 \(\mathbb Z\)。这条需知道全室的提升，不能从一条可见闭路绕数为二推断所有闭路均有偶绕数。

## 6　仍有的缺口

上述两类试验均仅作精确匹配的必要条件。§§2–4 在可见层可求有限矩阵，不要求知道内壁形状。§5 的侧边条件和绕数条件则是额外几何信息。一般的单束并未给出合格的局部列或必有长相角区间。尤其当 \(r(1)\) 很大时，得到第四个非正方向还远不足以排除匹配。这里未用物理法导在全空间必须满足的出射约束来强制这些条件，也没有推出普通远幅间隙。
