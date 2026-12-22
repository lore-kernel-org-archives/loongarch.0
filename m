Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939831;
	b=ZSqnr5X8E+Fp9LhYunUcZjiKcq+yBwKO4pyHA6CiNEOu+sjPKRu4A5KHHQjIFXaYJVyO
	 Cxyzg+Z1nZeLdP857G3Y2gUJ5IAQ+JuLe5gppeI6Y7WoUYhDA13gHPw2ENfw6rTZbJS9n
	 kSzoGlSLp2axDVRhQjC7bdwUYMIjszXKw2/m2ms36CFokVPFTnnpiAZ8INV1vhXlI3+Nm
	 a+qCu9sgv8t5/yCsDxscGV1E0Ep8IVLHeKwDTTRI/ORh2HC5F20x719oEgyKo2VUZ0OCa
	 SERCDxYlno/M4uHJN0l5vDRbehO9lq+rWiINbfRI0Gir5rSdrpKtVatXXBhpU9C+lEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939831;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=76042vnaNefYPpnCwYD+Gk/WNjjIcuTaU/kxhGLQCks=;
	b=2iCV1GiDInLFCt/+jS/BIUjPQtyAGQDF2gv3mA5ZV14iVpELoRxTEPRx4yCyFMaIl4PB
	 X/pFAMs/BwNBiQUSzenorG8a2ZmYh3BT9PUzn6E8a9FB4SYlSeyP2HbsYSUc4cHnZrsm5
	 5qk3iNnafFYn5dUxzdP67VAxH1gsb30UMsw5Ij3i+PCwyaYeVgJd1+IGkrHjda1oe4ZnL
	 TcrHwUMIGtpwCydxZNZvRj6xlXxNHYH8tFzxU0/P3SjrwwAPg12CztqrXLfH5OnT3bCqX
	 JZFTaN4qg1u1EJbL3RwFUP4dy4LIjQZ0blG1vV+TUVCXwmrW6rPhHJj59tJ7yy7JoGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4ADDB606A69C
	for <loongarch@lists.linux.dev>; Tue, 22 Dec 2026 11:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADDB606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8Cxf9NrYiprLDYrAA--.51896S3;
	Tue, 22 Dec 2026 19:43:39 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJAxGs5qYiprOE9AAA--.58692S2;
	Tue, 22 Dec 2026 19:43:38 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] LoongArch: KVM: Remove lock parameter from kvm_flush_range()
Date: Tue, 22 Dec 2026 19:43:29 +0800
Message-Id: <20261222114329.2019762-1-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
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
X-CM-TRANSID:qMiowJAxGs5qYiprOE9AAA--.58692S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

kvm_flush_range() currently takes a parameter indicating whether it
should acquire mmu_lock. This was needed because some callers already
hold mmu_lock. However, with the kvm_arch_flush_shadow_all() API,
the shadow-flush path is invoked when the VM is destroyed, so any
savings from skipping mmu_lock are negligible.

Drop the lock parameter and always take mmu_lock inside
kvm_flush_range() for simplicity.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 arch/loongarch/kvm/mmu.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index 67e2d108800a..459a1267034c 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -285,11 +285,10 @@ static int kvm_ptw_top(kvm_pte_t *dir, phys_addr_t addr, phys_addr_t end, kvm_pt
  * @kvm:	KVM pointer.
  * @start_gfn:	Guest frame number of first page in GPA range to flush.
  * @end_gfn:	Guest frame number of last page in GPA range to flush.
- * @lock:	Whether to hold mmu_lock or not
  *
  * Flushes a range of GPA mappings from the GPA page tables.
  */
-static void kvm_flush_range(struct kvm *kvm, gfn_t start_gfn, gfn_t end_gfn, int lock)
+static void kvm_flush_range(struct kvm *kvm, gfn_t start_gfn, gfn_t end_gfn)
 {
 	int ret;
 	kvm_ptw_ctx ctx;
@@ -300,16 +299,14 @@ static void kvm_flush_range(struct kvm *kvm, gfn_t start_gfn, gfn_t end_gfn, int
 	kvm_ptw_prepare(kvm, &ctx);
 	INIT_LIST_HEAD(&ctx.list);
 
-	if (lock)
-		spin_lock(&kvm->mmu_lock);
+	spin_lock(&kvm->mmu_lock);
 	ret = kvm_ptw_top(kvm->arch.pgd, start_gfn << PAGE_SHIFT,
 			  end_gfn << PAGE_SHIFT, &ctx);
 
 	/* Flush vpid for each vCPU individually */
 	if (ret)
 		kvm_flush_remote_tlbs(kvm);
-	if (lock)
-		spin_unlock(&kvm->mmu_lock);
+	spin_unlock(&kvm->mmu_lock);
 
 	/*
 	 * free pte table page after mmu_lock
@@ -494,7 +491,7 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 
 void kvm_arch_flush_shadow_all(struct kvm *kvm)
 {
-	kvm_flush_range(kvm, 0, kvm->arch.gpa_size >> PAGE_SHIFT, 0);
+	kvm_flush_range(kvm, 0, kvm->arch.gpa_size >> PAGE_SHIFT);
 }
 
 void kvm_arch_flush_shadow_memslot(struct kvm *kvm, struct kvm_memory_slot *slot)
@@ -503,7 +500,7 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm, struct kvm_memory_slot *slot
 	 * The slot has been made invalid (ready for moving or deletion), so we
 	 * need to ensure that it can no longer be accessed by any guest vCPUs.
 	 */
-	kvm_flush_range(kvm, slot->base_gfn, slot->base_gfn + slot->npages, 1);
+	kvm_flush_range(kvm, slot->base_gfn, slot->base_gfn + slot->npages);
 }
 
 bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)

base-commit: 0c96cc29d5403fd53da416cbb3689282fecf5b24
-- 
2.39.3

