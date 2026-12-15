Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344477;
	b=RAf8c23jaXBrR1UwEnt+1rM+BMe1TpybPgV0LwY2wy15UwO7+0MyYjHevhh4htxoN8Kz
	 zEEulesOGj4qvSasY0iHlGk1ndOwPIQpiLpKqi4XgO3tbF95insLf73NjRAauWij13NAX
	 ih54LWhHf2AfBZy5tRpPcxYLZplaExkI1MtBspt3wUSySRGOoXkoLVTmw/tYIeMZn+NPV
	 fHlb3pgQkoh2xERqCuEOuVZOAheOG7RMoc9ZsZZ18OBTiuA468AkTaBxwgpIa/8qE09py
	 pKvDaXXYqudva+6dQDkbPP8VNjmsHxo1j45i+p7JMfd2lUd993w5JnyjBvdTr6DESdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344477;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UJO9dD1W3C3pFqL9iSBCqZ3cmAzeCR6tpHERFNiOmRM=;
	b=TJ4Flmxr1UV8AHVKM78RjMiWxTorZoqhANVxo6SyZd7PO9HLJFehzr77WAU0IIOFq/GS
	 bBvpwvwvlKYEz6YOLO3jzaX7Ez6/9OwCTRCwkCg8a6y7GZeceSEU9OiFdpbUo8cy4wj78
	 E+RTFFJsJ5SGzZ4GRv7492AvhAB7+AapVgbQnmH5Q1uXBTOgAJu2wN1++gYBT4n9aLYaC
	 y3aCe7DeJdYVA8k2jcsaKHicaQeO1o+LRQbLcfLsFHGUC4z2ycfrbJW/bH1ZwwGLULs3F
	 18eKQ0jQ7L2EbID9+0LfA/q+gjlyiAjSlPB109o5en5xMaJM796D8gd6fkyY3IySX+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="azd8QU/A";
	arc=none smtp.remote-ip=91.218.175.13
Received: from mta0.migadu.com (out-13.mta0.migadu.com [91.218.175.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB15606A31F
	for <loongarch@lists.linux.dev>; Tue, 15 Dec 2026 14:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB15606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=azd8QU/A
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=AuUsJMmCKwY/P3wFgOOaxnCz0amJ1bzy0FQ14KN78CI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344474; v=1; x=1797949274;
 b=azd8QU/AuV/cdvSmj965T+v3HGB7N5I5ReA19XQj4OvwKEJXWnq8GsEgBdUGizgOEMpQZ7Vf
 4TpJpqPL0ZjSzlZV0Hbz+O3O/EkcBM//EztJS/H41BczM25mYaH8o6tfz9J8AXOgKMFJHwdf42V
 5ZVUoCL11p8OUVwnKz/I/wRc=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f8ad37cbb522772c;
	Tue, 15 Dec 2026 14:21:14 +0000
X-Mizu-Trace-ID: f8ad37cbb522772c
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
Subject: [PATCH v5 10/19] objtool/LoongArch: Add arch_alt_ignore_new_reloc()
Date: Tue, 15 Dec 2026 06:19:07 -0800
Message-ID: <20261215141916.16384-11-dongtai.guo@linux.dev>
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

Since commit f9aab77c454e ("objtool/klp: Ignore replacement offset of
empty x86 alternatives"), klp-diff calls arch_alt_ignore_new_reloc() for
each relocation of an .altinstructions entry it clones. x86 and arm64
define it, but LoongArch does not, so objtool fails to link when it is
built with klp support:

  klp-diff.c: undefined reference to `arch_alt_ignore_new_reloc'

LoongArch alternatives work like the x86 ones they were modelled on. An
alternative with an empty replacement, such as the second entry of

  ALTERNATIVE_2("orig", "repl", ft1, "", ft2)

still gets a relocation for its replacement offset, but the label it
points at is the end of the previous replacement. The value is only
ever used with a length of zero. Ignore that relocation, as x86 does,
so klp-diff skips it instead of converting it.

The offsets follow struct alt_instr: 12-byte entries with the
replacement offset at 4 and replacementlen at 11. No LoongArch
alternative has an empty replacement today, so this only matters once
one is added.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/arch/loongarch/special.c | 28 ++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/tools/objtool/arch/loongarch/special.c b/tools/objtool/arch/loongarch/special.c
index aba774109437..ad9ce70e1a4a 100644
--- a/tools/objtool/arch/loongarch/special.c
+++ b/tools/objtool/arch/loongarch/special.c
@@ -1,8 +1,36 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 #include <string.h>
+#include <arch/special.h>
 #include <objtool/special.h>
 #include <objtool/warn.h>
 
+/*
+ * As on x86, an alternative with an empty replacement, e.g. the second entry
+ * of
+ *
+ *   ALTERNATIVE_2("orig", "repl", ft1, "", ft2)
+ *
+ * still gets a relocation for its replacement offset, but the label it points
+ * at is the end of the previous replacement, which is also the beginning of
+ * the *next* entry's replacement.  The value is meaningless: it's only ever
+ * used with a length of zero.
+ */
+bool arch_alt_ignore_new_reloc(struct section *sec, unsigned long offset)
+{
+	unsigned long entry_off;
+
+	if (strcmp(sec->name, ".altinstructions"))
+		return false;
+
+	entry_off = offset - (offset % ALT_ENTRY_SIZE);
+
+	if (offset - entry_off != ALT_NEW_OFFSET)
+		return false;
+
+	return !*(unsigned char *)(sec->data->d_buf + entry_off +
+				   ALT_NEW_LEN_OFFSET);
+}
+
 bool arch_support_alt_relocation(struct special_alt *special_alt,
 				 struct instruction *insn,
 				 struct reloc *reloc)
-- 
2.53.0

