# 第 957 轮　一个真总场实投影和一个平移导数的 Frobenius 障碍

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [257 平面秩](rank-257.md) · [151 旋度式](current-151.md) · [953 复纤维](fibers-953.md) · [固定对应用](plane-957.md)

## 一　方向与几何同时受限

任一原题单件，任意指定 \(k>0,d\in S^2\)，\(U=p+V,\ p=e^{ikd\cdot x}\)，\(V\) 出射。对两个实函数及一个非零常实向量 \(e\)，写
\[
 C(f,g)=\nabla f\times\nabla g,\qquad
 \mathcal H(f,g)=C(f,g)\cdot\operatorname{curl}C(f,g),\qquad
 \mathcal H_e(f)=\mathcal H(f,\partial_e f).
\]
取任意一个 \(Z=\Re(\gamma U),\ 0\ne\gamma\in\mathbb C\)。则
\[
 \boxed{\quad\mathcal H_e(Z)=0\ \text{在某个外域开球}
   \ \Longleftrightarrow\
   e\parallel d\ \text{且真件绕某条平行 }d\text{ 的实轴旋转不变}.\quad} \tag{1}
\]
并且 \(\mathcal H(\Re U,\Im U)\) 在某个外域开球为零，当且仅当存在这样的轴。非例外时相应标量在每个外域开集的开稠密子集上非零。特别是 **\(e\) 不平行入射时，连有轴真件也绝无例外**，包括严格横向 \(e\perp d\)。

这里的几何条件比给一个已知刚体生成元消去 \(Z\) 弱。若有任意局部光滑曲面族，\(\nabla f,\nabla g\) 在开集上都切于各叶，则 \(\mathcal H(f,g)=0\)。确实 \(C\) 是定义函数梯度的倍数。反过来在 \(C\ne0\) 处该标量正是法向一形式的 Frobenius 可积条件。也可直接读成
\[
        C(f,g)\cdot[\nabla f,\nabla g]=-\mathcal H(f,g)
\]
（括号取前者沿流作用于后者减去反向）。故 (1) 非例外时两个梯度与一次括号已经在稠密开集张成三维。

## 二　挑出纯行波与球波的一个字符

取 \(d=e_z,\ y=(x_1,x_2),\ r=|x|,\ n=x/r,\ P=\bar p\)。所有微分先在实域作，点积和叉积复双线性。若左侧成立，解析性使之在远区成立。\(Z,\partial_e Z\) 各由四个载波 \(p,P,e^{ikr},e^{-ikr}\) 及在 \(1/r=0\) 收敛的慢幅构成。真壁紧，故由单层表示可逐项作任意有限阶导。卷积及取导后使用有序对 \((j,l)\) 标记相位 \(e^{ik(jr+lz)}\)。沿一般方向 \(j+ln_z\) 两两不同，去掉最早幂乘反相在 \([R,2R]\) 平均，逐阶并用收敛性，故每个字符单独恒零。再用角连续性补齐其余方向。

在 \(C=C(Z,\partial_e Z)\) 中，来自两个平面波的项全零。字符 \((1,-1)\) 为
\[
 C_{1,-1}
  =\frac{|\gamma|^2}{4}\nabla P\times\nabla W,\qquad
              W=(\partial_e+ik\,e\cdot d)V .                         \tag{2}
\]
事实上 \(\partial_e P=-ik(e\cdot d)P\)，将两项调序即得加号。这里 \(C_{1,-1}\) 指**带载波**的部分。对 \(\mathcal H(\Re U,\Im U)\) 完全相同，只要把 \(W\) 改为 \(V\)，前因子改为 \(1/(2i)\)。

在 \(C\cdot\operatorname{curl} C\) 的字符 \((2,-2)\) 中，两因子都只能取 \((1,-1)\)。因为可用的第二指标不低于 \(-1\)，在 \(-1\) 时第一指标只有 \(1,-1\)。写 \(A_0=d\times\nabla W\)，有
\[
  (\nabla P\times\nabla W)\cdot\operatorname{curl}(\nabla P\times\nabla W)
    = k^2P^2\, d\cdot(\nabla W\times\nabla W_z).
\]
确实 \(\operatorname{curl} A_0=d\Delta W-\partial_z\nabla W\)，微分标量 \(P\) 产生的项与 \(A_0\) 正交。由字符消失得
\[
                \det(D_y W,\partial_z D_y W)=0 .                    \tag{3}
\]
这一步用到真实入射只有一个实方向。对任意室模的 Helmholtz 方程本身不能作同一分离。

## 三　前向直线和消失的散射方向

记 \(A\) 为 \(V\) 远幅。真件给 \(A(d)\ne0\)，由光学定理及真壁零迹。记 \(B\) 为 \(W\) 远幅，(2) 中
\[
                 B(n)=ik\, e\cdot(n+d) A(n),                        \tag{4}
\]
双相版本 \(B=A\)。在每个固定 \(y\) 上令 \(z\to+\infty\)，球波展开给
\[
     z^2 e^{-ikz}D_y W(y,z)\longrightarrow
                 L(y)=ikB(d)y+\nabla_{S^2} B(d).                    \tag{5}
\]
球梯度在水平面中读。径向相位导贡献 \(ikB(d)y\)，下一阶慢幅求水平导后在此极限消失。若 \(L(y)\ne0\)，由 (3) 得 \(D_yW(y,z)\) 的两个分量比在足够大的 \(z\) 上固定，故与 \(L(y)\) 平行。旧式 (3) 无需在有限零点处取商，沿竖线解析即可传递。对 \(L(y)=0\)，与 \(L(y)\) 行列式为零同样成立。

**横向情形。** 若 \(e\cdot d=0\)，则 \(B(d)=0\)，但 \(L(y)=ik A(d)e\ne0\)。一个固定非零水平向量 \(v\perp e\) 于是消去 \(W\)，从远区到外域解析延拓。远幅满足 \(ik(v\cdot n)B(n)=0\)，迫 \(B=0\)，与 (4) 矛盾。

**斜向情形。** 若 \(B(d)\ne0\)，令水平复向量
\(c=-\nabla_{S^2} B(d)/(ikB(d))\)。由 (5)，
\[
       (d\times(x-c))\cdot\nabla W=0 .
\]
取远幅得 \(e^{ikc\cdot n}B(n)\) 在每个纬圈恒定。若 \(e\) 既不平行也不垂直 \(d\)，球面上 \(e\cdot(n+d)=0\) 是一条非退化圆，其高度 \(n_z\) 扫过非退化区间。由 (4)，每个这样的纬圈有零点，必须整圈为零。实解析性给 \(B=0\)，矛盾。无需证明此时的 \(c\) 为实。

**平行与双相情形。** 若 \(e\parallel d\)，(4) 的乘子只依高度，北极附近非零。双相时无需乘子。因此 \(e^{ik c\cdot n}A(n)\) 绕轴不变。由 Rellich，\(X_c=(d\times(x-c))\cdot\nabla\) 消去 \(V\)，也消去 \(p\)。真实壁上 \(\nabla U=q\nu\)，由零 Cauchy 唯一性知 \(q\ne0\) 的点稠密，故 \(X_c\) 在整壁相切。虚部为常平移，不能处处切于紧壁，故 \(c\) 实，旋转流保持实体。反向若真轴存在，\(U\) 与 \(\partial_d U\) 都轴对称，所查叉积是方位向量，在避轴处为局部角度梯度的倍数，故标量零。解析性补齐轴点。证毕。

**独立性。** 用到经典外域理论、紧壁层表示和光学定理。不需要 737、738 的乘子分类，亦不需要 953 的复纬圈无零定理。纸笔证明。
