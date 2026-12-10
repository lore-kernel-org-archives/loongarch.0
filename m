Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894543;
	b=T/aAdPzr9objCyKRNUo9S7hGHTOuY+nTmjsQ8S4BNBsyRQ1VVPIhhK5dHLkFoBaN4vvB
	 sPhOi292ZywZY96MZFHeh6wYQvsb9O3to3lyBDDG5gIE2MwVmkCSCyEKb4WXdpAPiBCZ7
	 hcScTF65wA6brzw8qq3zUgQ37wIdS2lIsmKbN51TgWPH1r9oHlVVDudT0J4ApWbv6v7CB
	 1s4om/+560AZpMNIaka7fpUH5NDUpXuaAwTl5hutsg1pzmoKqXLiTXriCG5Ua29veELya
	 PNm00PZTc0IXMzKO19Qq1WzgubB5qJMqkpoOtMNWtYjOZ2Xh3Ah9Wp3/0QDD5Yp7UGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894543;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=Kl+kdDLJz48nw87q489Sj+Or3LR38ludSizY6Y95Xkg=;
	b=rcE1onWdycqv6Ybi2kfCB9OaBsDI/3FdzdlHVpWWwou0I8cuscMipEdO7cElt/HetF7Q
	 fyms7sIp/80XjsBQ8LO6rSvppqhpcPezUpV6f4/40B9ssLkKXO5LO9z8Bdveme3hqe4SJ
	 0r6+jDLCRru1x1KlECE7nizh1hz6doqwvw0UMzPGtEwxbxbV2/Dbl97zq5fLqHojK3OJg
	 RTvCLfsTPDL9P1lmS8NBnM2qMhODIJOYjanfD8w7LFI74orkG76s97FhTumNIjLlymfqt
	 sqdXY5HDwF4M4UmWYcmXRhp8DYE1d4H+B2tN1ozfRwyR0SOvKU7/NmMX7nj9IYm+24w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74DFD606A31A
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 09:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.185])
	by gateway (Coremail) with SMTP id _____8DxC9JLbxprEVcnAA--.3090S3;
	Thu, 10 Dec 2026 17:22:19 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJDxE+RKbxpr94E7AA--.51010S3;
	Thu, 10 Dec 2026 17:22:19 +0800 (CST)
From: Xianglai Li <lixianglai@loongson.cn>
To: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	lixianglai@loongson.cn
Cc: Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>
Subject: [PATCH] LoongArch: KVM: Add a vCPU check block condition
Date: Thu, 10 Dec 2026 17:02:06 +0800
Message-ID: <20261210090206.3696467-2-lixianglai@loongson.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210090206.3696467-1-lixianglai@loongson.cn>
References: <20261210090206.3696467-1-lixianglai@loongson.cn>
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
X-CM-TRANSID:qMiowJDxE+RKbxpr94E7AA--.51010S3
X-CM-SenderInfo: 5ol0xt5qjotxo6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

When a vCPU still has unhandled interrupts, it should not enter the block
state. The following describes an abnormal case fixed by this patch:

When an IPI interrupt is asserted, the vCPU should not enter the idle state
otherwise, the secondary core will fail to start.

Signed-off-by: Xianglai Li <lixianglai@loongson.cn>
---
Cc: Tianrui Zhao <zhaotianrui@loongson.cn> 
Cc: Bibo Mao <maobibo@loongson.cn> 
Cc: Huacai Chen <chenhuacai@kernel.org> 
Cc: WANG Xuerui <kernel@xen0n.name> 

 arch/loongarch/kvm/vcpu.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
index 76afd386abd2..ab48ec22b3af 100644
--- a/arch/loongarch/kvm/vcpu.c
+++ b/arch/loongarch/kvm/vcpu.c
@@ -373,10 +373,18 @@ static int kvm_handle_exit(struct kvm_run *run, struct kvm_vcpu *vcpu)
 	return RESUME_GUEST;
 }
 
+static inline bool kvm_vcpu_has_pending_interrupts(struct kvm_vcpu *vcpu)
+{
+	unsigned long estat = kvm_read_hw_gcsr(LOONGARCH_CSR_ESTAT);
+
+	estat &= CSR_ESTAT_IS;
+	return !!vcpu->arch.irq_pending || !!estat;
+}
+
 int kvm_arch_vcpu_runnable(struct kvm_vcpu *vcpu)
 {
-	return !!(vcpu->arch.irq_pending) &&
-		vcpu->arch.mp_state.mp_state == KVM_MP_STATE_RUNNABLE;
+	return kvm_vcpu_has_pending_interrupts(vcpu) &&
+		(vcpu->arch.mp_state.mp_state == KVM_MP_STATE_RUNNABLE);
 }
 
 bool kvm_arch_vcpu_in_kernel(struct kvm_vcpu *vcpu)
-- 
2.43.0

