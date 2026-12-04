Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369453;
	b=mEu/gTYbweQUnl+oZSWFk+DPmzHVb75BV5vzmweR5C5yBUGplAK/z1jdXc1QJb/FWH+p
	 yjSVw7CqgihdAoTUXnjPOse264E+Jt+CU3hWILtRIs72qUACc1Gw4WtBLrvDW4Ro9xk8j
	 rVY6osjwtjMN7BWP7qe9EAn4K0ma7bZmJ9VWN2XO4eV4qTi1kstxZa7OMrRMey8jyoa/m
	 2yozCC9sekiLw0yQagbp8Zo9buUZT1K2+VM8JbYRwvfFqNkrpFDDYmP5xf32BfzRVwdJj
	 At0omri1xQ6LA90KBHSmP8+kKzTpQfGPDUJYSKTSC+GsYNDSA/kEAq/Xs2YLhnt7jjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369453;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=vkJ1/EwJIj8UidQsy6/rWvOkoGex6GZzEniRxdkV0OI=;
	b=0scLunKZxSGdPidzqa6CcukkfJ7JumXDzhp9xUlOs0R7uhIb59EzW3Ye0DKDarhe+mGG
	 AZ1aLIINyGTIbkXcMAEFyb0d087dCn2/kViCcpWLRSPyDKmDxJtVy4GPJ0N+EMkjftMZP
	 lLDq9i7PlMxvfd0jU5Mfn5HehIAm6IxYxbFwnAVWkASJiu5Ab85HHnFWpJXdEV2RvuEeX
	 yi/WNiuqwn1O82j4vksZnxV/kIXypOxxDWTly3rVqNl/WwsoxzT//bffCgfPiyBp8xOfd
	 +CjwDGLJ0PxzbmUF14BkPZxfofl5lHfejJwCPOY+le/GbyywWScj9ZirRssg7fqyNmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Xa/MQ/MT";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="/h9LTX8e";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BCD606A6BD
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 07:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BCD606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Xa/MQ/MT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/h9LTX8e
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vkJ1/EwJIj8UidQsy6/rWvOkoGex6GZzEniRxdkV0OI=;
	b=Xa/MQ/MTcu1irDtFfYkj2kGRUMsDQno0Fvm2hBN5PvC5NTCfu53xNl+bTYOlIS0b+QfxCh
	DK1JpNCIDZMvxkegVU15kfBCjvJ1vsLqcmKeOdClMgzjrqCTHkyGbP/CIIjPHNQCPvB3uF
	YpzQxBQZ8NGOaPhP30J4M/kDGjdvE6eSNYaVN6MEsoEeYLs6O9dJ2JdhNU80VHTEBM34C4
	6QOfP+NUsIjsm6BiPl4eSxSuU/46OBiGOhR6Yssc+s2JOcCIWbFhdicF3wphioxE7OuWEe
	uD3pydG9dWj9co17uK9C4l/aTc5QP23Qy50RsLbjq7AxOK9yhjV2NDOEYw+LSw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vkJ1/EwJIj8UidQsy6/rWvOkoGex6GZzEniRxdkV0OI=;
	b=/h9LTX8eIlmwezynPWXDF5P0VacnehDhFM8MIFklo3Vlw4geVbAv+vim1BodK1ZWRUBRHO
	IXrZALtMmcHXErBg==
Date: Fri, 04 Dec 2026 08:30:34 +0100
Subject: [PATCH 7/9] riscv: vdso: Directly include the generic vDSO
 implementations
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
Message-Id: <20261204-vdso-generic-include-v1-7-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=2070;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=Q3524/AxOzC7BFisMYWZaf6p2BnE65HaNi4U13abOqI=;
 b=ELHYcS1PbdTKNziwrdbqG19/JNLG9PtHA9woTAO6DhLs7JrS1ui49kl9kJznFAzQlEmLPrKjA
 hqLOJhlCN+hAegZIAMD46VePN4jIIhAc9tGKC7VyefcjmDeRapwr9rg
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/riscv/kernel/vdso/Makefile        | 10 ++--------
 arch/riscv/kernel/vdso/getrandom.c     |  2 ++
 arch/riscv/kernel/vdso/vgettimeofday.c |  2 ++
 3 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/arch/riscv/kernel/vdso/Makefile b/arch/riscv/kernel/vdso/Makefile
index c023046a3fd7..f9ce25984bff 100644
--- a/arch/riscv/kernel/vdso/Makefile
+++ b/arch/riscv/kernel/vdso/Makefile
@@ -44,14 +44,8 @@ asflags-y += $(CFI_FULL)
 
 ccflags-remove-y += $(CC_FLAGS_FTRACE) $(CC_FLAGS_SCS) $(CC_FLAGS_LTO)
 
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday.o += -fPIC -include $(c-gettimeofday-y)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_getrandom.o += -fPIC -include $(c-getrandom-y)
-endif
-
+CFLAGS_vgettimeofday.o += -fPIC
+CFLAGS_getrandom.o += -fPIC
 CFLAGS_hwprobe.o += -fPIC
 
 # Build rules
diff --git a/arch/riscv/kernel/vdso/getrandom.c b/arch/riscv/kernel/vdso/getrandom.c
index f21922e8cebd..05711a04f547 100644
--- a/arch/riscv/kernel/vdso/getrandom.c
+++ b/arch/riscv/kernel/vdso/getrandom.c
@@ -4,6 +4,8 @@
  */
 #include <linux/types.h>
 
+#include "../../../../lib/vdso/getrandom.c"
+
 ssize_t __vdso_getrandom(void *buffer, size_t len, unsigned int flags, void *opaque_state, size_t opaque_len)
 {
 	return __cvdso_getrandom(buffer, len, flags, opaque_state, opaque_len);
diff --git a/arch/riscv/kernel/vdso/vgettimeofday.c b/arch/riscv/kernel/vdso/vgettimeofday.c
index b35057802584..a7134b5aebd6 100644
--- a/arch/riscv/kernel/vdso/vgettimeofday.c
+++ b/arch/riscv/kernel/vdso/vgettimeofday.c
@@ -10,6 +10,8 @@
 #include <linux/types.h>
 #include <vdso/gettime.h>
 
+#include "../../../../lib/vdso/gettimeofday.c"
+
 int __vdso_clock_gettime(clockid_t clock, struct __kernel_timespec *ts)
 {
 	return __cvdso_clock_gettime(clock, ts);

-- 
2.56.1

