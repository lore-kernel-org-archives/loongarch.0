Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617560;
	b=Bfhv1VCEkAQFv9FhvujUokfxLIT1EaSzQUKcacAQdtXdGVJjhGNOmxxFapVinrm1Pb+H
	 xw7tZyk9yV/HLz4P84zUSnbs50lLMTRg0jYhOBZKCV2c+I8yvjGyQZcncpaXRjZiugpcc
	 ZRDbKT2WhEviVl+XJDmu7L5Xo4ycO28eTYo7IM47JwE6rvwQETIpRjOJ12OS9OsK9cWeC
	 S+rp0m2jR5NWxAYzz0BrBiMPDKLODqMj5RepCpe18g55zKuBmujYt+gz6A8Qz0eAps+ir
	 SfeqyqQcdW1stTQ5rYsqTy2w8iP3NZV9m4BEHSeCKlJ1TiRPT7V1buAUbgeB71FAywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oR+1MCP3F2+zDw3eQ25WhAwEikrv2aa54Ls+SKtTKh4=;
	b=0IvFJ5nwTYbtlwathSEYAvOdteQdAYiLfMk4z60EQCeaH+QmIoYGMcfqNAxTxjDHLAqY
	 SydL8zmFSwdqQktEzSqgOGbS5uLaFQ+RKZ6CyQh6IDrssgaFxYQ2CCB5DCwbWHZvv8h+X
	 8mqZtiE/xY/N+oNC5E31gFG3arWQ/J+jNdkDoNLSPIzCnYNW6mAbgRIMOhSsb7Gh8cFgO
	 s64HqX+hW2UJpbZ4xydnP6CVOLnBpkpyRbZgG8B1Fij4d+AtDV8kgEbGajuxhUPIhAU/j
	 n9KMqjomqtOxf4VL+pWbA/jrkErcNqZxjqoqai1C3+3NMl0FkLWh4gNeh9+Y1XbAAkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRHE0koP;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14C8606A692
	for <loongarch@lists.linux.dev>; Wed, 30 Dec 2026 07:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14C8606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRHE0koP
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso3791735f8f.3
        for <loongarch@lists.linux.dev>; Tue, 29 Dec 2026 23:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617558; x=1799222358; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oR+1MCP3F2+zDw3eQ25WhAwEikrv2aa54Ls+SKtTKh4=;
        b=MRHE0koP+Crp/s3NAN+wxtNHeLIA1IYqOeYGtDdp4CVOZZESe6tFj+7tkB7TcfKr59
         lQo0SIjxuHF3PKJO31/9ZXNl7ZbfJ34Mes7oc300HYQp2eFFn0kqo506qjSdrimFs095
         G3xmbr9A7fbIgXaNkUfAm3v7COyj+gcHgHKc7Kv8aUkFIVeKJ88ikatG9VQg6C4M7pLg
         xvym9jrpgsifxxjXq8hJUqPSKZwQgob088IT3dHoO6QMDiQyZNRIYg9dB+mYegoaQKZV
         GBAUBcklbWnc1DmR430tQiXIoQaNXNWp7oMLx/HO/mnPYSHCWBOGucGhPEshGvsSAzMU
         46WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617558; x=1799222358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oR+1MCP3F2+zDw3eQ25WhAwEikrv2aa54Ls+SKtTKh4=;
        b=TKlmXrDlh6lHUk91DKSUxN+RgLD4pr557ic0SRViYISuBs8lWIJdxzhAuoK8tc15e0
         8uoJjPn3O10fdPzSGT72g907Sk0u3ow1LwPpYQYDuQN/0H5iwFqmTb07uUKlG9cOyMj2
         wLrOCcQu8A+HZiWqS4PiebhSedJaRnvD9jr57E2apjE/zysM0eEkb/HByDWTHhmPxKvY
         sVOPhMZhmCfHBF3oCjVUjlJKPwFO6GnNptJI1fu2ElPmQ6k66IWevkDhGlugV72Pg4Dm
         p20MXLMQZrDYe8/+i4nzgMdICqoSZvbnWcqzaIU+kmuLwyIVbd0xWM9SDWV1bp5yCMcC
         JeCA==
X-Forwarded-Encrypted: i=1; AL+hErHFbbE9cDJzuwic0gPxOP2EQ8uiJfpD0smNPoMEflpLQxUDQP5aDQorS/iLyHBD/rxCyemN/jSTZDo=@lists.linux.dev
X-Gm-Message-State: AB4q+uES4wlZWopm+ijnfEPxV+Nf57EzUCwz6pW4AprYKQMYBJQ1/Urj
	5rPuFMFfa5AvESAYGrX713F2OeGKDVL2Swjv7qF0w2ECbEw6MWzgnfaG
X-Gm-Gg: AZFdTZe2c75bjiQyPSNq5P5jR9v0mYrS7O03xpbE0sC8ePRrMV3nYGqiExbyAm0GBIt
	o0zJEp2kg3kmtfnUOfkdoEOc+W8Qxtn+2FxaE8LTWEjZJ6QOS8VDXpFY1R1B7lbDraGYB0nv4dR
	5w4iIhdEwZPsUSFfRtWnqS4156sySRYQMDpbX5qPyKQFQvtGV0lxf+xA56InlFraxN2g7MS35Px
	IMZUM2abrHlKKL9Wkfm6yfjTT/n0EeOZ8c7EAD9xF9yLcE9TXbkn/E/Godqkk5JnjPX2Vb2hwho
	da4w+9fV8ko4iBN7RsYpH3TiQHRLiPO6LvBiicpFzd8m3T3JgCOiRWzqU7VLUDV99hr1B0mFIJX
	GrJlVBKhGFp4lIp5cvibDRWLExStMApPK5MI88Cl9nbi+0uzP3d/+4tuJQ/XVkMFM4mzYkfD6W2
	nxAO7tpdF4quhPwLpC5hen4N0YGDgjctb/2uP+1S0RQ1astokye2vmfCvjAJ1puXUXWxYhBNKfF
	H2KGGcaTxoii+EIFmtBBTgonf5Rzbs+QXlvuQOWVxxI+EprT1nFFJ0ubnAj1AbBu3HkSp24cTFj
	6VbFNxdpNXxDErtEWh5ba05WjIMY6GVFQg3uN1CFt5TyO9yAUe1zlKW9Hd1yq5krObaw92Ju1fl
	QQE3/Q/n3FntZjWffec9dVs0X9HxtJIy7ZaTZXlRy9kaF8T2ySLI0oUFgKQrRBdwmjruFO+t+i6
	XQoCPHRY7BWi0kuZPHNZpCZW0EkVYwklB6PzCcc0galSMs84BxLtINimlJkdKFiAKdrlYtSHDw9
	/I=
X-Received: by 2002:a05:6000:2282:b0:4f1:5b9e:926d with SMTP id ffacd0b85a97d-4f16a2e833emr12748108f8f.44.1798617558009;
        Tue, 29 Dec 2026 23:59:18 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-e431-c441-f47f-61a6.ipv6.o2.cz. [2a00:1028:8388:a84e:e431:c441:f47f:61a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm62188600f8f.24.2026.12.29.23.59.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:59:17 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	WANG Rui <wangrui@loongson.cn>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	loongarch@lists.linux.dev,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] LoongArch: Sign extend the compare value in the other LL/SC loops
Date: Wed, 30 Dec 2026 08:59:14 +0100
Message-ID: <20261230075914.58767-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
References: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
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

futex_atomic_cmpxchg_inatomic(), arch_atomic_fetch_add_unless() and
__cmpxchg_small() have the same problem. The compiler does not have to
sign extend the value that they compare with the result of ll.w.

For example, Clang 23 can generate wrong code for a cmpxchg() on a u8 in
the last byte of a word. The new value is then not stored when the old one
has the highest bit set. With GCC 16, arch_atomic_fetch_add_unless() can
add to a value that it should leave alone. I saw this only in a small
test, not in the kernels that I built.

RISC-V fixed futexes in the same way in commit 599c44cd21f4 ("riscv/futex:
sign extend compare value in atomic cmpxchg").

Fixes: 5b0b14e550a0 ("LoongArch: Add atomic/locking headers")
Fixes: 7153c3cbb5b9 ("LoongArch: Add misc common routines")
Fixes: 720dc7ab252b ("LoongArch: Add subword xchg/cmpxchg emulation")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/loongarch/include/asm/atomic.h  | 2 +-
 arch/loongarch/include/asm/cmpxchg.h | 6 +++++-
 arch/loongarch/include/asm/futex.h   | 2 +-
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/loongarch/include/asm/atomic.h b/arch/loongarch/include/asm/atomic.h
index 444b9ddcd004..27527385284b 100644
--- a/arch/loongarch/include/asm/atomic.h
+++ b/arch/loongarch/include/asm/atomic.h
@@ -60,7 +60,7 @@ static inline int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
 		"2:\n"
 		: [p]"=&r" (prev), [rc]"=&r" (rc),
 		  [c]"=ZB" (v->counter)
-		: [a]"r" (a), [u]"r" (u)
+		: [a]"r" (a), [u]"r" ((long)u)
 		: "memory");
 
 	return prev;
diff --git a/arch/loongarch/include/asm/cmpxchg.h b/arch/loongarch/include/asm/cmpxchg.h
index ca082c64c8df..f18e54fac731 100644
--- a/arch/loongarch/include/asm/cmpxchg.h
+++ b/arch/loongarch/include/asm/cmpxchg.h
@@ -167,6 +167,10 @@ static inline unsigned int __cmpxchg_small(volatile void *ptr, unsigned int old,
 	 */
 	ptr32 = (volatile u32 *)((unsigned long)ptr & ~0x3);
 
+	/*
+	 * ll.w sign extends the value and bne compares the whole registers,
+	 * so mask and old need to be sign extended too.
+	 */
 	asm volatile (
 	"1:	ll.w		%0, %3		\n"
 	"	and		%1, %0, %z4	\n"
@@ -180,7 +184,7 @@ static inline unsigned int __cmpxchg_small(volatile void *ptr, unsigned int old,
 	__WEAK_LLSC_MB
 	"3:					\n"
 	: "=&r" (old32), "=&r" (temp), "=ZC" (*ptr32)
-	: "ZC" (*ptr32), "Jr" (mask), "Jr" (old), "Jr" (new)
+	: "ZC" (*ptr32), "Jr" ((long)(s32)mask), "Jr" ((long)(s32)old), "Jr" (new)
 	: "memory");
 
 	return (old32 & mask) >> shift;
diff --git a/arch/loongarch/include/asm/futex.h b/arch/loongarch/include/asm/futex.h
index 042ca4448e4d..1fab382ac788 100644
--- a/arch/loongarch/include/asm/futex.h
+++ b/arch/loongarch/include/asm/futex.h
@@ -83,7 +83,7 @@ futex_atomic_cmpxchg_inatomic(u32 *uval, u32 __user *uaddr, u32 oldval, u32 newv
 	_ASM_EXTABLE_UACCESS_ERR(1b, 3b, %0)
 	_ASM_EXTABLE_UACCESS_ERR(2b, 3b, %0)
 	: "+r" (ret), "=&r" (val), "=ZC" (*uaddr)
-	: "ZC" (*uaddr), "Jr" (oldval), "Jr" (newval)
+	: "ZC" (*uaddr), "Jr" ((long)(s32)oldval), "Jr" (newval)
 	: "memory", "t0");
 
 	*uval = val;
-- 
2.54.0 (Apple Git-157)

