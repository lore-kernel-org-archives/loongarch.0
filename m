Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795759;
	b=hiRnTsrh+DL7nqMp930/iQpb/vNjBSZGwdDZHcgFSGH0D+ufy5gXXlqggPkXP2VeeJQW
	 ktPcdmvUKtoOwZWi9DdAvrxxbmnJilDg5I+N2JOEdGEXp3tXDvQPi0GeeQkadyX7hKdFr
	 eoHH3k+YTqfyDpvDzbgaGYm3WDU8xt8v9QrQUAVQKIrfBPMICu0Z0m5xE4uQnR9flnl+J
	 S8La/RwHwTSosuCsa1nBqpAwnS37C9llpyb1eXfogudEu0C225aN7aYpPkwGaG/BLY6jJ
	 tJYzX6ZiZsxRpUtWiwVXjULCDhA30YAS1MuLD2lh1DVdouO9hX6pBeTBL4fduI0k5nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795759;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fsehkeEuAC5e5jclO2MlNGkfzKSq43sAyHp1q7zqsL8=;
	b=nk6EJu7Du34cqLey5yEdLuAAioiX4z0mJ7T0DW9CS3tX7/Q45Js9aAOEz3rIdUyJtOeT
	 FWPBzRYbto/h6ZB+BW2d5PCmJ8HnduNYhPuRPaiC/7nI45IdaBzAJT3pLAy1RXEczGt/r
	 qOCf1wsxKzlekRpz6WqUXnXehTrKG0OCzYSzKblVDhmN1nYcw2c1R0F0xHnVGq1UiiPf8
	 b6Mq7b/xXkFiHqMfZgOfvh+oDZQlqOm4by7iR32qy2Dc2zzkmJ08Y7REPJa4X6m1ISvOc
	 EEQ+sYiGS8KgT9MIKNuKoy/we4Fyn+VsW1oLF/eV5ggqe/T85npOqiynJYptOpzibOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uwr5dcMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4908606A684
	for <loongarch@lists.linux.dev>; Fri,  1 Jan 2027 09:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uwr5dcMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 546811F000D2
	for <loongarch@lists.linux.dev>; Fri,  1 Jan 2027 09:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798795759;
	bh=fsehkeEuAC5e5jclO2MlNGkfzKSq43sAyHp1q7zqsL8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Uwr5dcMQ7Fp6yTTyi4DZ/SXcHLiAN5ceuoKIU2O2Ubvo6K6PEbzPsOtlGDAIK6PSW
	 GwhYaYUA1sZ1Gb9vRtCMqpFjJhcw9SwZWSVSc3T8U1JlXRUqn4fK2TK6u4KJ5GJDgJ
	 JrcjJFusZAI8g2J0TAi0PnZHMmsg/Q+qWTkAR8lhcKM6Xc9bk4qpv4POKP/9nrZSdq
	 2QLDuedIc1A5HBg9aeN91JZ1P+cd11UID7rc34U2zFxoeyXnhgrF+yM1v0sld02Qpd
	 D/UoZS6sChmmHCXuTyvgJO3zGaHkRSumSrbsUuF8j/0Eok7p6drSAe8rkVouZ4xlCQ
	 0oMdixehTs28Q==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6e48cbbdccbso121524a12.3
        for <loongarch@lists.linux.dev>; Fri, 01 Jan 2027 01:29:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG91GK/NCP3tmDN8IQMvKDd6N7YB6QU07XdQYBU8aL+SXP7PQTtzjY0VwceEJ/oP0nfuu4RXDhL2ak=@lists.linux.dev
X-Gm-Message-State: AB4q+uEX7hsv+iQl2IcE/nV6MunBkjWKYyld/t5fbNACjiX374oGlxC2
	GAgj1qs00TLsKUnPH/JCrW33Z11F2HbHzufk9Q0rEX7BaJodIhMC6xQWvhMze/Q9T7A7DI2181E
	mia2NOwPkmnmH4BwTTiPD2LmQj+swv34=
X-Received: by 2002:a05:6402:a6c2:10b0:6da:7d63:98f2 with SMTP id
 4fb4d7f45d1cf-6da7d63a208mr6014369a12.29.1798795758054; Fri, 01 Jan 2027
 01:29:18 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261229081811.3406003-1-maobibo@loongson.cn> <20261229081811.3406003-3-maobibo@loongson.cn>
In-Reply-To: <20261229081811.3406003-3-maobibo@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 1 Jan 2027 17:29:06 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7Li0OKvgOqD21wk_vEqrjCQAqH85SWU25mONZyjaVqxA@mail.gmail.com>
X-Gm-Features: Aa3M54oLQdM7_zteTsAmNor2nkWm8WUhpY1LElG72_BmXfhWR7jK8xS-766Aqp8
Message-ID: <CAAhV-H7Li0OKvgOqD21wk_vEqrjCQAqH85SWU25mONZyjaVqxA@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] LoongArch: KVM: Open-code kvm_flush_range() in kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>
Cc: WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, cui.tao@linux.dev, Tao Cui <cuitao@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Bibo,

On Tue, Dec 29, 2026 at 4:18=E2=80=AFPM Bibo Mao <maobibo@loongson.cn> wrot=
e:
>
> Open-code kvm_flush_range() in kvm_arch_flush_shadow_all(), this is a
> pure code movement with no functional change, in preparation for
> subsequent improvements.
kvm_flush_range() has two callers: kvm_arch_flush_shadow_all() and
kvm_arch_flush_shadow_memslot(). You open-code
kvm_arch_flush_shadow_all() and then both kvm_arch_flush_shadow_all()
and kvm_flush_range() are improved later. So why not also open-code
kvm_arch_flush_shadow_memslot()?

Huacai

>
> Signed-off-by: Bibo Mao <maobibo@loongson.cn>
> Reviewed-by: Tao Cui <cuitao@kylinos.cn>
> ---
>  arch/loongarch/kvm/mmu.c | 26 +++++++++++++++++++++++++-
>  1 file changed, 25 insertions(+), 1 deletion(-)
>
> diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
> index c79db04718d2..9432d0b2d6b6 100644
> --- a/arch/loongarch/kvm/mmu.c
> +++ b/arch/loongarch/kvm/mmu.c
> @@ -491,7 +491,31 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
>
>  void kvm_arch_flush_shadow_all(struct kvm *kvm)
>  {
> -       kvm_flush_range(kvm, 0, kvm->arch.gpa_size >> PAGE_SHIFT);
> +       int ret;
> +       kvm_ptw_ctx ctx;
> +       struct list_head *pos, *temp;
> +
> +       ctx.ops =3D kvm_flush_pte;
> +       ctx.flag =3D _KVM_FLUSH_PGTABLE;
> +       kvm_ptw_prepare(kvm, &ctx);
> +       INIT_LIST_HEAD(&ctx.list);
> +
> +       spin_lock(&kvm->mmu_lock);
> +       ret =3D kvm_ptw_top(kvm->arch.pgd, 0, kvm->arch.gpa_size, &ctx);
> +
> +       /* Flush vpid for each vCPU individually */
> +       if (ret)
> +               kvm_flush_remote_tlbs(kvm);
> +       spin_unlock(&kvm->mmu_lock);
> +
> +       /*
> +        * free pte table page after mmu_lock
> +        * the pte table page is linked together with ctx.list
> +        */
> +       list_for_each_safe(pos, temp, &ctx.list) {
> +               list_del(pos);
> +               free_page((unsigned long)pos);
> +       }
>  }
>
>  void kvm_arch_flush_shadow_memslot(struct kvm *kvm, struct kvm_memory_sl=
ot *slot)
> --
> 2.39.3
>
