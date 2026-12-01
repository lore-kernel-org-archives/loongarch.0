Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796157839;
	b=yRa187K/RDkCEdGd7CEXBwhHXJw4fyhKmKX8+r+piXZ3AlvxF/yVaNPaF5mrpV+Jch9K
	 zPY6bwiMYGZBmYQiYF1E1ES58N5px6bLZ57RZWK3PsCS1cm2f0TzOsKpiUHfZeqAzMK5v
	 kTCxhDuXaAQXJG4+eDaCRaE2W9HWvHD+gFfESkNDlT+0xvujOLlHT8AdJROhr9aFzoaD/
	 p+bGKFH4fZcd84dDrvOt6rmQzeKStgY/Nub7mI1QFuZy4jMbFf0A7C9SUcjKwnFcBGezM
	 RDBvpMzVieSU/8CEWOd3zml21DYGtU7LeqPBjKOm9H/7WkkxI5WGOXehzmJTrTBpTKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
	b=objzzw+ev2cXzhT4fxhdlOEUac5JKWpwN4D6qXJXYPj5k68DPcVcvRAc5SiCFXwqQ1bp
	 IeaaXLJ5cpICA4eqPr0xtYr7HzGMS5jkBCtvVz/y3ZvsO8AE1nXJbSUSJgBA8fes6eMGn
	 t3MGsOoCnXRKOh7xIzVvoa0eY91ADcFGSilmxyLEPIhB/iI4pgpcrGdHp4CVhyb02okoa
	 Bz8RU5N7uC7SH5wlH/h/E2x2bG9o63J+EwkNdlgqxL/TTo2wfDdc6NHQiA2X6708wiChP
	 RdNlaxX2fesBP4bMkYV2sq7EaKeTojO7UNFq86zFYx051MBnHSg0kCjrmr0VeSQdClg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IF+7ZzXK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF93606A31A
	for <loongarch@lists.linux.dev>; Tue,  1 Dec 2026 20:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IF+7ZzXK
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5198302d38so1258250866b.0
        for <loongarch@lists.linux.dev>; Tue, 01 Dec 2026 12:43:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796157837; cv=none;
        d=google.com; s=arc-20260327;
        b=XDme7GHQ/oC6vdrfw2R5YnIOP6GGt76RY9+s6fld22hhi8441Do2fFzkoVDl4Rc6Dt
         M2tINklatb6sg+5lsQnESUKkfuObU19UtI5es1req+h35Tr0SwuH+swfqaqSbrS5aJhx
         EnNJxhblfH93nDZolB0ILGBwa6U0k1nShvnEHwd41sLnS8M7q1WIluzzzuTN14CNkABd
         R5agraSnBD4sMD0bitS+PvwEEmZ/CUrH6NqVcfZ1F3aVardU5EoqKdpR6VEdfhMB8bwC
         j0T8aQ80b3QGjQWppAqcsn9ktigqy3yeoIn0V1qkEzzI6JXV5Qalc15WeU2RGgnew98/
         Mwpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        fh=C1WYsTqcgvsIkN67vxFZVPMJDTrcdc09R3GZkYIBaJk=;
        b=IhgTC+gRUWjVN8GUZ+wZoKgswWHB2ZHmBVwG3IFffnY8QBphxFJbkN+C+52dD58ud1
         0OQSDZLCiWpKKh3/HgQ9T0+IsCTJ66xLVW17V1pT34f7YQTV2OtoUvunJBGEVTtJ9AUu
         JuVSrAXF+NxxXrKvxKkf66e0GVmjh3k/AyJVmyd0w3rW84Q1B0R6GIeFDt7rlH03cihc
         xh+xKRPMYNGCLgq9CwyXDH4obNEk7wfKNxBYyx/OB7jQCxUbMZgfA6WWEiOzjtUR+x/7
         KGIqoc0BWwoAEIwIkhLQVidVMPivB0qcpGKuy85Y7qRSg7KphWlYMWl95m/IrQZ2kuiy
         TuKw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157837; x=1796762637; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        b=IF+7ZzXKnWWANbaQkprvEX71wZj+/teLlnMLcoRQSMG1KwZDmoJfwLAkJxzWFv2EPu
         eW7ZnkDTFg/0Tk6UrzENAWP4aS0OvdKXVb45jIHUAOv98aXXxer9hxGm21OyysNYSMIB
         lj3kY41mt/7f9dxqudSXjMCeiQnTO3ZpePIo9KHde674qezDTWU+oSaGWqk6m+Q+/osi
         3eSqkP+8dNO/ixJcsimqIEPcI1APUmamfAGm7Hh3CF/AbMmqXjxQBKUgxtaQDvi3wGNv
         KFBNj7eyOYsQsRO2Dp0olEjjGkbnG0X+nKdrvEajwRYi1C6r7NXiA7kQUlurlt0vQWcH
         HKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157837; x=1796762637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        b=JcdzvddIyFw5k3jZsr7+rpiYbfXJkVgTwdBMUZRdnAgLOKpq42ZSpTySWPVnmA5xaf
         UNfC63s7CJlZUGU62NJ4WEcgF+dUlc0nAbn2p4i82xY2CD0JR4LIvT4CCCV3PvXB6jWG
         tWLO34rCw9OZtsvqSq9D3LYm/8/Uqj1bQ3NyJANsn4WilGEbo0Cd246EBa9QzCHdmzE8
         vQrNA1uqX/KQ76K36tKIb2l8rY3jH1cBfoKYnng6vx1DvPvxMCsAjtak1yxbc9K186vd
         0HfngY0WYaET6/kB8N1CPKXrLwdHYag1gjb5yRUqjcJ6wFnWQSGAINwvHgxNLuC+GLcg
         k+Aw==
X-Forwarded-Encrypted: i=1; AL+hErEhHUG4qYwR1Cyr8W+D5MDoOxK6aYU2VL8QgsbO8TfByHcxyAlrVRy6qKlPcyldc9FekDFKhnIjeO8=@lists.linux.dev
X-Gm-Message-State: APuU4Z/LRkTlbWMKwlx8xjNuTys2j1syJ9bSfpE6W65A3Puchdi3O9M3
	pLXITtfnLH485u6QcSCVBrP8DgBjWcvn5BIC1C/XrnJ3rPSRUFedbIVLcEJ0jcDD99A0AWnSif9
	LGt0hpowPDDKoOuzKjSGr3p7NUEGKxLw=
X-Gm-Gg: AZFdTZfYrwVfLV6SfYfV9ke/ODDolOqvUB+Xg82JD0kYr75YPa5W9UOVhUDlGTLhZNH
	j1umKbdGZBjDIblGqihNc1hbUN81tXRQ8YCOcqLZeA3LcxwzOdD99WZDTGgLlZ8MFuCkER3gSb4
	IHeZ9BnDk8komHCzf71UOb82HMguUIiDPQmLx6Xz0ES9JtYiKD4FE/dHc0N16jEjkFX/FSdp0T8
	lyl/NhxImFT5A/DZdb+88zfZ4MgiSpPnptccQnIEThU18vLHnYTCyMD2EU+W8JL5bqpPiXobbn2
	IHA7NnGdl6XpQuceMlQWmV1ZTzXiM+nX37cqG3bXQOKpnFMoH855D3HQJOfD4DhHdEu7fyT4J25
	+AaVqv8PXbowb6w2lffJGFulfEr7S86Ho
X-Received: by 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id
 a640c23a62f3a-c513a8920damr2439665866b.31.1796157837046; Tue, 01 Dec 2026
 12:43:57 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org> <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
From: Yang Shi <shy828301@gmail.com>
Date: Tue, 1 Dec 2026 12:43:44 -0800
X-Gm-Features: Aa3M54rvAtJCwguDo5WqltJPp70zbYB_NIvDhvBpVryQVkmYvCD0F2FPwgTnEgQ
Message-ID: <CAHbLzkqTxentkVauiGVb=dJza9rQU9vVdzAJz12=9MZMyQrFog@mail.gmail.com>
Subject: Re: [PATCH RFC v2 52/54] arm64: count the mappings of the linear map
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>, 
	Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 3:23=E2=80=AFAM Mike Rapoport (Microsoft)
<rppt@kernel.org> wrote:
>
> The core keeps a counter of the direct map entries at every page table
> level. A split moves an entry to the level below and counts a
> direct_map_level2_splits or direct_map_level3_splits event in /proc/vmsta=
t.
> The counters start from what the architecture mapped.
>
> arm64 never counts its linear map, so the core finds no large pages to ta=
ke
> a split from, and the split events stay at zero.
>
> Count the linear map when it is created at boot and on memory hotplug, an=
d
> when memory is removed. map_mem() maps the kernel alias and the KFENCE po=
ol
> before it maps all of memory over them, so only the entries that were emp=
ty
> count. The split of the linear map at boot, when not all CPUs support
> BBML3, bypasses the core, so count its splits as well.
>
> Report the counters in /proc/meminfo.

Hi Mike,

I had been working on this a couple of months ago. Please refer to
this patch: https://lore.kernel.org/linux-arm-kernel/20260609214205.1260279=
-1-yang@os.amperecomputing.com/

There are three tricky things for ARM64 if I remember correctly (my
memory is a little vague):
1. ARM64 supports CONT_PTE/CONT_PMD, we do prefer show the counters
for them too.
2. Memory hotunplug. The current memory hotunplug code doesn't handle
CONT_PTE/CONT_PMD because it is unnecessary if we don't need to count
the direct mapping entries.
3. Locking. IIRC, x86 protects the counters update with pgd_lock.
IIUC, ARM64 should need such a lock too.

Anyway I don't think I'm going to have time to work on this. So please
feel free to take the patch.

Thanks,
Yang

>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
>  arch/arm64/mm/mmu.c      | 28 ++++++++++++++++++++++++++++
>  arch/arm64/mm/pageattr.c | 13 +++++++++++++
>  2 files changed, 41 insertions(+)
>
> diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
> index 40c5ac95f574..c415b81fb6f3 100644
> --- a/arch/arm64/mm/mmu.c
> +++ b/arch/arm64/mm/mmu.c
> @@ -160,9 +160,19 @@ static void init_clear_pgtable(void *table)
>         dsb(ishst);
>  }
>
> +static void linear_map_count(unsigned long addr, enum pgtable_level leve=
l,
> +                            long nr)
> +{
> +       if (__is_lm_address(addr))
> +               direct_map_count_update(level, nr);
> +}
> +
>  static void init_pte(pte_t *ptep, unsigned long addr, unsigned long end,
>                      phys_addr_t phys, pgprot_t prot)
>  {
> +       unsigned long start =3D addr;
> +       long nr =3D 0;
> +
>         do {
>                 pte_t old_pte =3D __ptep_get(ptep);
>
> @@ -179,8 +189,12 @@ static void init_pte(pte_t *ptep, unsigned long addr=
, unsigned long end,
>                 BUG_ON(!pgattr_change_is_safe(pte_val(old_pte),
>                                               pte_val(__ptep_get(ptep))))=
;
>
> +               if (pte_none(old_pte))
> +                       nr++;
>                 phys +=3D PAGE_SIZE;
>         } while (ptep++, addr +=3D PAGE_SIZE, addr !=3D end);
> +
> +       linear_map_count(start, PGTABLE_LEVEL_PTE, nr);
>  }
>
>  static bool pte_range_has_valid_noncont(pte_t *ptep)
> @@ -274,6 +288,9 @@ static int init_pmd(pmd_t *pmdp, unsigned long addr, =
unsigned long end,
>                          */
>                         BUG_ON(!pgattr_change_is_safe(pmd_val(old_pmd),
>                                                       READ_ONCE(pmd_val(*=
pmdp))));
> +
> +                       if (pmd_none(old_pmd))
> +                               linear_map_count(addr, PGTABLE_LEVEL_PMD,=
 1);
>                 } else {
>                         int ret;
>
> @@ -410,6 +427,9 @@ static int alloc_init_pud(p4d_t *p4dp, unsigned long =
addr, unsigned long end,
>                          */
>                         BUG_ON(!pgattr_change_is_safe(pud_val(old_pud),
>                                                       READ_ONCE(pud_val(*=
pudp))));
> +
> +                       if (pud_none(old_pud))
> +                               linear_map_count(addr, PGTABLE_LEVEL_PUD,=
 1);
>                 } else {
>                         ret =3D alloc_init_cont_pmd(pudp, addr, next, phy=
s, prot,
>                                                   pgtable_alloc, flags);
> @@ -750,6 +770,7 @@ static int split_to_ptes_pud_entry(pud_t *pudp, unsig=
ned long addr,
>                 return -ENOMEM;
>
>         split_pud(pudp, pud, pmdp, false);
> +       direct_map_count_split(PGTABLE_LEVEL_PUD);
>
>         return 0;
>  }
> @@ -771,6 +792,7 @@ static int split_to_ptes_pmd_entry(pmd_t *pmdp, unsig=
ned long addr,
>         if (pmd_cont(pmd))
>                 split_contpmd(pmdp);
>         split_pmd(pmdp, pmd, ptep, false);
> +       direct_map_count_split(PGTABLE_LEVEL_PMD);
>
>         /*
>          * We have split the pmd directly to ptes so there is no need to
> @@ -1424,6 +1446,8 @@ static void unmap_hotplug_pte_range(pmd_t *pmdp, un=
signed long addr,
>                         flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
>                         free_hotplug_page_range(pte_page(pte),
>                                                 PAGE_SIZE, altmap);
> +               } else {
> +                       direct_map_count_update(PGTABLE_LEVEL_PTE, -1);
>                 }
>                 /* unmap_hotplug_range() flushes TLB for !free_mapped */
>         } while (addr +=3D PAGE_SIZE, addr < end);
> @@ -1458,6 +1482,8 @@ static void unmap_hotplug_pmd_range(pud_t *pudp, un=
signed long addr,
>                                 flush_tlb_kernel_range(addr, addr + PAGE_=
SIZE);
>                                 free_hotplug_page_range(pmd_page(pmd),
>                                                         PMD_SIZE, altmap)=
;
> +                       } else {
> +                               direct_map_count_update(PGTABLE_LEVEL_PMD=
, -1);
>                         }
>                         /* unmap_hotplug_range() flushes TLB for !free_ma=
pped */
>                         continue;
> @@ -1489,6 +1515,8 @@ static void unmap_hotplug_pud_range(p4d_t *p4dp, un=
signed long addr,
>                                 flush_tlb_kernel_range(addr, addr + PAGE_=
SIZE);
>                                 free_hotplug_page_range(pud_page(pud),
>                                                         PUD_SIZE, altmap)=
;
> +                       } else {
> +                               direct_map_count_update(PGTABLE_LEVEL_PUD=
, -1);
>                         }
>                         /* unmap_hotplug_range() flushes TLB for !free_ma=
pped */
>                         continue;
> diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
> index a2f5266b77b2..5e6782ef4b6c 100644
> --- a/arch/arm64/mm/pageattr.c
> +++ b/arch/arm64/mm/pageattr.c
> @@ -9,6 +9,7 @@
>  #include <linux/sched.h>
>  #include <linux/vmalloc.h>
>  #include <linux/pageattr.h>
> +#include <linux/proc_fs.h>
>
>  #include <asm/cacheflush.h>
>  #include <asm/pgtable-prot.h>
> @@ -16,6 +17,18 @@
>  #include <asm/tlbflush.h>
>  #include <asm/kfence.h>
>
> +#ifdef CONFIG_PROC_FS
> +void arch_report_meminfo(struct seq_file *m)
> +{
> +       unsigned long levels =3D BIT(PGTABLE_LEVEL_PTE) | BIT(PGTABLE_LEV=
EL_PMD);
> +
> +       if (pud_sect_supported())
> +               levels |=3D BIT(PGTABLE_LEVEL_PUD);
> +
> +       cpa_report_meminfo(m, levels);
> +}
> +#endif
> +
>  void arch_cpa_decode_leaf(struct cpa_leaf *leaf)
>  {
>         enum pgtable_level level =3D leaf->level;
>
> --
> 2.53.0
>
>
