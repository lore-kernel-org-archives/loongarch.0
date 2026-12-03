Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302611;
	b=yFSAhV1H/XW5DDIm1FIAJFuqzD9ix4HUQOMZ9tdvkQ/mMOJVlv727aRCJa1yDoVu63Cy
	 0Zclk5hnfHR3EKxZ+++RWZMhMYaa9LSzwfkXTljpxqQ4WY4FX6QkuJ+RGMYHf+SHxm4ET
	 etzUNR/sAXqusKmfRruBWd0a1oiRert0F6Y6HPa3EvukLlrvQTp7X0os68BdBZuu8AjYF
	 hH+oNbtkCb0zl7AO/c+vV3e4htA0VrbRUxq1mUwtS7/t1/BPQImdbxdIvNITz3a0C4ID5
	 T9HYGod2FewB391avAm5b0hiVGHrpf2H+UBkeO5ZjWtbRdc6QplAR9Sw4PqOqLEJsqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302611;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1+QducRWxPuICWw2yOo+erzBcQc3eo8p2zD3poVzhd8=;
	b=acYw80Skyvvb6KjmmRNySqd9L3JA1WAmwHcdAWbKHCz/g/Tok+tRGCYV/TfYv54SvZKg
	 XkwaUnS6hpKPIoGUe+S0bik7CACrwIPyRuXe3mTSQ1JFfRS+b6t/0WEveOuUV/th/cbVh
	 mRuloU16ne8F87gn+cQlkCtkE0P01bXkPlIkjeGFYuVPsS1MxdiQsld+CRTTm0tHiMNlb
	 NSaZaVlB0pIeVhWPLmEaBCAB5fX3IdWUGslw6cZlPNmT6VuDztJhazftprpExfCwtjyRJ
	 FxxF6L2MF6qCzgvPnI5+cOr6lIqgJ9pv5J0tNY0r3zvIK4UsBtkk5ZHeTortEJgkfgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFdBwJXq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAD7606A32C
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 12:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFdBwJXq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAE7F1F00893
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 12:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302610;
	bh=1+QducRWxPuICWw2yOo+erzBcQc3eo8p2zD3poVzhd8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LFdBwJXqQOyMp058uxXMh2wcqWJWuX+rKTyHQEre9DJIy3fEQNye4qK2h9Bm9IyJV
	 j/YLGiGwQZJKJzO82sjK5PMTBr9xe9K8+TSyMnmm8JV48TDeurfEyaPaMyaKfircAq
	 tS2ftMN+QGW68NQnfeAguxiQXlOCwP04MMCEDyoVyuZ1oeNSXYnKHT5Tc7zEK/yToE
	 M38HIS+Ha7FOu81qPOi3+fD18JrvYT0qaAkSZZfQn+c4oSyoibfmWoE1YGBJmMaFC8
	 I67Z22oatO+q/4T1qQ9IKtuJPy+1InUBi1cEz54K7LBJi3F7I+H+MVXyH4vXlOaxLW
	 MDncs5kNCE0pg==
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso14143056a12.1
        for <loongarch@lists.linux.dev>; Thu, 03 Dec 2026 04:56:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHHC/Q+CiFbDAL7bCODFOY1Kmcz4S96qVXKubmyYBm93PmrljSJ0JqV6xEPUYCqIvj2L4VzJo1Lfew=@lists.linux.dev
X-Gm-Message-State: APuU4Z+SYJfB2/J2C2Ns10Rpr1OSJb5oKyExzOxgty0ttViTu/EACFKu
	bLGfX5UoEmcxWZlwHzmuJsHO/ZYNexJ+5ywevtGhkNZvTwHAPs/bm8y/4GXtEy8/krRpTUpJVs4
	+pz8MfBUUdnAxqo4CIsfYp0DW/EjK43Y=
X-Received: by 2002:a05:6402:2105:b0:6b8:7e86:3eb0 with SMTP id
 4fb4d7f45d1cf-6ba37ec50b2mr28632025a12.40.1796302609476; Thu, 03 Dec 2026
 04:56:49 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <PSAPR03MB5640B343B6FB08C5B15BE2E2D94F2@PSAPR03MB5640.apcprd03.prod.outlook.com>
In-Reply-To: <PSAPR03MB5640B343B6FB08C5B15BE2E2D94F2@PSAPR03MB5640.apcprd03.prod.outlook.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 3 Dec 2026 20:56:26 +0800
X-Gmail-Original-Message-ID: <CAAhV-H76=ubsy+XPz04yNTnR4agkTmnCz6EZD5fFgdtWQzryvA@mail.gmail.com>
X-Gm-Features: Aa3M54r69E3yA6rbQo3iwSfo6VAf8sd_TJNwRu-KlIwMwdWj38eiITvyvuM4l3g
Message-ID: <CAAhV-H76=ubsy+XPz04yNTnR4agkTmnCz6EZD5fFgdtWQzryvA@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: Mask FCSR Cause bits against Enable bits in do_fpe()
To: Shirong Qu <qc_n3ep@outlook.com>
Cc: WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.


Huacai

On Mon, Nov 30, 2026 at 4:31=E2=80=AFAM Shirong Qu <qc_n3ep@outlook.com> wr=
ote:
>
> force_fcsr_sig() expects its fcsr argument to contain only Cause bits
> that are enabled in FCSR0, as documented in the comment right above it.
> However, do_fpe() clears FCSR0 using mask_fcsr_x(fcsr) and then passes
> the raw unmasked fcsr to process_fpemu_return() and force_fcsr_sig().
>
> Per the LoongArch Reference Manual (Volume 1, Section 3.1.3.3,
> "Floating-point Control and Status Register", and Section 3.1.4,
> "Floating-Point Exceptions"), FPU instructions update the Cause field in
> FCSR0 for all exceptions raised by the last operation regardless of the
> Enables field, and trigger an FPE trap when any Cause bit and its
> corresponding Enable bit are both 1.
>
> Because force_fcsr_sig() checks Cause bits in fixed priority order, an
> unmasked higher-priority Cause bit can shadow the enabled exception that
> actually triggered the trap. For example, enabling only Inexact
> (FPU_CSR_INE_E) and executing DBL_MAX * 2.0 sets both Cause.O and
> Cause.I, causing force_fcsr_sig() to report FPE_FLTOVF instead of
> FPE_FLTRES.
>
> Save mask_fcsr_x(fcsr) in a local variable and pass it to
> process_fpemu_return() so SIGFPE si_code is selected only from enabled
> Cause bits.
>
> Cc: stable@vger.kernel.org
> Fixes: 0603839b18f4 ("LoongArch: Add exception/interrupt handling")
> Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
> ---
> Tested on QEMU loongarch64 (virt) with a standalone user-space test that
> enables only FPU_CSR_INE_E and evaluates DBL_MAX * 2.0: si_code changes
> from FPE_FLTOVF (4) before this patch to FPE_FLTRES (6) after this patch.
>
> AI assistance (Gemini) was used to help investigate the issue, draft the
> patch and changelog, and build the QEMU test harness; the author reviewed
> all changes and verified the test results.
>
>  arch/loongarch/kernel/traps.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.=
c
> index 20ce2c8d77a1..160d9c19d540 100644
> --- a/arch/loongarch/kernel/traps.c
> +++ b/arch/loongarch/kernel/traps.c
> @@ -516,6 +516,7 @@ static int process_fpemu_return(int sig, void __user =
*fault_addr, unsigned long
>  asmlinkage void noinstr do_fpe(struct pt_regs *regs, unsigned long fcsr)
>  {
>         int sig;
> +       unsigned long cause;
>         void __user *fault_addr;
>         irqentry_state_t state =3D irqentry_enter(regs);
>
> @@ -524,7 +525,8 @@ asmlinkage void noinstr do_fpe(struct pt_regs *regs, =
unsigned long fcsr)
>                 goto out;
>
>         /* Clear FCSR.Cause before enabling interrupts */
> -       write_fcsr(LOONGARCH_FCSR0, fcsr & ~mask_fcsr_x(fcsr));
> +       cause =3D mask_fcsr_x(fcsr);
> +       write_fcsr(LOONGARCH_FCSR0, fcsr & ~cause);
>         local_irq_enable();
>
>         die_if_kernel("FP exception in kernel code", regs);
> @@ -533,7 +535,7 @@ asmlinkage void noinstr do_fpe(struct pt_regs *regs, =
unsigned long fcsr)
>         fault_addr =3D (void __user *) regs->csr_era;
>
>         /* Send a signal if required.  */
> -       process_fpemu_return(sig, fault_addr, fcsr);
> +       process_fpemu_return(sig, fault_addr, cause);
>
>  out:
>         local_irq_disable();
>
> base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
> --
> 2.56.1
>
>
