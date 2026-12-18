# 第 356 轮　两件原障碍物给出的两个共轭与秩缺口

[有限表](table-355.md) · [时间反演](../time-reversal.md) · [完整拼接](../audit-20261212/round-thirty-eight-assembly.md) · [公壁压缩](compression-175.md)

## 1　直接对两原件作差

给任意原题两件及波数。允许任意接触、有界公共口袋。记
\[
 \gamma=k/(4\pi),\quad F_j a(\omega)=\int A_j(\omega,\theta)\,da(\theta),
 \quad B=F_1-F_2,\quad S_j=1+2i\gamma F_j ,
\]
\[
 \Theta a(\theta)=\overline{a(-\theta)},\quad
 J_j=\Theta S_j,\quad C_j=S_j\Theta .
\]
入射取有限点质量加光滑密度，\(C_j\) 作用在输出 \(L^2\) 上。由互易和幺正，\(C_j\) 是反幺正对合，\(J_j\) 是入射的反线性对合。由 \(F_jJ_j=\Theta F_j\) 得
\[
                 BJ_2=C_1B,\qquad BJ_1=C_2 B .                    \tag{1}
\]
例如 \(F_1(J_2-J_1)=2i\gamma F_1\Theta B\)。核恒等式可直接应用于点质量。

在 \(\operatorname{ran} B\) 上定义复对称双线性型
\[
   M(Ba,Bb)=\int (Ba)(-\theta)\,db(\theta).
\]
互易保证良定。令 \(u=Ba\)，则
\[
 \begin{aligned}
 M(u,C_1 u)&=\int u\,d\bar a-2i\gamma\langle u,F_2a\rangle,\\
 M(u,C_2 u)&=\int u\,d\bar a-2i\gamma\langle u,F_1a\rangle .
 \end{aligned}                                                     \tag{2}
\]
内积第一项线性。光学式由 \(S_j^*S_j=1\) 展开后在光滑核上配 \(a,\bar a\) 即得。所以两式的虚部分别为 \(\gamma\|u\|^2\) 和 \(-\gamma\|u\|^2\)。更强地
\[
 M(u,(C_1-C_2)v)=2i\gamma\langle u,v\rangle,\qquad
 (C_1-C_2)v=2i\gamma B\Theta v .                                   \tag{3}
\]
因此 \(C_1-C_2\) 在差列张成内单射。

## 2　正反两束和一般有限表

取有限方向集 \(L\)，以 \(P\) 记相应点质量复张成，\(V=BP\)，\(E_j=V\cap C_j V\)。令 \(M_L\) 为矩阵 \(B_{d_l}(-d_h)\)，其中 \(B_d=B\delta_d\)。由 (2) 在 \(E_j\) 的 \(C_j\) 实正交归一基上极化得
\[
                M|_{E_j}=R_j+(-1)^{j+1}i\gamma I,\qquad R_j=R_j^t
                        \ \text{实}.
\]
第 355 轮的行列式不等式、整组叠加的核判定分别适用任一 \(j\)。若只给 \(L=\{d,-d\}\)，判据为 \(J_2\delta_d\in P+\ker B\) 或 \(J_1\delta_d\in P+\ker B\)。用后者时第 355 轮 §3 对 \(-M\) 使用正号版。

若 \(V\) 在两种共轭下均封闭，则以下结论同时成立。

1. 已知两种共轭的系数，(3) 就从有限表恢复完整 Gram。若两种共轭对某列的系数相同，该列已严格同测。
2. \(B\Theta\) 把 \(V\) 反线性双射到自身。因此每份点入射 \(a\in P\) 都存在唯一 \(h\in\Theta V\) 使 \(a-h\in\ker B\)。\(h=0\) 当且仅当 \(a\) 本身同测。
3. 若 \(-L=L\)，置 \(n=|L|,\ r=\dim V,\ W=F_1P+F_2P,\ t=\dim W\)。则
\[
          \dim\big((P+\Theta W)\cap\ker B\big)=n+t-r.                \tag{4}
\]
事实上 \(J_jP\subset P+\Theta W\)，两者与 \(P\) 的和正是 \(P+\Theta W\)。由 (1) 其像是 \(V\)，而点质量和光滑项直和。纯光滑核维数恰为 \(t-r\)，因 \(\Theta V\subset\Theta W\)。只有一种封闭时仍得下界 \(n+\dim F_jP-r\)，这里取与该输出对合相反编号的 \(j\)。

对第 38 轮没有暴露共壁开片的几何，(4) 不得超过完整拼接实维数。取任意一侧非空差室，其单个 Dirichlet 重数也给上界。确实，匹配将两件场在 \(G\) 识别，室内取对应一件限制。若限制恒零，外域唯一延拓给总场全零，所对应整个入射是出射解，故为零。入射密度由 Fourier 单射恢复。弱零迹按第 38 轮 §2 处理。这里从未识别口袋中的两个解。

特别 \(L=\{\pm d\}\) 时每件两列都独立，故 \(2\le t\le4\)。若一列真匹配且任一共轭下封闭，重数至少三。若只有一列真匹配且两种都封闭，重数恰三会迫使 \(t=2\)，两件正反两束的散射列张成完全相同。若在某一侧还有一列不属于另一侧张成，重数至少四。

## 3　与公壁延拓的区别

公开横交时另记 \(H\) 为填充体，\(B_i=F_i-F_H\)，\(R_i\) 为第 175 轮的实投影余量复化。取 \(R=(R_1,R_2)\)。由余量等价、Rellich 和 \(G\) 上的零壁正问题，
\[
       Ra=0\quad\Longleftrightarrow\quad B_1a=B_2a=0
                  \quad\Longleftrightarrow\quad Ba=0 .
\]
公壁总场共轭给 \(R(J_Ha)=\overline{Ra}\)。若 \(R(P)\) 对复共轭封闭，对 \(V\) 得第三个对合 \(C_H' Ba=BJ_Ha\)，它保的是两项半范数 \(\|B_i a\|\)。对每个 \(i\) 用 (1) 于 \(i,H\) 即证，特别 \(B_i\) 的核各自保持。由 (2) 的相同计算，
\[
 \Im M(Ba,C_H'Ba)=\gamma(\|B_1 a\|^2-\|B_2 a\|^2).
\]
所以公壁条件一般不能直接用在原件差的正定论证中。若 \(B_1 a=0\)，则 \(J_Ha=J_1a\)，对该列恢复 (2) 的第二行。例如两束的 \(R(P)\) 封闭而 \(B_{1,d}=0,B_{1,-d}\ne0\) 时，其一侧核仅有原束，必有 \(C_H' B_d\in\mathbb C B_d\)，故 \(|B_d(-d)|\ge\gamma\|B_d\|^2\)。该单侧情形下两件后向一致就迫使完整一致。

全部结论均为纸笔必要条件。封闭并未由一列真匹配推出，原题给的那一列为零时 (3) 在该列自动成立。
