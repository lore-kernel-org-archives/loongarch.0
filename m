Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879194;
	b=yHFOmeZO4T8xWJOeMM3Rt46jDS27m+ZV2r3HGmPmNZhrgMbJllAQ0Tzp3xjpv2M1EBVz
	 BPeEL27wyjvizSUgh29SKLJu8XKeXdvPFl52kjSkimuQdrihTrJXJMVPJSvJE06rhx30M
	 Ksucp4XYzVT7X0KjDkIbT1BjvXoFf28VEG6O69bPN/zUD9gVf5UWjI1jj+4i0KsSY6Nns
	 LVAGNBx920vmv5ZqeqX80YF0/3X3ZF8ohkGWERkDmzoHIuFrQxwkSJvU0Ph8JA4gWoiod
	 pTi8m+0DMhY+eIlyyqXxD6j/j2fLYNf68+G417vhvQjgW5CYZiKJFry2pqN5NaT01DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879194;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gaAx7X2cinVz3fhlyJdccA/Px7Dp+BMBfAGCm4AYS0k=;
	b=iqmJLMgOYA/3UmBbELybw4fFpaAh0yjRUJSMESHuawOh63JRkZuxk2uGjZ7F9pkxQc/p
	 cUBriP8DasSKyowRlBwQuGpuPnzX7L1BP7yqzZFp/sW8m6Y+EyAjjzF2PXeRJ+pNqi5zl
	 I8UA3UKVekyw7DwxrXzQC8LkCqC935haMeSWX5unx5sfLI4j5bWhsYfor3ENbqPA8Khi3
	 qFlYifq512iJrcUxos1+tjQNRFRyaaS0jDjlqN+pzyIBOTcchhdyspVeugfS8Pyikue8W
	 Z5nPzQyPQTF3kf1N2WPsQEznzhz25sEslvLV42rkaxNNXXK2rMOWqJ105KaNoxc80UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaxgc5vN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A3C606A330
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 05:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaxgc5vN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED4FE1F0092B
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 05:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796879194;
	bh=gaAx7X2cinVz3fhlyJdccA/Px7Dp+BMBfAGCm4AYS0k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oaxgc5vNRAqsOu2hSjwd1erTKtafBCXeKE6VGgHVKCRxtWvvq8rjVM3MP5GTIIUqX
	 CKjPW/qzDYDWjv+4XpSMJyPDrkZhIs+fZ3zmI/RYSZYMe3+Pim0PaaN7tzvXp4xwSM
	 5sQqOtFYeM/sDUbbr1Qf8fukyd0OTYjD3aile/SwC34eXhTjXtfV0kEW9qe2bZWWvV
	 DOJ7OW9uHEzyyOSraoy4Jr1nZY8AyB4Llz76wHKWkCvX4jJ77Ev96ijKv7Hzr0Y9cj
	 F0T44Ue4XqOjUTOMFry0kUwNAET8Yz7l51VZXcUZRS4Wzdg2dUa+8PGuf9aL70LY+c
	 qKTddLd0nEt7g==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so1985161a12.0
        for <loongarch@lists.linux.dev>; Wed, 09 Dec 2026 21:06:33 -0800 (PST)
X-Gm-Message-State: AB4q+uHB9IyVUizo0CKlAw3RIj2BlM8+X9xUS913gf1Lee/Zy4Mr2OTp
	1LGT4nXPH2r6pLKxe0gm/OEHU+aaIYEPAL41nmzsF5rSZlb8iXj9NafMYMwL4GexNgQsvzUix19
	BRyR1klIBmpOASkrATyfLlf/mUv8yCg4=
X-Received: by 2002:a05:6402:2115:b0:6bb:579a:c53f with SMTP id
 4fb4d7f45d1cf-6be65f9e094mr2724734a12.18.1796879192637; Wed, 09 Dec 2026
 21:06:32 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202013328.23122-1-yangtiezhu@loongson.cn>
In-Reply-To: <20261202013328.23122-1-yangtiezhu@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 10 Dec 2026 13:06:25 +0800
X-Gmail-Original-Message-ID: <CAAhV-H5TGDH=nnt5gGv_UTcJ7BvOG_xnxngr9mF=GOcR9si0Ag@mail.gmail.com>
X-Gm-Features: Aa3M54opacZ8URUgCyOX-0ylQVTlfvDrxRQjh0TpCWptDupKHzQAbN4eieuMRHM
Message-ID: <CAAhV-H5TGDH=nnt5gGv_UTcJ7BvOG_xnxngr9mF=GOcR9si0Ag@mail.gmail.com>
Subject: Re: [PATCH v2] LoongArch: Show AVEC interrupts in /proc/interrupts
To: Tiezhu Yang <yangtiezhu@loongson.cn>
Cc: loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Tiezhu,

On Wed, Dec 2, 2026 at 9:33=E2=80=AFAM Tiezhu Yang <yangtiezhu@loongson.cn>=
 wrote:
>
> Currently, AVEC (Advanced Vector Interrupt) shares the "PCH-" MSI
> parent domain prefix with legacy PCH-MSI controllers, making it
> difficult for userspace to tell whether AVEC is actually enabled
> by firmware and active on the system, or to observe per-CPU AVEC
> interrupt distribution.
>
> Add CSR_ESTAT_MSGINT, track per-CPU avec_irqs in do_vint(), and
> display the AVEC line in /proc/interrupts if cpu_has_avecint is
> enabled.
Entries listed in /proc/interrupts are "interrupt sources", in other
word, "interrupts for end users (devices)", not "interrupts for a
specific irqchip".

Your real goal is to distinguish AVEC platform and non-AVEC platform,
I think you can simply check the number of "IPI3:   ....  Clear vector
interrupts" on your machine.

Huacai

>
> Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
> ---
> Using ECFGF(INT_AVEC) to check regs->csr_estat is a bit confusing,
> since ECFGF_* macros are defined for CSR_ECFG (where bits 15:13
> are reserved), whereas bit 14 in CSR_ESTAT is the MsgInt status
> bit according to the LoongArch architecture manual. Thus, define
> and use CSR_ESTAT_MSGINT instead of ECFGF(INT_AVEC).
>
>  arch/loongarch/include/asm/hardirq.h   | 1 +
>  arch/loongarch/include/asm/loongarch.h | 2 ++
>  arch/loongarch/kernel/irq.c            | 8 ++++++++
>  arch/loongarch/kernel/traps.c          | 3 +++
>  4 files changed, 14 insertions(+)
>
> diff --git a/arch/loongarch/include/asm/hardirq.h b/arch/loongarch/includ=
e/asm/hardirq.h
> index 10da8d6961cb..e6152d2044e7 100644
> --- a/arch/loongarch/include/asm/hardirq.h
> +++ b/arch/loongarch/include/asm/hardirq.h
> @@ -24,6 +24,7 @@ enum ipi_msg_type {
>  typedef struct {
>         unsigned int ipi_irqs[NR_IPI];
>         unsigned int __softirq_pending;
> +       unsigned int avec_irqs;
>         atomic_t message ____cacheline_aligned_in_smp;
>  } ____cacheline_aligned irq_cpustat_t;
>
> diff --git a/arch/loongarch/include/asm/loongarch.h b/arch/loongarch/incl=
ude/asm/loongarch.h
> index b26d0e1b2634..8e227fbbf0f8 100644
> --- a/arch/loongarch/include/asm/loongarch.h
> +++ b/arch/loongarch/include/asm/loongarch.h
> @@ -273,6 +273,8 @@
>  #define  CSR_ESTAT_EXC_SHIFT           16
>  #define  CSR_ESTAT_EXC_WIDTH           6
>  #define  CSR_ESTAT_EXC                 (_ULCAST_(0x3f) << CSR_ESTAT_EXC_=
SHIFT)
> +#define  CSR_ESTAT_MSGINT_SHIFT                14
> +#define  CSR_ESTAT_MSGINT              (_ULCAST_(1) << CSR_ESTAT_MSGINT_=
SHIFT)
>  #define  CSR_ESTAT_IS_SHIFT            0
>  #define  CSR_ESTAT_IS_WIDTH            15
>  #define  CSR_ESTAT_IS                  (_ULCAST_(0x7fff) << CSR_ESTAT_IS=
_SHIFT)
> diff --git a/arch/loongarch/kernel/irq.c b/arch/loongarch/kernel/irq.c
> index 29e0f2baaa8c..c250d1601e75 100644
> --- a/arch/loongarch/kernel/irq.c
> +++ b/arch/loongarch/kernel/irq.c
> @@ -47,9 +47,17 @@ asmlinkage void spurious_interrupt(void)
>
>  int arch_show_interrupts(struct seq_file *p, int prec)
>  {
> +       unsigned int cpu;
> +
>  #ifdef CONFIG_SMP
>         show_ipi_list(p, prec);
>  #endif
> +       if (cpu_has_avecint) {
> +               seq_printf(p, "%*s:", prec, "AVEC");
> +               for_each_online_cpu(cpu)
> +                       seq_put_decimal_ull_width(p, " ", per_cpu(irq_sta=
t, cpu).avec_irqs, 10);
> +               seq_puts(p, " LoongArch  Advanced Vector Interrupts\n");
> +       }
>         seq_printf(p, "%*s: %10u\n", prec, "ERR", atomic_read(&irq_err_co=
unt));
>         return 0;
>  }
> diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.=
c
> index 20ce2c8d77a1..6cdf7ae5cc5e 100644
> --- a/arch/loongarch/kernel/traps.c
> +++ b/arch/loongarch/kernel/traps.c
> @@ -1113,6 +1113,9 @@ asmlinkage void noinstr do_vint(struct pt_regs *reg=
s, unsigned long sp)
>         register unsigned long stack;
>         irqentry_state_t state =3D irqentry_enter(regs);
>
> +       if (regs->csr_estat & CSR_ESTAT_MSGINT)
> +               __this_cpu_inc(irq_stat.avec_irqs);
> +
>         cpu =3D smp_processor_id();
>
>         if (on_irq_stack(cpu, sp))
> --
> 2.42.0
>
>
