# 第 1534 轮　任意空间权的出射体积分与重新穿壁的射线

[室内纯束下界](project-1534.md) · [841 径向原函数](radial-841.md) · [体积应用](cap-1534.md)

## 一　方位可变的上界

在本件 I 中取原点，写 \(r=|x|,\ \theta=x/r,\ s=\log r\)。记 \(p=e^{ikd\cdot x},\ V=p-u_I,\ g=|V|^2\)。先令 I 严格星形，记半径 \(a(\theta)\)，\(\tau=|\nabla_S\log a|\)。令 \(m(x)\ge0\) 有界下半连续，支集在不含原点的紧带内，例如一部分开室的指示函数乘非负连续权。令
\[
              P(s,\theta)=e^{2s}m(e^s\theta).
\]
在柱面 \(\mathbb R\times S^2\) 用乘积度量，定义
\[
 H(X)=\sup_{\gamma(0)=X,\ |\dot\gamma|\le1}
    \int_0^\infty e^{-t} P(\gamma(t))
                            \frac{1+\dot s(t)}2\,dt,\qquad
              \gamma(t)=(s(t),\theta(t)),                          \tag{6}
\]
其中路径局部绝对连续。所有路径都只用所给 m 和普通球面，不用真实场。则
\[
 \boxed{\displaystyle
        \int_{\mathbb R^3\setminus\bar I}m g\,dx
       \le \int_{S^2}a(\theta) H(\log a,\theta)(1+\tau^2)
                                                    \,dS_\theta .} \tag{7}
\]
用一条路径只能给 H 下界，实际排除须取上界。可用下面的微分不等式验证任何上界。域外几何可任意非凸，无须把每个径向交点标为外壁的最后出口。

## 二　最小乘子

设柱面梯度的 s 分量在前。H 是满足下式的逐点最小非负局部 Lipschitz 函数，不等式按几乎处处理解
\[
 \boxed{\displaystyle
       \left|\nabla H+(P/2,0)\right|\le H-P/2 .}                    \tag{8}
\]
事实上 \(H\le\sup P\)。沿最短路径先从 X 到 Y，随后接近最优路径，得 \(H(X)\ge e^{-\operatorname{dist}(X,Y)}H(Y)\)，互换两点知 H 全局 Lipschitz。还可由支集距离得 \(H=O(r)\) 在零端，\(H=O(1/r)\) 在无穷端。在 H 可微点先沿速度 v 的测地线走小段，后接最优上确界。小段上 \(\dot s=v_s\) 恒定。由 P 下半连续，取右差商下限即得
\[
            \nabla H\cdot v+P(1+v_s)/2\le H
                         \qquad(|v|\le1).
\]
取上确界得 (8)。

反之若 U 满足 (8)，在任意给定路径的有限时间段上不能径直忽略场的不可微集。先将路径作任意小的常数 s 平移和常数球面旋转。以平移的 Lebesgue 测度及旋转的 Haar 测度平均，在任意固定时刻点的分布对柱面体积绝对连续，故由 Fubini 几乎每次变化均使新路径几乎处处可用 (8) 和链式法则。沿它积分
\[
              (e^{-t}U(\gamma(t)))'
                        \le-e^{-t}P(\gamma(t))(1+\dot s)/2.
\]
终值非负。取趋于恒等的一列这类变动，起值连续，\(\dot s\) 不变，右侧的正收益用下半连续性和 Fatou 引理保留。再让时间趋无穷，得 \(U\ge H\)。

## 三　场的散度

沿外域射线定义复切向量
\[
 L=-\int_r^\infty e^{ik(\ell-r)}
                  \nabla_S V(\ell,\theta)\frac{d\ell}{\ell},
       \qquad J=(g-|L|^2)\theta+2\Re(\bar V L).
\]
见 [841 第三节](radial-841.md)，由 \((\partial_r+ik)L=\nabla_T V\) 和
\(\operatorname{div} L=(ik-1/r-\partial_r)V\)，直接得
\(\operatorname{div}J=-2|L|^2/r\)。令 \(F=H/r\)，则
\[
 -r^2(\operatorname{div}(FJ)+m g)
    =(H-H_s-P)g+(H+H_s)|L|^2
                    -2\nabla_SH\cdot\Re(\bar V L)\ge0 .            \tag{9}
\]
确实 (8) 恰是两个对角系数非负且乘积不小于 \(|\nabla_SH|^2\)。因此对这个**将 V 和 L 在一点任意独立变化**的充分方法，(6) 给最小非负乘子。真实场的两项不保证独立，未证明 (7) 最优。

\(F=O(r^{-2})\) 在无穷端，\(J=O(r^{-2})\)，远球通量趋零。内壁 \(\nu\cdot\theta>0,\ (\nu\cdot\theta)dS=a^2 dS_\theta\)，
\[
   \frac{J\cdot\nu}{\theta\cdot\nu}
        =1+\tau^2-|L+p\nabla_S\log a|^2 .
\]
这里用了 \(V=p\) 于整张真壁。积分 (9) 得 (7)，还可扣掉最后的壁面平方。若取计算上更容易验证的 \(U\ge0\) 满足 (8)，由第二节上界关系可直接将 (7) 中的 H 换成 U。

## 四　非星形真件

任意合法 I 仍可从内部一点计算 (6)。令 V 在 I 内补 p，\(q=\partial_{\nu_I}u_I\) 是本件实际压力。此时有
\[
 \boxed{\displaystyle
 \int_{\mathbb R^3}m g\le
  2\Re\int_{\partial I}\frac{e^{ikb}q(y)}b
      \int_0^b H(\log r,\widehat y)e^{-ikr}
                      \overline{V(r\widehat y)}\,dr\,dS_y,\qquad
                          b=|y|.}                                 \tag{10}
\]
右端的 H 不可随意换成更大的函数来作比较，因为压力有相位。若指定另一个满足 (8) 且两端具有同样衰减的 U，可以用它重做 (9) 得到独立的 (10)。

推导如下。先用光滑体源 \(\mu\) 令 \((\Delta+k^2)V=-\mu\)，源紧支且远离原点。逐射线分部给
\[
 \operatorname{div}L=(ik-1/r-\partial_r)V+
           \frac{e^{-ikr}}r\int_r^\infty e^{ikb} b\mu(b\theta)\,db .
\]
在 \(\operatorname{div}(FJ)\) 中加 \(2F\Re\) 乘 \(\bar V\) 和这个额外项的乘积。在零端 F 有界、J 局部有界，在无穷端通量趋零。全域积分后交换 \(0<r<b\) 并用 \(b^2db\,dS_\theta=dy\)，得 (10) 的体源形式。

实际补入场满足 \((\Delta+k^2)V=-q\,dS_{\partial I}\)。将源和 V 一起用同一紧支光滑近似恒等核卷积，所得 V 仍出射，在固定球内一致收敛，因为原补入场连续。交换次序后，源位置 y 的测试函数在壁的固定小管内一致收敛到连续函数。确实 H 有界且连续，近零段积分按长度统一小，正半径紧段被积函数一致收敛。源测度总变差一致有界且弱收敛，故得 (10)。这避免在未截断场上直接计算切触射线的投影密度。若 m 仅位于本件流体，左端直接就是所需体积分。右端 V 可写成同一真实 q 的单层势，其中所有穿出再穿入的位置都须保留。没有建立任意非星形 I 上纯几何的无压上界。
