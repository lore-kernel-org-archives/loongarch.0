Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369187;
	b=B0BZ0dPj0pdorn5oRJ5TpuXcfom2YHnDdK6Dch3tTHGgg00u/hepb3xJh36+tq9ArErt
	 m9WbD4CKKoopiRJmSztwVvXGtE7/xCVM7iktdU1lOAaB5S7mmlrzXdJGjKK4RDdUu8Lqa
	 UpXEBNOA9TP6aEPeswWKgmBNiRYEro/b9WLKrbMp289HpjWMDC/R2rRTmSAk0dhwNp6jk
	 RPahRYA28d05SuO6wwI83s+90kAS5bSRcmvx985YAmDHr7CNzezBbMAnywhTyzbqjPb+/
	 qDMTADkQaXTz0uIDPVe8VruGEgzn59xMEohYLwqLtqOLM9qyqXbhovJ2UDoFjEZBOew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369187;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=WJ6HfB3PA2cKnG8gYHzf6VuHym9xnlLfMYptA/7HeeY=;
	b=vOe9IxbqEVURquS64oaT+kjStGL3YgkZ9XbxLBkfDdOb4DVWqmbI/jxsvbCy+XAfopYW
	 r8DFyJX88xY2BzLYMqD2DXLhT+lzK6mpJj4gWVP0hzY6Q6i/xfZ8kwXuc+c933d73Yyi6
	 O7TGGRTpjVrfCLBqRKP3cxwDBcPxqJigtIB5nfOoovkFi6Lu7/+rTZl9WinBxwMOC8Q4o
	 TBV1lXdbpwoC9H+d7jYWiS9W4Zf57bDmw27+shgbwTw8LgN+PEKfEn6pUWI/mSelzrgAI
	 KXIUqM4ka3AvFIQHwDZ+9phlvnR/3CnGY6l8N4Q9LC6K37zaWLRaPzmTgyQesv69vfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OwqEsquH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uvBIECab;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B952606A687
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 07:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B952606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OwqEsquH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uvBIECab
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WJ6HfB3PA2cKnG8gYHzf6VuHym9xnlLfMYptA/7HeeY=;
	b=OwqEsquHVwMv+IG5YE818EeaOqGhl3j/wJJOZ7duWNRtEEMzCyyAU5o1u7p44kgE3M/KV0
	BFg25ahJcmX1T/plhIHWPu6mP79LPYGgt2aWDJkkoX+KzD1OHBPisFf1AxPgl7MF1M3iqN
	NMfEIu6thI9SteZDExYKnApxToNlneMKx2JxYbQfENxOUmiyKmAnKVcuQeG8RyQRF+Jtqc
	yXCqdMuaP11CqRsBIbHapJJHHmYx84IlDmLiTzFw2z5D0WuqQ0STEQzr+TepPt7aKRmGt2
	FBIKvrfryzlm/zZIV4Du1KtYQxR1wLP8aBscS8OQoBLrM2gMzelTbTFCWugdIA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WJ6HfB3PA2cKnG8gYHzf6VuHym9xnlLfMYptA/7HeeY=;
	b=uvBIECabIP6w1B0tbKFRAFscgFSWJf8wsqrEcWoRLy7rTxLs2G52DYx+4FPfxRAnCsLF9W
	7LK7e9gyaCR5R+DA==
Date: Fri, 04 Dec 2026 08:26:07 +0100
Subject: [PATCH 1/3] MIPS: vdso: Drop the include of asm/clocksource.h
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-vdso-asm-clocksource-v1-1-6fae836f286b@linutronix.de>
References: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
In-Reply-To: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369181; l=638;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=MHPPDGGVJpLEsrznQRM/BEAZGXldL5lY1EXw5Lwd44U=;
 b=gT3MA6tmqvmZLJXs935CEOvdIfqCrWsW1iVFeMC3DmOBmjo6AS0DKj9uzWd7j12CDNTHXaWIo
 4tnYbAyyBViDK1+LFw+Le6zfYKu5wr49U/GPo11fY1ikZLdu3QDdClD
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The inclusion is not necessary and the header will go away soon.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/mips/include/asm/vdso/gettimeofday.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/mips/include/asm/vdso/gettimeofday.h b/arch/mips/include/asm/vdso/gettimeofday.h
index 32d2d173fdc0..807cddd090ce 100644
--- a/arch/mips/include/asm/vdso/gettimeofday.h
+++ b/arch/mips/include/asm/vdso/gettimeofday.h
@@ -14,7 +14,6 @@
 #ifndef __ASSEMBLER__
 
 #include <asm/vdso/vdso.h>
-#include <asm/clocksource.h>
 #include <asm/unistd.h>
 #include <asm/vdso.h>
 

-- 
2.56.1

