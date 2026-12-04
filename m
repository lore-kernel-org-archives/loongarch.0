Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369187;
	b=mzJ+H+iO7a22RYvBpLG93Cl/KZG6RAR7AFsEwzrRRYKG3CeWAkbfYz1jI//ubllqP8d8
	 KparLARjOgsgCNaKMg0RrUXQxruiYMKwOmqTUxhh+d2dN5krrsxLjeEKoR2kY3xE0nY94
	 QZ/eWcygvkwFyptFw9tlWW3w6FDcBl3tEy6wumJdzvB0JHkH3sXoaaMXUHFg73ZT8Iy3o
	 odw8f7LXy8suDVOZqi2dxGCeWQ3qqfnU+G5c5XafE2ewujRW7cwwqXVUNeUGkpo+0OlqU
	 FFatbg4HqDw5yfEH/orrS5rzTBrWcn/zt1pIA587OxPL3Oa8JUd4rS0yCDHDDU6RYzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369187;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=YyFA7fnjrVEp1z6qtqDG20aDZfDeFf4ySYCEtgX+9Dg=;
	b=isAMS5Disi18RlQtKNdwO/Gg2iCJm9P3HaMGNLmAq3/7TZH3uF2T7HkcR86pfqN8ZJp5
	 6yGJlKRiyz+4ZD7Vg1SDWSDLSNTkdVJizoF3AijA2CSQsK5JcwH7ECT3xhOZ+minFdnt5
	 OqUmwspXFP8lZ7q/2SPG0MKq/xhUmMAQ4QHfE5UPzYUWbZEhqzDQB4p64BZlwLon0Mh2f
	 JpKhxITFGC1GAIkeS2EMITKPTqU9e4jHTKg6Do9EMuwRokS48UvXnkZ4j6yrs/MaHwbXB
	 vM+GC/ahW5+0YeEB0ip09S7eEsfynVzSD8uq8GRXR56/5lwY9j8kONvA4InhYBwbsxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=IbnXwTgr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tRfluqQ4;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C06606A684
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 07:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C06606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=IbnXwTgr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tRfluqQ4
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YyFA7fnjrVEp1z6qtqDG20aDZfDeFf4ySYCEtgX+9Dg=;
	b=IbnXwTgrjIf6huwGG/iyv9hcmc+zXmtg/kd5AkMWehU9iUi9cTgTjtz4gem++3uL10+aHa
	3MmLgnlF8irMPlDV8E+vgkT8iEOp9ORx9d1bYvPPKh3S9mU11ta2yR+dcKpz7hnt8LxdY7
	7PGiLQ2lhp3keOTRU/9hyN8uVl63BkSMRYJfyNmn9BOpEgu22Tcbr3AMNntvsnxSIDdfiX
	t6ZL56wlyoZ9dzzgwPtq1SDD6mSNo5+A77QDDvMsfXQjltLAGcwflXuegUhoTFIV5c7nC3
	qAqHOca447Qy6qGWeYNNbHdcXbEi7n6dd/id3mbkriroOMYaDg4dZ3lYICdlIQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YyFA7fnjrVEp1z6qtqDG20aDZfDeFf4ySYCEtgX+9Dg=;
	b=tRfluqQ4D/1fTveGylFyA0fpnrnbstwlWnz2OXuA74u0VpgfXrBA/JaHCmygWurmqxoo0U
	S+t1STlsQvl034AQ==
Date: Fri, 04 Dec 2026 08:26:08 +0100
Subject: [PATCH 2/3] x86/vdso: Drop the include of asm/vdso/clocksource.h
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
Message-Id: <20261204-vdso-asm-clocksource-v1-2-6fae836f286b@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369181; l=626;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=tWqHvujf/eSmKDUhUIVHH9CHCj0pm51250vWUOWWIj0=;
 b=3sMONXsRh/v5k5OxmdDGshy2l6X37OE2x9ps4udXptSoMManO4AnK8mPDUiU/kIFMi87vqQZh
 LuYOw78xmwtCX8jwHwoo1CJatYJrFogNtqGJuBqEa1UwghDrSdOgGyt
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The inclusion is not necessary.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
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

