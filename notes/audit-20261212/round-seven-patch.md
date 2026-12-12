# 第七轮　一张局部壁片排除所有严格内含体

[本轮报告](round-seven.md) · [圆盘公式](round-seven-disk.md) · [物理密度](round-seven-strip.md) · [稠密构造](round-seven-dense.md) · [Danus 修订稿 b51ffc9ce6a79940](../../experiments/danus/signed-runs/round7-patch/b51ffc9ce6a79940.md)

## 1　假设与结论

取原题的参考体序列 \(O\)，\(0<k\le K\)，实单位 \(d\) 任意，均可随序列变化。在随体选取的正交坐标中，固定大小的盒内全部参考壁恰为单张图 \(x_3=f(s,y)\)，流体在上。取 \(\delta\downarrow0\)，\(A=q\sqrt{1+|\nabla f|^2}\) 为实际总场的朝上法向导数乘图面因子。假设

* \(f,A\) 在 \(|\Re s|,|\Re y|<4\delta,\ |\Im s|<\delta,\ |\Im y|<3\delta\) 内全纯，直至虚部边缘分别有一致的 \(C^4,C^1\) 控制。\(f(0)\to0,\ \nabla f(0)\to0,\ |A(0)|\ge c>0\)。
* \(f(i\delta,0)\) 为实数，\(f_y(i\delta,0)=0\)。没有任何非零二元全纯芽 \(H\) 在 \((i\delta,f(i\delta,0))\) 附近满足 \(H(s,f(s,0))=0\)，这里等式从条带内部取。

则序列充分靠后时，不存在任意 \(\bar D\subset O\) 的原题光滑障碍物 \(D\)，使两者在所给一次实验中等远场。条件只落在一片真实参考壁上，没有假设内体有统一正则性、与外壁有统一间隙或夹层重数受限。

## 2　整张特征圆盘

反设存在匹配子列。Rellich 及唯一延拓给出内体总场 \(U_D\) 在外体以外等于 \(U_O\)。严格内含保证 \(U_D\) 解析穿过外图。考虑
\[
      Z(t)=(it,0,f(it,0)),\qquad f(it,0)=a(t)+ib(t),\qquad 0\le t\le\delta.
\]
若下列全部实圆盘都避开 \(\bar D\)
\[
 \mathcal D_t=\{x:(x-\Re Z(t))\cdot\Im Z(t)=0,\quad
                               |x-\Re Z(t)|\le|\Im Z(t)|\},
\]
则对每个 \(x\in\partial D\)，复距离平方 \((Z(t)-x)\cdot(Z(t)-x)\) 沿路径均非零，因为其零点恰在圆周上。对每个固定的匹配对，紧性给出一致的非零余量。于是 \(U_D\) 的物理单层表示从正实根出发，以邻近比值开方，沿 \(Z(t)\) 延拓到端点及其邻域。将此全纯函数限制到 \(y=0\) 的复二维平面。它在起点附近沿图为零，由恒等定理向端点延伸后给出第一节禁止的全纯关系。这个芽若恒零，反向延拓使原点处 \(\partial_3 U_D=0\)，与 \(A(0)\ne0\) 矛盾。

故只需证明圆盘避开内体。置 \(l(t)=b(t)/t\)，在零点连续取值。全部圆盘点可写为
\[
        v=tu,\qquad x=(-l(t)v,\ t\sqrt{1+l(t)^2}\,w,\ a(t)+v),
            \qquad u^2+w^2\le1 .                                          \tag{1}
\]
确实，\(x_1=-lv\)，且 \(x_2^2+(1+l^2)v^2\le t^2(1+l^2)\)。[初稿退回记录](../../experiments/danus/signed-runs/round7-patch/original/verification.json)指出，初稿将右端错取为 \(t^2\)，当 \(b(t)\ne0\) 时漏掉了关键的圆周。下文均使用 (1)。

## 3　隐根恰好留在可用条带中

记 \(p=(x_1,x_2),\ H=f(p)-x_3\)。只需检查 \(H>0\)。沿着竖直线从图向下走到 \(x\)，让 \(h=\sigma H,\ 0\le\sigma\le1\)。为用圆盘公式，设
\[
 T=t/\delta,\quad P=p/\delta,\quad h_0=H/\delta,\quad
 \phi(\zeta)=(f(\delta\zeta)-f(0))/\delta .
\]
\(\phi\) 在缩放的条带内以 \(C^4\) 趋零。由在零点的积分表达式 \(l(\delta T)=\Im\phi(iT,0)/T\) 以 \(C^2\) 趋零。于是
\[
  P=(-l(\delta T)Tu,\ T\sqrt{1+l(\delta T)^2}\,w)\longrightarrow(0,Tw),
  \qquad h_0=\phi(P)-\Re\phi(iT,0)-Tu\longrightarrow -Tu
\]
均在紧参数集上以 \(C^2\) 收敛。

暂时将 \(\phi\) 沿第一虚坐标在两端作二阶 Taylor 延伸，使其在实部绝对值不超过三、虚部绝对值不超过 \(5/2\) 的盒上有趋零的 \(C^2\) 范数。用到原 \(C^4\) 界。这个实变量延伸只用来定位根。对 \(\theta\in S^1,\lambda\in[0,1]\) 解
\[
                  B=\sigma h_0+\phi(P+i\lambda B\theta)-\phi(P).
\]
在 \(|B|\le3/2\) 中这是压缩映射，参数点均落在上述盒内。由两次隐微分，\(B\to-\sigma Tu\) 在实参数上 \(C^2\) 收敛。需要严查的唯一边界为
\[
                      |\lambda\theta_1\Re B|\le1.                           \tag{2}
\]

极限表达式 \(|\lambda\theta_1\sigma Tu|\) 在约束 \(-Tu\ge0\) 下只在
\(T=\sigma=\lambda=1,\ u=-1,\ w=0,\ \theta=(\pm1,0)\)
达到一。由紧性，在这些点的固定小邻域以外，对 \(h_0\ge0\) 的参数有统一严格余量。在小邻域中绝对值光滑，目标函数对 \(T,\sigma,\lambda,-u\) 的偏导均严格正，故只需看前三者取一、\(u=-\sqrt{1-w^2}\) 的面。写 \(\theta=(\pm\cos\alpha,\sin\alpha)\)，余下极限函数为 \(\cos\alpha\sqrt{1-w^2}\)，在原点附近 Hessian 负定。实际函数在小邻域仍严格凹。

实际最大值不能只靠极限判定。在 \((\alpha,w)=(0,0)\)，有 \(p=0,\ x_3=f(i\delta,0)-\delta\)，由实性及共轭对称恰有 \(B=1\)。固定面上
\(B=\phi(P+iB\theta)+(f(0)-x_3)/\delta\)。
对 \(w,\alpha\) 求导，\(x_3\) 的一阶变化为零，\(P,\theta\) 的显式一阶变化只在第二坐标，因为 \(l(\delta)=0\)，且此时 \(x_2=\delta w\)。由 \(f_y(\pm i\delta,0)=0\) 和隐式导数可逆，\(B\) 的两偏导均为零。故 (2) 成立，等号只有前述两个点。由此 \(\sigma<1\) 时全部根严格落在原全纯条带内，\(\sigma=1\) 有连续极限。

## 4　竖直线不能先撞内壁

取 \(F=\delta B\)，在 \(h>0\) 时小斜率给 \(F/h=1+o(1)\)，隐式分母为 \(1+o(1)\)。又有 \(A(\zeta)=A(0)+O(\delta)\)，余弦因子为 \(1+o(1)\)。代入[圆盘公式](round-seven-disk.md)，由归一化权积分为一得
\[
          U(p,f(p)-h)/h=-A(0)+o(1).
\]
误差对所有参数一致，端点由支配收敛取极限。右边模有正下界。如果竖直段遇到 \(\bar D\)，考虑第一个接触点。此前都是内体真实外域，延拓的场即 \(U_D\)，在接触点极限必须为零，矛盾。也排除在终点首次接触。这就证明全部 \(\mathcal D_t\) 避开内体。

只要满足第一节假设，这条排除不依赖第六轮截断法的内壁源总变差阈值。一般平滑外壁未必具备这样的复分支，证明没有消除这一前提。
