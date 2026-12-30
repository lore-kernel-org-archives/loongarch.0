Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612652;
	b=qSseV/OTVb3uSCPW4eorykiTeqyjzs4rlt5OnlJ2pOs7XbRXhpUKa8ieX/iLrQHu85MG
	 PMtcymBQF/wg/evGqgGRFvAilZScA21IRLN51uCvZnQDypJ6TjchH5Tb3xxQ35oLXL92f
	 Z3zj+4sjO2pEKXK3aJdDt72WuGMO86zY9Su7mTJF2d7+oq6CL7F4Lt9te7CgSBDZezoTw
	 XPvYoF37nmc4cYt5XhAhp8mcTl6wr3+wPoTdTHU2oqpt1Vq+N2Ko28sploY50WJRIHTQE
	 DTvl+DEMpkNYcfmdY9ev+SuozDwcXC1zZipgYk39boaMc91SmVpuhx8rJanPwmm/K+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612652;
	h=DMARC-Filter:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=Mlw/P6n7sP3m9r8DREE5yK6pg7ZOkZI88ajisM8Xuhw=;
	b=Co/VLZA0jcen+EaW37BEwS+zMcg2f4b1s6ZxVMaFoAr0Ivg4jUMz22h6ujlDwdX8CdfQ
	 luMEl2NKfafHYPQaYdbi1U/R4erDBj6GLYRqC9025idcj8L7Yp8Yn9yRGk2nB03Y9vqU/
	 Z9A538irRIWVRQF8S02AsQ08HntFj4ruyoJ1yI+hiwf0DCMGRMZL3DcSEYpeWQQCoH45o
	 OHptrGOuQd2LM0QBruWEW2aRkFax5/IpXCY8vdyZcuETNPMTbRgcKgAjL24MnHn3Vxtw9
	 N7IAB/VMMvHyy35h4LDut5WXfDI9SdehbAtdvg8OQcoIb1z5y3ASypndT/VCkAXHsHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44D6E606A688
	for <loongarch@lists.linux.dev>; Wed, 30 Dec 2026 06:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D6E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8AxHNKhpjRrIXYtAA--.16440S3;
	Wed, 30 Dec 2026 14:37:21 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxILOdpjRrf6sAAA--.3778S7;
	Wed, 30 Dec 2026 14:37:20 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 5/7] LoongArch: BPF: Remap BPF_REG_0 and REG_TCC
Date: Wed, 30 Dec 2026 14:37:13 +0800
Message-ID: <20261230063715.13495-6-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261230063715.13495-1-yangtiezhu@loongson.cn>
References: <20261230063715.13495-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAxILOdpjRrf6sAAA--.3778S7
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxGry3Wr1fArW3Xr18Cr43CFX_yoWrtry7p3
	4xZ3s7Kw18Gay7W3WUta1UuFyrXFs5XrW3ur1fGrWrZFnrXr97Xw48Kr13GFW5ta9YvwnY
	vayIvwn09ay8X3gCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE
	14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07j8CztUUUUU=

To prepare for supporting BPF stack arguments and unifying the calling
convention between bpf2bpf calls and kfunc calls, remap BPF_REG_0 from
a5 to t6 and REG_TCC from a6 to t5.

In the LoongArch ABI, the registers a0-a7 are designated for passing
function arguments, so freeing a5 and a6 allows bpf2bpf calls to pass
extra arguments (6th to 8th) via a5-a7 consistently with kfuncs.

Update the registers in arch_bpf_timed_may_goto() and the relevant JIT
selftest assertions accordingly.

Tested with BPF selftests (no regressions):

  $ sudo ./test_progs -t verifier_jit_inline
  Summary: 1/2 PASSED, 0 SKIPPED, 0/0 FAILED
  $ sudo ./test_progs -t verifier_ldsx
  Summary: 1/24 PASSED, 0 SKIPPED, 0/0 FAILED
  $ sudo ./test_progs -t verifier_tailcall
  Summary: 2/8 PASSED, 3 SKIPPED, 0/0 FAILED
  $ sudo ./test_progs -t verifier_may_goto
  Summary: 2/8 PASSED, 1 SKIPPED, 0/0 FAILED

This is similar to commit f80a09c486e7 ("riscv, bpf: Remap BPF_REG_0
and RV_REG_TCC").

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/net/bpf_jit.c                            | 4 ++--
 arch/loongarch/net/bpf_timed_may_goto.S                 | 6 +++---
 tools/testing/selftests/bpf/progs/verifier_jit_inline.c | 4 ++--
 tools/testing/selftests/bpf/progs/verifier_ldsx.c       | 6 +++---
 4 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
index c482b3a7295b..429ea474557f 100644
--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -26,7 +26,7 @@
 #define LOONGARCH_FENTRY_NBYTES (LOONGARCH_FENTRY_NINSNS * 4)
 #define LOONGARCH_BPF_FENTRY_NBYTES (LOONGARCH_LONG_JUMP_NINSNS * 4)
 
-#define REG_TCC		LOONGARCH_GPR_A6
+#define REG_TCC		LOONGARCH_GPR_T5
 #define REG_ARENA	LOONGARCH_GPR_S6 /* For storing arena_vm_start */
 /* tcc_ptr sits below $ra, $fp, $s0-$s5 and tcc, see the stack layout below */
 #define BPF_TAIL_CALL_CNT_PTR_FP_OFF	(-80)
@@ -37,7 +37,7 @@
 
 static const int regmap[] = {
 	/* return value from in-kernel function, and exit value for eBPF program */
-	[BPF_REG_0] = LOONGARCH_GPR_A5,
+	[BPF_REG_0] = LOONGARCH_GPR_T6,
 	/* arguments from eBPF program to in-kernel function */
 	[BPF_REG_1] = LOONGARCH_GPR_A0,
 	[BPF_REG_2] = LOONGARCH_GPR_A1,
diff --git a/arch/loongarch/net/bpf_timed_may_goto.S b/arch/loongarch/net/bpf_timed_may_goto.S
index 91bec021f141..9204b8916248 100644
--- a/arch/loongarch/net/bpf_timed_may_goto.S
+++ b/arch/loongarch/net/bpf_timed_may_goto.S
@@ -13,8 +13,8 @@ SYM_FUNC_START(arch_bpf_timed_may_goto)
 	addi.d		sp, sp, -64
 	st.d		ra, sp, 56
 
-	/* Save BPF registers R0 - R5 (a5, a0 - a4) */
-	st.d		a5, sp, 8
+	/* Save BPF registers R0 - R5 (t6, a0 - a4) */
+	st.d		t6, sp, 8
 	st.d		a0, sp, 16
 	st.d		a1, sp, 24
 	st.d		a2, sp, 32
@@ -28,7 +28,7 @@ SYM_FUNC_START(arch_bpf_timed_may_goto)
 	move		t0, a0
 
 	ld.d		ra, sp, 56
-	ld.d		a5, sp, 8
+	ld.d		t6, sp, 8
 	ld.d		a0, sp, 16
 	ld.d		a1, sp, 24
 	ld.d		a2, sp, 32
diff --git a/tools/testing/selftests/bpf/progs/verifier_jit_inline.c b/tools/testing/selftests/bpf/progs/verifier_jit_inline.c
index eed58e34c255..3d08a11d75cb 100644
--- a/tools/testing/selftests/bpf/progs/verifier_jit_inline.c
+++ b/tools/testing/selftests/bpf/progs/verifier_jit_inline.c
@@ -13,7 +13,7 @@ __jited("	mrs	x8, SP_EL0")
 __arch_riscv64
 __jited("	mv	t6, tp")
 __arch_loongarch
-__jited("	move	$a5, $tp")
+__jited("	move	$t6, $tp")
 int inline_bpf_get_current_task(void)
 {
 	bpf_get_current_task();
@@ -26,7 +26,7 @@ __success __retval(0)
 __arch_x86_64
 __jited("	movl	%gs:{{.*}}, %eax")
 __arch_loongarch
-__jited("	ld.wu	$a5, $tp, 16")
+__jited("	ld.wu	$t6, $tp, 16")
 int inline_bpf_get_smp_processor_id(void)
 {
 	bpf_get_smp_processor_id();
diff --git a/tools/testing/selftests/bpf/progs/verifier_ldsx.c b/tools/testing/selftests/bpf/progs/verifier_ldsx.c
index ca6f797051cd..14bda71fba91 100644
--- a/tools/testing/selftests/bpf/progs/verifier_ldsx.c
+++ b/tools/testing/selftests/bpf/progs/verifier_ldsx.c
@@ -300,11 +300,11 @@ __jited("lh	s4, 0x18(t2)")
 __jited("add	t2, a0, s7")
 __jited("lb	s4, 0x20(t2)")
 __arch_loongarch
-__jited("add.d	$t2, $a5, $s6")
+__jited("add.d	$t2, $t6, $s6")
 __jited("ld.w	$s2, $t2, 16")
-__jited("add.d	$t2, $a5, $s6")
+__jited("add.d	$t2, $t6, $s6")
 __jited("ld.h	$s2, $t2, 24")
-__jited("add.d	$t2, $a5, $s6")
+__jited("add.d	$t2, $t6, $s6")
 __jited("ld.b	$s2, $t2, 32")
 __jited("add.d	$t2, $a0, $s6")
 __jited("ld.w	$s3, $t2, 16")
-- 
2.42.0

