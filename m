Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344450;
	b=AbWUwV3AxKXCJ+Oi/pxIFD/uKmzcgzTeeYFuIs8BJWr8gpJEaAbsb3j4CFctFmRwLEv7
	 8x2CMnh7pYZh7AdRF5MOTqQVRgbUXZV/jP6hmXTLqVqORfzh5GFf0I4ub6mm+h0M8qMdc
	 PfUCTW9RvZKkVKbPOMHyUMM/C13ZKGv50/0ejfHGCFHFR5zoy2E/zyX4I2OThIuOmX5qG
	 qR9vnhp39feWioHKjtZvHTCXJL725qYBr1LTAZm4bfWe0TRBfgcjpj2iCLrHtHw9E2oLT
	 JjmQw4yyXHFPPExTD1fYgUG7ml3uwDikgdMlqcB/SxCa1gC/8o+a3u9h/haIN25fguA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344450;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RB2t0/2RLNbG1qSfQwEn9Pepc3Ip1Wr4l/jgXZ7NSt4=;
	b=5W29wbQ40tkRx2YHYg1K8/nfvQtivR9iaMYCxE+7pwPCrdBZ8ZcJWqh0yHuNU+G2IlEa
	 M6t65zlK3XTsitbhVQ0dHZm3xOdmkBQ5KLYuaxqrn2SMEl1v9XCwWEAsRacQ3QtlJzHZn
	 owMSPqs/twOx8wjcYy4DsGrrD4h8OSUVa50TKpguWnNUYp0cNHba86ukQuFyVGH4WNNf1
	 Zuixj9+ab+tB4ZH9QAtDZXZjl8NqHU5QFUv4BZTRH6nyjdvHhyhqjRKrPe2yoH33Utu3e
	 VkT3edh2tvM+eWVp5GLI37o5roIUVPjkCfD//3+8ZI4QOPEV4Wq5E2bxVglxIQ4BfpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SxKSoZ7J;
	arc=none smtp.remote-ip=91.218.175.229
Received: from mta0.migadu.com (out-229.mta0.migadu.com [91.218.175.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D580E606A31D
	for <loongarch@lists.linux.dev>; Tue, 15 Dec 2026 14:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D580E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SxKSoZ7J
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=J+fg1Ey5OepN7ELsDXIe0RM0GZj4hyWXKhWz1tQidC8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344448; v=1; x=1797949248;
 b=SxKSoZ7J1I6WEGVoUVNoIe9N5Ejz7lCWt9qbb37vpl4dDzsttsFRc5yLMXJyVMoqWhXr2yND
 HQh4wgt3KoqE2XJx6PnI/CxrwdOj+3R/8aan/kJBP3vFy+Ye6W0lxesHNVjWMrlabsjMQ6W2/A+
 pD4YXyyU9WkwDShVKvmWt9sA=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a15fa44d0f8a55d9;
	Tue, 15 Dec 2026 14:20:43 +0000
X-Mizu-Trace-ID: a15fa44d0f8a55d9
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	jpoimboe@kernel.org,
	peterz@infradead.org,
	jikos@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: kernel@xen0n.name,
	puranjay@kernel.org,
	rostedt@goodmis.org,
	ardb@kernel.org,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	yangtiezhu@loongson.cn,
	jiaxun.yang@flygoat.com,
	wangrui@loongson.cn,
	liukexin@kylinos.cn,
	guodongtai@kylinos.cn,
	xry111@xry111.site,
	wangyuli@aosc.io,
	loongarch@lists.linux.dev,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 07/19] objtool/klp: Leave LoongArch 64-bit PC-relative sequences alone
Date: Tue, 15 Dec 2026 06:19:04 -0800
Message-ID: <20261215141916.16384-8-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215141916.16384-1-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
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

The LoongArch extreme code model builds a full 64-bit PC-relative
offset, which can reach symbols in vmlinux from a livepatch module:

	pcalau12i rd, %pc_hi20(sym)
	addi.d    rt, $zero, %pc_lo12(sym)
	lu32i.d   rt, %pc64_lo20(sym)
	lu52i.d   ru, rt, %pc64_hi12(sym)

GCC reuses rt for ru, but Clang may pick another register.

The GOT conversion rejects these sequences because their addi.d reads
$zero rather than the register written by pcalau12i.

Recognize these sequences and exclude them from GOT conversion and
instruction-pair validation. Preserve their original relocations for
the module loader to resolve.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/arch/loongarch/include/asm/inst.h |  2 +
 tools/objtool/arch/loongarch/decode.c   | 69 ++++++++++++++++++++++++-
 2 files changed, 69 insertions(+), 2 deletions(-)

diff --git a/tools/arch/loongarch/include/asm/inst.h b/tools/arch/loongarch/include/asm/inst.h
index 0d4caa6522f1..be893bd01335 100644
--- a/tools/arch/loongarch/include/asm/inst.h
+++ b/tools/arch/loongarch/include/asm/inst.h
@@ -26,6 +26,7 @@ enum reg1i21_op {
 };
 
 enum reg1i20_op {
+	lu32id_op	= 0x0b,
 	pcalau12i_op	= 0x0d,
 };
 
@@ -35,6 +36,7 @@ enum reg2_op {
 
 enum reg2i12_op {
 	addid_op	= 0x0b,
+	lu52id_op	= 0x0c,
 	andi_op		= 0x0d,
 	ldd_op		= 0xa3,
 	std_op		= 0xa7,
diff --git a/tools/objtool/arch/loongarch/decode.c b/tools/objtool/arch/loongarch/decode.c
index 8f49626f6acc..eaf248a82979 100644
--- a/tools/objtool/arch/loongarch/decode.c
+++ b/tools/objtool/arch/loongarch/decode.c
@@ -106,6 +106,43 @@ static bool klp_read_insn(struct section *sec, unsigned long offset,
 	return true;
 }
 
+/*
+ * The extreme code model (-mcmodel=extreme, or per variable with
+ * __attribute__((model("extreme")))) materializes a full 64-bit PC-relative
+ * offset, which reaches the symbol at any distance:
+ *
+ *	pcalau12i rd, %pc_hi20(sym)
+ *	addi.d    rt, $zero, %pc_lo12(sym)
+ *	lu32i.d   rt, %pc64_lo20(sym)
+ *	lu52i.d   ru, rt, %pc64_hi12(sym)
+ *
+ * followed by an add.d, or by an ldx/stx which uses rd + ru directly.  GCC
+ * reuses rt for ru; Clang may not.  Such a reference needs no GOT and must be
+ * left as it is.
+ */
+static bool klp_is_pcala64_seq(struct section *sec, unsigned long hi_offset)
+{
+	union loongarch_instruction hi, lo, lo20, hi12;
+	unsigned int rt;
+
+	if (!klp_read_insn(sec, hi_offset, &hi) ||
+	    !klp_read_insn(sec, hi_offset + 4, &lo) ||
+	    !klp_read_insn(sec, hi_offset + 8, &lo20) ||
+	    !klp_read_insn(sec, hi_offset + 12, &hi12))
+		return false;
+
+	rt = lo.reg2i12_format.rd;
+
+	return hi.reg1i20_format.opcode == pcalau12i_op &&
+	       lo.reg2i12_format.opcode == addid_op &&
+	       lo.reg2i12_format.rj == 0 &&
+	       rt != hi.reg1i20_format.rd &&
+	       lo20.reg1i20_format.opcode == lu32id_op &&
+	       lo20.reg1i20_format.rd == rt &&
+	       hi12.reg2i12_format.opcode == lu52id_op &&
+	       hi12.reg2i12_format.rj == rt;
+}
+
 /*
  * A livepatch module is mapped far more than the +-2GB reachable by
  * pcalau12i/addi.d, so a klp reloc which resolves to a symbol in vmlinux cannot
@@ -146,6 +183,9 @@ static bool klp_read_insn(struct section *sec, unsigned long offset,
  *    slot, but the single GOT_PC_HI20 only spans one page: the result would
  *    be correct only if those slots happened to share a page.
  *
+ * A full 64-bit PC-relative sequence (see klp_is_pcala64_seq()) already reaches
+ * any address and is left alone.
+ *
  * The instructions are read from the patched object: in the output, an addi.d
  * converted by an earlier call already reads as ld.d.
  *
@@ -186,6 +226,25 @@ static bool klp_pcala_same_target(struct reloc *a, struct reloc *b)
 	return ta.undef == tb.undef && ta.sec == tb.sec && ta.offset == tb.offset;
 }
 
+/* Is this reloc part of a full 64-bit sequence? */
+static bool klp_pcala64_member(struct section *text, struct reloc *reloc)
+{
+	unsigned long offset = reloc_offset(reloc);
+
+	switch (reloc_type(reloc)) {
+	case R_LARCH_PCALA_HI20:
+		return klp_is_pcala64_seq(text, offset);
+	case R_LARCH_PCALA_LO12:
+		return offset >= LOONGARCH_INSN_SIZE &&
+		       klp_is_pcala64_seq(text, offset - LOONGARCH_INSN_SIZE);
+	case R_LARCH_PCALA64_LO20:
+	case R_LARCH_PCALA64_HI12:
+		return true;
+	default:
+		return false;
+	}
+}
+
 /*
  * The pcalau12i feeding the %pc_lo12 at 'lo': the nearest one before it which
  * writes the register it reads.
@@ -198,7 +257,8 @@ static struct reloc *klp_pcala_feeder(struct section *text, struct reloc *lo,
 
 	for_each_reloc(text->rsec, r) {
 		if (reloc_type(r) != R_LARCH_PCALA_HI20 ||
-		    reloc_offset(r) >= reloc_offset(lo))
+		    reloc_offset(r) >= reloc_offset(lo) ||
+		    klp_pcala64_member(text, r))
 			continue;
 
 		if (!klp_read_insn(text, reloc_offset(r), &insn) ||
@@ -224,7 +284,8 @@ static int klp_check_pcala_group(struct section *text, struct reloc *reloc)
 	bool lo_in, hi_in;
 
 	for_each_reloc(text->rsec, lo) {
-		if (reloc_type(lo) != R_LARCH_PCALA_LO12)
+		if (reloc_type(lo) != R_LARCH_PCALA_LO12 ||
+		    klp_pcala64_member(text, lo))
 			continue;
 
 		if (!klp_read_insn(text, reloc_offset(lo), &insn)) {
@@ -267,6 +328,7 @@ static int klp_check_pcala_group(struct section *text, struct reloc *reloc)
 	if (reloc_type(reloc) == R_LARCH_PCALA_HI20) {
 		for_each_reloc(text->rsec, lo) {
 			if (reloc_type(lo) != R_LARCH_PCALA_LO12 ||
+			    klp_pcala64_member(text, lo) ||
 			    !klp_read_insn(text, reloc_offset(lo), &insn))
 				continue;
 
@@ -293,6 +355,9 @@ int arch_klp_convert_reloc_to_got(struct elf *elf, struct section *sec,
 	if (*type != R_LARCH_PCALA_HI20 && *type != R_LARCH_PCALA_LO12)
 		return 0;
 
+	if (klp_pcala64_member(text, patched_reloc))
+		return 0;
+
 	if (klp_check_pcala_group(text, patched_reloc))
 		return -1;
 
-- 
2.53.0

