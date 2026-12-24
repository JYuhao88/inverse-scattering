# 第 1507 轮　三实分量常强度整波的刚性，沿大奇异方向作复位移

[三实列](three-1505.md) · [一阶螺旋与柱积分](eigen-1506.md) · [常强度](intensity-1504.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**纸笔候选定理，须独立逆审。** 设 \(a:\mathbb R^3\to\mathbb R^3,\ (\Delta+k^2)a=0,\ |a|=1,\ k>0\)。则存在实正交单位向量 \(A,E\) 及实单位方向 u，使
\[
                     a(x)=A\cos(k u\cdot x)+E\sin(k u\cdot x).
\]
不要求角谱为测度。证明用[第 1506 轮第一至三节](eigen-1506.md)的柱积分与一阶极限，不依赖该稿第四节。以下缩放至 \(k=1\)。

**范围。** 若[第 1505 轮式 (3)](three-1505.md) 还有非零的衰减行 b，此时 \(|a|^2=1-|b|^2\)，不能直接对 a 用本定理。但所有向无穷平移的局部极限都已适用。特别地，原 a 的第二奇异值必在无穷远一致趋零。若 b 恒零，三实维正混合的角测度条件即可删去，余下按该稿第四节作物理时间反演。本文尚未排除 b 非零或原题纯束命中。

## 一　标架、柱积分与目标下界

记 \(s=s(p)\ge t=t(p)\) 为 \(da(p)\) 的两个奇异值。由[上轮第一节](eigen-1506.md)有 \(s^2+t^2=1\)，任一点 \(t=0\) 即得结论。以下反设处处 \(t>0\)。

在 p 取大奇异方向 u，目标标架取
\[
 A=a(p),\qquad E=D_u a(p)/s,\qquad N=A\times E .
\]
源坐标 \(p+X u+Y\) 中 \(Y\in u^\perp\simeq\mathbb R^2\)。写 \(a_0(X)=A\cos X+E\sin X\)。用到的两个输入如下。

* 对任意 \(L\ge1,\ |Y|\le\sqrt L\)，
\[
             \int_{-L}^{L}|a(p+X u+Y)-a_0(X)|^2\,dX\le C L^2t^2.    \tag{1}
\]
* 任取 \(t(p_j)\to0\)，取 \(v=(da)^tN/t,\ n=u\times v,\ Y=y v+z n\)。取子列，在各自标架的局部 \(C^\infty\) 中
\[
 \frac{a(p_j+X u+Y)-a_0(X)}{t(p_j)}
          \longrightarrow N(y\cos X+\sigma z\sin X),\qquad \sigma=\pm1.  \tag{2}
\]
这里 N 表示目标标架的第三基向量。这个收敛也可在任意固定复位移处用。确实由[上轮 (4)](eigen-1506.md) 左端在实空间有一致多项式增长，且每项 Fourier 支集都在单位球面。故在缓增分布中收敛。乘一个在球面附近恒一的固定紧支光滑截断后，复位移及任意固定阶导数评价仍收敛。

下文证明
\[
                         \inf_p (1+|p|)t(p)>0 .                     \tag{3}
\]
这是水平提升完备所需的线性逆界。关键在把 (2) 的一阶信息从固定复位移传到随 \(1/t\) 增长的位置。

## 二　复位移下的统一估计

给任一 \(R\ge1\)，置 \(\epsilon=Rt,\ X=R^2T,\ Y=RZ\)。令
\[
 B(T,Z)=\frac{e^{-iX}}{\epsilon}\,[a(p+X u+Y)-a_0(X)],\qquad
 Q=N\cdot B,\qquad
 \mathcal L_R=2i\partial_T+\Delta_Z+R^{-2}\partial_T^2 .
\]
所有复乘积均双线性，模用通常 Hermitian 范数。先在实坐标看。由 (1)，对每个 \(S\ge1,\ |Z|\le\sqrt S\)，
\[
                        \int_{-S}^S|B(T,Z)|^2dT\le C S^2.          \tag{4}
\]
因此 \(B\) 和 \(B\cdot B\) 都在缓增分布中有统一界。具体可将 \(|T|\le S,\ |Z|\le\sqrt S\) 的积分按二进 S 求和，固定充分高的多项式衰减即够。所有常数与 \(p,R,t\) 无关。

取 Fourier 逆变换相位 \(e^{i(T\tau+Z\cdot\xi)}\)。有
\[
 \mathcal L_R B=0,\qquad
 \operatorname{supp}\widehat B\ \subset\
 \{\tau\le0,\ |\xi|^2=-2\tau-\tau^2/R^2\}.
\]
这是将原单位球面平移再缩放。还有
\[
 \operatorname{supp}\widehat{\mathcal L_R(B\cdot B)}
      \ \subset\ \{\tau\le-2R^2,\ \tau\le-|\xi|^2/2\}.              \tag{5}
\]
为看清后一条，写 \(P=(A-iE)/2,\ a_0=P e^{iX}+\bar P e^{-iX}\)。由 \(a\cdot a=a_0\cdot a_0=1\) 有整函数恒等式
\[
                 P\cdot B+e^{-2iX}\bar P\cdot B
                              =-\frac{\epsilon}{2} B\cdot B .        \tag{6}
\]
左端第一项被 \(\mathcal L_R\) 消掉，第二项将 \(\widehat B\) 下移 \(2R^2\)。这只用于支集。估计 \(\mathcal L_R(B\cdot B)\) 必须用 (4) 的统一分布界，避免除以小量 \(\epsilon\)。

在中心为 \((T,Z)=(-i,0)\) 的固定小复多圆盘上，任意固定有限阶导数下均有
\[
                   B=O(1),\qquad
                   \mathcal L_R(B\cdot B)=O(e^{-cR^2}).            \tag{7}
\]
具体取 \(1/2<-\Im T<3/2,\ |\Im Z|<1\)，实部在固定有界集。以 \(\chi(\tau+|\xi|^2/8)\) 截断，\(\chi=1\) 于 \((-\infty,1/2]\)，在 \([1,\infty)\) 为零。此截断在所需两份支集上都有余量。乘上复 Fourier 相位后是 Schwartz 函数，因 \(\tau\to-\infty\) 时的指数衰减吸收 \(e^{|\xi|}\) 和任意固定多项式。对第二项另乘一个在 \(\tau\le-3R^2/2\) 为一、\(\tau\ge-R^2\) 为零的平滑截断，全部所需半范数多出 \(O(e^{-cR^2})\)。对照 (4) 可得 (7)。每一 p、R 的原 Fourier 支集紧，故这样评价确为原整函数的值。

在该多圆盘内，(6)、(7) 给 \(P\cdot B=O(\epsilon+e^{-cR^2})\)，连同任意固定有限阶导数成立。又
\(B\cdot B=4(P\cdot B)(\bar P\cdot B)+Q^2\)，故
\[
 \mathcal L_R(Q^2)=O(\epsilon+e^{-cR^2}),\qquad \mathcal L_R Q=0.
\]
在横坐标 \(Z=(Z_1,Z_2)\) 中有
\[
      |(\partial_{Z_1}Q+i\partial_{Z_2}Q)
            (\partial_{Z_1}Q-i\partial_{Z_2}Q)|\le C(\epsilon+R^{-2}).  \tag{8}
\]
这里已将 \(R^{-2}(\partial_T Q)^2\) 并入右端。

## 三　用复解析乘积估计跨尺度传播横导

说明 (8) 的定量用途。若两个全纯函数在固定复球内模均不大于一，乘积模不大于 \(\delta<1\)，则在同心小球内至少一份的模至多 \(\delta^b\)，b 为只依维数的正常数。若两者均不恒零，在半径四分之一的同心球取 \(\log|f|,\log|g|\) 的体平均，至少一个平均不超过 \((\log\delta)/2\)。对中心小球中的任一点取半径二分之一的球，覆盖前述四分之一球。因对数非正且次调和，均值不等式给所述结论。恒零时直接成立。

由 (7)、(8) 先对两因子除以统一常数，缩球后 Cauchy 求导。无论哪一项小，再施另一个横向一阶算子都得到 \(\Delta_Z Q\) 小。再缩球求导，用 \(\mathcal L_RQ=0\)，于是对 \(Rt\le1\) 有
\[
       |\partial_T\nabla_Z Q(-i,0)|\le C\big((Rt)^b+R^{-2b}\big),    \tag{9}
\]
其中可取 \(0<b<1\)。右端若不小直接用 (7)。无需跨不同球或尺度选择同一因子。

记 \(\Pi_u=I-u\otimes u\)，把横向二向量按实标架放回三维。定义
\[
 S_p(R)=\nabla_Z Q(-i,0)
       =\frac{e^{-R^2}}{t}\Pi_u\nabla (N\cdot a)(p-iR^2u).           \tag{10}
\]
固定 p、u、N 微分，因右式的尺度在指数和复位移中同时出现，
\[
            \frac{d}{d\log R} S_p(R)=-2i\,\partial_T\nabla_ZQ(-i,0).
\]
确实 \(\nabla_Z Q(T,0)=e^{-iR^2T}\Pi_u\nabla(N\cdot a)(p+R^2Tu)/t\)，前面无剩余 R 幂。由 (9) 对 \(1\le R_0\le R\le1/t\) 积分，
\[
       |S_p(R)-S_p(R_0)|\le C_b\big((Rt)^b+R_0^{-2b}\big).           \tag{11}
\]
从而在任意 \(t\to0,\ R\to\infty,\ Rt\to0\) 的序列上，
\[
                           |S_p(R)|\longrightarrow 1/\sqrt2.        \tag{12}
\]
事实上固定 \(R_0\) 先用 (2)，则右端的起始向量在横标架中趋向
\[
              \tfrac12(1+e^{-2R_0^2},\ -i\sigma(1-e^{-2R_0^2})).
\]
其模与 \(\sigma\) 无关，再令 \(R_0\to\infty\)。这一步用复球内定量乘积估计，单凭固定尺度的正规族极限不能跨越任意多个尺度。

## 四　近邻两点的长柱相容

反设 (3) 失败，取 \(p=p_j\) 使 \((1+|p|)t\to0,\ t=t(p)\)，并置
\[
                    R=\sqrt{(1+|p|)/t}.
\]
故 \(R\to\infty,\ |p|=o(R),\ \epsilon=Rt\to0\)。在从 p 到原点的线段上取第一个 \(t(q)=2t\) 的点 q，因 \(t(0)>0\)，最终存在。在子段 \(p\to q\) 上 \(t(w)\le2t\)，大奇异方向有一致间隙，连续选取 \(u_w\)，其余按第一节取 \(A_w,E_w,N_w\)，始点标架仍略下标。

先证
\[
       \sup_{w\in[p,q]} R|u_w-u|=o(1),\qquad
       \sup_{w\in[p,q]} |N_w-N|=O(\epsilon).                         \tag{13}
\]
在任意满足 \(R|u_w-u|\le1\) 的点，考察 p 坐标中的实柱
\[
              |T|<1/8,\quad |Z|<1/8,\quad x=p+R^2T u+R Z .
\]
它落在 w 标架中纵向半长 \(R^2\)、横向半径 R 的柱内，因 \(|w-p|=o(R)\)，纵轴倾斜的横向代价至多 \(R/8\)。两柱体积比有固定正下界。由 (1) 对两中心用 \(L=R^2\)，再横积分，得该小柱的归一化二范数中
\[
 \left\| A\cos X+E\sin X
              -A_w\cos X_w-E_w\sin X_w\right\|_2\le C\epsilon,
 \quad
 X_w-X=c_w+R^2(u_w\cdot u-1)T+R\,u_w\cdot Z ,                      \tag{14}
\]
其中 \(X=R^2T,\ X_w=u_w\cdot(x-w),\ c_w=u_w\cdot(p-w)\)。

这些点中必一致有 \(R|u_w-u|\to0\)。否则取子列，在 p 标架内使 \(R\Pi_u u_w\to h\ne0\)，\(c_w\) 模一圈收敛，两组目标标架亦收敛，且 \(R^2(u_w\cdot u-1)\to-|h|^2/2\)。将 (14) 的差写成
\[
       e^{iR^2T}(P-P_w e^{i(X_w-X)})+\text{共轭项}.
\]
括号在固定小柱上一致收敛，平方积分的交项因 \(2R^2T\) 快相位趋零。故极限必满足 \(P=P_w\exp(i(c-|h|^2T/2+h\cdot Z))\)，而非零常向量不能含此横向相位。矛盾。由连续性也不可能先达到 \(R|u_w-u|=1\)，这给 (13) 第一项。

再对 (14) 作 N 投影。小柱上 \(\cos X_w,\sin X_w\) 的归一化 Gram 矩阵一致趋于 \(I/2\)，因为 T 频率为 \(R^2 u_w\cdot u\)。故 \(|N\cdot A_w|+|N\cdot E_w|\le C\epsilon\)。N 与 \(N_w\) 只可能相近或近反足，沿段连续性及起点定向给 (13) 第二项。

## 五　两次评价同一份复导数

在 q 的位移点 \(x_c=q-iR^2u_q\)，改用 p 的复坐标
\[
        X=u\cdot(q-p)-iR^2 u\cdot u_q,\quad
        T=X/R^2,\quad Z=\Pi_u(q-p)/R-iR\Pi_u u_q .
\]
由 (13)，\((T,Z)=(-i,0)+o(1)\)，且
\[
                |e^{iX-R^2}|=e^{-R^2(1-u\cdot u_q)}=1+o(1).
\]
用 p 的 \(B\) 展开 \(a=a_0+\epsilon e^{iX}B\)，投影后得精确等式
\[
\begin{split}
 \frac{t(q)}{t}\,S_q(R)
   &=\frac{e^{-R^2}}t\,\Pi_{u_q}u\, (N_q\cdot a_0'(X))\\
   &\quad+ e^{iX-R^2}\Pi_{u_q}\left[
      \nabla_Z(N_q\cdot B)+R\,u\,N_q\cdot(iB+R^{-2}\partial_T B)
                                      \right]_{(T,Z)} .              \tag{15}
\end{split}
\]
其中 \(\nabla_Z\) 放回 p 的横平面。第一项的模至多
\(C t^{-1}o(R^{-1})\,O(\epsilon)=o(1)\)，因为 \(N\cdot a_0'=0\)，而 (13) 给 \(N_q-N=O(\epsilon)\)。方括号内的纵项投影后也为 \(o(1)\)，因为 \(R|\Pi_{u_q}u|=o(1)\) 及 (7)。横项由 (7) 的导数界及 (13) 变为 \(S_p(R)+o(1)\)。于是
\[
                    \frac{t(q)}t |S_q(R)|=|S_p(R)|+o(1).
\]
两点均满足 (12)，故 \(t(q)/t\to1\)，与选定的 2 矛盾。这证明 (3)。

## 六　水平提升迫使秩降

由 (3)，沿球上任一分段光滑路 \(\gamma\) 的水平提升 x，其速度满足
\[
                 |\dot x|\le C(1+|x|)|\dot\gamma| .
\]
Gronwall 排除有限程逃逸。处处秩二给出光滑水平提升方程，于是任一路均可从任意给定的起点原像提升至终点。按底球小测地盘中的径向短路作往返提升，得到全局满射纤维丛。纤维分支构成底球上的覆盖空间，因总空间连通及底球单连通，纤维连通。若纤维是圆，则紧底与紧纤维迫总空间紧，矛盾。若是直线，用源及目标定向给纤维定向，闭嵌入的纤维由弧长成为仿射直线。取局部截面，按单位分解在各纤维作弧长仿射平均得全局截面。其存在与球上面积形式拉回可缩空间成为恰当形式矛盾。故不可能处处秩二。

最后，若 t 在一点为零，令 \(F=*a^*(\mathrm{area}_{S^2})\)，\(H_{ij}=a_{ij}+(a_i\cdot a_j)a\)。由 \(|H|^2=2s^2t^2,\ |F|=st\) 得 \(|\nabla F|\le C |F|\)，故 F 恒零，H 恒零。于是 \(M_{ij}=a_i\cdot a_j\) 为恒定秩一正交投影。沿其固定核方向 a 不变，沿余下单位方向解一维方程。常模给两幅实正交单位向量，定理得证。

**后续缺口。** 本稿使用 \(a\cdot a=1\) 的精确双线性恒等式，尤其由 (6) 将 \(\mathcal L_R(B\cdot B)\) 的频谱推到 \(\tau\le-2R^2\)。有额外 b 行时，若把所有行一起估，轴向复极化之外有多于一个正交分量，(8) 不再自动分成两个标量因子。向无穷平移取得纯球值极限，只说明大半径局部接近平面波，尚无固定方向或全局衰减率。
