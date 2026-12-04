Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369450;
	b=sJzEMchbSefRVt/mskaIyU1Lsqq2DsP1elGjWe2mGmuWEJxvGaoNj2XYbThFwKTu7arr
	 ZERbdHtbgUU9L0b5etO7rzzH/W/ZOtG5A+He3hm3ob0NzSCI4OEGllwMi/DTyV4liC5pD
	 AJmsJYiPkcrpIY1mn5sS/PeJLLvw0cnJQCXUIAVQmCZ3luumGU/61+oBGkSWy3XESS3Ew
	 hrjPEM5h0PTIVFyjqztYq6NG4C9JdGW0p3XJRGQWPnWGMlD4ISvfBLl+yOz3q548A1rth
	 ZjX+YBw+v5LWXNdJoJgh2dAKg9bS9/rmvK3vwsNIPtdeIepPRSDhRvtl8hEgR5vZjgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369450;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=RNDLLKuKLdQNk5Xf7B3o/7BU7gcyIBEKNBgnkS8I6+U=;
	b=sdEK6c8PfXSTiXJ7mFZnrjJc7sN829DTzfiXHiKmE59WQwRGzvPlslQsLY4xqrW73HO4
	 DcNAXGIoRfgPQsxpb3PgkhYXqN+MtyWFwYfCYqFthIMJOmK2XdQxp/2RxAlQ/XAVnJ9G5
	 6iFf3Hod7bv6ZAPwcV7RvovZCqHfEkNXfQtvY7QH4ONXgl/LoSOKfrzpIIg3DuTfokyTP
	 9c9O+VCvZpmtqATjNi8Ub7UWztu48qiMZEkIvSGEnJj+HIsOlNtKFXq158JJKRJbtDAls
	 HWxI2WbqPBwOvv659aFF9+pgETt2b1gtjwtgNEuxnrQuTi1vO9kz1uQKJNsbAnBPutg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=U8zj+5Bv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2fAXk9qh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4F3606A32D
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 07:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=U8zj+5Bv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2fAXk9qh
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RNDLLKuKLdQNk5Xf7B3o/7BU7gcyIBEKNBgnkS8I6+U=;
	b=U8zj+5BvQsPpZP9hVXy5CFUPx8mYNQ2hRKp+Ev2Pge+KOrJeQkrNkIer/6PHYomdvJQYck
	cioi/5v8Ef/iPhZR1htYyzVF6oYNhWaBb4gJ/cXzHZ+cXVd5DY4dzRkYPmCtOsK3YHq7B7
	w0Vkmj773+DESRQsVnxtrR7ocfaiddqsrUd8fpcdsBTvwni+9rkRVzCg629P7yJ1c8bZQW
	3XinIj8nLg6x4Iim2kX8yjuQ4aTao5vFlkQiuq5sEpoDrD+gkuihxnnnG/ZHdlHA9XFXF4
	U+SjsH3FZz46IviRmFqLR56j/iW0g+7hSW7fWWreZsty5fLLrqwF2eryqLvKMw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RNDLLKuKLdQNk5Xf7B3o/7BU7gcyIBEKNBgnkS8I6+U=;
	b=2fAXk9qheEKyFNhsoikmbnFbZRSjGo88zzoFWGjCumrxQb1Bu2mCjT8dgYfxqkNciiBDrQ
	304l5LQ87Xu20RDg==
Date: Fri, 04 Dec 2026 08:30:28 +0100
Subject: [PATCH 1/9] csky/vdso: Remove all gettimeofday() remnants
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
Message-Id: <20261204-vdso-generic-include-v1-1-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=1166;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=P1bBpiVY/SEYbt+H7ZyVFUAWqX0Sm2B4mUcTfRXPTUs=;
 b=Voh8OOp7KZwfrG2/WkL1FQEysLk7Wf9RYNRDs+QiqmHzmIhX94uP61uksM0WxNS0DlisG+3by
 g+mWwXmMc1HCe+X/bBt6cY6OJJRuJvYyRjuEa8jBATI8Xjw2GqyCPel
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The CSKY vDSO does not support gettimeofday() anymore.

Remove the remaining, dead build integrations.

Fixes: cf12469600fe ("csky/vdso: Remove gettimeofday() and friends from VDSO")
Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/csky/kernel/vdso/Makefile | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/arch/csky/kernel/vdso/Makefile b/arch/csky/kernel/vdso/Makefile
index a3042287a070..77c70851318a 100644
--- a/arch/csky/kernel/vdso/Makefile
+++ b/arch/csky/kernel/vdso/Makefile
@@ -1,19 +1,12 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-# Include the generic Makefile to check the built vdso.
-include $(srctree)/lib/vdso/Makefile.include
-
 # Symbols present in the vdso
 vdso-syms  += rt_sigreturn
 
 # Files to link into the vdso
 obj-vdso = $(patsubst %, %.o, $(vdso-syms)) note.o
 
-ifneq ($(c-gettimeofday-y),)
-	CFLAGS_vgettimeofday.o += -include $(c-gettimeofday-y)
-endif
-
-ccflags-y := -fno-stack-protector -DBUILD_VDSO32
+ccflags-y := -fno-stack-protector
 
 # Build rules
 targets := $(obj-vdso) vdso.so vdso.so.dbg vdso.lds vdso-dummy.o

-- 
2.56.1

