Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532325;
	b=kJIK+UBUsKnyRnwTamepQ8Krhm2628YpfY92g1KX5rHp3SmY/rn11jjIQ87Ev9wWMbaf
	 6/mr+NIJ+FPa56Iql9aP6zJsYdT6SqjfBZXWGmlCjtbBHenCQRt2ETdC2ESKRRu783dOM
	 c0W0iRWWH6EjcxyMbj5DobhYH1Sp0KtZUtcNZSWwBbX+ty0BxaivxQ66Epais88Ei7i2R
	 wvXPy6ibsh3A3qw50VY32TrTG350xERz5+OWhsxqEC8wzNHoYpQQ8P2Cs+TjFl8qSzH59
	 SWJyQXdQ7P38Ya775O6A/YToxAegq+Ytmthn6WX3WeWv46Imtbs9SozhdaJy7C5XRoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532325;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=8A8+nXZeizPvortllQ5hLajsV5cRkHTAa1i/pIEtzOE=;
	b=iv8IXCyF+WBoTf6ildtx5LdFMM9Oh6675y8dXLb0sm00FYiaNwmRxtbP/mNkt/SboRkG
	 hg1+jrlv3Lo6lchEhGN8+NHa64o59SxuqTggQ54WwNQWoUuq5uUxP3/xM15WgAKyEzHlR
	 JhbWt4BYNG2EnOy2WLrqJnGkqgdwriF7zqYkWaFr/bd4FIc+CTgDFKXUOHL1MSS1q/nmB
	 NHbDrbqzD/Vu6au3NWMs606I8PjlfKaB0YWfkq8cRdjjTgn8rGudB1kXEVrsJfT9ye6Jd
	 jJs+DjjCWTPXphxpITLirrp5DxW5AD/V/j0kNdO+WcZgkJOiJUuVQ0O0Taffxon/Nwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F4B5606A684
	for <loongarch@lists.linux.dev>; Tue, 29 Dec 2026 08:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4B5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8AxX9PibDNr2BgtAA--.55271S3;
	Tue, 29 Dec 2026 16:18:42 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxXuDhbDNrCigAAA--.214S2;
	Tue, 29 Dec 2026 16:18:42 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev
Subject: [PATCH v3 4/5] LoongArch: KVM: Move page table walker out of lock in kvm_arch_flush_shadow_all()
Date: Tue, 29 Dec 2026 16:18:10 +0800
Message-Id: <20261229081811.3406003-5-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261229081811.3406003-1-maobibo@loongson.cn>
References: <20261229081811.3406003-1-maobibo@loongson.cn>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxXuDhbDNrCigAAA--.214S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

kvm_arch_flush_shadow_all() is only called from
kvm_mmu_notifier_release(). At that point mm_users is zero and no vCPU
can be running, so after kvm->arch.pgd is published as NULL under
mmu_lock no new walker can obtain the old page table root.

Move the kvm_ptw_top() teardown walk out of mmu_lock to shorten the
critical section and avoid holding the lock while freeing the whole
page table tree.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 arch/loongarch/kvm/mmu.c | 40 +++++++++++++++++++++++++++++++++-------
 arch/loongarch/kvm/vm.c  |  7 +++++--
 2 files changed, 38 insertions(+), 9 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index e0217b4b2d9c..144c5757d95d 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -300,12 +300,14 @@ static void kvm_flush_range(struct kvm *kvm, gfn_t start_gfn, gfn_t end_gfn)
 	INIT_LIST_HEAD(&ctx.list);
 
 	spin_lock(&kvm->mmu_lock);
-	ret = kvm_ptw_top(kvm->arch.pgd, start_gfn << PAGE_SHIFT,
-			  end_gfn << PAGE_SHIFT, &ctx);
+	if (kvm->arch.pgd) {
+		ret = kvm_ptw_top(kvm->arch.pgd, start_gfn << PAGE_SHIFT,
+				  end_gfn << PAGE_SHIFT, &ctx);
 
-	/* Flush vpid for each vCPU individually */
-	if (ret)
-		kvm_flush_remote_tlbs(kvm);
+		/* Flush vpid for each vCPU individually */
+		if (ret)
+			kvm_flush_remote_tlbs(kvm);
+	}
 	spin_unlock(&kvm->mmu_lock);
 
 	/*
@@ -337,6 +339,9 @@ static int kvm_mkclean_gpa_pt(struct kvm *kvm, gfn_t start_gfn, gfn_t end_gfn)
 {
 	kvm_ptw_ctx ctx;
 
+	if (!kvm->arch.pgd)
+		return false;
+
 	ctx.ops = kvm_mkclean_pte;
 	ctx.flag = 0;
 	kvm_ptw_prepare(kvm, &ctx);
@@ -362,6 +367,9 @@ void kvm_arch_mmu_enable_log_dirty_pt_masked(struct kvm *kvm,
 	gfn_t start = base_gfn + __ffs(mask);
 	gfn_t end = base_gfn + __fls(mask) + 1;
 
+	if (!kvm->arch.pgd)
+		return;
+
 	ctx.ops = kvm_mkclean_pte;
 	ctx.flag = _KVM_HAS_PGMASK;
 	ctx.mask = mask;
@@ -491,6 +499,7 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 
 void kvm_arch_flush_shadow_all(struct kvm *kvm)
 {
+	kvm_pte_t *pgd;
 	kvm_ptw_ctx ctx;
 	struct list_head *pos, *temp;
 
@@ -500,9 +509,16 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
 	INIT_LIST_HEAD(&ctx.list);
 
 	spin_lock(&kvm->mmu_lock);
-	kvm_ptw_top(kvm->arch.pgd, 0, kvm->arch.gpa_size, &ctx);
+	pgd = kvm->arch.pgd;
+	if (pgd)
+		kvm->arch.pgd = NULL;
 	spin_unlock(&kvm->mmu_lock);
 
+	if (pgd) {
+		kvm_ptw_top(pgd, 0, kvm->arch.gpa_size, &ctx);
+		free_page((unsigned long)pgd);
+	}
+
 	/*
 	 * free pte table page after mmu_lock
 	 * the pte table page is linked together with ctx.list
@@ -526,6 +542,9 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 {
 	kvm_ptw_ctx ctx;
 
+	if (!kvm->arch.pgd)
+		return false;
+
 	ctx.flag = 0;
 	ctx.ops = kvm_flush_pte;
 	kvm_ptw_prepare(kvm, &ctx);
@@ -539,6 +558,9 @@ bool kvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
 {
 	kvm_ptw_ctx ctx;
 
+	if (!kvm->arch.pgd)
+		return false;
+
 	ctx.flag = 0;
 	ctx.ops = kvm_mkold_pte;
 	kvm_ptw_prepare(kvm, &ctx);
@@ -550,8 +572,12 @@ bool kvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
 bool kvm_test_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
 {
 	gpa_t gpa = range->start << PAGE_SHIFT;
-	kvm_pte_t *ptep = kvm_populate_gpa(kvm, NULL, gpa, 0);
+	kvm_pte_t *ptep;
+
+	if (!kvm->arch.pgd)
+		return false;
 
+	ptep = kvm_populate_gpa(kvm, NULL, gpa, 0);
 	if (ptep && kvm_pte_present(NULL, ptep) && kvm_pte_young(*ptep))
 		return true;
 
diff --git a/arch/loongarch/kvm/vm.c b/arch/loongarch/kvm/vm.c
index e4c1c65fe20b..481ee34bfb94 100644
--- a/arch/loongarch/kvm/vm.c
+++ b/arch/loongarch/kvm/vm.c
@@ -106,8 +106,11 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 void kvm_arch_destroy_vm(struct kvm *kvm)
 {
 	kvm_destroy_vcpus(kvm);
-	free_page((unsigned long)kvm->arch.pgd);
-	kvm->arch.pgd = NULL;
+	if (kvm->arch.pgd) {
+		free_page((unsigned long)kvm->arch.pgd);
+		kvm->arch.pgd = NULL;
+	}
+
 	kvfree(kvm->arch.phyid_map);
 	kvm->arch.phyid_map = NULL;
 }
-- 
2.39.3

