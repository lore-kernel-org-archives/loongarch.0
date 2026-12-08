Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698243;
	b=jSQfU8cK2kTT1TL+MSy0RDroSzfSMOdDCJU39LAGfIoFbCK4gAnUZgOVBQNEas5Z78Ur
	 zfIS35CR6GnX5toC721Dh9nNlpXve7QYEvW7CT73m6m9wfiDlwI9L62ZUysEbBXMsi8dp
	 7i08wbJGf0twCRcTrxqiavuFX4lJ4/wyvQ+7MAIIKknaafNebDl/lQbymFrk+/+X8JhEn
	 v7lRP3jAu5ashFVvX4HA2J/sF2+57WzJifmdESXAj2IFfs0Bwvty8pcFLq7JW5Ka3TI+X
	 d6HtUJOJqQz+YEnvTDk2q1fMgB3QML84x4dQYxh4i90KKUKhSLAUh0cua1/cMfy/2nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
	b=3MRB4BaQg+v6qkNgwWnDZ1KRqdgb7rN27TfYJMwEi4nePI3tXCtaemAKdO40X2IhbGe5
	 iZY++Dxsf7+ggtXrTYvWeLKEb+UMpVjLH5CcfaWDpxLtb8BXTM9cwjkZoHvejPm3S+z5G
	 X7beDNmH7GT0O5mnYRNUBt8OSus7WKFELO/HjORaivkUW4DzoHHlrUZXi/uVxB5LjTNRO
	 /tyfuRfZb0Oaxc7UQbcWv0gcKZY6r6qkc0qNNuVNxLnIlSSmXmVBrA01ZaHefsJjEwW5f
	 9N0d3W735HmGsb+uzYQYueF1wE5/QmWhLFrSxSDnV86kJpOx+ANhNTk2nVYhIX3W+gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xt6D4Aj5;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638DD606A31D
	for <loongarch@lists.linux.dev>; Tue,  8 Dec 2026 02:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xt6D4Aj5
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so647525a91.0
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 18:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698242; x=1797303042; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=xt6D4Aj5Bqz+zgk3S0B4q4h4dgs9EXzse+rUG5RSTS+8WfFz4/JA2nv5bBy3C+7xJl
         J3AlavWGZym7MugKDZ4aJ+Ay2SicREs2pZ/QSdEO8XG68OYURk9bavnMHfMSHyjD+FxX
         uBHXGGZQ4xd8m4ncAgqQAkRRKQJ0IPfMS9ICotV5hnqAjsIsDrLp3cDS//ErdZk9ZmCM
         4zs1OyiUc97gs55agShzyivG2oS9gXZF8wX2Fp9JMHWtq8we7uHm7YrCqGlIeiO7azVZ
         jGAlUR2aKaR45ZE0VRMh6qNxJbj6DGTmuyMS/o1DwecBcnmHLMHkeqlBdMMnwmcO+i5/
         xAUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698242; x=1797303042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=T3GgcZrdlgsNonb5I8ftNZ7lEbOk4ptwDm49UCb5f5xtIHG2djjKH2Hu1PDv22JB4G
         a5SoEs5L2CCVpyftdEP6Y7Xd13zryHkFPU2JLhuqjHOnFDx+P46S8Jr50glX9CT4MojW
         kBr8NftnSaC7arsDZj3Np6Qc+x5A3jMlBKHeNPgsdSdK0yVWYpWTvN+XKbGdbU2lnzQj
         WPxGBK836NHJlk/o3GUAprEmX0gXYLkiTItF5KtO9fZzLIadNibTdDIohVOpCwI7nwlD
         KjfRR+Hy0RiDDoNdccTVFXim5o2dEBa85klDCRWY57ZFsxc0Zu8EP9A/RzOWkvh2E12H
         jDTA==
X-Forwarded-Encrypted: i=1; AL+hErGqMmMdJnrlrD6L+A8P1EXsCQsZ136EUSFXsm6KZJ96RrI1D3IVl2KLOVbmcCMIiuaTRFw58GmoCgw=@lists.linux.dev
X-Gm-Message-State: AB4q+uE7Yxug/jD8jnCTnzW3AKuScWpRtUY/X+vX7S9RveEFh+4su1gM
	GVUvAjFFoVawlHfRwcy5ohWf6fozsEA+RDRw+hjI8CwSzsCY90Y5JsBn
X-Gm-Gg: AZFdTZcAWPWgFmlfVni1T61OEzRBvAYk+mk22o2/JWRJ6HdgN7sbXh38Hfj4G3qI1tZ
	ijEeZQSn7VDpb40fNRuO21YbkdmkqZMnRlXm3EAwUmVOJ2OohnvH4WUN7AFVD7S40Vw4mIl7Hpa
	avzpDy4ia9XGQaWMrJfewuD695Lqf0g5H8I+YjtvZAqUJP8oH8Oy42v8vnzhMxT9wyQgQM8wbyl
	LKsZiQlQPHpJQGK6Q9unMx4ZhNOSA0g7HaU6L6/sRVkLyuOHZX1bCjIIdfYu4ZA42+mD4f2Wn8m
	QpwwIP98JjkShPm/nuJ3D4O2rkNIUCzh1vOM/ApFTo9d5gJlPYjydA3LNbBWl/U36gjyNYHChPa
	UyOcqek+JhKHpv/nez3D59UqcqVmBHWefQr4dM6CNrB6OHCTX15PALr2GA27tXk3xEbaeAgoZnu
	rvW6F9WirMquE2LeEH3R4z4My2z+wHQvFe139f5mvBh/tz1yI0kdX3nXR6XXM7o+Bji++tLB1+E
	EorBwTESOsfcr9zoDvO8TmxoQxRK6eL54TYckz4xksyFcmDb/rjyXXhMFc89NFU+TRAfpXminap
	ie+aEuvI4V+9N6Up4B2RKjQp3IOvFBbgKKHlA8g7ew==
X-Received: by 2002:a17:90b:4c86:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b5e066eeb5mr11000903a91.37.1796698241732;
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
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
Subject: [PATCH v11 4/8] crash_core: replace for_each_mem_range() with for_each_mem_region()
Date: Tue,  8 Dec 2026 10:49:28 +0800
Message-ID: <20261208024932.2843062-5-chenwandun1@gmail.com>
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

for_each_mem_range() skips MEMBLOCK_NOMAP regions implicitly. Switch the
weak defaults to for_each_mem_region(), which exposes struct
memblock_region and per-region flags, and filter NOMAP regions explicitly
via the new crash_should_skip_region() helper. This prepares for a
subsequent patch to extend the skip filter.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 kernel/crash_core.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 43c0bb0ddc8f..394a0bbcd01e 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,25 +283,34 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+/* Exclude NOMAP regions from the vmcore. */
+static bool crash_should_skip_region(struct memblock_region *reg)
+{
+	return memblock_is_nomap(reg);
+}
+
 unsigned int __weak arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end)
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
 		nr_ranges++;
+	}
 	return nr_ranges;
 }
 
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
+		cmem->ranges[cmem->nr_ranges].start = reg->base;
+		cmem->ranges[cmem->nr_ranges].end = reg->base + reg->size - 1;
 		cmem->nr_ranges++;
 	}
 	return 0;
-- 
2.43.0

