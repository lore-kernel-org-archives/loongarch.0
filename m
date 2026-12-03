Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261360;
	b=e0Uw1qTIDECY954ADjQLCXE6EULA05iviP8Sa9BKObzR7xhNz58RBWJ5DlOhie5xjQSY
	 KoGKEtwsLj+Tl6qq+VA8rxaVuzx9Vie9SEb44u/h2LWtSmbRB3z5fXFBeSizn5VwG0UV1
	 8h1s+BYPbX63sfqcWRbSBzZ5nli/jR0D78atFZL21+Ki9hxsu5/u6h7xWQXzEaFWph4TE
	 UcwWRx23jCF90Wj/7RHMn0qWRpRf1Op55sTF6QlefDKhGRE8JAbWC4YyRLqkNUtgMEhGD
	 WlIbPnsWYFZNnj4c6bAXzaBMdchrSxgPrPmXwkB/dR/yG3ucqKCxP0zF4GALZS49uaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261360;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=7FPNbu6b1qzR9CF9BW2SSU/K+SDU0YBUsyT9EpwU5zw=;
	b=PUEo5HWvN9Xi8Ue0bHLe1+fkfganvoPOTnaZhHUxnxcXi/sHJs1GlClt0GOuKwPjJoS/
	 JX38td42/+4lffMyKMisMD/lnagSnfCF7epWbO5ZzGE4ytgbnK1F8oSNo2M93Z0VqmrnF
	 oc0UrlZ4/MuJbcj/cqJ5cvPOtVtE23dBp9jy34LqbiFk9Kc0IOm5Nzn+bG/HeC7lUVExK
	 BjLmwfJ42HKTHOd8KJr0UALbwXi7/OVEAlqUZ1dbL4uicN5x4N6cv7EYoU6JQ44rv7dVI
	 TcrL/zjW03bLp7qyqg3otszdGI3k/1VcB8nw8c0Ih4Qke6JqwphLyMfGxTaNZCK2jCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6912606A32C
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 01:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6912606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8Dx2LXsxRBr_DwlAA--.10901S3;
	Thu, 03 Dec 2026 09:29:16 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxmM3kxRBrseg4AA--.44981S2;
	Thu, 03 Dec 2026 09:29:09 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: George Guo <guodongtai@kylinos.cn>,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] LoongArch: Call fixup_exception() for unaligned accesses
Date: Thu,  3 Dec 2026 09:29:08 +0800
Message-ID: <20261203012908.27076-1-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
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
X-CM-TRANSID:qMiowJAxmM3kxRBrseg4AA--.44981S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxCF4UWr4ruw1UWFy3JFWDAwc_yoW5XF17pa
	y7AFnrGFWrGFn7Xa4qq3yS9Fy5Ga1kKr13ua9FyryrKF1Y9ry3Xr1IqasrXFy5t34Igr48
	uF9Yyw12v3ZrG3cCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2Ij64
	vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8G
	jcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2I
	x0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK
	8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I
	0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j0FALUUUUU=

On LoongArch, atomic memory instructions (AM*) require natural
alignment and always raise EXCCODE_ALE when given an unaligned
address, whereas unaligned regular loads and stores are either
handled in hardware or emulated in software.

Consult fixup_exception() on the failure paths of do_ale() and
emulate_load_store_insn() so that registered exception handlers
can catch and recover from unaligned access faults.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/bpf/sashiko-outbox-243049@kernel.org/
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Reviewed-by: George Guo <guodongtai@kylinos.cn>
Tested-by: George Guo <guodongtai@kylinos.cn>
---
v2: Fix the email address in Reported-by tag, also add
    Reviewed-by and Tested-by tags, no code changes.

 arch/loongarch/kernel/traps.c     | 12 ++++++++----
 arch/loongarch/kernel/unaligned.c |  4 ++++
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.c
index 20ce2c8d77a1..906ef7a57343 100644
--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -564,8 +564,10 @@ asmlinkage void noinstr do_ale(struct pt_regs *regs)
 	irqentry_state_t state = irqentry_enter(regs);
 
 #ifndef CONFIG_ARCH_STRICT_ALIGN
-	die_if_kernel("Kernel ale access", regs);
-	force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
+	if (!fixup_exception(regs)) {
+		die_if_kernel("Kernel ale access", regs);
+		force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
+	}
 #else
 	bool pie = regs_irqs_disabled(regs);
 	unsigned int *pc;
@@ -594,8 +596,10 @@ asmlinkage void noinstr do_ale(struct pt_regs *regs)
 	goto out;
 
 sigbus:
-	die_if_kernel("Kernel ale access", regs);
-	force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
+	if (!fixup_exception(regs)) {
+		die_if_kernel("Kernel ale access", regs);
+		force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
+	}
 out:
 	if (!pie)
 		local_irq_disable();
diff --git a/arch/loongarch/kernel/unaligned.c b/arch/loongarch/kernel/unaligned.c
index cc929c9fe7e9..82f53b199f45 100644
--- a/arch/loongarch/kernel/unaligned.c
+++ b/arch/loongarch/kernel/unaligned.c
@@ -491,6 +491,10 @@ void emulate_load_store_insn(struct pt_regs *regs, void __user *addr, unsigned i
 	return;
 
 sigbus:
+	/* Did we have an exception handler installed? */
+	if (fixup_exception(regs))
+		return;
+
 	die_if_kernel("Unhandled kernel unaligned access", regs);
 	force_sig(SIGBUS);
 
-- 
2.42.0

