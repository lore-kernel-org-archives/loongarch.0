Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354391;
	b=PhBCZFlk5VvvX28w/To2EVhNQgpiLWF8Wsoee5m6qWL1smgGRx68rKfXaBUTefsDYnR8
	 kcuiXotnFNr+HYfJhzLXe/72dp+RxRW643n/8bTDUXNz2v5Jc/5gnyIutU6pMSgYFkJ8+
	 URJC8gagdEUpscP/aMmA2g4a7GtCQZaHvqFc9COMM6cgbzgE0tGQuFYqruH4xdmA1diwp
	 c41s3bDimb4fO8A6JWA37vFgBvbvPDYGJqffquAg40GTJlXmocjDhMjVPZWxXgwFRkCpZ
	 rntOmQVMttqpe7M9vrVnYDdG6hDuIkQoEZPC+L8c7f/lkB0l3Pby8e2mUOu2jMT2hvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354391;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MtbCjmd65gJw/0+PPZ6Bzuo7DPAkjo00q+jbMK+rynk=;
	b=EJT9aLZgj9+gf6WajaUJ/5rGwWkm3bsEMVVSWA+kObaGKUXBPqkF5nnwVcwM/FXdH5Rq
	 Ve2a/KUEOI6x+wqi+mtOp+QuBB4PDH+8GIKccMw+n/iB9ByttlDWgiGUHIO8BElEjwsS+
	 4+dtp0j4hPE1Rjk88TbqzVpljC3sT+cFZeyGfZiG9xMHdhPezmG+xUkhBpruTB5lmcFfq
	 k5w5Juy78ruE4tVyquCYvsnn/zLRRxe9LFBYeI8bW3DKOP3Ms0rpz9JneuHs4or9+zAAO
	 OPIStEkn06ChhNQ28lAOeSCnPe6+YzferjE+Lv/Epla7KOwN4DRCzrsxGHDSRWIf7zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgovnQIw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C207606A322
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 03:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgovnQIw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97DF1F00934
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 03:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354390;
	bh=MtbCjmd65gJw/0+PPZ6Bzuo7DPAkjo00q+jbMK+rynk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XgovnQIwVOSFN/l4ok+hYKhI2t3knrBozFuW1noEQ86Ajq3HaTtd8iZn8ko7H+TWI
	 WKL58gUtARxZ4k+hq/H6zL1JhbOQohxBBZYAO2XWd4WfM/rZ9dKB/ZZdpsa0c2J1vI
	 sSkX+2jIPxdiCBpFdKeGmgOP+eylbS4nYzoXGHxKamSmtQ40w2a9BEIwf+vC9K/v5A
	 AJ7GV3DbvRLTX84oy5yNAVSPXyyjwWVC7QOLfgG3G8lnIa+sRFC2hs+Tf0flS6RUpj
	 2uhMxX3qFSBZDjlToW5HjVNvBK6aBim0nG8HzXWDbl+SKu6PfCEmfm/MBUVJlfHjHh
	 tfC+n4D4YE4eg==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d28f75d62so94167666b.0
        for <loongarch@lists.linux.dev>; Thu, 03 Dec 2026 19:19:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEoBUtS3uIfbTUuql+XvGZ75C5jHpbwnmgVgXaF+xm9gwvMN+ubs19up7h7frIp7GqDwD9Nz3h5YZY=@lists.linux.dev
X-Gm-Message-State: APuU4Z/fOtN1S9wd2vw8fqmoe+WSo+KogjII/JgztMbeAN0JaDnFTWjS
	PL1LU5m6x3WlOoc6of52PVpLKx3lNMaHd8SimnosocTsFibrpDt4bj5y3CcfeeTAheOnt3QfeCY
	R3DeYSKouqRpNd55mw0keMogukG1VSxE=
X-Received: by 2002:a17:907:3ea0:b0:c50:aa10:d888 with SMTP id
 a640c23a62f3a-c52624bf93fmr25783466b.40.1796354389343; Thu, 03 Dec 2026
 19:19:49 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203-vdso-generic-gettimeofday-loongarch-v1-1-f1bfde075888@linutronix.de>
In-Reply-To: <20261203-vdso-generic-gettimeofday-loongarch-v1-1-f1bfde075888@linutronix.de>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 4 Dec 2026 11:19:38 +0800
X-Gmail-Original-Message-ID: <CAAhV-H4e_G4=Q+Rhfn_D9K=nau2a4=DmE=5kOzKf36=KjUmN1Q@mail.gmail.com>
X-Gm-Features: Aa3M54qZ9SMXaZ_HgbR0M7Uqw2opBhGD3Qldg92g-MHTFWfGevAqiEBJPAT4l0A
Message-ID: <CAAhV-H4e_G4=Q+Rhfn_D9K=nau2a4=DmE=5kOzKf36=KjUmN1Q@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: vDSO: Remove ifdeffery from vdso/gettimeofday.h
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
Cc: WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.

Huacai

On Thu, Dec 3, 2026 at 3:25=E2=80=AFPM Thomas Wei=C3=9Fschuh
<thomas.weissschuh@linutronix.de> wrote:
>
> The header is only ever used if CONFIG_GENERIC_GETTIMEOFDAY is enabled
> and only from a C file.
>
> Remove the unnecessary conditionals.
>
> Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
> ---
>  arch/loongarch/include/asm/vdso/gettimeofday.h | 8 --------
>  1 file changed, 8 deletions(-)
>
> diff --git a/arch/loongarch/include/asm/vdso/gettimeofday.h b/arch/loonga=
rch/include/asm/vdso/gettimeofday.h
> index 18ba403e1ed9..dfd0600f0a7d 100644
> --- a/arch/loongarch/include/asm/vdso/gettimeofday.h
> +++ b/arch/loongarch/include/asm/vdso/gettimeofday.h
> @@ -7,13 +7,9 @@
>  #ifndef __ASM_VDSO_GETTIMEOFDAY_H
>  #define __ASM_VDSO_GETTIMEOFDAY_H
>
> -#ifndef __ASSEMBLER__
> -
>  #include <asm/unistd.h>
>  #include <asm/vdso/vdso.h>
>
> -#ifdef CONFIG_GENERIC_GETTIMEOFDAY
> -
>  #define VDSO_HAS_CLOCK_GETRES          1
>
>  static __always_inline long gettimeofday_fallback(
> @@ -85,8 +81,4 @@ static __always_inline u64 __arch_get_hw_counter(s32 cl=
ock_mode,
>         return count;
>  }
>
> -#endif /* CONFIG_GENERIC_GETTIMEOFDAY */
> -
> -#endif /* !__ASSEMBLER__ */
> -
>  #endif /* __ASM_VDSO_GETTIMEOFDAY_H */
>
> ---
> base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
> change-id: 20261203-vdso-generic-gettimeofday-loongarch-5471018ad09f
>
> Best regards,
> --
> Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
>
>
