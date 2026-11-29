Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=151.80.165.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955284;
	b=Lzqq27NGn4R0il164eX96B/e6ROmnN1N5Hd5mCJxg4BdIrErGxFeo7rs7/ld0JRFmoLC
	 IuoypOGuy+uXo7GUlaUA5jQgVPpzAWLGsmaMitAEx5YmO06k1+YWgZz/qNioqfx48Q+fP
	 ZRzPfLloPQ8pJC2yqNI0yjyz81d3URmvcUmmpJCymg3tVdb7nhME7E0M/YYxwn6Hd5qi8
	 8+SLV2nP/uP2KRdjduMVp2ACMQbyc4y+u0wI4PaUxgnxbEpSZShkin3XKNfTwv68c55i2
	 8yhy87ws55fD3F0d15XUWaY8+w7QUyTa6Rhs4mFcw+/ZWDo5hKGa4nyQLnKoo50jcJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955284;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Spamd-Result:X-Rspamd-Action;
	bh=/laMlyqlOATCZJ+5j2WxYptWaWr1PJnqVLx9mhkohx8=;
	b=rN3WPrupebHZ0iCN/C6JnxyIPdJgAzju2/EE5un0cq+1RUjo0u+xJ7HxcvLc18FmAJ4w
	 stVblcnWgKyp5t6bDlrcMTndL/QR4QanMyn0q4zH7xpMytFLQwAV9o1fDnQtOInObBa6e
	 dkC5wgWwn9GEOy9TSS4nXRDgrc5g0bMvRrcapv+XIcYHVsjTCjym6XOBMaKwz9dBLxs67
	 0Hpv6U/3V9I29jVHVfo2HDV7TsJHexY/1qEuJFOA4lZ+V7Nb/9Z46jKvsmJR41+F8EGMv
	 1v8h0pw7gVmw3Zd8xKfQzigHfDikGK7q3tlHGVoHmkRuGxXrlRt8ebZjuJ9Xnany5FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aosc.io;
	spf=pass smtp.mailfrom=aosc.io;
	dkim=pass header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b="p1zYhU/M";
	arc=none smtp.remote-ip=151.80.165.199
Received: from relay2.mymailcheap.com (relay2.mymailcheap.com [151.80.165.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D0D606A325
	for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 12:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D0D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aosc.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aosc.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=p1zYhU/M
Received: from nf1.mymailcheap.com (nf1.mymailcheap.com [51.75.14.91])
	by relay2.mymailcheap.com (Postfix) with ESMTPS id A77DD3E984;
	Sun, 29 Nov 2026 12:27:55 +0000 (UTC)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.38.223.107])
	by nf1.mymailcheap.com (Postfix) with ESMTPSA id 3F0D440083;
	Sun, 29 Nov 2026 12:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aosc.io; s=default;
	t=1795955271; bh=/laMlyqlOATCZJ+5j2WxYptWaWr1PJnqVLx9mhkohx8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=p1zYhU/MfmS2xyGYSE0HvbryuRBOPy0e0XbukSWurYuRWgW+5oqVYhrwFvMXufza+
	 f6gdwufU8hRHYxT3Fji9kX2TKH4QS+o54yXVtsc91NZZhV9P6ci5O5JsTFA0js/ICM
	 CpulR+7ISfBKCwHX/9Y5h0Pi614Su/H0nQW2tMg0=
Received: from aosc-loongarch (unknown [113.200.174.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by mail20.mymailcheap.com (Postfix) with ESMTPSA id 9FAD6E200B;
	Sun, 29 Nov 2026 12:27:48 +0000 (UTC)
From: Haoyu Sun <shyliuli@aosc.io>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	Hanlu Li <lihanlu@loongson.cn>,
	loongarch@lists.linux.dev,
	Haoyu Sun <shyliuli@aosc.io>
Subject: [PATCH v2 2/3] LoongArch: Probe ftop instead of eflags when retrying LBT sigcontext access
Date: Sun, 29 Nov 2026 20:27:27 +0800
Message-ID: <20261129122728.48472-3-shyliuli@aosc.io>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129122728.48472-1-shyliuli@aosc.io>
References: <20261129122728.48472-1-shyliuli@aosc.io>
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
X-Rspamd-Server: nf1.mymailcheap.com
X-Rspamd-Queue-Id: 3F0D440083
X-Spamd-Result: default: False [1.20 / 10.00];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	MIME_GOOD(-0.10)[text/plain];
	R_SPF_ALLOW(-0.10)[+mx];
	R_DKIM_ALLOW(-0.10)[aosc.io:s=default];
	LOCAL_OUTBOUND(0.00)[];
	RCVD_COUNT_ONE(0.00)[1];
	ASN(0.00)[asn:16276,ipnet:51.38.0.0/16,country:FR];
	MIME_TRACE(0.00)[0:+];
	R_DKIM_ALIGNED(0.00)[strict];
	TO_DN_SOME(0.00)[];
	DMARC_POLICY_ALLOW(0.00)[aosc.io,quarantine];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[aosc.io:+];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Rspamd-Action: no action

In protected_save_lbt_context() and protected_restore_lbt_context(), the
retry loop touches user memory outside lock_lbt_owner() to handle faults
(such as COW) that cannot be resolved while page faults are disabled.
Currently it probes regs[0] and eflags, but struct lbt_context is laid
out as:
  struct lbt_context {
      __u64 regs[4];
      __u32 eflags;
      /* what if a page boundary falls here? */
      __u32 ftop;
  };
On the save path, extframe_alloc() enforces 16-byte alignment, so eflags
and ftop stay on the same page and this cannot happen. On the restore
path (rt_sigreturn), the context comes from userspace, where a misaligned
frame could place ftop on a separate page.
Although the previous patch adds 16-byte alignment checks to reject
misaligned frames, probing ftop instead of eflags makes the code clearer
and avoids relying implicitly on alignment to cover the end of the
struct. Since sizeof(struct lbt_context) is much smaller than a page,
probing regs[0] and ftop covers the entire struct.

Antigravity assisted with code analysis, writing the reproducer,
and translating this commit message.

Fixes: bd3c5798484a ("LoongArch: Add Loongson Binary Translation (LBT) extension support")
Link: https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594
Cc: stable@vger.kernel.org
Signed-off-by: Haoyu Sun <shyliuli@aosc.io>
---
 arch/loongarch/kernel/signal.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/loongarch/kernel/signal.c b/arch/loongarch/kernel/signal.c
index 4ea6138c5..57231a4d5 100644
--- a/arch/loongarch/kernel/signal.c
+++ b/arch/loongarch/kernel/signal.c
@@ -597,7 +597,7 @@ static int protected_save_lbt_context(struct extctx_layout *extctx)
 	struct lbt_context __user *lbt_ctx =
 		(struct lbt_context *)get_ctx_through_ctxinfo(info);
 	uint64_t __user *regs	= (uint64_t *)&lbt_ctx->regs;
-	uint32_t __user *eflags	= (uint32_t *)&lbt_ctx->eflags;
+	uint32_t __user *ftop	= &lbt_ctx->ftop;
 
 	while (1) {
 		lock_lbt_owner();
@@ -617,7 +617,7 @@ static int protected_save_lbt_context(struct extctx_layout *extctx)
 		if (likely(!err))
 			break;
 		/* Touch the LBT context and try again */
-		err = __put_user(0, &regs[0]) | __put_user(0, eflags);
+		err = __put_user(0, &regs[0]) | __put_user(0, ftop);
 
 		if (err)
 			return err;
@@ -633,7 +633,7 @@ static int protected_restore_lbt_context(struct extctx_layout *extctx)
 	struct lbt_context __user *lbt_ctx =
 		(struct lbt_context *)get_ctx_through_ctxinfo(info);
 	uint64_t __user *regs	= (uint64_t *)&lbt_ctx->regs;
-	uint32_t __user *eflags	= (uint32_t *)&lbt_ctx->eflags;
+	uint32_t __user *ftop	= &lbt_ctx->ftop;
 
 	while (1) {
 		lock_lbt_owner();
@@ -650,7 +650,7 @@ static int protected_restore_lbt_context(struct extctx_layout *extctx)
 		if (likely(!err))
 			break;
 		/* Touch the LBT context and try again */
-		err = __get_user(tmp, &regs[0]) | __get_user(tmp, eflags);
+		err = __get_user(tmp, &regs[0]) | __get_user(tmp, ftop);
 
 		if (err)
 			return err;
-- 
2.56.0

