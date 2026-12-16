Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461558;
	b=RlSemUGi1t0zvOiHEjXM+Hdm2sajgr7Buh2kWU8czw/O4fvffzEDY1fwhd8+eYnTTmdR
	 m6HlXJl3OPbJwtzAM/7GbcSK/F4dxuLqTImrRKbwMyxOMECOdJGxlf60OCMDmacYm6bLR
	 ayJxEP5tFEpeo+Cy3EYHjuz8m8TvzAfaqbyOOCBYNkMCz8so5SKm/5UpZaNbuP3v5h/3Z
	 5EpISWc3/i4gsv1HHmBgnpC8LQ8oDmLq2HlBgAASdehKJ4g7wYHOybXCSuW08CD/SsXok
	 Av+zj2UQMYbKELDOYkX0IOVDOz2WMfYhLlKzUDwI/K1aqsn1V2/oIDWLex35Iy5+k1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lIL7gYsqNs0qZZGEB2l0t6g3ZahF477C+BlRb25ZvEU=;
	b=wg/0Idvbi9vAARmu+BnA7/IDLwShjNSWXUV0GuI/aOpxsXFwM9BKLon7erV9THjf5AZP
	 HHuEZSJKBPucTX7jQuuscwjTjGQCanJHr5FbfCPiKGPpZTb+Tb3XhT5LUOteQRRS/VooX
	 Uywxh7JLm0UhJCnVLCmTVzexIWtQ777i55fDlYjTgU++6INNDf1JWWVCbIrj3EGDeD904
	 mPjoZByRaG98dqMWSzbIyFzgO5h64eUDEfYFQf6lXatiaA/lJTYOv+Z3XgQThTWDR1nOq
	 sbgP/ldBnDhEG2CdZFV7lXGIBbJuFMw/bznq65hP201aFuXQLWEInReyv3917MPdhYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ScLnFlKh;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0AC606A332
	for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 22:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE0AC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ScLnFlKh
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b2d1eb484aso118692b6e.2
        for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 14:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461557; x=1798066357; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lIL7gYsqNs0qZZGEB2l0t6g3ZahF477C+BlRb25ZvEU=;
        b=ScLnFlKhDos6bmTGxjsBiDrEqNnlJ6RydGx4JnJgfAPoiy45yHrNFfIZovVLs/L4IT
         Mym3jqPX+cw4SsWXvw8LNtrarWknuNnZ7WwsaVyqN5cMg9THARubwCDhPvXrlcmW+CKP
         xaMCaETI+gUUcYvqdHP2lRbYper5p0D7O/GVkh6+A95yro/7RWkb0SR0CTDqG8HXS31h
         dk8Fds5AT9qV/7VysU9DBWyj5bqOWqjp3lPUiYhnhECbKRZBuFKKafXsMdW2eb5Mw2wu
         1Fqhz0qJBux1vaHkh4tSoqNbziaazcCq+hGRn/I5c3hmsNlkk01Rd5rtMeFAFyb7K7q+
         TlPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461557; x=1798066357;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lIL7gYsqNs0qZZGEB2l0t6g3ZahF477C+BlRb25ZvEU=;
        b=jus98IuF/RrP8BvQPRa3Gvxgl49GH/t0QDvSreyaZ19ir+CpB59fLlRLRu8NlbOIa0
         8hmoy5QjtmAsp+/5oYrH4tYE7D9tkbmgyuE96hkq48wzKXN18AjXAsqHd+Cn75HkLrc9
         r4f+XsTGGNYed1skZQZG2+RUgFWtuaw99nK5L6AElmi4Z+h+0y1w5DgH6aT3rsnGmj8p
         ZljWZNGQ6BRQO8ByQhFQE20edeLNE9ZdFBWtW88ka122HxFtZWmfOwBcz0sk4NSCcSoB
         YZhUQk9613wzUGxsD0Zi+kZD1SJIaaPNNz0lLPA2eYsa4M/HQkt70CKJtzXbaPTpWa2w
         bUhQ==
X-Gm-Message-State: AB4q+uGdt75TFUfpSoHlC1kKPM+qljdCd7Lp9mrF1nWd0e6aZ9D55z40
	yRZRawfxbZ1wEYFzoZW5Ki92az2ANlj4obPyEmQEv7CKrYvUUPovVjQ1u+xklIh/RyAEi5hFbK1
	maXR+ZQ==
X-Received: from ioben29.prod.google.com ([2002:a05:6602:3f5d:b0:9ea:3f2b:3781])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:3448:b0:580:36ec:ef5b
 with SMTP id 5614622812f47-5824266ffcemr2986915b6e.29.1797461556520; Wed, 16
 Dec 2026 14:52:36 -0800 (PST)
Date: Wed, 16 Dec 2026 22:52:14 +0000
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
Message-ID: <20261216225235.1537849-1-avagin@google.com>
Subject: [PATCH 1/3] LoongArch: KVM: Disable preemption while updating
 steal-time cache
From: Andrei Vagin <avagin@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>
Cc: loongarch@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Andrei Vagin <avagin@google.com>, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosryahmed@google.com>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
	Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
Content-Type: text/plain; charset="UTF-8"

kvm_update_stolen_time() runs from kvm_enter_guest_check() with
preemption enabled while vcpu_load() has registered kvm_sched_out().
If the vCPU thread is preempted during kvm_update_stolen_time(),
kvm_sched_out() -> kvm_arch_vcpu_put() invokes
kvm_vcpu_set_pv_preempted(), which also accesses vcpu->arch.st.cache.

This creates two races on vcpu->arch.st.cache:

1. Preemption inside kvm_gfn_to_hva_cache_init() can expose a partially
   updated cache to kvm_vcpu_set_pv_preempted() (e.g. updated generation
   with a stale memslot pointer on a memslot change, or updated gpa with
   a stale memslot once kvm_gfn_to_hva_cache_init() updates *ghc via a
   struct copy), causing a stale memslot dereference or an out-of-bounds
   set_bit_le() in mark_page_dirty_in_slot().
2. Preemption after kvm_gfn_to_hva_cache_init() succeeds and before
   mark_page_dirty_in_slot() can let kvm_vcpu_set_pv_preempted() fail a
   re-init and set ghc->gpa = INVALID_GPA, causing
   kvm_update_stolen_time() to pass gpa_to_gfn(INVALID_GPA) to
   mark_page_dirty_in_slot().

Disable preemption around updating and snapshotting @ghc (hva and
memslot), and pass the snapshotted memslot and local gpa to
mark_page_dirty_in_slot(). The memslot remains protected for the entire
function by the SRCU read lock held in kvm_enter_guest_check().

Cc: Tianrui Zhao <zhaotianrui@loongson.cn>
Cc: Bibo Mao <maobibo@loongson.cn>
Cc: Huacai Chen <chenhuacai@kernel.org>
Fixes: 9b486cdd032a ("LoongArch: KVM: Add paravirt preempt feature in hypervisor side")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 arch/loongarch/kvm/vcpu.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
index 76afd386abd2..32042e65fa12 100644
--- a/arch/loongarch/kvm/vcpu.c
+++ b/arch/loongarch/kvm/vcpu.c
@@ -155,6 +155,7 @@ static void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
 	u64 steal;
 	gpa_t gpa;
 	struct kvm_memslots *slots;
+	struct kvm_memory_slot *memslot;
 	struct kvm_steal_time __user *st;
 	struct gfn_to_hva_cache *ghc;
 
@@ -164,15 +165,24 @@ static void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
 		return;
 
 	gpa &= KVM_STEAL_PHYS_MASK;
+	/*
+	 * Disable preemption while updating and snapshotting @ghc so that
+	 * kvm_sched_out() -> kvm_vcpu_set_pv_preempted() cannot observe a
+	 * partially updated cache or invalidate it before we read its fields.
+	 */
+	preempt_disable();
 	slots = kvm_memslots(vcpu->kvm);
 	if (slots->generation != ghc->generation || gpa != ghc->gpa) {
 		if (kvm_gfn_to_hva_cache_init(vcpu->kvm, ghc, gpa, sizeof(*st))) {
 			ghc->gpa = INVALID_GPA;
+			preempt_enable();
 			return;
 		}
 	}
-
 	st = (struct kvm_steal_time __user *)ghc->hva;
+	memslot = ghc->memslot;
+	preempt_enable();
+
 	if (kvm_guest_has_pv_feature(vcpu, KVM_FEATURE_PREEMPT)) {
 		unsafe_put_user(0, &st->preempted, out);
 		vcpu->arch.st.preempted = 0;
@@ -195,7 +205,7 @@ static void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
 	version += 1;
 	unsafe_put_user(version, &st->version, out);
 out:
-	mark_page_dirty_in_slot(vcpu->kvm, ghc->memslot, gpa_to_gfn(ghc->gpa));
+	mark_page_dirty_in_slot(vcpu->kvm, memslot, gpa_to_gfn(gpa));
 }
 
 /*
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

