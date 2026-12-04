Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796398171;
	b=z3sQ3lNvxAG1NnGH+5HHYCJH9sMwDUbA0L9iGPsSH3aOX60MUi8X10ZkZg89sdF1BAeP
	 h/PCBxErD3+b/BEKGUV2hZzSx14SZeOhTops4lSEBN7FISOdzxg26tm5xBBm8E6/Ivbss
	 wd/oOEHGU239wrEbjw0hAxIu9Hwg8L+1edMaJROk5iS82SqMnAKf5xgIcMEC8oaEsisDg
	 A/TlapzX4rJ4cn/1ND4on7ushriiB6TrP9bw87GMkGtbJudBaiB6ul7aOlNd3LUlh6y+h
	 pYwi2YTLfgjdR5rm1IMvWOEyrVUSKARUXNsJ5fw8lLsBhz6m23i7xCcjPHsExQol1Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398171;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qimlImGU/BTWZEGcamKFlXB5b2+nJ/vkxn6kvHLiIG8=;
	b=MsZVE3M+GcYX781jtJYQcHLSLUEtqYUoxAFzWAl+0auAi79h9TcWcAvwL3QeH6BgkUSn
	 dMsBboVyoIkmYPEiBr/EOVsYnh2LFyfjm8d5sM+RXFw/gdEvct6h/QK5r7b/Aov9jLHDZ
	 WKCxj5DuWbvZW0lJdQV7eQzKf4ydxD7zrfRhuVh+6ywcUG3KYM9Wolgz2tfoB4EYJx1U0
	 Kp+uQjZ3U1dJeTnxpzRE8bNEtzlCbTpYjUvYDypbn7qkbMY0LZePkPH2426N/GTFawJXL
	 M3rkcIazZUude9/1R+/0IaYlr+LFFLIIs6cruwlDwnXqvs01RNKLDiHZyxSBk0h5ELw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZreWCF8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016E8606A32D;
	Fri,  4 Dec 2026 15:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZreWCF8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398170;
	b=i+5LXAqsIoVuBd6yHX6TBwguCX30m/RxtbCrYpbiqL+R2WWuH9d0bpgPLnQBE4XG4jc/
	 cNQcPGjshbVoXQBH+z3rLLDg/29YbjC3EBcGPu+NKrKgFU7KKMSlGry7RWyp1vck9SQlp
	 wuWojeniyL6ilDLRHsdNIBEkSiA4yZ9fA2p02pjgc+DcaaMODN1AAF0SUEjsPOh/8WFOg
	 8GdhEcXGn7uRisByXTkr/gFpSPSDjGqz4FWBh/QWpQxv90sbA1jVCOhvWKkmyGjt8fsm4
	 3Y5SuWhoMa/sEXi64TBQp6H6AeRt5QWkv++GhKqulvVhe035xZIxe7jiVS1mODwAKTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398170;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qimlImGU/BTWZEGcamKFlXB5b2+nJ/vkxn6kvHLiIG8=;
	b=BIK5mG2/02PUtHRG9C6VLtc2zBZWVnUnHFJJoeq/eCxtdPTu80KiCd2uUb39R0GPZjd+
	 Rduglin5QeU4moJCGkR6wR4qaxpSR6DErNydM72UO0fePEzlqoAN78XQgzkWdz5E/WY6P
	 1fvC5dt6HxcpM7+KW31cezI6oESr92EP6mB0TxsYhQ25lt2bwIahIckIoMjW81fetYQUz
	 dKS3cnsaiFQdqEVR93pXIzzY+mvRlcZrTTLVN0W2RAbKvyHQP6Gq9lOMQMlgTPPeqW2qd
	 SEAmlqWvA42GYJ/RHKNARBVLiP50AxJxCCiKX7caMgLsQTe1leh6AD2aNpa+D8/V3BA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC1991F00933;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398170;
	bh=qimlImGU/BTWZEGcamKFlXB5b2+nJ/vkxn6kvHLiIG8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kZreWCF8FmAmjdZsRAZCxVr2xf14MWcbZlXtHN8Am4AJtCKkLDqZByFr0hikhbH0A
	 Vj/o6AFB1VCJ7D+laHFyxr8Ia/tyN+h0JhWs74YY/PK9/5SdQrPomgxSxevTCplbok
	 EeN+XR6vmwQu2w9t41KhQDt0FfkeQV2TvZgw9QDy39rI1yg4OH1pm/G5Yrd/RheNDZ
	 ejO6GxvMtadZaAZGuhdnZMIxX28AAhDIK3ZBjX3UL8ROSQ9oGW34H+hMWvn5eP2aYs
	 jh+H3r0b9wJZ9xwcSudg+6GaA4DZok2FKOh7Vmspmv55UJsp1FNaTFEAuFEH6gVNwn
	 znvSmUhRX/IMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2FC164DB9A;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Subject: [PATCH 0/5] Mirror reserved memblock regions in linear time
Date: Fri, 04 Dec 2026 15:29:28 +0000
Message-Id: <20261204-b4-iomem-ev5-v1-0-ccf26a176cf6@amazon.de>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFjcEmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3SQT3cz83NRc3dQyU12jVBMTC+NEkxQjSwMloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loArggzW3AAAAA=
X-Change-ID: 20261204-b4-iomem-ev5-2e4483a4d290
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, 
 Paul Walmsley <pjw@kernel.org>, linux-riscv@lists.infradead.org, 
 Huacai Chen <chenhuacai@kernel.org>, loongarch@lists.linux.dev, 
 nh-open-source@amazon.com, linux-kernel@vger.kernel.org, 
 Ayubjon Qosimov <ayubjon@amazon.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=3875;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=svH8/wD22SrHCW0AVXzMogzpwaxGKIdvvIKPGnmX2pM=;
 b=5XNt4lqnoQ9sKf2u8cx5S/GcTj1utWmr6GrzWoTZxnqXebXjOtNNdUNjx2HmdTtkemxehUNZI
 /Ktskth/dbtDrnu3HTxTjZpCdpZKDPewOiOiQry4PUFo9X1TKv7836+
X-Developer-Key: i=ayubjon@amazon.de; a=ed25519;
 pk=KnzbUPrer2U+2wk5baVXtcZeIH2YKoyiwWDGMJt0X8Q=
X-Endpoint-Received: by B4 Relay for ayubjon@amazon.de/20261204 with
 auth_id=1744
X-Original-From: Ayubjon Qosimov <ayubjon@amazon.de>
Reply-To: ayubjon@amazon.de

arm64, riscv and LoongArch each mirror memblock.reserved into
/proc/iomem at arch_initcall time with reserve_region_with_split(), once
per reserved range. Every insertion walks the parent's child list from
its head, so n ranges cost O(n^2). x86 is not affected: it reports the
e820 map in /proc/iomem, not memblock.reserved.

This matters once there are many reserved ranges, as in the kernel
booted by a kexec with Kexec HandOver (KHO). KHO reserves every
preserved folio separately, and memory preserved through the Live Update
Orchestrator, such as memfd/shmem folios or vmalloc pages, is scattered,
so the ranges do not merge. A host that preserves guest memory through
LUO ends up with about 3200 reserved ranges after each kexec, and this
initcall then takes 12 ms, which adds directly to the time the guests
are paused during a live update.

Patch 1 adds reserve_memblock_reserved_resources(), one helper for the
three architectures. It holds resource_lock once for the whole array of
memory resources and walks memblock.reserved for each of them with a
hint, so each insertion resumes at the child inserted or hit last: n
ranges cost O(n) insertions instead of O(n^2). The children it skips all
end below the new range, so the tree is identical. Patch 2 adds KUnit
cases that build the same tree with and without the hint, and compare
the helper with the old loop on a memblock table of their own. Patches
3-5 switch the architectures over. /proc/iomem is unchanged; dropping or
merging the KHO ranges there would be a visible change and can be
discussed separately.

The series is based on mm-new as of 2026-12-01. Patches 3-5 depend on
patch 1, so I'd suggest it goes through Andrew's tree (mm-nonmm), with
acks from the arch maintainers.

Measured in a 96-vCPU KVM guest on a Graviton4 host, standing in for a
large host, in the kernel booted by a KHO kexec. To get disjoint
reserved ranges, lib/test_kho.c was changed locally to preserve order-0
pages at fixed addresses with a free page between each (the stock test
preserves large folios that merge into a few ranges); that change is not
part of the series. The time is the gap between the initcall_debug
"calling" and "returned" lines for reserve_memblock_reserved_regions(),
min-max over the boots:

    ranges   before           after           boots
    3223     11.9-12.3 ms     0.17-0.18 ms    5

/proc/iomem with and without the series is unchanged except for ranges
that also move between two boots of the same kernel.

Testing: the KUnit cases pass under UML and under arm64 QEMU with 4K,
16K and 64K pages. arm64 and x86_64 defconfig kernels build with no W=1
warnings in the touched files. riscv and LoongArch defconfig kernels
boot in QEMU with an unchanged /proc/iomem apart from the kernel image
size; those boots have few reserved ranges, so they only show that
nothing regressed.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
Ayubjon Qosimov (5):
      resource: add reserve_memblock_reserved_resources()
      resource, kunit: add test cases for reserve_memblock_reserved_resources()
      arm64: Use reserve_memblock_reserved_resources()
      riscv: use reserve_memblock_reserved_resources()
      LoongArch: Use reserve_memblock_reserved_resources()

 arch/arm64/kernel/setup.c     |  24 +---
 arch/loongarch/kernel/setup.c |  24 +---
 arch/riscv/kernel/setup.c     |  24 +---
 include/linux/ioport.h        |   2 +
 kernel/resource.c             |  96 +++++++++++++++-
 kernel/resource_internal.h    |  18 +++
 kernel/resource_kunit.c       | 254 ++++++++++++++++++++++++++++++++++++++++++
 7 files changed, 370 insertions(+), 72 deletions(-)
---
base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
change-id: 20261204-b4-iomem-ev5-2e4483a4d290

Best regards,
--  
Ayubjon Qosimov <ayubjon@amazon.de>


