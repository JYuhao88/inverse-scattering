# 第二十六轮　非脐点上不允许满秩的出口 Hessian

[第二十四轮的出口极限](round-twenty-four-exit.md) · [第二十五轮的逐尺度曲率下界](round-twenty-five-cross.md)

## 1　实际比较体的限制

固定任意有界、非空、连通 \(C^\infty\) 域 \(I\subset\mathbb R^3\)，外域 \(X=\mathbb R^3\setminus\overline I\) 连通，\(S=\partial I\)。设 \(O_j\) 为相同基本几何条件的比较体，\(I\not\subseteq O_j\)。每次各自用同一束 \(e^{ik_jd_j\cdot z}\)，其中 \(0<k_j\le K\)，\(d_j\) 为实单位向量，波数和方向收敛。总场满足声软零迹，散射场满足 Sommerfeld 出射条件，两体的完整复远场相同。记 \(u_j\) 为参考总场，\(q_j=\partial_{\nu_I}u_j\)，法向指向 \(X\)。星号指极限参考实验。

令 \(G_j\) 为两闭体之外的无界分量，
\[
 P_j=(S\cap\overline G_j)\setminus\overline{O_j},\qquad
 a_j=\sup_{x\in S\cap\overline G_j}\operatorname{dist}(x,\overline O_j).
\]
本篇假设 \(a_j\to0\)，取 \(p_j\in P_j\) 趋于 \(p\)。不限制 \(O_j\) 的弯曲能、接缝数、亏格、可达半径或两体间各个差室的形状。

[事实 d6794240e69bd69e](../../experiments/danus/signed-runs/round24-exit/d6794240e69bd69e.md) 给出 \(k_*>0,\ q_*(p)=d_Sq_*(p)=0\)，且 \(\nabla_S^2 q_*(p)\) 为复数乘实半正定矩阵。在这个基础上有两条新的限制。

* 若 \(\nabla_S^2q_*(p)\) 满秩，其两特征值的比只能属于依赖 \(I,K\) 的有限代数数表。归一化主相位后，另一相位的法向迹至少消失到六阶，即五阶及以下全部为零。
* **若 \(S\) 在 \(p\) 处非脐，则 \(\nabla_S^2q_*(p)\) 必奇异。** 这里非脐指参考壁自身的第二基本形式不正比于表面度量。即使上面的特征值比通过代数检验，也不能幸免。

仍未排除在脐点的满秩情形、秩一或更高消失阶，以及 \(a_j\) 不趋零的比较。全文讨论退出宽度趋零的障碍，不把这类序列的存在当作已知。

## 2　两相共锥与有限算术表

[Danus 事实 7ee1e76b2ec7b3ee](../../experiments/danus/signed-runs/round26-curvature/7ee1e76b2ec7b3ee.md) · [AI 核验 b73d3527b2dbdf90](../../experiments/danus/signed-runs/round26-curvature/verification.json)

假设 Hessian 满秩。用同一非零复常数乘所有参考场，取壁面正交切轴，使 \(q_*\) 在 \(p\) 的二次项为
\[
                   Q=A x^2+B y^2,\qquad A,B>0,\quad A+B=3.
\]
这里的 \(x,y\) 轴取自迹的二次项，无须是物理壁的主曲率轴。

### 2.1　从真实接缝到整条椭圆

在法向图中记外侧距离为 \(s\ge0\)，拉普拉斯算子为
\(\partial_{ss}+b(x,y,s)\partial_s+\Delta_{S_s}\)。令
\[
       F_j=e^{s b(x,y,0)/2}\Re u_j/s .
\]
法向积分和方程给出至壁光滑相除，\(F_j(\cdot,0)=\Re q_j,\ \partial_sF_j(\cdot,0)=0\)。由 \(q_*=dq_*=0\) 得 \(\Re \partial_{sss}u_*=-\Delta_S\Re q_*=-6\) 于 \(p\)。因而 \(F_*\) 的二次项是 \(Q-s^2\)。参考场至壁任意固定阶连续依赖于参数，来自[直接问题](round-seven-open.md)与边界椭圆估计。固定一个小切向盘，再取足够小的 \(s_0>0\)，则 \(F_j\) 在盘上对切变量严格凸，对 \(s\) 严格凹，盘的侧边界为正。

充分靠后的 \(p_j\) 处 \(\Re q_j<0\)。否则由开性和凸性可找到附近的正公开点，沿初始导数非负的切图线段走固定小距离，取值有一致正增量。公开片的前沿是横交接缝，那里 \(q_j=0\)，故线段不会离开 \(P_j\)。这与其末端聚点处极限迹必为零矛盾。于是盘中整个负井都在 \(P_j\)，井的椭圆状边界是公开接缝。对 \(0<s\le s_0\)，严格凹性保证该井底上方始终取负，正侧边和严格凸性给出光滑连通零卵形线。

由 Rellich 与唯一延拓，两场在 \(G_j\) 中相等。横交使正高度的零图在接缝附近有真实比较壁开片，位于 \(E_j=X\cap\partial O_j\cap\overline G_j\)。在连通正则零图上，属于 \(E_j\) 的部分相对闭，又因每点的局部流体侧属于 \(G_j\)，两张同维零图局部重合，故相对开。于是**两个实相位都在整张正高度零图上为零**。不使用隐藏外域分量中的等场。

对固定小正高度过极限，得 \(\Im u_*=0\) 于 \(F_*=0\) 的正高度部分。对其进一步放大，任一 \(Q(x,y)>0\) 处的正根 \(s=\sqrt Q\) 都是正则极限根。

### 2.2　另一相位的首项

所有单位实相位投影的法向迹在这里都有一致有限的消失阶上界 \(M(I,K)\)。事实上，包含静态极限的参数紧集上，法向迹为零的位置和参数组成紧集并由 Hopf 引理避开零频。每个单位实相位投影因无穷远入射振荡而非平凡。若迹全平坦，零值和法向递推使相应总场全平坦，压平后奇延拓及强唯一延拓给出矛盾，见[有限阶证明](round-twenty-four-exit.md)。再对点、参数和单位实相位取紧性即可。

设 \(\Im q_*\) 首项为 \(n>2\) 次非零齐次式 \(g\)，写 \(\Delta=\partial_x^2+\partial_y^2\)。相应总场首项为奇调和多项式
\[
              J=s\sum_{\ell\ge0}
         \frac{(-1)^\ell s^{2\ell}}{(2\ell+1)!}\Delta^\ell g .
\]
由共锥得到 \(J(x,y,\sqrt Q)=0\)，即
\[
 T_n(A)g=\sum_{\ell\ge0}
 \frac{(-1)^\ell Q^\ell}{(2\ell+1)!}\Delta^\ell g=0 . \tag{1}
\]
各和式有限。此算子作用在 \(n\) 次二元齐次式上，行列式记为 \(D_n(A)\)，其中 \(B=3-A\)。

### 2.3　任意高阶的行列式均不恒为零

若某个 \(n>2\) 的行列式恒为零，就能在 \(\mathbb R(A)\) 上取非零核向量。\(J/s\) 是 \(s^2\) 的多项式，故 \(s(Q-s^2)\) 整除 \(J\)。取 \(u=(x+y)/\sqrt2,\ v=(x-y)/\sqrt2,\ t=1/(A-B)\)。清分母并除去公有的 \(t\) 幂，得调和多项式族
\[
          J_t=s\left[uv+t\left(\tfrac32(u^2+v^2)-s^2\right)\right]L_t,\qquad L_0\ne0.
\]
令 \(J_t=J_0+tJ_1+\cdots\)。\(J_0=suvL_0\) 在三个坐标平面上均为零，由调和反射在三个变量上分别为奇。于是 \(n=2p+2,\ p\ge1\)，\(L_0\) 分别为偶。取 \(J_1\) 中关于 \(u,v\) 偶而关于 \(s\) 奇的部分 \(J_1^+\)，它在 \(u=0\) 与 \(v=0\) 上分别等于 \(s[\tfrac32(u^2+v^2)-s^2]L_0\)。

用阶乘系数写
\[
 J_0=\sum_{a+b+c=p} h_{abc}
 \frac{u^{2a+1}v^{2b+1}s^{2c+1}}{(2a+1)!(2b+1)!(2c+1)!},
\quad
 J_1^+=\sum_{a+b+c=p+1} k_{abc}
 \frac{u^{2a}v^{2b}s^{2c+1}}{(2a)!(2b)!(2c+1)!}.
\]
两个数组 \(w=h,k\) 均满足
\[
 w_{a+1,b,c}+w_{a,b+1,c}+w_{a,b,c+1}=0,\quad
 w_{a,0,c}=(-1)^a\sum_{i=0}^a {a\choose i} w_{0,i,c+a-i}.
\]
由平面限制，
\[
 k_{0,b,c}=3b h_{0,b-1,c}-\frac{d_c}{2b+1}h_{0,b,c-1},
 \qquad d_c=2c(2c+1)
\]
以及交换头两个指标的式子。负指标按零处理。取最小的 \(j\) 使 \(H=h_{0,j,p-j}\ne0\)，记 \(c=p-j,\ H'=h_{0,j+1,c-1}\)。用 \(v=0\) 的公式与用递推后 \(u=0\) 的公式，分别计算 \((-1)^{j+1} k_{j+1,0,c}\)，得到
\[
 -3(j+1)H-\frac{d_c(H'+(j+1)H)}{2j+3}
 =3(j+1)H-\frac{d_c H'}{2j+3}-\frac{(j+1)d_{c+1} H}{2j+1}.
\]
约去非零因子后为 \(6-d_{c+1}/(2j+1)+d_c/(2j+3)=0\)，即
\[
 [8(j+1)-(4p+7)] [8(j+1)+(4p+7)]=15 .
\]
两因子为正整数，后者在 \(p\ge1\) 时大于十五，矛盾。这证明 \(D_n\not\equiv0\)。结合 \(n\le M(I,K)\) 即得有限代数表。

### 2.4　最低代数例外与精确调和对照

在 \(x^j y^{n-j}\) 基下展开式 (1)，利用奇偶块分别取行列式，写 \(w=AB\)，得到
\[
 D_3=\frac49 w,\quad D_4=-\frac{16}5w,\quad
 D_5=\frac{64}{225}w^2(10+w),\quad
 D_6=\frac{45056}{70875}w^2(9w-20).
\]
故 \(n\ge6\)，在 \(n=6\) 时只剩 \(A:B=5:4\) 或反向。

取 \(A=5/3,\ B=4/3\)，设 \(X=x^2,\ Y=y^2,\ Z=s^2,\ W=s(Q-s^2-1)\)。定义
\[
 R_4=(35X^2-40XY-150XZ-64Y^2+312YZ-9Z^2)/16,\qquad
 R_2=(-21X+48Y-9Z)/8 .
\]
则 \(W\) 与 \(W(R_4+R_2)\) 都调和，且同时在平面 \(s=0\) 和整张 \(Q-s^2=1\) 上为零。直接验证可令 \(D=\Delta_{\mathbb R^3}+2\partial_s/s,\ E=4(Ax\partial_x+By\partial_y-s\partial_s)\)，有
\(D R_4=-35X+64Y+9Z=E R_2,\ D R_2=0,\ E R_4=-(Q-Z)D R_4\)。
这只是局部放大后的调和对照，没有给出实际 Helmholtz 散射反例。它说明必须再利用物理壁的一阶几何修正。

## 3　保留第一阶的壁形变

[Danus 事实 22ad8962e419e2f3](../../experiments/danus/signed-runs/round26-transport/22ad8962e419e2f3.md) · [AI 核验 a56e48e3a0c96039](../../experiments/danus/signed-runs/round26-transport/verification.json)

本节要求 \(p\) 非脐。直到第 4 节末尾才会区分 \(A=B\) 与 \(A\ne B\)。

### 3.1　负井放大与第二实相位归一化

令 \(c_j\) 是第 2 节负井的极小点，\(\Re q_j(c_j)=-h_j^2\)。则 \(c_j\to p,\ h=h_j\to0\)。以 \(c_j\) 为中心，使用趋近所选正交标架的切向、法向欧氏坐标，长度除以 \(h\)。记 \(X=(x,y)\)，垂直坐标仍写 \(s\)。此时参考壁为图 \(s=\psi_j(X)\)，外域在上方，紧集上 \(\psi_j/h\to T\) 光滑，其中 \(T\) 为参考壁图在 \(p\) 的齐次二次项。

实相位总场除以 \(h^3\) 后收敛到
\[
             U=s(f-s^2),\qquad f=Q-1.
\]
这是因为归一化法向迹趋于 \(f\)，极小点的一次项为零。波数缩为 \(hk_j\)，Cauchy 递推给出至三阶的收敛，高阶导数由缩放趋零。至壁收敛均在以 \(s\mapsto s+\psi_j(X)\) 压平坐标后理解。

每次另选一个**单位实线性组合**，使这个组合的法向迹在 \(c_j\) 为零。主相位在该点法向迹非零，故两投影独立。记新法向迹在未放大切图中为 \(v_j\)，把此相位的场除以
\[
             h\max_{0\le l\le M} h^l\|\operatorname{Taylor}_l v_j(0)\|.
\]
由统一有限阶界，分母至少为正常数乘 \(h^{M+1}\)。取子列得到非零奇调和多项式极限 \(V\)，其法向迹 \(g(X)=V_s(X,0)\) 为非零多项式且 \(g(0)=0\)。此处不用猜测原两相在负井尺度上的相对大小。

由真实公开卵形线，\(V\) 在 \(f=s^2\) 靠近 \(s=0\) 的正高度部分为零。\(V/s\) 是 \(s^2\) 的多项式，故
\[
                      V=UR
\]
且 \(R\) 为关于 \(s\) 偶的多项式。\(V\) 不能是 \(U\) 的常数倍，因为 \(g(0)=0,\ f(0)=-1\)。

### 3.2　无需内壁解析的奇偶递推

用帽号表示压平后的实际放大场。在极限接缝 \(f=s=0\) 上任一点附近，实际商 \(\widehat R_j=\widehat V_j/\widehat U_j\) 至壁光滑并光滑趋于 \(R\)。确实，先同除以 \(s\)，再以第一场的商作一个切坐标，其切向导数非零；前述公开壁保证第二场的商沿同一图为零，包括由连续性得到的棱边。沿该坐标作一维积分相除即可。

对任一压平场 \(\widehat W_j\)，写其奇多项式极限为 \(W=U\) 或 \(V\)。下式除左侧外所有梯度和拉普拉斯均作用于切变量，
\[
 \Delta_{\mathbb R^3}\widehat W_j=
 2\nabla\psi_j\cdot\nabla\partial_s\widehat W_j+
 (\Delta\psi_j)\partial_s\widehat W_j-
 |\nabla\psi_j|^2\partial_{ss}\widehat W_j-
 h^2k_j^2\widehat W_j.
\]
在单侧形式 Taylor 级数中，以 \(+,-\) 表示 \(s\) 的偶、奇部分。将偶部分除以 \(h\)，右侧逐系数极限为
\[
       2\nabla T\cdot\nabla W_s+(\Delta T)W_s=\Delta_{\mathbb R^3}(T W_s).
\]
因边界值为零，递推得 \(\widehat W_j^+/h\) 逐系数收敛到 \(W_1+T W_s\)，其中 \(W_1\) 是边界值 \(-T W_s(X,0)\) 的偶调和多项式延拓。奇部分收敛的误差无须是 \(O(h)\)。

将切坐标再平移到趋近所选接缝点的**实际移动接缝点**，取三变量形式级数。由
\[
 \widehat V_j^+/h-(\widehat U_j^+/h)\widehat R_j^+
       =\widehat U_j^-(\widehat R_j^-/h)
\]
可知右侧乘积逐系数收敛。第一因子在每个 \(j\) 都恰从二次项开始，极限二次项非零，因为接缝上法向导数为零而除以 \(s\) 的场有非零切向导数。故第二因子也逐系数收敛。每次扣除已知低阶项后，乘以非零二次式是有限维单射，且因二次式收敛至非零者，左逆一致有界。这一步不能直接在固定极限点作除法，否则低阶小量可能放大。

过极限得到 \(V_1+T V_s-R(U_1+T U_s)\) 形式上被 \(U\) 整除。再由 \(V_s-RU_s=UR_s\) 得 \(V_1-RU_1\) 形式上被 \(U\) 整除。接缝处 \(\nabla f\ne0\)，多项式的解析隐式代入遂给出
\[
                        V_1=RU_1\qquad(f=s^2).
\]
所延拓的只是多项式限制，没有假定真实 \(C^\infty\) 壁或实际场可跨壁解析延拓。

### 3.3　两个切向恒等式

记 \(D=(\nabla^2 T):\nabla^2\)。奇调和多项式 \(W\) 的偶修正为
\[
 W_1=-T W_s+s\left(\nabla T\cdot\nabla W+\frac{\Delta T}{2}W\right)
       -\frac{s}{2}\int_0^s t\,DW(X,t)\,dt .
\]
边界值正确。前两项的三维拉普拉斯为 \(2sDW\)，而直接分部积分给出
\(\Delta_{\mathbb R^3}(s\int_0^s tW(X,t)\,dt)=4sW\)。在 \(f=s^2\) 上对 \(V_1-RU_1\) 使用 \(V=UR\)，一阶微分部分全部抵消，得
\[
             \int_0^s t\,DV(X,t)\,dt=R(X,s)\frac{s^3}{3}Df .
\]
写 \(V=sP(X,s^2)\)，其中 \(P(X,z)=\sum_{l\ge0}(-1)^l z^l\Delta^l g/(2l+1)!\)。有 \(P(X,f)=0,\ R(X,s)=-P_z(X,f)\) 于 \(s^2=f\)。代入上式并约去 \(s^3\)，得到两个全局多项式恒等式
\[
 \sum_{l\ge0}\frac{(-1)^l f^l}{(2l+1)!}\Delta^l g=0,\tag{2}
\]
\[
 \sum_{l\ge0}\frac{(-1)^l(l+1)f^l}{(2l+3)!}D_0\Delta^l g=0,\qquad
 D_0=D-\frac{Df}{6}\Delta=M:\nabla^2. \tag{3}
\]
这里 \(M:\nabla^2 f=0\)，而非脐条件恰保证 \(M\ne0\)。

## 4　椭圆上的重数与输运排除 \(A\ne B\)

由式 (2)，可写 \(g=f^mG\)，其中 \(m\ge1\) 最大，故 \(G\) 在实椭圆 \(f=0\) 上不恒零。实椭圆上消失的多项式都被 \(f\) 整除，对 \(y\) 作带余除法并代入两个实分支即可。以下使用局部记号
\[
 v=\nabla f,\quad a=v\cdot v,\quad b=v\cdot Mv,\quad
 c=v\cdot\nabla a,\quad e=2Mv\cdot\nabla a,\quad
 L=2v\cdot\nabla G+6G,\quad L_0=2Mv\cdot\nabla G .
\]
其中 \(a,b\) 在本节表示椭圆上系数，\(a>0\)。

若 \(m=2r\)，式 (2) 在 \(f^r\) 阶只余 \(l=r\) 项，\(\Delta^r g|_{f=0}=(2r)!a^rG\)，矛盾。因此 \(m=2r+1\)。在式 (2) 提取 \(f^{r+1}\) 的系数，在式 (3) 提取 \(f^r\) 的系数，分别有
\[
 L+r(c/a)G=(4r+6)G,\tag{4}
\]
\[
 r(b/a)L+L_0+r(r-1)(bc/a^2)G+r(e/a)G=(4r+6)r(b/a)G.\tag{5}
\]
为核对系数，用
\(e^{-tf}\Delta e^{tf}=\Delta+t(2v\cdot\nabla+6)+t^2a\)。
迭代 \(N\) 次作用于 \(G\)，最高两项系数为 \(a^NG\) 和
\(Na^{N-1}L+N(N-1)a^{N-2}cG\)。将 \(\Delta\) 换成 \(\Delta+\delta D_0\)，对 \(\delta\) 求导后除以 \(N\)，给出 \(D_0\Delta^{N-1}\) 的相应项。此变换下 \(a,L,c\) 的导数恰为 \(b,L_0,e\)。重新乘 \(e^{tf}\) 并取 \(t^m\) 的系数乘 \(m!\)，即可算出对 \(f^mG\) 的作用。式 (2) 仅用 \(l=r,r+1\)，式 (3) 仅用 \(l=r-1,r\)，若 \(r=0\) 则删去负指标项。

令 \(J\) 为正向直角旋转，\(\xi=Jv,\ \tau=\xi\cdot Mv\)，上点表示沿 \(\xi\) 微分。用式 (5) 减式 (4) 的 \(rb/a\) 倍，再用 \(Mv-(b/a)v=(\tau/a)\xi\)，得
\[
                   \tau\dot G=-r\tau(\dot a/a)G-2rbG.
\]
设 \(H=\nabla^2 f\)，则
\[
 \dot\tau=(JHJv)\cdot Mv+\xi\cdot MH\xi
         =((H-6I)v)\cdot Mv+a\,\operatorname{tr}(MH)-v\cdot MHv=-6b.
\]
若 \(\tau\) 恒零，覆盖全部法向的 \(v\) 都是 \(M\) 的特征方向，迫使 \(M\) 为标量阵，再由 \(\operatorname{tr}(MH)=0\) 得零，矛盾。在 \(\tau G\ne0\) 的任一小弧上积分，得到
\[
                           G^3 a^{3r}=C\tau^r,\qquad C\ne0. \tag{6}
\]
以 \(x=\cos\theta/\sqrt A,\ y=\sin\theta/\sqrt B\) 参数化，两端均为 \(e^{i\theta}\) 的 Laurent 多项式，故式 (6) 在全椭圆成立。若 \(A\ne B\)，则 \(a=4(A\cos^2\theta+B\sin^2\theta)\) 的最高正次数恰为二。\(G\) 限制到椭圆是非零实值 Laurent 多项式，最高次数至少零，\(\tau\) 的最高次数至多二。因此 \(r>0\) 会要求 \(6r\le2r\)，不可能。

只余 \(r=0\)，即 \(G\) 在椭圆为常数 \(C_0\)。\(f\) 本身满足式 (2)、(3)，所以 \(g-C_0 f\) 仍满足二式且被 \(f^2\) 整除。上面已排除所有这样的非零多项式。故 \(g=C_0 f\)，与 \(g(0)=0,\ g\ne0,\ f(0)=-1\) 矛盾。

## 5　最高方位模与模三检验排除 \(A=B\)

[Danus 事实 45ee5602dd3068ca](../../experiments/danus/signed-runs/round26-isotropic/45ee5602dd3068ca.md) · [AI 核验 a412bc08d3a28c7e](../../experiments/danus/signed-runs/round26-isotropic/verification.json)

现在 \(Q=(3/2)(x^2+y^2)\)，因此 \(M\) 是非零实无迹对称矩阵。式 (2)、(3) 也可写成
\[
          V=0,\qquad \int_0^s t\,D_0V(X,t)\,dt=0
                      \quad(s^2=f>0).
\]
取 \(W\) 为 \(V\) 的最高次项。由于 \(f\mid g,\ g(0)=0,\ g\ne0\)，其次数 \(L=1+\deg g\ge4\)。取 \(x=r\cos\varphi,\ y=r\sin\varphi,\ a=\sqrt{3/2}\)，令 \(s=\sqrt{a^2r^2-1}\)，把二式除以 \(r^L\) 后令 \(r\to\infty\)。两次切向微分损失的幂次由 \(t\,dt\) 恢复。故 \(W\) 在 \(s=ar\) 上也满足这两个条件。

取 \(W\) 的最高非负方位频率 \(\ell\)。该项形如
\[
             e^{i\ell\varphi} r^L P(t),\qquad t=s/r ,
\]
\(P\) 为非零奇多项式，\(P(a)=0\)。令 \(\Theta=t\,d/dt\)。调和方程给出
\[
                 P''+[(L-\Theta)^2-\ell^2]P=0.
\]
因此 \(P'(0)\ne0,\ P'(a)\ne0\)，否则由常微分方程唯一性该项为零。由于 \(D_0\) 是 \((\partial_x+i\partial_y)^2\) 与 \((\partial_x-i\partial_y)^2\) 的线性组合且两个系数均非零，积分式的 \(\ell+2\) 项只能来自该最高模的升阶作用。写 \(\alpha=L-\ell\)，得到
\[
           \int_0^a t(\alpha-2-\Theta)(\alpha-\Theta)P(t)\,dt=0 .
\]
令 \(J=\int_0^a t P(t)\,dt\)。利用 \(P(0)=P(a)=0\) 分部积分，再对调和方程同样乘 \(t\) 积分，分别得
\[
 \alpha(\alpha+2)J+a^3P'(a)=0,\qquad
 ((L+2)^2-\ell^2)J+a(1+a^2)P'(a)=0 .
\]
消去 \(J\) 得 \(\alpha(1+a^2)=a^2(L+\ell+2)\)，即 \(L=4\ell+3\)。

壁面法向导数的这一模为 \(L-1\) 次齐次式，所以 \(L-1-\ell\) 为非负偶数。写 \(\ell=2h,\ j=(L-1-\ell)/2=3h+1\)，有 \(h\ge1\)。归一化 \(P'(0)=1\)，则此模在平面的法向导数为 \((x+iy)^{j+\ell}(x-iy)^j\)。利用切向拉普拉斯是这两个复坐标混合偏导的四倍，奇调和展开必须满足
\[
 0=\frac{P(a)}a=\sum_{v=0}^j
 \frac{(-1)^v6^v(j)_{\underline v}(j+\ell)_{\underline v}}{(2v+1)!}.
\]
这里下划线表示下降阶乘。对任意 \(v\)，\((2v+1)!\) 中三的指数为
\(\sum_{b\ge1}\lfloor(2v+1)/3^b\rfloor<(2v+1)/2\)，故至多为 \(v\)。所以 \(6^v/(2v+1)!\) 约分后的分母与三互素。\(v\ge2\) 时下降阶乘之积含有因子 \((j-1)(j+\ell-1)=15h^2\)。首两项之和为 \(1-j(j+\ell)=-8h-15h^2\)。将整个等式除以 \(h\)，所得有理数模三余 \(-8\equiv1\)，不可能为零。

这样在非脐点，等轴和非等轴两种满秩 Hessian 都被排除。这里的证明只调用单次真实照明的两个实投影。三项正文经过独立 Danus AI 审核，本篇的几何与偏微分方程论证未作 Lean 内核验证。

## 独立核算

[精确有理数脚本](../../experiments/check_transverse_cone.py)直接对二元单项式迭代 Laplace 和乘法，用行列式的次数上界逐项插值。对三阶至六阶各自取 5、11、13、22 个不同参数值，覆盖完整多项式恒等式。另用三变量多项式的 Laplace 算子核验两条 5 比 4 共同零迹例子。[远端运行结果](../../experiments/devcloud/20261212T185251Z-e2e5cfbc/run.log)全部通过。

[AngularTraceJets](../../InverseScattering/AngularTraceJets.lean)核验非等轴椭圆的首项消元、等轴双积分推得 \(L=4\ell+3\) 的代数步骤。[CircularConeResidue](../../InverseScattering/CircularConeResidue.lean)对每个正整数 \(h\) 证明上述**完整有限和**不为零，包含阶乘估值和尾和的模三论证。[前一模块](../../experiments/devcloud/20261212T185130Z-3278a0dd/lean-target-axioms.log)与[后一模块](../../experiments/devcloud/20261212T185436Z-86d91e8e/lean-target-axioms.log)的公理记录仅列标准三项。谐多项式归约及其物理出现条件是外部输入。
