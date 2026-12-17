Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534409;
	b=XYav1006ytrRKCa5Ae1EsOg+yxHWylHsUHGZkPQyG2VPL9B2RLLWFZ+lzJ80PGk69l7Z
	 AIihhBhNAnOB6jaw3L32mbmf8j2daUrhC/JJCz6Z6cABB/J2DQ38R7Los2c7LB4k4KR+L
	 C0odcSV7JEzBc/VGnMS35QeBgY3WG5T3/KVYuc07SwMubeP4eTmEQ1fJjU06bvZxaUoPW
	 FJu+ItnJkT3T9kpypOY3kA0OnOtj7/D5zKaY86gchDTEyY3LAH5fR4VcKRUyUU/3wHHB5
	 3n52aWiGGnpka5TVgRHVULkYKamC84e8WCmUVzvAM2DvH8weA/lwT4u4Ve4RHJQe60A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=cI0oJBHDqxALczUSZahVHfxDth5gE2narjWkoZFM5ZI=;
	b=RrC8SlImobRtGX/OU8VAdE10c/bbxZ7kBdtHVhCJRycrOfAwr+g70DzzVBFC3tRN5qzi
	 wo9cy7cMyXy4oUN2gkCfb5+H2K/0yr8WvQvOGfQWmAVBSHhwIMpPSnpMAMnJXKBJHwq2c
	 Uetq0hTCe6RTmouv+wMJJv7nalAvpd55A4uRJ7x7ksVBU6kcTwF7wCcVnV4qYPUCm53GK
	 6lbs4fZ8krOHSPvbJNz/CZuX0ncRrnalSc4C7S1YrH+1S92eq74mRxrIYiYnRJl3n8/UV
	 bVq46kmvQJaMvmaErT9Ao9PZOMiFX+qWkA6oGMpQmpeUtsUZWPNjDqhSVwRcAGuoqwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V6at6rYs;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E90606A329
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 19:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E90606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V6at6rYs
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so795911a12.1
        for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 11:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534408; x=1798139208; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cI0oJBHDqxALczUSZahVHfxDth5gE2narjWkoZFM5ZI=;
        b=V6at6rYskgMFZd+mV9rvUuWPcgXPq6JhCHDWrrkXw5F/F62FJm5Hu4v2YuZdMMLARp
         sM0ASbCfRsnV8zi4HSTAbf4iaKJPYi2B75ahTN+YpuM4gA0qap563yr/oZbQPO2Vk1RO
         MvbCucgzbdRXmOeaKmilJa5vGlD1u9gpyTGNM+dJaRnEo73U24MB3CuoPNSCRWqy2thV
         bNJd0uSX9PPtRU+4vNWcbQDBQtSO8rtMSPkjM7GZxZfw06icqp6wZ3Y6Dx0N4aoe+Yj4
         m/I7BLm7fq7wQI+GxQTvQg1BYzqVB5g8rylxK0WZNzdqirtoN5MiYwe4PrQUaQTxUmQk
         bHqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534408; x=1798139208;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cI0oJBHDqxALczUSZahVHfxDth5gE2narjWkoZFM5ZI=;
        b=xz4Rbak4DpyH1+pHuE5OUb4xsIPFrJ/9O0d8KPyOoxcN8GZ/kmQkYr+aOmdgKO2+cH
         81uaONMybdzLkDnmcFXyDj079ILCUrPRtdxuVgbNrWI+g2XQfwBJX3VpmO8IXZcuLa3w
         KOgDrWz6bFIN2Q9POa9CZCn51teDqJF3uuTcj+CK/bXIO9B4zAmGL/BRvBwdvzfjpBe6
         beIPkiRf5ahwPfuGT39uNvtQwQZ0yo83/hX7rDeeby1ozcB3ASRiXgEJgIjgcptcAZsI
         GJNlZDEj3ijPjafOH5ic42ZRK9XaT2IVTPf5lKjjFFnuSPExfABJ2SOmm74ytHAL2U5A
         4WWg==
X-Forwarded-Encrypted: i=1; AL+hErF28blgQzIjqhlwDv3e5YW3CEytwSrUd3P3ABaBRhM4J69Q2ywPgx+hvdIlQmfKdb3E+qghIUu5y6s=@lists.linux.dev
X-Gm-Message-State: AB4q+uF/shXPJa705sfbzgTRuVnqG0z0Ci7JdiLDCz0i9w/5sCmP9IRY
	d6uaOhPP+EPoZsvw8/InceHqSEhV585CQx1eLgaLX1jtsr1Oj01+rD8EyHJINVM8JRSRwUNuspX
	SXRMtMQ==
X-Received: from pgzz9.prod.google.com ([2002:a05:6a02:6829:b0:ce3:cbb8:ae46])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:3282:b0:42a:2412:a5e3
 with SMTP id adf61e73a8af0-42a2412a65emr2498346637.32.1797534407985; Thu, 17
 Dec 2026 11:06:47 -0800 (PST)
Date: Thu, 17 Dec 2026 11:06:47 -0800
In-Reply-To: <CAEWA0a4izUuxntpiDtd42Y=gmRk9C0oLkh-gCpp85LOcXJk2Sw@mail.gmail.com>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <cover.1797456751.git.avagin@google.com> <20261216225235.1537849-2-avagin@google.com>
 <ayPtg-4uSI4MMwsi@seanjc-mac.roam.internal> <CAEWA0a4izUuxntpiDtd42Y=gmRk9C0oLkh-gCpp85LOcXJk2Sw@mail.gmail.com>
Message-ID: <ayQyx_byBAYV3E6v@seanjc-mac.roam.internal>
Subject: Re: [PATCH 2/3] KVM: Don't corrupt gfn_to_hva_cache if
 kvm_gfn_to_hva_cache_init() fails
From: Sean Christopherson <seanjc@google.com>
To: Andrei Vagin <avagin@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Jim Mattson <jmattson@google.com>, Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026, Andrei Vagin wrote:
> On Thu, Dec 17, 2026 at 6:11=E2=80=AFAM Sean Christopherson <seanjc@googl=
e.com> wrote:
> >
> > On Wed, Dec 16, 2026, Andrei Vagin wrote:
> > > A failed kvm_gfn_to_hva_cache_init() leaves the cache partially
> > > initialized for the new range (generation, hva, memslot), while ghc->=
gpa
> > > and ghc->len still describe the old one. The cache looks like a valid
> > > cache of the old range, but every access through it fails with -EFAUL=
T
> > > until the memslot generation changes.
> > >
> > > This breaks callers that use ghc->gpa to decide whether the cache has=
 to
> > > be re-initialized, e.g. the nVMX VMCS link pointer cache: after a fai=
led
> > > init for an unbacked GPA, nested_vmx_check_vmcs_link_ptr() fails a va=
lid
> > > VMLAUNCH/VMRESUME with the old GPA.
> >
> > I would much rather invalidate the GPA and HVA, e.g.
> >
> > diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> > index 40ad39e8b1c6..3c6f50d89953 100644
> > --- a/virt/kvm/kvm_main.c
> > +++ b/virt/kvm/kvm_main.c
> > @@ -3557,11 +3557,11 @@ static int __kvm_gfn_to_hva_cache_init(struct k=
vm_memslots *slots,
> >
> >         /* Update ghc->generation before performing any error checks. *=
/
> >         ghc->generation =3D slots->generation;
> > +       ghc->gpa =3D INVALID_GPA;
> > +       ghc->hva =3D KVM_HVA_ERR_BAD;
>=20
> We can't clobber ghc->gpa in __kvm_gfn_to_hva_cache_init(), because
> kvm_{read,write}_guest_offset_cached() pass ghc->gpa back into it on a
> memslot generation mismatch.

Yeah, I belatedly realized that too. :-(

> If we decide to go this way, we will need to invalidate ghc->gpa in
> kvm_gfn_to_hva_cache_init(). Yosry suggested doing that too. Please
> read the comment below, maybe it will convince you that leaving *ghc
> untouched is actually what most callers expect.
>=20
> >
> > -       if (start_gfn > end_gfn) {
> > -               ghc->hva =3D KVM_HVA_ERR_BAD;
> > +       if (start_gfn > end_gfn)
> >                 return -EINVAL;
> > -       }
> >
> >         /*
> >          * If the requested region crosses two memslots, we still
> >
> > > It also breaks callers that keep using the old range after a failed i=
nit,
> > > e.g. the Hyper-V VP assist page after a rejected write to MSR_KVM_PV_=
EOI_EN,
> > > which shares the cache.
> >
> > Do we care?  If we do care, overlaying the VP assist page on the PV EOI=
 struct
> > is a horrific hack that shouldn't exist, and kvm_lapic_set_pv_eoi() sho=
uld be
> > responsible for restoring its cache.
>=20
> It isn't just the Hyper-V VP assist page: kvm_pv_enable_async_pf(),
> kvm_lapic_set_pv_eoi() (even for plain MSR_KVM_PV_EOI_EN), and
> kvm_lapic_set_vapic_addr() all leave their state unchanged on a failed
> kvm_gfn_to_hva_cache_init() and continue using the previously active
> cache. In all cases, they follow the same idea that a failing operation
> shouldn't silently break an already-enabled feature.
>=20
> With the current change, no callers need to be modified. Invalidating
> ghc on failure would require updating multiple callers to preserve or
> restore their caches, which feels like a clue that it isn't what callers
> actually expect (regardless of what was originally intended :)).
>=20
> I don't have a strong opinion here and am ready to rework the patch if
> you think invalidating on failure is the better approach.

Nah.  I hate the (existing) code, but I agree that unwinding in
kvm_gfn_to_hva_cache_init() on failure is the least awful fix without non-t=
rivial
rewrite.
