Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199079;
	b=RW9207Z9h6aeStuasOGD5y+kVmgPd9L9/UPvykfGfnwsUAOFHXwfFETydDJ9E4ZFMrGn
	 TaHeUoKMLfd1+6FKimSmIjfxKLkQ5jIG6oDqwJSTqNffq3vOLKW2Fru7POUuerWHhdArs
	 QGe2Qm2suWCw4khntAmXlKxRx4wKdmqDu+E8QzzloR949LwEj6LprBCkYcF9mh2tscha2
	 UD/tziVCmWFVqYD0R0m9ve1xuRq3fFuaOB4Ye75A0o712/1Cnx/Pezu5gu2brmB3lJ6+y
	 flu5rcpku0gUhhwEEl513aG9rZ3sZoXFIBofQbyueSu5EjQ1czEx8CDteK1F/8Uvwww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199079;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=3WO2lJFoOSFTDxmUFw/GeWCppwIzmJIoesSP2+wTNto=;
	b=uLUS2wPHEUQT4DbccMaviQeZyS7mCdP/gZ3mmhq+rARGmD65MzAkozW27BC4e8mQxr+a
	 CkMZh+4B6OG0NzKpyXK2JyzuOCjQAnIUXPbJh/IZy1SRRLEOm3b+9co6DFseh/uT9NkKQ
	 m7Cb5RCqh3VUILQYySJaVZeO1U1I2BauQFu2l2xeH2gsttVll5l94vDKb4/Ioa9WIa8vM
	 TNDlRNiTBVCGlQxL1YdQS1vIawt1dgSMkp+OYoS77jGlgwOSp/3rm6YS7rjU2wfpKqc81
	 YCcaMMFeY4gYFFx4O+M8Rdt8PQAJfsLkK/il/0UIoMQrYakuxqmuuJDl73tD/+2U2qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CEBE606A327
	for <loongarch@lists.linux.dev>; Wed,  2 Dec 2026 08:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CEBE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxuLWi0g9r_PkkAA--.10393S3;
	Wed, 02 Dec 2026 16:11:14 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAx3c6c0g9ruLM4AA--.46014S2;
	Wed, 02 Dec 2026 16:11:09 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: George Guo <guodongtai@kylinos.cn>,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1] LoongArch: Call fixup_exception() for unaligned accesses
Date: Wed,  2 Dec 2026 16:11:08 +0800
Message-ID: <20261202081108.20060-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAx3c6c0g9ruLM4AA--.46014S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7Cry7Aw1ruFW3Zw47Ary7Jwc_yoW5JFW5pF
	W2kFnrGFWrGFn7Xa4Dt34fuFy5Ga1kKr17uanFkryrKF1Y9ry3Xr1xXasrXFy5t34xWr48
	uF9Yyw1Sv3ZrG3cCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU1CPfJUUUUU==

On LoongArch, atomic memory instructions (AM*) require natural
alignment and always raise EXCCODE_ALE when given an unaligned
address, whereas unaligned regular loads and stores are either
handled in hardware or emulated in software.

Consult fixup_exception() on the failure paths of do_ale() and
emulate_load_store_insn() so that registered exception handlers
can catch and recover from unaligned access faults.

Reported-by: sashiko-bot <sashiko@sashiko.dev>
Closes: https://lore.kernel.org/bpf/sashiko-outbox-243049@kernel.org/
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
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

