Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529811;
	b=sEKAFH7Qoy++JLglWQp9Vya0G6780Pe04LjjLWMQGiyzt1ddjjbbTzsSLWXV5y8NbXNk
	 DOqitBOowOb+qmheDPlb3hvbD+JwHsOIWO8Vxe2u2PPsfg0xqw+rqxebhxMwb8WZGhWod
	 NxGfJJNOGadzYkOZvteyqBwGHKEWTBYcGMkS0dpf6vJujJfKhiaL50u4j4gs6+0SgMsv5
	 Fj31QEcN8PQYhCMmVn49Kh1m6/DWABQlVBjEsnT4EVZiVXs2ugDuSx9elNRnaHrkicW4o
	 yrfFhMl60uBQByDBmCuvEFbVgxNBNReVkSS6Fw/mDvVv8HYB7nneBjxt9aTt4o/EDeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ye7NELJqLVHeC/zAD3H00wKlATmqRplHP/YM9n+f4OM=;
	b=RcDbp5oyRB4p1XVjuwSfIVgXpUo/GxRN2z7Dg5AdIpzkrFCyQd3it78c3Qq7gxJ5mE9w
	 9yXpODp2EQbN/hFlnUTroG4PJPPEYpEvcVKSURdG3NgSEgUvTYL53nwuLkmmgzD4F/QYj
	 U2rbAiKqxAvERqS7pPJVgroQqNVXLutS+Z3nvxCfcMlM93djd1IdcQFAvcj8jvw49kiom
	 jl/HCAvtM5oTWdFGksgo6nsDBrYmPv/nrsja/So7qphPCsB9Zca97E2pirqxeVqgU0gjX
	 QQ5QGzzQUgWOvS2/7a15014ulx/4xlPLCLzZSHu6D8riqHKj9/XEvkSK8gbFbZBETDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OVPjHguC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D3C606A32F
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 17:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D3C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OVPjHguC
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5605ae666fcso35381cf.1
        for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 09:50:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529810; cv=none;
        d=google.com; s=arc-20260327;
        b=F4t/HDMSuOPMKG86iC//0hbrFmWShLTdMDX9RuU+H062grtVKQ1YK6avzkbWsz9Y4y
         bpOge5rUdaPxccoLjtvWBedDnvmL9Qe7/U844/SqCZNsZ+AFnPwW+G+5RhWCGkIxJmmo
         Oc9qftj2/t2Gg26H0K7oWrzV0ZUbaHtHmA/tQ+Rd+Mk7bXqY138vHT9GstWJ9IRnxuhT
         vor3jirG6ZpaiRHITbBQL/XyEWT1OGgio22ZdklU7m2woL4IwsUuxQTJURh58tS3sIZ5
         Epbu3UigmS6CcTy9n9EAVkttInOwckOiEsMSOTYHycw+GJQeqRs5G5PCe+lVaoJpV6IZ
         5+xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ye7NELJqLVHeC/zAD3H00wKlATmqRplHP/YM9n+f4OM=;
        fh=bVwsZtF9yeAg7afeuzqTpoz9LN+YHpLRJrNAIy6qAwY=;
        b=c0IT33apyfSnU+Xy4m2UC11lITVRa3tJ7UsfJkKgPASsSnubbJRcwjSnVEVjoyAlns
         Msc7QiTjpGlbYb1bInV4n4fAi9cv4cgt0G7Wy4KgmpMuQA6ANeqI2q2cNll/kUhLWB58
         1vzsRW2k2LrmO5zz53xGScCsb/lTELJTPZ8hN5sXaMLT8i5sf854xhUkGKhRmg0Lr8Q7
         0RacOErsVcYmWM5GebHSBIMk0k4glh502HCSssH8bDMLXHMOlp38A0yEp8Q2qCE0vKCT
         FsJyaLxpwXtK3BMOJKXh/pu/Iw2ielvs0W8wKCxFqJ25E5c4QgfAxLYDoJmdnOIq+68l
         F2Ug==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529810; x=1798134610; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ye7NELJqLVHeC/zAD3H00wKlATmqRplHP/YM9n+f4OM=;
        b=OVPjHguCWXyi8OKuexX1CGC9SDkemq4DWRb/tNDO7HYHGVT0EbwtrHQIqP02KRaZz8
         /FrIF3y583tnOBHn3ZVT5yXgZvW+pFt7FYKuDCVtOYIfkIwoVHffXD24sl4EAU2UWWON
         gi5/w4ORiMnwJbJhWwTnm24/zqW70M5g3eQ8cFkcjQUnj4eSRusPDiRnJWXk3D9Rc/rj
         Jk8Kx9RLrah6pbV11K5KvQUe1cAIi1lF7NOmkc4CWUfCHuhZqfUf0E85vCw5XxGZ3U35
         m+z3cC0Fk3nBy7Xg+qTb3KrKknW52s2iVRrtCmzcfwhTkyaCvi8+P/0E6zpgEq4W1uLS
         viQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529810; x=1798134610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ye7NELJqLVHeC/zAD3H00wKlATmqRplHP/YM9n+f4OM=;
        b=LFEpnMacfdWKGKx7DSKMPFD91iS3lVyvV8AEgYf14rXAFdiFhy8JxkFrGok6zkB9sT
         MlwIhrnPXbx0WcBeAvcFKwET3DpM7Np0M47OwFibY317SLJNQuhcrHN+nULHg2wd7YOa
         QMdY0XLLcSjzitWAgfr+TfgXGcfZK5KCTN5c36aptPS9yt2KPM4oJX65MduKPdQnHp51
         XTfhsig24kTb+YNIA2zmu7O3weIaQX/k8V9+aYtvV3nSxo4ndMb6tfAdQx3fPxcBTwtk
         lnPx7ZlCEkkOrlEX+0V7dJwX5g2QYEEuYF3NZ6+BxGj7C+1sAP4tLit72N17ON3JrNik
         D2gw==
X-Forwarded-Encrypted: i=1; AL+hErGNQ++/Y7U3atzVKg2U/hkE6z4U+Q4m9y6AtN3OatUUNU0czOkRMaG96Swlat2VKGIpaGatwWCmkLE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFfmcCWrzz4HUsWw2RTE/mLBWCIiMjqcIdBBEojO/ks6ZAoh3pq
	rUOwnjcnOINeDhNCHZZneNTDKTy7JBGP56bEbVlGeV6pxz/sjRkBZ4qCTF3qRdKW7oCbJKVKWBR
	7xvb2tFwpHjAFKCZOjZ4/+vxMc4Macs61fzBaE2p3
X-Gm-Gg: AZFdTZdO5blprTn5EOh43JXIIhlyZoiEmn8AGy42GIDLMoH0LQRhL042hlBG4f4TIpE
	UM4Bp7CZKjK+l75NjzL7MbMMWsOUI8DzFDzllFN6EaU5HFzTIw4zjR6md68AWW5C/ECTB+elqsd
	wW9B+tUkA0ZArp17b1af+hsAkO6H13PhDNuuYmSYFKADIi0hTiBfuNOSdR03Au1cwj2G6QR1RoW
	KtrXM78fFO2BDCovdnf3p4Fa0WjQ4w14bcx3RBPkxZWXfMmj9NVL3MIq35ujBJ+oY13ijgsde1t
	pdkUoQOkUreJmKLXfL3gagiw+yHebZY/ZFnU7dgAfquzRlhPcHn/47kP/2Xya4qSHo1bG/Hsl87
	6GMizmaIfsCiUu6Zm4P4fnStIjgh3xBm33DSEfe8eAs2xyUAYHUQJGg7BRkr8RFo1weZvNn6yio
	3XDA==
X-Received: by 2002:ac8:6f16:0:b0:560:2717:ea68 with SMTP id
 d75a77b69052e-5605ab8d8bcmr1093921cf.9.1797529809338; Thu, 17 Dec 2026
 09:50:09 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797456751.git.avagin@google.com> <20261216225235.1537849-2-avagin@google.com>
 <ayPtg-4uSI4MMwsi@seanjc-mac.roam.internal>
In-Reply-To: <ayPtg-4uSI4MMwsi@seanjc-mac.roam.internal>
From: Andrei Vagin <avagin@google.com>
Date: Thu, 17 Dec 2026 09:49:55 -0800
X-Gm-Features: Aa3M54ogbJ_az9cKJA9uwwmXmTaKNxK_Wes2Z-g3JKJaZHQiDSoQUu3c1KHtT6A
Message-ID: <CAEWA0a4izUuxntpiDtd42Y=gmRk9C0oLkh-gCpp85LOcXJk2Sw@mail.gmail.com>
Subject: Re: [PATCH 2/3] KVM: Don't corrupt gfn_to_hva_cache if
 kvm_gfn_to_hva_cache_init() fails
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Jim Mattson <jmattson@google.com>, Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:11=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> On Wed, Dec 16, 2026, Andrei Vagin wrote:
> > A failed kvm_gfn_to_hva_cache_init() leaves the cache partially
> > initialized for the new range (generation, hva, memslot), while ghc->gp=
a
> > and ghc->len still describe the old one. The cache looks like a valid
> > cache of the old range, but every access through it fails with -EFAULT
> > until the memslot generation changes.
> >
> > This breaks callers that use ghc->gpa to decide whether the cache has t=
o
> > be re-initialized, e.g. the nVMX VMCS link pointer cache: after a faile=
d
> > init for an unbacked GPA, nested_vmx_check_vmcs_link_ptr() fails a vali=
d
> > VMLAUNCH/VMRESUME with the old GPA.
>
> I would much rather invalidate the GPA and HVA, e.g.
>
> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 40ad39e8b1c6..3c6f50d89953 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c
> @@ -3557,11 +3557,11 @@ static int __kvm_gfn_to_hva_cache_init(struct kvm=
_memslots *slots,
>
>         /* Update ghc->generation before performing any error checks. */
>         ghc->generation =3D slots->generation;
> +       ghc->gpa =3D INVALID_GPA;
> +       ghc->hva =3D KVM_HVA_ERR_BAD;

We can't clobber ghc->gpa in __kvm_gfn_to_hva_cache_init(), because
kvm_{read,write}_guest_offset_cached() pass ghc->gpa back into it on a
memslot generation mismatch.

If we decide to go this way, we will need to invalidate ghc->gpa in
kvm_gfn_to_hva_cache_init(). Yosry suggested doing that too. Please
read the comment below, maybe it will convince you that leaving *ghc
untouched is actually what most callers expect.

>
> -       if (start_gfn > end_gfn) {
> -               ghc->hva =3D KVM_HVA_ERR_BAD;
> +       if (start_gfn > end_gfn)
>                 return -EINVAL;
> -       }
>
>         /*
>          * If the requested region crosses two memslots, we still
>
> > It also breaks callers that keep using the old range after a failed ini=
t,
> > e.g. the Hyper-V VP assist page after a rejected write to MSR_KVM_PV_EO=
I_EN,
> > which shares the cache.
>
> Do we care?  If we do care, overlaying the VP assist page on the PV EOI s=
truct
> is a horrific hack that shouldn't exist, and kvm_lapic_set_pv_eoi() shoul=
d be
> responsible for restoring its cache.

It isn't just the Hyper-V VP assist page: kvm_pv_enable_async_pf(),
kvm_lapic_set_pv_eoi() (even for plain MSR_KVM_PV_EOI_EN), and
kvm_lapic_set_vapic_addr() all leave their state unchanged on a failed
kvm_gfn_to_hva_cache_init() and continue using the previously active
cache. In all cases, they follow the same idea that a failing operation
shouldn't silently break an already-enabled feature.

With the current change, no callers need to be modified. Invalidating
ghc on failure would require updating multiple callers to preserve or
restore their caches, which feels like a clue that it isn't what callers
actually expect (regardless of what was originally intended :)).

I don't have a strong opinion here and am ready to rework the patch if
you think invalidating on failure is the better approach.

Thanks,
Andrei
