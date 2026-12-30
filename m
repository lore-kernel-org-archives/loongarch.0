Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612657;
	b=1jjyFJ33heQ2JjSo3zLWvvODXhHgM+UaAiDwpKENPBgvib0DgnApcEYxUNqdlnDFxfJH
	 aDgIQRxhFKHj+sd0ACWz4xYfAVMNWWzfSr5IN6sdJglZEbbQSW37tbIuX5UXDgF7p4RZ3
	 deQ8bdH5l6JuGUqXrICJpGZ7PlpkafP5btyN2+WlDF1hwu2DAv3nANXqwALDXb68xiK17
	 Ynq2JDrrh0x+XlqC+dZ2/iAMn/YFB9AhzwjU+2Y5rhnrcfcqnHYaUtcHKwIS4IYFlNePZ
	 mgbYfwrD2sVu1DekWXodjvb+zJVgdt1cjVuZwzF1eLzmS/TV+7rcHbhMf4f9F7QFUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612657;
	h=DMARC-Filter:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=Eq6+VZDFjUp7bmHUQgpnbN0xUgIlx1tTInbgWoZSM+I=;
	b=CWPdpdApbX1uLfLj5IKbb4fFLD2vZzbDRf0df0kfgXQNaBiB6KjKeig50rQ3GNRgGOHI
	 oZ0iqjhTgepZls2Vk2ZAUYp5+NYP7y+q65HBJJEUXu7Kukqsa4fK5OEQ9vKECGbJX68XK
	 c5+vfhmhm5TLI6qfVPPwx5eVeq/6QVV4kzYuKShPfbKddhsiowc9WlXrUB0kEiRxCHaZJ
	 I91h8vAXdp2JYCqpbjeFeWNcRd0hv0pQX/RfeeIpZWbOCSHNd0jywVnk2saqxs/WwUnsz
	 Lyh5a6x71qGRW0zPlZtxZEhKmX3NilIuP9nKHZQ4bdTZARvFC0GwguGe2urVBXdfbWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6114B60A2625
	for <loongarch@lists.linux.dev>; Wed, 30 Dec 2026 06:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6114B60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxW_CfpjRrGXYtAA--.16311S3;
	Wed, 30 Dec 2026 14:37:19 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxILOdpjRrf6sAAA--.3778S3;
	Wed, 30 Dec 2026 14:37:18 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/7] LoongArch: BPF: Unify sign_extend() and emit_abi_ext()
Date: Wed, 30 Dec 2026 14:37:09 +0800
Message-ID: <20261230063715.13495-2-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAxILOdpjRrf6sAAA--.3778S3
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxWF45JrWfWw1DWry8WFyUArc_yoWrXrWUpr
	4akFnYkrWkJ34UWFWkJ3yrur1akr1kWrW7CF9Iy3y8tFZxZry5WF1rK34rKrZ5A395uF4r
	X39Ykw1j9a1xJ3gCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU1EksDUUUUU==

Currently, sign_extend() behaves identically to emit_abi_ext()
when rd is equal to rj. In addition, the name sign_extend() is
misleading because it performs not only sign-extension but also
zero-extension. Furthermore, sign_extend is used as both a local
variable name and a function name, which makes it confusing when
searching the related code.

Unify sign_extend() and emit_abi_ext() into emit_extension(). No
functional change intended.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/net/bpf_jit.c | 14 ++++++++------
 arch/loongarch/net/bpf_jit.h | 26 --------------------------
 2 files changed, 8 insertions(+), 32 deletions(-)

diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
index 5ef191f79ff5..13304b3ed6f6 100644
--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -831,6 +831,8 @@ static int add_exception_handler(const struct bpf_insn *insn,
 	return 0;
 }
 
+static void emit_extension(struct jit_ctx *ctx, int rd, int rj, u8 size, bool sign);
+
 static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool extra_pass)
 {
 	u8 tm = -1;
@@ -1389,7 +1391,7 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 				u8 reg = regmap[BPF_REG_1 + i];
 				bool sign = m->arg_flags[i] & BTF_FMODEL_SIGNED_ARG;
 
-				emit_abi_ext(ctx, reg, m->arg_size[i], sign);
+				emit_extension(ctx, reg, reg, m->arg_size[i], sign);
 			}
 		}
 
@@ -2055,9 +2057,9 @@ int arch_protect_bpf_trampoline(void *image, unsigned int size)
 }
 
 /*
- * Sign-extend the register if necessary
+ * Emit proper extension according to ABI requirements.
  */
-static void sign_extend(struct jit_ctx *ctx, int rd, int rj, u8 size, bool sign)
+static void emit_extension(struct jit_ctx *ctx, int rd, int rj, u8 size, bool sign)
 {
 	/* ABI requires unsigned char/short to be zero-extended */
 	if (!sign && (size == 1 || size == 2)) {
@@ -2081,7 +2083,7 @@ static void sign_extend(struct jit_ctx *ctx, int rd, int rj, u8 size, bool sign)
 			move_reg(ctx, rd, rj);
 		break;
 	default:
-		pr_warn("bpf_jit: invalid size %d for sign_extend\n", size);
+		pr_warn("bpf_jit: invalid size %d for extension\n", size);
 	}
 }
 
@@ -2341,8 +2343,8 @@ static int __arch_prepare_bpf_trampoline(struct jit_ctx *ctx, struct bpf_tramp_i
 	if (save_ret) {
 		emit_insn(ctx, ldd, regmap[BPF_REG_0], LOONGARCH_GPR_FP, -(retval_off - 8));
 		if (is_struct_ops)
-			sign_extend(ctx, LOONGARCH_GPR_A0, regmap[BPF_REG_0],
-				    m->ret_size, m->ret_flags & BTF_FMODEL_SIGNED_ARG);
+			emit_extension(ctx, LOONGARCH_GPR_A0, regmap[BPF_REG_0],
+				       m->ret_size, m->ret_flags & BTF_FMODEL_SIGNED_ARG);
 		else
 			emit_insn(ctx, ldd, LOONGARCH_GPR_A0, LOONGARCH_GPR_FP, -retval_off);
 	}
diff --git a/arch/loongarch/net/bpf_jit.h b/arch/loongarch/net/bpf_jit.h
index d835e256310a..e3a817feaa04 100644
--- a/arch/loongarch/net/bpf_jit.h
+++ b/arch/loongarch/net/bpf_jit.h
@@ -77,32 +77,6 @@ static inline int epilogue_offset(const struct jit_ctx *ctx)
 	return (to - from);
 }
 
-/* Emit proper extension according to ABI requirements.
- * Note that it requires a value of size `size` already resides in register `reg`.
- */
-static inline void emit_abi_ext(struct jit_ctx *ctx, int reg, u8 size, bool sign)
-{
-	/* ABI requires unsigned char/short to be zero-extended */
-	if (!sign && (size == 1 || size == 2))
-		return;
-
-	switch (size) {
-	case 1:
-		emit_insn(ctx, extwb, reg, reg);
-		break;
-	case 2:
-		emit_insn(ctx, extwh, reg, reg);
-		break;
-	case 4:
-		emit_insn(ctx, addiw, reg, reg, 0);
-		break;
-	case 8:
-		break;
-	default:
-		pr_warn("bpf_jit: invalid size %d for extension\n", size);
-	}
-}
-
 static inline void move_addr(struct jit_ctx *ctx, enum loongarch_gpr rd, u64 addr)
 {
 	u64 imm_11_0, imm_31_12, imm_51_32, imm_63_52;
-- 
2.42.0

