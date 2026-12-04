Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796398171;
	b=ok2yogvHP18dVmiAQwMnoHpyiQbi/oR4ExLyuks5cOH4WV0MGfMPUc9ngyU8Hv1yZL4c
	 s0VhQ/5CRXPXNrr/gpYBEdDofLqvtEzgMHP+YatU88EJYklYsK4aLTbn26ZKLpa/LSCeu
	 B3QuEWfBtGy2ioID2RMBEvUrxVrwtmwqlUX2hEa2N3QVPAk309bVi9GhHOrzVx9bAqtOQ
	 Nqgaofrw9Kvy0CiEOO1/rTPW0XpMNLnKs+ZTyiLW0Nbg59r/usLStFBhGQXhmY4QeVIMg
	 +unb7b7W//Ov5wsN+J1hRtmW7auIbGR1mTDGbNPnc4A2I9jNe9yuFwVGgPIoGcJgjuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398171;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FFdWH/wgc9zmPGytn72S/rI1ljseJUTNvq+4+b/QB8M=;
	b=3N79JwYvmob3L1bEdEEy1frCskqvP9lw+Kckfrson7Jwl4OgbYMcDCAd8Y8dBJWHbHgO
	 smsdEfNRgXT1hYNzPjYr7eiCd1GjGPSFdWpTYOic5VXAmAAmzgwbnZslS4RBnlnnWIUst
	 atDkve7JLDFdDr8Q2k1igT0LtC3oSEzPZE8j+oJgJE6r1e2/nF1Vh27pOVM/F58MAi3kg
	 FzKuGzjbKktsIYiVnEWOmloIBQFxXJ/uitfwrPrE2eSldbCDMYprRXKe6epwNx5cxGB6o
	 0gCF7dtTnCa2ERUKi1w2/19RWWevRNw22//zvyHFBUzqjKDTzJAJLELqqeqIY1qCbxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Im1km7gx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C949606A333;
	Fri,  4 Dec 2026 15:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Im1km7gx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398171;
	b=NA1fXKRzxChiV0uWNwOLTwx4S3+AVb9xvVUxRSjgssavNutnQfZB4QJUq0/DaATwzDGj
	 MxRrHWXARPw56oP6Kiptgv9Q19ysubTzj2kZpbd7u8nS52G/PAC9Ww2kMy2Q/5ZvIFrtj
	 mZeoB42/4gMdB+03TR0vG4wLltNypafySY3/rlxivd5csZPcq0GBPfwz+phvDrDj+Kf5v
	 kuPYO0rk0Q94s0lJ10IeYD4CCA8PGmm79/VYvcRR1uaJVqUDV+6urU9HxVXwiySflMRSX
	 K6Fb6bUT/KXL1KXkCb9BKO4bjdaiGSrDnnThU43y8XHmENDoLSAibymzQjX4aCggDbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FFdWH/wgc9zmPGytn72S/rI1ljseJUTNvq+4+b/QB8M=;
	b=wCGV0IGKxPX392cn3ShohoSq4COQo06w6WL19DTvh9C3oUSxjRuGQIRMeyDK4aug/yrR
	 weVRhO3cC8Qj7q1Gq0bZRZXQE+ztrMMDNfnC6/cSTA8Dp18a9I8XZhpgplR//Hx8Ez/Rs
	 ivKcyX8FIwPXtUo0KSSCzNk9kH8k1588utJBmjJTcEXbPD8KWbu9IlboqWOdxYMwF80Ut
	 EM3wZtGgyIzss0GtFOrkqhtPLHUggUSAqJ2Md6JVB64TZviy8BZ9TZILwORm6emOEQRcI
	 jv2Q1SvstsE66kCEVZBVHBg/J77cTLwaO5XBUb87pIrPiJx7TkujXUAkkqGHCXQ71lA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D014A1F00935;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398171;
	bh=FFdWH/wgc9zmPGytn72S/rI1ljseJUTNvq+4+b/QB8M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Im1km7gxtx/du7adX8AEiRcQsJ6JgfHJ+v4fK0Htse9NyjLN/yA78zSX2Mj9Te2BF
	 dmnuQjNJLeWagk2H+Gg3CNTo9a1ovROZ1mkmUy//6ZOobF7/UWRihyIcjZKnoEcdpe
	 rhvuMUzHU7e6X6Fn+yipWykPPaEXALvGoXrIRQBDNugGAkLCMU/U0cd0FxNhTxCmLQ
	 iS9L89uZt4Pw0KbLMO7S0LnvjV7vN0cPSLZhgEX30n9OXyOxw75h/IFSw7hxIdHj1D
	 TYEqHCfPBvZKGCHYWwo2Hoh4yocexOu43+rp/SN9P1oBlPiVN3ZI1CHushYQopdSSu
	 OjXpTfVoBlIAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E57E4DB99;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Date: Fri, 04 Dec 2026 15:29:29 +0000
Subject: [PATCH 1/5] resource: add reserve_memblock_reserved_resources()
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
Message-Id: <20261204-b4-iomem-ev5-v1-1-ccf26a176cf6@amazon.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=8430;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=6MTb9Xf/lxjZ/653tiKijwdt0mng9gtH8Td3A/cfxyw=;
 b=oY6mUXbrRK2ahyxr9NU/JBcKMgjtXma0zitdYoS+pRAzekMhdoMFsBi9FCn8GBDBsx3Nuxxet
 dwNgiG8SlHGDcbtHLkO/Ewxot5qpPI/vJ3LzHsHwvqdpqhmKQO4pvaO
X-Developer-Key: i=ayubjon@amazon.de; a=ed25519;
 pk=KnzbUPrer2U+2wk5baVXtcZeIH2YKoyiwWDGMJt0X8Q=
X-Endpoint-Received: by B4 Relay for ayubjon@amazon.de/20261204 with
 auth_id=1744
X-Original-From: Ayubjon Qosimov <ayubjon@amazon.de>
Reply-To: ayubjon@amazon.de
Content-Transfer-Encoding: 7bit

From: Ayubjon Qosimov <ayubjon@amazon.de>

arm64, riscv and LoongArch each have a reserve_memblock_reserved_regions()
initcall that mirrors memblock.reserved into /proc/iomem: under every
standard memory resource, it adds a child for each reserved range that
overlaps it, with reserve_region_with_split(). The three copies are the
same apart from the name of the children, "reserved" on arm64 and
"Reserved" on the other two. Each insertion walks the parent's child
list from its head, so n reserved ranges cost O(n^2).

Add one helper for the three architectures. It takes resource_lock once
for the whole array of memory resources and, for each of them, walks
memblock.reserved with a hint, so that each insertion resumes at the
child inserted or hit last instead of at the head of the list, and stops
at the first range past the end of the resource. The insertions then
cost O(n) for n ranges. The array may be in any order; riscv builds it
in descending address order. The helper lives in kernel/resource.c
rather than mm/memblock.c because it needs resource_lock and the
internal insertion code.

Holding resource_lock across the whole walk, instead of once per range
as reserve_region_with_split() does, adds no new constraint:
__reserve_region_with_split() runs under that lock in either case and
already allocates with GFP_ATOMIC, nothing in the walk sleeps, and the
helper runs once at arch_initcall, where the whole walk takes about
0.2 ms for 3200 ranges.

__request_resource() becomes a wrapper around __request_resource_hint(),
which can start the walk at a given child: children are sorted and do
not overlap, so the children it skips all end below the new range, and
the tree is unchanged. __reserve_region_with_split() passes the hint
through; existing callers pass NULL.

The architecture loops also skipped a memory resource unless
memblock_is_region_reserved() reported an overlap. For resources whose
start and end + 1 are page aligned, as on all three architectures, a
reserved range overlaps one exactly when its page-rounded copy does, so
the helper does without that check. It skips resources that are inverted
or whose size wraps to zero, such as the [0, ~0] resource arm64 builds
when less than a page of memory remains at physical address 0.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
 include/linux/ioport.h |  2 ++
 kernel/resource.c      | 92 +++++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 89 insertions(+), 5 deletions(-)

diff --git a/include/linux/ioport.h b/include/linux/ioport.h
index f7930b3dfd0a..377f2f7808e3 100644
--- a/include/linux/ioport.h
+++ b/include/linux/ioport.h
@@ -248,6 +248,8 @@ void release_child_resources(struct resource *new);
 extern void reserve_region_with_split(struct resource *root,
 			     resource_size_t start, resource_size_t end,
 			     const char *name);
+void reserve_memblock_reserved_resources(struct resource *res, unsigned int nr,
+					 const char *name);
 extern struct resource *insert_resource_conflict(struct resource *parent, struct resource *new);
 extern int insert_resource(struct resource *parent, struct resource *new);
 extern void insert_resource_expand_to_fit(struct resource *root, struct resource *new);
diff --git a/kernel/resource.c b/kernel/resource.c
index 0c315c917fbb..2b274f30fbde 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -13,6 +13,7 @@
 #include <linux/export.h>
 #include <linux/errno.h>
 #include <linux/ioport.h>
+#include <linux/memblock.h>
 #include <linux/init.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -185,8 +186,18 @@ static struct resource *alloc_resource(gfp_t flags)
 	return kzalloc_obj(struct resource, flags);
 }
 
-/* Return the conflict entry if you can't request it */
-static struct resource * __request_resource(struct resource *root, struct resource *new)
+/*
+ * Return the conflict entry if you can't request it.
+ *
+ * @hint, if not NULL, points to NULL or to a child of @root.  If that child
+ * starts at or below @new, the walk starts there: every child before it ends
+ * below @new.  *@hint is then set to @new, or to a conflict that starts at or
+ * below @new, so ascending insertions visit each child once.  The caller
+ * holds resource_lock.
+ */
+static struct resource *__request_resource_hint(struct resource *root,
+						struct resource *new,
+						struct resource **hint)
 {
 	resource_size_t start = new->start;
 	resource_size_t end = new->end;
@@ -199,21 +210,36 @@ static struct resource * __request_resource(struct resource *root, struct resour
 	if (end > root->end)
 		return root;
 	p = &root->child;
+	if (hint && *hint && (*hint)->start <= start) {
+		if ((*hint)->end >= start)
+			return *hint;
+		p = &(*hint)->sibling;
+	}
 	for (;;) {
 		tmp = *p;
 		if (!tmp || tmp->start > end) {
 			new->sibling = tmp;
 			*p = new;
 			new->parent = root;
+			if (hint)
+				*hint = new;
 			return NULL;
 		}
 		p = &tmp->sibling;
 		if (tmp->end < start)
 			continue;
+		if (hint && tmp->start <= start)
+			*hint = tmp;
 		return tmp;
 	}
 }
 
+static struct resource *__request_resource(struct resource *root,
+					   struct resource *new)
+{
+	return __request_resource_hint(root, new, NULL);
+}
+
 static int __release_resource(struct resource *old, bool release_child)
 {
 	struct resource *tmp, **p, *chd;
@@ -1142,9 +1168,11 @@ int adjust_resource(struct resource *res, resource_size_t start,
 }
 EXPORT_SYMBOL(adjust_resource);
 
+/* Called with resource_lock held; @hint is passed to __request_resource_hint(). */
 static void __init
 __reserve_region_with_split(struct resource *root, resource_size_t start,
-			    resource_size_t end, const char *name)
+			    resource_size_t end, const char *name,
+			    struct resource **hint)
 {
 	struct resource *parent = root;
 	struct resource *conflict;
@@ -1163,7 +1191,7 @@ __reserve_region_with_split(struct resource *root, resource_size_t start,
 
 	while (1) {
 
-		conflict = __request_resource(parent, res);
+		conflict = __request_resource_hint(parent, res, hint);
 		if (!conflict) {
 			if (!next_res)
 				break;
@@ -1228,10 +1256,64 @@ reserve_region_with_split(struct resource *root, resource_size_t start,
 		dump_stack();
 	}
 	if (!abort)
-		__reserve_region_with_split(root, start, end, name);
+		__reserve_region_with_split(root, start, end, name, NULL);
+	write_unlock(&resource_lock);
+}
+
+/* reserve_memblock_reserved_resources() on the ranges of @type. */
+static void __init __reserve_memblock_resources(struct memblock_type *type,
+						struct resource *res,
+						unsigned int nr,
+						const char *name)
+{
+	phys_addr_t r_start, r_end;
+	unsigned int k;
+	u64 i;
+
+	write_lock(&resource_lock);
+	for (k = 0; k < nr; k++) {
+		struct resource *mem = &res[k], *hint = NULL;
+
+		if (mem->start > mem->end || !resource_size(mem))
+			continue;
+
+		__for_each_mem_range(i, type, NULL, NUMA_NO_NODE, MEMBLOCK_NONE,
+				     &r_start, &r_end, NULL) {
+			resource_size_t start, end;
+
+			start = max(PFN_PHYS(PFN_DOWN(r_start)), mem->start);
+			end = min(PFN_PHYS(PFN_UP(r_end)) - 1, mem->end);
+			if (start > mem->end)
+				break;
+			if (end < mem->start)
+				continue;
+			__reserve_region_with_split(mem, start, end, name, &hint);
+		}
+	}
 	write_unlock(&resource_lock);
 }
 
+/**
+ * reserve_memblock_reserved_resources - show reserved memory in /proc/iomem
+ * @res: memory resources whose start and end + 1 are page aligned, in any
+ *	 order
+ * @nr: number of entries in @res
+ * @name: name of the resources to add
+ *
+ * Under each resource in @res, add a busy child named @name for each range
+ * of memblock.reserved that overlaps it, rounded out to whole pages, as
+ * reserve_region_with_split() does.  Resources that are inverted or whose
+ * size wraps to zero are skipped.  Call it from an initcall at boot; it
+ * takes resource_lock.  Without CONFIG_ARCH_KEEP_MEMBLOCK, memblock.reserved
+ * may already be freed by then.
+ */
+void __init reserve_memblock_reserved_resources(struct resource *res,
+						unsigned int nr,
+						const char *name)
+{
+	__reserve_memblock_resources(&memblock.reserved, res, nr, name);
+}
+
 /**
  * resource_alignment - calculate resource's alignment
  * @res: resource pointer

-- 
2.47.3


