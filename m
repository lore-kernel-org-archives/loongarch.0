Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698204;
	b=PlpWvJC8IP7NW5nzVmCuaDXYomwDeBVjQtcRhoyCcLkfQQEvjlQEBmVKRMYok48DeCmM
	 3UHWSx1aUgKd4JDsFw7GASLi6qteOHlRiEz6RfycbB0CWdDH/lmXgCwo7Rz0cnMDRogMJ
	 cjpa485Gg5dRWaPIhxCJY2LKKXL4jz5Y42vCZD65oxiWIYsUjflVR2TEcE3XzoLDr6eZ/
	 OgXNWxMIgRlFp9Lme0iHDOxLxd2vUIPjs2vgzkkYtwPjKBsSB6Rs/Vrd7jOlZoX7sdqAQ
	 P9xUGtDQSeCixXMkGrOv65+2nX09FRvlS9sbEP6wCFqzHt9qfZJa6UM+MZFaHFss+cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
	b=CSG03JA62CC1bM/GBCM6e/yuKKNMcpx0TWG0Unlp0TiMCLhUTkAZk5xV5/aonYHMktiw
	 py8wyqEXJ8svc1gsgu5qsN87FSvnR0zRl6FIm7phoz++6pu0ZiQRBXuTg3fw07/wkPnzb
	 LXLSxptVKXf5ZutcQAprfPgUOXsTyyv7UEUgIzU9fHcDXDEKdSd46b/AR6AmdWGx564/z
	 jjwKOlSSxYaJSP0+RMKowGuPQsgF27k9KPSRQ+tW6SD8On4RWHQMcOIzvtBEb4u62VOcq
	 WBurtuDh/lJPbgDwFxTtCzibJgZy9n2l9qZOyrdCvJpXkx7IVSQxpvQph+S0tBxsyEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9dji996;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB69A606A31D
	for <loongarch@lists.linux.dev>; Tue,  8 Dec 2026 02:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB69A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9dji996
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so1843355a91.1
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 18:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698203; x=1797303003; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
        b=X9dji996LAavtoRVVaG7PMy8CFjohoOpvdbwNl6tfnC4dSufdrp2I3QT2QU71fObk7
         gJDeyRAyNnmoTvWwXVoQawEJw5cew/f9T3pyiAf7amyJjDI5XAftVMKJ516+tuc/leKZ
         YCSllXi3k3xoqiww/nTekyIuV8jWynfpx+V4ENkkKo6t30K8dkaFAPoaAuOw+sNUI+WD
         sMMmGoyThAyFWxz49sJTQQZUtwtp2JERvOV9H4VO1t3FQ+N4N5s6JqpJ6G5aCIEiQxHk
         h6cyeR2S2wRWnxgCJtfhBBQoN5PpGvEe83g2NCvfa3TzmPWjtJO0vJcfbm+pUkuM2AvE
         CyuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698203; x=1797303003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
        b=M5/dYnS9osU2T9MkIMUVznxoGEYPU4g9oSuxxnywYq00fnf7MYYAISv3UyW8OUIu80
         Nl5Tjmv6T+Jm8rVpUHmrnuSYJTlSuy9/z31rjCWt938Wsv9JglqzOR6m5KIV+eaVcBqb
         TCK8GX9qsJjml26lxS4SylJZMBj2afkwihYtABI0dT8+wUIhO103rg0OfjsOO9poXQWy
         eY/xzgYgShhODTliuFc/WtiZqr5Olwkn7HJt6TWgaCg1wYcxf6OSyQrIHu9fCyLGECIy
         OTXlMzncqoRDaj2PMlOLMDwqAWuEHKlBO4tfpt5o5lenUBFjo8jpalvIl7RT8ihiPiuK
         pPPw==
X-Forwarded-Encrypted: i=1; AL+hErEOC7KWOjf5OnAATxVstpVGR92hGGPzbVNRS/jkMLmS4sp3w05toc7ey+tMOOQsAp/7VyXM69OeUKo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFPjbtJJIOxAD91eHfs9nyxApDS58OiqtPA6Mx4JNmloJAG5OdK
	Px+NFxO11C1M3Wg4rNrrrj2xBClX+r5INYxNh2H/NgRsBiL+qQdT0MparvmIQiAQk6U=
X-Gm-Gg: AZFdTZcIpQf+lDft2AoC/mU+jXtCteurvmyaFm1f2imL85eLTNqeUmc/4ydbojH/7ig
	/2nP4oy4+4iy2iAEEPoL4UHp6/pu6DA5UjhvfIG3FOdMLtEUmOcIM/v1JcGqVw9gr9lqSelMQvZ
	HdkWm4ufwrZZZZ7FzbfcqOR8vOsBTgrVdT/dsn/9KzLnXIi7YDOctQlJb1s7wFttnUuI54r+ryR
	5YDRsyoxm2b5BHc8qrmYAHLXcTDfj2UA5/3G5fVRP0ZLR7RTsEPpPn5v+uaNukT0L0PPkaE5r+I
	eNd2JfMjFgat5wz3iBJbtzs6wkuy1rzfa5PGauupVBZHwiMOszQMtj1HDU6iVB2NobyhdKFUc9A
	jKsd6ZMD70/VX9WxK2uEzA4DA93+0CnuKEL+UUupzkow2mtO+6r8J1gNKzYZ4N93xCsnHHKTmrU
	ww/eavzNapAmMA4LRiqTeXMouMl5riQF9XfFAzdO2Q5638JIlSCBo+hzX/W0DyVU09ZwDS2xHOt
	P/gmZqViWKAsiFTWHr2/sRhR7EI+iI9v7cLMtTeVKtezBz77sWaSVcm7FvlAieOJMyGg70h82Zf
	8+9IozlyBxiuUDgPCecZNU8q0cmtc3MusXwYw6Uykw==
X-Received: by 2002:a17:90b:56c6:b0:3ad:6090:a190 with SMTP id 98e67ed59e1d1-3b5e0694527mr11928192a91.41.1796698203227;
        Mon, 07 Dec 2026 18:50:03 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:02 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 1/8] riscv: build crash_mem ranges from memblock instead of resource tree
Date: Tue,  8 Dec 2026 10:49:25 +0800
Message-ID: <20261208024932.2843062-2-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

Replace walk_system_ram_res() with for_each_mem_range(). A later patch
introduces MEMBLOCK_NODUMP in memblock, the reserved-memory regions
marked with MEMBLOCK_NODUMP can be excluded from the vmcore by walking
memblock.

for_each_mem_range() iterates memblock.memory, which is freed after
init unless ARCH_KEEP_MEMBLOCK is selected. riscv needs ARCH_KEEP_MEMBLOCK
to filter reserved memory from the vmcore, so extend its condition
(ACPI || KEXEC) with CRASH_DUMP. arm64 and loongarch already select
ARCH_KEEP_MEMBLOCK unconditionally.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/riscv/Kconfig                     |  2 +-
 arch/riscv/kernel/machine_kexec_file.c | 31 ++++++++++----------------
 2 files changed, 13 insertions(+), 20 deletions(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff331..bd4e18b48083 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -60,7 +60,7 @@ config RISCV
 	select ARCH_HAS_UBSAN
 	select ARCH_HAS_VDSO_ARCH_DATA
 	select ARCH_HAVE_NMI_SAFE_CMPXCHG
-	select ARCH_KEEP_MEMBLOCK if ACPI || KEXEC
+	select ARCH_KEEP_MEMBLOCK if ACPI || KEXEC || CRASH_DUMP
 	select ARCH_MHP_MEMMAP_ON_MEMORY_ENABLE	if 64BIT && MMU
 	select ARCH_OPTIONAL_KERNEL_RWX if ARCH_HAS_STRICT_KERNEL_RWX
 	select ARCH_OPTIONAL_KERNEL_RWX_DEFAULT
diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
index 26cd2a8bd0cd..dad7f02365d3 100644
--- a/arch/riscv/kernel/machine_kexec_file.c
+++ b/arch/riscv/kernel/machine_kexec_file.c
@@ -37,39 +37,32 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 }
 
 #ifdef CONFIG_CRASH_DUMP
-static int get_nr_ram_ranges_callback(struct resource *res, void *arg)
-{
-	unsigned int *nr_ranges = arg;
-
-	(*nr_ranges)++;
-	return 0;
-}
-
 unsigned int arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
+	phys_addr_t start, end;
+	u64 i;
 
-	walk_system_ram_res(0, -1, &nr_ranges, get_nr_ram_ranges_callback);
+	for_each_mem_range(i, &start, &end)
+		nr_ranges++;
 
 	return nr_ranges;
 }
 
-static int prepare_elf64_ram_headers_callback(struct resource *res, void *arg)
+int arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	struct crash_mem *cmem = arg;
+	phys_addr_t start, end;
+	u64 i;
 
-	cmem->ranges[cmem->nr_ranges].start = res->start;
-	cmem->ranges[cmem->nr_ranges].end = res->end;
-	cmem->nr_ranges++;
+	for_each_mem_range(i, &start, &end) {
+		cmem->ranges[cmem->nr_ranges].start = start;
+		cmem->ranges[cmem->nr_ranges].end = end - 1;
+		cmem->nr_ranges++;
+	}
 
 	return 0;
 }
 
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	return walk_system_ram_res(0, -1, cmem, prepare_elf64_ram_headers_callback);
-}
-
 static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
 				 unsigned long cmdline_len)
 {
-- 
2.43.0

