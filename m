Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299513;
	b=0sWZz5QcYskn5d31XPoUVEVboRr7rh214EHkd0hSHcU9wRc3Fm40ypVNEO53+qgGsF46
	 vk7ij+D9Rm0Ciw0xnh8/YG6hv2nNhqHyJ9XTuv/n27hspgQMNdZmUK59wmDvyd8qIXHYG
	 KKw99MzSwCmMIT7wrW0F8XAKNAWPzHJLTTABfAgZJo7rPVQ8Ow/J9l8epbhF4g+H+VYGW
	 z+4Bkfs1RRCyDMByAE4ApqysTU35Pk7E79icbxpiiLnWXQJQ6XRokLJDt3h80LBtIY3mP
	 L2stW4ExZ9XxJ/vqttQDRTE787r0x43aE7zjhLmSwyqXKATvsBvMsr0MZGZERn3avvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299513;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bjL+zRmArt5+zDfWD8j9PieyAKI4RfG5E4WygO6rOlY=;
	b=AuXQjcq8rcE+WDFWEChiF+QGOongaKqOz4tO/r1yQUls+7m/2klbUHXSWYRmjkXbTscb
	 FmxgaBOAqDtwAYN4S+5E3YclNJWfeoXvnZmycc5uqT2KIKf75e0HueiLi3CHizjouNqmZ
	 2PFywZuf+YbPWQZ+35slCRz1Y+cat7l3+SNwWVTzyx9vfPuLD1S+8LDhmmOzi/oTx5cfc
	 q00Hgkjs/He/PrEMMpfDbelSuESCXP6F9uN5cKfeJOxd5aH73v1SHtyM+U67trQ9N5PUX
	 TcZuG8QjeC4fsmwBVtijw6rArvgVtmJj2DvnwF9n0DlB029bg8FLVZ9uKMULXO088Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iQ/dQUEj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EF5606B1A3
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 12:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQ/dQUEj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 642101F00893
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 12:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299513;
	bh=bjL+zRmArt5+zDfWD8j9PieyAKI4RfG5E4WygO6rOlY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=iQ/dQUEjrxaDpqhgfwNP+HToNFICzAfNWUr1KNTR2XesnOD8gmsCgS/F98BLjn2eV
	 vQRbvTNDtzuM0a4vPjG+MdYRwFU2tzRhzDAZ7zszYFLXO4oTqWVYXQQpSS9R5leUw7
	 7DnOtXfYtDTXrswSdqrAO/b0gX60xFFdWstvlAoiMsi2PvJ66fmUmFsVqRyfRqR5XV
	 rmheW6pOfbfgpNJ9AE3q/XYIAHiI9FOsP7kFFMhv4L8N3MsTdshiq79oOPmxD5WH0j
	 fprqU7xGD69nrnwoFi4bhI3Nf5sTS6MXJsmF/T8CEsFKJyBnmo/q9HuX9YkyX3Yf6u
	 RxyJ9a2UlpuWQ==
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso17136817a12.2
        for <loongarch@lists.linux.dev>; Thu, 03 Dec 2026 04:05:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE6uJpAF6Olhb21beEldGPCB22xaBVMNQ3qBjc20FMbbOXdJbUSqwqmuTzh2caQQa9RNKIULZlyJdA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+UiSAEUHcPnqknuHbfvUglU0E6KdJA0ErIKL1j59ervNIuKnLl
	1/nrgSqzsUzR9eN/5EdhGVral+AT+EHNr+1v3sp5b428hrMV/2bpWK+apLgQ/FiejDHwiUb2JSg
	k8bnl8fP/np9Qc7QclGIU1f0z3CtLlK0=
X-Received: by 2002:a05:6402:370d:b0:6bc:4a26:9982 with SMTP id
 4fb4d7f45d1cf-6bc4a269bfamr4664508a12.37.1796299512092; Thu, 03 Dec 2026
 04:05:12 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129122728.48472-1-shyliuli@aosc.io>
In-Reply-To: <20261129122728.48472-1-shyliuli@aosc.io>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 3 Dec 2026 20:04:58 +0800
X-Gmail-Original-Message-ID: <CAAhV-H4F+UWo812GyeJy9gMQVmZGDQ7XFmEUfcHvg+pVde1=cw@mail.gmail.com>
X-Gm-Features: Aa3M54r-LPzR1pL8iGCbppzJAfl1Q_u56Vpzf--U1WeDSzaT2RWhDn51MRrQ9Jk
Message-ID: <CAAhV-H4F+UWo812GyeJy9gMQVmZGDQ7XFmEUfcHvg+pVde1=cw@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] LoongArch: Fix LBT signal frame fault handling
To: Haoyu Sun <shyliuli@aosc.io>
Cc: WANG Xuerui <kernel@xen0n.name>, Hanlu Li <lihanlu@loongson.cn>, loongarch@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.


Huacai

On Sun, Nov 29, 2026 at 8:28=E2=80=AFPM Haoyu Sun <shyliuli@aosc.io> wrote:
>
> During the discussion of v1 [1] and the related issue [2], we noticed
> that once _restore_ftop_context() returns -EFAULT via EX instead of
> oopsing, a userspace program can craft a misaligned context laid out as:
>
>   struct lbt_context {
>       __u64 regs[4];
>       __u32 eflags;
>       /* ---- page boundary ---- */
>       __u32 ftop;
>   };
>
> and trigger a soft lockup in protected_restore_lbt_context(). This
> happens because rt_sigreturn() does not check 16-byte alignment, and the
> retry path only probes regs[0] and eflags instead of ftop, implicitly
> relying on 16-byte alignment for correctness.
>
> To avoid introducing a soft lockup in the middle of the series (e.g.
> during git bisect), this series is ordered as follows:
>
>   1/3: Follow arm64 to check 16-byte alignment for sp in rt_sigreturn()
>        and for each extended context record in parse_extcontext().
>   2/3: Probe ftop instead of eflags in protected_{save,restore}_lbt_conte=
xt().
>   3/3: Hanlu Li's original v1 patch adding EX entries for FTOP save and
>        restore (with the Reported-by tag from the v1 thread).
>
> Tested on LoongArch64 (CONFIG_CPU_HAS_LBT=3Dy): both the FTOP oops
> reproducer and the misaligned rt_sigreturn() reproducer (see [2]) now
> exit cleanly with SIGSEGV (exit status 139) with no kernel oops or hang.
>
> [1] https://lore.kernel.org/loongarch/20261129034433.95323-1-lihanlu@loon=
gson.cn/
> [2] https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594
>
> Hanlu Li (1):
>   LoongArch: Handle faults when saving and restoring FTOP
>
> Haoyu Sun (2):
>   LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames
>   LoongArch: Probe ftop instead of eflags when retrying LBT sigcontext
>     access
>
>  arch/loongarch/kernel/lbt.S    |  4 ++--
>  arch/loongarch/kernel/signal.c | 16 ++++++++++++----
>  2 files changed, 14 insertions(+), 6 deletions(-)
>
>
> base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> --
> 2.56.0
>
>
