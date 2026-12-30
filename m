Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612652;
	b=eavX++BKlK2O8NFM/GsVXKvO6mDYU26jJSzKpYkVEtbleqOwgmb6ET9KataDBQI7YJ8P
	 UhgtdtSKWP8LfaclkC7QRmcu4mAPU5wFh5DxU45h+bsavUne4R9vW2r09CmcCqqw175cx
	 J1+t1AJ5Hjy3Ak0+jrs1OaEgOacBjEux3VhWIgq9szB4RWH4Y04GlN0G+XxJVuqWdXeMC
	 dBUeSZJKjmuA+SbvW/4xB22NGi5gT0gvY5cHg7oUhbE+yku94mMEBdvBf8U/ZjYjluYGb
	 IQ4S6lE1pHy5ZtQF78+B1s/OrNG2eNrZ073OHeTAJhx8ueNsqZdFUuuX/aURd3pWAhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612652;
	h=DMARC-Filter:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=hoGZvMPihxdd5G9WNC/tDAXRokB2rzfPOFvj1k7dXTc=;
	b=mWFzY7LDRnmkBw6E8BpWSGV48gIJfL1RJM6zLalP/Ae+RUW6bg3y87GmbX9lVu9QI5ek
	 jLVBKxEXPXQtYzF8hzRF91hlfNdXK+ei+HXPW3h0Oe0NfLdKsikrvgL9+xN5jHaS9TGm5
	 sRPA5c5JfGhpmgHyw0RmAg3qJqkb4PkKneOoBnOvhymSjEKszhCisbA8swOAdkTbNqrOa
	 a+hh3APzDXj96G3z67UW4wKtPvg7X9dwNORUerI1MdyJ+5I6SauErGoMTRN/vkMnZ9SHu
	 /+j/YlA2yLa67hsttRikOwz397t2cuznFunS9st0FpjXZOfJlT2bsfPmlo1GpfVKCtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43683606A686
	for <loongarch@lists.linux.dev>; Wed, 30 Dec 2026 06:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43683606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8CxyLWipjRrJXYtAA--.15684S3;
	Wed, 30 Dec 2026 14:37:22 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxILOdpjRrf6sAAA--.3778S9;
	Wed, 30 Dec 2026 14:37:22 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 7/7] selftests/bpf: Enable stack argument tests for LoongArch
Date: Wed, 30 Dec 2026 14:37:15 +0800
Message-ID: <20261230063715.13495-8-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAxILOdpjRrf6sAAA--.3778S9
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj9fXoW3tr4UCw47ZFy3KF1kJF17XFc_yoW8JF4kJo
	ZxKF9Ivw15Ca18Zr47CF1fJFyfWr48KFyfXa1xKFyFkFZrtr1rCryjkw4fZF1Fq395Wa9Y
	gFyDC34qvFykGF1kl-sFpf9Il3svdjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8wcxFpf
	9Il3svdxBIdaVrn0xqx4xG64xvF2IEw4CE5I8CrVC2j2Jv73VFW2AGmfu7bjvjm3AaLaJ3
	UjIYCTnIWjp_UUUY17kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI
	8IcIk0rVWrJVCq3wAFIxvE14AKwVWUXVWUAwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xG
	Y2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14
	v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUcCD7UUUUU

Now that the LoongArch BPF JIT supports stack arguments
via bpf_jit_supports_stack_args(), enable the relevant
BPF selftests guarded by __BPF_FEATURE_STACK_ARGUMENT
for LoongArch.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 tools/testing/selftests/bpf/progs/aggregate_arg_kfunc.c     | 2 +-
 .../testing/selftests/bpf/progs/btf__stack_arg_precision.c  | 3 ++-
 .../selftests/bpf/progs/btf__verifier_stack_arg_order.c     | 3 ++-
 .../bpf/progs/plain_c_tracing_stack_arg_tailcall_tgt.c      | 2 +-
 tools/testing/selftests/bpf/progs/plain_c_xdp_lb_bench.c    | 3 ++-
 tools/testing/selftests/bpf/progs/stack_arg.c               | 3 ++-
 tools/testing/selftests/bpf/progs/stack_arg_kfunc.c         | 3 ++-
 tools/testing/selftests/bpf/progs/stack_arg_precision.c     | 3 ++-
 .../testing/selftests/bpf/progs/tracing_struct_int128_tgt.c | 6 ++++--
 tools/testing/selftests/bpf/progs/verifier_aggregate_arg.c  | 2 +-
 .../selftests/bpf/progs/verifier_kfunc_uninit_multi.c       | 2 +-
 tools/testing/selftests/bpf/progs/verifier_passes.c         | 2 +-
 tools/testing/selftests/bpf/progs/verifier_stack_arg.c      | 3 ++-
 .../testing/selftests/bpf/progs/verifier_stack_arg_order.c  | 3 ++-
 tools/testing/selftests/bpf/progs/verifier_tailcall.c       | 3 ++-
 15 files changed, 27 insertions(+), 16 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/aggregate_arg_kfunc.c b/tools/testing/selftests/bpf/progs/aggregate_arg_kfunc.c
index c87e886423f4..15fd767b2589 100644
--- a/tools/testing/selftests/bpf/progs/aggregate_arg_kfunc.c
+++ b/tools/testing/selftests/bpf/progs/aggregate_arg_kfunc.c
@@ -76,7 +76,7 @@ int aggregate_arg_kfunc_int128_odd(struct __sk_buff *skb)
 #if defined(__clang__) && defined(__BPF_FEATURE_STACK_ARGUMENT)
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __load_if_JITed()
 __success __retval(0)
 int aggregate_arg_kfunc_last_regs(struct __sk_buff *skb)
diff --git a/tools/testing/selftests/bpf/progs/btf__stack_arg_precision.c b/tools/testing/selftests/bpf/progs/btf__stack_arg_precision.c
index ab12397a9b52..42217c37019d 100644
--- a/tools/testing/selftests/bpf/progs/btf__stack_arg_precision.c
+++ b/tools/testing/selftests/bpf/progs/btf__stack_arg_precision.c
@@ -5,7 +5,8 @@
 #include "../test_kmods/bpf_testmod_kfunc.h"
 
 #if (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
-	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64)) && \
+	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+	defined(__TARGET_ARCH_loongarch)) && \
 	defined(__BPF_FEATURE_STACK_ARGUMENT)
 
 long subprog_call_mem_kfunc(long a, long b, long c, long d, long e, long size)
diff --git a/tools/testing/selftests/bpf/progs/btf__verifier_stack_arg_order.c b/tools/testing/selftests/bpf/progs/btf__verifier_stack_arg_order.c
index f4fb8f81afa7..2948ecbe12ad 100644
--- a/tools/testing/selftests/bpf/progs/btf__verifier_stack_arg_order.c
+++ b/tools/testing/selftests/bpf/progs/btf__verifier_stack_arg_order.c
@@ -4,7 +4,8 @@
 #include <bpf/bpf_helpers.h>
 
 #if (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
-	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64)) && \
+	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+	defined(__TARGET_ARCH_loongarch)) && \
 	defined(__BPF_FEATURE_STACK_ARGUMENT)
 
 int subprog_bad_order_6args(int a, int b, int c, int d, int e, int f)
diff --git a/tools/testing/selftests/bpf/progs/plain_c_tracing_stack_arg_tailcall_tgt.c b/tools/testing/selftests/bpf/progs/plain_c_tracing_stack_arg_tailcall_tgt.c
index eb521c8ec321..0f3f70a33c87 100644
--- a/tools/testing/selftests/bpf/progs/plain_c_tracing_stack_arg_tailcall_tgt.c
+++ b/tools/testing/selftests/bpf/progs/plain_c_tracing_stack_arg_tailcall_tgt.c
@@ -43,7 +43,7 @@ static __noinline int subprog_tail(void *ctx)
 }
 
 SEC("syscall")
-__success __retval(0) __arch_x86_64 __arch_arm64
+__success __retval(0) __arch_x86_64 __arch_arm64 __arch_loongarch
 int run(void *ctx)
 {
 #if defined(__clang__) && defined(__BPF_FEATURE_STACK_ARGUMENT)
diff --git a/tools/testing/selftests/bpf/progs/plain_c_xdp_lb_bench.c b/tools/testing/selftests/bpf/progs/plain_c_xdp_lb_bench.c
index 1499e53f117f..b7b17f1bc8a2 100644
--- a/tools/testing/selftests/bpf/progs/plain_c_xdp_lb_bench.c
+++ b/tools/testing/selftests/bpf/progs/plain_c_xdp_lb_bench.c
@@ -18,7 +18,8 @@
 #include "bpf_misc.h"
 
 #if (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
-	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64)) && \
+	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+	defined(__TARGET_ARCH_loongarch)) && \
 	defined(__BPF_FEATURE_STACK_ARGUMENT)
 
 #ifndef BENCH_NR_SAMPLES
diff --git a/tools/testing/selftests/bpf/progs/stack_arg.c b/tools/testing/selftests/bpf/progs/stack_arg.c
index 3e9ed37c57bb..44a5003e2de7 100644
--- a/tools/testing/selftests/bpf/progs/stack_arg.c
+++ b/tools/testing/selftests/bpf/progs/stack_arg.c
@@ -22,7 +22,8 @@ struct {
 int timer_result;
 
 #if (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
-	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64)) && \
+	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+	defined(__TARGET_ARCH_loongarch)) && \
 	defined(__BPF_FEATURE_STACK_ARGUMENT)
 
 const volatile bool has_stack_arg = true;
diff --git a/tools/testing/selftests/bpf/progs/stack_arg_kfunc.c b/tools/testing/selftests/bpf/progs/stack_arg_kfunc.c
index b6b1a8aa7f44..d0f2b3dd11e6 100644
--- a/tools/testing/selftests/bpf/progs/stack_arg_kfunc.c
+++ b/tools/testing/selftests/bpf/progs/stack_arg_kfunc.c
@@ -7,7 +7,8 @@
 #include "../test_kmods/bpf_testmod_kfunc.h"
 
 #if (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
-	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64)) && \
+	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+	defined(__TARGET_ARCH_loongarch)) && \
 	defined(__BPF_FEATURE_STACK_ARGUMENT)
 
 const volatile bool has_stack_arg = true;
diff --git a/tools/testing/selftests/bpf/progs/stack_arg_precision.c b/tools/testing/selftests/bpf/progs/stack_arg_precision.c
index 6c6f58a67eff..fffdd60f9b33 100644
--- a/tools/testing/selftests/bpf/progs/stack_arg_precision.c
+++ b/tools/testing/selftests/bpf/progs/stack_arg_precision.c
@@ -7,7 +7,8 @@
 #include "bpf_misc.h"
 
 #if (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
-	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64)) && \
+	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+	defined(__TARGET_ARCH_loongarch)) && \
 	defined(__BPF_FEATURE_STACK_ARGUMENT)
 
 /* Force kfunc extern BTF generation for inline asm call below.
diff --git a/tools/testing/selftests/bpf/progs/tracing_struct_int128_tgt.c b/tools/testing/selftests/bpf/progs/tracing_struct_int128_tgt.c
index 6a8079fe809b..4c72db43494a 100644
--- a/tools/testing/selftests/bpf/progs/tracing_struct_int128_tgt.c
+++ b/tools/testing/selftests/bpf/progs/tracing_struct_int128_tgt.c
@@ -29,7 +29,8 @@ const volatile bool has_struct_arg = false;
 #endif
 
 #if defined(__clang__) && \
-	(defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64)) && \
+	(defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
+	defined(__TARGET_ARCH_loongarch)) && \
 	defined(__BPF_FEATURE_STACK_ARGUMENT)
 
 const volatile bool has_stack_arg = true;
@@ -100,7 +101,8 @@ int run(void *ctx)
 	struct int128_arg v = { .v = ((__int128)(base + 9) << 64) | (base + 8) };
 
 	ret_odd = callee_odd(base + 1, v, base + 2);
-#if (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64)) && \
+#if (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
+	defined(__TARGET_ARCH_loongarch)) && \
 	defined(__BPF_FEATURE_STACK_ARGUMENT)
 	ret_stack = callee_stack(base + 1, base + 2, base + 3, base + 4,
 				 base + 5, base + 6, base + 7, v, base + 10);
diff --git a/tools/testing/selftests/bpf/progs/verifier_aggregate_arg.c b/tools/testing/selftests/bpf/progs/verifier_aggregate_arg.c
index b0ecccede47e..60d3a527188f 100644
--- a/tools/testing/selftests/bpf/progs/verifier_aggregate_arg.c
+++ b/tools/testing/selftests/bpf/progs/verifier_aggregate_arg.c
@@ -165,7 +165,7 @@ static __noinline __u64 take_spilled_pair(int a, int b, int c, int d, struct pai
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __load_if_JITed()
 __success __retval(0)
 int aggregate_arg_spilled_struct_c_test(struct __sk_buff *skb)
diff --git a/tools/testing/selftests/bpf/progs/verifier_kfunc_uninit_multi.c b/tools/testing/selftests/bpf/progs/verifier_kfunc_uninit_multi.c
index ab3bb81a11fd..028b542f0d65 100644
--- a/tools/testing/selftests/bpf/progs/verifier_kfunc_uninit_multi.c
+++ b/tools/testing/selftests/bpf/progs/verifier_kfunc_uninit_multi.c
@@ -87,7 +87,7 @@ __naked void output_after_by_value_argument(void)
 
 #if defined(__BPF_FEATURE_STACK_ARGUMENT)
 SEC("tc")
-__arch_x86_64 __arch_arm64 __arch_riscv64
+__arch_x86_64 __arch_arm64 __arch_riscv64 __arch_loongarch
 __success __retval(15)
 __caps_unpriv(CAP_BPF | CAP_NET_ADMIN)
 __prepare_priv
diff --git a/tools/testing/selftests/bpf/progs/verifier_passes.c b/tools/testing/selftests/bpf/progs/verifier_passes.c
index bd3c40e8657c..0607b1aa6689 100644
--- a/tools/testing/selftests/bpf/progs/verifier_passes.c
+++ b/tools/testing/selftests/bpf/progs/verifier_passes.c
@@ -3699,7 +3699,7 @@ __description("log: one report for a stack argument that is not there")
 __failure __msg("callee expects 6 args")
 __msg("Verification failed") __not_msg("Verification failed")
 __load_if_JITed()
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __naked void log_of_missing_stack_arg(void)
 {
 	asm volatile ("r1 = 1; r2 = 2; r3 = 3; r4 = 4; r5 = 5; call loads_6th; exit;"
diff --git a/tools/testing/selftests/bpf/progs/verifier_stack_arg.c b/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
index 66b608da53b1..faa1c5e1b4ca 100644
--- a/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
+++ b/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
@@ -53,7 +53,8 @@ __naked void less_than_prototype(void)
 #endif
 
 #if (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
-	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64)) && \
+	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+	defined(__TARGET_ARCH_loongarch)) && \
 	defined(__BPF_FEATURE_STACK_ARGUMENT)
 
 __noinline __used
diff --git a/tools/testing/selftests/bpf/progs/verifier_stack_arg_order.c b/tools/testing/selftests/bpf/progs/verifier_stack_arg_order.c
index cd5a77dd467b..b1ca17faa57d 100644
--- a/tools/testing/selftests/bpf/progs/verifier_stack_arg_order.c
+++ b/tools/testing/selftests/bpf/progs/verifier_stack_arg_order.c
@@ -17,7 +17,8 @@ struct {
 } timer_map SEC(".maps");
 
 #if (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
-	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64)) && \
+	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+	defined(__TARGET_ARCH_loongarch)) && \
 	defined(__BPF_FEATURE_STACK_ARGUMENT)
 
 __noinline __used __naked
diff --git a/tools/testing/selftests/bpf/progs/verifier_tailcall.c b/tools/testing/selftests/bpf/progs/verifier_tailcall.c
index a272795781e4..456d9072b9ff 100644
--- a/tools/testing/selftests/bpf/progs/verifier_tailcall.c
+++ b/tools/testing/selftests/bpf/progs/verifier_tailcall.c
@@ -149,7 +149,8 @@ __naked void tail_call_in_async_callback(void)
 }
 
 #if (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
-	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64)) && \
+	(defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+	defined(__TARGET_ARCH_loongarch)) && \
 	defined(__BPF_FEATURE_STACK_ARGUMENT)
 
 __used __noinline
-- 
2.42.0

