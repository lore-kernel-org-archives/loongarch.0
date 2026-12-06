Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585771;
	b=Cr5wLNWPZ4Hw1fmNRhrqK4an4JIMtlnnRmxtT7hFdv3EPHc9LuiF91sGvyZqySsLPCyx
	 rXlvDrRPSSLHtDPvQJijqi3chfgsqoRAFBisRt3vxFwnUVY76j0Luu7kFXMRee7YrQdUv
	 8471qzL0omKLnIpB0k5GhuX0dgtcJxDx5Hk8vYJoqwwU3xD6j/KHp5YF5bKfDji8urjqv
	 odFsL0wp5IMJQ6xqR5yL3oq9KD0XwytPtAC0sdQOq/32hR3UCKIEMsYoj9OpilwiTZhE7
	 T9g1VEI0sgLhrsUm02jwv7gZhPi8JUiH+LxShC7SuLZ/k3fgckSTldw54TXhsZf0e2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Z8NVbrkXZHasz2Fj0EMXWOjsqlkH6Z4cnN7unk045M=;
	b=nLQbYWv/ZmW6L+434ieW15PEyI3gPsqnbLGXJuLdX7TyhlpYhN8Wwgafm+tJOR5DZUOr
	 vFqiaFXibMrjbAt3zOwyVjsRhWjjG+PkPi9Iwln+2tDrAqlenSidepeOSHqrMDZLwPkMn
	 2bxwqhAUPtgGKcIHcIxpoR0BfcQrwaB6wJ6/4lCbbw6CZKjy87HLmO9NG/bd+I1qUGhT7
	 4xmh9T8ZMlja7TX5ysA09RO+/T625oXs+r8tsGLiDtYFx/fBleywoHgRL3lMXfHlrR6uQ
	 QVNqdJVPPtE7Dn9pWECpDxC0fxvsW7Xn97LgBVp53ZpBvJo8uiOchq3W0DhkZScxdqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQChl8dk;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BFB606A324
	for <loongarch@lists.linux.dev>; Sun,  6 Dec 2026 19:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15BFB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQChl8dk
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso2470620f8f.2
        for <loongarch@lists.linux.dev>; Sun, 06 Dec 2026 11:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585769; x=1797190569; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Z8NVbrkXZHasz2Fj0EMXWOjsqlkH6Z4cnN7unk045M=;
        b=sQChl8dkrfPl+Jow4iN4/GwSDh+zqhDazlnFp/Zh7aL7scoQcSpbtzvFxP3ZKWnn+i
         eYxZEqBNwju2JIv4zk7+nMh29IisTuDkoOG+L3enCUNghpOnmY/TBX55+rkHB4nXPjmQ
         gaRyV9ek57XJsA1FnwNs4zaHb4jqTIH9+u+fhhoSxfUAi2pmx/QCWA8rrB8togaDqbp6
         8feCkCSaGruCbF9MLcAEsPgnpnxAgP/+Zu+6xAftuo8QBhCMzO4dOGbgrgM53L+6y1Yb
         ZDSt9NExAPAut9fUwWrhWKZ6QaZeF2Mi+KYa56N3IAt4j+cegonfBhgSwoJ++UZ9C6cq
         tUww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585769; x=1797190569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Z8NVbrkXZHasz2Fj0EMXWOjsqlkH6Z4cnN7unk045M=;
        b=J5P4yghiL8giVZBZABAbMPHtLMTJvJLhssLkLSntvVwZhUH59qn36flTDdK4S2hPB4
         xbh0BpLId2Co4OFgCez1UY7DlDYR7WzGQSb/uGFIiWunIGueF/cFWJs0o1w8836wuCTp
         1eFZWmvKcgnOcXmnjBjTDi/Ncgh0v4qQy5neyem8TjGv9OkTcP7DdcAM/tSUfMZ4yR8Q
         w+mHerGlrlgfhaHBGWEJmTvV1pzwEAxJNvsAcJ21f9dHmZezwfP9DV6hBhpLKw2h32m6
         qUCwDxdO55xv1LmHpnv5Mb9Fqsrbikhgfpv8y02U2qgiSkCiY9M1pYAB2fC5k/5x1+R7
         8ozg==
X-Forwarded-Encrypted: i=1; AL+hErGjbCCz0HTm2YkbTxT38dYWCE3D6X5PtzUmuqKbytBPF5oVLG8oGLplkC0Yb1A0Y4kywAldGs71MvM=@lists.linux.dev
X-Gm-Message-State: AB4q+uE+6NuWMdW2FLOLiPBVf29rX57nypKDXUPm5Iroq83a3a8cG87U
	ClMjuqu92ux8U9iR/mmiWDqzSvIWiuD23rzYIzz4cBM4oErDQmrnBK/r
X-Gm-Gg: AZFdTZcNkX3K0w5PHl20nez8DyisYV5m9/yQFObtUaFCpyutYLdg7lqGlBZmfWbcVcx
	HJncmtNvQMRfaQVv1Yk+0HpOsdw/5N2liRkd6ku7siIm5DEg7Vd6IjXGcC8UUtY8ZvlJmqPklbE
	gsClYj6dLqNGNtTjS1mHa5RSxQqUJkDK/EOwQEtz0Zybh4LpRsx+k0TnaMDB/+vHR9upLJ0CPPq
	LsVdmwLqH4Cw0SimAru4Yza2Ko0Ay8I7JbekggcE/FMXrLJXS2oH6bislyh1T3LEOTH55FT0mbK
	pEANlFZNs0Y5tmNzrovxezsPvDgFNZ2KiBY1ksHH6+lj9/mVUWsEDxmEVknGGoIM22IipwRSmW/
	Z2LKPZQEnI/WfTYUzEAqpeKysqNLEG7qLvLMoKKc9ik/OdelwxOZIxPk6NwI5npaKndjZZzIAjS
	iaOARYGr/P0n9zgi1X8Z5RSv7qeqIw7HoNf1STsce7mXlUXrj2zAfaPBoIY/RibI9d6bmx1nFKD
	eEYIIeJ+vYg8QX6YGIxYfR3hI1M1WXLCRMWtHAe4Fnj2YR8wHyikTFIHDhn9tlMOXFy0Ndwhcbw
	fE1ODy8DxrSIqVVpoNFiI1vp9NkuKezRjyVy+oVrbAeQ4RX/uhyjSijiiLudSeoYIJHi0ucp6iX
	RSkWZQgT6SVE07LK4aNDfhjOIlrJ8pd1zLSirsyM=
X-Received: by 2002:a05:6000:2308:b0:4a6:9f2f:414b with SMTP id ffacd0b85a97d-4d1ea1d5dccmr18525665f8f.32.1796585769187;
        Sun, 06 Dec 2026 11:36:09 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm18641661f8f.0.2026.12.06.11.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:36:08 -0800 (PST)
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
Subject: [PATCH v2] LoongArch: cleanup dead static ftrace files
Date: Sun,  6 Dec 2026 19:35:45 +0000
Message-ID: <20261206193545.14291-1-julianbraha@gmail.com>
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
mcount.S dead code. Accordingly, the '#ifndef CONFIG_DYNAMIC_FTRACE'
static condition in arch/loongarch/include/asm/ftrace.h will always be
false.

Let's remove this dead code.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
Changes since v1:
- cleanup the dead '#ifndef CONFIG_DYNAMIC_FTRACE' (sashiko/Jinyang)

Link to v1:
https://lore.kernel.org/all/20261203193302.2572186-1-julianbraha@gmail.com/
---
 arch/loongarch/include/asm/ftrace.h |  10 ---
 arch/loongarch/kernel/Makefile      |   9 +--
 arch/loongarch/kernel/ftrace.c      |  73 --------------------
 arch/loongarch/kernel/mcount.S      | 101 ----------------------------
 4 files changed, 2 insertions(+), 191 deletions(-)
 delete mode 100644 arch/loongarch/kernel/ftrace.c
 delete mode 100644 arch/loongarch/kernel/mcount.S

diff --git a/arch/loongarch/include/asm/ftrace.h b/arch/loongarch/include/asm/ftrace.h
index f4caaf764f9e..27260eb4135d 100644
--- a/arch/loongarch/include/asm/ftrace.h
+++ b/arch/loongarch/include/asm/ftrace.h
@@ -16,14 +16,6 @@
 
 #ifndef __ASSEMBLER__
 
-#ifndef CONFIG_DYNAMIC_FTRACE
-
-#define mcount _mcount
-extern void _mcount(void);
-extern void prepare_ftrace_return(unsigned long self_addr, unsigned long callsite_sp, unsigned long old);
-
-#else
-
 struct dyn_ftrace;
 struct dyn_arch_ftrace { };
 
@@ -39,8 +31,6 @@ static inline unsigned long ftrace_call_adjust(unsigned long addr)
 
 void prepare_ftrace_return(unsigned long self_addr, unsigned long *parent);
 
-#endif /* CONFIG_DYNAMIC_FTRACE */
-
 #ifdef CONFIG_HAVE_DYNAMIC_FTRACE_WITH_ARGS
 struct ftrace_ops;
 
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

