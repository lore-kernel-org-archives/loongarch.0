Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175217;
	b=wHZUufv32Se5fL9o64jXS62EoBvA7ThzAbXlstdqY2e6oizSAWtsrklqfco19ACdcTs4
	 lPYjWf5nFXpwmeM+RjssoPm5Q29bjuuS1/im0vch4XoqftGwpkFs666kyOlxQtLQUdX/U
	 zCmfWjzlk7pttloiTYYjfrPGdE42S56sRD4mjJ+jalUmebfWIczJEZILY5phgtDsDmgol
	 juxIWivfVIT9FBsa5NGD50pwQA8B/B6NwdrCzkyCj+HnXnZlzUt2CiVsO98jb2B0XkHKi
	 mo9Js0gBU/F99+SBgt5LIkLauwHoH8Efl85/tERPAdpKpQiEUPILRFq0ncZj3sOrXGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175217;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=PPU7QsUjS0wb/JQ4BWKxTS4q82yodV439hYTyS2z1UI=;
	b=DDm0fIxQnf+X2GVO+vEAL8AfI5qg8qXfJWAgMlvb9nwayvNB/lcmQpnWHQAYDggTB9Yl
	 1OBYCfcXbaOcacA6nELZ+2IywctGbYFcuO2nFprNOsqSHzezkjju1eZyiJA+BAuPWjaEY
	 Mud3XVbzR5k95rBDf1yktER+7uK2VRXLL1dQzNzq6oYR7PW+XGFZ9nX3CJEhhFBGhJfsp
	 WXjZmFUtmnfyMP9L0n1NA1s7MiLCxW2SN1eLuxNpG5Kp1vdqD86uOOGof2+Z4GYVUmc5D
	 C8aGGTh/kpEZ1BWCIpQvsZ10Z++l5LXfmA1PlOvaRsDuU8CEMsIGsBEZaG/qaVSHhGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44DB4606A31A
	for <loongarch@lists.linux.dev>; Wed,  2 Dec 2026 01:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8AxXdBudQ9rU+UkAA--.10225S3;
	Wed, 02 Dec 2026 09:33:34 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJBxpMxpdQ9rQ6U4AA--.19148S2;
	Wed, 02 Dec 2026 09:33:30 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] LoongArch: Show AVEC interrupts in /proc/interrupts
Date: Wed,  2 Dec 2026 09:33:28 +0800
Message-ID: <20261202013328.23122-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJBxpMxpdQ9rQ6U4AA--.19148S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxGr4xur18trWUur1UKr13Jrc_yoW5tw17pF
	9rAF1DJr48WFn7X34Dtan3Wr47AF9xGw12g3ZI9a4fCF17Xw1UZwn5JF9rXFy8Ka95WFy0
	qFyfG34qqFWUXwcCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2Ij64
	vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8G
	jcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2I
	x0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK
	8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I
	0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jUsqXUUUUU=

Currently, AVEC (Advanced Vector Interrupt) shares the "PCH-" MSI
parent domain prefix with legacy PCH-MSI controllers, making it
difficult for userspace to tell whether AVEC is actually enabled
by firmware and active on the system, or to observe per-CPU AVEC
interrupt distribution.

Add CSR_ESTAT_MSGINT, track per-CPU avec_irqs in do_vint(), and
display the AVEC line in /proc/interrupts if cpu_has_avecint is
enabled.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
Using ECFGF(INT_AVEC) to check regs->csr_estat is a bit confusing,
since ECFGF_* macros are defined for CSR_ECFG (where bits 15:13
are reserved), whereas bit 14 in CSR_ESTAT is the MsgInt status
bit according to the LoongArch architecture manual. Thus, define
and use CSR_ESTAT_MSGINT instead of ECFGF(INT_AVEC).

 arch/loongarch/include/asm/hardirq.h   | 1 +
 arch/loongarch/include/asm/loongarch.h | 2 ++
 arch/loongarch/kernel/irq.c            | 8 ++++++++
 arch/loongarch/kernel/traps.c          | 3 +++
 4 files changed, 14 insertions(+)

diff --git a/arch/loongarch/include/asm/hardirq.h b/arch/loongarch/include/asm/hardirq.h
index 10da8d6961cb..e6152d2044e7 100644
--- a/arch/loongarch/include/asm/hardirq.h
+++ b/arch/loongarch/include/asm/hardirq.h
@@ -24,6 +24,7 @@ enum ipi_msg_type {
 typedef struct {
 	unsigned int ipi_irqs[NR_IPI];
 	unsigned int __softirq_pending;
+	unsigned int avec_irqs;
 	atomic_t message ____cacheline_aligned_in_smp;
 } ____cacheline_aligned irq_cpustat_t;
 
diff --git a/arch/loongarch/include/asm/loongarch.h b/arch/loongarch/include/asm/loongarch.h
index b26d0e1b2634..8e227fbbf0f8 100644
--- a/arch/loongarch/include/asm/loongarch.h
+++ b/arch/loongarch/include/asm/loongarch.h
@@ -273,6 +273,8 @@
 #define  CSR_ESTAT_EXC_SHIFT		16
 #define  CSR_ESTAT_EXC_WIDTH		6
 #define  CSR_ESTAT_EXC			(_ULCAST_(0x3f) << CSR_ESTAT_EXC_SHIFT)
+#define  CSR_ESTAT_MSGINT_SHIFT		14
+#define  CSR_ESTAT_MSGINT		(_ULCAST_(1) << CSR_ESTAT_MSGINT_SHIFT)
 #define  CSR_ESTAT_IS_SHIFT		0
 #define  CSR_ESTAT_IS_WIDTH		15
 #define  CSR_ESTAT_IS			(_ULCAST_(0x7fff) << CSR_ESTAT_IS_SHIFT)
diff --git a/arch/loongarch/kernel/irq.c b/arch/loongarch/kernel/irq.c
index 29e0f2baaa8c..c250d1601e75 100644
--- a/arch/loongarch/kernel/irq.c
+++ b/arch/loongarch/kernel/irq.c
@@ -47,9 +47,17 @@ asmlinkage void spurious_interrupt(void)
 
 int arch_show_interrupts(struct seq_file *p, int prec)
 {
+	unsigned int cpu;
+
 #ifdef CONFIG_SMP
 	show_ipi_list(p, prec);
 #endif
+	if (cpu_has_avecint) {
+		seq_printf(p, "%*s:", prec, "AVEC");
+		for_each_online_cpu(cpu)
+			seq_put_decimal_ull_width(p, " ", per_cpu(irq_stat, cpu).avec_irqs, 10);
+		seq_puts(p, " LoongArch  Advanced Vector Interrupts\n");
+	}
 	seq_printf(p, "%*s: %10u\n", prec, "ERR", atomic_read(&irq_err_count));
 	return 0;
 }
diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.c
index 20ce2c8d77a1..6cdf7ae5cc5e 100644
--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -1113,6 +1113,9 @@ asmlinkage void noinstr do_vint(struct pt_regs *regs, unsigned long sp)
 	register unsigned long stack;
 	irqentry_state_t state = irqentry_enter(regs);
 
+	if (regs->csr_estat & CSR_ESTAT_MSGINT)
+		__this_cpu_inc(irq_stat.avec_irqs);
+
 	cpu = smp_processor_id();
 
 	if (on_irq_stack(cpu, sp))
-- 
2.42.0

