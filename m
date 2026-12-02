Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222216;
	b=m3Mk5XiGimTvUBPA89OCwr9/L4zlulKcTAqtS7U2tG2QQoXTeFUruFIo+skIMOIEA4tH
	 RhfegDfQfvTaIph3Bv9mJz8wL6saByfNHsVqVDDJcSbchZ0tUn/SVseyZT95QMt7vDg/3
	 tPtwCXK6IwGyFMCerYVfGSbmAjHycEgXk26a4aELToMqH6s+l9/UPb8xejnYOSMtVl7N7
	 e93mc3KeJWCLsAM1AK/WaiaJtwM4Av+Pbs65u9BEXwpO8piVVNhBxzFiNVyG9T1ZNNBQP
	 2NyiwvIBa+bsy9RVAYAVX0y7EgBqARROP1HQ9f07hNjKGRq3rQUG+lXsk2NPawattSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
	b=3lAq/OmcjnYZYwxqo4kWKsZHWovYK2eioV2/1DeMEmx28BJweik0fKXld1K/G/385JZk
	 ia2+kI3FdAPJq5CpZeSFioHJxPB/IsR4iH9uZ7lXK1DaFH+Ztk62h/TV0bdmyNA8BPpDJ
	 FhAF5yalfRaNYFRo7jzyiVSNnngw8EYQUoYymuuwq0z76iwPo0pc4BuTTDOyRq9CCotr9
	 s6qTJUvKlS46FjrNY/qMorAH4FC+FuheN9ZO8Myv8xq9onWwM1muozBFGKCM3ngQHz0Xl
	 aurg9A6FEZXJBO08Df9o91OwgioypU2MUMmWZSxKJm2+LFh/quF94km+yI5LTyV6ItQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=VMZohkiC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CAC606A327
	for <loongarch@lists.linux.dev>; Wed,  2 Dec 2026 14:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81CAC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=VMZohkiC
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso125424855e9.3
        for <loongarch@lists.linux.dev>; Wed, 02 Dec 2026 06:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222214; cv=none;
        d=google.com; s=arc-20260327;
        b=kQgZr6B7q5YJNIuRExtI6eh8tAm9rZaf6reuiwh2fjRkc68MyV31b0whqueEqXI+G9
         43tvj8D5y5ZgM+UF21FGsfzawSKyyRayRMp1vvg9LAsuG14PqytnQ+l79tFKzrOpbEgM
         nDC9OQBFyhuULJlQ+YmREgviLgihLb5Ar3ey6SsfwczAQveDL4r4upJPVn61D2BrpbCi
         pCt+vAf3Q8KKzBIYZPsF1N5UnvS5F2m2kLd05a3D1qtKJF+/tLvqCz2Sems/S7Tl3vfy
         MoWzF+dp+7FS3dmThD5UL4nwX/eQrQQ5n+BLLytuteTJsHjJyS0AqQDI/UFP604Te2Or
         3+Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        fh=Uiabf8WOMoEDTdsuk+rBclFwFr8JXLT1u5Ilj2UmIFw=;
        b=nL3c5XCrwPPrfoURWun3QNd0gxuJmIQCU5zat6U4dqSTAcTE5iLF0nUYzg+0vrqg2U
         4GveVt23WAzIwxFomU1U3dXfxMnHwAE4/Ab2GPr/dMftt4qnzMlUQLVjhNZjMMRCi0HB
         Hl8zB4ri0I8+sjMdF75hd2aWweX834fnA9zAmT+65h9/mnlXpT/rxzHKLnqBSilT1zTn
         nIGrJ+PeaTV+ZBab+kS9OXqwsJASNNQyzWV0ztnkrOXIc+JHToG1k+r74APttnifhDux
         jeizKsyzgADu5kG3lfj8BTNhMyEww/mIoWIK1fKlcBdRlCZ8mvB/EWEnY2dFH0sM+irG
         Pijg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796222214; x=1796827014; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=VMZohkiCjBZRuDUL4x44aFAtjuUnxL9z4iaVfZQhKlh+0TZwrAHoEc1HK5pOdzEPHl
         esAJrrlEv2oYlC5nAbGzn3jlim0luR/ZEMGm2tejO8X43/REMPITqXwJi+Nxd36CiRKY
         wmqkNymSHT2Bdz4CNv1GwPjkr5jEYimre4c+Ocq8AaPXs0nkGqQVgL0HD74J/YK7o9go
         xI6ply8K4S0kr0muA8U7S3Ywb9PuFl9mqmAjFCHMQ5UivINNG8YQm7qjPabb3u/RIkPv
         vwPxH0xARnmT1+AmeFXjumdlqj+UZX3NXjUEl66fRMLCqXctQBUMdgwmt23ATXYR21o0
         RqxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222214; x=1796827014;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=i+EQA8OPSfXbduAmq2P6qWSaB368X4twk8bRla60T0bR2Lsur+TdOet1Li+eOAF5Pr
         kq7QHEGzzFlZCE+afOFfZw9Nze4m836TK9bcbKo6BamTZf8yegv/jkaOLfN3byiHbcBg
         122b6yn3cHy5e35jeVvxedA5DOPXn6cWbN2Fy9OrUdgIR6BN6LV4QmFPXIga/NsFZfAN
         jg3DGs7vaTFv9g3eU5NUdbxuckW/sNpau7Yq/62G1VXdKiOTlYe/WguIgySr1f8amy+b
         5DXQANVNquO4bloZ8JS7LyZ5Jt4T0bKB5znoO5M2Ua6E1UEAyIYL/sOm9qy+N87vS7oe
         ULMw==
X-Forwarded-Encrypted: i=1; AL+hErFVaQpQojqsQNvE5X66CjkR0rcMzf+cOEprx8lMkrY/VPjBtoPGFkd9D3c1FwlPEghCdWHbN0kGPbY=@lists.linux.dev
X-Gm-Message-State: APuU4Z+i4j/m4aDyC4VIPE+U3kJhnTzXaDoDB14jsd2q/S20MIohZgaU
	uEH0J3Y91ZRsHVNeBr2O46xcsrYbY2sTLEqgpJ5x2Z/XZqHq7b7ESxUUw/4zn1TCTGtmB8lPDLA
	Vslrl+n8ojL+8ZckAU093z5a6XMGt4Wi0XIlgthKz3Q==
X-Gm-Gg: AZFdTZcdOvLkfCu+pcQXOEIUIpH9OnDAmT102b5ULcb0irzxH7olIqYs5hBtV82klFS
	dIcYyr0KadG3G4VJlkGir9XxzFyPwhElfmaGPrPXnFisd8pyt6j7BS+U96zng34aK/M1VE928pQ
	Y3K0iN5l+GyFORhj4o+4jD2RAw34F07ozKvFEMGaa4FL7MjBDyMCOdDITnEHk1DiM0+7wMvBsd+
	Qvh+iPtVja1SlFU8dRkx4jyY15ERVzS46IX8tpKtxhAUILAyTQqcAIxYjs8Fwt1YtBDiyqF9cpi
	yi4D8DILuZBX3nK85a5VpMM9cykclxOvgHDA33/l9DIxnYVu7ayUd2kve3nYSPPkUmmNM3nhNWt
	M6dai9DxFr7tO+LZGrhKrNwSISxHNZNY2zLqnvTHIZsXRphY+AszhGmgVXO2PupqwjHxqPILxCf
	e1YHCYFbCVWkoJtHueoB8x8M8Gipc3OLDisVE1lfeBRbERfwvUfL6KxA==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bb887ffee2mr767556035e9.9.1796222213652; Wed, 02 Dec 2026
 06:36:53 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com> <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:06:42 +0530
X-Gm-Features: Aa3M54pao9K9wql_N45GKeyc0PHc-VugHBlfJcqDzi-GKBAvUpWGWCjBhnlcoDI
Message-ID: <CAAhSdy3LNa884g5rLf6azM2VdU_oat04kwxtqdTeAS-8iifczw@mail.gmail.com>
Subject: Re: [PATCH v4 09/20] RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>, 
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Jonas Bonn <jonas@southpole.se>, 
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, Stafford Horne <shorne@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:38=E2=80=AFPM Yeoreum Yun <yeoreum.yun@arm.com> w=
rote:
>
> The behaviour of pXdp_get() will change with generic compile-time folded
> page tables. To prepare for that, rework get_hva_mapping_size() to avoid
> passing the address of a stack copy of a pXd to pXd_offset(), so that
> the folded entries' value is ignored.
>
> Replace these uses of stack-based pXd values with pXd_offset_lockless().
> There should be no functional change.
>
> Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c=
9@kernel.org/
> Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  arch/riscv/kvm/mmu.c | 20 ++++++++++++--------
>  1 file changed, 12 insertions(+), 8 deletions(-)
>
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 738d9ee1eac9d..5d5225f006ee5 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -450,10 +450,10 @@ static int get_hva_mapping_size(struct kvm *kvm,
>  {
>         int size =3D PAGE_SIZE;
>         unsigned long flags;
> -       pgd_t pgd;
> -       p4d_t p4d;
> -       pud_t pud;
> -       pmd_t pmd;
> +       pgd_t *pgdp, pgd;
> +       p4d_t *p4dp, p4d;
> +       pud_t *pudp, pud;
> +       pmd_t *pmdp, pmd;
>
>         /*
>          * Disable IRQs to prevent concurrent tear down of host page tabl=
es,
> @@ -469,15 +469,18 @@ static int get_hva_mapping_size(struct kvm *kvm,
>          * value) and then p*d_offset() walks into the target huge page i=
nstead
>          * of the old page table (sees the new value).
>          */
> -       pgd =3D pgdp_get(pgd_offset(kvm->mm, hva));
> +       pgdp =3D pgd_offset(kvm->mm, hva);
> +       pgd =3D pgdp_get(pgdp);
>         if (pgd_none(pgd))
>                 goto out;
>
> -       p4d =3D p4dp_get(p4d_offset(&pgd, hva));
> +       p4dp =3D p4d_offset_lockless(pgdp, pgd, hva);
> +       p4d =3D p4dp_get(p4dp);
>         if (p4d_none(p4d) || !p4d_present(p4d))
>                 goto out;
>
> -       pud =3D pudp_get(pud_offset(&p4d, hva));
> +       pudp =3D pud_offset_lockless(p4dp, p4d, hva);
> +       pud =3D pudp_get(pudp);
>         if (pud_none(pud) || !pud_present(pud))
>                 goto out;
>
> @@ -486,7 +489,8 @@ static int get_hva_mapping_size(struct kvm *kvm,
>                 goto out;
>         }
>
> -       pmd =3D pmdp_get(pmd_offset(&pud, hva));
> +       pmdp =3D pmd_offset_lockless(pudp, pud, hva);
> +       pmd =3D pmdp_get(pmdp);
>         if (pmd_none(pmd) || !pmd_present(pmd))
>                 goto out;
>
>
> --
> 2.43.0
>
