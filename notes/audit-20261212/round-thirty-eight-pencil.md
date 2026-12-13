# 第三十八轮旁注　两张无迹二次型不能在稠密法向上给出定号压缩

**证据范围。** 这是有限维独立推导，未送 Danus，未经 Lean 内核验证。它说明仅用二阶迹在切平面上的定号性质能走多远。对真实闭壁，[八维证明](../../experiments/danus/signed-runs/round38-eight/proposal.json) 另用法导的输运方程，得到了更强的秩下界。下述尖锐性例子仅针对矩阵问题，不提供真实壁或散射反例。

## 1　有限维结论及应用边界

令 \(W\subset\operatorname{Sym}_0(3,\mathbb R)\) 为实无迹对称矩阵的线性子空间。若 \(\dim W\le2\)，则存在非空开集 \(U\subset S^2\)，对每个 \(n\in U\)，没有任何 \(C\in W\) 在 \(n^\perp\) 上正定或负定。

当 \(\dim W=2\) 时可细分两种情况。

- 若两基二次型有公共实线性因子，则每个二维平面都含一条公共零线。
- 否则可使 \(U\) 上每个非零 \(C\in W\) 的压缩都有一正一负两个特征值。

因此，若一个推导得到 \(\ell-3\) 张固定无迹矩阵，并要求其线性组合能在稠密法向的切平面上给出定号型，则必有 \(\ell\ge6\)。即使允许组合系数随 \(n\) 任意变化，这个结论也成立。单靠这项要求不能推出 \(\ell\ge7\)。

## 2　证明

维数不足二时扩大到二维子空间，故取 \(W=\operatorname{span}\{A,B\}\)。公共线性因子的核与任一二维平面的交至少一维，已给出第一种结论。设无公共实线性因子。

**公共零线至多四条。** 非零无迹阵 \(A\) 不定。若秩为二，二次型分成两个不同的实线性因子，在每个因子对应的射影直线上 \(B\) 都限制为非零二元二次型，故至多各有两个零点。若秩为三，用可逆实线性变换和整体符号把第一式化为 \(x^2+y^2=z^2\)。其全部实射影点为
\[
                [s^2-t^2:2st:s^2+t^2].
\]
代入 \(B\) 得非零二元四次式，否则 \(B(\cos\theta,\sin\theta,1)\) 恒零，比较常数项和一、二次三角项即得 \(B\) 与第一式成比例。此坐标变换只用于计数。以下回到原欧氏坐标。

**必有秩二正半定矩阵，其支撑平面上的三个压缩线性独立。** 在三维仿射空间
\[
 E=\{T=T^\top:\operatorname{tr}T=1,\quad A:T=B:T=0\}
\]
内取紧凸体 \(K=\{T\in E:T\ge0\}\)。这里 \(A:T=\operatorname{tr}(AT)\)，且 \(I,A,B\) 独立。\(I/3\) 是相对内点，秩一元素 \(vv^\top\) 对应上述公共零线，故至多四个。

设 \(T\in K\) 的像空间为 \(L\)。若存在支撑在 \(L\) 上的非零对称矩阵 \(H\) 使 \(I:H=A:H=B:H=0\)，则 \(T\pm\varepsilon H\) 对小 \(\varepsilon\) 仍在 \(K\)。把这条线段向两侧延到极限，紧性保证端点存在，端点在 \(L\) 上失去正定性，秩均下降。秩三时这种扰动总存在，秩二时它存在当且仅当 \(I,A,B\) 在 \(L\) 上的压缩相关。

若每个秩二点都能这样分解，迭代至多两次就把 \(K\) 中每一点表示成秩一点的凸组合。三维凸体由至多四点生成，只能是四面体。但 \(\det T\) 在 \(E\) 上是次数至多三的多项式，在 \(I/3\) 非零，在相对边界却恒零。它在四个不同面平面的相对开片上分别消失，故被这四个不同仿射一次式的乘积整除，矛盾。

**压缩始终不定的开集。** 取上一步得到的秩二点 \(T\)，写 \(L=n_0^\perp\)。在 \(n_0\) 近旁取 \(n^\perp\) 的连续正交标架 \(J(n)\)，解实对称二阶阵 \(X\) 所满足的三条线性方程
\[
           I:X=1,\qquad (J^\top A J):X=(J^\top B J):X=0 .
\]
在 \(n_0\) 处线性系统可逆，解为 \(J^\top T J>0\)。可逆性和解的正定性在一邻域内保持。这里每个非零线性组合的压缩仍非零，而且与正定阵 \(X\) 正交，故严格不定。反过来，若所有非零组合的压缩严格不定，则两个压缩独立，其正交补由一个定号矩阵生成。否则正交补的生成元有非零零向量 \(v\)，两压缩之张成空间就含 \(vv^\top\)，矛盾。

## 3　维数界的尖锐性

取所有对角为零的三阶实对称矩阵构成的三维空间。凡 \(n_1n_2n_3\ne0\)，矩阵
\[
                  C(n)=\operatorname{diag}(n_1^2,n_2^2,n_3^2)-nn^\top
\]
属于该空间，且在 \(n^\perp\) 上严格正定。这样的 \(n\) 构成开稠密集。这解释了为什么仅仅检验切平面上的定号组合不足以恢复闭壁的八维结论。

## 4　英文原稿

An obstruction for a fixed pencil of two trace-free real quadrics in three dimensions. For EVERY real linear subspace W of real symmetric trace-free 3 by 3 matrices with dim W≤2, there is a nonempty open set U on the real unit sphere such that for every n∈U no member of W restricts to a definite quadratic form on n⊥. Both signs of definiteness are excluded. More precisely for dim W=2, either the forms in W have a common real linear factor, in which case definiteness is impossible on every plane, or there is a nonempty open set U on which EVERY nonzero member restricts to an indefinite form with one strictly positive and one strictly negative eigenvalue. Equivalently in the latter case, on U there are positive definite two-dimensional matrices orthogonal in trace pairing to the compressed pencil, and the two basis compressions are independent. The threshold is sharp: for the three-dimensional space of real symmetric matrices with zero diagonal, some member restricts to a positive definite form on n⊥ for all unit n with all three coordinates nonzero.

It suffices to treat dimension two, since a smaller subspace can be enlarged to a two-dimensional trace-free one and exclusion passes to subspaces. Write W=span{A,B}, identifying a matrix with its homogeneous quadratic form. With a common real linear factor, every two-plane contains a nonzero vector in that factor's kernel, so no definite restriction is possible.

Assume there is no common real linear factor. First the real projective common zero set contains at most four points. Indeed A is nonzero and trace-free, hence indefinite of rank two or three. In rank two it is a product of distinct real linear forms after a real linear change. On each projective line B restricts to a nonzero binary quadratic (otherwise that line is a common factor), giving at most two zeros. In rank three after an invertible real linear change and possibly a sign the first equation is x²+y²=z². All its real projective points are [s²−t²:2st:s²+t²], as follows by parametrizing the unit circle by a double angle. Substitution into B gives a binary quartic. It is not identically zero: otherwise B(cos θ,sin θ,1)=0 for all θ, so extracting the constant and first two sine and cosine coefficients gives B proportional to x²+y²−z², impossible. A nonzero real binary quartic has at most four projective zeros. These changes of variables were only for counting points.

In the original Euclidean coordinates define the affine space E={T=Tᵗ real: tr T=1, tr(AT)=tr(BT)=0} and C={T∈E:T positive semidefinite}. Since Id,A,B are independent, E has dimension three. The compact convex set C has a relative interior point Id/3. A rank-one element is vvᵗ with v a unit common zero, so there are at most four such elements.

For T∈C with range L, any nonzero symmetric perturbation supported on L (zero on L⊥) annihilated by the three homogeneous trace constraints gives a line segment through T in C with both endpoints of smaller rank. Indeed T is positive definite on L so small motions of either sign are possible; the maximal interval is bounded by compactness and each endpoint loses positive definiteness on L. At rank three such perturbations always exist. At rank two they exist precisely when the compressions of Id,A,B to L are dependent, since the supported symmetric space has dimension three.

Suppose there were no rank-two T with independent compressions. Repeating these line splittings at ranks three and two expresses every point of C as a convex combination of rank-one points. As C has dimension three and there are at most four such points, it must be a tetrahedron with four affinely independent vertices. But the restriction of det T to E in affine coordinates is a polynomial of degree at most three, nonzero at Id/3. It vanishes on the entire relative boundary of C because positive definite points are interior. In particular it vanishes on relatively open parts of four distinct face planes. Vanishing on an open subset of a plane gives a polynomial identity there, hence divisibility by the affine linear equation of the plane, by using that equation as a coordinate. Applying this to the four planes forces degree at least four: after dividing by one factor the quotient still vanishes on the remaining open face parts off that first plane. Contradiction.

Choose a rank-two T with independent compressions. Write L=n₀⊥, and on a small sphere neighborhood choose a continuous orthonormal frame J(n) of n⊥, as a 3 by 2 matrix. The three compressed trace constraints define an invertible linear system on real symmetric two by two matrices X at n₀, prescribing tr X=1, tr(Jᵗ A J X)=tr(Jᵗ B J X)=0. The solution at n₀ is J(n₀)ᵗ T J(n₀)>0. Invertibility and positivity of the unique solution persist on an open neighborhood U. Any nonzero member of the pencil compresses there to a nonzero matrix by independence, and has zero pairing with X>0. A nonzero positive or negative semidefinite matrix would have nonzero pairing by its spectral decomposition. Thus every such compression is strictly indefinite.

Finally for any unit n with no zero coordinate the matrix diag(n₁²,n₂²,n₃²)−n nᵗ has zero diagonal and restricts on n⊥ to the strictly positive diagonal quadratic form. This proves sharpness of the dimension threshold.
