Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895195;
	b=Sy2kd1jzE8egdiIVYUJwRn/mFzMacl/RzKmFQLWjj1NLKWCN08kHzuot0avxoMqrvgJZ
	 wgbhBvcMZX8Quimd2oWtzG9HCiC9ibN1BTukoeQpC9+pGgxAx6B+1jE8TOtaoKmh0bBbZ
	 OQoXMmwR3m9ZCJlr8zHbY6chJTLWNEQ+BPxa/gyxkVSERJ5yrGYO87qkCZa+AJHSd/gi6
	 8zqDZzrh6oR4UiEWZ5wgsKFmOHx0UZOZtHEnNTNQRD/2NkpNoo7mqs7P4Slk36nHDLCb1
	 b/KijvQAxuHI8Bi2Xwgz6zF9seMoHNcro3A8LqcG8h2a4WTW8v4pNQ2tsxmue0ZG0nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895195;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rQsBaiHWoHtBAsZzX8TP1pQFYVZm7KGrNsxOHqmD5/Q=;
	b=T8Jw4cSuPtOPX18KdD8QYupBhp8xqMcprhiUgBjlA+wGM/ynNX8ALtM5u08AtOVPObIa
	 1k/QpuA7sBD7n159GMT44K/U9GR9G3XUwSM9DiDruiwUPkkYLCwnw8HOYH8QemcM5ESM2
	 qF++C3PSWK/IhTrSdR8vTfX43LRL1iP8unPyktfnLA2nLHKj+ujfeKeIs0SPIv/CSzXGI
	 2QLcQGZRWJmzG8759am6XhuUSS2Od1xigsikYPbWeUifZQvqtZBrOMGBfoz1hN/e+B3nN
	 t6A3eCjSDZknSrvSZJlHPYGHO1EiFAIRZtnAMAa4VVI8Yc8ZINeseNws3Tu+kBU7O9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JoQ4efvp;
	arc=none smtp.remote-ip=91.218.175.90
Received: from out-90.mta0.migadu.com (out-90.mta0.migadu.com [91.218.175.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEE8606A31F
	for <loongarch@lists.linux.dev>; Sat,  2 Jan 2027 13:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JoQ4efvp
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=8HNmBmBaoi04Jth7WxZqkgnAPfze07KR0olX61suDTI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895193; v=1; x=1799499993;
 b=JoQ4efvp3nTN0FT3zz9KuVlcY4/wuLUpMr8lOqGYsudlzVAjk1FwJEadAbURYtgctR9dAl5P
 aEYa0cjc6/kfLWUS2xM8ptDsG4CTi63Cjs9z768CGgcTw1CPY/Cvn+jelt4lZuhXG/QMCNa0V1O
 nzzYDJUy/QnmOuVd3haW799U=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5de965d7b55af4f7;
	Sat, 02 Jan 2027 13:06:32 +0000
X-Mizu-Trace-ID: 5de965d7b55af4f7
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	vincent.mc.li@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev
Subject: [RFC PATCH bpf-next 2/7] resolve_btfids: Recognize comparisons with constants in registers
Date: Sat,  2 Jan 2027 05:05:55 -0800
Message-ID: <20270102130601.362621-3-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102130601.362621-1-dongtai.guo@linux.dev>
References: <20270102130601.362621-1-dongtai.guo@linux.dev>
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

LoongArch loads the limit of IS_ERR() into a register. For example,
GCC and clang can translate "IS_ERR(p) ? NULL : p" to

	lu12i.w t0, -1
	sltu    t0, t0, a0
	masknez a0, a0, t0

Track the operands of register comparisons and conditional branches.
Fold a known operand into a comparison with an immediate. For a branch
keep the target in imm and put the comparison constant in imm2. Fold
ORI as well, since the compiler can form -4095 by setting bit zero
of -4096.

Like a TEXT_CMP_IMM, a TEXT_CMP does not write dst. The register
which holds its result is one of the defs.

When both operands are constants, prefer the IS_ERR() limit. Otherwise
a comparison of -4096 with -ENOMEM can leave -ENOMEM in the tag even
though the function translates it to NULL.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/bpf/resolve_btfids/text_flow.c | 58 ++++++++++++++++++++++++++--
 tools/bpf/resolve_btfids/text_flow.h |  4 +-
 tools/bpf/resolve_btfids/text_insn.h | 10 ++++-
 tools/bpf/resolve_btfids/text_mc.cpp | 25 +++++++++---
 tools/bpf/resolve_btfids/text_mc.h   |  8 +++-
 5 files changed, 92 insertions(+), 13 deletions(-)

diff --git a/tools/bpf/resolve_btfids/text_flow.c b/tools/bpf/resolve_btfids/text_flow.c
index 921ee6bb4462..cadd12d43113 100644
--- a/tools/bpf/resolve_btfids/text_flow.c
+++ b/tools/bpf/resolve_btfids/text_flow.c
@@ -35,7 +35,8 @@ u32 text_flow_defs(const struct text_flow *flow, const struct text_insn *insn)
 		return 0;
 	if (insn->kind == TEXT_CALL)
 		return insn->defs | flow->arch->caller_saved;
-	if (insn->kind != TEXT_OTHER && insn->kind != TEXT_CMP_IMM && insn->kind < TEXT_BRANCH)
+	if (insn->kind != TEXT_OTHER && insn->kind != TEXT_CMP_IMM && insn->kind != TEXT_CMP &&
+	    insn->kind < TEXT_BRANCH)
 		return insn->defs | BIT(insn->dst);
 	return insn->defs;
 }
@@ -52,10 +53,59 @@ static u64 alu(const struct text_insn *insn, u64 v)
 	case TEXT_SUB:
 		v -= insn->imm;
 		break;
+	case TEXT_OR:
+		v |= insn->imm;
+		break;
 	}
 	return insn->is32 ? (u32)v : v;
 }
 
+static bool is_err_limit(u64 value)
+{
+	return value == -(u64)MAX_ERRNO || value == -(u64)MAX_ERRNO - 1;
+}
+
+/* Does the constant of instruction I, if any, stand for a single value? */
+static bool is_constant(const struct text_flow *flow, u32 i)
+{
+	return i != TEXT_NO_INSN && flow->insns[i].imm == flow->insns[i].imm2;
+}
+
+/*
+ * A compare of two registers, one of which holds a constant: compare the other
+ * one with the constant. A TEXT_CMP which does not become a TEXT_CMP_IMM is any
+ * other instruction.
+ */
+static void fold_cmp(struct text_flow *flow, struct text_insn *insn, const u32 *def)
+{
+	u32 left = def[insn->src], right = def[insn->src2];
+	u8 src = insn->src;
+	u32 c = right;
+
+	/*
+	 * Both operands may be constants, e.g. IS_ERR(ERR_PTR(-ENOMEM)).
+	 * Prefer the limit so that transfer() drops the error, whichever
+	 * way round the compiler compares the two registers.
+	 */
+	if (is_constant(flow, left) &&
+	    (!is_constant(flow, right) || is_err_limit(flow->insns[left].imm))) {
+		c = left;
+		src = insn->src2;
+	}
+	if (insn->src == insn->src2 || !is_constant(flow, c)) {
+		if (insn->kind == TEXT_CMP)
+			insn->kind = TEXT_OTHER;
+		return;
+	}
+	if (insn->kind == TEXT_CMP)
+		insn->kind = TEXT_CMP_IMM;
+	insn->src = insn->src2 = src;
+	insn->imm2 = flow->insns[c].imm;
+	/* The target of a branch stays */
+	if (insn->kind == TEXT_CMP_IMM)
+		insn->imm = insn->imm2;
+}
+
 void text_flow_fold(struct text_flow *flow)
 {
 	/* The instruction which has left a constant in each register */
@@ -74,6 +124,8 @@ void text_flow_fold(struct text_flow *flow)
 			insn->imm2 = alu(insn, flow->insns[def[insn->src]].imm2);
 			insn->imm = alu(insn, flow->insns[def[insn->src]].imm);
 		}
+		if (insn->kind == TEXT_CMP || insn->kind == TEXT_COND_BRANCH)
+			fold_cmp(flow, insn, def);
 		if (insn->kind == TEXT_BRANCH || insn->kind == TEXT_RETURN)
 			defs = TEXT_ALL_REGS;
 		else if (insn->kind == TEXT_CALL)
@@ -194,9 +246,9 @@ static struct text_facts transfer(const struct text_flow *flow, u32 i)
 			copy(&in, &out, insn->dst, insn->src2, cast);
 		break;
 	case TEXT_CMP_IMM:
+	case TEXT_COND_BRANCH:
 		/* IS_ERR(src) ? NULL : src. Count no error which the function tests itself */
-		if (!insn->is32 &&
-		    (insn->imm == -(u64)MAX_ERRNO || insn->imm == -(u64)MAX_ERRNO - 1))
+		if (!insn->is32 && is_err_limit(insn->imm2))
 			kill(&in, BIT(insn->src));
 		break;
 	}
diff --git a/tools/bpf/resolve_btfids/text_flow.h b/tools/bpf/resolve_btfids/text_flow.h
index 8e9d4805369a..1c352733b5d0 100644
--- a/tools/bpf/resolve_btfids/text_flow.h
+++ b/tools/bpf/resolve_btfids/text_flow.h
@@ -18,6 +18,7 @@
  *
  * Only one condition counts: a register which is compared with -MAX_ERRNO, as
  * by IS_ERR(), leaves the set. The function returns no error which it tests.
+ * The constant may be an immediate or be in another register.
  *
  * A copy may convert the value, and only the last conversion counts. So there
  * are three sets.
@@ -95,7 +96,8 @@ int text_flow_track_retval(const struct text_flow *flow, u32 call_idx, struct te
 /*
  * Fold constants: "dst = imm or imm2" and a later "dst = src op imm" in the same
  * straight line of code give "dst = imm' or imm2'". Compilers select one of two
- * constants without a branch in this way.
+ * constants without a branch in this way. A compare of a register with another
+ * one which holds a constant becomes a compare with the constant.
  */
 void text_flow_fold(struct text_flow *flow);
 /* Compute the facts */
diff --git a/tools/bpf/resolve_btfids/text_insn.h b/tools/bpf/resolve_btfids/text_insn.h
index d498de211fe0..d4b64c091263 100644
--- a/tools/bpf/resolve_btfids/text_insn.h
+++ b/tools/bpf/resolve_btfids/text_insn.h
@@ -25,8 +25,15 @@ enum text_insn_kind {
 	TEXT_SELECT,		/* dst = src or src2 */
 	TEXT_SELECT_IMM,	/* dst = src or imm */
 	TEXT_CMP_IMM,		/* the flags = src compared with imm, dst is not written */
+	/*
+	 * The flags = src compared with src2, dst is not written. The result
+	 * may be in a register of defs. text_flow_fold() makes it a TEXT_CMP_IMM
+	 * if src or src2 holds a constant, else a TEXT_OTHER.
+	 */
+	TEXT_CMP,
 	TEXT_BRANCH,		/* to imm, 0 if it is computed */
-	TEXT_COND_BRANCH,	/* to imm or to the next instruction */
+	/* To imm or to the next instruction. src is compared with imm2 if it is not 0 */
+	TEXT_COND_BRANCH,
 	TEXT_CALL,		/* of imm, 0 if it is computed */
 	TEXT_RETURN,
 };
@@ -35,6 +42,7 @@ enum text_alu_op {
 	TEXT_AND,
 	TEXT_XOR,
 	TEXT_SUB,
+	TEXT_OR,
 };
 
 /* The result of a compare. LT and GT are the signed order, BELOW and ABOVE the unsigned one */
diff --git a/tools/bpf/resolve_btfids/text_mc.cpp b/tools/bpf/resolve_btfids/text_mc.cpp
index 8e573b8b79d4..caaf44a0b105 100644
--- a/tools/bpf/resolve_btfids/text_mc.cpp
+++ b/tools/bpf/resolve_btfids/text_mc.cpp
@@ -269,11 +269,22 @@ bool holds(const MCInst &inst, const mc_predicate &p)
 	return false;
 }
 
+bool writes_dst(u8 kind)
+{
+	return kind != TEXT_CMP_IMM && kind != TEXT_CMP && kind != TEXT_COND_BRANCH;
+}
+
+/* Of two sources */
+bool has_src2(u8 kind)
+{
+	return kind == TEXT_SELECT || kind == TEXT_CMP || kind == TEXT_COND_BRANCH;
+}
+
 /* Describe INST as PATTERN says. Return false, and leave TI alone, if it does not match */
 bool match(const MCInst &inst, const Opcode &o, const mc_pattern &pattern, text_insn *ti)
 {
 	u8 kind = pattern.kind, src = 0, src2 = 0;
-	const Reg &dst = reg_of(inst, o, pattern.dst, kind != TEXT_CMP_IMM);
+	const Reg &dst = reg_of(inst, o, pattern.dst, writes_dst(kind));
 	bool is32 = dst.bits == 32;
 	u64 imm = pattern.value;
 
@@ -281,7 +292,7 @@ bool match(const MCInst &inst, const Opcode &o, const mc_pattern &pattern, text_
 		return false;
 	if (dst.nr >= TEXT_MAX_REGS || !dst.bits)
 		return false;
-	if (kind != TEXT_MOV && kind != TEXT_SEXT32 && kind != TEXT_SELECT) {
+	if (kind != TEXT_MOV && kind != TEXT_SEXT32 && !has_src2(kind)) {
 		if (!pattern.fixed) {
 			if (pattern.imm >= inst.getNumOperands() || !inst.getOperand(pattern.imm).isImm())
 				return false;
@@ -300,7 +311,7 @@ bool match(const MCInst &inst, const Opcode &o, const mc_pattern &pattern, text_
 	}
 	if (kind != TEXT_MOV_IMM) {
 		src = src2 = reg_of(inst, o, pattern.src, false).nr;
-		if (kind == TEXT_SELECT)
+		if (has_src2(kind))
 			src2 = reg_of(inst, o, pattern.src2, false).nr;
 		/* The zero register is a constant which is not an error: only the other source counts */
 		if (src == ZERO_REG)
@@ -312,7 +323,7 @@ bool match(const MCInst &inst, const Opcode &o, const mc_pattern &pattern, text_
 	}
 	ti->kind = kind;
 	ti->is32 = is32;
-	ti->dst = kind == TEXT_CMP_IMM ? 0 : dst.nr;
+	ti->dst = writes_dst(kind) ? dst.nr : 0;
 	ti->src = src;
 	ti->src2 = src2;
 	ti->op = pattern.op;
@@ -420,9 +431,11 @@ int decode(const void *code, unsigned int len, u64 addr, text_insn *ti)
 	}
 	for (const mc_pattern *pattern : o.patterns) {
 		if (match(inst, o, *pattern, ti)) {
-			if (ti->kind != TEXT_CMP_IMM)
+			if (writes_dst(ti->kind))
 				ti->defs &= ~(1U << ti->dst);
-			return 0;
+			if (ti->kind != TEXT_COND_BRANCH)
+				return 0;
+			break;
 		}
 	}
 	control_flow(inst, o, addr, ti);
diff --git a/tools/bpf/resolve_btfids/text_mc.h b/tools/bpf/resolve_btfids/text_mc.h
index 10d02e911719..1b8a38500bdd 100644
--- a/tools/bpf/resolve_btfids/text_mc.h
+++ b/tools/bpf/resolve_btfids/text_mc.h
@@ -59,8 +59,12 @@ struct mc_predicate {
  * from another one in some release, while the pattern of the old one stays
  * for the releases before. The tests show that one of the two matches.
  *
- * A pattern of kind TEXT_CMP_IMM writes no register: DST is the register which
- * gives the width of the compare.
+ * A pattern of kind TEXT_CMP_IMM or TEXT_CMP writes no register: DST is the
+ * register which gives the width of the compare. A register which holds the
+ * result of a TEXT_CMP is one of the defs which MCInstrDesc has.
+ *
+ * A pattern of kind TEXT_COND_BRANCH names the registers which a branch compares,
+ * SRC and SRC2. The target is the one which MCInstrAnalysis finds.
  *
  * A pattern of kind TEXT_RETURN names a return to the caller. isReturn() holds
  * for a return from an exception as well, which does not hand the return value
-- 
2.53.0

