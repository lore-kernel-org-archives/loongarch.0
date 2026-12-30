Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612652;
	b=n314r9Koze60Y4FEEJwGFELQx0evP9324p9x7Q3N/PNmi5VAKcVadHDk9NZF70sK36o8
	 QzMZVag7kwa7WgjvY+a8RA/tnH9FC05pjywiJPF24QbtIdxDeIsTvf+P7Vz7ltjbGXCex
	 v9fanvAgb9kOWetwMCA61texsxr7pcPrjjudCOh8CaLVmxfbGtfgxt6gcdeJ3+3P7MRyE
	 RgQflV+i7P0WSXTYlFZ5RpCHVOEGsTSi0bS1dzXFSz9SbLNiE/n7EI91dKpV4E1WRCEDH
	 ZCTeDH8VEZHKHsnJ9+0411zouAchL63vZu/9P0kunrPAnrdJZ5i10NtDh79K3TuMHVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612652;
	h=DMARC-Filter:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=zUu4nR0t4Y4mbv/mlGbIPl4tq4PQRfxQ+y095oZBovQ=;
	b=3P55IGtA8UWEDV0KWqcgcOPpYqroLDn5o7vFVpHWyAcd+FNc6rziLLXUwWvcTKhuC7Jk
	 hmb1QyPYDPHYfq+yWbsTanLUUUY5DQeCbhCuLElEyV4FDOFwdb//lWrbD5Fronthq5wZ5
	 ZsDyc/KdALuF7YYpwUFlJnwCece0CsJEr3+j8fJlE5HRm+PzpJyPCo/8bK+Y6fPcG59xt
	 u+4vMKp93rQhit5SLsE2qW6ditAIZ3RDIwUJ5iyfJbNtJYhWheQpCabD6xJZpgtSBz8Ot
	 UQIhtmi+wJ9pWeZBtMTYG8xt4F80sUHqyGH1PD1NnimVE/kkew0f2MLZyg+t2ym7E6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4047F606A682
	for <loongarch@lists.linux.dev>; Wed, 30 Dec 2026 06:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4047F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8Cxh7WgpjRrHnYtAA--.15721S3;
	Wed, 30 Dec 2026 14:37:20 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxILOdpjRrf6sAAA--.3778S5;
	Wed, 30 Dec 2026 14:37:19 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/7] LoongArch: BPF: Add support for UHMUL and SHMUL
Date: Wed, 30 Dec 2026 14:37:11 +0800
Message-ID: <20261230063715.13495-4-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAxILOdpjRrf6sAAA--.3778S5
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxCw1fGr4DWw1xKrWxuFWUZFc_yoW5Jw4xpr
	Wqkrn5CrWrXFySqF9rJanrur43KFs5Cry2qF1ayayrtFW3Xa45XF18Kw12gFZxJ3ykXFsY
	gr4j9rn8uFy3J3gCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8wNVDUUUUU==

Implement JIT lowering for UHMUL and SHMUL on LoongArch by utilizing
hardware multiplication instructions MULH.{DU,D} and enabling support
via bpf_jit_supports_hmul().

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/include/asm/inst.h |  2 ++
 arch/loongarch/net/bpf_jit.c      | 24 ++++++++++++++++++++++--
 2 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/arch/loongarch/include/asm/inst.h b/arch/loongarch/include/asm/inst.h
index 1fc99b7d70be..ad16e58be07c 100644
--- a/arch/loongarch/include/asm/inst.h
+++ b/arch/loongarch/include/asm/inst.h
@@ -779,6 +779,8 @@ DEF_EMIT_REG3_FORMAT(subw, subw_op)
 DEF_EMIT_REG3_FORMAT(subd, subd_op)
 DEF_EMIT_REG3_FORMAT(mulw, mulw_op)
 DEF_EMIT_REG3_FORMAT(muld, muld_op)
+DEF_EMIT_REG3_FORMAT(mulhd, mulhd_op)
+DEF_EMIT_REG3_FORMAT(mulhdu, mulhdu_op)
 DEF_EMIT_REG3_FORMAT(divw, divw_op)
 DEF_EMIT_REG3_FORMAT(divd, divd_op)
 DEF_EMIT_REG3_FORMAT(modw, modw_op)
diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
index 3371aaea1017..c482b3a7295b 100644
--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -831,6 +831,21 @@ static int add_exception_handler(const struct bpf_insn *insn,
 	return 0;
 }
 
+static void emit_mul64(struct jit_ctx *ctx, u8 dst, u8 src, s16 off)
+{
+	switch (off) {
+	case BPF_UHMUL:
+		emit_insn(ctx, mulhdu, dst, dst, src);
+		break;
+	case BPF_SHMUL:
+		emit_insn(ctx, mulhd, dst, dst, src);
+		break;
+	default:
+		emit_insn(ctx, muld, dst, dst, src);
+		break;
+	}
+}
+
 static void emit_extension(struct jit_ctx *ctx, int rd, int rj, u8 size, bool sign);
 
 static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool extra_pass)
@@ -954,7 +969,7 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 		emit_insn(ctx, mulw, dst, dst, src);
 		break;
 	case BPF_ALU64 | BPF_MUL | BPF_X:
-		emit_insn(ctx, muld, dst, dst, src);
+		emit_mul64(ctx, dst, src, off);
 		break;
 
 	/* dst = dst * imm */
@@ -964,7 +979,7 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 		break;
 	case BPF_ALU64 | BPF_MUL | BPF_K:
 		move_imm(ctx, t1, imm);
-		emit_insn(ctx, muld, dst, dst, t1);
+		emit_mul64(ctx, dst, t1, off);
 		break;
 
 	/* dst = dst / src */
@@ -2832,3 +2847,8 @@ bool bpf_jit_inlines_helper_call(s32 imm)
 		return false;
 	}
 }
+
+bool bpf_jit_supports_hmul(void)
+{
+	return true;
+}
-- 
2.42.0

