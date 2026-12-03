Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326830;
	b=TxgVwUBVkxXi2gm3qqOvb8s1JE2T2zjD1IAG2vjeHJ9fDwaS2SW3Wk/yzrujZW+w8Mcg
	 DBWTlrWl4PAUrlL7ypkd6cDTCH8DcKrnoTHngmS9Pmc9cwcdSVr+PGixrEjb7mxgfMNub
	 9HLUYFR0r8hXrz+TnXAZEUEUpF+U4m4b43c8FD50ldWe2WJ4GjpjgEQTPzhnaoMZpDsTK
	 49aDj9A3p8+cEtxhgHNgu9jrL7v70gpi5iflaArg0XzJWn0SKURUWOafivAap9FLgUxtA
	 YQ/qyaG+qflnBmp11EXGWcr1Vab4Oox4ieArkkNK1i0giLURQrgEP36/F4hCzSA5nxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ofANmqTDY7fN3FTwDSfz43ETIJnCHAoUSu0H+DcCmMo=;
	b=Pyq1XkfbNlaFKrsB/zmQstydMl2/nAQtIANMFLXqjY53O+ZnjmSJ2Mna65NWgEUOoVSw
	 RHQPQvtaebuH2mtudvmQEdo3+XQqeNkcEAh2KNoxAMlcVm3ZqLiJla+7vwlXubHWc7hdE
	 aSVOf9R8X+AmE35ebm9By3p1eBKGXskQNrz5lkGI2xLTJn/hrgjVktQot26fOu+/tyKnF
	 iUWH2LgFpEU7wOhOpfk5AV6ORqj9ktZFqzQ/t1DVyQog72UITftbm1iOqH41kIZc3jY10
	 YEZaaFq1T9mt8LifmFLth3kUzTNu61dNR13UVF8nTfWPvNV6puYYMFMbvJn3YLJykuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PO/T5p2U";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC0A60A382F
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 19:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC0A60A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PO/T5p2U
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5255770bf8so81142066b.0
        for <loongarch@lists.linux.dev>; Thu, 03 Dec 2026 11:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326828; x=1796931628; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofANmqTDY7fN3FTwDSfz43ETIJnCHAoUSu0H+DcCmMo=;
        b=PO/T5p2UMSWOEK8cCfXoRf9F+q+v5XcVWmbflyVp5twdNSOop/rOmTWYc6HTxs84YE
         Nc7JNVZf0zFpsiMHH9bjmo0zJvABSl5+UQyABRzECKI3ffl5VyRFKM8o9V3CMeNS39I7
         +ah19iLKlXY0Exoeqhen5287DoTn70HzOh/vs3yVYqFF1EM3SiQ7+/erjlHVuJ6io8l9
         Enspo4/B30qXD8R7P6eY0+MmKvFHrTxpPnJA4rNBCwoXEfxnzWk4pLLiP1rvgb05J5GY
         Ioq9Rog9Qr3wIPRTIE/xWuD+sSSjKcn+ubY+bcjWiJfsJlB1yx986Jq8V+pp4rZoSHfk
         8Mwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326828; x=1796931628;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofANmqTDY7fN3FTwDSfz43ETIJnCHAoUSu0H+DcCmMo=;
        b=LYlloDaeh7/DnJdqXdny4dUztrNaU+wxOTd/h+rD6siG/mR3Gr5Liu+slLCJSAoMZB
         NuljR4UK42lhBIvCY6Mza3Ea3e+59yns1IInlyjgZSaUbvoXLK0vdAq68xBgCU/n9Wux
         R5VUibaE1u403FhjqNw4z2ZBJvjD+38GeD/IlpszKqKQBdpIXIbF/FxUN8L7KdarwIO4
         yW6ayUCkOXALJXs45Hbaf1GLjacccpRKyj04iYDL52SgMqgjtivsSPPh9OJ+c6tlJaOt
         k0jOR+KpjCYZjkREeRJziIoDjtMRwnjqTxph9arx4wIjhN1go8FHMyB7UQzreRYPZ/UN
         s1Vw==
X-Forwarded-Encrypted: i=1; AL+hErGaltta1WAYon7TFcXEoec2Pg/dYLg7qKuBK7CbPZ2L27GeTodxWDarveD/z9FbS8fmYG9L2LL8lpI=@lists.linux.dev
X-Gm-Message-State: APuU4Z/lDenOR1nnddrc+OZH+mGeL4QuWAdZl61rIXP7MYlWMBYqix3E
	wBtiomDPhfMv8RBeYfF2qm6YZX/jMroNKuQCBzMG8O0TFi8wtzZseDYm237yN2MOe8Q=
X-Gm-Gg: AZFdTZe1YzrlTW9kNLqj+wgHnLgKa+C/jqxvcmjUzZS8/GTXc1R/pFxJC9jPvLHQd0V
	YcfiomSqNZVeaNm4TIfHthKusE+nxO5y+pJ9u9hSRP+mk8rp7nU4hk2S9l6Sla0YOli6pkaMcSb
	JRoK1EsZL/TkaFITJwYKBfX6oHk27V/gr2aflWJ8bsEr/8jJnaMDtPcRb6guHIx2vooCcouX46Q
	scmOsJUSBw4zSU7f6JmxdboVQl7BUDIkCwvta5sZSb3atFwukqV5pC8u6KOsfSPvrOMUQyjVNaQ
	fw01V6BWCr+QHlRcZX0NfKNcGfqg/KtXrIoXpEnfo3+zf7xZ2JgNXueMAERJYqTkB4SPdDz8OVj
	9oXEbPlSpgfAszLig1xICEgdhhuBWTl+Xe1vwdyzp6IwQLxdnG39O877X+AcyO+RJKn7qZ+yy14
	P0tFXRI/L73mudkPZ4OZAUEvQ0/XiOOAQXPhdja/egFezcMJ/TPAnye+ZFYFORvTkHldV+C+EaJ
	LQ+ttfcheW+ftqAGOEY63QXS63ETFNHOz89u1vZIVeEc2ReZqwccUN09nDJ9F+bbFfnK/oJw+Em
	ApwlJvxgrq6mRCblqQMCeHOgqHTcfWg2zl8hXedgF6SiFQq3NVJGiCWgAZ5sU1I3xuQezf0BwQf
	5y8H0lmL886VuMZq1EGk=
X-Received: by 2002:a05:600c:3b0e:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bbe1990930mr62134635e9.13.1796326384609;
        Thu, 03 Dec 2026 11:33:04 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe9ff9774sm1329085e9.0.2026.12.03.11.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:33:04 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: chenhuacai@kernel.org
Cc: kernel@xen0n.name,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	guodongtai@kylinos.cn,
	lianyangyang@kylinos.cn,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] LoongArch: cleanup dead static ftrace files
Date: Thu,  3 Dec 2026 19:33:02 +0000
Message-ID: <20261203193302.2572186-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Linux v6.17 removed static ftrace for architectures that support dynamic
ftrace in commit 9b4d5d330fcd ("ftrace: Make DYNAMIC_FTRACE always enabled
for architectures that support it"). Now, the DYNAMIC_FTRACE config option
can not be disabled when FUNCTION_TRACER=y, which makes ftrace.c and
mcount.S dead code.

Let's remove these dead files, and their impossible Makefile branch.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 arch/loongarch/kernel/Makefile |   9 +--
 arch/loongarch/kernel/ftrace.c |  73 ------------------------
 arch/loongarch/kernel/mcount.S | 101 ---------------------------------
 3 files changed, 2 insertions(+), 181 deletions(-)
 delete mode 100644 arch/loongarch/kernel/ftrace.c
 delete mode 100644 arch/loongarch/kernel/mcount.S

diff --git a/arch/loongarch/kernel/Makefile b/arch/loongarch/kernel/Makefile
index 6260c15adaba..afc2c3dc0f1e 100644
--- a/arch/loongarch/kernel/Makefile
+++ b/arch/loongarch/kernel/Makefile
@@ -27,13 +27,8 @@ CFLAGS_traps.o		+= $(call cc-disable-warning, override-init)
 CFLAGS_perf_event.o	+= $(call cc-disable-warning, override-init)
 
 ifdef CONFIG_FUNCTION_TRACER
-  ifndef CONFIG_DYNAMIC_FTRACE
-    obj-y += mcount.o ftrace.o
-    CFLAGS_REMOVE_ftrace.o = $(CC_FLAGS_FTRACE)
-  else
-    obj-y += mcount_dyn.o ftrace_dyn.o
-    CFLAGS_REMOVE_ftrace_dyn.o = $(CC_FLAGS_FTRACE)
-  endif
+  obj-y += mcount_dyn.o ftrace_dyn.o
+  CFLAGS_REMOVE_ftrace_dyn.o = $(CC_FLAGS_FTRACE)
   CFLAGS_REMOVE_inst.o = $(CC_FLAGS_FTRACE)
   CFLAGS_REMOVE_time.o = $(CC_FLAGS_FTRACE)
   CFLAGS_REMOVE_perf_event.o = $(CC_FLAGS_FTRACE)
diff --git a/arch/loongarch/kernel/ftrace.c b/arch/loongarch/kernel/ftrace.c
deleted file mode 100644
index 8c3ec1bc7aad..000000000000
--- a/arch/loongarch/kernel/ftrace.c
+++ /dev/null
@@ -1,73 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * Copyright (C) 2022 Loongson Technology Corporation Limited
- */
-
-#include <linux/init.h>
-#include <linux/ftrace.h>
-#include <linux/syscalls.h>
-#include <linux/uaccess.h>
-
-#include <asm/asm.h>
-#include <asm/asm-offsets.h>
-#include <asm/cacheflush.h>
-#include <asm/inst.h>
-#include <asm/loongarch.h>
-#include <asm/syscall.h>
-
-#include <asm-generic/sections.h>
-
-#ifdef CONFIG_FUNCTION_GRAPH_TRACER
-
-/*
- * As `call _mcount` follows LoongArch psABI, ra-saved operation and
- * stack operation can be found before this insn.
- */
-
-static int ftrace_get_parent_ra_addr(unsigned long insn_addr, int *ra_off)
-{
-	int limit = 32;
-	union loongarch_instruction *insn;
-
-	insn = (union loongarch_instruction *)insn_addr;
-
-	do {
-		insn--;
-		limit--;
-
-		if (is_ra_save_ins(insn))
-			*ra_off = -((1 << 12) - insn->reg2i12_format.immediate);
-
-	} while (!is_stack_alloc_ins(insn) && limit);
-
-	if (!limit)
-		return -EINVAL;
-
-	return 0;
-}
-
-void prepare_ftrace_return(unsigned long self_addr,
-		unsigned long callsite_sp, unsigned long old)
-{
-	int ra_off;
-	unsigned long return_hooker = (unsigned long)&return_to_handler;
-
-	if (unlikely(ftrace_graph_is_dead()))
-		return;
-
-	if (unlikely(atomic_read(&current->tracing_graph_pause)))
-		return;
-
-	if (ftrace_get_parent_ra_addr(self_addr, &ra_off))
-		goto out;
-
-	if (!function_graph_enter(old, self_addr, 0, NULL))
-		*(unsigned long *)(callsite_sp + ra_off) = return_hooker;
-
-	return;
-
-out:
-	ftrace_graph_stop();
-	WARN_ON(1);
-}
-#endif	/* CONFIG_FUNCTION_GRAPH_TRACER */
diff --git a/arch/loongarch/kernel/mcount.S b/arch/loongarch/kernel/mcount.S
deleted file mode 100644
index b6850503e061..000000000000
--- a/arch/loongarch/kernel/mcount.S
+++ /dev/null
@@ -1,101 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * LoongArch specific _mcount support
- *
- * Copyright (C) 2022 Loongson Technology Corporation Limited
- */
-
-#include <linux/export.h>
-#include <asm/ftrace.h>
-#include <asm/regdef.h>
-#include <asm/stackframe.h>
-
-	.text
-
-#define MCOUNT_S0_OFFSET	(0)
-#define MCOUNT_RA_OFFSET	(SZREG)
-#define MCOUNT_STACK_SIZE	(2 * SZREG)
-
-	.macro MCOUNT_SAVE_REGS
-	PTR_ADDI	sp, sp, -MCOUNT_STACK_SIZE
-	PTR_S		s0, sp, MCOUNT_S0_OFFSET
-	PTR_S		ra, sp, MCOUNT_RA_OFFSET
-	move		s0, a0
-	.endm
-
-	.macro MCOUNT_RESTORE_REGS
-	move		a0, s0
-	PTR_L		ra, sp, MCOUNT_RA_OFFSET
-	PTR_L		s0, sp, MCOUNT_S0_OFFSET
-	PTR_ADDI	sp, sp, MCOUNT_STACK_SIZE
-	.endm
-
-SYM_FUNC_START(_mcount)
-	la.pcrel	t1, ftrace_stub
-	la.pcrel	t2, ftrace_trace_function	/* Prepare t2 for (1) */
-	PTR_L		t2, t2, 0
-	beq		t1, t2, fgraph_trace
-
-	MCOUNT_SAVE_REGS
-
-	move		a0, ra				/* arg0: self return address */
-	move		a1, s0				/* arg1: parent's return address */
-	jirl		ra, t2, 0			/* (1) call *ftrace_trace_function */
-
-	MCOUNT_RESTORE_REGS
-
-fgraph_trace:
-#ifdef CONFIG_FUNCTION_GRAPH_TRACER
-	la.pcrel	t1, ftrace_stub
-	la.pcrel	t3, ftrace_graph_return
-	PTR_L		t3, t3, 0
-	bne		t1, t3, ftrace_graph_caller
-	la.pcrel	t1, ftrace_graph_entry_stub
-	la.pcrel	t3, ftrace_graph_entry
-	PTR_L		t3, t3, 0
-	bne		t1, t3, ftrace_graph_caller
-#endif
-
-SYM_INNER_LABEL(ftrace_stub, SYM_L_GLOBAL)
-	jr		ra
-#ifdef CONFIG_FUNCTION_GRAPH_TRACER
-SYM_INNER_LABEL(ftrace_graph_func, SYM_L_GLOBAL)
-	bl		ftrace_stub
-#endif
-SYM_FUNC_END(_mcount)
-EXPORT_SYMBOL(_mcount)
-
-#ifdef CONFIG_FUNCTION_GRAPH_TRACER
-SYM_FUNC_START(ftrace_graph_caller)
-	MCOUNT_SAVE_REGS
-
-	PTR_ADDI	a0, ra, -4			/* arg0: Callsite self return addr */
-	PTR_ADDI	a1, sp, MCOUNT_STACK_SIZE	/* arg1: Callsite sp */
-	move		a2, s0				/* arg2: Callsite parent ra */
-	bl		prepare_ftrace_return
-
-	MCOUNT_RESTORE_REGS
-	jr		ra
-SYM_FUNC_END(ftrace_graph_caller)
-
-SYM_FUNC_START(return_to_handler)
-	/* Save return value regs */
-	PTR_ADDI	sp, sp, -PT_SIZE
-	PTR_S		a0, sp, PT_R4
-	PTR_S		a1, sp, PT_R5
-	PTR_S		zero, sp, PT_R22
-
-	move		a0, sp
-	bl		ftrace_return_to_handler
-
-	/* Restore the real parent address: a0 -> ra */
-	move		ra, a0
-
-	/* Restore return value regs */
-	PTR_L		a0, sp, PT_R4
-	PTR_L		a1, sp, PT_R5
-	PTR_ADDI	sp, sp, PT_SIZE
-
-	jr		ra
-SYM_FUNC_END(return_to_handler)
-#endif /* CONFIG_FUNCTION_GRAPH_TRACER */
-- 
2.56.1

