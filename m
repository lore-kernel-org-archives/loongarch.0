Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532328;
	b=aBVrDy//vcuS/L9ULrk+HmOrGE/Hkq3o1XwS915xA8CTpo2NwSn8PkaOL1jOWSNAUF0d
	 kpmYOq5WtVbU9sB5hcqsryj1B2WYhs5KKUfghNaM6Lmqw3aBSNP+lfpT6nWK02raVOqwh
	 Gqv/w/bdsVwv6HbN9JDB28rl3/3WNK/GTfUgM5GZziD+6bLQS7tqKB/WDYVOxpx//w7Mw
	 tGaOPbilWsJ3U8P9wJI6u7gwt9a+1b3+wI4bC0Gti/e7iJKgGGNNe6nP1rLtlb/Oz05D/
	 IfYIEc7pto4w3ijt/wfxKqtpiJPo0tAldFytWleecfhnbZ0RPgU6qpGnT8+XWA18Jhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532328;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=3CoueExs9xZ/6UXnb1j2Ypkyy4nscYFxA1bXW4xtpnw=;
	b=fXN1ciJ2MAISz39b6BsYXFmegngv9JNL7CPKARmcvJvppeQGNX5t9DBZgVTGEg35YdoM
	 HfAasnmWthtbDI+vSUxtXyhghjzM03q3jkpIQEzn4NhJAh/dqow3YQYD6SAxOcg/jQAp9
	 U3gjl4Zg4gjCIMMFinha/cdIvy5Xg8nujWgXEBdgJc5gocFC+I32LoBKxEH1m+ssRLVUw
	 y9uV+2veifjWnpSJMKzxRUiizfZhHGjUcU/yS56mRg8Lt6W7ctgVRO84Y93bkxMwjJGnX
	 vDc9sxz9lmhIVLuSOTQ0YumN5TVdtqpck5IPTCPJg7jsmd6HeSVy45BoLLUUKaW8UGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC13E606A6BD
	for <loongarch@lists.linux.dev>; Tue, 29 Dec 2026 08:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC13E606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8DxTNLgbDNr0RgtAA--.14664S3;
	Tue, 29 Dec 2026 16:18:40 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJBxUuHbbDNrBygAAA--.495S5;
	Tue, 29 Dec 2026 16:18:39 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH v3 3/5] LoongArch: KVM: Do not flush remote TLB in kvm_arch_flush_shadow_all()
Date: Tue, 29 Dec 2026 16:18:09 +0800
Message-Id: <20261229081811.3406003-4-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJBxUuHbbDNrBygAAA--.495S5
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

kvm_arch_flush_shadow_all() is invoked from the MMU notifier release
callback kvm_mmu_notifier_release(), which runs while the mm or VM is
being torn down.

At mmu_notifier_release() time mm_users is already zero, and KVM only
allows running a vCPU from the VM's owning mm (current->mm == kvm->mm).
Hence no vCPU can be running now or ever again, so there is no need to
flush remote TLBs for the shadow page tables being torn down.

Drop the kvm_flush_remote_tlbs() call from kvm_arch_flush_shadow_all().

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
Reviewed-by: Tao Cui <cuitao@kylinos.cn>
---
 arch/loongarch/kvm/mmu.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index 9432d0b2d6b6..e0217b4b2d9c 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -491,7 +491,6 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 
 void kvm_arch_flush_shadow_all(struct kvm *kvm)
 {
-	int ret;
 	kvm_ptw_ctx ctx;
 	struct list_head *pos, *temp;
 
@@ -501,11 +500,7 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
 	INIT_LIST_HEAD(&ctx.list);
 
 	spin_lock(&kvm->mmu_lock);
-	ret = kvm_ptw_top(kvm->arch.pgd, 0, kvm->arch.gpa_size, &ctx);
-
-	/* Flush vpid for each vCPU individually */
-	if (ret)
-		kvm_flush_remote_tlbs(kvm);
+	kvm_ptw_top(kvm->arch.pgd, 0, kvm->arch.gpa_size, &ctx);
 	spin_unlock(&kvm->mmu_lock);
 
 	/*
-- 
2.39.3

