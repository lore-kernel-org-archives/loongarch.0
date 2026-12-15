Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344517;
	b=zcHOvblQGful2M6Jmsqr0ILVhCXTSsHChOoSDFPxIvXaEqMtiCcoHq6bFJDBkOtycrqr
	 CGwzXLkt85Yxj8Zx4wE60xJNxqwIKikhx5kYtXGwT2tZm2uuYepCazVY/+LsnVaWPO2gc
	 9loXYW+FGkLRbYoP3tcSQPdU5IaiKrZG3p5BI4HgwiZnZkbryIoBHK9lskiU69s/+w/qg
	 67inYDYL9geAPCQwze0XahM8TZ6nEzMYSu/0jw1X4jUzx/WtTpzsvwUwwRMEbqw1QmVFn
	 2Scquunk1qFZJqsyGmghSNIDYqo/1i1R6yFiIymJleYqIKmGvfuu0Ota5qdaIqWa3dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344517;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uQZTiI/H0zZ6jHOaHv197ndM/avExgyXrmDEA9TRPQ0=;
	b=tuIKsxXpKtXZ5EPyZP8v555us1TdCJe/U8Iao4BQc3LhfLeo6j5BN1S5IOSKztu1bpq5
	 oZP4fWpOhVOJlpVepu429kWMBEIH1dcg9pYuN65LADq+V9cGtfFq9b+zERhJFui0O1ipl
	 3/va/+1Gv0app8CZhxo20QxuvwH6Nd8/5OKBvrOfdHPx0b+ijeX3svhhkbEk1cMucR24U
	 wGbSsX3TYKfn57Q8MiNI6OADufL+Ms3ozgkh+VEhhogCKEpU7KbdAhsos2qLvU4Y8SBw3
	 bOFH868XO1jJqwNH7dvASMVVwAJwcF1Pv2f3b5NYNcN/wNEgVAxJle2pYhdOTBWqz2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="T5/dYZ/p";
	arc=none smtp.remote-ip=91.218.175.64
Received: from mta0.migadu.com (out-64.mta0.migadu.com [91.218.175.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D41A606A31F
	for <loongarch@lists.linux.dev>; Tue, 15 Dec 2026 14:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D41A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T5/dYZ/p
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=B7wLLVhFKoxVkaN/aUepcOz0RA7x+SvhVBibnJOOXXk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344515; v=1; x=1797949315;
 b=T5/dYZ/pKkjbkJ5h4I+V5ZXUX2odnfUKreUBR916wm0yEi94j9jtVXRSWUoCW70dClIMUbFo
 xA36E2O2c4tTfWV9LICovt/iMF3y37B5u7AdWM80V0przAGxJ0mjtFJIQZcxI3G+aDWnQrJXYvS
 tYj28Xdmm/98rpvdTorAfPYU=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 46949177f848eac1;
	Tue, 15 Dec 2026 14:21:55 +0000
X-Mizu-Trace-ID: 46949177f848eac1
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
Subject: [PATCH v5 15/19] LoongArch: Fix EFI linking with -fdata-sections
Date: Tue, 15 Dec 2026 06:19:12 -0800
Message-ID: <20261215141916.16384-16-dongtai.guo@linux.dev>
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

When building with -fdata-sections, the .init.bss section gets split
up into a bunch of .init.bss.<var> sections.  Make sure they get linked
into .init.bss.

Co-developed-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 arch/loongarch/kernel/vmlinux.lds.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/loongarch/kernel/vmlinux.lds.S b/arch/loongarch/kernel/vmlinux.lds.S
index ce097e25881f..6ce88233e190 100644
--- a/arch/loongarch/kernel/vmlinux.lds.S
+++ b/arch/loongarch/kernel/vmlinux.lds.S
@@ -96,7 +96,7 @@ SECTIONS
 #endif
 
 	.init.bss : {
-		*(.init.bss)
+		*(.init.bss .init.bss.*)	/* from the EFI stub */
 	}
 	. = ALIGN(PECOFF_SEGMENT_ALIGN);
 	__initdata_end = .;
-- 
2.53.0

