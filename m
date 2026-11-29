Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.182.119.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955282;
	b=f5W7yAVYzUJlzH7FNWjaT26wstJZF9cCmBMeuCNF1oB+v6+eCunVGZ7AxbrsWK/hQKuj
	 M/WmVFuQtg7vutyHsM4cqoPR2QIK9YT6NrxyxzOg77kQZhKag933y4jXssCNQ18NxXGw2
	 rxltdQZRxvz9pJSZapzr0/e81VEMDEx/WvK7N3f2R1015gb+5J2VC9sZJ0h5gRonnwYxp
	 IGWsNI+EiLssXgZ/QSe+KyVBDX/1Qai7hLsT5l8JbxDW0onphrnPsJpRj+mnz7ZVc7FRE
	 PReqCigYzLzuxH3+xNXEfKBN78O+MC+doUNh549V927eDAH0X2MlUt+/b9XhwR/IfMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955282;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Spamd-Result:X-Rspamd-Action;
	bh=+xTy4LQx+o6jXr0jgGZdg9068xyoJrT/fXGmNfN7Sjw=;
	b=GiomDVUctdywdCR979oNwh+IaMPAnKU9qBsroRIv54qj5EZW7H6MjDE0jUUgdEGIOflK
	 Hhx37UmmQhKzQ29g+g6d3VP9V/VpvBsI1sUFSUbGlBw3kRRTztL9wHFVtIEBhc5kXwVW/
	 8DTmmLREpqPR0vqTV9xBchmFCjnY9kOhpfnNSuB0cXRctnGshMQgwiC7eR8QzN8tQdu4P
	 lAEA//tUZF08Bj06f1652IHUR9wxz1C5uWvloMGeCxofvFm6vyqK9iUuHhPR6AYbFsD9y
	 0/fjLADJDOl/VFbbeLCWoBVhQZyBPxc4TM/vRCqTDNjvkvFBHxa3VtIJzWNdPdGcZxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aosc.io;
	spf=pass smtp.mailfrom=aosc.io;
	dkim=pass header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=bxWQgkpl;
	arc=none smtp.remote-ip=217.182.119.155
Received: from relay3.mymailcheap.com (relay3.mymailcheap.com [217.182.119.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26A7606A327
	for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 12:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C26A7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aosc.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aosc.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=bxWQgkpl
Received: from nf2.mymailcheap.com (nf2.mymailcheap.com [54.39.180.165])
	by relay3.mymailcheap.com (Postfix) with ESMTPS id CC450407D6;
	Sun, 29 Nov 2026 12:27:53 +0000 (UTC)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.38.223.107])
	by nf2.mymailcheap.com (Postfix) with ESMTPSA id E5C9440070;
	Sun, 29 Nov 2026 12:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aosc.io; s=default;
	t=1795955268; bh=+xTy4LQx+o6jXr0jgGZdg9068xyoJrT/fXGmNfN7Sjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bxWQgkplWBEvj5OFmWwm0Vc9v7JkkoWOh7Nn3q6IZPoaphadzLsFa7U0qqdPCbkP+
	 Wcy5NGBGhDrXABhIrvcFob6NXfTfK+85hccn8sUYSfrO6rrt6L+3/e1thYsOyT5SJ+
	 BEJRNB45v+QIgi7M0vn//Ax7Xf5b5Ndb26ZLkxC4=
Received: from aosc-loongarch (unknown [113.200.174.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by mail20.mymailcheap.com (Postfix) with ESMTPSA id 6D2C2E200A;
	Sun, 29 Nov 2026 12:27:46 +0000 (UTC)
From: Haoyu Sun <shyliuli@aosc.io>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	Hanlu Li <lihanlu@loongson.cn>,
	loongarch@lists.linux.dev,
	Haoyu Sun <shyliuli@aosc.io>
Subject: [PATCH v2 1/3] LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames
Date: Sun, 29 Nov 2026 20:27:26 +0800
Message-ID: <20261129122728.48472-2-shyliuli@aosc.io>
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
X-Rspamd-Queue-Id: E5C9440070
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

On LoongArch, get_sigframe() and extframe_alloc() align the rt_sigframe
and sctx_info records to 16 bytes, but the rt_sigreturn() path does not
check this alignment. However, the retry touch logic such as in
protected_restore_lbt_context() relies on this assumption, allowing
userspace to craft a misaligned signal context and trigger a soft lockup
in the kernel.

Follow arm64's approach and reject misaligned frames early with SIGSEGV:
check IS_ALIGNED(regs->regs[3], 16) in rt_sigreturn() and
IS_ALIGNED((unsigned long)info, 16) for every record in
parse_extcontext().

Antigravity assisted with code analysis, checking alignment handling
across architectures, writing the reproducer, and translating this
commit message.

Fixes: bd3c5798484a ("LoongArch: Add Loongson Binary Translation (LBT) extension support")
Suggested-by: Hanlu Li <lihanlu@loongson.cn>
Link: https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594
Cc: stable@vger.kernel.org
Signed-off-by: Haoyu Sun <shyliuli@aosc.io>
---
 arch/loongarch/kernel/signal.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/loongarch/kernel/signal.c b/arch/loongarch/kernel/signal.c
index d4151d2fb..4ea6138c5 100644
--- a/arch/loongarch/kernel/signal.c
+++ b/arch/loongarch/kernel/signal.c
@@ -700,6 +700,9 @@ static int parse_extcontext(struct sigcontext __user *sc, struct extctx_layout *
 	struct sctx_info __user *info = (struct sctx_info __user *)&sc->sc_extcontext;
 
 	while(1) {
+		if (!IS_ALIGNED((unsigned long)info, 16))
+			goto invalid;
+
 		err |= __get_user(magic, &info->magic);
 		err |= __get_user(size, &info->size);
 		if (err)
@@ -907,6 +910,11 @@ SYSCALL_DEFINE0(rt_sigreturn)
 	struct rt_sigframe __user *frame;
 
 	regs = current_pt_regs();
+
+	/* Signal frames are 16-byte aligned by get_sigframe(). */
+	if (!IS_ALIGNED(regs->regs[3], 16))
+		goto badframe;
+
 	frame = (struct rt_sigframe __user *)regs->regs[3];
 	if (!access_ok(frame, sizeof(*frame)))
 		goto badframe;
-- 
2.56.0

