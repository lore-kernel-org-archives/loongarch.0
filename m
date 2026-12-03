Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282718;
	b=ZgIAXM7N2TnY9SJRujWNhTW1xnglgsIbv7up7w5Ck0j/g9DNzUsnByOHe2qsRvFnPg0H
	 l/KZl5027E5wniWUqDMX+pQttmIIUe1Dexo+u5rd5mfTlBLJ6wZyMbJw9JvEAnQ2xdKJf
	 f3BUQdBUajtLY+14hiEir0OidOGcUgdw+7mo9ZHboEfB7fnVMwqTWibuej5FjdQXbyPe9
	 dxrxYbMZrFRd32tZyOrsFjiuvBMAFNu7ahIZQlSy1DYCE5J4HZjSaQroWAPZwf9CFXSMF
	 Np2aCo0VmgzJTbw2vDGmllIadjX58vouwEDkhNEInrhqaaaZhDd3K8ol10ER2E6LYpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282718;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=9CiT0saYLk5r2i+6k8QTg9Bh/af42EKqVSIs/yFMW7o=;
	b=0rDwYuqzrLTXzoLpGemDiB52lZNCBTaVJw3E3Xs46VxuITInLkNqVuCMZ1BOUGEyR6Ie
	 8Jpco4YAePvXE+mjkV8lJheWp9yhTac98NEnsTXfN2v0d8guyElaaULvWn7sL/5uUb9tH
	 9NgrxdaaW2iJZS5AkUYYBlfCFAu/snNJIfynvkZu7fgrTQN6fCE2KUDBzeTiIIOeSOBXG
	 JlFatjqpvxZHFgfDxzVqjSnPkUzU5MDiAbZa7OEvEWbIEsakMfPVIX6Z4cjn8cImmwhfk
	 YpZ8YHuWdwefIsVwteb+NtW4YfsrAGQYDIZcPPEgkEC34/d2VCJnEjgDSivubHiyZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2hZDTnvD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TRPlVG4i;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2320B606A322
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 07:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2320B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2hZDTnvD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TRPlVG4i
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796282716;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9CiT0saYLk5r2i+6k8QTg9Bh/af42EKqVSIs/yFMW7o=;
	b=2hZDTnvDFssxNCE9Iz8N99T29eSIB4X4Cc1eKwH8lRyOVeuRXAu29p+npsVRx818fRJm5D
	KzY9AMruI1zca64M8ZUQP9DbkELv1n1a3HM/cZ2eNXrZmA7LgQvadaLN0/Jnic/VjXvhvc
	xT/CO7BNvhKcUko6CApLO3yNqCE3nMsm4C9QPpZLVCWG8YKV193NSXNCliTtDr/8l8bWFj
	p8BP0ws3j8Aj78AVLVJlwJ7Igwf9XNzFRQFOItkjHDpb3CJXwJOn192fbMi4qi9sMJvDS2
	Za6Q+eqMuWxJaIY+TgOfHYNK2zV6Ue8D9+BETSZxg9vPYpr9F8IqD+CDN5wNRg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796282716;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9CiT0saYLk5r2i+6k8QTg9Bh/af42EKqVSIs/yFMW7o=;
	b=TRPlVG4i1cmbKiPxUbc2gZjPhTuc+gfurj2WGaX0ejPieTRFUefbrsi6PLGNwFYTG1aOw8
	J7dTDIuD59arbUCQ==
Date: Thu, 03 Dec 2026 08:25:14 +0100
Subject: [PATCH] LoongArch: vDSO: Remove ifdeffery from vdso/gettimeofday.h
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
Message-Id: <20261203-vdso-generic-gettimeofday-loongarch-v1-1-f1bfde075888@linutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2NQQqDMBBFryKz7kCS2tr2KqWLkEzigM2URKQi3
 t3B1eMt3v8bNKpMDV7dBpUWbixFxV46CKMvmZCjOjjj7taZKy6xCWYqmgXlPPOXJEW/4iRSsq9
 hxFs/WGMfPppnAl36VUr8P1/en30/AMrRhQ91AAAA
X-Change-ID: 20261203-vdso-generic-gettimeofday-loongarch-5471018ad09f
To: Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>
Cc: loongarch@lists.linux.dev, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796282714; l=1313;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=sUmqZFfpF+11BwWalqR9yD+mnaPv97gNMSH2m5TzlUY=;
 b=UBlDP3236sFtHO5PF2/WLTr9w/pMFHBwPYreb9mr1aYXZEE1gvcxkKvWbbUu3+V0gqvi1rIzS
 FJLuKYqzoziBQFJKF3M8t2yymFBgdsWYHJVuOAEWF6FoXC29CqA9A5f
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The header is only ever used if CONFIG_GENERIC_GETTIMEOFDAY is enabled
and only from a C file.

Remove the unnecessary conditionals.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/loongarch/include/asm/vdso/gettimeofday.h | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/arch/loongarch/include/asm/vdso/gettimeofday.h b/arch/loongarch/include/asm/vdso/gettimeofday.h
index 18ba403e1ed9..dfd0600f0a7d 100644
--- a/arch/loongarch/include/asm/vdso/gettimeofday.h
+++ b/arch/loongarch/include/asm/vdso/gettimeofday.h
@@ -7,13 +7,9 @@
 #ifndef __ASM_VDSO_GETTIMEOFDAY_H
 #define __ASM_VDSO_GETTIMEOFDAY_H
 
-#ifndef __ASSEMBLER__
-
 #include <asm/unistd.h>
 #include <asm/vdso/vdso.h>
 
-#ifdef CONFIG_GENERIC_GETTIMEOFDAY
-
 #define VDSO_HAS_CLOCK_GETRES		1
 
 static __always_inline long gettimeofday_fallback(
@@ -85,8 +81,4 @@ static __always_inline u64 __arch_get_hw_counter(s32 clock_mode,
 	return count;
 }
 
-#endif /* CONFIG_GENERIC_GETTIMEOFDAY */
-
-#endif /* !__ASSEMBLER__ */
-
 #endif /* __ASM_VDSO_GETTIMEOFDAY_H */

---
base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
change-id: 20261203-vdso-generic-gettimeofday-loongarch-5471018ad09f

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>

