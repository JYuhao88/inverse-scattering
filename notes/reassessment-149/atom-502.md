# 第 502 轮　纯平面波的原子和任意解析闭曲线的留数

[497 伴随词](flux-497.md) · [499 反查](ring-499.md) · [500 单阶](circle-500.md) · [501 完备性](coaxorbit-501.md) · [第 5 轮压力矩](../audit-20261212/round-five-words.md)

## 1　不要求圆周、轴对称或有限方位阶

用 \(k=1\) 和 497 的出射单层 \(S=C+iJ\)。取任意解析嵌入闭曲线 \(\gamma:\mathbb R/L\mathbb Z\to\mathbb R^3\)，以弧长定向参数化，复解析密度 \(b(t)\not\equiv0\)，即允许任意复值实解析函数。令 \(\mu=\gamma_*(b\,dt)\)，\(\beta(\omega)=\int e^{-i\omega\cdot y}\,d\mu(y)\)。在曲线的实邻域定义
\[
 F_b(x)=\frac1{2\pi i}\oint_{|\phi-t|=\varepsilon}
        b(\phi)\frac{\cos r(x,\phi)}{r(x,\phi)}\,d\phi,
 \qquad r^2=(x-\gamma(\phi))\cdot(x-\gamma(\phi)) ,
 \quad x\text{ 近 }\gamma(t).                                         \tag{1}
\]
在 \(x=\gamma(t)\) 取 \(r=(\phi-t)(1+O((\phi-t)^2))\)。由紧性取统一小圈，圈上根随 \(x\) 在小邻域内唯一延拓。相邻参数小幅移动时积分圈在无零薄环内变形，分支按对角线一阶项相同。取足够小嵌入管，按最近点选圈再局部固定，得单值齐次解。对角线留数给
\[
 F_b(\gamma(t))=b(t),\qquad
 \nabla F_b(\gamma(t))=b'(t)\gamma'(t)+b(t)\gamma''(t)/2 .                \tag{2}
\]
因为 \(\nabla_x(\cos r/r)=-(x-\gamma(\phi))/r^3+O(1)\)，二阶弦向项正为曲率项。

设 \(W\) 是刚体微分词的任意有限复组合，\(\dagger\) 取形式伴随。则
\[
              \ell_b(W)=\langle\bar\mu,W F_b\rangle
                         =\overline{\ell_b(W^\dagger)}.               \tag{3}
\]
实词时对两点同时施加刚体场，每次一个生成元可转到另一变量并带负号，次序反转。对 \(x=\gamma(t),y=\gamma(t+v)\)，根写成 \(v\) 乘在零附近取一的解析因子，互换点时反号。固定小 \(v\) 后沿参数周期平移积分线，导后的核在统一带内除对角线无奇性。\(v\mapsto-v\) 的留数再给一次负号。换位后的密度为原乘积的系数共轭，用的是 \(\overline{b(\bar z)}\) 的全纯延拓。所得即 (3)，复词由线性。特别 \(\ell_b(1)=\int |b|^2dt>0\)。若 \(\beta=0\)，出射势由 Rellich 在去曲线连通域恒零，与非零密度点局部的 \(-b(t)\log\operatorname{dist}(x,\gamma)/(2\pi)\) 发散矛盾。

## 2　同一密度的构造只用一条二阶读数

设 \(D\) 为任意包住所用曲线的光滑原件，\(F_b\) 的这一支延拓为 \(D\) 内光滑到壁的解。仿照 499 令
\[
         Z=\alpha F_b-C\mu,\qquad Z|_{\partial D}=0 .
\]
这里 \(\alpha\) 起初允许复数。**壁条件使 \(\alpha\) 实。** 写 \(H=\alpha F_b,\ c=C\mu\)。用 \((-\Delta-1)\bar c=\bar\mu\) 得
\[
       \alpha\int|b|^2dt
           =\int_{\partial D}(\bar c\,\partial_n H-H\partial_n\bar c).
\]
右侧在壁上 \(H=c\)，第一项实由内域 Green 公式，第二项实因外域 \(c\) 的出入波振幅分别是 \(\beta(\omega)/(8\pi),\beta(-\omega)/(8\pi)\)，积分能流抵消。该论证不用 \(D\) 缺谱。

以 \(q=\partial_n Z\) 为试验荷。由连续和跳跃，\(S_D^+q=S\mu,\ S_D^-q=H+iJ\mu\)。给定**任意**原纯束 \(p=e^{id\cdot x}\)，令 \(E=S_D^-q-p\)。取
\[
 T=d\cdot\nabla-i,\qquad W=T^\dagger T .
\]
因 \(Tp=0\)，由等效源配对、(3) 及正弦核角谱得
\[
    \Im\int_{\partial D}\bar q\, W E
       =\frac1{16\pi^2}\int_{S^2}|1-d\cdot\omega|^2|\beta(\omega)|^2\,dS_\omega>0.      \tag{4}
\]
故 [497 式 (1)](flux-497.md) 已经失败。一张壁就够，不用完整压缩、第二张壁、频率带或几何形变。试验外场加上同一出射修正后，\(T\) 消去了入射，只剩非零出射通量；零壁列的对应通量却由留数对称性消掉。499 即使把圆扭成无刚体对称的解析结、任意调整密度的角尾，也不能按这个同源构造通过原题。

## 3　不同密度与任意无该原子的有限测度修正

以下论证不再要求曲线。取任意紧支撑复分布 \(\sigma\)，球谱 \(B=\widehat\sigma|_{S^2}\not\equiv0\)，在其支撑附近有齐次解 \(F\) 满足
\(\ell_F(W)=\langle\bar\sigma,WF\rangle=\overline{\ell_F(W^\dagger)}\)。
令 \(H_\nu=\int e^{i\omega\cdot x}d\nu(\omega)\)，其中 \(\nu\) 可为任意有限复测度，允许奇异连续部分及无穷多个原子。

**原子排除。** 若 \(\nu(\{d\})=0,\ c\ne0\)，则 \(F+H_\nu-cp\) 对同一 \(\sigma\) 不可能满足上述伴随等式，特别不可能在支撑附近为零。只用任意阶平移和至多 \(n+2\) 阶旋转，其中 \(n\) 是 \(B\) 在 \(d\) 的消失阶。这里阶数用于提取一个确定排除，不用于计数。

证。减去 \(F\)。在角谱上令
\[
 P=1-d\cdot\omega,\quad M_N=((1+d\cdot\omega)/2)^N,\qquad
 \widehat W_N=P\,R\,M_N ,
\]
其中 \(R\) 是 \(n+2\) 阶旋转词，使 \(R^\dagger(PB)(d)\ne0\)。确有其词，因为 \(P\) 的首项是切平面正二次型，解析 \(B\) 的首项为非零 \(n\) 次式，旋转场张成切空间。多项式乘法由复平移微分实现。对 \(\eta=\nu-c\delta_d\)，所要求的等式为
\[
 \int\overline{\widehat W_N^\dagger B}\,d\eta
                  =\overline{\int\overline{\widehat W_N B}\,d\eta}.      \tag{5}
\]
这是先在平面波上分部积分的角谱转置，亦可先对光滑密度证明，再对固定词作测度弱极限。

左侧 \(\widehat W_N^\dagger B=M_N R^\dagger(PB)\) 一致有界，离 \(d\) 逐点趋零，故积分趋于 \(-c\overline{R^\dagger(PB)(d)}\ne0\)。右侧 \(\widehat W_N B=P R(M_N B)\) 在 \(d\) 为零，离 \(d\) 逐点趋零。关键是它也一致有界，不能把测度当光滑函数微分。记角距为 \(r\)，在小帽内
\[
 |\nabla^j M_N|\le C_j N^{j/2}e^{-a_j N r^2},\quad
 |\nabla^l B|\le C_l r^{(n-l)_+},\qquad P=O(r^2).
\]
第一式由 \(M_N=\exp(N\log\cos^2(r/2))\) 复合求导，一次导含 \(O(r)\)，其余有界，用稍小指数吸收多项式。帽外各固定阶由幂函数直接一致指数衰减。任一乘积项满足 \(j+l\le n+2\)，故 \(j\le2+(n-l)_+\)，界独立于 \(N\)。对全变差用支配收敛，(5) 矛盾。

**两个不同的用途。**

1. 设 \(\operatorname{supp}\sigma\Subset D\)，且 \(\widehat\sigma|_{S^2}=\beta_q\) 为 [497 §1](flux-497.md) 的同一边界荷球谱（以该文等效配对移项），且 \(S_D^-q\) 在源附近为 \(F+H_\nu\)，其中 \(F\) 关于 \(\sigma\) 有上述伴随性。若 \(\nu\) 没有该指定原子，则完整复能流已经不可能。一般体形、真实口袋或高重数不改变局部检验。
2. 如果要求**完整内部匹配**，还可以用一个与试验荷毫无关系的辅助分布 \(\sigma\)。例如令 \(F\) 为另一条内曲线的非零留数 (1)，取该留数自身的测度作 \(\sigma\)。只要在**该曲线的邻域**有 \(S_D^-q=F+H_\nu\) 且 \(\nu(\{d\})=0\)，则该候选无法真实匹配。常数复倍数可吸入辅助密度。此时并未声称试验荷的能流已经失败。

若辅助项甚至是任意整 Helmholtz 解 \(G\)，可在包含支撑的大球内对 \(G\) 重做 [497 §§3–4](flux-497.md) 的读数证明，得到任一具有伴随性的整解恰为 \(\lambda J\sigma\)（\(\lambda\) 实）。所以 \(F+G=p\) 局部成立将迫使 \(G=p-\lambda J\sigma\)。该推论不把局部多值分支擅自延为整解。

**剩余问题。** 未证明一般真壳列的正则内场必有这种分解，尤其不能自行塞入一个带指定原子的修正项再断言矛盾。这里否定了整类从 499 直接跨向纯束的构造，未判原题。下一步在两个未知实相中寻找这种伴随性或可定量的反面。
