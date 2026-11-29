Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983728;
	b=c39z8xZcqRiIddzYSyRswix5JxGoh6UMPZwxfAQkUG6b348vEJYCaK33FNGDMlRPWZTX
	 5qm3FD3vStSmHlSdX+IrLS+6VTorDphiWEXgtOXcXRWCGy42asAvlx+20TH/fLeGpA5K3
	 ZhkzbocdXVUxMQhcYPgwpXo1jXErFzGFVdJOoPlEddMF2JTxWgD2LJc84Zf1PUXOrCofQ
	 w5+2tiLWt035rleWraC+FTtTBFrNeUX6CiM9kFiFn3va1Ao+V9F6n3lfvqmjSdqgnlI3x
	 z6vj7E9G1IAPTa9RVhqG4OUl6aZlH2D+UwuR2Ja7jSEiODJrN41N6cuPUz41emQMd+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=msyIQ0zByGrOualZNhJ148I8FSacYFmBKjOmZVvRDzM=;
	b=xuL3t07pxiQKlQ5U5J6vE4HBB/1bWxosguk6JoTYEZBu1uxjQ4as6s+csDLSKZkPUbMq
	 wFCH11ro+0h5UgTXv8FHryFpXeCB6ZRkpi3k8/eHX+PWhtIKZji/k3V2SYCIFVZPlI7zP
	 qEJQoIjQRcB9/9S70thj1e0rXFFDlBx42TulTxh++yDNpuLIsdtctSt31Wv8uvC11vLze
	 LcI0wcX0i7PJTBlN2XxxgpbhLgXVcciXVso8px/3YZrbQ7duN3e1u5to5JMnQ8U/gzN8C
	 amPH7gxQCdKfYXOsSGErw8TKKLz/Xu04UcWaesJtPrylNBOz7ZLuUBVZodtQCD7UPtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=San63Utr;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4878606A325
	for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 20:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4878606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=San63Utr
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b3b45597c7so2543591c88.1
        for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 12:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795983727; x=1796588527; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=msyIQ0zByGrOualZNhJ148I8FSacYFmBKjOmZVvRDzM=;
        b=San63UtrQN3fgSdnnyZk1LcXYhjPCBkV9l2+7saMKbCLN3dM+syo9eiGHI1/LDnBWY
         yPKpdhUXeCkOcJqaWGHr5Ty6Jbd2zueiEF6RdgaWzM9gmaZDeM50yuEBQ/eIImAYuetO
         gmr7lpFi7wokiYXfOKElGrwB5YHlH7Q4NMrLSalVi7xZ1YS/WgBDRw7PZEy7Rca0kviW
         iWc3T/nHrjSffvcT/l/jKpxNEIIUZfl9uDxsDHvPqAJt+AjOKbpzwSsk7onMlPZMH0yR
         fxCKHsW3u9lB3XBLpGKOXUmHz9EIYxWRXfHfYIMlu5Sf1Hnesuzn/kcoCIgLbbo8mKf+
         xOww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983727; x=1796588527;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=msyIQ0zByGrOualZNhJ148I8FSacYFmBKjOmZVvRDzM=;
        b=xOWgTaLH9c9rpqEEXmkpXKmKLQQd3goEDWv195xuGSJiE7uUEWjc2TnLZ1sbuD+OBi
         tOlA/beKPAxSnaXb56VKe/enfBTJeKSqFbAUGWpRMct5V2wM7yUq97dC2g0nSyUTycfc
         4cPHj9Lfw6Ngkc6CRxzNeLgtgWfT68ouj6qXizZEkLoNQ8fFRc0J9ZhC7rKSYgXUjgRc
         Jft7VqWGuC0YwB4XSPjoBRvp4INUgsLJ9vtErvZgy6HerGL69+28lEzqGrnDdSn73uUO
         aXrSoQ0ijC/Gl8LUEXB+/JVM8xdmvypGe2M67RTpyVu+IUq8bJCDpycCCevk3/DAOo7j
         usyw==
X-Forwarded-Encrypted: i=1; AL+hErEru40wk4vPLHJ1/YNvRfzgtSeo3m63kdECdvz1yUckk0Nh8Hjrn8/iBqusBuv+WPz/9SRVHdcm2ig=@lists.linux.dev
X-Gm-Message-State: APuU4Z8jPxscCuu/G09jQIeqxPYlCfB5Hq927wvJeHy+g0qpoTyUzKJH
	4jtPN98+Q/Lw6moyAOf285ZIotO9eBVpUQECzQVoSvOqZ3vPOgpYr/SkJip9eC1hKdFC1Hsfd54
	c1eiyVA==
X-Received: from dldz13-n2.prod.google.com ([2002:a05:701b:418d:20b0:15d:6b8d:2adc])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b044:10b0:181:73fc:e53
 with SMTP id a92af1059eb24-1b5568e7699mr34510073c88.29.1795983726433; Sun, 29
 Nov 2026 12:22:06 -0800 (PST)
Date: Sun, 29 Nov 2026 12:22:01 -0800
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129202203.1183277-1-surenb@google.com>
Subject: [RFC PATCH 0/2] mm: separate the fallback to mmap_lock from VM_FAULT_RETRY
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, willy@infradead.org, ljs@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, jannh@google.com, ziy@nvidia.com, 
	baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com, 
	dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev, 
	usama.arif@linux.dev, kas@kernel.org, muchun.song@linux.dev, 
	osalvador@suse.de, dave.hansen@linux.intel.com, luto@kernel.org, 
	peterz@infradead.org, linux@armlinux.org.uk, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, 
	kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-doc@vger.kernel.org, Suren Baghdasaryan <surenb@google.com>
Content-Type: text/plain; charset="UTF-8"

VM_FAULT_RETRY is returned from the page fault path for two different
reasons.  Usually it means that the fault handler had to drop its lock,
typically to wait for something, and the fault has to be handled again.
With per-VMA locks it is also returned when the fault can not be handled
under the per-VMA lock at all and has to be handled under mmap_lock. The
architecture fault handlers can not tell these two cases apart, so every
VM_FAULT_RETRY from a fault handled under the per-VMA lock results in a
retry under mmap_lock.

This series separates the two cases:

Patch 1 introduces should_retry_mm_fault() and uses it in the per-VMA lock
path of the architecture fault handlers, in fault_signal_pending() and in
mm_account_fault() instead of testing VM_FAULT_RETRY directly.

Patch 2 introduces VM_FAULT_RETRY_LOCK_MM and returns it from the places
that fall back from the per-VMA lock to mmap_lock: vmf_can_call_fault(),
__vmf_anon_prepare() and the device private paths in do_swap_page() and
do_huge_pmd_device_private(). VM_FAULT_RETRY keeps being returned in all
the other cases.

should_retry_mm_fault() accepts both codes and the architecture fault
handlers keep retrying under mmap_lock in both cases, so no functional
change is intended.  The series only makes the reason for the retry
visible to the callers of handle_mm_fault().

Only the checks in the per-VMA lock path are converted.  The checks done
after handling a fault under mmap_lock still test VM_FAULT_RETRY, since
VM_FAULT_RETRY_LOCK_MM is never returned there.

Drivers and filesystems that return VM_FAULT_RETRY are left unchanged.
panthor_gem_any_fault() might return it after dropping the per-VMA lock
and waiting, which is treated as a generic retry.

The series is based on mm-unstable.

Suren Baghdasaryan (2):
  mm: introduce should_retry_mm_fault() helper
  mm: split VM_FAULT_RETRY_LOCK_MM out of VM_FAULT_RETRY

 Documentation/filesystems/porting.rst |  4 ++--
 arch/arm/mm/fault.c                   |  4 ++--
 arch/arm64/mm/fault.c                 |  4 ++--
 arch/loongarch/mm/fault.c             |  4 ++--
 arch/powerpc/mm/fault.c               |  4 ++--
 arch/riscv/mm/fault.c                 |  4 ++--
 arch/s390/mm/fault.c                  |  4 ++--
 arch/x86/mm/fault.c                   |  4 ++--
 include/linux/mm_types.h              | 23 ++++++++++++++++++++++-
 include/linux/sched/signal.h          |  2 +-
 mm/huge_memory.c                      |  2 +-
 mm/hugetlb.c                          |  9 +++++----
 mm/internal.h                         |  2 +-
 mm/memory.c                           | 20 +++++++++++---------
 14 files changed, 57 insertions(+), 33 deletions(-)


base-commit: 890dc639d8a33e674caa7ea9993dbd2416660447
-- 
2.56.1.839.g22a8290db9-goog

