Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821577;
	b=l4l4ZEElPGQU5i5PXb+MwuNBVQo9UmnlMuzgeKsxwnzjqKaXEZXe2e+9VupD4hIqFR1f
	 qgsqjV+3ETfG8+S8IPPijLApf8+42VvQYb0SJ1EUKBD2iSVc8jQgRxL6rdgoOnxNwBRaW
	 YFWQZn01pp7TgBd9U2Xe/tfZudG6Do4lrrP2I9MOS+OsowNIKxJzdptbN9P9VfoHiRP2+
	 ApVx58ojcSEydfhVAlqFvIGIEymY2m2JBK5lHrRhmgbcsnNuBB1EWvFa3j/+2QnRCyFET
	 Rk8wphnEFR/5qPHyMsu8c1m97DdVfWj7agkCbTJeczKSFNKdXXon83cFlUimwanRdcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821577;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=DYEUZEZCdp/7MLXnSQm4HL6KjwvWp5V191WB4yIo6ag=;
	b=iIEqqnbDiPWjJxpY6TNLfrZnwHNz+mnD8qKDKRmvmkarRg7XpRcujiZYzXwjo+KdMq9+
	 y0o6phe2fTBy8AaBBU/of0SqGzHnY5B3LnrAqDBPB1QW3Z9bVJ7gHWvbusoz0UBYRUoXj
	 /6p0ZqGAySQrGfKXYNrkdbbWARbNr7P451loTJ06Gtd3xVYvUKc+lPrm0Psu/OE9gp5rr
	 JdovLyY+gdhedU0cS7Juqu47kYQwYYszvT7b+/YF2g5OaEr0v9zVE7FHZCM+XxIuMCGr0
	 kwtfBwVSzpnmwiXzuzx3l1ts21Ff6NNgtZ2VaQjtocUUbvChaqPUsl+ZY3mihX3G2Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 444EA606A33E
	for <loongarch@lists.linux.dev>; Wed,  9 Dec 2026 13:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 444EA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8Bxb9NAUhlrwRMnAA--.3010S3;
	Wed, 09 Dec 2026 21:06:08 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxBc09UhlrhjU7AA--.21947S6;
	Wed, 09 Dec 2026 21:06:08 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 4/7] LoongArch: Add types to indirectly called assembly functions
Date: Wed,  9 Dec 2026 21:06:02 +0800
Message-ID: <20261209130605.22237-5-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxBc09UhlrhjU7AA--.21947S6
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7tr4xXw48Cr15Zr48CrWDKFX_yoW5JFy5pr
	9xAFn3GrWkGFn3KFykKayUur47J3Z7WrW2v3ZrCryrCFZrWr1qqr10qrnrXFyxWa1kArWI
	9FyrCw1vyFWqqwcCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU2F4iUUUUU

Select ARCH_USE_SYM_ANNOTATIONS, define SYM_TYPED_FUNC_START in
<asm/linkage.h> with the required .cfi_startproc directive, and
annotate indirectly called assembly functions (ftrace_stub and
ftrace_stub_graph) with SYM_TYPED_FUNC_START to emit type info
needed for Kernel Control Flow Integrity (kCFI).

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/Kconfig               | 1 +
 arch/loongarch/include/asm/linkage.h | 4 ++++
 arch/loongarch/kernel/mcount_dyn.S   | 7 ++++++-
 3 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
index f2b3c44b9f28..ed25f74fd136 100644
--- a/arch/loongarch/Kconfig
+++ b/arch/loongarch/Kconfig
@@ -79,6 +79,7 @@ config LOONGARCH
 	select ARCH_USE_MEMTEST
 	select ARCH_USE_QUEUED_RWLOCKS
 	select ARCH_USE_QUEUED_SPINLOCKS
+	select ARCH_USE_SYM_ANNOTATIONS
 	select ARCH_WANT_DEFAULT_BPF_JIT if HAVE_EBPF_JIT
 	select ARCH_WANT_DEFAULT_TOPDOWN_MMAP_LAYOUT
 	select ARCH_WANT_LD_ORPHAN_WARN
diff --git a/arch/loongarch/include/asm/linkage.h b/arch/loongarch/include/asm/linkage.h
index ae937d1708b2..97e94fbd2c77 100644
--- a/arch/loongarch/include/asm/linkage.h
+++ b/arch/loongarch/include/asm/linkage.h
@@ -29,6 +29,10 @@
 	SYM_START(name, SYM_L_WEAK, SYM_A_NONE)		\
 	.cfi_startproc;
 
+#define SYM_TYPED_FUNC_START(name)			\
+	SYM_TYPED_START(name, SYM_L_GLOBAL, SYM_A_ALIGN)\
+	.cfi_startproc;
+
 #define SYM_FUNC_END(name)				\
 	.cfi_endproc;					\
 	SYM_END(name, SYM_T_FUNC)
diff --git a/arch/loongarch/kernel/mcount_dyn.S b/arch/loongarch/kernel/mcount_dyn.S
index 5729c20e5b8b..d3ac86709d10 100644
--- a/arch/loongarch/kernel/mcount_dyn.S
+++ b/arch/loongarch/kernel/mcount_dyn.S
@@ -3,6 +3,7 @@
  * Copyright (C) 2022 Loongson Technology Corporation Limited
  */
 
+#include <linux/cfi_types.h>
 #include <asm/ftrace.h>
 #include <asm/regdef.h>
 #include <asm/stackframe.h>
@@ -68,7 +69,7 @@
 	PTR_S		t8, sp, PT_R3
 	.endm
 
-SYM_FUNC_START(ftrace_stub)
+SYM_TYPED_FUNC_START(ftrace_stub)
 	jr		ra
 SYM_FUNC_END(ftrace_stub)
 
@@ -132,6 +133,10 @@ SYM_CODE_END(ftrace_regs_caller)
 #endif
 
 #ifdef CONFIG_FUNCTION_GRAPH_TRACER
+SYM_TYPED_FUNC_START(ftrace_stub_graph)
+	jr		ra
+SYM_FUNC_END(ftrace_stub_graph)
+
 SYM_CODE_START(ftrace_graph_caller)
 	UNWIND_HINT_UNDEFINED
 	PTR_L		a0, sp, PT_ERA
-- 
2.42.0

