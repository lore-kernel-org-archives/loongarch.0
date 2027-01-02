Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895211;
	b=d4tilAktdKiwAwdNslrJvV6aPx2bE7w26bP/q2w3aHkDbTxYeAfwAUBA3ATRuTZyuui3
	 /A24sSkdZo4Cec8KBGUK+opr8A/ENW3cz+AXmovzh+AWtSekHgQ6QZ9zuaRoQQAU9sZvF
	 s+Hxh8rR0O3WGjQQKXjhJIUfO4YhyMgC0O0skm5sl7OSwfUpKuWSNbfVXgEFAXu7u8X1D
	 CLoqTGACP5Dcvh4HURqNxCAbpWkHyB7IWi6tl+HuSdCJFisvjmNuIjEm/Okhon3bDqIIW
	 OlERmmU74YN7oNX4HuTbFCy4uo+Vj1Vz/NDPy5cKxNzbg2pVs6x36rO3nxARZMoGAIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895211;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jAIWYHGTRIsDLLnEv7V7BC4LVMkunBaU+SLPz6CPCQ8=;
	b=12GLqlTivTFICasBJM1UcFYJlFN2uN6eDnMIQd5z87GanRf40/GAcHYRwCCzlvM8sA6r
	 wRwnTa3OVLCETalJ9AdL0FP4UgHeHrgqj2z8umJUE+Fc1D3yeg/YaX9DypG89LjnuhhUr
	 kiUg2bogn3h3qVvbyN9vLCjiwkMmWHpOMdVBLEfCxGxUMAf8tUa4bMOdsQ5rMKce4qPQ1
	 W4Dqc6hDsMm6rut5HhAXOj4POAN88zH5Oyj0pIkeXEfyVYy4//S2wDDEcd51Pj0Wv6HUt
	 +o79J4SwKkJOM86P+f/ac/9HZ+bCj7ElyHM8XjeOBf9DAWGkFUC79yihPLLPy86f1Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E5HDjgfV;
	arc=none smtp.remote-ip=91.218.175.98
Received: from out-98.mta0.migadu.com (out-98.mta0.migadu.com [91.218.175.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B863A606A684
	for <loongarch@lists.linux.dev>; Sat,  2 Jan 2027 13:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B863A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E5HDjgfV
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=RW7e7MzZkVFqGj7WIBY3l4z4wxRIopCv+AN55zb4m+s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895208; v=1; x=1799500008;
 b=E5HDjgfVcyH2hAHuRJWpTGRNRiZi9zoYOT/Y3ggOt4zOFzszFG4LHVBJyvDjJFtQbLx287Ej
 +odeecMn7lBIqiTYYbgFuV88ivWD8bxPdtiXfgOkadtTQY3RJz6euzUqJ782MOmZdqTq42cPMiW
 HP1K3kuDGekv5D+6/yGGEs8k=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 2a1a384904eedf1c;
	Sat, 02 Jan 2027 13:06:48 +0000
X-Mizu-Trace-ID: 2a1a384904eedf1c
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	vincent.mc.li@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev
Subject: [RFC PATCH bpf-next 5/7] resolve_btfids: Let a pattern mark a trap
Date: Sat,  2 Jan 2027 05:05:58 -0800
Message-ID: <20270102130601.362621-6-dongtai.guo@linux.dev>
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

The scan takes BUG() and WARN() from MCInstrDesc::isTrap(). LLVM does
not say isTrap() of the LoongArch break instruction, so a caller which
checks an error with WARN_ON() looks like one which ignores it, and
its callee keeps its errors.

Let a TEXT_OTHER pattern say that an instruction is a trap if its
first predicate holds, as the nop of such a pattern does. An arch can
then name the break code of BUG() and WARN().

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/bpf/resolve_btfids/text_mc.cpp | 7 +++++--
 tools/bpf/resolve_btfids/text_mc.h   | 5 ++++-
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/tools/bpf/resolve_btfids/text_mc.cpp b/tools/bpf/resolve_btfids/text_mc.cpp
index 256b36a03a30..9ac43ca63e6e 100644
--- a/tools/bpf/resolve_btfids/text_mc.cpp
+++ b/tools/bpf/resolve_btfids/text_mc.cpp
@@ -65,7 +65,7 @@ struct Opcode {
 	unsigned int implicit_def = 0, implicit_use = 0;	/* the first ones, LLVM registers */
 	bool unmodeled = false, sets_flags = false;
 	const mc_pattern *ret = nullptr;	/* of kind TEXT_RETURN */
-	const mc_pattern *nop = nullptr, *cond = nullptr, *address = nullptr;
+	const mc_pattern *nop = nullptr, *trap = nullptr, *cond = nullptr, *address = nullptr;
 	std::vector<const mc_pattern *> patterns;
 };
 
@@ -232,6 +232,8 @@ bool read_opcodes()
 			it->second->implicit_defs |= pattern->defs;
 			if (pattern->nop)
 				it->second->nop = pattern;
+			if (pattern->trap)
+				it->second->trap = pattern;
 		}
 	}
 	return ok;
@@ -431,7 +433,8 @@ int decode(const void *code, unsigned int len, u64 addr, text_insn *ti)
 	ti->defs = defs_of(inst, o);
 	ti->uses = uses_of(inst, o);
 	ti->load = d.MII->get(inst.getOpcode()).mayLoad();
-	ti->trap = d.MII->get(inst.getOpcode()).isTrap();
+	ti->trap = d.MII->get(inst.getOpcode()).isTrap() ||
+		   (o.trap && holds(inst, o.trap->predicates[0]));
 	ti->sets_flags = o.sets_flags;
 	ti->cond = cond_of(inst, o);
 	if (o.address && holds(inst, o.address->predicates[0])) {
diff --git a/tools/bpf/resolve_btfids/text_mc.h b/tools/bpf/resolve_btfids/text_mc.h
index bb2719f0861c..677f819c47c0 100644
--- a/tools/bpf/resolve_btfids/text_mc.h
+++ b/tools/bpf/resolve_btfids/text_mc.h
@@ -52,7 +52,9 @@ struct mc_predicate {
  * how LLVM says that MCInstrDesc does not tell all about an opcode: it writes
  * TEXT_ALL_REGS, unless such a pattern says that it writes what MCInstrDesc
  * has, and DEFS.
- * With NOP the instruction is a nop if the first predicate holds.
+ * With NOP the instruction is a nop if the first predicate holds, and with TRAP
+ * it is a trap, as BUG() and WARN() emit, if the first predicate holds. That is
+ * for an arch whose trap instruction LLVM does not describe with isTrap().
  *
  * An opcode which this LLVM does not have is an error, unless the pattern is
  * OPTIONAL: then it is left out. That is for an opcode which LLVM split off
@@ -93,6 +95,7 @@ struct mc_pattern {
 	s64 value;
 	u32 defs;		/* of TEXT_OTHER */
 	bool nop;		/* of TEXT_OTHER */
+	bool trap;		/* of TEXT_OTHER */
 	bool cond;
 	u8 scale;
 	bool optional;		/* the opcode is missing in some LLVM releases */
-- 
2.53.0

