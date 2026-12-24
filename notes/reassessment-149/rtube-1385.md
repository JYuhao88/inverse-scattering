# 第 1385 轮　长环管的远幅多项式界和两列系数分离

[局部峰](peak-1385.md) · [长环管](tube-1385.md) · [轴向球界](axis-1074.md)

## 一　真束体源的两列传递

沿用 [长环管](tube-1385.md) 的全部假设和坐标。以下用未归一体源 \(g=Ef\)，有
\[
  \operatorname{supp}g\subset\{2a\le r\le3a\},\qquad
  \int |g(\rho',z')|\,d\rho'dz'\le e^{Ca^7}.
\]
令 \(H=\|A\|_{L^2(S^2)}/\sqrt R,\ N=\lceil K a^7\rceil\)，K 为足够大的绝对常数。将证
\[
 H\le C\sqrt N\quad(R\ge C_0N),\qquad
 H\le C N^{7/8}\quad(R\ge20a).                                      \tag{1}
\]
若只用本轮的体源界和光学式，第二项可取 \(CN\)。加强至 \(C N^{7/8}\) 会用到 [1074](axis-1074.md)。

写 \(\tau=\omega_3,\ p^2=1-\tau^2,\ x'=\rho'-R\)。令 \(Y_0,Y_1\) 满足
\[
 Y''+(R+x)^{-1}Y'+(1-\tau^2)Y=0,\qquad
 (Y_j,Y_j')(0)=(1,0),(0,1)\ \text{依次对应 }j=0,1 .
\]
以 \(J_0'=-J_1\) 及初值唯一性得到
\[
 J_0(p(R+x))=J_0(pR)Y_0(x,\tau)-pJ_1(pR)Y_1(x,\tau).
\]
定义两个整函数
\[
 M_j(\tau)=\int (\rho'/R) g(\rho',z')e^{-i\tau z'}Y_j(x',\tau)\,d\rho'dz'.
\]
因而
\[
       2A(\omega)/R=J_0(pR)M_0(\tau)-pJ_1(pR)M_1(\tau).              \tag{2}
\]
对 \(|\tau|\le T,\ T\ge1\)，用状态量 \((Y,Y'/(1+T))\) 的积分方程得
\[
  \max_j\sup_{|\tau|\le T}|M_j(\tau)|\le e^{Ca^7+Ca(1+T)}.            \tag{3}
\]
逐次积分局部一致收敛亦证整性。记 \(P_j\) 为 \(M_j\) 在零点的 N 次 Taylor 多项式。由 \(T=4\) 的 Cauchy 界增大 K 后有
\[
       \|P_j-M_j\|_{L^\infty([-1,1])}\le e^{-N}.
\]
将证在 \(R\ge C_1 N^2\) 时有
\[
        \|P_0\|_{L^\infty([-1,1])}\le CN,\qquad
        \|P_1\|_{L^\infty([-1,1])}\le CN^2.                          \tag{4}
\]

## 二　整圈分离

令 \(\theta\in[0,\pi],\ p=\sin\theta,\ \tau=\cos\theta\)，置
\[
 u=P_0(\cos\theta),\qquad v=\sin\theta\,P_1(\cos\theta),\qquad
 L_R(u,v)=\sqrt{Rp}\,(J_0(Rp)u-J_1(Rp)v).
\]
本节范数均对 \(d\theta\) 取。由 (2)、\(\sup_{t\ge0}\sqrt t\,|J_j(t)|\le C\) 及球面面积元得
\[
           \|L_R(u,v)\|_2\le \sqrt{2/\pi}\,H+C e^{-N}.               \tag{5}
\]
u 是余弦多项式，v 是正弦多项式，度数均不超过 \(N+1\)。令 \(D=\|u\|_2^2+\|v\|_2^2\)。由正交性及系数 Cauchy–Schwarz，对 \(h=u,v\) 有
\[
 \|h\|_\infty\le C\sqrt N\|h\|_2,\quad
 \|h'\|_2\le CN\|h\|_2,\quad
 \|h'\|_\infty\le CN^{3/2}\|h\|_2.                                  \tag{6}
\]

在 \(Rp\ge B\) 由 [实轴 Bessel 渐近](https://dlmf.nist.gov/10.17)，
\[
 L_R(u,v)=\sqrt{2/\pi}\,(\cos\gamma\,u-\sin\gamma\,v)
                  +O(B^{-1})(|u|+|v|),\qquad
 \gamma=R\sin\theta-\pi/4 .
\]
在 \(Rp<B\) 由 (6) 知上述主项的平方积分至多 \(CBND/R\)。整圈主项的平方积分为
\[
                        D/\pi + O(ND/\sqrt R).                       \tag{7}
\]
确实对 \(b=|u|^2,|v|^2,\Re(u\bar v)\) 有 \(\|b\|_\infty+\|b'\|_1\le CND\)。相位 \(2R\sin\theta\) 的指数在任意区间的积分至多 \(C/\sqrt R\)，因 \(|\theta-\pi/2|\le R^{-1/2}\) 段直接取长，其余两段用相位导数单调分部。再对 b 分部即得 (7)。先固定大 B，再取 \(R\ge C_1 N^2\)，有
\[
                   \|L_R(u,v)\|_2^2\ge cD.                          \tag{8}
\]
绝对误差的处理已覆盖两个轴端及赤道驻点。

光学式与 (2) 在 \(\tau=1\) 给
\[
 H^2=2\pi\Im M_0(1)\le C(\sqrt N\sqrt D+ e^{-N})
                      \le C\sqrt N(H+1).
\]
得 \(H\le C\sqrt N,\ D\le CN\)。(6) 直接给 \(\sup|u|\le CN\)，并由 v 在两端为零给
\[
             \sup_{0<\theta<\pi}|v|/\sin\theta
                \le (\pi/2)\|v'\|_\infty\le C N^2 ,
\]
证成 (4)。

## 三　仅估远幅可降低分离门槛

对 \(R\ge C_0N\) 改用
\[
       \tilde u=(\cos\theta)^{2N}u,\quad
       \tilde v=(\cos\theta)^{2N}v,\quad
       \tilde D=\|\tilde u\|_2^2+\|\tilde v\|_2^2 .
\]
(5)(6) 仍成立，因权重模不超过一，次数不超过 \(3N+1\)。在固定小段 \(|\cos\theta|\le\delta\)，两加权函数的平方积分至多 \(C e^{-N}\tilde D\)，而且可取前因子任意小。事实上在 \(\tau\in[1/2,3/4]\) 上，\(P_j\) 的 \(L^2(d\tau)\) 范数至多 \(C4^N\sqrt{\tilde D}\)。故在整个 \([-1,1]\) 上二者上确界至多 \(C_*^N\sqrt{\tilde D}\)，可在小区间展开正交归一 Legendre 多项式，用三项递推在扩大后的固定区间逐阶至多损失绝对常数倍，再求和。取 \(\delta^{2} C_*\) 充分小即得断言。

在 \(|\cos\theta|>\delta\) 两段，指数原函数增量界改成 \(C_\delta/R\)。于是 (7) 的误差换为 \(C_\delta N\tilde D/R\) 加上可任意缩小的固定比例 \(\tilde D\)。两轴端的舍弃损失仍至多 \(CBN\tilde D/R\)。遂 \(R\ge C_0N\) 有加权版本的 (8)。由于 \(\tilde u(0)=P_0(1)\)，同样的光学论证给 \(H\le C\sqrt N\)。这里没有推出未加权的 (4)。

最后 \(20a\le R<C_0N\) 时将体源的三维远幅积分
\[
                  A(\omega)=\frac1{4\pi}\int e^{-i\omega\cdot X}g(X)\,dX
\]
按指数截到 \(L=\lceil C_2N\rceil\) 次。总质量至多 \(CR e^{Ca^7}\)，源支上 \(|X|\le R+3a\)，实 Taylor 余项至多 \((R+3a)^{L+1}/(L+1)!\)，所以取 \(C_2\) 充分大可使远幅一致误差至多一。球面次数至多 L 的多项式点值界为 \((L+1)/\sqrt{4\pi}\) 倍其 \(L^2\) 范数，由球谐正交投影对角核恒定且维数为 \((L+1)^2\) 得到。光学式即给 \(\|A\|_2\le CN\)。另以 \(2R\) 的包围球用 [1074](axis-1074.md) 得 \(\|A\|_2\le CR^4\)。于是
\[
                        H\le C\min(N/\sqrt R,R^{7/2})
                          \le C N^{7/8},
\]
证完 (1)。

## 四　上游估计的独立复算

对 [局部峰](peak-1385.md)，取 L 充分大可同时保证 \(h<\min(\tau_0,\pi/2)\) 及 \(1/m<h/2\)。Cauchy 面积核误差 \(O(h r_0^2/m)\)，沿实方向积分的初值损失 \(O(e^{-\delta\sqrt M/2})\)。角区间用局部提升，m 无整数性要求。非交错块的弧和弦计数适用于粗糙内壁。对 \(1+\epsilon\) 截断的支撑紧含于相应开域，故补零的分布不等式成立。单位圆盘内 \(|y-x|^2/4\) 平均为 \(1/8\)，节点域面积下界 \(3\pi/8\) 正确。若缩放参数 K 为零则另由最大值原理处理。

对 [长环管](tube-1385.md)，截断交换子中
\(\Delta\chi=\chi''+\chi'/r+x\chi'/(\rho r)\)，无正幂 R。实环核已包含源柱体积的 \(\rho'\)，其乘 \(\sqrt{\rho/R}\) 后恰为
\[
 \sqrt{\rho'/R}\,\frac{\sqrt{B^2-b^2}}{2\pi}
            \int_b^B\frac{e^{iu}\,du}{\sqrt{u^2-b^2}\sqrt{B^2-u^2}} .
\]
\(B-b\le2\) 时两端估计可直接积分，其余区间分部至多两段。\(r\ge4a\) 给 \(b\ge r/4\ge1\)。

\(A/E=B(p,\tau)/2\) 导致 \(\|A\|_2^2/E^2=(\pi/2)\int_{-1}^1|B|^2d\tau\)。径向 Wronskian 为 \(2i/(\pi\rho)\)，负源对应 \(i\pi/2\)，纵向反演后系数 \(i/4\)。极限吸收可用
\[
 |(1+i\epsilon)^2-\tau^2|^2=(1-\tau^2)^2+2(1+\tau^2)\epsilon^2+\epsilon^4 .
\]
实传播积分中 \(\int_{-1}^1p^{-1}d\tau=\pi\)，恰补掉柱波的 \(\rho^{-1/2}\) 所需权重。倏逝系数中 \(\sqrt{|w|/R}\,\rho'/\sqrt{|w|\rho'}=\sqrt{\rho'/R}\)。虚段代换两半边各算一次，\(\int |D(iy)|^2dy\le 2\int |B|^2d\tau/R\)。右半盘 Green 函数是
\[
           \log\left|\frac{w+t}{w-t}\right|
         - \log\left|\frac{w+b^2/t}{w-b^2/t}\right|.
\]
内法导除 \(2\pi\) 给原稿核，小段上第二项密度至多第一项的四分之一。故小段质量下界及 Jensen 根式一致有效。倏逝积分的 \(d|\tau|=t\,dt/\sqrt{1+t^2}\) 正好消除乘积中的 \(t^{-1}\)。先固定球链所需 H，再定 L，最后定 K，尾部净衰减 \(e^{-2at}\) 吸收 \(e^{Ca^4}\)，零端 \(t^{-1/2}\) 可积。四维调和提升中 r 对三维点是 1-Lipschitz，六倍球仍落在先验管带，起球在 \(\rho>R+5a\)。复算未见依赖 R 的隐常数。
