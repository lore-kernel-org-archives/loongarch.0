Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461557;
	b=UBvhQPyaC+Z1j7iHx1l1YAnOb4RmmVWt0etjIFhRuTa+UHkP0hE+S9+m6xnnzpxqzGXu
	 IZPKhlSDByS0uhJ+OhYcDp1QywdB2CXlT5ryczPX1TVOlivf4WCRL6jgkpcFgA+PvW2mr
	 1gB66U1hHLue2vy+dt3OYL+QPmKNvZ/buTN14eBNTH95BYudQf3fqCenjNKG1WuR3LEBm
	 T3O3BRnLgzOljoLS+h0YFbMsYNjA9FpPx3LSiHY0BUm8K/WNJOVF/p64TCCbza3URRdhR
	 parMbE0WGt0c37JQ98ZwzXhP9ssF6ACNfbR09aoW2s9wrxM9mXkrGfuNUJdE6ECyNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=2ihkxbr4MAx6B2aXYzuyDqISyyoeSX9K5aSM7PjrziQ=;
	b=v5/W+3yi5/mz5VeiIf1CGKoYwXId/nn1cDk1Ecac/i7P4JzXFBFA5sEXoW5NqkCZCK12
	 3vJReHCTUtaC+uyXMIumJF0irLhSmH5r10oHbYnTFtpX2dlexwQHn07pYu1JQD6anJqy6
	 2dXAIpsqXvumFMu+32xY0UVgKAfJYuTxt1Yzelrcd1i/89VaejnzWIJwXhMuzElbntzHF
	 2+1uCg/2cL52YfWbOhIEPIYJ6jpaneQfX1GFsVWliecPqwAI5PguHnXK9H9bsuZ6f98Jo
	 emfYV3djmynXspbqYmGCawPG+f2v8CXjkUFwoLxA6GV4gwRqPG3C0Qt/kWZW6WD1vfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m6s3tyo1;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C681E606A321
	for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 22:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C681E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m6s3tyo1
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4cf8e45c10fso106776fac.3
        for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 14:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461556; x=1798066356; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2ihkxbr4MAx6B2aXYzuyDqISyyoeSX9K5aSM7PjrziQ=;
        b=m6s3tyo1Y6QbVirLK/H29sb99X5ut8X5SPpDwRlqFr8l+v+jAXw5x14yulL19x2q8n
         fphk8PGfufZeK+ItfOrjxktPFGhcU7gSI5BwTQM7PNTimF/HMY0XkYRy/nLINe7On1cM
         5g2x4WpoSmneSmrXhGVe+Vw0EqTqjdl9+Qbxovw3cl4tjnrM9Kt29Kgos8NVgXjYVGfq
         IlQC/zgeV/5yC++mQ4qky+RbpHaBdC9qEPS2X5hSGvuWGjpCRillUh0qlFn7JLqDPT6V
         +8MMFMDS4G4MwPS4uG6EfajjVKRfJdZFdXhsqdwWlgiU/ZibwWtP0z0uWMW63d3dKTKF
         ATiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461556; x=1798066356;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ihkxbr4MAx6B2aXYzuyDqISyyoeSX9K5aSM7PjrziQ=;
        b=zAZ1cXTDw3ztBaS9A5mJO9KVqoXwpgiU1BrZ7hwH6f7600/mA//SQZ+4zVIQZ+RLfE
         rxhf0bY7LkJP4i0RI6DpZchI3iuLkHEQ5x36MlExzXF/00igurYmFundFJwiuXn2Z/dX
         oOysZf4y7DY7gmKbmQpSyZRQ3cHFVEGKetZ4EwXxybpb2ivJPTEDBO1PfIoICLDLcPLb
         153KAM9UveQwM8gY14N801OAqqjRyn5F5MemgMedxj1kOdKgvpIlS+EpND+Q5y3dfWCC
         5PTUaNhnyW3bgvXBGukQWZfKLQNC/w2/a3CEcB5NmzBBNjders/9fc01Yuq5trroXFnW
         SsEQ==
X-Gm-Message-State: AB4q+uGBxhsvGkx73+qvMDL2RFgjffpchrzD8eHgYvdUrQcg+6TQAlbl
	o0mQa75O4Z1ZO9I46X9dVC+UeDfx2Ex30zL6+Gw4xOa8iocqQ/X296yosKxZUdLWwA69vtkmUX6
	giaJXag==
X-Received: from jaf7.prod.google.com ([2002:a05:6638:c0e7:b0:624:4795:b055])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f4e:b0:57f:4406:a223
 with SMTP id 5614622812f47-58241fcb421mr2873138b6e.0.1797461555506; Wed, 16
 Dec 2026 14:52:35 -0800 (PST)
Date: Wed, 16 Dec 2026 22:52:13 +0000
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <cover.1797456751.git.avagin@google.com>
Subject: [PATCH 0/3] KVM: Preserve gfn_to_hva_cache on failed init
From: Andrei Vagin <avagin@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>
Cc: loongarch@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Andrei Vagin <avagin@google.com>, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="UTF-8"

A failed kvm_gfn_to_hva_cache_init() currently leaves *ghc partially
overwritten with the new generation, memslot, and error HVA while
ghc->gpa and ghc->len still describe the previous range. Subsequent
cached accesses then fail with -EFAULT until the memslot generation
changes.

This affects both callers that rely on ghc->gpa to decide whether to
re-initialize the cache (such as nVMX's shadow_vmcs12_cache) and
callers that leave their enable/MSR/address state unchanged on error
and continue using the previously active cache (kvm_lapic_set_pv_eoi(),
kvm_pv_enable_async_pf(), and kvm_lapic_set_vapic_addr()).

Cc: Jim Mattson <jmattson@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Sean Christopherson <seanjc@google.com>
Cc: Yosry Ahmed <yosryahmed@google.com>

Andrei Vagin (3):
  LoongArch: KVM: Disable preemption while updating steal-time cache
  KVM: Don't corrupt gfn_to_hva_cache if kvm_gfn_to_hva_cache_init()
    fails
  KVM: selftests: Add test for failed kvm_gfn_to_hva_cache_init()

 arch/loongarch/kvm/vcpu.c                     |  14 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 tools/testing/selftests/kvm/include/x86/vmx.h |   7 +
 .../selftests/kvm/x86/gfn_to_hva_cache_test.c | 217 ++++++++++++++++++
 virt/kvm/kvm_main.c                           |  10 +-
 5 files changed, 246 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/gfn_to_hva_cache_test.c


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

