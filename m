Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075102;
	b=yAk/j+h7xSTdgi9P7e44AsntxRyFht6APXRDhcwIkBN8eBWPIM+URzyWIEwOydqrVSrK
	 B9v8RNlJivMSjB9vFGgQZy9ew26ehfyMYygJ05Jnx13JOz8uVsNbikZz5Dovgmvt3eO6L
	 IMcIZrp698Hl1lM9Hhbek+lWRNUI1nz0BiHgMofA9Ia2ilFOK58BF87lYrKNouVF89dvg
	 1NXJfhD+RQvLivH7HOPdL/Ohdz4dHEDZ5rWnx4t9LJw8Nu1n60kAta4vSir/DUK0d8M/5
	 nnkGWSGUJ+SjxQMz4bO8yX4TzAyv0/TO6/e69wrGeMknLdcdXyD7hnSCk1AQf56pCAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075102;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=L0zEnjNzek/skaXXGw5tr+d+LJF1RgI1CDKwLtFZor4=;
	b=llzujd5mAqATOjFZRt5A36zTww4++Q5jVI0eG9iHUNNIL2k3BfLSdpmNP8p4W5fyWCRo
	 IT0Fnn0IXy4gT2HZjvp/XbOx8lC15LjhotyUQ6z5CK+GUrDC7h+lx5/Qji0fTSDOuItnE
	 F754Bt2nBMqoIhTpqVAoitKJrs38B78oUXSn85bnudP72CG74hznTiIC4+9X24v86XWmT
	 F0S4ElY65equp65vu0Ntme0a9l8efJpRPi26+HSKRo1XY9yBPIFM+m99jabktN2vH7XUO
	 7IgNjG2HanJCMWRHRvlT6j/WemXJnsJhaAttd6pUj6e54Rv+0Vn3C6MI7R3GiBrFIOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48750606A336
	for <loongarch@lists.linux.dev>; Thu, 24 Dec 2026 01:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48750606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8CxyLXccixr07YrAA--.12537S3;
	Thu, 24 Dec 2026 09:18:20 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxOs7TcixrF_NAAA--.60009S5;
	Thu, 24 Dec 2026 09:18:19 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev
Subject: [PATCH v2 3/4] LoongArch: KVM: Do not flush remote TLB in kvm_arch_flush_shadow_all()
Date: Thu, 24 Dec 2026 09:18:00 +0800
Message-Id: <20261224011801.2691478-4-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJCxOs7TcixrF_NAAA--.60009S5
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
---
 arch/loongarch/kvm/mmu.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index 86f0ba44833f..2eab21071859 100644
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

