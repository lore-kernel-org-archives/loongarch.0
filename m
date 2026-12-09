Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821579;
	b=SyIfT0pisywqef/JxhE9i3ZZU8MwD98Ai9KDN7vRb4WBdMdQopmYkbb2R6dLk1Dfy5JH
	 MYigtsWT527VnoGp24iU/seB1Oq9arFdOBO/ykyfjey8k2rO8pXrtGwecYQ+4KXfF1d2a
	 10bMJMwINHmOcHjC5H4+PR1M0RGpnPpHsr0C5mTwyZiL2eNQcP6nO99lorGXTELPZ6M1p
	 2Y2Hs3jrsgOzQ89kZE/gwQ0e3KdhaDaks0Mbghvg5KgujNvcrO5l+nxJIv/rNcsRUvlNZ
	 wi8Papbv1gv+rRxCa9l8FEy4zUl2/k1Smwihv6PKCSbemOaQSt/Qa9iGfXNWOBE6ctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821579;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=IJWuxK/VyOb6S7sUlHiume2EHjlme/023DCGvfevJUM=;
	b=gHfhxuPWPy8J6qzDuoJje3g8zpOBrIABZMue+HC7gZvacgNi1s6rTaF9CQz7UZ/OdR/H
	 Cr7RiUTr6fO6+2Hx+duWO5G3T2f4pV8xxE5/TKGxd1l4C/VKFJRLvh9DAb7uXjlmDKQXJ
	 IAF77w4E1n74LGVI1WNwvhW1onCltz3wvUeyBQrcsWXHE6UEN5bnr9VdqhqtbgU+2HDAA
	 ZgAUO1KLBLOoCV01RUkj9L77j6fCNjkR0pyau2u2jTziOOfQPBvsy/2cAeQlVAUU/Le3E
	 Z52NdEenukINfZSYRrX8wbCLP7gdpbB2j4Whm7fciIg33OSTKAY5MMXWj0gWtEEAsCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93C79606A6B9
	for <loongarch@lists.linux.dev>; Wed,  9 Dec 2026 13:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C79606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxTNBBUhlryBMnAA--.2836S3;
	Wed, 09 Dec 2026 21:06:09 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxBc09UhlrhjU7AA--.21947S8;
	Wed, 09 Dec 2026 21:06:09 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 6/7] LoongArch: BPF: Add Kernel Control Flow Integrity support
Date: Wed,  9 Dec 2026 21:06:04 +0800
Message-ID: <20261209130605.22237-7-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxBc09UhlrhjU7AA--.21947S8
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxWF4rGw1ruF4DJFy3Aw17XFc_yoW5tr1UpF
	Wqkr4rCrWvqw47KF4kJw4jvr15Jws3Wa42gFyj9rWF9rnIgrykGF15K343WayrCFyvyw1x
	ZwsYvrnxCF4UA3gCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUcCD7UUUUU

If CONFIG_CFI is enabled, indirect calls to JIT-compiled BPF programs
and struct_ops trampolines validate the 32-bit kCFI type hash located
4 bytes before the function entry point.

Emit the expected kCFI type hash before the BPF program prologues and
struct_ops trampolines, and adjust prog->bpf_func and prog->jited_len
accordingly so that JIT-compiled BPF code passes kCFI checks.

Finally, restore prog->bpf_func in bpf_jit_free() before freeing the
binary pack header to match the start of the allocated JIT image.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/net/bpf_jit.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
index 15af1abb5cb6..bcd6aac4be02 100644
--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -4,6 +4,7 @@
  *
  * Copyright (C) 2022 Loongson Technology Corporation Limited
  */
+#include <linux/cfi.h>
 #include <linux/memory.h>
 #include <asm/asm-offsets.h>
 #include "bpf_jit.h"
@@ -82,6 +83,15 @@ static void prepare_bpf_tail_call_cnt(struct jit_ctx *ctx, int *store_offset)
 	emit_insn(ctx, std, REG_TCC, LOONGARCH_GPR_SP, *store_offset);
 }
 
+static void emit_kcfi(struct jit_ctx *ctx, u32 hash)
+{
+	if (IS_ENABLED(CONFIG_CFI)) {
+		if (ctx->image)
+			ctx->image[ctx->idx].word = hash;
+		ctx->idx++;
+	}
+}
+
 /*
  * eBPF prog stack layout:
  *
@@ -135,6 +145,11 @@ static void build_prologue(struct jit_ctx *ctx)
 	stack_adjust = round_up(stack_adjust, 16);
 	stack_adjust += bpf_stack_adjust;
 
+	/* Emit kCFI type preamble immediately before the first instruction */
+	emit_kcfi(ctx, is_main_prog ? cfi_bpf_hash : cfi_bpf_subprog_hash);
+
+	/* BPF prog starts here as kCFI is skipped during prog->bpf_func setup */
+
 	/*
 	 * Save the original return address to a temporary register to prevent
 	 * it from being overwritten, then reserve space for the long jump and
@@ -2028,9 +2043,10 @@ static int __arch_prepare_bpf_trampoline(struct jit_ctx *ctx, struct bpf_tramp_i
 
 	if (is_struct_ops) {
 		/*
-		 * For the trampoline called directly, just handle
-		 * the frame of trampoline.
+		 * For the trampoline called directly, emit the kCFI hash
+		 * before the trampoline frame setup.
 		 */
+		emit_kcfi(ctx, cfi_get_func_hash(func_addr));
 		emit_insn(ctx, addid, LOONGARCH_GPR_SP, LOONGARCH_GPR_SP, -stack_size);
 		emit_insn(ctx, std, LOONGARCH_GPR_RA, LOONGARCH_GPR_SP, stack_size - 8);
 		emit_insn(ctx, std, LOONGARCH_GPR_FP, LOONGARCH_GPR_SP, stack_size - 16);
@@ -2383,8 +2399,8 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		jit_data->ro_header = ro_header;
 	}
 	prog->jited = 1;
-	prog->jited_len = prog_size;
-	prog->bpf_func = (void *)ctx.ro_image;
+	prog->jited_len = prog_size - cfi_get_offset();
+	prog->bpf_func = (void *)ctx.ro_image + cfi_get_offset();
 
 	if (!prog->is_func || extra_pass) {
 		int i;
@@ -2432,6 +2448,7 @@ void bpf_jit_free(struct bpf_prog *prog)
 			kvfree(jit_data->ctx.offset);
 			kfree(jit_data);
 		}
+		prog->bpf_func = (void *)prog->bpf_func - cfi_get_offset();
 		hdr = bpf_jit_binary_pack_hdr(prog);
 		bpf_jit_binary_pack_free(hdr, NULL);
 		WARN_ON_ONCE(!bpf_prog_kallsyms_verify_off(prog));
-- 
2.42.0

