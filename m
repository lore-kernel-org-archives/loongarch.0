Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075102;
	b=XZ+Rdjx6hbbMF/d7q526k9x7uZC904IBfRf+yhzINJAfdToEuYHIdZESgTjelEjRjiuE
	 zOMoVGC2aq7UeNUk/PPNBcKau4ZdG9eGFv7neJ8cvI1vfxP62RLAC1Vx9JgwkYOzs+Ek+
	 1ly27j1wfc/8W6iI9/BS7tC8VeHGrw+Xc/EJLcPW8/pk7mzDadNC91SqLwAuJpcjUYKT7
	 +4xEcU01Z5nLH44GL2ldytmYZv3nAxngweS7/Sw9RxbWq3fElmoTnZYo+9LrtQWXKehVq
	 M/iPUASGKIzFYVGcz9YpnIRTydJ8NF2EOe78elyg/7X7FA61z8QfzEjqITm7H1NWn5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075102;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=6EC0NDemlseG7jM6ojbP2N+fLM5A+kc0TY4EhCjMQBE=;
	b=gMhXFr+Qhd1DuYryZ5DeGK5dV7tNq3DSpKYu3Ueb9gwnCt6klCBeTF1G5FpKClkPMy7L
	 t65yCDSmW8MpUdqe3WiQjEzP3s/MHXThVRfNFHlN6NtXkBiJdPJWpa2zgioB+oOf86RS2
	 fXlAy4mwJNTiLxQgRqIqxFnHRkVxbXRN8/TxRgXVUE3iCnaFfqgoN3ZqwgCzw1+C+tILS
	 xoqZ4Dv5Q5yX68qW91bmuhqK57/AlVxSTYKawkXsSz0Dsp7uO+k7VK8rlK2ozQ3MJ3ibO
	 2YLBc9maYFKI5jZBihe2lgs6Tya5aN510+WDck0f9z5k5wy7KU4BOfkPwLzHU2LTazg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3072A606A333
	for <loongarch@lists.linux.dev>; Thu, 24 Dec 2026 01:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3072A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8Ax29HbcixrzrYrAA--.13057S3;
	Thu, 24 Dec 2026 09:18:19 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxOs7TcixrF_NAAA--.60009S4;
	Thu, 24 Dec 2026 09:18:19 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev
Subject: [PATCH v2 2/4] LoongArch: KVM: Inline kvm_flush_range() into kvm_arch_flush_shadow_all()
Date: Thu, 24 Dec 2026 09:17:59 +0800
Message-Id: <20261224011801.2691478-3-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261224011801.2691478-1-maobibo@loongson.cn>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJCxOs7TcixrF_NAAA--.60009S4
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

Inline kvm_flush_range() into its only caller,
kvm_arch_flush_shadow_all(). This is a pure code movement with no
functional change, in preparation for subsequent improvements.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 arch/loongarch/kvm/mmu.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index 459a1267034c..86f0ba44833f 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -491,7 +491,31 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 
 void kvm_arch_flush_shadow_all(struct kvm *kvm)
 {
-	kvm_flush_range(kvm, 0, kvm->arch.gpa_size >> PAGE_SHIFT);
+	int ret;
+	kvm_ptw_ctx ctx;
+	struct list_head *pos, *temp;
+
+	ctx.ops = kvm_flush_pte;
+	ctx.flag = _KVM_FLUSH_PGTABLE;
+	kvm_ptw_prepare(kvm, &ctx);
+	INIT_LIST_HEAD(&ctx.list);
+
+	spin_lock(&kvm->mmu_lock);
+	ret = kvm_ptw_top(kvm->arch.pgd, 0, kvm->arch.gpa_size, &ctx);
+
+	/* Flush vpid for each vCPU individually */
+	if (ret)
+		kvm_flush_remote_tlbs(kvm);
+	spin_unlock(&kvm->mmu_lock);
+
+	/*
+	 * free pte table page after mmu_lock
+	 * the pte table page is linked together with ctx.list
+	 */
+	list_for_each_safe(pos, temp, &ctx.list) {
+		list_del(pos);
+		free_page((unsigned long)pos);
+	}
 }
 
 void kvm_arch_flush_shadow_memslot(struct kvm *kvm, struct kvm_memory_slot *slot)
-- 
2.39.3

