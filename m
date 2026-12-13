Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151732;
	b=y0Dqy/PP57nXOZyercpyphiPg/laMDIpFhbqIQhVl2PdVwhsDUklTd7DD4z6FO5/FkOW
	 54Ajz4mDY2XErwZgrH0RV40rWrITncIqWruRcK7oNcBSDwicJOXrcyAEqeJhkVkswuNC/
	 Rup8FfaGOewX2vUjbmqpYK8etadWINlNZPt862V17gT9QfRg7sUvIuAGUQaFm++u3F/ay
	 11QeGr4Slfoh7pHWtC79lG2UTgXhy8TudvhMSScb03tjhoGG2xQRnDkyr18Hq0rNXE9+T
	 Ek1zFpEIfZytAx330AAVDaQiTFx6zRmCLHK/PhG3/FsDFDV6qG7TRhxoZSpTkX+S+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151732;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=x49WWk3vNwCkKPorLN/Bnp2u5oxAAjJkThtcKkmfLHI=;
	b=FsaouVOilY7iR48injFhatHopkoa4zY9f5WTyf3P1EXqwgBslOtIe/NcJD15Lfo7OzY2
	 yBtsXDWuyKS6ZwDvRowqzS34SqTRtCFXSLk+HxLfagc72+JlyrSFUiEe10yv3dgsD6IEL
	 5J4LOIQwqNQnMgM/GskAdOzaDRQcepkOCYaZd+hb5N3rqN21J8aQ0axA8Cl5WfMOsy2PM
	 1DOSaAjE5SDZjXSoRJU/sR2ofr9OSbMsQPrIy+hv9WP/JPPiuGjUhflxfs5ppfis7Hf4Q
	 BJ1RNbLPv+OF94kO/FBMFU0oa90Jyb4ZUqQo3GUoyOLt9MQED7soZhFCTGyIj+jLKFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mJwPpFAA;
	arc=none smtp.remote-ip=91.218.175.119
Received: from mta0.migadu.com (out-119.mta0.migadu.com [91.218.175.119])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B51606A32D
	for <loongarch@lists.linux.dev>; Sun, 13 Dec 2026 08:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B51606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mJwPpFAA
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=MNqlkzh3Zg46Aro6euMG0qXahMTtsbvj4HRmCaCRweY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797151728; v=1; x=1797756528;
 b=mJwPpFAAgwFvcfbti1Y41g1ANIfsuw87vopGa0aYFQVCPsO8uPyCbSnYYI02nmWVutiJwK5a
 pI1SuHowCyXFSvrNkXJzNhnnCzJg2pe4v+/ZxxPnmyAFSqgBUzyubQxY6NTifFnMy1r/G4knlzg
 kZ746njMrrJAZv0jRGwMCdEs=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a79af331fe6a0ca8;
	Sun, 13 Dec 2026 08:48:48 +0000
X-Mizu-Trace-ID: a79af331fe6a0ca8
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] LoongArch: BPF: Fit the return value of a prog to the return type
Date: Sun, 13 Dec 2026 00:48:28 -0800
Message-ID: <20261213084828.176663-1-dongtai.guo@linux.dev>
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

Enabling the BPF selftest modify_return_width on LoongArch exposes
failures in the bool return cases:

    $ sudo ./test_progs -t modify_return
    #282     modify_return:OK
    ...
    serial_test_modify_return_width:FAIL:bool_ret unexpected bool_ret: actual 256 != expected 0
    ...
    serial_test_modify_return_width:FAIL:bool_ret unexpected bool_ret: actual 2 != expected 1
    ...
    serial_test_modify_return_width:FAIL:bool_ret unexpected bool_ret: actual -22 != expected 1
    ...
    #283     modify_return_width:FAIL
    ...
    Summary: 1/0 PASSED, 0 SKIPPED, 1/0 FAILED

The BPF prog epilogue sign-extends the low 32 bits of BPF R0 (a5)
into a0. The trampoline saves both registers without adjusting
their values to the actual return type. This is correct for an int
return type, but not for bool, char or short.

The LoongArch ELF psABI requires char and short return values to be
sign- or zero-extended from bit 7 or bit 15, respectively, according
to their signedness, and bool return values to be either 0 or 1.

An fmod_ret prog returning 0x100 for a function with a bool return
type causes the trampoline to skip the original function even
though the low 8 bits are zero. Similarly, a prog returning 2 or
-EINVAL passes a value other than 0 or 1 to the caller.

The struct_ops path has a similar problem: sign_extend() merely
copies a5 to a0 for unsigned char, unsigned short and bool,
leaving the upper bits unchanged.

Commit 664fde3a58f0 ("bpf, x86, arm64: Fit the return value of a prog
to the return type") addressed the same issue on x86 and arm64.

Fix this on LoongArch by adding emit_narrow_ret() to normalize narrow
return values in both a5 and a0 before saving them in the trampoline.
For bool, truncate the return value to eight bits before converting
it to 0 or 1.

With this patch, both selftests pass on LoongArch:

    $ sudo ./test_progs -t modify_return
    #282     modify_return:OK
    #283     modify_return_width:OK
    Summary: 2/0 PASSED, 0 SKIPPED, 0/0 FAILED

Fixes: f9b6b41f0cf3 ("LoongArch: BPF: Add basic bpf trampoline support")
Fixes: 8b51b11b3d81 ("LoongArch: BPF: Sign-extend struct ops return values properly")
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
Tested on a Loongson-3C6000 under KVM, with 7.4-rc6 and the following
two commits backported from bpf-next:

    664fde3a58f0 ("bpf, x86, arm64: Fit the return value of a prog to the return type")
    7af0b756a8ef ("selftests/bpf: Test the width of the value of an fmod_ret program")

Other trampoline and struct_ops selftests, including fentry_test,
fexit_test, get_func_args_test, trampoline_count, bpf_tcp_ca,
dummy_st_ops and struct_ops_*, also pass.

The modify_return_width selftest is enabled on LoongArch by a
separate patch targeting bpf-next.

 arch/loongarch/net/bpf_jit.c | 50 ++++++++++++++++++++++++++++++++----
 1 file changed, 45 insertions(+), 5 deletions(-)

diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
index 15af1abb5cb6..79c118b5d9a4 100644
--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -1765,7 +1765,44 @@ static void restore_stk_args(struct jit_ctx *ctx, int nr_stk_args, int args_off,
 	}
 }
 
+/*
+ * The epilogue of a prog sign-extends a5 from bit 31 into a0. For a bool,
+ * char or short return type, extend a5 and a0 from bit 7 or bit 15 as the
+ * ABI says, and make a bool 0 or 1
+ */
+static void emit_narrow_ret(struct jit_ctx *ctx, const struct btf_func_model *m)
+{
+	enum loongarch_gpr r0 = regmap[BPF_REG_0];
+
+	switch (m->ret_size) {
+	case 1:
+		if (m->ret_flags & BTF_FMODEL_SIGNED_ARG) {
+			emit_insn(ctx, extwb, r0, r0);
+		} else {
+			emit_insn(ctx, andi, r0, r0, 0xff);
+			if (m->ret_flags & BTF_FMODEL_BOOL_RET) {
+				/* the caller may assume that a bool is 0 or 1 */
+				emit_insn(ctx, sltui, r0, r0, 1);
+				emit_insn(ctx, xori, r0, r0, 1);
+			}
+		}
+		break;
+	case 2:
+		if (m->ret_flags & BTF_FMODEL_SIGNED_ARG)
+			emit_insn(ctx, extwh, r0, r0);
+		else
+			emit_insn(ctx, bstrpickd, r0, r0, 15, 0);
+		break;
+	default:
+		/* keep a0 as the epilogue set it */
+		return;
+	}
+
+	move_reg(ctx, LOONGARCH_GPR_A0, r0);
+}
+
 static int invoke_bpf_prog(struct jit_ctx *ctx, struct bpf_tramp_image *im,
+			   const struct btf_func_model *m,
 			   struct bpf_tramp_node *n, int args_off, int retval_off,
 			   int run_ctx_off, bool save_ret)
 {
@@ -1812,6 +1849,7 @@ static int invoke_bpf_prog(struct jit_ctx *ctx, struct bpf_tramp_image *im,
 		return ret;
 
 	if (save_ret) {
+		emit_narrow_ret(ctx, m);
 		emit_insn(ctx, std, LOONGARCH_GPR_A0, LOONGARCH_GPR_FP, -retval_off);
 		emit_insn(ctx, std, regmap[BPF_REG_0], LOONGARCH_GPR_FP, -(retval_off - 8));
 	}
@@ -1837,6 +1875,7 @@ static int invoke_bpf_prog(struct jit_ctx *ctx, struct bpf_tramp_image *im,
 }
 
 static int invoke_bpf(struct jit_ctx *ctx, struct bpf_tramp_image *im,
+		      const struct btf_func_model *m,
 		      struct bpf_tramp_nodes *tn, int args_off, int retval_off,
 		      int run_ctx_off, int func_meta_off, bool save_ret,
 		      u64 func_meta, int cookie_off)
@@ -1852,7 +1891,7 @@ static int invoke_bpf(struct jit_ctx *ctx, struct bpf_tramp_image *im,
 			emit_store_stack_imm64(ctx, LOONGARCH_GPR_T1, -func_meta_off, meta);
 			cur_cookie--;
 		}
-		err = invoke_bpf_prog(ctx, im, tn->nodes[i], args_off, retval_off,
+		err = invoke_bpf_prog(ctx, im, m, tn->nodes[i], args_off, retval_off,
 				      run_ctx_off, save_ret);
 		if (err)
 			return err;
@@ -2096,8 +2135,9 @@ static int __arch_prepare_bpf_trampoline(struct jit_ctx *ctx, struct bpf_tramp_i
 	}
 
 	if (fentry->nr_nodes) {
-		ret = invoke_bpf(ctx, im, fentry, args_off, retval_off, run_ctx_off, func_meta_off,
-				 flags & BPF_TRAMP_F_RET_FENTRY_RET, func_meta, cookie_off);
+		ret = invoke_bpf(ctx, im, m, fentry, args_off, retval_off, run_ctx_off,
+				 func_meta_off, flags & BPF_TRAMP_F_RET_FENTRY_RET,
+				 func_meta, cookie_off);
 		if (ret)
 			return ret;
 	}
@@ -2108,7 +2148,7 @@ static int __arch_prepare_bpf_trampoline(struct jit_ctx *ctx, struct bpf_tramp_i
 
 		emit_insn(ctx, std, LOONGARCH_GPR_ZERO, LOONGARCH_GPR_FP, -retval_off);
 		for (i = 0; i < fmod_ret->nr_nodes; i++) {
-			ret = invoke_bpf_prog(ctx, im, fmod_ret->nodes[i],
+			ret = invoke_bpf_prog(ctx, im, m, fmod_ret->nodes[i],
 					      args_off, retval_off, run_ctx_off, true);
 			if (ret)
 				goto out;
@@ -2144,7 +2184,7 @@ static int __arch_prepare_bpf_trampoline(struct jit_ctx *ctx, struct bpf_tramp_i
 		emit_store_stack_imm64(ctx, LOONGARCH_GPR_T1, -func_meta_off, func_meta);
 
 	if (fexit->nr_nodes) {
-		ret = invoke_bpf(ctx, im, fexit, args_off, retval_off, run_ctx_off,
+		ret = invoke_bpf(ctx, im, m, fexit, args_off, retval_off, run_ctx_off,
 				 func_meta_off, false, func_meta, cookie_off);
 		if (ret)
 			goto out;

base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
-- 
2.53.0

