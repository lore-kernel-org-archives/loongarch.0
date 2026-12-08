Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698295;
	b=DLgdCTfM3i1+2CsuIdAqZCajkAsAj7rVOdVnkxxNIFFABHNDGXqD7cPmnRHGb3vIUplT
	 vkSW/hCeGYpcZQFz5LI00eirlzQ4jcfK6VqrM2J4TRvxD5Z3DCDnvNhfkDHcDJrV/5QKn
	 JdyjgApzyTprH+2aJbt5tSDZWrz3WW/lWoVE+1Of30gnHAo0/1jnodbzojhqm5JYIapN3
	 TPy4KWPPL6gpi0reYOKr+p6Cz4rFo5vYVpHzvKuUhNJAMWIk8sKaX6sxPpzrTLOuF+unL
	 7r5YUq3NYrRqzbO+0ijhNYwb4FaJQFJuzzAEj/Lxh8+vII9TnxDESJFL3SlXUyk/p7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
	b=gtAcRvm0RS+/00sPvF/KTHdkwrtJAO5y6HZ1B7tVlOM9Wnqks8TVvyw0hOVZe8v5PVG5
	 askHr8TBOGd6LA/l2V1NEpIiF+guNDMcSYWch0xNNIP69D8wzju4Yxjm/Hwyc1RreB0jq
	 pm66Jeul/zRC/S47jqiy66MvXLeimxvIFyeFGO4eF8TJPDkdKSmXKJKrhhfbs411KWQ9u
	 jtZDTAF562wLXCUSowCfnlikfkEmqGpRHV2TyoFgXESh09zBh3p/dWoHkNaMe70hT5HN4
	 FhnXXIxNvNDEyzsyPBW7gIYaoyoJk5JzQSifEhu5uBvIU0i5E4sbbtgXO7UIl3zqYdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0biOYz0r;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB36606A31D
	for <loongarch@lists.linux.dev>; Tue,  8 Dec 2026 02:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0biOYz0r
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so1230756a91.1
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 18:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698294; x=1797303094; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=0biOYz0rNo5Z6iagObSKuJi1tbv7GtUf5PX0ac0HZfVjyahYZQFofNft4ICh4+RxTF
         KmONgVidZQJtxSrfgB6Erj0v3fUuuGrBDXsYoifB34kdnFu31Kv83e675+G06Bf5HtJW
         GEc7i3cOkmj2fHOYU7yqk7Mxd5DdFddenIqV/XlfM+yg+svGo4vlSWrqW73MMvjTkZmh
         Ep3e02taRwiTiS9CleZMLAELIdtJ7yb8Oj3Y1b1xpdAOwhfo4m2+0r0lzXqnBUNqtDoD
         KTb7nIIpxKX5qg9W/R7jYCU9sg9WgGo9LRucS71LJNyOy95RxlJIYpTfVnjj+5d6aqcu
         Ywww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698294; x=1797303094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=RrEmkp8JKsiLeBck9hYuHEWz9EpJSl01+WykwMJt4qgGcssCCh2ZXfUk49ZHQgqOZ6
         za6VVNMsf4CxGo7rhnqyUL0D6c2gI7u3+17wKuUYM/+UibrA03iftu5x45DHxaQ/ZLbl
         AEuHD1oEurtUDVZlCejlFxhxvB+t4TWmGSnkv8EzqhwWnWPOXvLONcHP/HcFVU5R0SkQ
         RUvrNYPS1g3FoYDNVIrIFh+Kwv/wjhNaqYBBaheUE0iNvxFs7O1EuD99++O2SuSDsWsr
         dSI9cmVkzq9+r5RPmdzjf/vg2I6oWufUnp3yQUl5+cYsv0LkOwf4QDiGXO49eTUTuFBv
         7yUg==
X-Forwarded-Encrypted: i=1; AL+hErGU65jJ9pb+UPKgUm4VvukobfYv6aTXOhFsjgQiL/RNvpfKPMNKvsr1UPDC4KriMYXD5O2O+C1sS/8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHHgioFw6YClyoJOy14uX3JcMXQWTwAlCnMRFMeHDeSbNmaxyPr
	NjNn42S1Cfaqp/XjehDZja/iMbJdpGa3jOyuuN67tfKEOf9ed1G4nD8q
X-Gm-Gg: AZFdTZd5Re4QL0gp7e+trNqbozpIO2vnkBV4jNPmclXRUhO1zRW/Ne9Olb3EGh+mrau
	zEy1sLLMN2U6ILbT0q1gpw4VrlqwSxN5++Qd7XM8IrdWd6H4nm9bwcdvbmK7nxwXifJ9WMCaW/n
	fRPhJNlczwgHGj+HfStXsepMNXUbQZNJByRUqWKKx/JUdaklsINJD+cyKhItWXI9BQHJgP9uekc
	BeWOazCcqWj1wS1ftZAHPdkw49lMMzrzcT1lwz2xZaynyZsnq86NgopbS9/osyZQxhbMXyse4+Y
	rhWAxkG7BsHXpj/ydxyFTctoPWGTXBRsyWnZZPN5cgKmwsczy0YJo6Bqh3Oi9vDwe9avSmf53+R
	8K7JaMjARe1f7JuKWaDMbRcjrmAsbIvtWVTZUvd/DcpR+n6qmSPFme4yNx3Z7LyYs+xWzJrFicW
	UBh1mXQsNZ4B2bXQX0KbB08J5sSUmToVi1/b5tP9Mc25yFdH19UrfOkp0EKHy1t1YISNS5eTC+0
	hsbwD2+aNA4GM4TPdzP7QDy+QGw50erzC9Yxy8TEXhLHZjkVThmLylCFOyUyht7xdHbPJfovryh
	+rpsgK76qjfGZm58kfFE0PBg3k2/+rBpegD7oVNWbQ==
X-Received: by 2002:a17:90b:53ce:b0:3ad:eb15:aed9 with SMTP id 98e67ed59e1d1-3b5e0536f8bmr11213344a91.9.1796698294473;
        Mon, 07 Dec 2026 18:51:34 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.51.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:33 -0800 (PST)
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
Subject: [PATCH v11 8/8] crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF header
Date: Tue,  8 Dec 2026 10:49:32 +0800
Message-ID: <20261208024932.2843062-9-chenwandun1@gmail.com>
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

Reserve regions (for GPU, DSP, ...) carry no data useful for crash
analysis. Exclude MEMBLOCK_NODUMP regions from the vmcore ELF header to
reduce vmcore size and capture time. crash_should_skip_region() now also
returns true for MEMBLOCK_NODUMP.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
---
 kernel/crash_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 394a0bbcd01e..edb3947fc313 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,10 +283,10 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
-/* Exclude NOMAP regions from the vmcore. */
+/* Exclude NOMAP and NODUMP regions from the vmcore. */
 static bool crash_should_skip_region(struct memblock_region *reg)
 {
-	return memblock_is_nomap(reg);
+	return memblock_is_nomap(reg) || memblock_is_nodump(reg);
 }
 
 unsigned int __weak arch_get_system_nr_ranges(void)
-- 
2.43.0

