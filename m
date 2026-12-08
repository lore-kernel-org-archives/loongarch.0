Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698269;
	b=wtT0TIWsuSFFLRfZ48bNJpdOUaM49IPR7QyyoZvkT1rs4XaPjYlXYDRibggNBb8cn7G3
	 WDSg/KgnSzMrPZIICK1btkDiaXBi1F7PTBRlCWZ78hUoxqIMX+W8M9JT6eiEMw06/MUZd
	 zb9dV20ZnLX8zKxAxnYYsKqFSHI9Gh/NOPvishCH6jzkjLuw+wK7obbi/zXMn0PrW4+qa
	 GLKIE7Qzi4HDVaIWUJ98XyJVollAEC4l+nJM+oCohM/vqGn5BFCpkESJOU2lokuRbrBcu
	 eyA6m8nFx3X/yrTcrNLSuccsbcI2tnBv1ff0ugRvyln6QPOAGd5oOM6vxsvMGh/V3MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
	b=frCC5FEeCAdCsV4VjNmmLW6K6eEG2ppdVPbd93SkZXWB+4AyfU7wL8N8NrIrpaRxrS29
	 sO4Wru0iaa5UND4wKeOC0iNFvkYk2UCnFMCaCuc2UvW41kU84Hch6kNZfP/Tzu654ARt5
	 f2i8tM8IGBjoiZN7c4zS0UmQKs8E63b1rPEMj5WelGvecOnQvq8nNy//G9JoZ00cC7Q5t
	 zEbNviDEI1Eb6aKxj9P+OM62tg2ay20c+pbU0u41drNLKyyrAFmrA4/OzzX7Al3IyVNRO
	 e0ubZsllJZzaukwkKTd0kM6tuIjaa51gu9GnNE6clfxNhST0kxYz9oBPM5UalMgEUDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SliA11LS;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7F4606A32D
	for <loongarch@lists.linux.dev>; Tue,  8 Dec 2026 02:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF7F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SliA11LS
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so982006a91.1
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 18:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698268; x=1797303068; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=SliA11LSZUnoj/5rgKie0iBp7ZkI8RsxCjjJXU5LrCeG+/GUnEgl7OhYJgUULmn9/9
         ulFpHc6AUryRvRnilgfFJqdjY3AYY7zldOJiHk/HtUbfpL1qV7iQbm6fMrHqXHv6a1xe
         rPKyHKkxhCit4I6ZUIwpvuDy2ap3NWP8MSzwXTHAjEAs2QSm4fKNQ8jrqbRsGVd/q215
         kEmhkIdU3AhTq/SdQptUrpJqvL+4R5ujUaxi1QhiHBk72fz9+53GSsB/oM5U2rLtfrdw
         paZITxlb7Y3l2cktcfNwPiKufXglTBWjuQFtcaobLgVIIHr9Io2sm0opBrJIgGM7Tpq8
         oPug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698268; x=1797303068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=v7onuZRk2JL8o8b5GLrD1clvZECa42HHC1Wdx/2DZAOvDJkqjyMYJPzSE6RNA8CKr/
         Rx3AgTiHlgy6lpMlqVkx2JnjgxhVqJANgo5STVSmOogwej5mV9xNCeEIWWjuSlfaFoTT
         WbAMrhWGKr/hmhHtA1u5S0lzgmyKaelapeoTiDP/zznDAlXVzCVUI7vGCo012S97zQLK
         /V5IaOziY6lhjqjcOJojoA4viL5TZJch+Llvry0EY9uxbKT9AC5eu1T9PDEUB4rEKyu0
         k5ecxdTgCHnkvPpa7Y/wP4gpSKP5TFemNmmQpcV0jOlREixjiICY5qE/wgfP/fNeq2Du
         PdMg==
X-Forwarded-Encrypted: i=1; AL+hErEKWv64pcgq27ggQQq4sYr32ccrHxVXzoFGOqdMg+qKqhHn24pMhbUtk2lV/7jvD7qBiKIg2t62ZZ0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGD4r79pedFMIcdnQMb25hQ7KkDYxlgWUb4E7RULeIxJ+8Aj24G
	2tegL5E9Vu+TIctSbamHoPs//sE8J2emQkMg8lDjrlhZpbqItJhrvlFg
X-Gm-Gg: AZFdTZftSFoBYHKvcJ48AaKIEecHsROYhfFnYhYDjli0GUZPFi1f5giLIcCh7xIiKVn
	Aij298l32I5uAyLvkGXCCfnSwZd2mYaWBw6sHIrUm0vKk/kkiv6Tp8S1wsyFqxTVy5SaMcqM2US
	rySO0N6aTrD6T8loUe+ylJ0Plb9dfs5/680tPwo5Q6fs1JiSWqZQCNxpeAnA3rIy4xMcDAdAlqU
	YWd0A4DkwpFeSQQV326ue3drQjOOVuo2T1sz9V6v88cM8Lkp4xx+SKUxd++pGXJUWuJgvDKLTn5
	+KIROR71xi34iv+nDvC7FvQ2bkBZx0Wfc2bc1JTPmBnlIq3mt6z9+tVhMb2HddIzwq8TezrAPRQ
	TaG3AZnKg4klWzcJJAmZDNQUqaBLFixlyciwHwtTd+XNa0OmrDg1/ZlNetCbT/H64ivwrI1XEyu
	CPtAzvc8+aM/FFdL22ihSSinNl36QTfbB1gaJuqB+oklI9bHhodYgqK9Da4Ufl+jGTABiZSlAbO
	REfVE1IYBNDgnHwK0aFHkTP/AlZOe/tt39HtnUz8/XaWzD42Wpqm/9WUjGo/F86zSt3Whpv5ed3
	Vc9DpphwA6iQwCBzmd/LNAZ9AZf8/K232xM1DlIzSw==
X-Received: by 2002:a17:90a:da83:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b5e054c1d3mr10564285a91.7.1796698268356;
        Mon, 07 Dec 2026 18:51:08 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:07 -0800 (PST)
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
Subject: [PATCH v11 6/8] of: reserved_mem: add dumpable flag to opt-in vmcore
Date: Tue,  8 Dec 2026 10:49:30 +0800
Message-ID: <20261208024932.2843062-7-chenwandun1@gmail.com>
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

Add a 'dumpable' flag to struct reserved_mem to decide whether a
reserved area should be included in the kdump vmcore. Non-dumpable
regions are later marked MEMBLOCK_NODUMP; the filtering itself happens
in memblock, keeping the arch kdump code independent of the DT API.

Most reserved regions are owned by devices and do not contain data
useful for kernel crash analysis, so dumpable default to false.
Reusable CMA regions are different: their pages are handed back to the
buddy allocator and may contain key data for crash analysis, so set
dumpable to true in rmem_cma_setup().

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 include/linux/of_reserved_mem.h | 1 +
 kernel/dma/contiguous.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/include/linux/of_reserved_mem.h b/include/linux/of_reserved_mem.h
index 7a940d1815b6..caac366bcb66 100644
--- a/include/linux/of_reserved_mem.h
+++ b/include/linux/of_reserved_mem.h
@@ -15,6 +15,7 @@ struct reserved_mem {
 	phys_addr_t			base;
 	phys_addr_t			size;
 	void				*priv;
+	bool				dumpable;
 };
 
 struct reserved_mem_ops {
diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 865d7cd2f0e1..ff92dfb09649 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -555,6 +555,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 		dma_contiguous_default_area = cma;
 
 	rmem->priv = cma;
+	rmem->dumpable = true;
 
 	pr_info("Reserved memory: created CMA memory pool at %pa, size %ld MiB\n",
 		&rmem->base, (unsigned long)rmem->size / SZ_1M);
-- 
2.43.0

