# 第 1249 轮附录　不同阶轴谐的公因子核验

[1189 有理权宽](divisor-1189.md) · [极点应用](pole-1249.md)

**来源与范围。** 本附录给出 Zikang Deng [预印本定理 1.1](https://arxiv.org/pdf/2609.22330#page=2) 的项目内核算。三重根、展开积分、限制二进制宽度的路线均来自该文，非本项目原创。这里用 1189 的有理系数极值代替局部域分解，用位和在高低两块直接结算余量。原先只排除整除的 1189 不足以单独支持本轮应用。

取不同正整数 \(m<n\)。记 \(Q_l=P_l(1+2X)\)，\(P_l\) 为 Legendre 多项式。依 [1189 §§一二](divisor-1189.md)，以 \(\nu\) 记有理数中 2 的指数，s 是位和，\(f(x)=x-s(x)=\nu(x!)\) 对非负整数定义。令 \(h_q(F)\) 为 \(\nu([X^i]F)-i/q\) 最小值，\(w_q\) 为极小指标的跨度。两者乘法下相加。对 \(q=1,2,4,\ldots\)，有
\[
 h_q(Q_l)=-f(\lfloor l/q\rfloor),\qquad
 w_q(Q_l)=q\cdot(\lfloor l/q\rfloor\bmod 2).
\]

若有非零共同根，令 F 为其平移后在有理数域的最小多项式。它异于 \(X+1/2\)，且 \(F\mid Q_m,Q_n\)。任意正有理斜率 \(\lambda\) 定义的权 \(\nu(c_i)-i\lambda\) 也有相同宽度可加性。在斜率从负无穷增至正无穷时，最小化指标从 0 增至次数，跳长为各宽度。对 \(Q_m\) 上式各宽度之和已为 m，故 F 的全部跳点只可能来自上表。斜率 1 若出现，则 m 奇，\(X+1/2\) 已用完该宽度，F 不可再用。故有 \(q=2^e\ge2\) 使 \(w_q(F)>0\)。赋值整数性给此宽度至少 q。写
\(m=qM+u,\ n=qN+v\)，余数均在 \([0,q)\)，则 M,N 都奇。

置 \(J=X^{-1}\int_0^X Q_m Q_n\)。由平移 Legendre 方程，原函数在共同根处为零，其导数在那里至少二重零，故 \(F^3\mid J\)。于是
\[
     w_q(J)\ge 3q,\qquad h_q(J)\le h:=-f(M)-f(N).                       \tag{1}
\]
后式只因积分除以正整数不提高任何非零系数的赋值。

据 [DLMF 34.3.19](https://dlmf.nist.gov/34.3.E19) 及 [34.3.5](https://dlmf.nist.gov/34.3.E5)，在乘积展开 \(Q_mQ_n=\sum_{r=0}^m A_r Q_\ell\) 中，设
\[
 a=m-r,\quad b=n-r,\quad \ell=a+b,\quad S=\ell+r,\qquad
 A_r=\frac{2\ell+1}{2S+1}
       \frac{\binom{2a}a\binom{2b}b\binom{2r}r}{\binom{2S}S}.
\]
因而 \(\nu(A_r)=s(a)+s(b)+s(r)-s(S)=f(S)-f(a)-f(b)-f(r)\)。

考察 \(J_i\) 的一个展开项 \(A_r\binom{2i}i\binom{\ell+i}{2i}/(i+1)\)，取 \(0\le i\le\ell\)。只需考虑权重不超过 h 的项，因为取到最小权的系数中至少有一项合格。写
\[
 t=\lfloor r/q\rfloor,\quad L=\lfloor S/q\rfloor,\quad
 i+1=qK+w,\quad 0\le w<q .
\]
将 f 的阶乘计数分成 \(2^j\le q\) 和更大分母。小分母对 \(\nu(A_r)\) 的总贡献 C 非负，恰为 a,b,r 三者相加在低 e 位的进位数（含向上一块的进位）。大分母给
\[
 \nu(A_r)= C+f(L)-f(\lfloor a/q\rfloor)-f(\lfloor b/q\rfloor)-f(t)
       \ge C+ f(L)+ h+ f(t).
\]
这里用 \(\lfloor a/q\rfloor+t\le M,\ \lfloor b/q\rfloor+t\le N\) 和 f 超可加。再用 \(s(i)-\nu(i+1)=s(i+1)-1\)，整个展开项的权至少为
\[
 h-1+1/q + C + f(t)+ f(L)-f(K)
       +\nu\binom{\ell+i}{2i}+s(w)-w/q .                                 \tag{2}
\]
有 \(K\le L\) 当 \(r\ge1\)。若 \(r=0\)，则 \(i+1\le S+1\)，且 \(S+1=q(M+N)+u+v+1\) 不是 \(2q\) 倍数，故仍有 \(\lfloor K/2\rfloor\le\lfloor L/2\rfloor\)。于是 \(f(L)-f(K)\ge0\)，等号必须有这两个半整数下取整相等。末项 \(s(w)-w/q\) 非负。所以权不超过 h 迫使 (2) 中所有非负整数余项为零。

由此 \(t=0,1\) 之一，且 a,b,r 的低 e 位两两不重叠。令其低位块为 \(a_0,b_0,r_0\)，则 \(r_0\) 恰为 u 与 v 的逐位交，唯一确定。故各合格 r 的最大差至多 q。写 \(H=M+N-2t\) 为偶数，则
\[
 \ell=qH+a_0+b_0,\quad S=qH+qt+a_0+b_0+r_0,\quad
 \lfloor (i+1)/(2q)\rfloor=\lfloor S/(2q)\rfloor=H/2 .
\]
所以 \(\ell-i\le q\)。等号只能在 \(i=qH-1,\ a_0+b_0=q-1\) 出现。但此时 \(2i=2qH-2\) 与 \(\ell-i=q\) 相加在模 \(2q\) 意义下进位，违背二项式赋值为零。故 \(0\le\ell-i\le q-1\)。全部合格 i 的跨度最多 \(2q+q-1\)，与 (1) 冲突。

结论为 \(P_m,P_n\) 不共享非零复根。特别，对不同奇数阶 m,n，轴谐
\[
        Z_m(\rho,z)=(z^2+\rho^2)^{m/2}
                    P_m(z/\sqrt{z^2+\rho^2})
\]
与 \(Z_n\) 各除去 z 后的齐次式在复射影直线上没有共同零点。零根简单，且在 \(z^2+\rho^2=0\) 的非零向量处只有最高次的 z 幂留存，其系数非零。该结论允许分析任意低阶扰动后的两多项式。

