Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916951;
	b=4kzUE9IxIwsfRZRJhD5vPIe2vgTESUjZ11DsyqwuyrHyXMZ1sF2MvESm29S50UI/RBkU
	 Jt8eTfnG7ODju6zKqXSQdK0LLyVDJUOgSaIsWLElLDgvWw64C1ykLo7jtn2DBRvi7UT4D
	 yUHVZ1AGRSIeQKAZniOxXLzWBIou5m2RwqJgUnO2F112u+tOkZSihKfFVuuwVzNmGhoRA
	 jS9F3rvm981HyhCuqYAUELo8lhX49Le9eUpVFYKAmxCgiuWQltWXcHDygmDwpeEfLoaKf
	 oye8H3N1cc4aZXvjvhy58Kv6XBVdJi6wH5IRVI1MFyMNHNxYvzUvWEF5UNvIyd90BrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916951;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CVpsXyHxQibrlBv4aqCE2y2/VsvUoXq+emvZpCM+5q4=;
	b=deCJQZ6kcH04+XsbCXDmMzkDaarFlJdErxluXn2tM0Zvt5QhkQCMxTlVlquL63gpr6WJ
	 3Xg6XoT2Nw7IG+vp6RMKN0MOq6H28YwTQ8OXyFOJ0YPZ3Nioh7C2epFsVWnl8W1RTX6I1
	 Yob7AeAG1xcV8/jg/a85Q4B90PzpRfNR0MJkTecKHvq8cHIbDepmeGwbiDEBeTZzXCP3e
	 728X6GL7bgvovNG2oDBxiVi6J4w7kOTnIQlUVzHVLOXmTS8p1SpRc8Um+2Jzjd+WEdTnd
	 c+rkOfOGiyIhfwj/6gP+AsYvRRxuKmU1DUTJK9EiIO6erm6IeCvp+J3n+CFqREy82Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="snkB/Tez";
	arc=none smtp.remote-ip=95.215.58.161
Received: from mta1.migadu.com (out-161.mta1.migadu.com [95.215.58.161])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699C8606A32D
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 15:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=snkB/Tez
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=+jkNuSqTPGHZ6cgvZWS5+yylrb0tkGs66B/Bw+VUHWk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796916948; v=1; x=1797521748;
 b=snkB/TezXX/iUp0+qyBzdCVSbGD/k+LTRCzKTRKYxRjvwhHJpWJpmW1Wu8q8Yw3RfEfdSdIW
 77w693azv36dS4d9TJKvMMln3W69WrXEd0lubQ9BTBBESqtBjNAJCwLDEylEPptMvFDV+i1tCgi
 0LR6gYwUI0QaYpEgBOooyS3w=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id bea257af1a84397b;
	Thu, 10 Dec 2026 15:35:48 +0000
X-Mizu-Trace-ID: bea257af1a84397b
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org
Cc: kernel@xen0n.name,
	xry111@xry111.site,
	guodongtai@kylinos.cn,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] LoongArch: Fix PCALA64 relocations that cross a page in modules
Date: Thu, 10 Dec 2026 07:35:35 -0800
Message-ID: <20261210153535.45227-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: George Guo <guodongtai@kylinos.cn>

The extreme code model builds an address with

  pcalau12i  rd, %pc_hi20(sym)
  addi.d     rt, $zero, %pc_lo12(sym)
  lu32i.d    rt, %pc64_lo20(sym)
  lu52i.d    rt, rt, %pc64_hi12(sym)

Modules use it for per-CPU variables.

The psABI computes R_LARCH_PCALA64_LO20 and R_LARCH_PCALA64_HI12
relative to the page of the pcalau12i, as lld and BFD do, but
apply_r_larch_pcala() uses the page of the lu32i.d or lu52i.d itself.
When the sequence crosses a page boundary and the 32-bit offset to the
symbol wraps between the two pages, lu32i.d or lu52i.d gets upper bits
that are off by one, and the sequence silently addresses the wrong
memory.

The psABI requires the four instructions to be adjacent, so the
pcalau12i is at PC - 8 for PCALA64_LO20 and PC - 12 for PCALA64_HI12.
Use its address for these two relocations.

Fixes: 9bd1e38032fb ("LoongArch: Support PC-relative relocations in modules")
Cc: stable@vger.kernel.org
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
Tested on a LoongArch machine with the module below. Each case puts the
sequence at an offset in its own page, so that the page boundary falls
after the lu32i.d (4084), the addi.d (4088) or the pcalau12i (4092);
at 4076 nothing crosses. The lo20 and hi12 cases target their own page
plus an addend that makes the 32-bit page offset wrap, so an unfixed
loader always gets them wrong. The sym cases target jiffies in the
kernel image. The module fails to load if any case is wrong.

Without this patch:

  pcala64_lo20_4076  at page+4076: got ffff8000827a8100 expect ffff8000827a8100  PASS
  pcala64_lo20_4084  at page+4084: got ffff8000827aa100 expect ffff8000827aa100  PASS
  pcala64_lo20_4088  at page+4088: got ffff7fff827ac100 expect ffff8000827ac100  FAIL (loader not fixed?)
  pcala64_lo20_4092  at page+4092: got ffff7fff827ae100 expect ffff8000827ae100  FAIL (loader not fixed?)
  pcala64_hi12_4076  at page+4076: got 000f7fff827b0100 expect 000f7fff827b0100  PASS
  pcala64_hi12_4084  at page+4084: got ffff7fff827b2100 expect 000f7fff827b2100  FAIL (loader not fixed?)
  pcala64_hi12_4088  at page+4088: got 000f7ffe827b4100 expect 000f7fff827b4100  FAIL (loader not fixed?)
  pcala64_hi12_4092  at page+4092: got 000f7ffe827b6100 expect 000f7fff827b6100  FAIL (loader not fixed?)
  pcala64_sym_4076   at page+4076: got 90000000032e19c0 expect 90000000032e19c0  PASS
  pcala64_sym_4084   at page+4084: got 90000000032e19c0 expect 90000000032e19c0  PASS
  pcala64_sym_4088   at page+4088: got 90000000032e19c0 expect 90000000032e19c0  PASS
  pcala64_sym_4092   at page+4092: got 90000000032e19c0 expect 90000000032e19c0  PASS
  7/12 passed

With this patch:

  pcala64_lo20_4076  at page+4076: got ffff800082798100 expect ffff800082798100  PASS
  pcala64_lo20_4084  at page+4084: got ffff80008279a100 expect ffff80008279a100  PASS
  pcala64_lo20_4088  at page+4088: got ffff80008279c100 expect ffff80008279c100  PASS
  pcala64_lo20_4092  at page+4092: got ffff80008279e100 expect ffff80008279e100  PASS
  pcala64_hi12_4076  at page+4076: got 000f7fff827a0100 expect 000f7fff827a0100  PASS
  pcala64_hi12_4084  at page+4084: got 000f7fff827a2100 expect 000f7fff827a2100  PASS
  pcala64_hi12_4088  at page+4088: got 000f7fff827a4100 expect 000f7fff827a4100  PASS
  pcala64_hi12_4092  at page+4092: got 000f7fff827a6100 expect 000f7fff827a6100  PASS
  pcala64_sym_4076   at page+4076: got 90000000036e19c0 expect 90000000036e19c0  PASS
  pcala64_sym_4084   at page+4084: got 90000000036e19c0 expect 90000000036e19c0  PASS
  pcala64_sym_4088   at page+4088: got 90000000036e19c0 expect 90000000036e19c0  PASS
  pcala64_sym_4092   at page+4092: got 90000000036e19c0 expect 90000000036e19c0  PASS
  12/12 passed

The test module:

==> Makefile <==
# SPDX-License-Identifier: GPL-2.0
obj-m := pcala64_test.o
pcala64_test-y := pcala64_main.o pcala64_cases.o

# Hand-placed sequences with nop padding, not real functions: keep objtool out.
OBJECT_FILES_NON_STANDARD_pcala64_cases.o := y

KDIR ?= /lib/modules/$(shell uname -r)/build

all:
	$(MAKE) -C $(KDIR) M=$(CURDIR) modules

clean:
	$(MAKE) -C $(KDIR) M=$(CURDIR) clean

==> pcala64.h <==
/* SPDX-License-Identifier: GPL-2.0 */
#ifndef PCALA64_H
#define PCALA64_H

/*
 * Addends for the CASE_SELF targets, relative to the case's own page.
 * Both put the target page exactly 2 GiB (mod 4 GiB) from the pcalau12i's
 * page, where the 32-bit page offset wraps.  A_LO20 makes the wrong anchor
 * show in lu32i.d, A_HI12 in lu52i.d.  Shared by the .S and the .c file.
 */
#define A_LO20	0x0000000080000100
#define A_HI12	0x000fffff80000100

#endif

==> pcala64_cases.S <==
/* SPDX-License-Identifier: GPL-2.0 */
/*
 * Each case is one 4-instruction PC-relative sequence
 *
 *	pcalau12i  $t0, %pc_hi20(target)
 *	addi.d     $t1, $zero, %pc_lo12(target)
 *	lu32i.d    $t1, %pc64_lo20(target)
 *	lu52i.d    $t1, $t1, %pc64_hi12(target)
 *	add.d      $a0, $t0, $t1
 *
 * placed at a chosen offset in its own 4 KiB page, so that the page
 * boundary falls between chosen instructions:
 *
 *	pos 4076  nothing crosses
 *	pos 4084  only lu52i.d is on the next page   (HI12 crosses)
 *	pos 4088  lu32i.d and lu52i.d are            (LO20 + HI12 cross)
 *	pos 4092  everything after pcalau12i is      (LO20 + HI12 cross)
 *
 * The function returns the address the sequence computes.
 *
 * CASE_SELF targets <its own page> + addend.  The addend is picked so the
 * page offset from the pcalau12i to the target is exactly -2 GiB in 32 bits,
 * so a loader that takes PCALA64_LO20/HI12 from the wrong page gets them
 * wrong every time, wherever the module lands.  The target is never
 * dereferenced, only computed.
 *
 * CASE_SYM targets a real kernel symbol (module -> DMW, the livepatch case).
 */
#include "pcala64.h"

	.section .text.pcala64_cases, "ax"
	.balign 4096

.macro PCALA64_SEQ target
	pcalau12i	$t0, %pc_hi20(\target)
	addi.d		$t1, $zero, %pc_lo12(\target)
	lu32i.d		$t1, %pc64_lo20(\target)
	lu52i.d		$t1, $t1, %pc64_hi12(\target)
	add.d		$a0, $t0, $t1
	jr		$ra
.endm

.macro PAD_TO pos
	.rept (\pos) / 4
	nop
	.endr
.endm

.macro CASE_SELF name, pos, addend
	.balign 4096
	.globl \name\()_page
\name\()_page:
	PAD_TO \pos
	.globl \name
\name:
	PCALA64_SEQ "\name\()_page + \addend"
	.balign 4096
.endm

.macro CASE_SYM name, pos, sym
	.balign 4096
	.globl \name\()_page
\name\()_page:
	PAD_TO \pos
	.globl \name
\name:
	PCALA64_SEQ \sym
	.balign 4096
.endm

	CASE_SELF pcala64_lo20_4076, 4076, A_LO20
	CASE_SELF pcala64_lo20_4084, 4084, A_LO20
	CASE_SELF pcala64_lo20_4088, 4088, A_LO20
	CASE_SELF pcala64_lo20_4092, 4092, A_LO20

	CASE_SELF pcala64_hi12_4076, 4076, A_HI12
	CASE_SELF pcala64_hi12_4084, 4084, A_HI12
	CASE_SELF pcala64_hi12_4088, 4088, A_HI12
	CASE_SELF pcala64_hi12_4092, 4092, A_HI12

	CASE_SYM  pcala64_sym_4076, 4076, jiffies
	CASE_SYM  pcala64_sym_4084, 4084, jiffies
	CASE_SYM  pcala64_sym_4088, 4088, jiffies
	CASE_SYM  pcala64_sym_4092, 4092, jiffies

==> pcala64_main.c <==
// SPDX-License-Identifier: GPL-2.0
/*
 * Check the LoongArch module loader's handling of R_LARCH_PCALA64_LO20 and
 * R_LARCH_PCALA64_HI12 when the 4-instruction sequence crosses a page.
 * The sequences are in pcala64_cases.S.
 *
 * Loading fails with -EINVAL if any case computes the wrong address, so
 *
 *	insmod pcala64_test.ko && rmmod pcala64_test
 *
 * succeeds only on a fixed kernel.  dmesg has a line per case.
 */
#include <linux/jiffies.h>
#include <linux/kernel.h>
#include <linux/module.h>
#include "pcala64.h"

#define CASE(name)							\
	extern unsigned long name(void);				\
	extern char name##_page[]

CASE(pcala64_lo20_4076); CASE(pcala64_lo20_4084);
CASE(pcala64_lo20_4088); CASE(pcala64_lo20_4092);
CASE(pcala64_hi12_4076); CASE(pcala64_hi12_4084);
CASE(pcala64_hi12_4088); CASE(pcala64_hi12_4092);
CASE(pcala64_sym_4076);  CASE(pcala64_sym_4084);
CASE(pcala64_sym_4088);  CASE(pcala64_sym_4092);

struct pcala64_case {
	const char *name;
	unsigned long (*fn)(void);
	unsigned long expect;
	bool fails_unfixed;	/* expected to fail without the loader fix */
};

#define SELF(name, addend, bad)						\
	{ #name, name, (unsigned long)name##_page + (addend), bad }
#define SYM(name)							\
	{ #name, name, (unsigned long)&jiffies, false }

static int __init pcala64_test_init(void)
{
	const struct pcala64_case cases[] = {
		SELF(pcala64_lo20_4076, A_LO20, false),
		SELF(pcala64_lo20_4084, A_LO20, false),
		SELF(pcala64_lo20_4088, A_LO20, true),
		SELF(pcala64_lo20_4092, A_LO20, true),
		SELF(pcala64_hi12_4076, A_HI12, false),
		SELF(pcala64_hi12_4084, A_HI12, true),
		SELF(pcala64_hi12_4088, A_HI12, true),
		SELF(pcala64_hi12_4092, A_HI12, true),
		SYM(pcala64_sym_4076),
		SYM(pcala64_sym_4084),
		SYM(pcala64_sym_4088),
		SYM(pcala64_sym_4092),
	};
	int i, failed = 0;

	for (i = 0; i < ARRAY_SIZE(cases); i++) {
		const struct pcala64_case *c = &cases[i];
		unsigned long got = c->fn();
		bool ok = got == c->expect;

		pr_info("%-18s at page+%4lu: got %016lx expect %016lx  %s%s\n",
			c->name, (unsigned long)c->fn & 0xfff, got, c->expect,
			ok ? "PASS" : "FAIL",
			!ok && c->fails_unfixed ? " (loader not fixed?)" : "");
		if (!ok)
			failed++;
	}

	pr_info("%d/%zu passed\n", (int)ARRAY_SIZE(cases) - failed,
		ARRAY_SIZE(cases));

	return failed ? -EINVAL : 0;
}

static void __exit pcala64_test_exit(void)
{
}

module_init(pcala64_test_init);
module_exit(pcala64_test_exit);
MODULE_DESCRIPTION("LoongArch PCALA64 module relocation test");
MODULE_LICENSE("GPL");

 arch/loongarch/kernel/module.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/arch/loongarch/kernel/module.c b/arch/loongarch/kernel/module.c
index 7d4d571ee55e..e2fad6611e0a 100644
--- a/arch/loongarch/kernel/module.c
+++ b/arch/loongarch/kernel/module.c
@@ -356,12 +356,35 @@ static int apply_r_larch_pcala(struct module *mod, u32 *location, Elf_Addr v,
 			long *rela_stack, size_t *rela_stack_top, unsigned int type)
 {
 	union loongarch_instruction *insn = (union loongarch_instruction *)location;
+	Elf_Addr pc = (Elf_Addr)location;
+	s32 offset_hi20;
+#ifdef CONFIG_64BIT
+	Elf_Addr anchor;
+	ptrdiff_t offset_rem;
+
+	/*
+	 * In the 64-bit sequence
+	 *
+	 *	pcalau12i  rd, %pc_hi20(sym)
+	 *	addi.d     rt, $zero, %pc_lo12(sym)
+	 *	lu32i.d    rt, %pc64_lo20(sym)
+	 *	lu52i.d    rt, rt, %pc64_hi12(sym)
+	 *
+	 * the upper bits are relative to the page of the pcalau12i, not of
+	 * lu32i.d or lu52i.d (psABI v2.30).  The sequence may cross a page
+	 * boundary, so compute them from the pcalau12i.
+	 */
+	if (type == R_LARCH_PCALA64_LO20)
+		pc -= 8;
+	else if (type == R_LARCH_PCALA64_HI12)
+		pc -= 12;
+#endif
+
 	/* Use s32 for a sign-extension deliberately. */
-	s32 offset_hi20 = (void *)((v + 0x800) & ~0xfff) -
-			  (void *)((Elf_Addr)location & ~0xfff);
+	offset_hi20 = (void *)((v + 0x800) & ~0xfff) - (void *)(pc & ~0xfff);
 #ifdef CONFIG_64BIT
-	Elf_Addr anchor = (((Elf_Addr)location) & ~0xfff) + offset_hi20;
-	ptrdiff_t offset_rem = (void *)v - (void *)anchor;
+	anchor = (pc & ~0xfff) + offset_hi20;
+	offset_rem = (void *)v - (void *)anchor;
 #endif
 
 	switch (type) {

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.53.0

