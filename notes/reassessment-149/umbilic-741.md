# 第 741 轮　只有壁面相位时，非解析壁迫使环境等相面全脐

[736 互补引理与柱面](pressure-736.md) · [739 环境商](quotient-739.md) · [740](strategy-740.md)

## 一　问题与假设

真件总场 \(U\)，在一光滑开壁片上 \(e^{-iR}\partial_\nu U\) 为实，\(R\) 是实解析环境函数。不假设此相位描述壁外任何一点。反设开片中有非空开片不含任何解析子片，下文均在该子片工作。取
\[
 A+iB=e^{-iR}U,\quad X=\nabla R,\quad D=\nabla^2R,\quad b=\Delta R,\quad
 P=\Delta+k^2-|X|^2,\quad T=2X\cdot\nabla+b.
\]
则
\[
        PA=TB,\quad PB=-TA,\quad A=B=B_\nu=0\ \text{于壁}
\]
（方程在所用一侧）。常相位开片由纯束排除。可缩小到 \(X\ne0,\ \partial_\nu A\ne0\)，因常值梯度零片及全零法导片都不可能。736 第一节取 \(F=A,C=B\) 强制 \(X\) 切壁。故 \(F:=PB=-TA\) 为零迹解，\(B\) 在壁上二阶全零。

目标是从实椭圆系统证明等相位面在**环境**中全脐。这里不是由 \(X\) 切壁直接推出。独立 AI 提出了下述辅助系统，现逐行验算。使用 [Morrey 定理 6.7.6′](https://www.math.sci.hokudai.ac.jp/~jimbo/morrey.pdf#page=144)，记边界允许阶为列权减 \(h_r\)。

## 二　增加一个导数方程

在所考点取法向 \(n\) 指向所用一侧，以局部法向坐标轴为第三个固定直角坐标轴。可同时换 \(A,B\) 号令 \(q=A_n>0\)。记 \(Q=F_n\)。取固定 \(e=n\)，额外未知 \(C=\partial_e B\)，得
\[
 PF=-[P,T]A-T^2 B,\qquad PC=\partial_e F+\partial_e(|X|^2) B .
\]
\(C=C_n=0\) 在整片成立。交换子为 \(4D:\nabla^2+4\nabla b\cdot\nabla+\) 零阶项。利用
\[
        (\nabla^2 A) X=-\tfrac12\nabla(F+bA)-D\nabla A ,
\]
可以在交换子首部把 \(D\) 换成任意
\(\widetilde D=D+X\otimes V+V\otimes X\)，用一阶以下项补偿。\(V\) 可选任意常向量。

用 \(r=A/q\) 作坐标，逆图为 \(H\)。基点变换的导数为单位阵，\(\Delta r\) 在变换中由 \(PA=TB\) 消去。对 \(H,B,F,C\) 权 \(2,2,2,3\)，内行权 \(0,0,0,-1\)，边界 \(B=F=C=C_r=0\) 对应 \(h_r=2,2,3,2\)。记冻结变分为 \(h,\beta,f,c\)。前两行主部 \(\Delta h=\Delta\beta=0\)，零迹令衰减模 \(\beta=0\)。第三行来自 \(D^2 A\) 的变分 \(-qD^2 h\)，以及此时已为零的 \(\beta\) 的二阶项。最后一行有 \(C_{rr}=Q\)，系数变化给左边 \(-2Q h_r\)，右边 \(-Qh_r\)。因而余下
\[
         \Delta f=4q\widetilde D:\nabla^2 h,\qquad
         \Delta c=\partial_r(f+Qh).
\]
这里 \(h_r\) 在导数式中指变分导数。三角主部具有正确的衰减根计数，检验互补即可。


## 三　激发方向的选择

取切频 \(\xi\ne0,\ \lambda=|\xi|,\ \zeta=-n+i\xi/\lambda\)。略去切向指数，\(h=h_0 e^{-\lambda r}\)。由 \(f(0)=0\) 得
\[
        f=-2q\widetilde D[\zeta,\zeta]\lambda r h .
\]
将最后一行与 \(e^{-\lambda r}\) 积分，双零数据令积分为零，而右边为
\[
           -\tfrac12\{q\widetilde D[\zeta,\zeta]+Q\}h_0 .
\]
若可选一份 \(\widetilde D\) 使花括号对所有单位切向非零，则所有衰减模为零，Morrey 给解析壁，矛盾。

取切基 \(u=X/|X|,\ \tau\perp u\)。可任意调整 \(\widetilde D\) 的 \(u\) 行列。若 \(D(n,\tau)\ne0\)，令 \(\widetilde D(u,n)=0\)，则虚部仅可能在 \(\pm u\) 为零，调 \(\widetilde D(u,u)\) 使实部非零即可。若 \(D(n,\tau)=0\)，反令 \(\widetilde D(u,n)\ne0\)，则虚部仅可能在 \(\pm\tau\) 为零。因此必须同时有
\[
          D(n,\tau)=0,\qquad Q=q\big(D(\tau,\tau)-D(n,n)\big).       \tag{1}
\]

## 四　从壁到环境

在 \(X^\perp\) 上若 \(D\) 有不同特征值，两条主方向均局部实解析。按 (1)，\(\tau\) 和 \(n\) 正是这两条方向，局部选择由连续性固定。因此真壁有两个独立的解析环境切向量场 \(X,\tau\)。依次沿两者的流走小时间，得解析参数满秩的壁开片，矛盾。故等相面在真壁点均全脐。其无迹第二基本形式是环境解析张量，在壁上零必在邻域恒零（736 的最低阶论证）。记
\[
       p=|X|,\quad N=X/p,\quad
       D=\alpha I+X\otimes V+V\otimes X,\qquad K=\alpha/p
\]
为邻域恒等式。这里 \(V\) 改用唯一的解析向量场，由 \(V_\perp=D(N,\cdot)_\perp/p,\ V_N=(D(N,N)-\alpha)/(2p)\) 给出。按 (1)，\(F\) 在整壁片也有零 Cauchy 数据。

**本轮所得。** 除掉不全脐的任意环境压力相位，前提仅在壁上。尚可能是不同中心的球或方向变化的平面。单靠全脐性不能假设这些面有共同对称。下一轮再用 \(F\) 的双零条件。
