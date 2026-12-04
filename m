Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796398172;
	b=4dIPJKlxnHuxwOuQFt4xhZe4pJwGejmbuojeE/buBwZo73WR5V7Tl8UPi/1xPevbaWGt
	 ZriQDGRvRzSRlRx7JhKezb+vsfXwdYfb/YosGJcTpE9wiRdbQRSqooyx3BkkWuzNGPrjj
	 L8rtvZErvz+EuE4VyadgSKbWR6NTot6D3/v8TW0C4rNLq+3E9jAu4LdMJIeg4ibnpFvyX
	 +FHltFn6+WyaB6fCaofNJPhLLECmH924WXUm0r76C/wMqgJ2a67Zrtu5DL5wfsrPcaI4V
	 JAX55t5JZf32bwA32Zb4IlWQLilCrFzrJGSLbqp9ELqI02i1wxFWRUHrevCbVFK60og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398172;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dHGGbO0bS+cvShc3Qe+dATCj5lJeFudSkf08zHArh+E=;
	b=JVI7d7KgGGn1TykAQim1tzoyG4s6bwFDzmmpcfN7zrpaeip0p6vD+dCjtc3EoaSf90GV
	 CsIZTgVNT9IyKAVjW7i7D38L7LVvkdrwnK98XnxriQctHafip1i4aJsjSRwduDoK8IJo+
	 6AWtjKngqgL0OFsfvJDDfe7HJnHZGpnFspfzmh6M75G0VvS/JtHHWfC/RDFOJ58kPPFks
	 E9/18RPe/sGxB9YY/Mpz/P6OdFYWZfRAxzBap6cQOobS6FdIjiUEGYw3jSfHw7LCjKtXc
	 0H2hMCc7+yHiq1WcztBWSHVyuPY4s64K8AlXKsmZYA+fmXTeb44iT0APb8GrrZJ65Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnaIqKI+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F378606A68B;
	Fri,  4 Dec 2026 15:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnaIqKI+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398172;
	b=OkBnJPSDhwN8FafvJo6P6Ne2cauF8d2HuxRLR1HMvo7kmBxaiSuwT7QireR+mUcF8FQW
	 Ji2dJCTCqatYjfxAD+YgFskq+tvVuompy7MW0zh9vMqRQWgPxBWhxjZC+jaGUdtXelL2c
	 3Kz2zY4QSRkGN6NXRCJ4VRII5izHFH5Ck1254Dann+646aY4kLvsrdTGrIhd+d7y+K2PJ
	 sL7QM8wACnvJCjb1bYrsJ5jOBwMz2vLYEy3TB0x/BpvbPOkMLARJLWjn8XVguPe8aixWt
	 1QGPDEQkkzBwhvjwAUtyzXfgQWA1S734BREfY4OTQZmv3JsJhpldrkUrlxlb0EFm60w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dHGGbO0bS+cvShc3Qe+dATCj5lJeFudSkf08zHArh+E=;
	b=xYniEvaI0FoBZN+xog6PqGBZ6Dm3arvPOifI15AQ3/2QMiz6RSuOTjfSFBJNc/0uSFRJ
	 vB469UyqX15491xpuazD6yeLxNRP9HIS5QCgrckbMsrCWUFOMy9BpOtl90knhBrR0wCiy
	 g0sWi76l5nmy845/pVYd38hV6oaq4Fm1Zv1U/rbVaexr9PZSC/l/LZJucw21R95uONV3z
	 ZsH58OeCBkUOjOskWOGc+zzBCiFrxW0D36w3MavRZ8gqDNmNyJx2JIZ2emhzDge92gfi+
	 kxVboxfX8/DGedY8SFu4s6RQMj2k6NN/FydbMdrLZ5+kJ5XTvvNIRfGyPZkisL/D3zA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CCBA1F00A02;
	Fri,  4 Dec 2026 15:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398172;
	bh=dHGGbO0bS+cvShc3Qe+dATCj5lJeFudSkf08zHArh+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TnaIqKI+0v26SxDq+x7KEE9T/8nf8bMNR5NR+VN/Qeajb06WtCymt7EyMeTW2seZ0
	 GhSHxLNvipw5x/TyZh7DiFBNu/uEVlfGxhgtnyutBcxIt1Q7qXckxdFy2lbQhOkM9y
	 NPoNfEMqYdWzAb8M9lx2qRRtphO8XMywouu8JAK37svYDd4f9VUn7GO6RG1NlBCW+m
	 K8SlvTzOFOikw0ITHcELh6ogTi2luAeK7tQKJhL1W7qShQDPclHOlfRAqRkG6nUEyp
	 o8DoeHu0/YK+8hFFxPDb74OqDALdS3WlB8PtvGccsiZeaUwSUnxUU6+8h2rRIC0Qu4
	 1p0AiHQOBygqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF71E4DBA2;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Date: Fri, 04 Dec 2026 15:29:31 +0000
Subject: [PATCH 3/5] arm64: Use reserve_memblock_reserved_resources()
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
Message-Id: <20261204-b4-iomem-ev5-v1-3-ccf26a176cf6@amazon.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=2674;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=wTVZ8mn2+I+dGyG7mNqMXicenXUd8TdyqBwUKlp2qC4=;
 b=rb8YSdAz/weMwfh6Bglo62e8BqB7u4l1sQDeIKFEdkcm68RihGu2OZAJy7wjY3+Kip5yzLCnJ
 ff49Dza6mLpDsUx4JDgzVsHf9dXCcBoMcakGYiV2B0xmBWfTtFOQyL8
X-Developer-Key: i=ayubjon@amazon.de; a=ed25519;
 pk=KnzbUPrer2U+2wk5baVXtcZeIH2YKoyiwWDGMJt0X8Q=
X-Endpoint-Received: by B4 Relay for ayubjon@amazon.de/20261204 with
 auth_id=1744
X-Original-From: Ayubjon Qosimov <ayubjon@amazon.de>
Reply-To: ayubjon@amazon.de
Content-Transfer-Encoding: 7bit

From: Ayubjon Qosimov <ayubjon@amazon.de>

reserve_memblock_reserved_regions() adds a "reserved" child under each
standard memory resource for every memblock.reserved range it overlaps,
and each insertion walks the parent's child list from its head, so n
ranges cost O(n^2). After a kexec with Kexec HandOver (KHO) that
preserves many separate pages, for example memfd or vmalloc memory
preserved through the Live Update Orchestrator, there are thousands of
such ranges, and on a host that is live updated this way the initcall
adds directly to the time the guests are paused.

Use reserve_memblock_reserved_resources(), which does the same under one
hold of resource_lock and with a hint per memory resource, so the
insertions cost O(n). The resulting resource tree is unchanged.

Measured in a 96-vCPU KVM guest on a Graviton4 host, standing in for a
large host, in the kernel booted by a KHO kexec, with lib/test_kho.c
changed locally to preserve order-0 pages with a free page between each
(the stock test preserves large folios that merge into a few ranges).
The time is the gap between the initcall_debug "calling" and "returned"
lines for reserve_memblock_reserved_regions(), min-max over the boots:

    ranges   before           after           boots
    3223     11.9-12.3 ms     0.17-0.18 ms    5

/proc/iomem is unchanged except for ranges that also move between two
boots of the same kernel.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
 arch/arm64/kernel/setup.c | 24 ++----------------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/arch/arm64/kernel/setup.c b/arch/arm64/kernel/setup.c
index a707deba6ae7..af16e68ab0f9 100644
--- a/arch/arm64/kernel/setup.c
+++ b/arch/arm64/kernel/setup.c
@@ -245,28 +245,8 @@ static void __init request_standard_resources(void)
 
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
-			reserve_region_with_split(mem, start, end, "reserved");
-		}
-	}
-
+	reserve_memblock_reserved_resources(standard_resources,
+					    num_standard_resources, "reserved");
 	return 0;
 }
 arch_initcall(reserve_memblock_reserved_regions);

-- 
2.47.3


