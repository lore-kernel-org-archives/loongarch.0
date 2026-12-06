Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544836;
	b=Sr/3vRMuDkQdny0Kz4hi0kf+Jhwb0Nj6GJcpysK9XSIz4S9Pp8IjqoOmY0gSNVgnQ/Se
	 utR2rIWmGinoCIEiQCdm0JMC0SRFL4yx27PcNWDYlNDYTQItxBld14pvcBJXIV9Jcj3Ny
	 5tkNy1iMZOUXuwButkMKw9IMSsNtZUy+57lKd0w+J3wHxYbmhiqGRCrck1GvmyPZs2mA1
	 zXwTVJjCu5OMgee8sxT5o2hrPnHhIINUEcRYONgr9vb+9G8upQRj0HViisJeh9UoSSn/b
	 NlYfd5Z4QFjdOrw86S+qSV2wOAg3NoiybStMMCa1kgQP3LKrLZ/uBQtTszwI+JdiVHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kFIT+80RQRR4AKa3sU9BHMR2xCl4nvAP7+PvyJMAmlE=;
	b=qdMzRySta87JFeuUVluwGCA6OkxFtVNvL8elgCgSWgM6pmrpwND/bLEfjHJXnNR87eJh
	 KDeMlEMFvwLQcl+eJyBDDCtwVZBNv515LTWgqpiPqZGRYKpvblNLrRl94nxzpDt2ZKrvV
	 DHuvFp9O8VDqKeOvv64taLr8BfIp4HQTtPTkOGaqzqjTYGxBnHliucHtFvvOK1sZi+ByC
	 j8//3deDNlhcobRJmBslD0tNUpkaQcseW+7/D4Ribi/surizekevBON/6KSoGWGyCGIF1
	 66TrwpA4MHhOBBG9oXf6RqTqFL/NFtoE5Kk3K44vkaYR+VSq+i0Pu946AFqLIjjhd4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DLfNkJy3;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07554606A321
	for <loongarch@lists.linux.dev>; Sun,  6 Dec 2026 08:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07554606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DLfNkJy3
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f048476ab9so19378815ad.0
        for <loongarch@lists.linux.dev>; Sun, 06 Dec 2026 00:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796544835; x=1797149635; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFIT+80RQRR4AKa3sU9BHMR2xCl4nvAP7+PvyJMAmlE=;
        b=DLfNkJy3XJiqETe1OubPMCXwTqXbsDFWYBsyBWuKg/v/gno6g0DgM9GWAfE/vvbta5
         ApO7IwLFVpeGG6BCPKILayqwjyYA+0uYEGBKbDy6SsuTBlfzjP31FxoSmhJrgkycMP49
         quaIvrmtODCfqZQ2BZXWwKtHfClFnNFxAS6ooKVDpglNEQk4qKilVf0NrEARc6dHCAfL
         oIxtodrXGzGbSrJ1m4RhDyu7RuIDy2KNXxq9AleoFkyfWWK2VGAL7Wpq8cJ0mXj3KiUD
         7cHLUt091yJEyQ2TlPdp2Q9ruqz+N8tiaUf4fpJGqOA4eb0L2uH5Bf7JKBXkyH/RojkT
         b9aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796544835; x=1797149635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFIT+80RQRR4AKa3sU9BHMR2xCl4nvAP7+PvyJMAmlE=;
        b=q1m0KjIE49eNGn+mGKsMUntfsRgF9cO8DN93a4UiU3CWIihmxDvgF6MLR1965s9y5f
         dVOXUaN8ywZeRCe0nd45jbhxiDvbEAQLjOKG5xGuXnC7M79doPeKOdPRNKAwIUL3Vztr
         1rKePHWQTQxm9TKRF2oKVuHQeb+ymNkdQpLfovl8sVrUh4piiGcB2ucV/NHNWCEV/MVg
         YJyvBbObwD6BPxajXB70GFwA5RLcpELirbRP0a+zxvj10yfd0+QCuzcXAp3nOYnJ+0J/
         1YoJoucmC1aDZ61lmp4Uf48s5H411NGbzXzF0bQMCMjrdhsZ7cQcD9yeYG0W4X+R879K
         c8TQ==
X-Forwarded-Encrypted: i=1; AL+hErEzLw8Z64Xtt51gb4HdKMzQj4NZBD+6MYhLF5gLX9tfFDTdwy9/s5y3BaemZB8js3HMIfneQJuITP8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGjK2Pr1opchKprxCvpjHchJYYW0NL8ijXY1gFkr3vkrJul+Wuh
	2YUtf5Ix512TUsR5JdjGgGZS5iZFZw47RqVHlfvGt3qLaZfw+BnuxSN63ix3VgYbb88=
X-Gm-Gg: AZFdTZcijAIZKCNAEAY9Gz6zjqHg1i7Hy0nYSn1o4lTEonp2kRMYTRw8F+qjNfHLHYb
	Ecgfk6I0HqHguB1d5XUH8il9MJVo0MCWnd4Np+ZzYu7Rt/8Ip2//sOdoaEdg0oScja3PGPL91kU
	Y6LsPVN68nJAZL4fiz+fLLykHmD8O10jadVyy3hgOxMqWMpfMQFKZcE+VDGXZPPlU/7g4OVHwac
	oRhlQ9RLPQPrBY7/EhbWD/HeDS9+QGz525Eyfpg5uHc1e51N8EVojRNW/NvZR2AvLP4JCOq2vnr
	qdS9PkaqNciTwxygcN8vJnwTTQcKBz+RaOV5dtyczAo+IgrKLhwLjYAauZNQhjMMqYqrNFXhkGC
	qadBizkYt3Bdt337ifGv/9dZxrRQ2uGudzAvSJ03MSLaQblTMDmYlmdARIsJ6TQ1kOvmk+nWw+e
	mK57ZAoch4V86v4BZFYQcNImeQsUZKnagMAFBM6pBWvWbHSOPVW4SkYp2rAHmrUbY6FtYOseQQH
	mLGOC04UFvrKRSvwVCrf7eSRJLq6UYeiOuKacjX/3BwX3/CSJ4kS2mgtGFOpk/sniPHLujxJCHm
	FA5VoejzNURTcQodzp/OcaWA2UxZ0b1w5V7dB1ftq4il1t13vHGt7F8=
X-Received: by 2002:a17:902:ecc6:b0:2ed:99b9:7fd8 with SMTP id d9443c01a7336-2f1ba172703mr74551235ad.30.1796544835299;
        Sun, 06 Dec 2026 00:13:55 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:b956:4650:9531:d810])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d29dsm33968655ad.37.2026.12.06.00.13.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 00:13:54 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	loongarch@lists.linux.dev,
	Huacai Chen <chenhuacai@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 2/3] mm/vmemmap-optimization: track optimization state in shared vmemmap pages
Date: Sun,  6 Dec 2026 16:13:23 +0800
Message-ID: <20261206081324.8274-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206081324.8274-1-songmuchun@bytedance.com>
References: <20261206081324.8274-1-songmuchun@bytedance.com>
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

Updating HPG_vmemmap_optimized in __hugetlb_vmemmap_optimize_folio()
is subtle and counterintuitive.  The flag cannot simply be set after
optimization succeeds.  When TLB flushing is deferred, accesses can
continue using the old head page after remapping.  The flag must
therefore be set before remapping so that it is copied to the
replacement head page, then cleared if optimization fails.  This
couples the flag update to vmemmap remapping and TLB behavior.

A separate state transfer is required in gather_bootmem_prealloc_node(),
which derives the optimization state from section metadata and copies it
into HPG_vmemmap_optimized before the section state is cleared.  This
extra action is needed only to keep the two representations synchronized.

Reuse PG_owner_priv_1 in the first struct page slot of each shared
backing page to record the optimization state, and provide
folio_vmemmap_optimized() as the common query.  This lets consumers
determine the state from the folio's vmemmap instead of maintaining and
transferring a separate copy.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v2:
- Move PG_vmemmap_optimized to PG_owner_priv_1, since PG_owner_2 aliases
  PG_anon_exclusive on THP tail pages (reported by sashiko-bot)
- Document that folio_vmemmap_optimized() returns true only after the
  TLB flush has completed (suggested by sashiko-bot)
---
 include/linux/page-flags.h           |  6 ++++++
 include/linux/vmemmap-optimization.h | 12 +++++++++++-
 mm/hugetlb_vmemmap.c                 |  4 +++-
 mm/sparse-vmemmap.c                  |  1 +
 4 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 2b8582838a4e..377329a85151 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -132,6 +132,9 @@ enum pageflags {
 	/* Some filesystems */
 	PG_checked = PG_owner_priv_1,
 
+	/* Set on the first struct page in a shared vmemmap backing page. */
+	PG_vmemmap_optimized = PG_owner_priv_1,
+
 	/*
 	 * Depending on the way an anonymous folio can be mapped into a page
 	 * table (e.g., single PMD/PUD/CONT of the head page vs. PTE-mapped
@@ -692,6 +695,9 @@ PAGEFLAG(VmemmapSelfHosted, vmemmap_self_hosted, PF_ANY)
 PAGEFLAG_FALSE(VmemmapSelfHosted, vmemmap_self_hosted)
 #endif
 
+/* Only test this flag through folio_vmemmap_optimized(). */
+PAGEFLAG(VmemmapOptimized, vmemmap_optimized, PF_ANY)
+
 /*
  * On an anonymous folio mapped into a user virtual memory area,
  * folio->mapping points to its anon_vma, not to a struct address_space;
diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index b77a3161419e..68ee40cf389b 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -11,8 +11,8 @@
 
 #include <linux/align.h>
 #include <linux/log2.h>
+#include <linux/mm.h>
 #include <linux/mmdebug.h>
-#include <linux/mmzone.h>
 
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
@@ -106,4 +106,14 @@ static inline bool vmemmap_optimizable_pfn(unsigned long pfn, unsigned int order
 
 	return (pfn & (nr_pages - 1)) >= VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES;
 }
+
+static inline bool folio_vmemmap_optimized(const struct folio *folio)
+{
+	const struct page *page = folio_page(folio, VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES);
+
+	if (!vmemmap_optimizable_order(folio_order(folio)))
+		return false;
+
+	return PageVmemmapOptimized(page);
+}
 #endif /* _LINUX_VMEMMAP_OPTIMIZATION_H */
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 336b1405cd6a..96203d3eba91 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -216,6 +216,7 @@ static struct page *vmemmap_dup_page_from_list(const struct page *src,
 
 	list_del(&dst->lru);
 	copy_page(page_address(dst), page_address(src));
+	ClearPageVmemmapOptimized(page_address(dst));
 
 	/* Ensure updates to @dst page are visible before set_pte_at(). */
 	smp_wmb();
@@ -331,7 +332,8 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
  * the lock must remain held until the final TLB flush.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, with folio_vmemmap_optimized(@folio) returning true
+ * once the TLB flush has completed, or a negative error code otherwise.
  */
 static int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 51fa77982ca5..d8246c6e7388 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -215,6 +215,7 @@ struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zon
 		memmap_init_page(page, zone_idx(zone), zone_to_nid(zone));
 		prep_compound_tail(page, NULL, order);
 	}
+	SetPageVmemmapOptimized((struct page *)addr);
 
 	page = virt_to_page(addr);
 	if (cmpxchg(&pages[idx], NULL, page) != NULL) {
-- 
2.54.0

