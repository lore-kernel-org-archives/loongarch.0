Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516677;
	b=2sbo7kkAfuR7mfkxiay4lGJx5OC+TsWdAsg5xL3klwZ2a7W2uVdjamSxq/5sV7U34IMz
	 S6DzXJ0KBg4u1bBofTxaSn9oZjjuN+cKvcRC2r16/m+1OCocUgRYlGCUmYcG2AOKTBp93
	 3AepSEh3zLmQbHdmlTuZM6u+fhDJ2suZ++bpfLNQl0KvETXxruvG7gxR6DPHX/+FtoHNn
	 OCxjiPYix4zWByHukSQoSDikkJyQwR2TAKr4YDVljuqX/t2X+I3QR8dUVqbhsJC783JWy
	 G4pVn9LxybMp0JLQpLLEoYUdSKh/NMgeScT5leNUtrae63npNd7e9ODwE01ha6Cv/Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MUTkGbW9zV8xQqWwHkfFpydlxxyqZ9K/cOxvY4xwUD0=;
	b=xp1K0y9cRzFjVjtADLjAeLjgFeWgF2MEQUmoor+081cvWceGsAI97wdjuhUGw9mPT35E
	 wiU+0yV2a3NLnSuf5PL2DK4T50cAqPCqui/tATjoZZlef2IgPbkj8jU+HVdpXGgtuo0gn
	 T63IU5U/i3pxr8m3/PZc7/YDZDZ01wreySO7lWmEKwts/pBttGxHHclyWtOfBJInEQvte
	 d5bk/0HpQdLJZHM2XWMJEYst+t92znU1isFPt0l9AAbdKa7n9tCBPzm/O4RMfU4Fhj+AT
	 +rP6AuZnhzeLUfKKjtHiacgkfgR+Gjaiu9ozipSrMh2r7HCm0Ga79aT01Di9p3Woj2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EIqqkoDU;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D534B606A329
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 14:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D534B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EIqqkoDU
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f52b177bb7so11302885ad.3
        for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 06:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797516676; x=1798121476; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MUTkGbW9zV8xQqWwHkfFpydlxxyqZ9K/cOxvY4xwUD0=;
        b=EIqqkoDU2wx0yHLEB6BI6GxtZBMHMRbH3L1u94g8DPO3yNFMTVPYxHBP3DY38EYAn4
         T7iwV0P+VLoD5yUa+KRFU7Ytm6/b9WsFt1VB3OojUXvkibEQu+h+a2A+RJvEBiQnCKKo
         VPgtdPiuzSm0TMmGDolX/Hwmz5xQOMcQ0orsOpQDLSRQ4JthiDXaiS+L27fIqwEcQpYw
         9mf29HY6sgTT/SlcQm/w8RlEzYRQMMIHNCgO+QxHN739dTrcvykh+hArkftWiwXApckb
         1Hm6CTIApTZ7AVFY0+Pix2+YRICdGdSlHHAaO2acF3i5FOSSVH6k9bMwDOGkzlsTYFme
         R0xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516676; x=1798121476;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MUTkGbW9zV8xQqWwHkfFpydlxxyqZ9K/cOxvY4xwUD0=;
        b=ZNF9TyVJmnuxY/1mhOHP9BJCRu8sGXb1620dn7e89gBn3bU2YcDAD62MAm8grDXhZv
         zpE27Z16QswtYudH57eBhDdgunV8/cLsjsX05Y+iXREGSTNT/8AClVgj08MaxQ5CV/0o
         UdXvqcYbecUmvNkkfPVi1y9EB1TK3Ozrep9w/J274kifE0hP0U5AXJqUP2cILa2jFndB
         HeNGGyaXaMA6qCT8o+hwyGX/8Nms+Ca+LL3BCs9RUh31XQjJo7jVMhvAz1vLOY+y7wi9
         yr6TrLpBEvtJ9qq6UdSprUQLzIRm4jg48+eKmf0AwqEfJXvedZrI3uyf2IJmGiuIAFaY
         iqxA==
X-Forwarded-Encrypted: i=1; AL+hErEy0xpgh2CsbA4Ne56cs9bAATwVpEmpMK6dvhWNxh1Y7B8BhKhc9/bnmuZmdXMtsvqXl0EZjo5UFJc=@lists.linux.dev
X-Gm-Message-State: AB4q+uG6iCTmNjcNm4FCHMkBb9L2tSBFe3YZNX79olw9s6BvlmY7T9bd
	uDhMOX//dEIulq2PykuTc0/lQme9j4e3mOvK0oFcvj4b3JJhwGQJJz9yfjz56B5uqmsKOqNg1zL
	wOcUXtQ==
X-Received: from plbmg5.prod.google.com ([2002:a17:903:3485:b0:2f0:37ba:7b3a])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:da92:b0:2e9:a16b:c251
 with SMTP id d9443c01a7336-2f5488dc775mr20498445ad.3.1797516675838; Thu, 17
 Dec 2026 06:11:15 -0800 (PST)
Date: Thu, 17 Dec 2026 06:11:15 -0800
In-Reply-To: <20261216225235.1537849-2-avagin@google.com>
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
Message-ID: <ayPtg-4uSI4MMwsi@seanjc-mac.roam.internal>
Subject: Re: [PATCH 2/3] KVM: Don't corrupt gfn_to_hva_cache if
 kvm_gfn_to_hva_cache_init() fails
From: Sean Christopherson <seanjc@google.com>
To: Andrei Vagin <avagin@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Jim Mattson <jmattson@google.com>, Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 16, 2026, Andrei Vagin wrote:
> A failed kvm_gfn_to_hva_cache_init() leaves the cache partially
> initialized for the new range (generation, hva, memslot), while ghc->gpa
> and ghc->len still describe the old one. The cache looks like a valid
> cache of the old range, but every access through it fails with -EFAULT
> until the memslot generation changes.
> 
> This breaks callers that use ghc->gpa to decide whether the cache has to
> be re-initialized, e.g. the nVMX VMCS link pointer cache: after a failed
> init for an unbacked GPA, nested_vmx_check_vmcs_link_ptr() fails a valid
> VMLAUNCH/VMRESUME with the old GPA.

I would much rather invalidate the GPA and HVA, e.g.

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 40ad39e8b1c6..3c6f50d89953 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -3557,11 +3557,11 @@ static int __kvm_gfn_to_hva_cache_init(struct kvm_memslots *slots,

 	/* Update ghc->generation before performing any error checks. */
 	ghc->generation = slots->generation;
+	ghc->gpa = INVALID_GPA;
+	ghc->hva = KVM_HVA_ERR_BAD;

-	if (start_gfn > end_gfn) {
-		ghc->hva = KVM_HVA_ERR_BAD;
+	if (start_gfn > end_gfn)
 		return -EINVAL;
-	}

 	/*
 	 * If the requested region crosses two memslots, we still

> It also breaks callers that keep using the old range after a failed init,
> e.g. the Hyper-V VP assist page after a rejected write to MSR_KVM_PV_EOI_EN,
> which shares the cache.

Do we care?  If we do care, overlaying the VP assist page on the PV EOI struct
is a horrific hack that shouldn't exist, and kvm_lapic_set_pv_eoi() should be
responsible for restoring its cache.
