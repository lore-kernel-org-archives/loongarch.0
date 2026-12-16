Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461558;
	b=fQpm95wESEc3XyCfWMNz3PMRZhTzojSW1GThsRrDChBcoWG5H35m6DRIeUHo70q39Epp
	 hNBcy5RWltnhU88PHQFGNsEg36w//W3hsg4BB3RxDDwtxy+JkUPTzL8CFsP1vWpxgvXn0
	 17L+fjqzi0uNR5+Kh5IkMR/e9ZNqup2HAkwYIjcg1eZ+WmB22yFR+C1KKtcCqQbgB0L2G
	 JV0w2Yj6A3KZb8plnO7nN/LDvveHbKEnSmiv6vP6UjEnTPQ1Zkcb2pZEmg7uinAeglzDi
	 nxlo9dIPwW8jaUVd/PfCDrzLmBDZuUlpWbtvrkzTjED32EK6bzSOTYmAe5JD5w8Cyyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=m6T33h2zIioMzfEbR4064bujtx7EkUvRLJnvNnkfXpA=;
	b=Iz9KEjI1Eq7l55lKgxkKYoWA9LN4r04nzr5tubmfJaszuQW6/zrpKgWK7MFDJv+bvrDX
	 hhRxxytNw2W+TffBqeHLQ+PwMrzJ2QRrBIDcYKuaEwKkCyKmp0Y29c1wiNnR/ZFbfuWa7
	 /uzuv9GycG99tJTgcpBNQX3Av6npA7naRaZqbnmoMs4WPg7EhXgb2eTuiULsRE8JyXDi7
	 /Z+cayyR8NXRd2Xm/6y7cq7niXU75JG7adL/HcxH9TimVyYYDSYJvPBDIC/9FaufNlRNX
	 Dj0UoWPgm+93w6KHDMpgpmNiYzq7nhx8iPUQ2U5yHXdHHDdy5JkH90tlNscwC7gj70Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mq67kBKt;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DC9606A31D
	for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 22:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95DC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mq67kBKt
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4566537e644so116996fac.0
        for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 14:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461557; x=1798066357; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m6T33h2zIioMzfEbR4064bujtx7EkUvRLJnvNnkfXpA=;
        b=mq67kBKtSEL9uP/RPsoT0Bqc/Gwn40ihpFeT8VV1czTHDofPqHrn8CC7Grdrd8VCNG
         QPMkpOR13DOk33My5Y/LbNYfFmVO0rU+iSuCZOZHwiTIh/caeV6Hfx3are9U68k3zI2r
         XCwgb/7CGFPMb4rhZjMLH9LZonpsqaN4nnKbm3wkeUmcrSjLwvJLUps/zkVpZunx94Vl
         o+iDoEKrv/p6sjTlDPxCTnn9LA+iGgWhvshlfGNDnJe5DeQaZ7jFIq0tiz7Q77yORv1J
         yAVX/amX++FgoRmOc/DKzNYj2VLqfIlXS1yTNN5x4gnsqKaNHuFxrkfdv7+bPhdBItcm
         J2BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461557; x=1798066357;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6T33h2zIioMzfEbR4064bujtx7EkUvRLJnvNnkfXpA=;
        b=XCmFX5cOYUIGxBdpJcwof4Y81zlzIZ0V/mq2ZsQanNijAUlqAcHe4xvLzzF9+WlVTh
         shScgsOf0zZYSjcUjv3q+SDQaXg02eILI2Hw6FLYBlJvKqkVKWDeDdEV4cFH51jfVj7J
         ruyon64TRSiTDhfgT8EFzDJlpiw43lpNTnDI1UHuW1fp484PkDktWA9vrq9vR6pN3lLZ
         NyxirTF2biZcyGUmqpKDM6m2l5VCPE4/TI3kgJWh37/3dArK/Oz5v9HciccN91N9/DkL
         YCzpu4gWj/8mIicJqsHFOOsO87pPijX58BdRCzVorFG+D9BU5oNgKdo31ygyHJ1rQhAl
         VIzQ==
X-Gm-Message-State: AB4q+uGiag7eDHgUWyH/O2KmRkb54FKQbB/XiO6c5BgCYGbRJXnBsxgP
	r4EdmXMkJGg07318kWX5hSn/3Qh0NyJQT99budFnNABrpsIKJqkRCTyaX1VymgSXskYO9pTTGW4
	GaYp2jA==
X-Received: from ilei8-n2.prod.google.com ([2002:a05:6e02:61c8:20b0:54e:ab26:adde])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:5086:b0:580:2f48:858e
 with SMTP id 5614622812f47-58242568f6dmr2905508b6e.14.1797461557318; Wed, 16
 Dec 2026 14:52:37 -0800 (PST)
Date: Wed, 16 Dec 2026 22:52:15 +0000
In-Reply-To: <cover.1797456751.git.avagin@google.com>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <cover.1797456751.git.avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216225235.1537849-2-avagin@google.com>
Subject: [PATCH 2/3] KVM: Don't corrupt gfn_to_hva_cache if
 kvm_gfn_to_hva_cache_init() fails
From: Andrei Vagin <avagin@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>
Cc: loongarch@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Andrei Vagin <avagin@google.com>, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="UTF-8"

A failed kvm_gfn_to_hva_cache_init() leaves the cache partially
initialized for the new range (generation, hva, memslot), while ghc->gpa
and ghc->len still describe the old one. The cache looks like a valid
cache of the old range, but every access through it fails with -EFAULT
until the memslot generation changes.

This breaks callers that use ghc->gpa to decide whether the cache has to
be re-initialized, e.g. the nVMX VMCS link pointer cache: after a failed
init for an unbacked GPA, nested_vmx_check_vmcs_link_ptr() fails a valid
VMLAUNCH/VMRESUME with the old GPA. It also breaks callers that keep
using the old range after a failed init, e.g. the Hyper-V VP assist page
after a rejected write to MSR_KVM_PV_EOI_EN, which shares the cache.

Initialize a local copy of the cache and copy it to *ghc only on
success, so that a failed init leaves the current cache untouched.

Fixes: 6ad1e29fe0ab ("KVM: Clean up __kvm_gfn_to_hva_cache_init() and its callers")
Cc: Yosry Ahmed <yosryahmed@google.com>
Cc: Jim Mattson <jmattson@google.com>
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 virt/kvm/kvm_main.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index be9f4cc6e2ed..a9f4bed8d816 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -3528,7 +3528,15 @@ int kvm_gfn_to_hva_cache_init(struct kvm *kvm, struct gfn_to_hva_cache *ghc,
 			      gpa_t gpa, unsigned long len)
 {
 	struct kvm_memslots *slots = kvm_memslots(kvm);
-	return __kvm_gfn_to_hva_cache_init(slots, ghc, gpa, len);
+	struct gfn_to_hva_cache tmp;
+	int r;
+
+	/* A failed init must not corrupt a cache that may still be in use. */
+	r = __kvm_gfn_to_hva_cache_init(slots, &tmp, gpa, len);
+	if (!r)
+		*ghc = tmp;
+
+	return r;
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_gfn_to_hva_cache_init);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

