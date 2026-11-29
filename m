Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983730;
	b=sn0Y8+OU5izWB3oTzXKad4UeJBmLIkTX8ISfRi8moHFAx1IYBER2ChxC3uB70pHIbr5N
	 XsiavxzcqdI0RPokUsqlKXQ8MXeTC4sBekBDILeXabxnHVvaeWlN2ld9oOnJHTQLv8L59
	 KclVNX42dMwDf7yeXuMqjblvQmT2B9VcZqOA9AM3E7VoCNWPrgXZ0IWyUa4fkVKZLIVX0
	 oNhqlWzvvCJ+LJ/zcE180df86LeHgNpbYUEJ1yPPA4+TbdofqK5YiNXMJz3jEm1HwvFXB
	 old5wJ5JZwvTH3v36IXH6qmJKQZJQsjb0lqjrB9ZAstBsZvJRsNSGUeqbGMlqbYhpmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CHKBFWl9b3wYYmTM7OhHnzVQ2NjhljiITP8oBlnjhcc=;
	b=3z3ZmgvdG0uCS5EMsjNKwcfwoCyCVYH+gPvKJ9ygILvHJSvvhHVObD/glLmf/4s9RWbk
	 vW5NgA/TtQp5IhasL+AL6DGEW2on+B2ZO9dG0+TpsO9W+JTRdMdKWjtPYQFLL0L+D+H+Y
	 NiSnHRop4V+W13Namhnkn07Q4unxJj3bPKzP6uY5xpUDchlLbMiT8h5q4XGiUIX14wF1T
	 NQARWguHR7G0TDIL8Cg2F4WMOJ/lHGiriRwe+NrMRcXrpFcWZeoBmjsTd6N2JuQcOz06S
	 BSpbhmYkS/iAnfWSttPXlpIGp7tkQU9N8m7jFuBBeQ7SiH0W9UvmGD2/92oownwVa1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kgHuKACG;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22ADB606A33A
	for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 20:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22ADB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kgHuKACG
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so8961246eec.0
        for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 12:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795983729; x=1796588529; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CHKBFWl9b3wYYmTM7OhHnzVQ2NjhljiITP8oBlnjhcc=;
        b=kgHuKACGGQC+MG93kYthcHTzg4OCGQGw2SfNMQ4nyqqDhXBhLzKK/KelQxu9+18hcv
         BbRiFmsr1BJwQeMoSSzwVChm0psbV9QXJU+YMUl34ZKGmCmTBsSG9dF36Mq1D9xM/6ec
         kjB8VV/q0IEYLQy6/i93VZsr7ZeL94u7DpsJxIMT+p00qphLlh8UGBOAjLvCO54HCEA0
         e6lI0PA4OQ9vz8TJLo7rp4IqMAOZRZ957D7H2kl6pBcEC2Xy3zZCjGwTCr/yYJ/9Ckbe
         0eCFROr4TqPt+NJcpU2kzdClR1G7ZBXFCSbqQ+XvAvwkyMuD1v4jEqV11OGlYmMmUv4v
         vtAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983729; x=1796588529;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CHKBFWl9b3wYYmTM7OhHnzVQ2NjhljiITP8oBlnjhcc=;
        b=X0KcSEbEMoX8ADzsthrSZLfY9YUy8fVEnR6SfwFHk61/1kKy2IWDE2GmCJ2aIL/8xi
         8AoXx0+nxwLMM92v2aGL0i/ItjID74SHpoS6j9tMmItuXMsLwVVgTB5YZE1rl2aS3fxP
         a09SiE4xfYZgc2YO6tvLG8EJkUxWZqaJp3F8lRjRr77CeHFGLLsv0t9oDWV3nHLOHx4Y
         AAEisN/DG2KJ1EXCSbFtMM+YfShyr1oOl5wfeYpm/to+hC15WevaUFAmiH0v7RxZXody
         vYYNyzyAiukluUvJWurr9HdfMa0l3oK/XCZ/iF+HQaPhzjadISY7sPOxPnK66yX4MaG1
         1arA==
X-Forwarded-Encrypted: i=1; AL+hErHtGWrIaijGVXWhPRDEZhUryI/zeS4hYORa6l3pTmYH0q3du+oWnTgvx68aiPVJEdd3QO9CHNTIgm4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/EhhEww8K0bhT9Zk6RYb/lGKjJbAxtieuds+YilzsfhgrFoqc+
	fdETlAeuyt6oV2EjgD+ePTn+cMFm3o/vMO681WCP4umSbazKeyNx0BfpiovZ2l+vxqaqOtKBORr
	IxlpMGw==
X-Received: from dyrp21.prod.google.com ([2002:a05:693c:69d5:b0:36a:e67:fbc2])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:c3aa:b0:385:c28b:a4d5
 with SMTP id 5a478bee46e88-385c28baffbmr32205191eec.17.1795983728731; Sun, 29
 Nov 2026 12:22:08 -0800 (PST)
Date: Sun, 29 Nov 2026 12:22:02 -0800
In-Reply-To: <20261129202203.1183277-1-surenb@google.com>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261129202203.1183277-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129202203.1183277-2-surenb@google.com>
Subject: [RFC PATCH 1/2] mm: introduce should_retry_mm_fault() helper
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

Page fault handlers test VM_FAULT_RETRY in the result of handle_mm_fault()
to decide whether the fault has to be retried.  For a fault that was
handled under the per-VMA lock, this means falling back to handling it
under mmap_lock.

Introduce should_retry_mm_fault() and use it for these checks in the
per-VMA lock path of the architecture fault handlers, in
fault_signal_pending() and in mm_account_fault().  This keeps the set of
fault codes that request a retry in one place, in preparation for
splitting VM_FAULT_RETRY into separate codes.

The checks done after handling the fault under mmap_lock are left
unchanged.

No functional change intended.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 arch/arm/mm/fault.c          |  4 ++--
 arch/arm64/mm/fault.c        |  4 ++--
 arch/loongarch/mm/fault.c    |  4 ++--
 arch/powerpc/mm/fault.c      |  4 ++--
 arch/riscv/mm/fault.c        |  4 ++--
 arch/s390/mm/fault.c         |  4 ++--
 arch/x86/mm/fault.c          |  4 ++--
 include/linux/mm_types.h     | 12 ++++++++++++
 include/linux/sched/signal.h |  2 +-
 mm/memory.c                  |  2 +-
 10 files changed, 28 insertions(+), 16 deletions(-)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 0a09d4ff7718..48e2aa4dbb63 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -407,10 +407,10 @@ do_page_fault(unsigned long addr, unsigned int fsr, struct pt_regs *regs)
 		goto bad_area;
 	}
 	fault = handle_mm_fault(vma, addr, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..41165beccab0 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -718,10 +718,10 @@ static int __kprobes do_page_fault(unsigned long far, unsigned long esr,
 	}
 
 	fault = handle_mm_fault(vma, addr, mm_flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/loongarch/mm/fault.c b/arch/loongarch/mm/fault.c
index 2c93d33356e5..edbf700af18e 100644
--- a/arch/loongarch/mm/fault.c
+++ b/arch/loongarch/mm/fault.c
@@ -247,10 +247,10 @@ static void __kprobes __do_page_fault(struct pt_regs *regs,
 	}
 
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/powerpc/mm/fault.c b/arch/powerpc/mm/fault.c
index 806c74e0d5ab..eaadb8023eb2 100644
--- a/arch/powerpc/mm/fault.c
+++ b/arch/powerpc/mm/fault.c
@@ -503,10 +503,10 @@ static int ___do_page_fault(struct pt_regs *regs, unsigned long address,
 	}
 
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 04ed6f8acae4..742b2cc3b495 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -360,10 +360,10 @@ void handle_page_fault(struct pt_regs *regs)
 	}
 
 	fault = handle_mm_fault(vma, addr, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/s390/mm/fault.c b/arch/s390/mm/fault.c
index 46d828926009..3056b33496ec 100644
--- a/arch/s390/mm/fault.c
+++ b/arch/s390/mm/fault.c
@@ -303,9 +303,9 @@ static void do_exception(struct pt_regs *regs, int access)
 		return handle_fault_error_nolock(regs, SEGV_ACCERR);
 	}
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
index aa88370ce739..23edca8f0555 100644
--- a/arch/x86/mm/fault.c
+++ b/arch/x86/mm/fault.c
@@ -1341,10 +1341,10 @@ void do_user_addr_fault(struct pt_regs *regs,
 		return;
 	}
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 4c576e24ce42..7a80c904eab9 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1739,6 +1739,18 @@ enum vm_fault_reason {
 			VM_FAULT_SIGSEGV | VM_FAULT_HWPOISON |	\
 			VM_FAULT_HWPOISON_LARGE | VM_FAULT_FALLBACK)
 
+/**
+ * should_retry_mm_fault - Check whether a page fault has to be retried.
+ * @fault: The fault result returned by handle_mm_fault().
+ *
+ * Return: true if the fault was not handled and the caller has to retry it,
+ * false otherwise.
+ */
+static inline bool should_retry_mm_fault(vm_fault_t fault)
+{
+	return !!(fault & VM_FAULT_RETRY);
+}
+
 #define VM_FAULT_RESULT_TRACE						\
 	{ (__force u32)VM_FAULT_OOM,                 "OOM" },		\
 	{ (__force u32)VM_FAULT_SIGBUS,              "SIGBUS" },	\
diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..9e1334379296 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -448,7 +448,7 @@ static inline int signal_pending_state(unsigned int state, struct task_struct *p
 static inline bool fault_signal_pending(vm_fault_t fault_flags,
 					struct pt_regs *regs)
 {
-	return unlikely((fault_flags & VM_FAULT_RETRY) &&
+	return unlikely(should_retry_mm_fault(fault_flags) &&
 			(fatal_signal_pending(current) ||
 			 (user_mode(regs) && signal_pending(current))));
 }
diff --git a/mm/memory.c b/mm/memory.c
index 90fc7c395124..e0f1aeed713c 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6876,7 +6876,7 @@ static inline void mm_account_fault(struct mm_struct *mm, struct pt_regs *regs,
 	bool major;
 
 	/* Incomplete faults will be accounted upon completion. */
-	if (ret & VM_FAULT_RETRY)
+	if (should_retry_mm_fault(ret))
 		return;
 
 	/*
-- 
2.56.1.839.g22a8290db9-goog

