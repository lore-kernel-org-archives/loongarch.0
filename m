Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356538;
	b=TGE329Bh+JOLbpGwirTQuLvfpGSr7H/iJF7yrYYP6CYAQgTVDnHfPLlKeSrg+Nn1wvmK
	 T1qRGO6mNmVjwVDBNScc2nAzY3uQWcgbdpEepEBhWB1BywdjmAnm75LlxEnly8btrvkOu
	 gjAUUWBE9nyjbI7FDjHkuRQDxZI7CnE2Uu68xe5xChkZ1xzW2BCPGEJx6KF2uZC5l030h
	 xmTIJNr3lDIjcB9XCTqXp+oi11SB1funi+FNgxPXxfI+4mremRoeLmgUhGN61vJLtAOPZ
	 QiOwnVjXLcEnX6imrLMieBTLZp+IAafnUVtzmBBez1WSQnskQIbReOLI3uwKbluL/jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356538;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=lIXV8gzKLJr9d+Vgsu7C9ESGcQRJk+DppZTwixcHlXg=;
	b=GXszRTH/TuFr1FPiTVQL8XrsK25TCWClL2vmSjLj7qaLi60Oz7RvruglddC3aIHCAJ3n
	 B2Ihp6DtG559rDq6FOq0+O0nSah544aJCfostBqEpAYmBh8tbLftHa0rZw/HOFVCZYv1X
	 dv71+WxM/6F3H+iLIY5aLNljU4lj5T7cAMlWcVZ535EFVqEIOxvmAZ7x/M/Gaeks5xx95
	 No7dsm2O+IjuXan0O5Ciy4aQfNh23mHRTlqDgI08AXRh83UBEUz7lBdgoP/VVHL5WeEDt
	 srcci1C/hDuT0RRPrUzUHNbmb7drSkAJ58S0XCxdZGxbJe0RIPBnpY5XkHhokZs8kig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A9D4606A32C
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 03:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A9D4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxztC1ORJrD58lAA--.15029S3;
	Fri, 04 Dec 2026 11:55:34 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxlMyzORJr3Vw5AA--.19828S2;
	Fri, 04 Dec 2026 11:55:32 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: George Guo <guodongtai@kylinos.cn>,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1] LoongArch: Only send SIGTRAP for ptrace in do_watch()
Date: Fri,  4 Dec 2026 11:55:31 +0800
Message-ID: <20261204035531.10133-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAxlMyzORJr3Vw5AA--.19828S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxGr4kCw1DZw4UJFykZF4UKFX_yoWruF48pF
	ZrZFn7KrWkGr1DW3W3Cw1Dua1ayrn5uw47X3yIy34FvrsFgrWrXrn7AwnIqFW5t3s8Xa4S
	qr1FqF1S9F45JwbCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU90b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y
	6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64
	vIr41l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_
	Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVj
	vjDU0xZFpf9x07jjwZcUUUUU=

A previous fix introduced attr.sigtrap checks in breakpoint_handler()
and watchpoint_handler(). At that time, the aim was to avoid forcing
SIGTRAP when attr.sigtrap is 0, but this caused do_watch() to force
SIGTRAP when attr.sigtrap is 1.

Given that the generic perf subsystem already handles attr.sigtrap via
perf_bp_event() and send_sig_perf(), the extra SIGTRAP in do_watch()
breaks perf_event semantics, delivering SI_KERNEL instead of TRAP_PERF,
causing BPF selftests "perf_skip" to fail.

Fix this by removing the redundant attr.sigtrap checks, and only force
SIGTRAP if current->ptrace is set in do_watch().

Before:
  $ sudo ./test_progs -t perf_skip
  ...
  handle_sigtrap:FAIL:si_code unexpected si_code: actual 128 != expected 6
  ...
  Summary: 0/0 PASSED, 0 SKIPPED, 1/0 FAILED

After:
  $ sudo ./test_progs -t perf_skip
  ...
  Summary: 1/0 PASSED, 0 SKIPPED, 0/0 FAILED

Cc: stable@vger.kernel.org
Fixes: f087903018e3 ("LoongArch: Only send SIGTRAP signal if necessary in do_watch()")
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/include/asm/hw_breakpoint.h |  4 ++--
 arch/loongarch/kernel/hw_breakpoint.c      | 18 ++----------------
 arch/loongarch/kernel/traps.c              |  8 +++-----
 3 files changed, 7 insertions(+), 23 deletions(-)

diff --git a/arch/loongarch/include/asm/hw_breakpoint.h b/arch/loongarch/include/asm/hw_breakpoint.h
index f4478936787d..c8a9aa264080 100644
--- a/arch/loongarch/include/asm/hw_breakpoint.h
+++ b/arch/loongarch/include/asm/hw_breakpoint.h
@@ -116,8 +116,8 @@ extern void arch_uninstall_hw_breakpoint(struct perf_event *bp);
 extern int hw_breakpoint_slots(int type);
 extern void hw_breakpoint_pmu_read(struct perf_event *bp);
 
-bool breakpoint_handler(struct pt_regs *regs);
-bool watchpoint_handler(struct pt_regs *regs);
+void breakpoint_handler(struct pt_regs *regs);
+void watchpoint_handler(struct pt_regs *regs);
 
 #ifdef CONFIG_HAVE_HW_BREAKPOINT
 extern void ptrace_hw_copy_thread(struct task_struct *task);
diff --git a/arch/loongarch/kernel/hw_breakpoint.c b/arch/loongarch/kernel/hw_breakpoint.c
index df149ff06dd5..ad677c985a38 100644
--- a/arch/loongarch/kernel/hw_breakpoint.c
+++ b/arch/loongarch/kernel/hw_breakpoint.c
@@ -485,11 +485,10 @@ NOKPROBE_SYMBOL(update_bp_registers);
 /*
  * Debug exception handlers.
  */
-bool breakpoint_handler(struct pt_regs *regs)
+void breakpoint_handler(struct pt_regs *regs)
 {
 	int i;
 	unsigned int clear_mask = 0;
-	bool need_sigtrap = false;
 	struct perf_event *bp, **slots;
 
 	slots = this_cpu_ptr(bp_on_reg);
@@ -499,27 +498,20 @@ bool breakpoint_handler(struct pt_regs *regs)
 			bp = slots[i];
 			if (bp == NULL)
 				continue;
-
 			perf_bp_event(bp, regs);
-			if (bp->attr.sigtrap)
-				need_sigtrap = true;
-
 			clear_mask |= (0x1 << i);
 		}
 	}
 
 	if (clear_mask)
 		csr_write32(clear_mask | CSR_FWPS_SKIP, LOONGARCH_CSR_FWPS);
-
-	return need_sigtrap;
 }
 NOKPROBE_SYMBOL(breakpoint_handler);
 
-bool watchpoint_handler(struct pt_regs *regs)
+void watchpoint_handler(struct pt_regs *regs)
 {
 	int i;
 	unsigned int clear_mask = 0;
-	bool need_sigtrap = false;
 	struct perf_event *wp, **slots;
 
 	slots = this_cpu_ptr(wp_on_reg);
@@ -529,19 +521,13 @@ bool watchpoint_handler(struct pt_regs *regs)
 			wp = slots[i];
 			if (wp == NULL)
 				continue;
-
 			perf_bp_event(wp, regs);
-			if (wp->attr.sigtrap)
-				need_sigtrap = true;
-
 			clear_mask |= (0x1 << i);
 		}
 	}
 
 	if (clear_mask)
 		csr_write32(clear_mask | CSR_MWPS_SKIP, LOONGARCH_CSR_MWPS);
-
-	return need_sigtrap;
 }
 NOKPROBE_SYMBOL(watchpoint_handler);
 
diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.c
index 790db6c1926e..bef02ca90429 100644
--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -821,8 +821,6 @@ asmlinkage void noinstr do_watch(struct pt_regs *regs)
 #ifndef CONFIG_HAVE_HW_BREAKPOINT
 	pr_warn("Hardware watch point handler not implemented!\n");
 #else
-	bool need_sigtrap = !!current->ptrace;
-
 	if (kgdb_breakpoint_handler(regs))
 		goto out;
 
@@ -859,11 +857,11 @@ asmlinkage void noinstr do_watch(struct pt_regs *regs)
 			}
 		}
 	} else {
-		need_sigtrap |= breakpoint_handler(regs);
-		need_sigtrap |= watchpoint_handler(regs);
+		breakpoint_handler(regs);
+		watchpoint_handler(regs);
 	}
 
-	if (need_sigtrap)
+	if (current->ptrace)
 		force_sig(SIGTRAP);
 out:
 #endif
-- 
2.42.0

