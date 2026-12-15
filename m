Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344469;
	b=Ikid8zkMVGUAR8nnu+WuiGnHTxLOfldLuwCB6O0AE+Q2fBGLzx45gcmHFVZXhUOBopnL
	 sRDTuvSdTlgf6TLjJEeFhWbL5iZyoekOtG+cinmWdwsypDKAy4Xs+Jk9Fe+QMlHxLCRRn
	 CGy5+KPzZP3m/IONzBZLEzA+d7mKd0t64lr+7d6nZ51bULrv9ECkOxACoedp6EV6XWYro
	 xXQ4dpIrldAuwcOY8t/aFeBimHDXd2QPFmn8pyofMkcInEb6n18lqCnhVHKRvY4ddmfOO
	 yZeq5ayMuTOTTdoflKCAWTlq1w7jDAvHkP56RZFlz/t/uXnJ+HnGpvcibDP+l2YTbPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344469;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EWcRZhKhQu5o1aPhK6+YBxDVS33fjnpStAXcCWEpvl4=;
	b=RVIB25YxyaeAumNyTOzye+xs9tUkGXAemFUEMxIUfS78gg+3Y8uQ4ujo9R143NBGuy9f
	 N4ikF8Uc5EiDKAgh4t2jvmBHRf2xFQRkBqoENXVukI45xfNHMMS7lSMb1l1+moutIw2Qu
	 W11Bi1K2lgCAQKwNq25uGrM/nrqN2VjP7VjGzD+MmyOy6QQ2kZdqiKmvRakL0Wf+CVpPC
	 k3oTdgIZC0l0LOfVcKqXnv7mzYlJtTdFwJqWo/4St3vsyYyYXAR4+BOJpqzr1wqDaDgbJ
	 h5aZ/+NdAvS1wnLxpfQkbLFdqmU0/5py8B88toPvzHi7MY2NQvDvc9ulWWcLX7F4ibQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q2z2rprz;
	arc=none smtp.remote-ip=91.218.175.2
Received: from mta0.migadu.com (out-2.mta0.migadu.com [91.218.175.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE21606A322
	for <loongarch@lists.linux.dev>; Tue, 15 Dec 2026 14:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q2z2rprz
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=pmxWuISWsrJ9V8Xa4ga+31UiRpn2OdGOZrqC7q3qLKM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344467; v=1; x=1797949267;
 b=q2z2rprz9kx3UeUn70ysudbhLfkbsrsQymSF9glPWbNLRsk72lUyNN8YJYkSwjjWuK6ZICwm
 vBSf/XPvnWj4YF3tEWErUdVEbap4h/6vje7k8q8Nb11APrNNiJcwKIw5VFPaR9ahkRvvkFYHCvZ
 Ol7fbF6+dD+YXlKBy7nldO7g=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b8138abfe4895a50;
	Tue, 15 Dec 2026 14:21:06 +0000
X-Mizu-Trace-ID: b8138abfe4895a50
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
Subject: [PATCH v5 09/19] objtool/LoongArch: Enable inline alternative cloning for KLP
Date: Tue, 15 Dec 2026 06:19:06 -0800
Message-ID: <20261215141916.16384-10-dongtai.guo@linux.dev>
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

An ALTERNATIVE() emits its replacement instructions into a .subsection 1
placed after the patched function.  When objtool clones the function into
a livepatch module, clone_inline_alternatives() clones that replacement
block too, but only for architectures that define ARCH_HAS_INLINE_ALTS.

LoongArch uses the same .subsection layout as arm64, and its alternative
macros now mark the replacement with ANNOTATE_DATA_SPECIAL (see "LoongArch:
Mark special sections for KLP support").  Define ARCH_HAS_INLINE_ALTS so
the replacement is cloned; otherwise a livepatch for a function containing
an ALTERNATIVE() fails to build with "can't find new instruction".

Reproduced by building a livepatch for a function containing an
ALTERNATIVE() (the base-vmlinux test).
Link: https://lore.kernel.org/all/ak7QBSm3mmDlB-4u@redhat.com

Reported-by: Joe Lawrence <joe.lawrence@redhat.com>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/arch/loongarch/include/arch/elf.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/objtool/arch/loongarch/include/arch/elf.h b/tools/objtool/arch/loongarch/include/arch/elf.h
index f3df4d02fd85..a1b7a4deab4b 100644
--- a/tools/objtool/arch/loongarch/include/arch/elf.h
+++ b/tools/objtool/arch/loongarch/include/arch/elf.h
@@ -58,6 +58,7 @@
 #define R_TEXT32		R_LARCH_32_PCREL
 #define R_TEXT64		R_LARCH_32_PCREL
 
+#define ARCH_HAS_INLINE_ALTS	1
 #define ARCH_HAS_PAIRED_RELOCS	1
 #define ARCH_HAS_KLP_GOT_RELOCS	1
 
-- 
2.53.0

