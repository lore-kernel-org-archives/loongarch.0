Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499807;
	b=jTcIntLpP1EOOln/g5LiBljktKVPzI9P0Mcow9jKmyXrGQivRbi/e58i6HHvuLV8px0z
	 6Ev8g6sfObHH5rwS/PMOGdFiooT0AZOf3+bdpsLDNZGXZQ/yU/7VmS3aQFkPGk+rywymL
	 KQkmYYu3V4xnCUjqquurl1aG9ExQ1WzKfe2h++vhd1RkRFZUhLhtWsT7hQJknD/Ar6K4h
	 Zp0pvF0qW6i9vUgH9xlkUDehekoNCMMSOFH8oiDRb4RAgg7foQXX7lplFxYs6+BWr85mp
	 9tpFuRU90igBLk5vrbLfMzBFFGy+DQcmgDtlCuY9YPN7hNdzxVRSoKkQauNBPwBsJ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499807;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OvPZlwbmAWNImGFC3OHhz+6amGogSQNWDayc0zdpYLg=;
	b=Vh0IoHdybfvIbMkqdejgxbeb40pQfd83cg/69pGvukIkopPUh/R6jiZ9uw/VO9QESxNQ
	 LcN+oZ0zK4tlVUwPPeAqaC8OpPeRRMxU78XeoC9GBE7f6DRr4Mv+Ybxh3KkEJ7EW/5xSU
	 ua5GX4MV3f7HaPbVraGyH/bnFr+iLjd6cfKi5d83kKnus9YVGB70qcY6TpDZEZGy6ybUf
	 lXxWaFnw9WTcKwrmgLsQtOmkggtD5IlX/LgL8owt3fs7MlBZsWyey+He9gDk5Vkh5/Edx
	 aZvqKsfZSRsQzYVtj0p2BXlbe1lkMsBDjq2J1SF0x4s6eyO8EotLIMGLM5JDIbmhvnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDvOFKT5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68072606A32D
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 09:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDvOFKT5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45EB01F0156C
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 09:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499807;
	bh=OvPZlwbmAWNImGFC3OHhz+6amGogSQNWDayc0zdpYLg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LDvOFKT5A0+ugtJSdFhnkUxWho1O4skNT7jmmc2JzneGEfYKVDGeaP5o0uqqa98GF
	 /5WXRG26yYZ6OJ0iMItz8uDYRVagjikvt1C0pGgzIkejy8HBwk/UEplrGAZXDVbh5o
	 GmbFGHbVLUsacZrsyWlUtVyF+/HPC34DOCBHaNeswAvudHYqV056XQsvV5KsUPWldW
	 /q42CIYLEXArYLDpdmum0CS2Gs1t07SYcY5x+rDZmyB1MzX7c8D4VrgSLQdr3HQbdn
	 qt3IGb6dayQhFHI1OkV1P+aXrD/631VgCK6Iug7zm1YNOCCxGmjZCSgSk2sC1Zt0NK
	 56aNEJfs2Z7Ng==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5578d07096so150999866b.1
        for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 01:30:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHGyKp/yXXW4/gPMfSlmrUUwwaU05zhpYiBGrsaZxURxgwEMeGGgg3jEassyX7kMzj7dxfTE8fqWQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEe8NMPCEOVWjghXn8H9wQkYrwBFPwZgzOxw77sjME9nKomdCF0
	D1o3O07pXZnSnyO0qvwWPbYwS+FmOH4rCExpv8tjTgSoJKmqLRxn/fLrObDP8OGebjF+fbUvc05
	UzDQ+1wXSQURqQbdxH+f+1A94eiqVqXU=
X-Received: by 2002:a17:907:6095:b0:c55:4a9e:a88f with SMTP id
 a640c23a62f3a-c5690fbe845mr185407766b.2.1797499805953; Thu, 17 Dec 2026
 01:30:05 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206055734.304756-1-cui.tao@linux.dev>
In-Reply-To: <20261206055734.304756-1-cui.tao@linux.dev>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:29:51 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7P_AfHKg1TzCTEt_DCKX7pMkWmcpRfZUbPKCPUL-eQAw@mail.gmail.com>
X-Gm-Features: Aa3M54rd2AmkCFJm0tPyt7UKcvZG5hD95h8JUcgQJa0WUIgX3h3MPDMuPJbpRBc
Message-ID: <CAAhV-H7P_AfHKg1TzCTEt_DCKX7pMkWmcpRfZUbPKCPUL-eQAw@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: kgdb: Use larch_insn_read() for the step
 target instruction
To: Tao Cui <cui.tao@linux.dev>
Cc: kernel@xen0n.name, jianghaoran@kylinos.cn, clopez@suse.de, 
	zhangqing@loongson.cn, zhoubinbin@loongson.cn, lihui@loongson.cn, 
	rdunlap@infradead.org, loongarch@lists.linux.dev, 
	kgdb-bugreport@lists.sourceforge.net, Tao Cui <cuitao@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.

Huacai

On Sun, Dec 6, 2026 at 1:58=E2=80=AFPM Tao Cui <cui.tao@linux.dev> wrote:
>
> From: Tao Cui <cuitao@kylinos.cn>
>
> Stepping to an address whose instruction page is not readable kills
> the whole debugging session on LoongArch: the kernel faults on the
> read, the fault re-enters the debugger, and the re-entry guard kills
> all breakpoints and panics with "Recursive entry to debugger":
>
>   KGDB: re-enter exception: ALL breakpoints killed
>   CPU: 1 UID: 0 PID: 72 Comm: mount Not tainted 7.4.0-rc5-next-20261204
>   Call Trace:
>    [<90000000003dab14>] kgdb_reenter_check+0x138/0x144
>    [<90000000003dabb8>] kgdb_handle_exception+0x98/0x104
>    [<9000000000249a20>] kgdb_loongarch_notify+0x7c/0xf4
>
> get_step_address() decodes the instruction at the step target by
> dereferencing the instruction pointer directly, so an unreadable
> target faults inside the debugger itself.  Read the instruction with
> the fault-tolerant larch_insn_read() instead and reject unreadable
> targets: the same step is then answered with an error reply and the
> session survives.
>
> Tested on qemu-system-loongarch64 -M virt (TCG) with kgdboc=3DttyS0:
> breakpoints and single steps work normally, a step to an unmapped
> address gets an error reply.
>
> Fixes: e14dd076964e ("LoongArch: Add basic KGDB & KDB support")
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
> ---
>  arch/loongarch/kernel/kgdb.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/arch/loongarch/kernel/kgdb.c b/arch/loongarch/kernel/kgdb.c
> index e7b59f8a4b05..160cd16a354c 100644
> --- a/arch/loongarch/kernel/kgdb.c
> +++ b/arch/loongarch/kernel/kgdb.c
> @@ -298,13 +298,18 @@ static int get_step_address(struct pt_regs *regs, u=
nsigned long *next_addr)
>         char cj_val;
>         unsigned int si, si_l, si_h, rd, rj, cj;
>         unsigned long pc =3D instruction_pointer(regs);
> -       union loongarch_instruction *ip =3D (union loongarch_instruction =
*)pc;
> +       union loongarch_instruction insn, *ip =3D &insn;
>
>         if (pc & 3) {
>                 pr_warn("%s: invalid pc 0x%lx\n", __func__, pc);
>                 return -EINVAL;
>         }
>
> +       if (larch_insn_read((void *)pc, &insn.word)) {
> +               pr_warn_ratelimited("%s: failed to read pc 0x%lx\n", __fu=
nc__, pc);
> +               return -EINVAL;
> +       }
> +
>         *next_addr =3D pc + LOONGARCH_INSN_SIZE;
>
>         si_h =3D ip->reg0i26_format.immediate_h;
> --
> 2.43.0
>
