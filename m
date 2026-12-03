Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300535;
	b=XtR/kJCyhAAXTAbrjwg2xIM+4WriOYwpNMTO7ZAKnaTepRvkdnsmNp8XVsOdiLUVQFOz
	 A73Oh6CQCtQTrqIxZOsB81OsIxlj6zThApOHZYl3vvIS7GkaaAlSoZeAS44JoECapbgmJ
	 O6YTvwswK+kVhMBNyFbflbQ78RWNTNscBTRu/LeC8UN6nvPr/+Y33RQxM1VUTM1SAwJGk
	 /d5aJD04lTAD2VuLhXjMd53u+15kgt3YHnAcKDOGlMhBVhUv0ptXX8InpMA9O9doZ6k3V
	 g3dRo3zbCziFvWLYyuwGf5CWc5r7WtcevcEayEEg36rE63eGLbYMrpOcsv/sjDkv1eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300535;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kapEMv/N60t7N+XFRrwOp7TQeZ30YBtEbU2NXEElW+Q=;
	b=s0ol83bkQPsj9SdaIU0eidY3ee5Ku5rOPQO471DM+NNLpXtbZcH9PZ5g36qmMt+nkzkE
	 8cZ5B7iCnWcWlE9apQhp20UCudU8M3/G/iMmg64QqWmLN/npSeERU4gNGkSJSoiuSsTQM
	 5ktPhGnMFot0+1NB0aAPNu2pmf82V8zWVk03F3IEjcE6XTxtgONZ/FuhhYzIMP42nmwoz
	 9/t9vy6Sprqovyvlj9QClGnD9PskqdJPdhLhoj8qrk1bm2hX8qKVTLI36E00zYTgoRSMV
	 gJU6vBvJHwq7Cy0zfKmJxJQ41q7kP0btCgkt8rPoGhToIpGr8SqL+r8FGnT5nHIm6Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4PxOi31;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA45606A69D
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 12:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4PxOi31
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9DD71F00899
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 12:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300534;
	bh=kapEMv/N60t7N+XFRrwOp7TQeZ30YBtEbU2NXEElW+Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Z4PxOi31KXoVYecOlUZ0K8wBkMps5wvneCiU7Z1fft+QwRZ9/v+rR2I2D24U9FIVa
	 e7TxmztzH5HgeEImbNknDK36+m0bGOlYZTnq41JPfZdoeD0xTbDI4glQagvytxR4kP
	 Sdp6uoNTVHZo5vmBgG+CmEpvnl9dN4OMMR6RsmMV3x9RpCmhLFR7Ma0ZQdUgURDvER
	 OQIdjY09VamBLrIhlLpKRVHwz1BulmbLp8H4Aq17ChLqzGO9UmrlKJvZgaJ4DwwuFl
	 7sev58u0M70KS/2eN+Gr3gKMKjLSV9wZSRVD+x+PXAF87c/VMJmDftPVvm3pk/6lE3
	 /S65Z53j1vODQ==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so16344544a12.0
        for <loongarch@lists.linux.dev>; Thu, 03 Dec 2026 04:22:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGwC+jBKuRssaz38iHWQLEPqY0Qssgek6TQvrKXQrdrqWxTdKuVJgswQADcDt69e7QJDvjn3QKKggo=@lists.linux.dev
X-Gm-Message-State: APuU4Z8v5lp2EQG3AQTdw9h6I8vMSt+ibf/qhkZIKAY6vgTJQV8Im3ft
	UkSdBGStPUl2JSggGqma6lSva+a5NWuqg76OILkZj4y1pOLiewkl41ebIblpTXSBZ3vGSt3MGWM
	8wJIG92krlV0thN2tOeRdTs1mjkTGUNg=
X-Received: by 2002:aa7:d407:0:b0:6b7:1d67:eeec with SMTP id
 4fb4d7f45d1cf-6ba37d5bf15mr23503144a12.14.1796300533526; Thu, 03 Dec 2026
 04:22:13 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203012908.27076-1-yangtiezhu@loongson.cn>
In-Reply-To: <20261203012908.27076-1-yangtiezhu@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 3 Dec 2026 20:22:00 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6DrO2pESDGLrkjwMGHFst1Wixme=QYp6pPvN5aJZkNyA@mail.gmail.com>
X-Gm-Features: Aa3M54pSCW0UB5xuPdBQxbLHbN-mUrGsyeCT1hqkiZ_zJAjODQygVi3WCkr_eSw
Message-ID: <CAAhV-H6DrO2pESDGLrkjwMGHFst1Wixme=QYp6pPvN5aJZkNyA@mail.gmail.com>
Subject: Re: [PATCH v2] LoongArch: Call fixup_exception() for unaligned accesses
To: Tiezhu Yang <yangtiezhu@loongson.cn>
Cc: George Guo <guodongtai@kylinos.cn>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.


Huacai

On Thu, Dec 3, 2026 at 9:29=E2=80=AFAM Tiezhu Yang <yangtiezhu@loongson.cn>=
 wrote:
>
> On LoongArch, atomic memory instructions (AM*) require natural
> alignment and always raise EXCCODE_ALE when given an unaligned
> address, whereas unaligned regular loads and stores are either
> handled in hardware or emulated in software.
>
> Consult fixup_exception() on the failure paths of do_ale() and
> emulate_load_store_insn() so that registered exception handlers
> can catch and recover from unaligned access faults.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/bpf/sashiko-outbox-243049@kernel.org/
> Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
> Reviewed-by: George Guo <guodongtai@kylinos.cn>
> Tested-by: George Guo <guodongtai@kylinos.cn>
> ---
> v2: Fix the email address in Reported-by tag, also add
>     Reviewed-by and Tested-by tags, no code changes.
>
>  arch/loongarch/kernel/traps.c     | 12 ++++++++----
>  arch/loongarch/kernel/unaligned.c |  4 ++++
>  2 files changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.=
c
> index 20ce2c8d77a1..906ef7a57343 100644
> --- a/arch/loongarch/kernel/traps.c
> +++ b/arch/loongarch/kernel/traps.c
> @@ -564,8 +564,10 @@ asmlinkage void noinstr do_ale(struct pt_regs *regs)
>         irqentry_state_t state =3D irqentry_enter(regs);
>
>  #ifndef CONFIG_ARCH_STRICT_ALIGN
> -       die_if_kernel("Kernel ale access", regs);
> -       force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badv=
addr);
> +       if (!fixup_exception(regs)) {
> +               die_if_kernel("Kernel ale access", regs);
> +               force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->=
csr_badvaddr);
> +       }
>  #else
>         bool pie =3D regs_irqs_disabled(regs);
>         unsigned int *pc;
> @@ -594,8 +596,10 @@ asmlinkage void noinstr do_ale(struct pt_regs *regs)
>         goto out;
>
>  sigbus:
> -       die_if_kernel("Kernel ale access", regs);
> -       force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badv=
addr);
> +       if (!fixup_exception(regs)) {
> +               die_if_kernel("Kernel ale access", regs);
> +               force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->=
csr_badvaddr);
> +       }
>  out:
>         if (!pie)
>                 local_irq_disable();
> diff --git a/arch/loongarch/kernel/unaligned.c b/arch/loongarch/kernel/un=
aligned.c
> index cc929c9fe7e9..82f53b199f45 100644
> --- a/arch/loongarch/kernel/unaligned.c
> +++ b/arch/loongarch/kernel/unaligned.c
> @@ -491,6 +491,10 @@ void emulate_load_store_insn(struct pt_regs *regs, v=
oid __user *addr, unsigned i
>         return;
>
>  sigbus:
> +       /* Did we have an exception handler installed? */
> +       if (fixup_exception(regs))
> +               return;
> +
>         die_if_kernel("Unhandled kernel unaligned access", regs);
>         force_sig(SIGBUS);
>
> --
> 2.42.0
>
>
