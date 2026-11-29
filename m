Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924833;
	b=tXbYKyy1tRLSuRle7RmeK3Ah9uSfrfG/VtDWRN+vk1P4TGoPW7/SZt7LqA2GLMl1MDwM
	 OOpH1insMO8up3leNYaFW4pQNGeT4rTs/Pif7NlXUKN02qN1nObc5VYMEFYtFCzhANI6x
	 4x1sMbCqliCSZltl30ApGbQzODWEaDaXT8oJ4k3OZxtVCwdbL2IMWrb3hfanBS9tbOMWe
	 wdbzVQ2e96EwDXCmTJpQZ7UMOmoDTWAFMbzVPJZwmNKqPRRemcAvwB6hiHqMK+/5evIOA
	 tX5vj+gugRiU0d7nxuGu46sc0SOIQAu9tnGvsFQi7ZA9oG1KDoyymZibCxjrjTP3F2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924833;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yxNLiFVNkzeMyqW0iVUV6ORBHnpyG2G34iAt9ariCFA=;
	b=5tnltyHnfATIxd5wn+gSLi3om5aJYragJtcRwvapIdPGC8oqQedXa3OMh4/hXVfJTr/S
	 UrA75EYxUV0jWVgdo/JgdtxK1nEV6gd4br+wMjt06dYj0FGXU9FG/5r6Q1Ckt5gInO/MK
	 q0N9vv8p0mToP3zXaxT+F/ey5areds7iZX62X3HMHk1caFY/ED9TUphuroxu6zFH1sEFP
	 YY7827Y6yqnCroJ49Ht2eeeM2cZ99T8S09rEx99223GFvUy/91WdBOjcV2+LzVcSa8Slu
	 fnFwFzJkSe8Z/owUg1h0InyGSbqnqeqh+GZfbnmJ9srQhzG89ZQMJa4blM4vIAOZ6Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaF0uYhN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11B4606A32C
	for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 04:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaF0uYhN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE3801F00896
	for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 04:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795924832;
	bh=yxNLiFVNkzeMyqW0iVUV6ORBHnpyG2G34iAt9ariCFA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kaF0uYhNN09NZ70iZwj7sEy1AxdyY44kvKuX8/n+hQoEHMq73KvAUMeeAoh0VLoB7
	 r0EgocXFmo+grYV0PFzaLmOft/NbLqWuMZVSKbSCQ9OXDFjw7jJV06iBKQm+mkYS5C
	 dJ9c27kIi5qCni8a/yQ5nQGkaaQXQ5kbT/H3BCN1eQNrTih6zafdYzvVl4eDHsT5+m
	 2gcBtPiMqdasJRMh6E1WXtd9yyK6RcIu8CPctTU4bmbAJxNKgzikGE63iZC2Yq+8EQ
	 fAWdxVn57ZsMZr6fdGVz7UElGU8VFXG7bqIMp6SHmGtIKWero5Ilmuu5eItm2aXcz0
	 kWYVfNAbm2x7Q==
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so12393850a12.3
        for <loongarch@lists.linux.dev>; Sat, 28 Nov 2026 20:00:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGiAwx2sOYtugRxlTs9qBHzEL2dskedOUZ0zounVUla3pnKR0sXcKxhkAxJwUtTmYLtKAbinRYKeVs=@lists.linux.dev
X-Gm-Message-State: APuU4Z8J/nObcAOe2CLPDHMQHNOdWUyCyAQ/MfQDu1u8cvXR6BQ/Hv5s
	Kyg6yrQcKJTvMCZgSX9k361AClFRyb4QTPuMdxFx4Td8RPTA91oxGgKXIgsSOJLx7l+hfxeZx/a
	pu0XAIJ+c0zlihnz1gADHhf3i+/41GJo=
X-Received: by 2002:a05:6402:2743:b0:6b4:be3f:51b3 with SMTP id
 4fb4d7f45d1cf-6ba37d17d1dmr21901993a12.12.1795924831262; Sat, 28 Nov 2026
 20:00:31 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com> <20261127185822.158216-9-mathieu.desnoyers@efficios.com>
In-Reply-To: <20261127185822.158216-9-mathieu.desnoyers@efficios.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Sun, 29 Nov 2026 12:00:20 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7b5trXwZX6tUMz3DbMAS+vz9xKr0M5Hz0PQc1VsN9vLw@mail.gmail.com>
X-Gm-Features: Aa3M54o4Zq9npb0iBNoXHu8ZHno3gofIwTJYAceSYhyQIfrOZ__n313wCNzJM-s
Message-ID: <CAAhV-H7b5trXwZX6tUMz3DbMAS+vz9xKr0M5Hz0PQc1VsN9vLw@mail.gmail.com>
Subject: Re: [PATCH v2 08/16] LoongArch: membarrier: Add full memory barrier
 in switch_mm()
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	WANG Xuerui <kernel@xen0n.name>, "Paul E. McKenney" <paulmck@kernel.org>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Mathieu,

On Sat, Nov 28, 2026 at 2:58=E2=80=AFAM Mathieu Desnoyers
<mathieu.desnoyers@efficios.com> wrote:
>
> The expedited membarrier commands need a full memory barrier after
> the scheduler stores to rq->curr, before the CPU returns to
> user-space. membarrier() skips the IPI to a CPU which it sees running
> another mm. This barrier orders the user-space accesses of the
> incoming thread after that check. See scenario (A) in
> kernel/sched/membarrier.c.
>
> LoongArch has no dedicated barrier. It used to get it from
> spin_unlock() in finish_lock_switch(), which was a full barrier
> ("dbar 0").
>
> This is no longer true. Commit e031a5f3f1ed ("LoongArch: Support dbar
> with different hints") made smp_store_release() an ordering barrier
> ("dbar 0b10010"). It does not order a previous store with a following
> load. That commit kept a full barrier in queued_spin_unlock(). Commit
> 9c68ece8b2a5 ("LoongArch: Define the __io_aw() hook as mmiowb()") then
> removed it.
>
> Nothing else is a full barrier on a switch between two user
> processes. switch_mm_irqs_off() writes CSRs and sets a bit in the mm
> cpumask with a plain "amor". finish_task() uses smp_store_release().
>
> The LoongArch manual lists the instructions which order memory
> accesses: DBAR, IBAR, the AM*_DB instructions and LL/SC pairs. A CSR
> write and ERTN are not among them.
First of all, thank you for your patch. But after consulting with the
chip designer, I found this patch is unnecessary.

LoongArch doesn't ensure every CSR write imply a full memory barrier,
but it protects all hazards by hardware. This means part of CSR write
imply a "dbar 0", and CRMD, EUEN, EBASE, ASID, PGDH, PGDL are all
included.

>
> This was found by reading the code and the architecture manual. On
> Loongson-3A6000 or newer, a thread which is scheduled in would run
> user-space code without the barrier which membarrier promised to the
> caller. User-space would see a memory ordering failure: the caller of
> an expedited membarrier command would miss a recent store of that
> thread. Older processors treat every dbar hint as "dbar 0" and are not
> affected.
>
> Do as powerpc and riscv: add membarrier_arch_switch_mm() and call it
> from switch_mm_irqs_off() when the mm changes. It issues smp_mb()
> only when the next mm registered for an expedited command.
Another question:
You said smp_store_release() is not enough, but smp_store_release() is
the same as smp_mb(), and this patch uses smp_mb(). Why?


Huacai

>
> Compile-tested only.
>
> Fixes: 9c68ece8b2a5 ("LoongArch: Define the __io_aw() hook as mmiowb()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> ---
>  arch/loongarch/Kconfig                   |  1 +
>  arch/loongarch/include/asm/membarrier.h  | 33 ++++++++++++++++++++++++
>  arch/loongarch/include/asm/mmu_context.h |  4 +++
>  3 files changed, 38 insertions(+)
>  create mode 100644 arch/loongarch/include/asm/membarrier.h
>
> diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
> index b5ed4881d3c0..be6e7545d646 100644
> --- a/arch/loongarch/Kconfig
> +++ b/arch/loongarch/Kconfig
> @@ -22,6 +22,7 @@ config LOONGARCH
>         select ARCH_HAS_FORTIFY_SOURCE
>         select ARCH_HAS_KCOV
>         select ARCH_HAS_KERNEL_FPU_SUPPORT if 64BIT && CPU_HAS_FPU
> +       select ARCH_HAS_MEMBARRIER_CALLBACKS
>         select ARCH_HAS_NMI_SAFE_THIS_CPU_OPS
>         select ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
>         select ARCH_HAS_PREEMPT_LAZY
> diff --git a/arch/loongarch/include/asm/membarrier.h b/arch/loongarch/inc=
lude/asm/membarrier.h
> new file mode 100644
> index 000000000000..1789f878821f
> --- /dev/null
> +++ b/arch/loongarch/include/asm/membarrier.h
> @@ -0,0 +1,33 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +#ifndef _ASM_LOONGARCH_MEMBARRIER_H
> +#define _ASM_LOONGARCH_MEMBARRIER_H
> +
> +static inline void membarrier_arch_switch_mm(struct mm_struct *prev,
> +                                            struct mm_struct *next,
> +                                            struct task_struct *tsk)
> +{
> +       /*
> +        * Only need the full barrier when switching between processes.
> +        * Barrier when switching from kernel to userspace is not
> +        * required here, given that it is implied by mmdrop(). Barrier
> +        * when switching from userspace to kernel is not needed after
> +        * store to rq->curr.
> +        */
> +       if (IS_ENABLED(CONFIG_SMP) &&
> +           likely(!(atomic_read(&next->membarrier_state) &
> +                    (MEMBARRIER_STATE_PRIVATE_EXPEDITED |
> +                     MEMBARRIER_STATE_GLOBAL_EXPEDITED))))
> +               return;
> +
> +       /*
> +        * The membarrier system call requires a full memory barrier
> +        * after storing to rq->curr, before going back to user-space.
> +        *
> +        * Nothing else provides it on this path. spin_unlock() and
> +        * smp_store_release() are ordering barriers ("dbar 0b10010"):
> +        * they do not order a previous store with a following load.
> +        */
> +       smp_mb();
> +}
> +
> +#endif /* _ASM_LOONGARCH_MEMBARRIER_H */
> diff --git a/arch/loongarch/include/asm/mmu_context.h b/arch/loongarch/in=
clude/asm/mmu_context.h
> index 304363bd3935..dba62dd7a131 100644
> --- a/arch/loongarch/include/asm/mmu_context.h
> +++ b/arch/loongarch/include/asm/mmu_context.h
> @@ -9,6 +9,7 @@
>
>  #include <linux/errno.h>
>  #include <linux/sched.h>
> +#include <linux/sched/mm.h>
>  #include <linux/mm_types.h>
>  #include <linux/smp.h>
>  #include <linux/slab.h>
> @@ -91,6 +92,9 @@ static inline void switch_mm_irqs_off(struct mm_struct =
*prev, struct mm_struct *
>         bool need_flush =3D false;
>         unsigned int cpu =3D smp_processor_id();
>
> +       if (prev !=3D next)
> +               membarrier_arch_switch_mm(prev, next, tsk);
> +
>         /* Check if our ASID is of an older version and thus invalid */
>         if (!asid_valid(next, cpu))
>                 get_new_mmu_context(next, cpu, &need_flush);
> --
> 2.47.3
>
>
