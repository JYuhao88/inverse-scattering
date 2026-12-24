# 第 1440 轮　整个邻域的物理压力分离，包括已认证的二重根

[二重谱起点](double-1440.md) · [源码](../../experiments/certify_pressure_gap.py) · [分层证书](../../experiments/devcloud/double-1440/20261222T163255Z-4029a26b.txt) · [上轮三份固定图](spectrum-1439.md)

## 一　结论

固定上篇的 \(F_0,R,\ell\)。任取正常定向的离轴单叶子午图 F，真环 \(0\le t\le\ell,\ w=e^{t+i\theta}\) 两端光滑正则、内外圈严格嵌套。只在真环要求
\[
 \sup|F-F_0|\le r=0.0003,\qquad
 \sup|w(F'-F_0')|\le r .                                            \tag{1}
\]
可有任意高模，固定模数。取 \(k=1\)，三维轴向为 z。任意整 Helmholtz 入射 g 若在这一对旋转实体产生相同完整复远场，则轴对称平均 \(\bar g\) 满足
\[
 \left(\frac18\sum_{j=0}^7|\bar g(X_j)-e^{iz_j}|^2\right)^{1/2}
                          >0.1025,                                  \tag{2}
\]
其中 \(X_j=(\rho_j,0,z_j),\ \rho_j+iz_j=R+1.8e^{2\pi i j/8}\)。故真实单束不可能同测。即使给指定纯束任加非轴对称球谱测度，辅助总变差也必须大于 .1025（以每个方向振幅一的平面波作基底）。在全空间入射的统一范数下也有相同下界。没有假设候选能变形、两相独立、二重谱已经达到或辅助圈正则。尤其上篇的三参数球满足 (1)，因为 \(\sqrt2\cdot.0002<.0003\)。

**为何只检八个点也能严格排除。** 这些点读的是由完整夹层解恢复的入射。下文对所有未截取模式作统一包围。八点的不匹配为必要条件的违反，从不由点上一致推回整张壁上一致。

## 二　控制每个真室解

沿用上篇的 P、Q、X、Y、\(\tau,x,d,e\) 等量，重新运行相同的中心分解。本稿取 \(y\ge\|Y\|\)，另置 \(z=1/\sqrt\tau\)。设真实轴室核中任一解为
\[
                   v=Xc+Yb+zq,\qquad q=Qq .
\]
这是对 \(\sqrt\rho\) 乘总场的表达，c 为复二向量。由 (1)，势差的一致上界取
\[
 \Delta=r\left[2(G_0+r)(1+1/(4h_0^2))+(G_0+r)^2/(2h_0^3)\right],
 \qquad h_0=\rho_- -r,
\]
这里 \(G_0\) 是中心 \(wF_0'\) 的上界，\(\rho_-\) 是中心半径下界。定义
\[
\begin{aligned}
 l&=1-d-y^2\Delta,& u&=1-z^2\Delta,& a&=e+yz\Delta,\\
 p&=\|Y^*A_0X\|_F+xy\Delta,&
 p'&=z\sqrt{\operatorname{tr}(X^* E X)}+xz\Delta .
\end{aligned}
\]
微扰只用算子范数乘 \(|c|\)，中心低块符号阵的各奇异值均为一。高块则正定。测试低补块和高块，得到
\[
       l|b|\le p|c|+a\|q\|,\qquad
       u\|q\|\le p'|c|+a|b| .
\]
数值严格验证 \(l,u,lu-a^2>0\)。故利用 Y 与 Q 正交，有
\[
 \begin{aligned}
 \|v-Xc\|_2&\le D |c|,\qquad
 D=\frac{\sqrt{y^2(pu+p'a)^2+z^2(p'l+pa)^2}}{lu-a^2},\\
 \|A(F) Xc\|_2&\le D' |c|,\qquad
 D'=\sqrt{\|L X\|_F^2+\operatorname{tr}(X^* E X)}+\Delta x .
 \end{aligned}                                                       \tag{3}
\]
L 在第二行指上篇的压缩 \(PA_0P\)。回执得 \(D<.00205,\ D'<.03299\)。这一步直接适用于任何核维数，且所有高频均参与。

## 三　真实出射条件给出的内点读数

以 \(\langle\cdot\rangle\) 表各角的概率平均。记源点的子午坐标为 \((\rho,z')=F(w)\)，取观察点 \((x,0,y)=X_j\)。在本节 z' 指轴坐标。令
\[
 \begin{split}
 d_0&=|F(w)-(x+iy)|,\quad d^2=d_0^2+2\rho x(1-\cos\varphi),\\
 G&=\sqrt\rho\left\langle e^{id}/d\right\rangle_\varphi .
 \end{split}
\]
八点严格在 I 内。确实由主项 \(a w\) 减其余项的模和及 (1)，每个半径为 1.8 的点与真环距离大于 .16，且内圈绕它一周。特别 \(G\) 在室中满足 \(A(F)G=0\)。

旋转平均和外问题交换。假设同测，Rellich 与唯一延拓给真内件轴平均总场在 O 外等于真外件轴平均总场。在室内取它乘以 \(\sqrt\rho\) 为 v，满足 (3)，并在两壁零迹。对 O 的真外问题，入射在 O 内等于其压力的外出射单层。这由总场向 O 内补零后减入射得到出射场，\(-\Delta-1\) 作用的面源为负外法导即得。消去表面因子和法速，
\[
 \bar g(X_j)=\pi\langle G(\ell,\theta)\partial_t v(\ell,\theta)\rangle_\theta .
                                                                    \tag{4}
\]
确实 \(\partial_\nu U=v_t/(\sqrt\rho|wF'|)\)，面积元为 \(\rho |wF'|\,d\theta d\varphi\)，基本解带 \(1/(4\pi)\)。

取 \(\xi=v-Xc\)，用 \((t/\ell)G\) 测试 Green 公式。因 \(\xi\) 两端零迹，且 \(A((t/\ell)G)=-2G_t/\ell\)，把 (4) 中 v 换成 Xc 的绝对误差至多
\[
              e_3 |c|=\pi(2\|G_t\|_2 D+
                                    \ell\|(t/\ell)G\|_2D')|c|.      \tag{5}
\]
这是弱法导估计，未把体内 \(L^2\) 范数直接当作边界梯度界。

## 四　控制 (5) 的两个核范数

写观察点离子午盘心的距离为 h，\(j_*=R-h\)。将 \([0,\ell]\) 等分 48 段。每段中，用每个 Laurent 单项在两个端点的较大模 \(b_m\) 求和，给出以下界。

* \(\rho_\pm=R\pm(\sum b_m+r)\)，
  \(D_0=a e^{t_{\rm left}}-\sum_{m\ne1}b_m-r-h>0\)，分别界定 \(\rho\) 和 \(d_0\) 的下界（\(\rho_+\) 为上界）。
* 由角向 Parseval，
  \(\langle |wF'|^2\rangle_\theta^{1/2}\le V=(\sum m^2 b_m^2)^{1/2}+r\)。

由 \(\sin(\varphi/2)\ge\varphi/\pi\) 于 \([0,\pi]\) 和标准的余弦倒数积分，有
\[
 \sqrt\rho\langle 1/d\rangle\le
 T=\frac{\operatorname{arsinh}(2\sqrt{j_*\rho_+}/D_0)}{2\sqrt{j_*}},
 \qquad
 \langle1/d^2\rangle=\frac1{d_0\sqrt{d_0^2+4\rho x}} .
\]
第一项用 \(\operatorname{arsinh}(u)/u\) 对正 u 递减。对实 t 有
\[
        |d_t|\le |wF'|\,\frac{d_0+x(1-\cos\varphi)}d .
\]
将 \(x(1-\cos\varphi)\le d^2/(2\rho)\) 代入，并用上述两积分及 \(d\ge d_0\)，得到
\[
       \langle|G_t|^2\rangle_\theta^{1/2}
 \le V\left(\frac{T}{\rho_-}+\frac{1}{2\sqrt{\rho_-}}
                        +\frac{1+1/D_0}{2\sqrt{j_*}}\right).
\]
这里 \(T/\rho_-\) 含一半来自 \(\sqrt\rho\) 的导数，另一半来自分母的导数。此上界和 \(t_{\rm right} T/\ell\) 各按 48 片平方平均开根，即给 (5) 两个范数的上界。

## 五　中心图外压力积分和角向余量

剩下计算 (4) 中以 \(Xc\) 代 v 的部分。把 G 中外壁图换回 \(F_0\)，沿直线插值使用第四节的粗梯度界。记中心外圈的 Fourier 系数（已含 \(e^{m\ell}\)）为 \(b_m\)，剔除常数。令
\[
 D_1=|b_1|-\sum_{m\ne1}|b_m|-r-h,\qquad
 T_1=\operatorname{arsinh}(2\sqrt{j_*(R+9)}/D_1)/(2\sqrt{j_*}).
\]
外壁距离至少 \(D_1\)，插值半径始终在 \(R\pm9\) 内。用 \(|d'|\le r\)，有核变化至多
\(r[(1+1/(2(R-9)))T_1+1/(2D_1\sqrt{j_*})]\)。
记 \(c_{ma}\) 为 \(X_a\) 在外壁的 t 导数的角系数（\(a=1,2\)）。乘以 \(\pi(\sum_{m,a}|c_{ma}|^2)^{1/2}\) 即得变化误差算子范数界 \(e_2\)。

在中心图的外壁分别用 \(n=192,p=320\) 点对 \(\theta,\varphi\) 作乘积梯形积分，记 8 行 2 列的结果为 K。各行采用相同的误差界，目标赋予八个点的均方根范数。给出连续积分到 K 的误差 \(e_1\)。

取 \(s=.12,v=.09,\ \eta=\sum_m |b_m|(e^{|m|s}-1)\)。固定实 \(\varphi\)，复移 \(\theta\) 至宽 s 时，\((\rho,z')\) 的复向量改变量模至多 \(\eta\)。可将每一项的实坐标写成一对余弦和正弦，利用复移的向量差范数不超过 \(e^{|m|s}-1\)。因此平方距离实部至少 \(D_1^2-2D_1\eta>0\)，复距离取右半平面根且虚部模至多 \(\eta\)。后者用
\(|\Im\sqrt{(a+ib)\cdot(a+ib)}|\le |b|\)。
固定实 \(\theta\) 只移 \(\varphi\) 至宽 v，平方距离实部至少 \(D_1^2-2(R+9)(R+h)(\cosh v-1)>0\)，由转动观察点取复角，距离虚部模至多 \((R+h)\sinh v\)。分别得到核被积函数上界
\[
 M_1=\frac{\sqrt{R+9+\eta}e^\eta}{\sqrt{D_1^2-2D_1\eta}},\qquad
 M_2=\frac{\sqrt{R+9}\exp((R+h)\sinh v)}
 {\sqrt{D_1^2-2(R+9)(R+h)(\cosh v-1)}} .
\]
两次梯形误差以一次精确积分加一次实网格平均的方式相减，故无须两个角同时复移。记 \(V_s=[\sum_a(\sum_m |c_{ma}| e^{|m|s})^2]^{1/2}\)，有
\[
                  e_1=2\pi\left(\frac{V_s M_1}{e^{ns}-1}
                                    +\frac{V_0 M_2}{e^{pv}-1}\right).
\]
此界直接对错入零频的非零整倍频率以移线估计求和而得。

## 六　对所有线性组合分离

令向量 \(P=(e^{iz_j})_{j=0}^7\)，归一内积下长度为一。取 \(H=K^*K/8,\ U=K^*P/8\)，星号是普通共轭转置。验证 \(H-UU^*\) 最小特征值下界 \(\lambda\) 用二阶判别式。置 \(e=e_1+e_2+e_3\)。由 (4) 至 (5)，任何可实现的轴平均入射八点向量 b 满足 \(\|b-Kc\|\le e|c|\)。于是若 b 非零，
\[
 \|P-b\|\ \ge\ \operatorname{dist}(P,\mathbb C b)
   =\frac{\|\Pi_{P^\perp}b\|}{\|b\|}
   \ \ge\ \frac{\sqrt\lambda-e}{\sqrt{\|H\|_\infty}+e},             \tag{6}
\]
其中 H 用最大绝对行和。若 b 零则误差为一。这个估计容许任意大小和相位的两列系数 c。

[首轮计算](../../experiments/devcloud/double-1440/20261222T163102Z-af652ebf.failure)用单个全带最坏导数，[程序原件](../../experiments/devcloud/double-1440/original/certify_pressure_gap.py)保留，得到的 e 大于 \(\sqrt\lambda\)，因此不能判定。按第四节修正后[分层回执](../../experiments/devcloud/double-1440/20261222T163255Z-4029a26b.txt)给以下向外放宽的结果。

|观察半径 h| \(\lambda\) 下界 | e 上界 | (6) 直接球算术下界 |
|---|---:|---:|---:|
|1.15|.0029905|.03787|.03503|
|1.50|.0059542|.03937|.07749|
|1.80|.0088897|.04120|.10250|

最后一行证 (2)。本计算调用的 [中心分解工具](../../experiments/devcloud/double-1440/original/certify_double.py) 仅用其矩阵函数，未调用后来更正的压缩估计。两条证明逻辑独立。对其他固定异对，式 (4) 到 (6) 提供了检验手段。所列正数只对 (1) 和本模数成立，不能推至全部合法几何。

## 七　模数可变的真实邻域

对模数 \(\ell'\) 的另一张图 \(\widetilde F\) 及 \(\widetilde L=w\widetilde F'\)，按 \(s=t/\ell=t'/\ell'\) 比较图值和径导。保留第一节的合法性，改设
\[
 |\ell'-\ell|\le 5\cdot10^{-6},\qquad
 \sup|\widetilde F-F_0|,\ \sup|\widetilde L-wF_0'|\le .0002
                   \quad(0\le s\le1).
\]
则 (2) 的常数可取 **.102**。这是真正包含模数变化和全部高频的开邻域的闭界。下面的比较只用既有证书向外放宽。

以定柱归一范数写
\(\widetilde A=-(\ell/\ell')^2\partial_t^2-\partial_\theta^2-\widetilde B\)。
不把二阶主部差当有界算子。由上轮同一中心的[势上界](../../experiments/devcloud/collar-1439/20261222T161104Z-084ba0fb.txt) \(<73\) 及半径下界 \(>13\)，有 \(G_0<8.6,\ \|\widetilde B-B_0\|_\infty<.0035\)，两份势都小于 73。对 \(\widetilde A v=0\)，逐正弦 Fourier 模比较乘子给
\(\|v_{t't'}\|\le\|\widetilde Bv\|\le73\|v\|\)。
所以 \(\|A_0 v\|\le(.0035+73|(\ell'/\ell)^2-1|)\|v\|<.0047\|v\|\)。对 X 的两列也可比较，因
\[
 \|\partial_t^2 X\|\le\|A_0X\|+73 x<74,\quad
 |(\ell/\ell')^2-1|,\ |(\ell'/\ell)^2-1|<.000015 .
\]
从而 \(\|\widetilde A X\|\le\|A_0 X\|+.0047 x\)。这两项均可用第二节的 \(\Delta>.00512\) 控制。在低、高补块测试中只须用
\(\|A_0v\|\le\Delta(x|c|+y|b|+z\|q\|)\)，
重新得到相同的两条联立不等式，故 (3) 的 D 和 \(D'\) 仍可用。此比较无须比较两柱的高频逆。

现在 (4) 用真实 \(t'\) 法导。将八点向量 b 乘 \(\ell'/\ell\)，使 X 的法导项恰恢复中心计算的约定。第四节的分片势与径导界沿相同 s 直接有效，因两份图与真实径导的偏差均在 .0003 内，\(\partial_{t'}G\) 用 \(\widetilde L\) 计算。故只须把 (5) 的 \(e_3\) 增至至多 \(1.00002e_3\)，另两项不变。乘正因子不改 (6) 第一行的复直线。最后一行中 \(\sqrt\lambda>.094,\ e<.04120\)，故以 \(1.00002e\) 代 e，(6) 的下界至少保留原来的 .9999 倍，仍大于 .102。
