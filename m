Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612654;
	b=PfrSRv+PD39nOz2ahNbICEtt/XCde5JHOQfKK0ZFFaFbO8czEeRYBbGngKxEGgsxnObr
	 3cyQd0lC5AAoyPJ4/RKKRw+ZY+qfERQoKVEjfqdpGlGvukRHR7Ls4DmP1gAxilWo/n/JV
	 AzS3Ue8HE8Q/kamjWklAn9FKhEPMwQddNhD1Tdw2l3ItZYXY8rTjNkTJvLS2Gd50C6xor
	 HDBt47IQ5hzCIQDETTan6mrijdVrf4mFDR4QcM6gPbrQ2scyUQN9+3TMuqn+5LBBouqUC
	 s86hGV12z0Che0G2UxM5coYgvKC67ZFJJ79FSSRqOlAfkTxdBOf/MaxUlk/BUO+fF9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612654;
	h=DMARC-Filter:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=VxneSW9qAwB7TFGWb0gPGMePuFjzI+NzO5KI0zenwDY=;
	b=cqBY+ICeQxqr3VihzlFAB4D4hwy0a8fOv6H2SAu60nkzYmLc3f1ktDzkknt4+mUjKU0T
	 SKiefVoCgotntaY8c+Pf728qGU0eDVKX+qUKcLQEc5gEq5rSP+ATOpBg1U6AFe6lRgW/v
	 yU8Dv34xaTdAoEV87QLe8ZXkrZ9UTrEf+l8Ax8AROJ3YVMKuNHjx3oj2IgqroRcemHZ3K
	 jU8rdDXBAITs+r6UL2B9HqJL8qYWEZaJ2SVafvvdmzhbV9oP3g6rRV6HX3eaSNxhfV94M
	 vt4dOlvI3/WsgJh+Y19LsEcolMFZ5rt/Zy6ZoUQPs9d1BfCsmItubGFjrmVVIHzNVYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6E59606A6BD
	for <loongarch@lists.linux.dev>; Wed, 30 Dec 2026 06:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E59606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxTNCipjRrJHYtAA--.15714S3;
	Wed, 30 Dec 2026 14:37:22 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxILOdpjRrf6sAAA--.3778S8;
	Wed, 30 Dec 2026 14:37:21 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 6/7] LoongArch: BPF: Add support for stack arguments
Date: Wed, 30 Dec 2026 14:37:14 +0800
Message-ID: <20261230063715.13495-7-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAxILOdpjRrf6sAAA--.3778S8
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW3Gw1ftr4fAw47XrW3Cw48GrX_yoWxAFy5pr
	n8ZF4rKFWjqw4IgFy8JrZrZr1akFs3JF4UWFW2yay8JrWaqryrW3W5KF13Kas8A3s5Xw4x
	urnYvrZF93y7JacCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE
	14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07josjUUUUUU=

Implement bpf_jit_supports_stack_args() for LoongArch to allow BPF
subprograms and kfuncs to pass and receive more than 5 arguments.

In the LoongArch ABI, the first 8 arguments are passed in a0 to a7,
while arguments 9 and above reside on the stack. To align bpf stack
arguments with this calling convention and unify bpf2bpf calls with
kfuncs, map the first 3 BPF stack arguments (6th to 8th) directly to
registers a5-a7. For the remaining arguments (9th and above), store
them relative to $sp in the caller and load them relative to $fp in
the callee.

In addition, adjust the prologue stack allocation when stack_arg_cnt
exceeds 3, and extend kfunc argument sign extension handling to cover
stack-passed parameters as well.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/net/bpf_jit.c | 96 +++++++++++++++++++++++++++++++++++-
 arch/loongarch/net/bpf_jit.h |  1 +
 2 files changed, 95 insertions(+), 2 deletions(-)

diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
index 429ea474557f..939b9f0696e7 100644
--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -12,6 +12,7 @@
 #define DBAR_LLSC_MB	0x700
 
 #define LOONGARCH_MAX_REG_ARGS 8
+#define LOONGARCH_EXTRA_STK_ARGS (LOONGARCH_MAX_REG_ARGS - MAX_BPF_FUNC_REG_ARGS)
 
 #define LOONGARCH_SAVE_RA_NINSNS   1
 #define LOONGARCH_LONG_JUMP_NINSNS 5
@@ -234,6 +235,11 @@ static void build_prologue(struct jit_ctx *ctx)
 		ctx->stack_size += bpf_stack_adjust;
 	}
 
+	if (ctx->stack_arg_sz) {
+		emit_insn(ctx, addid, LOONGARCH_GPR_SP, LOONGARCH_GPR_SP, -ctx->stack_arg_sz);
+		ctx->stack_size += ctx->stack_arg_sz;
+	}
+
 	if (ctx->arena_vm_start)
 		move_imm(ctx, REG_ARENA, ctx->arena_vm_start);
 }
@@ -846,6 +852,52 @@ static void emit_mul64(struct jit_ctx *ctx, u8 dst, u8 src, s16 off)
 	}
 }
 
+static void emit_stack_arg_ldx(struct jit_ctx *ctx, u8 dst, s16 off)
+{
+	int idx = off / 8 - 1;
+	int stk_off = (idx - LOONGARCH_EXTRA_STK_ARGS) * 8;
+
+	if (idx < LOONGARCH_EXTRA_STK_ARGS) {
+		u8 src = LOONGARCH_GPR_A5 + idx;
+
+		if (dst != src)
+			move_reg(ctx, dst, src);
+		return;
+	}
+
+	emit_insn(ctx, ldd, dst, LOONGARCH_GPR_FP, stk_off);
+}
+
+static void emit_stack_arg_st(struct jit_ctx *ctx, s16 off, s32 imm)
+{
+	int idx = -off / 8 - 1;
+	int stk_off = (idx - LOONGARCH_EXTRA_STK_ARGS) * 8;
+
+	if (idx < LOONGARCH_EXTRA_STK_ARGS) {
+		move_imm(ctx, LOONGARCH_GPR_A5 + idx, imm);
+		return;
+	}
+
+	move_imm(ctx, LOONGARCH_GPR_T1, imm);
+	emit_insn(ctx, std, LOONGARCH_GPR_T1, LOONGARCH_GPR_SP, stk_off);
+}
+
+static void emit_stack_arg_stx(struct jit_ctx *ctx, s16 off, u8 src)
+{
+	int idx = -off / 8 - 1;
+	int stk_off = (idx - LOONGARCH_EXTRA_STK_ARGS) * 8;
+
+	if (idx < LOONGARCH_EXTRA_STK_ARGS) {
+		u8 dst = LOONGARCH_GPR_A5 + idx;
+
+		if (dst != src)
+			move_reg(ctx, dst, src);
+		return;
+	}
+
+	emit_insn(ctx, std, src, LOONGARCH_GPR_SP, stk_off);
+}
+
 static void emit_extension(struct jit_ctx *ctx, int rd, int rj, u8 size, bool sign);
 
 static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool extra_pass)
@@ -1403,10 +1455,23 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 				return -EINVAL;
 
 			for (i = 0; i < m->nr_args; i++) {
-				u8 reg = regmap[BPF_REG_1 + i];
 				bool sign = m->arg_flags[i] & BTF_FMODEL_SIGNED_ARG;
+				u8 arg_sz = m->arg_size[i];
+
+				if (arg_sz == 8 || (!sign && (arg_sz == 1 || arg_sz == 2)))
+					continue;
 
-				emit_extension(ctx, reg, reg, m->arg_size[i], sign);
+				if (i < LOONGARCH_MAX_REG_ARGS) {
+					u8 reg = LOONGARCH_GPR_A0 + i;
+
+					emit_extension(ctx, reg, reg, arg_sz, sign);
+				} else {
+					int stk_off = (i - LOONGARCH_MAX_REG_ARGS) * 8;
+
+					emit_insn(ctx, ldd, t1, LOONGARCH_GPR_SP, stk_off);
+					emit_extension(ctx, t1, t1, arg_sz, sign);
+					emit_insn(ctx, std, t1, LOONGARCH_GPR_SP, stk_off);
+				}
 			}
 		}
 
@@ -1463,6 +1528,11 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 	case BPF_LDX | BPF_MEM | BPF_H:
 	case BPF_LDX | BPF_MEM | BPF_W:
 	case BPF_LDX | BPF_MEM | BPF_DW:
+		if (is_stack_arg_ldx(insn)) {
+			emit_stack_arg_ldx(ctx, dst, off);
+			break;
+		}
+		fallthrough;
 	case BPF_LDX | BPF_PROBE_MEM | BPF_DW:
 	case BPF_LDX | BPF_PROBE_MEM | BPF_W:
 	case BPF_LDX | BPF_PROBE_MEM | BPF_H:
@@ -1563,6 +1633,11 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 	case BPF_ST | BPF_MEM | BPF_H:
 	case BPF_ST | BPF_MEM | BPF_W:
 	case BPF_ST | BPF_MEM | BPF_DW:
+		if (is_stack_arg_st(insn)) {
+			emit_stack_arg_st(ctx, off, imm);
+			break;
+		}
+		fallthrough;
 	/* ST | PROBE_MEM32: *(size *)(dst + REG_ARENA + off) = imm */
 	case BPF_ST | BPF_PROBE_MEM32 | BPF_B:
 	case BPF_ST | BPF_PROBE_MEM32 | BPF_H:
@@ -1626,6 +1701,11 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 	case BPF_STX | BPF_MEM | BPF_H:
 	case BPF_STX | BPF_MEM | BPF_W:
 	case BPF_STX | BPF_MEM | BPF_DW:
+		if (is_stack_arg_stx(insn)) {
+			emit_stack_arg_stx(ctx, off, src);
+			break;
+		}
+		fallthrough;
 	/* STX | PROBE_MEM32: *(size *)(dst + REG_ARENA + off) = src */
 	case BPF_STX | BPF_PROBE_MEM32 | BPF_B:
 	case BPF_STX | BPF_PROBE_MEM32 | BPF_H:
@@ -2496,6 +2576,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 {
 	bool extra_pass = false;
 	u8 *image_ptr, *ro_image_ptr;
+	u16 stack_arg_cnt;
 	int image_size, prog_size, extable_size;
 	int priv_stack_alloc_sz;
 	struct jit_ctx ctx;
@@ -2545,6 +2626,12 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	}
 
 	memset(&ctx, 0, sizeof(ctx));
+
+	stack_arg_cnt = bpf_out_stack_arg_cnt(env, prog);
+	/* First 3 stack args in regs, rest on stack */
+	if (stack_arg_cnt > LOONGARCH_EXTRA_STK_ARGS)
+		ctx.stack_arg_sz = round_up((stack_arg_cnt - LOONGARCH_EXTRA_STK_ARGS) * 8, 16);
+
 	ctx.prog = prog;
 	if (bpf_prog_uses_arena_insns(prog)) {
 		ctx.arena_vm_start = bpf_arena_get_kern_vm_start(prog->aux->arena);
@@ -2852,3 +2939,8 @@ bool bpf_jit_supports_hmul(void)
 {
 	return true;
 }
+
+bool bpf_jit_supports_stack_args(void)
+{
+	return true;
+}
diff --git a/arch/loongarch/net/bpf_jit.h b/arch/loongarch/net/bpf_jit.h
index e3a817feaa04..7b6e08689f25 100644
--- a/arch/loongarch/net/bpf_jit.h
+++ b/arch/loongarch/net/bpf_jit.h
@@ -20,6 +20,7 @@ struct jit_ctx {
 	union loongarch_instruction *image;
 	union loongarch_instruction *ro_image;
 	u32 stack_size;
+	u32 stack_arg_sz;
 	u64 arena_vm_start;
 	u64 user_vm_start;
 	bool priv_sp_used;
-- 
2.42.0

