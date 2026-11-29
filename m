Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=151.80.165.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955281;
	b=y5DvDhARb+HbshiWN7h3TBOO1U0NSR0wlWh6fJtnqF+PqHuKtfYvYYo8B8cP8X3WluYa
	 YSZwNLIKXbujP6XEoAvbs9/NOISYcSDKSTToKbC14eLaf+voic1ALJI5NZsmxUIBqDksE
	 uHr9N0SSyc3H7ksazvKeqUIA2uSkgEzmu35+kPSY+dt2Nn4IBBUbg8tQZaEvUkGJRNgCN
	 NiwSNsNdON6Wz7o8DIxQ5SCkNOqEvP275SMCgrwJJCNU4fQBnKkS9P2uohw+4StcpgZ5W
	 cKNfIRFJ0k1DQucm+r/er+Q7AwWLPtQpXAQynfMWMeKMrWiPo19S0xNnqypwnQQW+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955281;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Spamd-Result:X-Rspamd-Action;
	bh=z16xqD56dgG1P+y9+KhdpiEM6FYTYKySbwPnpV0QOho=;
	b=yPV838/fWNbGlBf2i5iMfEG09OtCJ2TVWCj0v/BeQEpAH6NEpUw65kumuwMIQcHIH/2T
	 v5dBeDXEa4AxZkGA+KrrhGSLyPFR+h4QPo25qrqEMyHktY0SFszhPH8GKhsUZdE9gZOcX
	 WKb7b7EoNIvanVGLXZBXUsugp880nwJlxhVsIsrQ7Kv+Yku7mOQ7ASq6q5NYAmnOb0IP9
	 ivDp18jvKa68TMeexAbmA5C3C6LVrN2uySggYKOqYNq2WkxIBrGzF5flRVEyZuPT/GhGd
	 q8T4FUlrYDcSCVF73BddTrsYqAOtmip/A4OKhih00ja1AOLEnxff62Exx2zA1aUeWww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aosc.io;
	spf=pass smtp.mailfrom=aosc.io;
	dkim=pass header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b="hqwqXg/y";
	arc=none smtp.remote-ip=151.80.165.199
Received: from relay2.mymailcheap.com (relay2.mymailcheap.com [151.80.165.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60666606A31C
	for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 12:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60666606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aosc.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aosc.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=hqwqXg/y
Received: from nf2.mymailcheap.com (nf2.mymailcheap.com [54.39.180.165])
	by relay2.mymailcheap.com (Postfix) with ESMTPS id C87AC3E99B;
	Sun, 29 Nov 2026 12:27:58 +0000 (UTC)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.38.223.107])
	by nf2.mymailcheap.com (Postfix) with ESMTPSA id DB12840102;
	Sun, 29 Nov 2026 12:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aosc.io; s=default;
	t=1795955273; bh=z16xqD56dgG1P+y9+KhdpiEM6FYTYKySbwPnpV0QOho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hqwqXg/yfQ2YLX/RNREGC3vn6NvSXkLrXC7LaNXZTw/gUIOu9326Q1oQoV3IUvDVr
	 SExoXdW2VsWvO8ESvH8hTpU9R1UrUqsu2VKsnByPmkGY7k00xLB0AdI2GoUYl5W86z
	 pI4biwDgz3Tp5Vt4PqBuORkjl3ZjcxhIUvKaXEzI=
Received: from aosc-loongarch (unknown [113.200.174.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by mail20.mymailcheap.com (Postfix) with ESMTPSA id 7F0D0E2009;
	Sun, 29 Nov 2026 12:27:51 +0000 (UTC)
From: Haoyu Sun <shyliuli@aosc.io>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	Hanlu Li <lihanlu@loongson.cn>,
	loongarch@lists.linux.dev,
	Haoyu Sun <shyliuli@aosc.io>
Subject: [PATCH v2 3/3] LoongArch: Handle faults when saving and restoring FTOP
Date: Sun, 29 Nov 2026 20:27:28 +0800
Message-ID: <20261129122728.48472-4-shyliuli@aosc.io>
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
X-Rspamd-Server: nf2.mymailcheap.com
X-Rspamd-Queue-Id: DB12840102
X-Spamd-Result: default: False [1.20 / 10.00];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.10)[+mx:c];
	R_DKIM_ALLOW(-0.10)[aosc.io:s=default];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:16276,ipnet:51.38.0.0/16,country:FR];
	RCVD_COUNT_ONE(0.00)[1];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	R_DKIM_ALIGNED(0.00)[strict];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DMARC_POLICY_ALLOW(0.00)[aosc.io,quarantine];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	LOCAL_OUTBOUND(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[aosc.io:+]
X-Rspamd-Action: no action

From: Hanlu Li <lihanlu@loongson.cn>

Shyliuli reported a kernel oops in _save_ftop_context() during signal
delivery on a Loongson 3B6000. The FTOP store to the user signal frame
runs with page faults disabled and has no exception table entry. The
corresponding load on sigreturn has the same problem.

Use the existing EX macro for both accesses so the helpers return -EFAULT
to the signal code when the user access faults.

In a LoongArch KVM guest, a boot-time test observed -EFAULT from both
helpers. On the kernel with just the fix, all eight FTOP values were
saved and restored correctly across 64 signal deliveries.

OpenAI Codex assisted with the patch, testing and commit message.

Fixes: bd3c5798484a ("LoongArch: Add Loongson Binary Translation (LBT) extension support")
Reported-by: Haoyu Sun <shyliuli@aosc.io>
Closes: https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594
Link: https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594#issuecomment-7242272873
Cc: stable@vger.kernel.org
Signed-off-by: Hanlu Li <lihanlu@loongson.cn>
Signed-off-by: Haoyu Sun <shyliuli@aosc.io>
---
 arch/loongarch/kernel/lbt.S | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/loongarch/kernel/lbt.S b/arch/loongarch/kernel/lbt.S
index 71678912d..208abc829 100644
--- a/arch/loongarch/kernel/lbt.S
+++ b/arch/loongarch/kernel/lbt.S
@@ -118,7 +118,7 @@ EXPORT_SYMBOL_GPL(_restore_lbt_context)
  */
 SYM_FUNC_START(_save_ftop_context)
 	x86mftop	t1
-	st.w		t1, a0, 0
+	EX	st.w	t1, a0, 0
 	li.w		a0, 0			# success
 	jr		ra
 SYM_FUNC_END(_save_ftop_context)
@@ -128,7 +128,7 @@ EXPORT_SYMBOL_GPL(_save_ftop_context)
  * a0: ftop
  */
 SYM_FUNC_START(_restore_ftop_context)
-	ld.w		t1, a0, 0
+	EX	ld.w	t1, a0, 0
 	andi		t1, t1, 0x7
 	la.pcrel	a0, 1f
 	alsl.d		a0, t1, a0, 3
-- 
2.56.0

