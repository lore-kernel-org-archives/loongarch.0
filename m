Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796398172;
	b=TtVkU0oKEU5LA1TirRhVHifZBQVSUrdS4unQcPh3vPkOQLScUR9/yIcxWkagMP2seEUf
	 AAu1FZWWqZJMbmx3U8c0UOzoetHOKZNMUkdxr2iAOSTMVb8DNv1E2273prSrYXwsIzc1B
	 yh7r/mgzcfjW8SSSMQuMq9+c7U9bBvmh03q6awX3ViHwwdEkXCnZ7nFiXY1envgQsje+g
	 jWsTnythOQts7pwcBBn0B2QdehUN1Dy6lmCSLfdomZz78Audu0L1roICDr6WwU63NrkiY
	 Pg+vZeoZR5m1EBCrlb8PJiR3txdC9HSX7LIuZCFvugXF24PrewtChQLnKzNGkRGrqpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398172;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hoFlmrsjRPfUj5Cn2epRTjGZYJ/qjQQKTCaTXHmnac0=;
	b=ix7phrSbpg3FU1N+gTxrHhEN7Rjs2ImDGqCE86o2zfPn0y4UhHLGQKoXVv6XUKjFCAw9
	 1imsutVAhT+5sXRXCrzkX1H/+apUIK1PNILwLeYhi9Ru0poMi8FW8GcxsZhCpv+N1BO8I
	 nnqdugIhyKuQHQZ4nbZ7G7zaqNeWeA0RVnSl4q4pQAUSG6G1URGgQMdlNLFXC9buSMngY
	 HvA/tMReAiFMxPKa6vGRKn+P6vInmQbRbHnhws3L13xAsp8T9UP+8F8GRHSSrPdIVDR0E
	 nUs7Lsz/JiJyT4HcbRBHkcThV4rr8glcnP0ZDbL3btvYgb7say0RT6IIKO2pi3Db8OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxhugjnO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE60606A684;
	Fri,  4 Dec 2026 15:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxhugjnO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398172;
	b=M8hBs1ljQLMCGg6KFAVw3WHwEDmM+Ue2G3LEFANV7vxN2k7dcLOd0TG5Fg5Xj/G+HFhE
	 VjYjwjPINMY8Vd5sWv9KBcfjgiAEhCbG9Q9vxtUB4gayNwO82fVRdXGWyJCpqsi7dfmfA
	 Ai1HAcA34d7prgoBtZsgiiBFKgbPgZ9X3F1zfCVc2j51s/+fkmEH3O15RioODbPsbYNB6
	 JDkrOJnyBfAvTqLy034o0qfoHqzBHl5gMa8RmmTiu8x0eoGYFj+YbGzW4BAxZS3bN/F7A
	 hR4Bu+3MKhOufwoxxWV5ACGkOHziCObDLvL5BjbBALNNPuvONvgGbz5mV3GcU5zBL5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hoFlmrsjRPfUj5Cn2epRTjGZYJ/qjQQKTCaTXHmnac0=;
	b=Co/6Av0wXBysLLspCkPh7yPRgorAd21vh371kWR6xjyvLWX4Dk45+zDGYtlIKHZBWkj9
	 H7MJlSaj6EYXQm64+uW4sWbC4aeakdydSB4KrAnWmjON4ne2NiX4aDWSf2zqGihRTkpAo
	 DVbJkItz7QUQw6nea50vxLZX/cb1+FpPKlKhs6MAadyagagxqYHnJ2yoJS4Vtqjn90Mzi
	 Lks4CZp6mYdhqYqGGwynjMWstPNGzZaNUH0gsLSjPQOQpo+p4XLD93Oy7hQQNReTi7Hgk
	 vWCJ7Xkd+fv3B+kRoc/YMw+WkVYSDOreBnplytM3hydP1lGhNst+E5i+qLJGUf4/QYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D5881F00A05;
	Fri,  4 Dec 2026 15:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398172;
	bh=hoFlmrsjRPfUj5Cn2epRTjGZYJ/qjQQKTCaTXHmnac0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IxhugjnOiDOU9O7HIuk0k1B7Sk03XYIu5SrrfEXMFdSBqKru/P8nOh80UlmX8/cq0
	 HxmNnLDduVubcDoGQmiRK+6mF9hDsorALwyrYmjp5LPGVYw2TNPpTzhNx3s8nuKvzx
	 duZcj/+3kaz4EQLrpbitFAoyGZb+SX9LbSpu2ywEtOptapYhH3xSg3JSttE4B/tyyR
	 R4J44fb0xPQhYHPIp2Tr24pcH6Xg+gRzpDGqljpPE/eOlld+4Xg1RdWgCQ5BIK42Pc
	 6BCkIegwZeOdi3Ygll/XgNVStTfaXddW28S4oI+xuQ/UbzIXjhcAIXxk09aSa8HX2L
	 o+Rv3ZAzh6W2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B67F4DBA9;
	Fri,  4 Dec 2026 15:29:30 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Date: Fri, 04 Dec 2026 15:29:33 +0000
Subject: [PATCH 5/5] LoongArch: Use reserve_memblock_reserved_resources()
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4-iomem-ev5-v1-5-ccf26a176cf6@amazon.de>
References: <20261204-b4-iomem-ev5-v1-0-ccf26a176cf6@amazon.de>
In-Reply-To: <20261204-b4-iomem-ev5-v1-0-ccf26a176cf6@amazon.de>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, 
 Paul Walmsley <pjw@kernel.org>, linux-riscv@lists.infradead.org, 
 Huacai Chen <chenhuacai@kernel.org>, loongarch@lists.linux.dev, 
 nh-open-source@amazon.com, linux-kernel@vger.kernel.org, 
 Ayubjon Qosimov <ayubjon@amazon.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=1578;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=YcQFsL/rC/aWy4VcyYmEK3672r/kppKcX2XYFpogiHU=;
 b=PLGgoQZPnxpIZhf53VsVBCDcxXYHfU34QYXG2FrziDTzesYfhJZFm8U/YtJV4mxGhvB6YRC20
 PRxE1nHKxuICVoQYqpWHjweAx5Q1IHiBVvd35+SLtxNY+RFmVf2U8xi
X-Developer-Key: i=ayubjon@amazon.de; a=ed25519;
 pk=KnzbUPrer2U+2wk5baVXtcZeIH2YKoyiwWDGMJt0X8Q=
X-Endpoint-Received: by B4 Relay for ayubjon@amazon.de/20261204 with
 auth_id=1744
X-Original-From: Ayubjon Qosimov <ayubjon@amazon.de>
Reply-To: ayubjon@amazon.de
Content-Transfer-Encoding: 7bit

From: Ayubjon Qosimov <ayubjon@amazon.de>

reserve_memblock_reserved_regions() is a copy of what
reserve_memblock_reserved_resources() now does, with "Reserved" as the
name of the children. Use the helper instead. LoongArch does not support
Kexec HandOver, so this only removes a duplicate loop: /proc/iomem is
unchanged.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
 arch/loongarch/kernel/setup.c | 24 ++----------------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/arch/loongarch/kernel/setup.c b/arch/loongarch/kernel/setup.c
index 6fa4a22a58fd..6e80384dfb0b 100644
--- a/arch/loongarch/kernel/setup.c
+++ b/arch/loongarch/kernel/setup.c
@@ -542,28 +542,8 @@ arch_initcall(arch_reserve_pio_range);
 
 static int __init reserve_memblock_reserved_regions(void)
 {
-	u64 i, j;
-
-	for (i = 0; i < num_standard_resources; ++i) {
-		struct resource *mem = &standard_resources[i];
-		phys_addr_t r_start, r_end, mem_size = resource_size(mem);
-
-		if (!memblock_is_region_reserved(mem->start, mem_size))
-			continue;
-
-		for_each_reserved_mem_range(j, &r_start, &r_end) {
-			resource_size_t start, end;
-
-			start = max(PFN_PHYS(PFN_DOWN(r_start)), mem->start);
-			end = min(PFN_PHYS(PFN_UP(r_end)) - 1, mem->end);
-
-			if (start > mem->end || end < mem->start)
-				continue;
-
-			reserve_region_with_split(mem, start, end, "Reserved");
-		}
-	}
-
+	reserve_memblock_reserved_resources(standard_resources,
+					    num_standard_resources, "Reserved");
 	return 0;
 }
 arch_initcall(reserve_memblock_reserved_regions);

-- 
2.47.3


