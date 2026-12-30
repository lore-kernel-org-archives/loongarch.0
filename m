Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617559;
	b=f9nEdHyDYQ+PTYX8EelAJJAuW8SGuqDpEByDekv1DYURa0I+3T/A2exvFAszO4sKQEkU
	 jurZb4Odyio2o7ElLjAfRXzltcQSfowzF0J6W0epFH8cVr/T/7dxdrPrDYWuewk7pAg1x
	 DwU2P6dIZdtRhu5PY7yZYWfpdFdcMm16+RqZk/wWLZol1mDpp56dnLvCYPFju/BBWwuXT
	 YBlvjP6G1Q6DM/debIO2NNv4Gi54sraf+dbZAJedN+iXCl2SO6s0u4xA2yzSK9GlWaGEU
	 nW+kabmn/8PPbpDeupGg3K8cyUOeeOHdL5HQ+uGSzJ7eMoLM/e/VfdiWn0jaICce0yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tcTTEdm30AoUHmO5tDxvaBFFvRldcsyLjYxAsnaGuFE=;
	b=k+Fb26SLlF+f5d/wlYYjUQuDQPL/L1urPrh/IUf18LzXvyBjnI/M9xRzxjrO4/CJwdgZ
	 1lkrbEXyAaEnuNhX6bVK8UhstVVO3s/ELwWhqg8fkUzTuEJOP+9E/eDm5Fxe9VegBD1qF
	 pltX3F76gl+mO3VJFRj/gqT+j4KKKgbfP9afGUcvAjQ8ROdtgDEqm0bURAy0ErQmkdMxu
	 Ly/frzR8twxJ6vvjVD02x3WNsQ1vJwIZiwkLZUqCstvoev8wCGc3wTNxliaKS5bN22zSn
	 M6RNQe8nCqaeOnPdQBp9+Iz+oJm6zL5ndjHZG8EezFXwSzzgWqi8nCYm04zU7a/tNXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGiwNbS4;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC962606A687
	for <loongarch@lists.linux.dev>; Wed, 30 Dec 2026 07:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC962606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGiwNbS4
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f1579078b9so3508614f8f.1
        for <loongarch@lists.linux.dev>; Tue, 29 Dec 2026 23:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617557; x=1799222357; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tcTTEdm30AoUHmO5tDxvaBFFvRldcsyLjYxAsnaGuFE=;
        b=IGiwNbS4w/eqywev/bAfmIccnWhUr/UuJb+z3TB4Xpwf9PpnlO1P7/7LXezEm9hbDh
         YO4mBbEKqdrwmCWvKJcnNidQ78CWOhmiVQnzEqzuw8aBRENv8nIRu24ZGiV54021hN12
         RX+s4vRe7GZoAndAPyOoHXuxyWVDXI9CkeFT3LKlnDfRSQ/y0o078wA1c4cmVr6nSt0P
         BuSmIyoFGy7ThAhjjxjJ5RUvbBcU/uC74HoarE/W0t7G+MjufTi1nBH88j9J8tjr2t/a
         hHUYQiTdZqxfqGI+4CtOO+BvQ+5XBFS+481NuMRkS2DEDz/6qzAP5CHPraEXf9scvivY
         dp1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617557; x=1799222357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tcTTEdm30AoUHmO5tDxvaBFFvRldcsyLjYxAsnaGuFE=;
        b=RjNU/bX8/ilaHOqyj8x5wUkprAy2PByTlAaOMbWkSWMvssZ5fwpueKpm/ACuX1eSBZ
         BS3AVDyC4ApFcUuyw7MCAGlrKCXhesYeyBORW+QFtSFLRMB11dX3qr5Q3VbqOP0pOLzP
         f9RwO/M6ipyoWuwMqLxsywA/Wyt9ku9kTL0VYtI9IonGrBBmPRp40GnXiHoIQtP8ygaD
         ZUq2hC1DXCPT8xZuUmNksVaEnijPse0CMbdJ0hci6ZpsMESBNG3wu4I0NjDmKnOOS8d3
         IAIYPOs4SHTFIJfx2UmOM64uSAX7xjHYDJydq4g7E6Uvn6vQQHfx3ZLLiB/4mshIxVwC
         5WXQ==
X-Forwarded-Encrypted: i=1; AL+hErHBcLIn9DEVV6kQim5rlTE/VpwMWlWJd4UTWlLAyz3/pjZTzl0s2tAw0IlM7AmhCf0z1hFSbITUTdc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFvM0dnHrDqgHJWRouXftcYHP4zFGN8UIkWVzdkA0EjfDs/gQu1
	rPcouFXHFZuEYDA1Ntwmtwo+Ma1OgKPcQ0mJus3Jan8VgH3TsNF++9E0
X-Gm-Gg: AZFdTZdM19r3xhgQaTzuKEI0l8Nps1zxwQe3dfWPocBuLh/u2VOxXC9Qy6laQxYQB4O
	6W1WalFuNkVx4IlEQubkdnOnWB2bp8cLZI7aPBfU3Q3rtAfCbmCi88RmAYSzsqVoH+P5dUL96QM
	fDYIWCL4qF9e3oNDaCTi/8zt1CUdLW+YEvMZFSNbwCOXhe9E4TQAN30SLT7JWU+bW7QZkPiM8af
	UZSdylJfxDtrEP3yVVTg8rhoapI9pq3F8PRvGitksnuS+jNI1RCQLS81LIWq/+rZE92ZO3KOIlJ
	3mNkTOxxyiZ1JoH04chHib7lp6qhl2KGfsSn/aFY+hkSv3z/gcN0/NntIIXV7Kot5h4WfGGB7ul
	rfL2dk82tHIyzyC3U9ryXcGvJbErnLBx3Ct/c9qrZu+KlgONDMiDr/KKuNmnnhOWP7BJV21iYEx
	UA4Jp1Dsn6bz2RKb3ERtaN+NiiWbNfE8PWj/QvV6330aK6CdXe6ST7cNcYJjqDJmvTdaXB0OS6K
	EI44E0Lr+hEoSggcjw/sF+J8Na85OQ9lwsOnPPX4Z6RRF9riOM6UwYkbmCxm76rqkmvAlVCahsQ
	1k79Y1SF7kJwOutQoUD91NeKsY2CbFF4wgoCClI5nTa3fp+4hSsucOJlTSOVlLQLvOI9oGUPwqG
	CyabBW3YW+yQ9tukZhpQK5OgPC13y7FrlpZkUJy2mALarrSHzITMwIunxPB3Njos05W/JecSLgR
	n6C8pCziyE8eR/ntD5l0iMdurzDEzqpl7c9vHBREq7EZ/KPME5kyHkpHK3D6j2GV0dPO3WAC6/R
	yg=
X-Received: by 2002:a5d:5f50:0:b0:4f1:5aa4:2c51 with SMTP id ffacd0b85a97d-4f15aa42f23mr22663889f8f.42.1798617557238;
        Tue, 29 Dec 2026 23:59:17 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-e431-c441-f47f-61a6.ipv6.o2.cz. [2a00:1028:8388:a84e:e431:c441:f47f:61a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm62188600f8f.24.2026.12.29.23.59.16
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
Subject: [PATCH 1/2] LoongArch: Sign extend the compare value in 32-bit cmpxchg()
Date: Wed, 30 Dec 2026 08:59:13 +0100
Message-ID: <20261230075914.58767-2-pepe.schlehofer@gmail.com>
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

ll.w sign extends the loaded value and bne compares the whole registers.
But the compiler does not have to sign extend a 32-bit argument of an
inline asm. Neither GCC 16 nor Clang 23 does it when the value is
truncated from a 64-bit register. When the upper half of the register
contains something else, cmpxchg() does not store the new value although
both values are the same. It still returns the old value, so the caller
thinks that it worked.

This happens in the BPF interpreter of a kernel built with Clang. A 32-bit
BPF_CMPXCHG never stores the new value there when the old one has the
highest bit set and the upper half of the register is zero.

Sign extend the value explicitly, as RISC-V does since commit 1898300abf35
("riscv/atomic: Do proper sign extension also for unsigned in
arch_cmpxchg").

Fixes: 5b0b14e550a0 ("LoongArch: Add atomic/locking headers")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/loongarch/include/asm/cmpxchg.h | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/loongarch/include/asm/cmpxchg.h b/arch/loongarch/include/asm/cmpxchg.h
index 909f9274fe71..ca082c64c8df 100644
--- a/arch/loongarch/include/asm/cmpxchg.h
+++ b/arch/loongarch/include/asm/cmpxchg.h
@@ -195,8 +195,12 @@ __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new, unsigned int
 		return __cmpxchg_small(ptr, old, new, size);
 
 	case 4:
+		/*
+		 * ll.w sign extends the value and bne compares the whole
+		 * registers, so old needs to be sign extended too.
+		 */
 		return __cmpxchg_asm("ll.w", "sc.w", (volatile u32 *)ptr,
-				     (u32)old, new);
+				     (long)(s32)old, new);
 
 	case 8:
 		return __cmpxchg_asm("ll.d", "sc.d", (volatile u64 *)ptr,
-- 
2.54.0 (Apple Git-157)

