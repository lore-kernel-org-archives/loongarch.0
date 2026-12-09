Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821698;
	b=iSzfY1q4+tzrw3QeIf1+BToBVr7Czs2wzntXE26BoEg2sFImWHdSQ8w98qJv1zNNjlQp
	 Bc2W3XFK2Mcex2ug+C7SiCGeUevaUdMV+PRfqBaEXPVkAqL31gz937/qXIv4WzUe2Gdwu
	 /h5DNXBu6M1AfIO0CNlei5Rsf0hOIc4qoj7rh561yLSjHh7a+M8gOPcHFT/T5Z/2HRQ4w
	 uREOoihrNx5GvU8E+p/ljmkDwNlZqptO0ySTLSiIBy3KbSOdnVWNDPyr3aaHkejEFL7Rc
	 X8z0Y/NYq1afRB8hlM32VcIsiYkG5t/v8bx9X0f34qv6lCiZgGxLqKoAk5XX50xtG0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821698;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=Y8B1kTqHwQaNEbHlqyt/Wcc77UIzEYfcIuHdTWeJYN4=;
	b=krW1M62FAl/s1ulT/pfscRIQ0a+iedO6F/EiNbc4a4VimQCJUOjNzrxJdlRiwr2sNIc1
	 mvppN0dlzTCbAo/xCeST1tzXVF8ybtRwfh+HGQ9bjujYEiJOzpAu/FoW3pqSpvEO0b0n4
	 OHYYKorWX8EzawgLGoWJvtkpnfbZsni3Q6C8H32/QEOxVMXD3dXR8AWs8jNczV5ZvFA1k
	 xyYVOxXQScPFUi/c6UPlB5+wEpYn1sWmSsIoOiIAuICtAwE33iJE6OfvXuq+MUahyr6UN
	 T1NI2TK1btXxigHZVW5s3IcaSZd0eNi4Z4SDASeAa9b5RfG7Ljira8SntBG20WqmLww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FB1D606A32D
	for <loongarch@lists.linux.dev>; Wed,  9 Dec 2026 13:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxztBBUhlrxRMnAA--.2899S3;
	Wed, 09 Dec 2026 21:06:09 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxBc09UhlrhjU7AA--.21947S7;
	Wed, 09 Dec 2026 21:06:08 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 5/7] LoongArch: Add Kernel Control Flow Integrity error handling
Date: Wed,  9 Dec 2026 21:06:03 +0800
Message-ID: <20261209130605.22237-6-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261209130605.22237-1-yangtiezhu@loongson.cn>
References: <20261209130605.22237-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxBc09UhlrhjU7AA--.21947S7
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxtr4UtrWxtw1ftryUXw1kJFc_yoW7tr43pF
	4DCr4DGrW8WF97uFy3Jw1jyr15tan5Cry3ua43urySyr12gryrWr4ku3sFqF1jqa10g3y0
	g3ZxtrsIkF43XabCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUcCD7UUUUU

When CONFIG_CFI is enabled, Clang emits a 'break 0' (BRK_DEFAULT) trap
instruction when an indirect call target does not match the expected
type hash. Unlike BUG() and WARN() which use 'break 1' (BRK_BUG),
kernel-mode 'break 0' is exclusively used for kCFI failures on
LoongArch.

Add handle_cfi_failure() and decode_cfi_insn() to extract the target
address and expected type hash from the surrounding instructions, and
wire it into do_bp() to report CFI failures and support permissive
mode via CONFIG_CFI_PERMISSIVE.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/include/asm/cfi.h | 19 +++++++
 arch/loongarch/kernel/Makefile   |  1 +
 arch/loongarch/kernel/cfi.c      | 85 ++++++++++++++++++++++++++++++++
 arch/loongarch/kernel/traps.c    |  8 +++
 4 files changed, 113 insertions(+)
 create mode 100644 arch/loongarch/include/asm/cfi.h
 create mode 100644 arch/loongarch/kernel/cfi.c

diff --git a/arch/loongarch/include/asm/cfi.h b/arch/loongarch/include/asm/cfi.h
new file mode 100644
index 000000000000..24d71b1eeb50
--- /dev/null
+++ b/arch/loongarch/include/asm/cfi.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_LOONGARCH_CFI_H
+#define _ASM_LOONGARCH_CFI_H
+
+#include <linux/bug.h>
+
+struct pt_regs;
+
+#ifdef CONFIG_CFI
+enum bug_trap_type handle_cfi_failure(struct pt_regs *regs);
+#define __bpfcall
+#else
+static inline enum bug_trap_type handle_cfi_failure(struct pt_regs *regs)
+{
+	return BUG_TRAP_TYPE_NONE;
+}
+#endif /* CONFIG_CFI */
+
+#endif /* _ASM_LOONGARCH_CFI_H */
diff --git a/arch/loongarch/kernel/Makefile b/arch/loongarch/kernel/Makefile
index 6260c15adaba..5258590f8063 100644
--- a/arch/loongarch/kernel/Makefile
+++ b/arch/loongarch/kernel/Makefile
@@ -13,6 +13,7 @@ obj-y		+= head.o cpu-probe.o cacheinfo.o env.o setup.o entry.o genex.o \
 		   alternative.o kdebugfs.o unwind.o
 
 obj-$(CONFIG_ACPI)		+= acpi.o
+obj-$(CONFIG_CFI)		+= cfi.o
 obj-$(CONFIG_EFI) 		+= efi.o
 
 obj-$(CONFIG_CPU_HAS_FPU)	+= fpu.o kfpu.o
diff --git a/arch/loongarch/kernel/cfi.c b/arch/loongarch/kernel/cfi.c
new file mode 100644
index 000000000000..ad7a3b8cc093
--- /dev/null
+++ b/arch/loongarch/kernel/cfi.c
@@ -0,0 +1,85 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bitops.h>
+#include <linux/cfi.h>
+#include <linux/uaccess.h>
+#include <asm/cfi.h>
+#include <asm/inst.h>
+
+/*
+ * Returns the target address and the expected type when regs->csr_era points
+ * to a compiler-generated CFI trap.
+ */
+static bool decode_cfi_insn(struct pt_regs *regs, unsigned long *target, u32 *type)
+{
+	unsigned long jirl_addr = regs->csr_era + LOONGARCH_INSN_SIZE;
+	union loongarch_instruction insn;
+	s64 offset;
+	int i;
+
+	*target = *type = 0;
+
+	/*
+	 * The compiler generates the following instruction sequence
+	 * for indirect call checks:
+	 *
+	 *   ld.w    t1, <reg>, -4
+	 *   lu12i.w t2, <hi20>
+	 *   ori     t2, t2, <lo12>
+	 *   bne     t1, t2, .Ltmp1
+	 *   jirl    ra, <reg>, 0   ; (or placed after break 0)
+	 * .Ltmp1:
+	 *   break   0              ; <- regs->csr_era
+	 *   jirl    ra, <reg>, 0   ; (or 'b <jirl_addr>' when cold blocks merge)
+	 *
+	 * We can read the expected type and the target address from the
+	 * registers passed to the bne/beq and jirl instructions.
+	 */
+	if (get_kernel_nofault(insn.word, (void *)jirl_addr))
+		return false;
+
+	if (insn.reg0i26_format.opcode == b_op) {
+		offset = sign_extend64((insn.reg0i26_format.immediate_h << 16) |
+				       insn.reg0i26_format.immediate_l, 25);
+		jirl_addr += offset << 2;
+		if (get_kernel_nofault(insn.word, (void *)jirl_addr))
+			return false;
+	}
+
+	if (insn.reg2i16_format.opcode != jirl_op) {
+		jirl_addr = regs->csr_era - LOONGARCH_INSN_SIZE;
+		if (get_kernel_nofault(insn.word, (void *)jirl_addr))
+			return false;
+		if (insn.reg2i16_format.opcode != jirl_op)
+			return false;
+	}
+
+	*target = regs->regs[insn.reg2i16_format.rj];
+
+	/* Search backward up to 4 instructions from jirl_addr for bne/beq */
+	for (i = 1; i <= 4; i++) {
+		if (get_kernel_nofault(insn.word, (void *)jirl_addr - i * LOONGARCH_INSN_SIZE))
+			return false;
+		if (insn.reg2i16_format.opcode == bne_op ||
+		    insn.reg2i16_format.opcode == beq_op) {
+			*type = (u32)regs->regs[insn.reg2i16_format.rd];
+			return true;
+		}
+	}
+
+	return false;
+}
+
+/*
+ * Checks if the break trap is because of a CFI failure, and handles the trap
+ * if needed. Returns a bug_trap_type value similarly to report_bug.
+ */
+enum bug_trap_type handle_cfi_failure(struct pt_regs *regs)
+{
+	unsigned long target;
+	u32 type;
+
+	if (!decode_cfi_insn(regs, &target, &type))
+		return report_cfi_failure_noaddr(regs, regs->csr_era);
+
+	return report_cfi_failure(regs, regs->csr_era, &target, type);
+}
diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.c
index 20ce2c8d77a1..e2b484702451 100644
--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -34,6 +34,8 @@
 #include <asm/bootinfo.h>
 #include <asm/branch.h>
 #include <asm/break.h>
+#include <asm/bug.h>
+#include <asm/cfi.h>
 #include <asm/cpu.h>
 #include <asm/exception.h>
 #include <asm/fpu.h>
@@ -790,6 +792,12 @@ asmlinkage void noinstr do_bp(struct pt_regs *regs)
 		die_if_kernel("Break instruction in kernel code", regs);
 		force_sig_fault(SIGFPE, FPE_INTOVF, (void __user *)regs->csr_era);
 		break;
+	case BRK_DEFAULT:
+		if (!user_mode(regs) && handle_cfi_failure(regs) == BUG_TRAP_TYPE_WARN) {
+			regs->csr_era += LOONGARCH_INSN_SIZE;
+			break;
+		}
+		fallthrough;
 	default:
 		die_if_kernel("Break instruction in kernel code", regs);
 		force_sig_fault(SIGTRAP, TRAP_BRKPT, (void __user *)regs->csr_era);
-- 
2.42.0

