Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821576;
	b=CT3kB8k/NU9gON8Vm91RfmnZs3HDSdeXgIU4sSC7lzEUIE3MDHxtlgnq3p50WhByqAJ9
	 TywsKP+6aQHCxG8vqHl0gIr/5wP4UgZ5UcmZAVznwAk64CTYJruA5URVlxLxRQj0KrNcw
	 d/gCLeEAC3Mq7Tc1n3RbTBVraQMJ02WY64JchUcSmSaD8g+zDy7Q+ep5AB4mutfeN6lbW
	 buAQbLty4IwwQXTTrWCD2KTiishxTdMRnxfedjsq6F26DW3FzNGqwc6fZvy2AnSnlZZtM
	 sFxR6C1ulFMtjPxwERReT+bcxXCop4s3Em/MnIH4Xo7kuZr4JIfAKmifEXJepjGPBQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821576;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=alZYqR5mQIWK2/2hB6rWijmNGvIprJ372+R/d8M/zBE=;
	b=nGmtqQdJfeV2DpJ8rCtrKm6xUbnTSgfGhrz9EOCwpzzyaRx0E251wRiD8dEVfTu2AIOy
	 qKtf0j4xLTCPBv24SHpiDMWDcuSmb6iBEjsH6NiBOPFT6vrIZQg/mnpAqZMI9GrxZSmv9
	 wYSsRQ4XBepBLUUbNjeRDaYLiiFG5UkY1ekHeWqv4P52y/uO8A4IdhURRyXcDIl8fWDEz
	 IuDk21Y6zufdIiSZ567AvYF9KReuuUks7i4O5W9Pbw+/IMqyxKTQXSgf8XF13BoBlnp/2
	 h9yQBROIzeVJY6/xYAE5FWbculvUqA4CofrQtpLTclLmLaKz3uNNTfAPmYrCwC8eAeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2727606A32F
	for <loongarch@lists.linux.dev>; Wed,  9 Dec 2026 13:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2727606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8AxntI_UhlrvBMnAA--.42826S3;
	Wed, 09 Dec 2026 21:06:07 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxBc09UhlrhjU7AA--.21947S4;
	Wed, 09 Dec 2026 21:06:07 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 2/7] LoongArch: Implement syscall wrappers
Date: Wed,  9 Dec 2026 21:06:00 +0800
Message-ID: <20261209130605.22237-3-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxBc09UhlrhjU7AA--.21947S4
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW3AFy7tr1Uuw4rKF48CF4rJFc_yoWxKFWDpF
	4DC34UGrs7Crn5ZasF934UWF1fCr4kWr1a9F13Ka9IkF1Iv3s5WryjgF9FyFnrA3s7GFWj
	qaySk345uF45JabCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv
	67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
	kF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j83kZUUUUU=

Currently, sys_call_table[] stores syscall handlers with various function
prototypes, and do_syscall() casts them to a single six-argument function
pointer type.

Without syscall wrappers, indirect call signature mismatches will break
Control Flow Integrity if CONFIG_CFI is enabled on LoongArch, and unused
userspace registers remain exposed to syscall handlers under speculation.

Select ARCH_HAS_SYSCALL_WRAPPER in Kconfig, add <asm/syscall_wrapper.h>,
and update sys_call_table[] in syscall.c so all syscalls are wrapped as
__loongarch_sys_<name>(const struct pt_regs *regs).

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/Kconfig                       |  1 +
 arch/loongarch/include/asm/syscall_wrapper.h | 81 ++++++++++++++++++++
 arch/loongarch/kernel/syscall.c              | 24 ++++--
 3 files changed, 100 insertions(+), 6 deletions(-)
 create mode 100644 arch/loongarch/include/asm/syscall_wrapper.h

diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
index b5ed4881d3c0..f2b3c44b9f28 100644
--- a/arch/loongarch/Kconfig
+++ b/arch/loongarch/Kconfig
@@ -28,6 +28,7 @@ config LOONGARCH
 	select ARCH_HAS_PTE_SPECIAL if 64BIT
 	select ARCH_HAS_SET_MEMORY
 	select ARCH_HAS_SET_DIRECT_MAP
+	select ARCH_HAS_SYSCALL_WRAPPER
 	select ARCH_HAS_TICK_BROADCAST if GENERIC_CLOCKEVENTS_BROADCAST
 	select ARCH_HAS_UBSAN
 	select ARCH_HAS_VDSO_ARCH_DATA
diff --git a/arch/loongarch/include/asm/syscall_wrapper.h b/arch/loongarch/include/asm/syscall_wrapper.h
new file mode 100644
index 000000000000..4a2f04050e8d
--- /dev/null
+++ b/arch/loongarch/include/asm/syscall_wrapper.h
@@ -0,0 +1,81 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * syscall_wrapper.h - LoongArch specific wrappers to syscall definitions
+ *
+ * Based on arch/riscv/include/asm/syscall_wrapper.h
+ */
+
+#ifndef __ASM_SYSCALL_WRAPPER_H
+#define __ASM_SYSCALL_WRAPPER_H
+
+#include <asm/ptrace.h>
+
+#ifdef CONFIG_64BIT
+
+#define __SYSCALL_SE_DEFINEx(x, name, ...)						\
+	static long __se_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__));			\
+	static long __se_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__))
+
+#define SC_LOONGARCH_REGS_TO_ARGS(x, ...)						\
+	__MAP(x,__SC_ARGS								\
+	      ,,regs->orig_a0,,regs->regs[5],,regs->regs[6]				\
+	      ,,regs->regs[7],,regs->regs[8],,regs->regs[9])
+
+#else
+/*
+ * Use type aliasing to ensure registers a0-a5 are correctly passed to the syscall
+ * implementation when >word-size arguments are used.
+ */
+#define __SYSCALL_SE_DEFINEx(x, name, ...)						\
+	__diag_push();									\
+	__diag_ignore(GCC, 8, "-Wattribute-alias",					\
+			"Type aliasing is used to sanitize syscall arguments");		\
+	__diag_ignore(clang, 23, "-Wunknown-warning-option",				\
+		      "Avoid breaking versions without -Wattribute-alias");		\
+	__diag_ignore(clang, 23, "-Wattribute-alias",					\
+			"Type aliasing is used to sanitize syscall arguments");		\
+	static long __se_sys##name(ulong, ulong, ulong, ulong, ulong, ulong)		\
+			__attribute__((alias(__stringify(___se_sys##name))));		\
+	__diag_pop();									\
+	static long noinline ___se_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__))		\
+			__used;								\
+	static long ___se_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__))
+
+#define SC_LOONGARCH_REGS_TO_ARGS(x, ...)						\
+	regs->orig_a0,regs->regs[5],regs->regs[6],regs->regs[7],regs->regs[8],regs->regs[9]
+
+#endif /* CONFIG_64BIT */
+
+#define __SYSCALL_DEFINEx(x, name, ...)							\
+	asmlinkage long __loongarch_sys##name(const struct pt_regs *regs);		\
+	ALLOW_ERROR_INJECTION(__loongarch_sys##name, ERRNO);				\
+	static inline long __do_sys##name(__MAP(x,__SC_DECL,__VA_ARGS__));		\
+	__SYSCALL_SE_DEFINEx(x, name, __VA_ARGS__)					\
+	{										\
+		long ret = __do_sys##name(__MAP(x,__SC_CAST,__VA_ARGS__));		\
+		__MAP(x,__SC_TEST,__VA_ARGS__);						\
+		__PROTECT(x, ret,__MAP(x,__SC_ARGS,__VA_ARGS__));			\
+		return ret;								\
+	}										\
+	asmlinkage long __loongarch_sys##name(const struct pt_regs *regs)		\
+	{										\
+		return __se_sys##name(SC_LOONGARCH_REGS_TO_ARGS(x,__VA_ARGS__));	\
+	}										\
+	static inline long __do_sys##name(__MAP(x,__SC_DECL,__VA_ARGS__))
+
+#define SYSCALL_DEFINE0(sname)								\
+	SYSCALL_METADATA(_##sname, 0);							\
+	asmlinkage long __loongarch_sys_##sname(const struct pt_regs *__unused);	\
+	ALLOW_ERROR_INJECTION(__loongarch_sys_##sname, ERRNO);				\
+	asmlinkage long __loongarch_sys_##sname(const struct pt_regs *__unused)
+
+#define COND_SYSCALL(name)								\
+	asmlinkage long __weak __loongarch_sys_##name(const struct pt_regs *regs);	\
+	asmlinkage long __weak __loongarch_sys_##name(const struct pt_regs *regs)	\
+	{										\
+		return sys_ni_syscall();						\
+	}
+
+asmlinkage long __loongarch_sys_ni_syscall(const struct pt_regs *__unused);
+
+#endif /* __ASM_SYSCALL_WRAPPER_H */
diff --git a/arch/loongarch/kernel/syscall.c b/arch/loongarch/kernel/syscall.c
index 1a2a6acd3243..d5b26adf2067 100644
--- a/arch/loongarch/kernel/syscall.c
+++ b/arch/loongarch/kernel/syscall.c
@@ -22,8 +22,13 @@
 #include <asm-generic/syscalls.h>
 
 #undef __SYSCALL
-#define __SYSCALL(nr, call)	[nr] = (call),
+#define __SYSCALL(nr, call)	asmlinkage long __loongarch_##call(const struct pt_regs *);
 #define __SYSCALL_WITH_COMPAT(nr, native, compat) __SYSCALL(nr, native)
+#ifdef CONFIG_32BIT
+#include <asm/syscall_table_32.h>
+#else
+#include <asm/syscall_table_64.h>
+#endif
 
 SYSCALL_DEFINE6(mmap, unsigned long, addr, unsigned long, len, unsigned long,
 		prot, unsigned long, flags, unsigned long, fd, unsigned long, offset)
@@ -43,8 +48,11 @@ SYSCALL_DEFINE6(mmap2, unsigned long, addr, unsigned long, len, unsigned long,
 	return ksys_mmap_pgoff(addr, len, prot, flags, fd, offset >> (PAGE_SHIFT - 12));
 }
 
+#undef __SYSCALL
+#define __SYSCALL(nr, call)	[nr] = __loongarch_##call,
+
 void * const sys_call_table[__NR_syscalls] = {
-	[0 ... __NR_syscalls - 1] = sys_ni_syscall,
+	[0 ... __NR_syscalls - 1] = __loongarch_sys_ni_syscall,
 #ifdef CONFIG_32BIT
 #include <asm/syscall_table_32.h>
 #else
@@ -52,8 +60,7 @@ void * const sys_call_table[__NR_syscalls] = {
 #endif
 };
 
-typedef long (*sys_call_fn)(unsigned long, unsigned long,
-	unsigned long, unsigned long, unsigned long, unsigned long);
+typedef long (*sys_call_fn)(const struct pt_regs *);
 
 void noinstr __no_stack_protector do_syscall(struct pt_regs *regs)
 {
@@ -72,10 +79,15 @@ void noinstr __no_stack_protector do_syscall(struct pt_regs *regs)
 	if (likely(syscall_enter_from_user_mode_randomize_stack(regs, &nr))) {
 		if (nr < NR_syscalls) {
 			syscall_fn = sys_call_table[array_index_nospec(nr, NR_syscalls)];
-			regs->regs[4] = syscall_fn(regs->orig_a0, regs->regs[5], regs->regs[6],
-						   regs->regs[7], regs->regs[8], regs->regs[9]);
+			regs->regs[4] = syscall_fn(regs);
 		}
 	}
 
 	syscall_exit_to_user_mode(regs);
 }
+
+/* Not defined using SYSCALL_DEFINE0 to avoid error injection */
+asmlinkage long __loongarch_sys_ni_syscall(const struct pt_regs *__unused)
+{
+	return -ENOSYS;
+}
-- 
2.42.0

