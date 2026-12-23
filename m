Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022463;
	b=LctN/dWafxekAG6waIcBzPf3tsUpoo0Yh8YmIg4nZAvn9EIPXePVVQdwte0XR76yr9ov
	 OMw360RMWqfzQkWQ0NvTp6/ff9IVn7D6bm3Zd96rQulyhVQBaiSYkY2KGCaRD7TtuceVg
	 GnAunkGbBaOSJlu6BaqWPX+2eS/hnR/pb9qSb967/M5O0dUDuP8eykyoJBu7ulYY4AwMX
	 tz4OUZotpo+k5wHLKXG50WpXTRY7RP9v1mD5Ou7E/0xICFRfFKVapOliYozIx8W4f7U6g
	 1rtHyzV/oFNck+y7XqRVy+HsdFzxx9cixSJ71AbW/AF0yTPmVMliOta2IbGYUY4cRpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022463;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 Cc:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7a5dLz1dkVA0xFpYJe/xF+L91vz7UT6DZZQCeaJSP6E=;
	b=OxUHCFFxTfpNGtZNtmPk8U8d3cmDePpqNgNhMvMNupT5N4QMFAPkPclfRvi1iH0XP2fz
	 9dHYlBeMAMKcT8vzGuoEk4ovU94UjXUgZhUD5B6G1IxMHahVHaEYpzShmZQuuZo7hNa6E
	 Q7dt6ZYRT9WP4nVv3Gvy6vVwcAI81nr7Lx1c0jCm7h5b8yUc4rZ8Y2X4nyCua+e+7wWlb
	 TByDfEmBgFFT0z930Uqpo7EFA2/2RSLl31vAz4uFVcRLFj3+b0Ky+aJhSo5fkNjp0uSO1
	 jIyVuybKaRE5MyS7GzVfety08eRTRnm87wlK/fyGB9koPdRarvOj/koSNX+bxfdCHNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41AD606A31A
	for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 10:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B41AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 5525a81efebd11f19a56ed5b684f684d-20261223
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:fd8b6137-c855-4378-b512-09b1b53768c0,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:b23a97ea84d0d7bd1f98a0ee4afb0204,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:2,
	IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:
	0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5525a81efebd11f19a56ed5b684f684d-20261223
X-User: lianyangyang@kylinos.cn
Received: from [172.30.80.68] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lianyangyang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 30544666; Wed, 23 Dec 2026 18:40:55 +0800
Message-ID: <4fa98ea0-2e09-4b8b-a339-a33c33acc97b@kylinos.cn>
Date: Wed, 23 Dec 2026 18:40:53 +0800
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH RFC] selftests/bpf: Enable aggregate-return tests on LoongArch
To: Tiezhu Yang <yangtiezhu@loongson.cn>, Huacai Chen
 <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>
References: <20261221092112.602204-1-lianyangyang@kylinos.cn>
Content-Language: en-US
Cc: loongarch@lists.linux.dev
From: Yangyang Lian <lianyangyang@kylinos.cn>
In-Reply-To: <20261221092112.602204-1-lianyangyang@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi all,

This is the selftest part split out from my earlier "LoongArch: BPF:
Advertise JIT support for kfunc ret_reg_pair" patch (v1). The JIT change is
sent separately as [PATCH v2] to both the loongarch and bpf lists. Posting
this as RFC to the loongarch list first, per Tiezhu's suggestion, so
reviewers can easily test it.

This enables all aggregate-return tests on LoongArch:
  - all ten programs in aggregate_ret_kfunc.c (the verifier-only precise
    test plus the nine __failure cases);
  - the two run-time R0:R2 value checks in verifier_aggregate_ret.c
    (aggregate_ret_kfunc_int128_c_test, aggregate_ret_kfunc_struct_c_test);
  - all four tests in aggregate_ret_kfunc_arena.c: the two run-time checks
    (aggregate_ret_kfunc_arena, aggregate_ret_kfunc_arena_mixed) and the two
    __failure cases (aggregate_ret_kfunc_arena_untagged_fail,
    aggregate_ret_kfunc_arena_union_fail).

The run-time checks verify the actual 64-bit halves returned in R0 and R2,
complementing the verifier-only precise test. The arena __failure cases check
that the verifier rejects aggregates containing untagged pointers; like the
other __failure cases enabled here they are gated with __arch_loongarch as
well, so the whole feature is covered, not just its positive path. The
run-time checks need clang >= 23 for the __int128 / struct-return BPF
lowering; the arena checks additionally need bpf_testmod built with clang so
the "arena" btf_type_tag reaches its module BTF, and a CPU with SCQ
(cmpxchg128) support for arena map creation. With clang 24 and an SCQ-capable
LoongArch64 CPU these requirements are met, so the tests are enabled here
rather than deferred to a follow-up, addressing the coverage concern raised
in review.

One thing worth calling out for review:

1. bpf_testmod.c uses __loongarch64, not __loongarch__. __loongarch__ is also
   defined on 32-bit LoongArch, where __int128 is unavailable and the eBPF
   JIT is not supported, so gating on it would break bpf_testmod.ko there.
   This addresses the 32-bit build concern raised by the Sashiko review.

Changes since v1:
  - Split the selftest enablement out of the previously posted combined patch
    as a standalone [PATCH RFC] sent to the loongarch list first, per
    Tiezhu's suggestion.
  - Use __loongarch64 instead of __loongarch__ in bpf_testmod.c, addressing
    the 32-bit build concern raised by the Sashiko review.
  - Expanded coverage from the single precise test to all sixteen
    aggregate-return tests, including the four arena tests now that a test
    machine with SCQ (cmpxchg128) support is available, addressing the
    coverage concern raised in review.

Testing:
  On LoongArch64 with SCQ, clang 24 and a clang-built bpf_testmod.ko:
    # ./test_progs -t aggregate_ret -v
    ...
    #2       aggregate_ret:OK
    ...
    #653     verifier_aggregate_ret:OK
    Summary: 2/33 PASSED, 0 SKIPPED, 0/0 FAILED
  The 33 sub-tests are the 27 under aggregate_ret plus the 6 under
  verifier_aggregate_ret; the 2 is the number of top-level test programs
  (aggregate_ret and verifier_aggregate_ret). All 16 sub-tests enabled by
  this patch ran and passed, and none were skipped or failed.

Note: to build bpf_testmod locally I had to temporarily comment out the
BTF_ID entries for bpf_kfunc_call_test_i128_arg_odd and _odd_many, because
the host pahole (v1.30) mis-encodes odd-slot __int128 parameters and drops
those functions from BTF, causing insmod to fail with -EINVAL. This is a
local toolchain workaround and is NOT part of this patch.

Signed-off-by: Yangyang Lian <lianyangyang@kylinos.cn>

---
 .../selftests/bpf/progs/aggregate_ret_kfunc.c | 20 +++++++++----------
 .../bpf/progs/aggregate_ret_kfunc_arena.c     |  8 ++++----
 .../bpf/progs/verifier_aggregate_ret.c        |  4 ++--
 .../selftests/bpf/test_kmods/bpf_testmod.c    |  6 +++---
 4 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c b/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c
index 0361a7b42c9b..dfdbff9f9fb5 100644
--- a/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c
+++ b/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c
@@ -28,7 +28,7 @@ void __kfunc_btf_root(void)
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __load_if_JITed()
 __success __retval(0)
 __log_level(2)
@@ -59,7 +59,7 @@ __naked int aggregate_ret_kfunc_precise(void)
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __failure __msg("kfunc bpf_kfunc_call_test_ret_fastcall with >8-byte return is not supported with KF_FASTCALL")
 __naked int aggregate_ret_kfunc_fastcall_fail(void)
 {
@@ -75,7 +75,7 @@ __naked int aggregate_ret_kfunc_fastcall_fail(void)
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __failure __msg("is not composed of scalars or arena pointers")
 __msg("member 'p' has type PTR")
 __naked int aggregate_ret_kfunc_ptr_fail(void)
@@ -91,7 +91,7 @@ __naked int aggregate_ret_kfunc_ptr_fail(void)
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __failure __msg("is not composed of scalars or arena pointers")
 __msg("member 'in.p' has type PTR")
 __naked int aggregate_ret_kfunc_nested_ptr_fail(void)
@@ -107,7 +107,7 @@ __naked int aggregate_ret_kfunc_nested_ptr_fail(void)
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __failure __msg("is not composed of scalars or arena pointers")
 __msg("member 'p[]' has type PTR")
 __naked int aggregate_ret_kfunc_ptr_arr_fail(void)
@@ -122,7 +122,7 @@ __naked int aggregate_ret_kfunc_ptr_arr_fail(void)
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __failure __msg("is not composed of scalars or arena pointers")
 __msg("member 'in1[].in2.p' has type PTR")
 __naked int aggregate_ret_kfunc_arr_struct_fail(void)
@@ -137,7 +137,7 @@ __naked int aggregate_ret_kfunc_arr_struct_fail(void)
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __failure __msg("is not composed of scalars or arena pointers")
 __msg("member 'a[].p' has type PTR")
 __naked int aggregate_ret_kfunc_arr2d_fail(void)
@@ -152,7 +152,7 @@ __naked int aggregate_ret_kfunc_arr2d_fail(void)
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __failure __msg("max struct nesting depth exceeded")
 __naked int aggregate_ret_kfunc_too_deep_fail(void)
 {
@@ -167,7 +167,7 @@ __naked int aggregate_ret_kfunc_too_deep_fail(void)
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __failure __msg("R2 !read_ok")
 __naked int aggregate_ret_kfunc_small_no_r2(void)
 {
@@ -187,7 +187,7 @@ __naked int aggregate_ret_kfunc_small_no_r2(void)
  * btf_distill_func_proto() before the KF_FASTCALL and JIT-capability checks.
  */
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __failure __msg("The function bpf_kfunc_call_test_ret_big return type STRUCT is unsupported")
 __naked int aggregate_ret_kfunc_too_big_fail(void)
 {
diff --git a/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc_arena.c b/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc_arena.c
index a0f263694a63..a9cbaf4a6bc6 100644
--- a/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc_arena.c
+++ b/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc_arena.c
@@ -15,7 +15,7 @@ struct {
 } arena SEC(".maps");
 
 SEC("syscall")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __load_if_JITed()
 __success __retval(0)
 int aggregate_ret_kfunc_arena(void *ctx)
@@ -52,7 +52,7 @@ int aggregate_ret_kfunc_arena(void *ctx)
 }
 
 SEC("syscall")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __load_if_JITed()
 __success __retval(0)
 int aggregate_ret_kfunc_arena_mixed(void *ctx)
@@ -80,7 +80,7 @@ int aggregate_ret_kfunc_arena_mixed(void *ctx)
 }
 
 SEC("syscall")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __failure __msg("is not composed of scalars or arena pointers")
 __msg("member 'b' has type PTR")
 int aggregate_ret_kfunc_arena_untagged_fail(void *ctx)
@@ -93,7 +93,7 @@ int aggregate_ret_kfunc_arena_untagged_fail(void *ctx)
 }
 
 SEC("syscall")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __failure __msg("is not composed of scalars or arena pointers")
 __msg("member 'b' has type PTR")
 int aggregate_ret_kfunc_arena_union_fail(void *ctx)
diff --git a/tools/testing/selftests/bpf/progs/verifier_aggregate_ret.c b/tools/testing/selftests/bpf/progs/verifier_aggregate_ret.c
index f5c1166027a1..7c96aa032fe8 100644
--- a/tools/testing/selftests/bpf/progs/verifier_aggregate_ret.c
+++ b/tools/testing/selftests/bpf/progs/verifier_aggregate_ret.c
@@ -126,7 +126,7 @@ int aggregate_ret_union_c_test(struct __sk_buff *skb)
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __load_if_JITed()
 __success __retval(0)
 int aggregate_ret_kfunc_int128_c_test(struct __sk_buff *skb)
@@ -145,7 +145,7 @@ int aggregate_ret_kfunc_int128_c_test(struct __sk_buff *skb)
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __load_if_JITed()
 __success __retval(0)
 int aggregate_ret_kfunc_struct_c_test(struct __sk_buff *skb)
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
index 7c5255ac49a3..1483810bb443 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
@@ -1162,7 +1162,7 @@ __bpf_kfunc int bpf_kfunc_call_test5(u8 a, u16 b, u32 c)
 	return 0;
 }
 
-#if defined(__x86_64__) || defined(__aarch64__)
+#if defined(__x86_64__) || defined(__aarch64__) || defined(__loongarch64)
 __bpf_kfunc __int128 bpf_kfunc_call_test_i128(u64 a, u64 b)
 {
 	return (__int128)(((unsigned __int128)(a + b) << 64) | (a - b));
@@ -1330,7 +1330,7 @@ __bpf_kfunc struct prog_test_ret_ii bpf_kfunc_call_test_ret_ii(int a, int b)
 
 	return r;
 }
-#endif /* __x86_64__ || __aarch64__ */
+#endif /* __x86_64__ || __aarch64__ || __loongarch64 */
 
 /*
  * Takes no argument on purpose: with no arguments there is nothing for the sret
@@ -1921,7 +1921,7 @@ BTF_ID_FLAGS(func, bpf_kfunc_call_test2)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test3)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test4)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test5)
-#if defined(__x86_64__) || defined(__aarch64__)
+#if defined(__x86_64__) || defined(__aarch64__) || defined(__loongarch64)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test_i128)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test_ret_pair)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test_ret_fastcall, KF_FASTCALL)
-- 
2.25.1
