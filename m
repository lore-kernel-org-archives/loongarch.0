Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532325;
	b=n35odXFGtYWzcwitY2DDJnVpp0RxmFJ1KgcDpGQArwZT8rr2wBEkTqSYIeCP9AXW6liF
	 cmvN8QleeALon+Z9vTSkwDdygQoxyiZkJCMEDYBi92kRvs6jFhPVe9TFfRtmMub1XAoVS
	 gDK9bVda9m4Vj+KTvg30zXrvhhnWbwyKVx8DFjHdQCOFmECm/Ix7pdsmW3qv6CJufEva2
	 Wrg6zQzW5XBRkRMpVegdew4K/CCAyzTRnf2x1JSWtN9C3LaouQJo6+RS+ihzX4QcTrrA4
	 lPMvlTJnv+Dlu3Wuwnz5Qp54NVmcIFcQQfjOUPH+q4xGMYd5IqrBWLdUHJGTONm3YVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532325;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=C3hlLw3CfID9Au9UsfZWzhXo7+wnCQjM55kfPwtpHwY=;
	b=J6uDDoYn5kXkZVpm/wUrDTFi3BkV4zsjlBvCEcDrA5npugR4AZOxw/wmxbJTstUnLbGa
	 2vCuHEt6JbvxhUpDDSrzMpdG+uI7ZhT8zaSuQlisYgnJ+5MGmFN887iLpLTMXkd9MC0Bt
	 dI8KdwpovyFsEn602y4R2eI/F8WFy1MiX6FF4YaOyj4g1aOjfzyGDGgUebLAu23JhuaF4
	 L7+sSlI+mrFe0CkCETBzZmoZhij0uoa3lchlfBSm83Voi3WcLgwSK9Buz0Y87CaeGEaXV
	 H6fxvr9SK67hUVKOedc3CzrlhNXZbptB71UFqhTfAOc1teMGKutjBp4bmD99BmTs35w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F2B9606A330
	for <loongarch@lists.linux.dev>; Tue, 29 Dec 2026 08:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2B9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8BxhvDcbDNrwBgtAA--.14608S3;
	Tue, 29 Dec 2026 16:18:36 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJBxUuHbbDNrBygAAA--.495S2;
	Tue, 29 Dec 2026 16:18:35 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev
Subject: [PATCH v3 0/5] LoongArch: KVM: Enhancement about kvm_arch_flush_shadow_all()
Date: Tue, 29 Dec 2026 16:18:06 +0800
Message-Id: <20261229081811.3406003-1-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJBxUuHbbDNrBygAAA--.495S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

There is some small enhancement about API kvm_arch_flush_shadow_all(),
add lock protection where there is race condition when VM or MM is torn
down by different tasks.

Also flush remote TLB is not necessary when kvm_arch_flush_shadow_all()
is called, and page table walker is moved out of lock in this patch set.

---
v2 ... v3:
  1. Use open-code rather than inline with mail title in patch 2.
  2. Add pgd NULL check with lock hold in patch 4.
  3. Free page table immediately in patch 5.

v1 ... v2:
  1. Add fix tag and modify comments in patch 1
  2. Flush remote TLB is removed in kvm_arch_flush_shadow_all()
  3. Move page table walker out of lock
---
Bibo Mao (5):
  LoongArch: KVM: Add lock protection with kvm_arch_flush_shadow_all()
  LoongArch: KVM: Open-code kvm_flush_range() in
    kvm_arch_flush_shadow_all()
  LoongArch: KVM: Do not flush remote TLB in kvm_arch_flush_shadow_all()
  LoongArch: KVM: Move page table walker out of lock in
    kvm_arch_flush_shadow_all()
  LoongArch: KVM: Free page table immediately in
    kvm_arch_flush_shadow_all()

 arch/loongarch/include/asm/kvm_mmu.h |  6 +++
 arch/loongarch/kvm/mmu.c             | 79 +++++++++++++++++++++-------
 arch/loongarch/kvm/vm.c              |  7 ++-
 3 files changed, 72 insertions(+), 20 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.39.3

