# 第 144 轮　任意有限阶局部加权配对与双球角谱饱和

[上轮球面源的记号与基本估计](round-143-model.md) · [弱相角谱常数](round-142.md)

## 1　精确满足的条件

固定波数一、方向 \(d\) 和任意整数 \(K\ge2\)。取 \(m\to\infty,\ m\equiv2\bmod4\)，
\(r=\pi-1/m,\ R=\pi+1/m,\ \Gamma_s=\partial B_s\)。存在由固定入射产生的模型
\[
 W=e^{id\cdot x}-G*S,\qquad G(x)=e^{i|x|}/(4\pi|x|),\qquad
 S=\sum_{s=r,R}\sigma_s\,dS_{\Gamma_s}
\]
满足以下性质。下标 \(1,2\) 分别为实部、虚部。

* 密度光滑，场连续，离开两壁是真空，\(W_1=0\) 在整个 \(\bar B_R\)。对每张球面、每个三元实多项式 \(P\)（总次数不超过 \(K\)）有
\[
       \int_{\Gamma_s} P(x)\sigma_{s,i}(x) W_j(x)\,dS_x=0
                  \qquad(i,j=1,2).                                  \tag{1}
\]
* 远幅 \(A(\omega,d)\) 满足光学定理和互易性。沿用上轮的源强度
\[
 n=\|S_1\|_{\rm TV}+\||G|*|S_1|\|_\infty,\qquad
 N=\|S\|_{\rm TV}+\||G|*|S|\|_\infty ,
\quad Z=\log(1/n),\quad D=\log(2+N).
\]
  有 \(nN\asymp 1,\ N\asymp\|W\|_{L^2(B_5)}\)，以及
\[
 \frac{\|A\|_2\log Z}{Z},\quad\frac{\|A\|_2\log D}{D}\to\sqrt{2\pi},
 \qquad
 \|A-2\pi i\Pi_m(\delta_d+\delta_{-d})\|_\infty=O(1/m),                \tag{2}
\]
  其中 \(\Pi_m\) 只取小于 \(m\) 阶的球谐。
* 两壁上的虚部迹均不恒零。将为指定入射选好的两张迹函数固定，用 §7 的非局部线性条件允许其他方向入射，则完整远场算子精确幺正。上轮在内壁一个二次权下有量级 \(N^2/m\) 的配对误差。这一轮把指定单束有限阶的两壁误差全部消掉。

这是检验角谱方法的单层源，未实现逐点声软，亦未将源强度解释成夹层真模的质量。上面强度和远幅的最终界取绝对常数，起始阈值依赖于 \(K\)，可让 \(K\) 随 \(m\) 充分慢地增长。

## 2　外迹与内荷是两组独立参数

记 \(t=d\cdot\omega,\ w_l=2l+1\)。轴对称函数以 \(E_l(t)=\sqrt{w_l/(4\pi)}P_l(t)\) 展开，\(P_l\) 为 Legendre 多项式，内积、范数用单位球面积。有限维向量与对应函数视为同一对象。令 \(s^2\sigma_{s,i}\) 表示拉回单位球的实密度，已包含面积因子。因绕轴平均后 \(P(s\omega)\) 为次数至多 \(K\) 的 \(t\) 多项式，(1) 只需检验 \(p_j(t)=t^j,\ 0\le j\le K\)。

以 \(j_l,y_l,h_l=j_l+i y_l\) 表示球 Bessel 函数。先在球外指定 \(W(R\omega)=iT(\omega)\)，其中 \(T\) 是实的有限展开。外侧解是通常声软球总场加上各阶 \(iT_l h_l(\rho)/h_l(R)\)，\(\rho=|x|\)。在球内令实部处处为零，虚部除了取外迹 \(T\)，允许内球有任意实荷 \(F=r^2\sigma_{r,2}\)。定义
\[
 q_l+i b_l^0=\frac{-i\,i^l\sqrt{4\pi w_l}}{h_l(R)},\qquad
 D_l^0=|h_l(R)|^{-2},\qquad
 \tau_l=\frac{j_l(r)}{j_l(R)},\qquad
 \delta_l=j_l(r)^2\left(\frac{y_l(r)}{j_l(r)}-\frac{y_l(R)}{j_l(R)}\right).
\]
这里 \(j_0\) 的两处取值非零，正角阶首正根与 \(\pi\) 有严格间隔。对角算子省略下标。外减内的径向导数跳跃给出
\[
\begin{split}
 r^2\sigma_{r,1}&=0,\qquad W_2(r\omega)=\tau T+\delta F,\\
 R^2\sigma_{R,1}&=q-D^0 T=:Q,\qquad R^2\sigma_{R,2}=b-\tau F,\\
 b_l&=b_l^0+
 R^2\left(\Re\frac{h_l'(R)}{h_l(R)}-\frac{j_l'(R)}{j_l(R)}\right)T_l .
\end{split}                                                        \tag{3}
\]
事实上环内虚部第 \(l\) 阶为
\[
 \frac{T_l j_l(\rho)}{j_l(R)}
    +F_l j_l(r)\left[y_l(\rho)-\frac{y_l(R)}{j_l(R)}j_l(\rho)\right].
\]
再向内取正则解。由 Wronskian \(j_l y_l'-j_l'y_l=1/\rho^2\) 即得 (3)，且 \(S=(\Delta+1)W\)，由出射唯一性给出 §1 的表示。因此只需解三个实向量方程
\[
  \langle p_j T,Q\rangle=0,\qquad
  \langle p_j T,b-\tau F\rangle=0,\qquad
  \langle p_j F,\tau T+\delta F\rangle=0
       \quad(0\le j\le K).                                         \tag{4}
\]

用[上轮 (6)](round-143-model.md) 的大阶等价式及导数递推 \(u_l'=l u_l/x-u_{l+1}\)。当 \(l/m\to c>0\) 时
\[
   \tau_l\to e^{-2c/\pi},\qquad
   m\delta_l\to-\frac{1-e^{-4c/\pi}}{2\pi c},\qquad
   m\delta_0\to d_0:=2/\pi^2 .                                      \tag{5}
\]
末项直接用 \(y_0/j_0=-\cot x\)。在 \(l\le 3m\) 上 \(\tau_l,\tau_l^{-1},m\delta_l\) 一致有界。确实正角阶对数导数 \(j_l'/j_l=O(1+l)\) 在两球间一致，故任意两点比值有界，再积分 \((y_l/j_l)'=1/(x^2j_l^2)\)。零阶单独计算。另有
\[
       \|b\|_2\lesssim 1+m\|T\|_2
                   \quad\text{当 }T_l=0\ (l>3m),                   \tag{6}
\]
因 \(h_l'/h_l=O(1+l)\)，零阶 \(j_0'(R)/j_0(R)=O(m)\)，而 \(b^0\) 的系数阶乘衰减。


## 3　调整外迹，精确解第一组

下面的矩极限只用 Legendre 递推。对固定整数 \(u,v\) 和固定多项式 \(p\)，
\[
 \langle p E_{l+u},E_{l+v}\rangle
            \longrightarrow\frac1\pi\int_0^\pi
                          p(\cos\theta)\cos((u-v)\theta)\,d\theta.   \tag{7}
\]
这是因为乘 \(t\) 的矩阵只有上下副对角，\(E_{l-1},E_l\) 间的系数 \(l/\sqrt{4l^2-1}\to1/2\)。乘固定次数的幂后，每项只涉及有界个相邻阶，极限即在整数列上左右移各一半的同次幂。若 \(|u-v|>\deg p\)，原积分已经为零。

令 \(L=m-2\)，取
\[
 T_l^0=q_l/D_l^0,\qquad
 H=T_L^0=\sqrt{4\pi w_L}\,|y_L(R)|,\qquad
 T=\Pi_m T^0+H\sum_{i=0}^K u_i E_{m+i}.                            \tag{8}
\]
第一式只表示逐阶数列。低偶阶 \(T_l^0=-i^l\sqrt{4\pi w_l}\,y_l(R)\)，奇阶为 \(i^{l-1}\sqrt{4\pi w_l}\,j_l(R)\)。低偶阶的球外径向系数因而正是相应入射系数乘 \(-i y_l\)，低奇阶不改变入射。\(H>0\) 用了 \(m\equiv2\bmod4\)。由大阶估计，
\[
  \Pi_m T^0/H=E_{m-2}+o_{L^2}(1),\quad
  |q_m|\asymp \sqrt m/|y_m(R)|,\quad
  H D_m^0/|q_m|=O(m^{-2}).
\]
同时 \(\|Q/q_m-E_m\|_2=o(1)\)，在有界 \(u\) 上连同一阶参数导数一致，因 \(Q\) 低阶全零，\(q\) 的 \(m\) 阶后尾至多 \(O(|q_m|/m)\)，而 \(D_{m+i}^0\lesssim D_m^0\)。

将 (4) 第一组除以 \(H q_m\)。在每个有界参数球上，按 (7) 一致一阶趋向
\[
 \frac1\pi\int_0^\pi (\cos\theta)^j
      \left(\cos(2\theta)+\sum_{i=0}^K u_i\cos(i\theta)\right)d\theta=0 .
\]
系数矩阵可逆，因为两族都是次数不超过 \(K\) 的多项式空间的基。极限唯一解 \(u_i=-\mathbf 1_{i=2}\)。所以对充分大 \(m\) 有趋向该值的精确解。此处和以下的有限维扰动均可用固定极限导数逆作收缩映射，先取小闭球使导数偏差小，再使中心误差小于半径的一半。于是
\[
              U:=T/H=E_{m-2}-E_{m+2}+o_{L^2}(1).                   \tag{9}
\]
特别地，矩阵 \(M_{ij}=\langle p_i U,p_j U\rangle\) 有一致有界的逆，因由 (7) 其极限是关于
\((2-2\cos4\theta)d\theta/\pi\) 的多项式 Gram 矩阵，该测度的密度几乎处处正。

## 4　先解外壁虚荷方程，留下内壁自由度

取 \(A_0>1\) 为待选的固定大数，\(P_*\) 为稍后选出的有固定次数上限的实多项式。写
\[
 F=mH\,[A_0 E_0+Y+A_0 P_*(t)E_{2m}],\qquad
                 Y=\tau^{-1}\left(\sum_{i=0}^K z_i p_i U\right).
                                                                    \tag{10}
\]
高阶项 \(P_* E_{2m}\) 的次数带与全部 \(p_j U\) 严格分开，\(\tau\) 不会改变这一点。因此 (4) 第二组化为
\[
           \sum_i M_{ji}z_i=
                  \langle p_j U,b/(mH)-A_0\tau E_0\rangle .         \tag{11}
\]
该解唯一，\(Y\) 与 \(P_*\) 无关，最高阶不超过 \(m+2K\)。下面精算其主项，以使最终强度界不随 \(K\) 增大。记
\[
       \|X\|_{\mathcal C}=\sum_l |X_l|,\quad
       U_m^*=E_{m-2}-E_{m+2},\quad a_*=e^{-2/\pi}.
\]
固定 \(K,A_0\) 时，(9) 在 \(\mathcal C\) 中也成立，这是由于低阶尾按阶乘比衰减，新增系数个数固定。由 (6) 的逐阶证明及 \(b^0\) 系数可和，
\[
             \|b/(mH)+2\pi U_m^*\|_{\mathcal C}\to0 .
\]
确实对 \(l=m\pm2\)，对数导数差乘 \(R^2/m\) 趋于 \(-2\pi\)，因为 \(j_l'/j_l=l/R+O(1/l)\)，\(h_l'/h_l=-(l+1)/R+O(1/l)\)（后式用降阶递推）。其余阶的乘子一致有界。由 \(\langle p_j U,E_0\rangle=O_K(1/H)\)，(11) 右边与 \(-2\pi M_{j0}\) 之差趋零。故 \(z_i\to-2\pi\mathbf1_{i=0}\)。乘 \(p_i\) 在 \(\mathcal C\) 上有界，且 \(\tau_{m\pm2}\to a_*\)，从而
\[
           \|Y+(2\pi/a_*)U_m^*\|_{\mathcal C}\to0 .
\]

## 5　内壁的角分布由高阶项调整

令 \(d_2=(1-e^{-8/\pi})/(4\pi)>0\)。将 (4) 第三组除以 \(mH^2 A_0^2\)，即求
\[
    \left\langle p_j V,\ \tau U/A_0+m\delta V\right\rangle=0,\qquad
    V=E_0+Y/A_0+P_* E_{2m}.                                        \tag{12}
\]
对固定次数上限、系数有界的 \(P_*\)，左侧连同系数一阶导数一致趋于下式，记 \(c_*=2\pi/(a_*^2 A_0^2)\)：
\[
      \frac{d_0}{2}\int_{-1}^1 p_j(t)\,dt
       -\frac1\pi\int_0^\pi p_j(\cos\theta)
           \left[c_*(2-2\cos4\theta)+d_2P_*(\cos\theta)^2\right]\,d\theta.
                                                                    \tag{13}
\]
事实上 §4 及 (5) 给
\[
   \tau U+m\delta Y=
    \left(a_*+\frac{1-a_*^2}{2\pi}\frac{2\pi}{a_*}\right)U_m^*
             +o_{L^2}(1)=a_*^{-1}U_m^*+o_{L^2}(1).
\]
故两份 \(m\) 附近的主项配对，按 (7) 给出 (13) 中的 \(c_*\) 项。另两带中 \(E_0^2=1/(4\pi)\)，在 \(2m\) 附近 \(m\delta\) 一致趋于 \(-d_2\)，再用 (7) 即得。三带主项无交叉贡献。第一项的正号来自跨过径向首根的低阶。

固定绝对常数 \(A_0\) 足够大，使 \(32c_*<\pi d_0/2\)。先暂以连续函数
\[
          P_0(\cos\theta)=
           \left(\frac{(\pi d_0/2)\sin\theta-c_*(2-2\cos4\theta)}{d_2}\right)^{1/2},
             \qquad 0\le\theta\le\pi ,
\]
代替多项式，则 (13) 为零。由于 \(2-2\cos4\theta\le16\sin^2\theta\)，该函数在开区间严格正。取族 \(P_0(1+\sum_{i=0}^K x_i p_i)\)，在 \(x=0\) 的导数是关于 \(P_0(\cos\theta)^2d\theta/\pi\) 的 Gram 矩阵乘 \(-2d_2\)，可逆。用一个固定实多项式 \(P_b\) 一致逼近 \(P_0\)，取
\[
                         P_*=P_b(1+\textstyle\sum x_i p_i).
\]
在小参数球上，先使多项式逼近误差充分小，再取 \(m\) 充分大，(12) 就是上述有可逆导数的方程的任意小一阶扰动。故有精确根。参数球可取得使括号介于 \(1/2\) 与 \(3/2\)，所以 \(P_*\) 不恒零且一致范数有绝对上界。

至此 (4) 全部精确满足。高阶项在内球虚部迹中乘以 \(\delta_l\ne0\)，且无其他项可与它抵消。外球虚部迹由 (9) 也不恒零。配对中的有限次数限制不可直接删去，若全部多项式测试皆为零，连续乘积便逐点为零。在这里仅外壁的 \(QT\) 就不可能恒零，因 \(T\) 是非零球面多项式且 \(Q\) 有非零高阶尾。


## 6　强度及指定方向的远幅

上轮 §4 的 Legendre 估计给
\(\sup_l\|E_l\|_3<\infty\)。故 \(\mathcal C\) 范数控制三范数，后者控制拉回球面的密度总变差及其绝对值的牛顿势。§4 给出 \(U,Y,\tau Y,b/(mH)\) 的 \(\mathcal C\) 范数最终均有绝对上界。对 \(Z_*=P_* E_{2m}\) 则直接用 \(\|P_*\|_\infty\) 与 \(\|E_{2m}\|_3\) 控制三范数。其阶数带宽对固定 \(K\) 有界，故 \(\|(\tau-a_*^2)Z_*\|_{\mathcal C}\to0\)，这里需要先固定 \(K\) 再取 \(m\) 大。于是 \(F,b-\tau F\) 的三范数至多 \(C m H\)，其中 \(C\) 为绝对常数。内球 \(F_0=mH(A_0+o(1))\) 给出总变差下界。对 \(Q\) 用 §3 的首项支配及 \(\inf_l\|E_l\|_1>0\)，其余系数绝对值和为 \(o(|q_m|)\)。所以
\[
         n\asymp |q_m|,\qquad N\asymp m H,\qquad
         n N\asymp m^2 |y_{m-2}(R)/y_m(R)|\asymp1 .
\]
内球正则场的零阶系数是 \((\tau_0 T_0+\delta_0 F_0)j_0(\rho)/j_0(r)\)，由 (5)、\(T_0=O(1)\) 及 \(j_0(r)\asymp1/m\) 给出 \(B_5\) 二范数下界。上界由势控制。

在指定方向 \(d\)，\(l<m\) 的远幅因 (8) 恰为 (2) 的低阶项。高阶声软远幅的和是一致 \(O((C/m)^{2m})\)，见上轮 (9)。增加的迹 \(iT_l\) 给出的高阶远幅至多
\[
           C\sqrt m H/|h_m(R)|=O(1/m)
\]
于一致范数，因只有 \(m,\ldots,m+K\) 阶，\(\|U\|_{\mathcal C}\) 最终有绝对界，且 \(\|E_l\|_\infty=\sqrt{w_l/(4\pi)}\)。故 \(\|A\|_2^2\sim2\pi m^2\)。两强度的对数尺度均为 \(m\log m+O(m)\)，得 (2)。

## 7　固定两壁的非局部条件，精确保留完整幺正关系

不能把每次换入射时都转动 (8) 的做法直接当作幺正延拓。这里在为指定方向 \(d\) 选好两张实迹函数后，**将这两张函数固定**。以下令 \(\theta\) 为任意新入射方向，坐标仍用原球心与固定轴 \(d\)。对两壁分别要求
\[
  W|_{\Gamma_s}\in\mathbb C\,T_s,\qquad
  \int_{\Gamma_s}\sigma_s T_s\,dS=0,\qquad
            T_R=T,\quad T_r=\tau T+\delta F.                        \tag{14}
\]
这里 \(\sigma_s\) 是相应新场在该球的径向导数跳跃。条件是实系数、线性的，依赖整张球面。原单束满足 (14)，且还满足全部 (1)。

为构造新场，令 \(u\) 是原球内的实函数 \(W_2\)。对每个新入射，球内取 \(\alpha u\)，球外取相应声软球解加上外迹为 \(\alpha T\) 的出射解。内球条件自动满足。记 \(D_T\) 为单位系数时外球的荷与 \(T\) 的积分，**只取内侧 \(u\) 和外侧迹 \(T\) 的出射解，不含声软球解**。由 (3) 的外侧导数
\[
        \Im D_T=\sum_l |T_l|^2/|h_l(R)|^2=:\kappa>0 .
\]
这里内侧导数全实。记
\[
     H_T(\omega)=\sum_l\frac{(-i)^{l+1}}{h_l(R)}\,T_l E_l(d\cdot\omega)
\]
为该出射解的远幅，\(\|H_T\|_2^2=\kappa\)。新声软球解在外球的法导对 \(T\) 的面积配对为 \(4\pi H_T(-\theta)\)，由平面波球谐系数 \(4\pi i^l Y_{l,j}(\theta)\) 乘 \(-i/h_l(R)\) 得出，\(Y_{l,j}\) 是实正交归一球谐。故
\[
       \alpha=-4\pi H_T(-\theta)/D_T,\qquad
       A(\omega,\theta)=A_D(\omega,\theta)
                           -4\pi H_T(\omega)H_T(-\theta)/D_T ,      \tag{15}
\]
其中 \(A_D\) 指半径 \(R\) 声软球。取 \(\theta=d\) 时 \(\alpha=i\) 由原配对及 \(D_T\ne0\) 得出。若 (14) 允许别的内部解，外解仍唯一，因为齐次出射解的虚通量由两壁配对为零。也可只用上述明确给出的线性选解。

(15) 直接给互易 \(A(\omega,\theta)=A(-\theta,-\omega)\)。记远场核的积分算子为 \(\mathcal A,\mathcal A_D\)，令 \(\mathcal S_D=1+i\mathcal A_D/(2\pi)\)。它逐阶乘 \(-\bar h_l(R)/h_l(R)\)，所以
\(\mathcal S_D^* H_T=\overline{H_T(-\cdot)}\)。于是以 \(P_T\) 表示到 \(\mathbb C H_T\) 的正交投影，有
\[
   1+\frac{i}{2\pi}\mathcal A
         =\left(1-\frac{2i\kappa}{D_T}P_T\right)\mathcal S_D .
\]
第一因子在该线上乘 \(\overline{D_T}/D_T\)，故完整算子精确幺正。核光滑，取幺正关系的连续核对角即得每个方向的光学定理。这里对其他入射仅要求 (14)，不要求同一组加权矩 (1)。

## 8　极限的量词

对每个固定 \(K\) 先选阈值，使得所有更大的允许 \(m\) 都有 §6 的绝对界及 (1) 的精确解。让阈值严格递增即可取 \(K=K(m)\to\infty\)，保留 \(nN\asymp1\) 和 (2)。因此每个固定多项式权最终都给精确零。没有给出 \(K\) 与角谱截点 \(m\) 同阶时的结论。真实声软壁在每个有限尺度都要求点态零迹，这仍是本模型与原题之间的缺口。


### 8.1　这组解在什么尺度留下误差

在 §5 的选择中还可令 \(\|P_*-P_0\|_\infty\le\varepsilon\)，其中 \(\varepsilon>0\) 是预先指定的绝对小数，只需先缩小参数球。则在外壁已有次数 \(m+4\)、一致有界的角多项式
\[
                      p_m(t)=(1-t^2)U_m^*(t)
\]
使
\[
            \int_{\Gamma_R}p_m(t)\sigma_{R,2}W_2\,dS
                                  \asymp N^2/m.                       \tag{16}
\]
因此原二次权看到的量级没有消失。它可改由随 \(m\) 变动的高阶权读出。

为证此式，由 §4 和 §6，
\[
    \frac{b-\tau F}{A_0mH}=E_0-a_*^2 P_* E_{2m}+o_{L^2}(1).
\]
这里用了 \(\tau_0\to-1\)，\(b/(mH)\) 与 \(\tau Y\) 的主项相消。\(p_m\) 一致有界由上轮 §4 的 Legendre 估计得到。再精算一个常数，因 \(2m\) 是偶数，该处的赤道能量界给
\[
    \sup_\theta\sqrt{\sin\theta}\,|E_{2m}(\cos\theta)|
        \le |E_{2m}(0)|\longrightarrow 1/\pi .
\]
故
\[
 \sup_t |a_*^2 P_0(t) E_{2m}(t)|
  \le \frac{2a_*^2}{\pi\sqrt{1-a_*^4}}+o(1)
   < \frac{1}{2\sqrt\pi}=E_0
\]
对充分大 \(m\) 有固定余量，严格不等式等价于 \(16<\pi(e^{8/\pi}-1)\)。将 (16) 左端除以 \(A_0mH^2\)，由 (9) 得
\[
     \int_{S^2}(1-t^2)(U_m^*)^2(E_0-a_*^2 P_0 E_{2m})\,dS
                         +O(\varepsilon)+o(1).
\]
误差常数绝对，因 \(\sup|p_m|\) 及 \(\|U_m^*\|_2,\|E_{2m}\|_2\) 有界。由 (7)，\(\int_{S^2}(1-t^2)(U_m^*)^2\,dS\to1\)。先定 \(\varepsilon\) 充分小，得到 (16)。这也是对该构造可消去的权次数的一个上界。

此外弱荷也有不依赖内层调整的读数。取 \(p'_m(t)=(1-t^2)E_{2m+4}(t)\)，撇号只用于命名另一多项式。它仍一致有界，且
\[
       \frac{\langle p'_m Q,T\rangle}{q_m H}
                \longrightarrow \frac{1}{4\sqrt{2}\,\pi}.
\]
由 (9) 和 §3，只需计算 \(\langle p'_m E_m,E_{m-2}-E_{m+2}\rangle\)。乘 \(1-t^2\) 后最低阶是 \(2m+2\)，其系数趋于 \(-1/4\)。因而只余 \(E_m E_{m+2}\) 的首项，投影系数为两首项系数之积除以 \(E_{2m+2}\) 的首项系数。由
\(\sqrt{w_l/(4\pi)}2^{-l}\binom{2l}{l}\sim 2^l/(\sqrt2\pi)\)
得所示极限。其未规范绝对量为 \(\asymp 1/m\)。两项读数都可随 §8 的对角列保留。

