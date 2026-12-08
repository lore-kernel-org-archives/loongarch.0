Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698191;
	b=4gzMQNd4ppMuMJ/Z9WHTwWWSKJ5xvWq7KoTUHZcWEP456V7vLv3KtH1UVEWfljwrcheE
	 b4uhdEiWXnuGFeD+m6l82amHgRRtbwQgM1aRuCgQR6lzX92UOd1qo6V42nS6x3P5n5QBI
	 q+OXaxUoxmktElkdXjLhQbPGs3F14Xv97FLkiMSi8GZ2P2S29RNZKyPpnCQkoU0MVGOsZ
	 bgBILAQqGWnKprQjXccBCPHJY7ki5qQJQszF6IUtOqXZ1iqhAC7nstDrtW6+botnrV3zC
	 qBXdWDuuebNBU3IkJxEhUHr+jh17mkBycD0+NIC/xqxvhafmI/9z2DdC1eRQdP3nYJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GAhXLaD8J5D3nt5RV+QsHI2hZGIkeaty5ryTw9jJgkw=;
	b=uZH16clFX3WmdImCjV7GHzUbPLONzeQEcRdIxkUL/ZxBrKNwdESPaDasWddJm3Jnb+K8
	 aKzxshPq7Mh/R4Wddd1sXIUGXDbY+airaag18oxQ4NPHdm29+mq45NZi2YxU1IYEGEke1
	 EpCBpDQUxhQAlqnrZ3ouCx98NxaWy6sxtBk+Z7SdN3ypa8w21JyxadPdO/saBsL7s+h13
	 9wbPPZOV7BWR0LyuCJ0+2X/crcJNG/+N3DugIqWfVwR0SG9EQfL+MU819Gx3gMrdmG0+q
	 t00WC1hRx+6tcwWytk7xkRw+xbmdkOm2n+nsmJl2vQ0HGh/ZaFYIXw9eRp7sAWVoNRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaGpO9Qa;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888A9606A32D
	for <loongarch@lists.linux.dev>; Tue,  8 Dec 2026 02:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 888A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaGpO9Qa
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so872600a91.0
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 18:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698190; x=1797302990; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAhXLaD8J5D3nt5RV+QsHI2hZGIkeaty5ryTw9jJgkw=;
        b=EaGpO9QaHM205yH6LywdmV3SFm0UHoObF2oxAeacO46u1PQLDx7upcrfzL5TiD6aLE
         C686uNJIBrn7kojcr7TcQXH0+45AWuFKE9Gueuij2BVbpP894w5nZY5ZZiba2nC7oxTN
         GM4IGOZiN3/gomIiGjHevW3JLqCi9SwydGPwoCezNDF0GO2FagdlbIFlWza1g8su7eVX
         AHsCyg3WjLmMbiOgBQq6BU4rZsRGAe7Yc/imN8zqGTdybuO9ABHUlWgY7rD6RRd0HzkF
         w/dVO+5quahEYakOIjf0bUAM6WnolDoMg9jsZTfTN9HQWBtNCPwCtYyKqLjx4vFdV6bJ
         aMmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698190; x=1797302990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAhXLaD8J5D3nt5RV+QsHI2hZGIkeaty5ryTw9jJgkw=;
        b=T4d/1cq1b1kMvvvSvIGoWsMKuB0xeTlL2V3hl6JmvFZTHKHADfCk+QlmoeRtziRcRT
         l1JLQuSVayoSFVoJrBh4OZciOUiDeqLtSoebjE9lSKNyC9F7VE7ldVVlcMmsrBSMpGPB
         9vGY7sR0DmEdM/UJmStKycERg2D1j9e0rGC4vON3v1LvCOCkIEHFFZ0waQJ+desXRZq9
         0oq8a8qZN5/+v8u+Xgh+JquyirE68sGx9ajtH7L4sGDfmWhxNOEXHruYZPM3R7munuV2
         uxPRXkhmX4fpLGSnKMb1Mga17oOfv5+pBGZBHNI6Ewh8IwHaXQVKqP29zYscFnHZZVZi
         LBzg==
X-Forwarded-Encrypted: i=1; AL+hErFLWyy7bR85lFomErJ4YjgnOH6ReXwwKjNO2rVLEDYjq0jxQmb8VQ+v+SXvDMWEGe0MQ1RY53U/evI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFl+53nJwkrKdjLUIKEmgMV6tI3QZkaT+skBodYiHj3piUsqRIE
	vPkz86UJKheRfTRh7s+/LNRAFlkaF59Luxi5gbcCEHQVynEFQxVkiGxX
X-Gm-Gg: AZFdTZeYV23qJbu3QWrWh0C/7ntv+LgurPX11s3N3GFpFiU7FjQ7IL/oIWQt6J7q2tH
	ciJz9nAUI0y5wX8EdpJUvVUeAVv0/yTC/mVQWghk7UKrJTIs45P8tFjiHDIXiqSZ8JLWbO+sa/Z
	VMLTWP7HkQn0Q8WtZiPvRXz/A7NtdFFRg/y7D5M2P8TReNlrMMOOTATMPmXGInabvfSOYosOePx
	7fS4tPxnTl7JEUod3k7Mffba+hjqMkZYUjGzc/U7jZ8ZyZhRiHAdHmdoei/XzDAtpcV52HgoNsU
	1dTw0OgmQ0A6YGsWEqXPJCwmUUvpXcV3APbI+ELmoEonufGe3nDXs9txJ+I4nH4TPWGf7xOtiP9
	wWLc1hY7Nzyp3C7bmPN1cJT48IEogL/ITbUNz+ifKjcIzy7VUVHDmp+mL9YhEReHodNBi43h+a2
	95mlU3ItXQ/PJQF4oJFCac5XaBb1FtzsqMqk3NBkV6irAN17GwHjO4PwbfMI/Sg2L79duSqYIVY
	KOwKodI1k6UqSBttgt5+0b6CmBd636XGsF00dYtoSffzKFcUk9yW81zb5K7qUUSrNCnMhRHPGmU
	nBkc38B2p/GkCV4TzCHI20j9viu9q9NF2kyN7Zk5pQw=
X-Received: by 2002:a17:90b:1b0a:b0:3b3:c930:35d5 with SMTP id 98e67ed59e1d1-3b5e066f000mr10356825a91.61.1796698189546;
        Mon, 07 Dec 2026 18:49:49 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:49:48 -0800 (PST)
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
Subject: [PATCH v11 0/8] kdump: reduce vmcore size and capture time
Date: Tue,  8 Dec 2026 10:49:24 +0800
Message-ID: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On SoCs that carve out large firmware-owned reserved memory (GPU,
camera ISP, ...), kdump currently dumps those carveouts as part of
system RAM even though their contents are firmware state that is not
useful for kernel crash analysis.

ACPI systems already filter reserved memory out of the vmcore through
their existing path: firmware reports those carveouts as unusable in
the EFI memory map, they get MEMBLOCK_NOMAP set in memblock.memory
(is_usable_memory(), efi-init.c), and the ELF header builder has
always skipped nomap regions; only DT-based systems currently fail
to filter these regions, which is what this series addresses.

This series introduces a MEMBLOCK_NODUMP flag (suggested by Rob) in
memblock to filter reserved memory on DT-based architectures. A new
flag is needed because MEMBLOCK_NOMAP can only express regions without
a linear mapping, while MEMBLOCK_NODUMP can filter regions that are
linearly mapped. Reserved regions are marked MEMBLOCK_NODUMP by default
so kdump omits them; reusable CMA regions are different because their
pages are handed back to the buddy allocator and may carry crash-relevant
data.

Since the reserved memory regions are filtered out, the vmcore is
smaller in size and faster to produce.

The series is based on linux-next and is organized as follows:

Patches 1-3: Preparation and bugfixes: switch riscv crash_mem to
             memblock, fold the duplicated per-arch memblock walks
             into the weak defaults, and serialize crash header
             preparation against memory hotplug.
Patches 4-7: NODUMP infrastructure: switch crash_core to
             for_each_mem_region(), introduce the MEMBLOCK_NODUMP
             flag, add a dumpable flag to struct reserved_mem, and
             mark /reserved-memory entries with MEMBLOCK_NODUMP.
Patch 8:     Skip MEMBLOCK_NODUMP regions when building the vmcore
             ELF header.

v10 -> v11:
1. Patch 7: reworked per Sashiko review feedback [1], the marking now
   runs from an early_initcall instead of unflatten_device_tree(), so
   the boot-time memblock walkers (KASAN, pKVM on arm64, iomem resource
   registration) no longer observe the NODUMP splits, The Reviewed-by
   and Acked-by from earlier versions are dropped accordingly.

2. Patches 2, 3: minor fixes per review feedback (commit message
   wording, header file ordering).

3. Rebase on the latest linux-next and collect Reviewed-by tag.

[1] https://sashiko.dev/#/message/sashiko-outbox-238578@kernel.org


v9 --> v10:
1. Rebased on the latest linux-next, which includes the
   reserved-memory rework.
2. Patch 7: fix two issues found by Sashiko [2], by skipping
   the NODUMP marking entirely when early reservation fail
   and clamping the marked range to page boundaries.
   The changes only tighten the conditions for marking NODUMP
   and the overall logic is unchanged, so the Acked-by and
   Reviewed-by tags are kept -- Marek, Rob, please let me know
   if you disagree and I will drop them.
3. The remaining x86-specific race in patch 3 found by Sashiko [3]
   (Xen balloon inserting a System RAM resource outside
   device_hotplug_lock) is pre-existing, and fixing it depends on
   resolving other pre-existing issues first, so it will be sent
   separately.

[2] https://sashiko.dev/#/message/sashiko-outbox-181183@kernel.org
[3] https://sashiko.dev/#/message/sashiko-outbox-181179@kernel.org

v8: https://lore.kernel.org/lkml/20261016061549.4181390-1-chenwandun1@gmail.com/
v7: https://lore.kernel.org/lkml/20260922084256.1515554-1-chenwandun1@gmail.com/
v6: https://lore.kernel.org/lkml/20260902073116.802752-1-chenwandun1@gmail.com/
v5: https://lore.kernel.org/lkml/20260806093519.2907771-1-chenwandun1@gmail.com/
v4: https://lore.kernel.org/lkml/20260630074715.4126796-1-chenwandun1@gmail.com/

Wandun Chen (8):
  riscv: build crash_mem ranges from memblock instead of resource tree
  crash_core: fold duplicated memblock arch hooks into the weak default
  crash_core: serialize crash header preparation against hotplug
  crash_core: replace for_each_mem_range() with for_each_mem_region()
  memblock: introduce MEMBLOCK_NODUMP flag
  of: reserved_mem: add dumpable flag to opt-in vmcore
  of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP
  crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF
    header

 arch/arm64/kernel/machine_kexec_file.c     | 29 ------------
 arch/loongarch/kernel/machine_kexec_file.c | 27 -----------
 arch/riscv/Kconfig                         |  2 +-
 arch/riscv/kernel/crash.c                  |  2 +-
 arch/riscv/kernel/machine_kexec_file.c     | 33 --------------
 arch/x86/kernel/crash.c                    |  2 +-
 drivers/of/of_reserved_mem.c               | 29 ++++++++++++
 include/linux/crash_core.h                 |  2 +
 include/linux/memblock.h                   |  9 ++++
 include/linux/of_reserved_mem.h            |  1 +
 kernel/crash_core.c                        | 53 +++++++++++++++++++++-
 kernel/dma/contiguous.c                    |  1 +
 mm/memblock.c                              | 16 +++++++
 13 files changed, 112 insertions(+), 94 deletions(-)

-- 
2.43.0

