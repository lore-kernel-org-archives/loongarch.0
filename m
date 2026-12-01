Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120670;
	b=o3R5XT6IUGkEYjL7bkBUnBn5xusiw4JVQdOvrnJ79GkKzUNizvsEKObq3Ed0JfjLMYF7
	 wc9C30tos2FN8PHkKQ6dTdGU4ivDwp5JbG0/ef1u2JvTX43whRTTDNF1Tbpg+yo6dfMHc
	 /QpN43dG7caJvuCpdlQv/XxMRdRpVpyAiUhWh5zfQwVGtkoB5rbQlyzPmDj5dHWOqkP/r
	 DVkTVlMNsIPCeRDBQG27CmYNl94USf1l8PCw17BycDKW1z26bLIYanXNUvFsTy7snZxmU
	 mEe+vak40eW/JW7IG74arC0EUjgkqxY4M5PMMYPwC9nTupB5A14779p0QC+I3e/cW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120670;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=soUKR1JjLdJCDNSKYY+EbkfRroNmQ6tW1etLLc681/0=;
	b=HojHbNoncI89cPcNjAyUcyl7L/eA7ZtYBRTJTTbA49wtKNH8/uYG8Rqj4pzKkm9e2gF3
	 sEgfsoyINSVzJoIvaUpz/uCKMaRt+ogUA6G4n3QPAXYcGsGFEN2RGVlzjpqKjhUVB33OD
	 LbjeozkOMLVsfZTUZdPorF27h/FcORtP2PF7a9QaQCy20vkZG1fsOYjwi/TmYfNzk0HNf
	 FzjVLt545uczvGz+3wvQ0b7KAiqkOgZ6tth5pRUhNPXjT/ccWTYEyG92jMcU8RdJWRH3g
	 15X2ne3xEMIO0bsJ06WaBD28t9l574wAAT+AZGq1hGezt6sdiIZ0XBBu2ugw248fbaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=eWoCdkOh;
	arc=none smtp.remote-ip=115.124.28.125
Received: from out28-125.mail.aliyun.com (out28-125.mail.aliyun.com [115.124.28.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C838F606A6B5
	for <loongarch@lists.linux.dev>; Tue,  1 Dec 2026 10:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C838F606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=eWoCdkOh
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796120662; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=soUKR1JjLdJCDNSKYY+EbkfRroNmQ6tW1etLLc681/0=;
	b=eWoCdkOhnBf/hsEQTZ/mZPyDeYygLRC2KgiOR1i7o5G6uhGtbxdlFfpM8B9AVaWEHBUxJ1Z8n1txThLXXhZiGQ+74BrtjSFWs0Biwq+hv6tdv8F2/YMqjlws9aa91MpgCAc9PiGG8Mxn/ej2voFJcTsx4ZdyxmReResfmeyY/nY=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1174379|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.131173-0.0431628-0.825664;FP=18285211524196390114|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=19;RT=19;SR=0;TI=SMTPD_---.kE4ydHQ_1796120659;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kE4ydHQ_1796120659 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 18:24:20 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	x86@kernel.org
Cc: Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-arch@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 5/5] loongarch: Drop redundant internal header includes from the vDSO sources
Date: Tue,  1 Dec 2026 18:24:10 +0800
Message-ID: <20261201102410.44071-6-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201102410.44071-1-fangxy@xiaopeng.com>
References: <20261201102410.44071-1-fangxy@xiaopeng.com>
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

Patch 3 made the sanctioned headers self-contained via <vdso/types.h>,
so the direct <linux/types.h> includes in the loongarch vDSO sources
are dead weight: they are the only thing keeping the internal
<linux/types.h> -> <asm/...> -> bitsperlong chain alive inside these
vDSO translation units.

The vDSO Makefile already force-includes the sanctioned headers
(c-gettimeofday-y / c-getrandom-y), so dropping the includes brings
loongarch to the same shape as arm64, whose vDSO sources contain no
direct type includes at all.

Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Build-tested at this commit (= series tip): loongarch64 defconfig
cross-build (clang --target=loongarch64-linux-gnu) completes with 0
errors and still produces arch/loongarch/vdso/vdso.so(.dbg); the riscv
build was verified green in the same tree state.

 arch/loongarch/vdso/vgetrandom.c    | 1 -
 arch/loongarch/vdso/vgettimeofday.c | 1 -
 2 files changed, 2 deletions(-)

diff --git a/arch/loongarch/vdso/vgetrandom.c b/arch/loongarch/vdso/vgetrandom.c
index d5f258ac4a36..0940972669ed 100644
--- a/arch/loongarch/vdso/vgetrandom.c
+++ b/arch/loongarch/vdso/vgetrandom.c
@@ -2,7 +2,6 @@
 /*
  * Copyright (C) 2024 Xi Ruoyao <xry111@xry111.site>. All Rights Reserved.
  */
-#include <linux/types.h>
 
 ssize_t __vdso_getrandom(void *buffer, size_t len, unsigned int flags, void *opaque_state, size_t opaque_len)
 {
diff --git a/arch/loongarch/vdso/vgettimeofday.c b/arch/loongarch/vdso/vgettimeofday.c
index 0885c1f3a89d..8896d77bc66f 100644
--- a/arch/loongarch/vdso/vgettimeofday.c
+++ b/arch/loongarch/vdso/vgettimeofday.c
@@ -4,7 +4,6 @@
  *
  * Copyright (C) 2020-2022 Loongson Technology Corporation Limited
  */
-#include <linux/types.h>
 #include <vdso/gettime.h>
 
 int __vdso_clock_gettime(clockid_t clock, struct __kernel_timespec *ts)
-- 
2.50.1

