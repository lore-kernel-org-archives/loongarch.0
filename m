Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617559;
	b=Sr1TqOjJ8nwIEQ78Y2Zjf9O33XkF3sbTytWOxGCtvzUzhyu8B8/UtRP0NhbX3kgfa9i0
	 4GZfvaWkZCt3RxmFXAtQv6lt70DPN6koWbK8FarFkMMsgYgrK9VkRhiba03kh8Mx9r0h0
	 h9lzEHiqpW4GSfa031yWn+ppQTgGmm9Yozz0bNllbaMIW5AFKwAvv6kgrAFYOOkGMXD3C
	 hGnFqiENqp9sJzARtLBv9qk+a4yexmLBYj4JCHROVPqZ3tJ4otepbETyhjmMRKdFt4tM2
	 ZSksQE9FC6vvyGkq45BR3gnGgq8f70JSI7Kux7lBQfwNpTdabqKZ1sc+ry+9O0YxFUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JCVBhmyh4acBRB1A4mbWEtmhqGr0JH5gCOFrUkUTX3c=;
	b=UBSOQ76XEFyCKfuKP0/uBbPT+I35DiNmVXeQvHo5dbFuMdYxCHq0JUTMm7Kq4OlTR0vY
	 AFGBAJNyW9gcmS/Xl6Ss1FHTSBqI02XIMJNPWycTAg3FW/eS6OOoOvcTiGZNYVtGF8CGt
	 9fkIvdS0A5uxT0PoyHeHNmlnoPP2H8S+oB8WMy8rsuU1+jklU3xZiJTR6MtDn7OgUIOz4
	 cRk5KAh+hAxsR5P3wgn8aHEBj94z0Z+aWOKspqtc+dm9Pgag+F/4egFYG2jjXRLF8ywX4
	 6sojhiHBj4BTJxT8z7CmMn2ZfN7lSOhdGH/VzMyIqsY5z4u8iYr5iqwCB0+2wSbAr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMve3jGn;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287D4606A335
	for <loongarch@lists.linux.dev>; Wed, 30 Dec 2026 07:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 287D4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMve3jGn
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso60176675e9.3
        for <loongarch@lists.linux.dev>; Tue, 29 Dec 2026 23:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617556; x=1799222356; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JCVBhmyh4acBRB1A4mbWEtmhqGr0JH5gCOFrUkUTX3c=;
        b=DMve3jGn8wlOJz5uqvAyEE36HBUEIFm6Da64DXixCDNT3zhUecvb+OG6sZ3oxIsF8E
         Fn8vwTkENktCCaT2twxhh8LUI2qVFjq6GjftUihrtAPFZ/zFbp0/1e1Udli4GupSpgvv
         cuwy29Dq43XxAOOKg9NbdCGO7am6volY25kH+C6ev2Hr3AqkH2qA9ZqSe6Q3eeDP0Bbs
         7QWb4q+C209UKXl3No0+wo2IkOJSwqYt/moOT0NAh8U6B8dv7SdwGIu6gKBM8uePOcfa
         Gs1wWPbfViehcTh1OgLEyI0xrOtoFump/fhzQIxGjGTPlSlzE5b1P1QUnqCacyrXpXxf
         G+EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617556; x=1799222356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCVBhmyh4acBRB1A4mbWEtmhqGr0JH5gCOFrUkUTX3c=;
        b=S8FIBrULWIcBuEp8iP+9FfmhxTUj4DoWQM3sPNJ/hfsLwWR8FoMPrYZRNPUHAvz8Cd
         Fe6PUMihzqy7Tc8cBYyzKGZejzDWpp9wIqqoihqV4CqeHcJTl0ebjpxRYxZywogeL6Xp
         dmAvSVLsLke5lizfO7KZ3QGMsz1fF3a54CklXpvA7BiHOJognzHSBfOQWnZXN5sbUzpv
         MNRuTx3D7dmWD6oMQExNI+dFfHPfOxABfX3DAuO5VkNM41izReP4uk9e96lGvwG8pHma
         avKSjsdREkCYY/zx0J/7TgStWP/3Pknf6IAbTBAivvb33dnFeDf+zeTmlcb6AAWka1+3
         xu7A==
X-Forwarded-Encrypted: i=1; AL+hErFQmqnFVOR+GcYpqwsyehBMOne/VgCQ9u57uFHqFZZJ2VT1d4cs+GQ84aKh27NRuKCFnb/DrndYWkk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGAcRJ1OUPsqDFdOfoU+1wYqRpAptAVuah5QYw4/rVUzafSLRql
	N3cXVTOxD+7ysChgU3Z2iYPdfE9P2Iu1xNdPXDDEPyjgLJlChGNtT5bl
X-Gm-Gg: AZFdTZcnSU38lq6sNu3UGZQPQ4kcp3zXh3+Hkeg8YaT08BHg/Q9962n8tD+CGnTVUVx
	SHRAvjs46njedxH2x1V/Xh8VBJjYNUI/ncAwRK5wu4s4SJgx4BR5Ve9gJgsxPzJSxuCsWDKKbE4
	g3Uty8ECCITJbY7q6SFRDKHWqpawnS4EYjAg4j6g1BwDsA92RV/6Mqiyx4El785Ks8eDwCGJB/N
	+w6NOcNlZxXj/GfQIevV0KNAjkhlYY4az3Z+3iQFrLGTqnUDD/FxeGta3Lkrd/iV/PQsdQ+CRZu
	5bf4KD+wvq4upF/66f+xKwGmat3GWn9egCqW0XAYqgRehC8zei9URQkEMU/QQvVsiZQi+A0C7b7
	CW72/Er2NDkUNF0cTb1Mt5nZivArtIvian70QBYHi0V2CxFpHkws3Lsw2mBwebvXUABlewJz4sE
	p79Q7CxnUlmIMKhF4fG7BtAE22oICfeeaHE7/PQMyxTZMdjOTkppdutpZEx0pa5nGYyDqKwrziq
	Dy1Umu9Pd2bQ5C9tCwD1GZMOjaP7XpiRuYphpxlwPhqYdnzvRIk/dpxjV2jrQ5R+0aBIa6A+p68
	LeWVP0JlPnbgqegNo5gvXOJ6e2+tcYuzbXDyRjNJsnWPaoTMUbfuO7gFLHVzEMisu5XVwApv0Lk
	QGY9Rl1uYgA8ypv/Sbwt+LwdPDwSMa1B7yL5LHbUifIr/42bR1iPeoFczTlbCwFOL/pilI2lS84
	coO3m9WfiPtCVGJgddLiOvC80fwsREiGgAVBtYZp+R5AFWaWs32hUq0xBq00bletuYsvGEtPvxJ
	hA=
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr442824535e9.17.1798617556417;
        Tue, 29 Dec 2026 23:59:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-e431-c441-f47f-61a6.ipv6.o2.cz. [2a00:1028:8388:a84e:e431:c441:f47f:61a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm62188600f8f.24.2026.12.29.23.59.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:59:16 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] LoongArch: Sign extend the compare value in LL/SC loops
Date: Wed, 30 Dec 2026 08:59:12 +0100
Message-ID: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ll.w sign extends the value that it loads. The LL/SC loops compare it with
a 32-bit argument of the inline asm, but the compiler does not have to
sign extend that one. When it does not, a 32-bit cmpxchg() can return the
old value as if it had worked, although the new value was not stored.

Patch 1 fixes __cmpxchg(). Clang 23 generates such code there, for example
in the BPF interpreter. Patch 2 changes the other loops in the same way.
There I saw wrong code only in a small test.

Tested in QEMU. I compared random BPF programs in the interpreter and in
the JIT of a 6.18.68 kernel built with Clang 23. Some programs with a
32-bit BPF_CMPXCHG gave a different result, and with patch 1 none of them
does. The small test calls all the changed functions, with the headers of
6.18.68 and of 7.4. Built with GCC 16 or with Clang 23, it fails without
the patches and passes with them.

Josef Schlehofer (2):
  LoongArch: Sign extend the compare value in 32-bit cmpxchg()
  LoongArch: Sign extend the compare value in the other LL/SC loops

 arch/loongarch/include/asm/atomic.h  |  2 +-
 arch/loongarch/include/asm/cmpxchg.h | 12 ++++++++++--
 arch/loongarch/include/asm/futex.h   |  2 +-
 3 files changed, 12 insertions(+), 4 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)

