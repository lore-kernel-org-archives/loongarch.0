Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532327;
	b=A4qlYl9Niz9qqcZxyGR2Y4tjmYtda0aWUfaVWDDln+ZqlS35h+ztJXuDKRmuCKXSlxAa
	 cnyva9xB+2jacXCuaD5sRHlr1LTAeRbeRxbDxhCvn55+BBToL5KT2iyxEa7kh37ZQivPh
	 0EwSV8+670X5a34zTZS2QHwXgkh9TAZpxJx/OTRVzmmslgMFADzpCoz3+XetlxflLAR/r
	 dA3hPw7IjU+atdK+IJ/CeHqSW4ZUbkgnTslCunO4t71rrFvkLKz2CBpZnmbFUQcksPKLt
	 n9hLgJXsHDxGzSe2Mj0REPo3qP/UvbAfb9dP/J0Hfpi8K0XkC7E0IYJjLCBphCIa21w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532327;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=6wco49IbEHObk+WcEN3Cn+miiCmNBGMQRuJNC7kvFKw=;
	b=Uc2I16wSUh/7DyGfbxEp5zOOOYerW/l8jso+wLR9BK5Y/ZsMOlAiYMVgOTztpoO+x2aZ
	 mAB3KQqZ2sUMbco4g7VF0mq1Qwhw1aBY8Eu6v4a8i+THb7ykZ14i96zc0ByeFxqfPHtd9
	 ttBIh51k18l6snj5zO7Ihzi9VKAFo/bXcj7/Avj6J3KqnquiTVsIYU9FITDri96khU+KO
	 nYvUBavRA5DGsaY3b8ZweOgd34pWIwYv4DCvLqpobGLZSVR8SQyk8LhDSs/lOPbg0e/sq
	 HhRCNtpCwpmp1z0Fyqu40zGwUKjSmmx4USLzLiciegB8y+m6YvGzu5hGqfCSzdV1jAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA78D606A6AA
	for <loongarch@lists.linux.dev>; Tue, 29 Dec 2026 08:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA78D606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8BxLtPgbDNrzxgtAA--.15338S3;
	Tue, 29 Dec 2026 16:18:40 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJBxUuHbbDNrBygAAA--.495S4;
	Tue, 29 Dec 2026 16:18:39 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH v3 2/5] LoongArch: KVM: Open-code kvm_flush_range() in kvm_arch_flush_shadow_all()
Date: Tue, 29 Dec 2026 16:18:08 +0800
Message-Id: <20261229081811.3406003-3-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJBxUuHbbDNrBygAAA--.495S4
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

Open-code kvm_flush_range() in kvm_arch_flush_shadow_all(), this is a
pure code movement with no functional change, in preparation for
subsequent improvements.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
Reviewed-by: Tao Cui <cuitao@kylinos.cn>
---
 arch/loongarch/kvm/mmu.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index c79db04718d2..9432d0b2d6b6 100644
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

