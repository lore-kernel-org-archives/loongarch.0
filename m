Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633676;
	b=RVgq/4q7KVPBrM6nfEI/P9YQkvnxRfZNQKpm69X8ByCd4RC1sjQrlG1CJKgFor1ugQMU
	 JSlb2dMSYM9C7321jZrabCvFKyckUecp5mS6AelVLXd1qhl/6c41pQI+sY0Dw7UqcnD1f
	 0Sv/5zPPxxZ1btK1tH7XTcOg2fleHzkOAprTqFgZK5nTCNbjGrUvy6EZUSsHnVQp4E6cv
	 4yvDVLmxLrQmlhIZ/6EjmjhsEkLOoIhHpecnaleacWfmL+7CZH4YeCJ+gjRw3npJyf2fE
	 i8opAonB/3fvZ6gmirErzDqfQ7YmXAGyNmi8lneTdKoqd917f8rDxqcvicd8E+0YSJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633676;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	b=tPJlrYICmS2RdJKjIWZmnNk/NaIagSnwYce1xVRy20Gh4DEVCut6e4skE7oDtWuUGFfC
	 0zZ4Eqb5j4OT6S1DGa30CXXRv/Nn1KU0RH+Q8t4tkdIwkopgf9N/65tXerpqPvzyvoPqj
	 qd2vUxWpDWJPDtd9t09oy8OWAx2b+L3v/kHVk/b8gB4w4/QzZiCL8WTEjp+NMiVxZ/co1
	 pWlLHgc9Pq6yTXVhK1qmh+OOtBgYr36mICyWgSe0b+2JQcZo4YX3OywJtgz0ioCRZa0c2
	 Z1oePWak1SW1otxn6dHhn2AmC/dpDDbgisiabaEwZYGOz2ReeBiDAvy0qkntyxx5MDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TO0EmlOr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lAuJFsWC;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468CD606A326
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 08:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468CD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TO0EmlOr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lAuJFsWC
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	b=TO0EmlOrak7xp2MzOMrBSs5uZI/aTINyBiiD+53mSScOSlOiOnZBlL3EuhQEYG4UhDdg9K
	X5FTXidabP4yvjvg8ArbwVsRvzq6SJSihF6cXfymh7sGO+M3A582zUHUt1Vd3Im8RUVmfG
	TOHmCMH6GvrbUOwebRIr8fRlwvwOoufP/+JKzngbRsggk9CaRfjj0INrTYYkDQLGbXzvRi
	XsDBCjb1kRZScBnSjDl98DheevJR5B/5metZs3JPo35duVfXniOyEttBB1uDsM6ZY6HRhd
	+vXRkiO3WNc0aVBSp63FS6XXOjmIjIxkI+bo2Do57ojKg370KIaD8K3oq+28QQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	b=lAuJFsWCYoJZe2opg78Fhmu29zXt9hEIRfW3t1ePp9MpJbuQxgPZgNQrc+GUeihrEI/0le
	yzTfR+nn4I0rbkAA==
Date: Mon, 07 Dec 2026 09:54:21 +0100
Subject: [PATCH v2 2/4] x86/vdso: Drop the inclusion of
 asm/vdso/clocksource.h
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
Message-Id: <20261207-vdso-asm-clocksource-v2-2-b18f58d1758b@linutronix.de>
References: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
In-Reply-To: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=689;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=3RAP2xIRoMOitNJiQ/PWG0RPhPbv9zhUwuwhtnBbCFw=;
 b=/Sl09fz7Ij7VREMCHSkmyvRrhZWY6/dhWmvXLohFvGtOY75Lbe77pV1zRfL/z+uYAjM4qTWar
 MFmiLTBXRHpAQSuGQaNcfLH0m/NYUDpo4z8EDIiW+Pip4CWxDaZLgUJ
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The inclusion is not necessary.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
---
 arch/x86/include/asm/clocksource.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/x86/include/asm/clocksource.h b/arch/x86/include/asm/clocksource.h
index dc9dc7b3911a..70f0981d212c 100644
--- a/arch/x86/include/asm/clocksource.h
+++ b/arch/x86/include/asm/clocksource.h
@@ -4,8 +4,6 @@
 #ifndef _ASM_X86_CLOCKSOURCE_H
 #define _ASM_X86_CLOCKSOURCE_H
 
-#include <asm/vdso/clocksource.h>
-
 extern unsigned int vclocks_used;
 
 static inline bool vclock_was_used(int vclock)

-- 
2.56.1

