# 第 1271 轮　双接触开片的角方程和反演曲线

[977 的接触开片](offset-977.md) · [1267 的微分式](double-1267.md) · [1270 总审](strategy-1270.md)

## 一　固定双触的设置

设 [977](exchange-977.md) 取得的正则接触开片有两处活跃点，缩小后处处都是两处不同的二阶非退化接触。更一般地，只要求有一张光滑三实维开片 E，位于两个非退化接触给出的四维流形 M 中，每一点都有包含 \(T E\) 的复二维平面。真实正则零面的一阶微分给出这样的平面。标记为 \(y_j\)，法向 \(\nu_j\)，单位切向 \(n_j\)，\(T_j=\nu_j\times n_j\)，
\[
 N_j=\nu_j+i n_j,\quad Z=y_j+\alpha_j N_j,\quad
 a_j=\alpha_j^{-1}=L_j+i\mu_j,\qquad
 \lambda_j=\mathrm{II}_j(T_j,T_j)+L_j>0.
\]
本稿中的 L 表示实部，实第二基本形式取有向外距的 Hessian，视需要也表示相应自伴算子。由于两余向量复独立，\(TE\) 必含 M 的整个复切线，因而包含 [1267](double-1267.md) 的实向量场 \(X_1,X_i\) 及括号 W。由该稿式 (5)，E 以每一侧的单位切向标记 \((y_j,n_j)\) 为局部坐标。以下论证是开片上的微分运算，不能仅凭单个点的二阶接触代入。

**结论。** 在每侧，以 \(\beta\) 表示固定 y 时令 \(n'=T,\ T'=-n\) 的角变量。则 L 仅依赖 y。记
\[
             S=\mathrm{II}+L I,\qquad \lambda=S(T,T).
\]
在可逆区有光滑实切向量 b 及实函数 C 仅依赖 y，使
\[
   \boxed{\qquad \mu=b\cdot n+C\sqrt{\lambda},
            \qquad S b=\nabla^\partial L .\qquad}                    \tag{1}
\]
若 S 在开片上秩一，则仍有 (1)，取 \(C=0\)。因此可在稠密开集上使用上述两类公式。它对两处标记分别成立。证明不要求两处复参数的比非实。

## 二　两个实微分方程

省去 j，\(s=1,-1\) 分别对应第一、二标记，\(r=|\Im Z|\)，c 由 1267 (3) 定义。令 \(D_T\) 为在真壁上以 T 速度移动 y 且平行移动 n 的方向微分。在 \(X_h\) 上写 \(u=T\cdot dy,\ \omega=T\cdot dn\)，由 1267 (3)、(4) 及第三节，
\[
     s h a=\lambda u+i(\omega+\mu u),\qquad
             da=-(c/r)ha-i\tau u a,\quad \tau=\mathrm{II}(T,n).
\]
这里 \(dy=uT\)，u 与 \(\omega\) 可独立取值。代入 \(u=0,\omega=1\) 及 \(u=1,\omega=0\)，分别得
\[
   \partial_\beta L=0,\quad \mu_\beta=-s c/r,\qquad
   D_T L=\lambda\mu_\beta+\tau\mu,\quad
   D_T\mu=\mu\mu_\beta-L\tau .                                      \tag{2}
\]
由 \(\lambda_\beta=-2\tau\) 得
\[
       \partial_\beta(\mu/\sqrt\lambda)
                      =(\nabla^\partial L\cdot T)/\lambda^{3/2}.
\]
S 可逆时 \(b\cdot n\) 为一个特解，因为
\(\lambda b\cdot T+\tau b\cdot n=(Sb)\cdot T\)。取差即得 (1)。

S 秩一时在小开集上取正交主标架使 \(S=\operatorname{diag}(l,0)\)，\(l>0\)。翻转两基向量，可令
\(T=(\cos t,\sin t),\ n=(\sin t,-\cos t),\ \cos t>0,\ \partial_\beta=\partial_t\)。
令 \(L_1,L_2\) 暂为该标架中 L 的方向导数。第一条角方程直接积分给
\[
             \mu=\cos t\left(A+\frac{L_1}{l}\tan t
                                  +\frac{L_2}{2l}\tan^2t\right).     \tag{3}
\]
第二条 \(D_T\mu=\mu\mu_\beta-L\tau\) 成为关于角度的有理三角恒等式，因平行移动带来的角速度是连接形式作用于 T。故可将恒等式本身推至 \(\cos t\) 接近零处，无需实际开片含这些方向。若 \(L_2\ne0\)，右侧有三阶极点，左侧最多二阶，矛盾。于是 \(L_2=0\)，(3) 为线性角式且满足 (1)。

## 三　线性角式使原实零片全脐

设 E 还来自同一不可约复零面，且该面的实起点是法导非零的正则芽。在 E 的一个开片上若有复向量场 w 只依 y，满足
\[
                           a=w(y)\cdot N,                             \tag{4}
\]
则原实零片局部是球面或平面。特别这包括 (1) 的 \(C=0\) 和 S 正标量阵两种开片，后者可取 \(w=b+(L+i C\sqrt\lambda)\nu\)。证明允许复系数。

在 E 上 \(w\cdot(Z-y)=1\)。固定 y 的角导数给 \(w\cdot\partial_\beta Z=0\)。又 \(D_T Z\) 是 \(\partial_\beta Z\) 的复倍数，因为两方向在接触复切线上。用 \(D_T\) 微分得
\[
       [d_T w-(w\cdot T)w]\cdot(\nu+i n)=0 .
\]
这对角度开区间成立，故对整圆成立。把 \((T,n)\) 同时反向，分出法向和 n 分量，得到
\[
                 d_v w=(w\cdot v)w+\delta v
                       \quad(v\in T_y\partial D).                    \tag{5}
\]
事实上去掉第一项后是一个线性映射，送每个切向量到其复直线，因而是同一标量。于是 \(w\cdot dy\) 是闭形式，局部取 \(\rho\ne0\) 满足 \(d\rho=-\rho w\cdot dy\)，则 \(d(\rho w)=\rho\delta\,dy\)。再作外微分，壁浸入秩二给 \(\rho\delta=c_0\) 常数。所以
\[
 \rho w=c_0 y+w_0,\qquad
     \rho=P(y),\qquad P(z)=p_0-w_0\cdot z-c_0 z\cdot z/2 .
\]
由 \((Z-y)^2=0\) 和 (4)，\(P(Z)=0\)，且 P 不恒零。

说明开片向原不可约分量的回传。此处使用 [965 §六](rays-965.md)、[977](offset-977.md) 的正则可达双触开片，且两张接触图在该开片重合。相应无碰侧在光滑至边的复面内是一侧开集，非退化和横截可用来取光滑边图。也可从 1267 (1) 直接看出两条实约束限制到复面后正比例。由 [1269 §一](ruling-1269.md) 的边界唯一性，任何在 E 恒零的全纯多项式都在这个内图为零，继而在原分量为零。实正则开片代入 P 的非平凡实或虚部即在平面或球面上，证毕。

## 四　对侧接点的反演轨迹

若实起点非脐，则双触开片可再缩小，使 S 可逆、不是标量且 \(C\ne0\)，两侧均如此。令 \(\Delta=y_{3-j}-y_j\)。有
\[
 \frac{2\Delta}{|\Delta|^2}
        = L\nu+\mu n+\mu_\beta T
        = L\nu+b+C\,\frac{\operatorname{adj}(S)n}{\sqrt{\lambda}} .   \tag{6}
\]
前两坐标由 \((Z-y_{3-j})^2=0\)，T 坐标由 1267 (3) 中 \(T_1+T_2=-c(e_1-e_2)\) 与 (2)，这里 \(e_i=(\Re Z-y_i)/r\)。最后一步用
\(\operatorname{adj}(S)n=\lambda n-\tau T\)。因此固定 y 时反演曲线落在一个非退化实平面二次曲线上，角导数不为零。确实 \(\operatorname{adj}(S)\) 可逆，\(n/\sqrt\lambda\) 的角导数有非零 T 分量。两处接点互换的角运动都非平凡，\(\Im(a_1\bar a_2)\ne0\)，否则 \(s_j h a_j=i\) 时两端的 \(dy\) 都为零。由此对齐型双触亦已排除。

**范围。** 本稿只在一整个双触开片上得出这些方程。允许仅有单触开片的同测假设，实起点全脐时也要保留第三节的例外。尚未排除非退化反演二次曲线。
