# 第 941 轮　任意扭曲的四分母闭棱方程及一类稳定的全频排除

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [90 圆交线](../audit-20261212/round-ninety-crossing.md) · [813](twisted-813.md) · [940](principal-940.md) · [一般伴随式](adjoint-941.md)

## 一　结论与正则条件

两件在一条全部可达的光滑闭合横棱相交，实际外楔恒开角 \(\alpha=\pi/4\) 或 \(3\pi/4\)。除该闭棱外的几何任意。下文给出一条适用于任意此类横棱的三阶必要方程，并给出常角类内一个开集，**其中每一对在全部正波数、全部实单束方向上均异测**。允许非平面闭棱、扭转率不恒零、沿棱变化的两壁截面低阶系数。没有先假设棱有半转或镜合。第 90 轮在圆上且低阶截面恒定时已有对应检验。这里要控制的是离开该模型以后，扭转、全部横阶及无界的波数。

## 二　归一化和共振

用弧长 \(s\) 和周期法框 \(e_1,e_2\)，使两公开射线的方位为 \(0,\alpha\)。记曲率分量 \(\kappa=(\kappa_x,\kappa_y)\)，\(\tau=e_1'\cdot e_2\)。\(z=x+iy\) 为原法面坐标，密度 \(b=1-\kappa\cdot(x,y)\)，\(D=\partial_s-\tau\partial_{\arg z}\)。按 [813 §二](twisted-813.md) 把任一实相 \(u\) 换成 \(v=\sqrt b\,u\)。用以下截面坐标
\[
   z=F_s(\zeta)=\zeta+c_2(s)\zeta^2+c_3(s)\zeta^3+c_4(s)\zeta^4,
                  \qquad \zeta=r e^{i\theta}.
\]
选三项使两线为 \(\theta=i+\beta_i r^4+O(r^5),\ i=0,\alpha\)。逐次只须解两个实方程，因 \(\sin(j\alpha)\ne0,\ 1\le j\le3\)，系数均光滑周期。变换后的 \(D\) 由 \(D\zeta=(-i_{\mathbb C}\tau F_s-\partial_sF_s)/F_s'\) 及其共轭确定。方程为
\[
 \Delta_\zeta v+\mathcal P v=0,\quad
 \mathcal P=|F_s'|^2\left[
 b^{-2}D^2-2b^{-3}(Db)D+
  k^2+\frac{|\kappa|^2}{4b^2}
      -\frac{D^2 b}{2b^3}+\frac{5(Db)^2}{4b^4}\right].               \tag{1}
\]
记 \(P_j^{(l)}a=[r^{l+j}]\mathcal P(r^l a(s,\theta))\)。因 \(D\zeta=O(r)\)，没有降低横次的项。\(P_0=(\partial_s-\tau\partial_\theta)^2+V_0,\ V_0=k^2+|\kappa|^2/4\)，与 \(l\) 无关。

若同测，则任一非零实投影在圈上的最小横次 \(l\) 为正四倍数。记 \(L=l+4,\ \sigma=\sin2\alpha=\pm1,\ S_j=\sin(j\theta),\ C_j=\cos(j\theta)\)。写 \(v=r^l\sum r^j v_j\)，只需四阶截断。\(v_0=A S_l,\ v_1=0\)，\(A\) 是不恒零的光滑实周期函数。令
\[
 D_j=\partial_s^2+V_0-j^2\tau^2,\qquad
 Y=2\tau A'+\tau'A,\qquad H=C_l-C_{l+2}-\sigma S_{l+2}.
\]
从 \((\partial_\theta^2+(l+2)^2)v_2=-P_0 v_0\) 及两端零得
\[
             v_2=\frac{-D_l A\,S_l+lY H}{4(l+1)} .
\]
\(v_3\) 不参加。用 \(\langle f\rangle=\int_0^\alpha S_L f\,d\theta\)。由 \(v_4(i)=-l\beta_i A\cos(li)\) 和 \(\cos(L\alpha)=-\cos(l\alpha)\)，分部得到必要方程
\[
      \boxed{\quad \langle P_0 v_2+P_2^{(l)}(A S_l)\rangle
                           -lL(\beta_0+\beta_\alpha)A=0 .\quad}       \tag{2}
\]
未用角端点以外的延拓，也没有在有界公共分支认同两个场。

## 三　去掉不受控制的高阶与频率

记 \(I=\langle C_l\rangle=L/[4(l+2)]\)。直接积三角函数给
\[
   \langle S_l\rangle=0,\qquad
   \langle H\rangle=-\frac{l+1}{l+3} I,\qquad
   \langle\partial_\theta H\rangle=0,\quad
   \langle\partial_\theta^2 H\rangle=-L^2\langle H\rangle .
\]
例如 \(\langle C_{l+2}\rangle=L/[4(l+3)]\)，
\(\langle S_{l+2}\rangle=\sigma L/[4(l+3)]\)。\(Y\) 对应的算子 \(2\tau\partial_s+\tau'\) 反自伴。故
\[
 \begin{aligned}
 \oint A\langle P_0v_2\rangle
    &=-l I\oint Y\left(\frac{D_l A}{4(l+1)}+
                          \frac{D_L A}{4(l+3)}\right),\\
 \oint Y D_j A
    &=-2\oint\tau' |A'|^2+
       \oint\left\{\tfrac12\tau'''-\tau(V_0-j^2\tau^2)'\right\}A^2 .
 \end{aligned}                                                       \tag{3}
\]
特别 \(k^2\) 在这组积分中完全消去，且三阶项只留一阶能量。

把另一组写成
\[
 \langle P_2^{(l)}(A S_l)\rangle
       =B_{2,l}A''+B_{1,l} A'+(B_{0,l}+k^2 B_{k,l})A .
\]
这给可按 (1) 直接提取的有限公式。\(B_{2,l}\) 只由 \([r^2]|F_s'|^2 b^{-2}\) 乘 \(S_l\) 投影，\(B_{k,l}\) 只由 \([r^2]|F_s'|^2\) 乘 \(S_l\) 投影。均对 \(l\ge4\) 一致有界。其余两项分别为 \(O(1+l),O(1+l^2)\)，因为每次 \(D\) 最多引入一个 \(l\) 或一次 \(s\) 导数。相同界在固定有限阶弧长求导后仍成立，只用有限阶几何系数。在光滑邻域中上述估计及差估计一致。

乘 (2) 以 \(A\) 绕圈积分得
\[
 0=\oint\big\{a_l|A'|^2+
           [k^2 B_{k,l}+b_l-lL(\beta_0+\beta_\alpha)] A^2\big\}.      \tag{4}
\]
这里 \(a_l=-B_{2,l}\) 加 (3) 中的导数能量系数，\(b_l=B_{0,l}+(B_{2,l}''-B_{1,l}')/2\) 加 (3) 中的零阶系数。故 \(a_l,B_{k,l},b_l/(lL)\) 对几何连续且对所有 \(l\) 一致。三者均不含 \(\beta\) 或 \(k\)。若有共同正常数使
\[
          a_l\ge c,\qquad B_{k,l}\ge c,\qquad
              b_l/(lL)-\beta_0-\beta_\alpha\ge c                     \tag{5}
\]
则完全排除同测。三项一起变负也可。这是可同时作用于无界横次与波数的开条件。

## 四　一个有统一正余量的开族

取平面光滑闭曲线，处处曲率 \(\kappa_0>0\)，平行标架 \(\tau=0\)。开角 \(\pi/4\) 令曲率向量沿第二坐标轴，开角 \(3\pi/4\) 令其沿第一坐标轴，允许反号。令
\[
       c_2=c_4=0,\qquad c_3=\sigma\kappa_0^2/8 .
\]
在 (1) 中，二阶的 \(A''\) 与 \(k^2 A\) 乘子分别为
\[
    3(\kappa\cdot e_\theta)^2+6c_3\cos 2\theta,\qquad
    6c_3\cos 2\theta,\qquad e_\theta=(\cos\theta,\sin\theta).
\]
前者的二角频系数 \(-3\sigma\kappa_0^2/4\)，后者 \(3\sigma\kappa_0^2/4\)。由于
\[
    \langle S_l\cos 2\theta\rangle
                =\frac{\sigma lL}{12(l+1)(l+3)},
\]
得
\[
           a_l=B_{k,l}=\frac{\kappa_0^2 lL}{16(l+1)(l+3)}>0 .
\]
有共同正下界。现在取 \(-\beta_0-\beta_\alpha\) 为大于 \(\sup_{l,s}|b_l|/(lL)+1\) 的常数。只动五阶壁项即可，(5) 有统一余量。这是固定一对实体一次选定的几何条件，与 \(k,d\) 无关。由第三节的差估计，小的光滑变形若保恒角和可达，仍保持 (5)。允许曲线空间弯曲、法框沿线微转，\(c_2,c_3,c_4,\beta_i\) 小幅独立变动。

说明闭体实现。取水平闭曲线的充分细法管。先略转法框，使竖直向上严格在楔内；\(\pi/4\) 时原竖向可选为第一射线，\(3\pi/4\) 时可取第一射线水平。每个截面取两小圆盘在原点横交，各中心在相应射线的实体侧法线上，圆盘半径相同且很小。竖直向上对两盘外法向内积为正，沿该射线可离开管。把近原点的两盘边界换为指定的 \(F_s\) 及角余图，先定有限系数，再取小邻域截断接回圆弧。改动任意 \(C^1\) 小，保两交点与向上出口。两盘族各自扫出合法实心环体，可在正距余量下作上述小变形。全闭棱仍在无界公共外域边沿。开性是在**保持该角的几何类中**，没有将具有精确有理角的条件称为全体壁的开条件。

**反算。** 单位圆、平行框、\(\alpha=\pi/4\) 时，(4) 的两正系数与 [90 §二](../audit-20261212/round-ninety-crossing.md) 中 \(E=i,c=0,e=1/8\) 的归一化一致。旧结论要求圆和沿圆恒截面低阶。本稿的关键是扭转下 (3) 消掉任意大的 \(k^2\)，以及 (5) 对 \(l\) 的一致性。独立 AI 复算角投影及扭转分部，未外审。若 (5) 不满足，(2) 仍仅是必要条件。
