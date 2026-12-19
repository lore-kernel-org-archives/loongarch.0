Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657897;
	b=Pw3ImbK+isL/wCrbNKDbTvQ2DmuMcGDOmeZpWgCR5PNlDehAt4pzwZY9a/+rsZlxvoF5
	 9n7mJYSePkBim2xxRSCJtfCOTT4RWzY1F/zX2dAOHxFRajC4Zt4ydlWnZhWoZfQVY7PZc
	 cPZeiScGcCQWN1hZ5GfCOJQIjLDk+wGkOYN8eWkSP8YOts0JulrwusrDdSnaWV7v9P6/w
	 yC8ueHBbaJez55E3BZLkKpTs2HP3KOyXgwyids8T1SgGhNjDqBAe0y93R2/XpoYKM9dQI
	 daxYo/hi6aMDtsivh26BFr0NtAXnaK5q+iFqh2UvhAbLa7Q11dHThrOAQP3fqBEHp/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657897;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ud7uiuuMieUhHhRaY7cLu6sNe7HJszqIHEifA0K2rcM=;
	b=r2MzBFNPmV7pOFQ2n0pFeV5wb5IbwSjNHp5cOFxJziVNmev46SFfM99NJihsY/ds4Ra8
	 obJtM8V3uo2vbKdcbJD0yXN3M6cb4IKFb2am42Ch/64v4uzriYPQjBxUA/yjGjQVG7wg5
	 9084IYxlzXAcDntIywXwtMtBizVD2ByrLfCDKAyofzan7KHTOMX5byvJOuvruL3DURTvn
	 8b2950cNWKYkU8/sqEYocAZLNfmM7FOAlZYf/Ciw3IBGX0o1pUyiwDsHGTWEssnVx3TK0
	 VYTanGbiN9iJauwiv6D6id9CrrigDPokX96GoTciRjOEP/HAzTDs1TtLKdquJZtXZTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b2VhbrUl;
	arc=none smtp.remote-ip=91.218.175.220
Received: from mta0.migadu.com (out-220.mta0.migadu.com [91.218.175.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4917606A32F
	for <loongarch@lists.linux.dev>; Sat, 19 Dec 2026 05:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4917606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b2VhbrUl
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=rKxgnm4UJABFHz1K1HPNexj1wFfbC1DhTyelrXOogp8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797657893; v=1; x=1798262693;
 b=b2VhbrUl6E6Tgx8d39DSLa93Fdxf+oo/o4g/FGHF4qJ9vWaU//77P6E5KXNn/casAdHxO6Sv
 R2mDApL3TwNGQFiZziWr+vBG51B4qL61SfVV2uIL/PR1dE0O9dKbntiaoEGr8ilR2AiC7C0tv8B
 98/EC/z4Xyyd+SHX75ZpX/0c=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 78a7675e3d5dabd4;
	Sat, 19 Dec 2026 05:24:53 +0000
X-Mizu-Trace-ID: 78a7675e3d5dabd4
X-Migadu-Flow: FLOW_OUT
Message-ID: <fb4b177e-92bb-4d63-bddb-8dda260c7516@linux.dev>
Date: Sat, 19 Dec 2026 13:24:49 +0800
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: cui.tao@linux.dev, WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org,
 loongarch@lists.linux.dev
Subject: Re: [PATCH] LoongArch: KVM: Don't write emulation results to $r0
To: Haichen Wu <970308389@qq.com>, Tianrui Zhao <zhaotianrui@loongson.cn>,
 Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <tencent_AB5D379B053955DCEF6A55923421DD276B05@qq.com>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <tencent_AB5D379B053955DCEF6A55923421DD276B05@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Haichen,

在 2026/12/18 20:16, Haichen Wu 写道:
> The LoongArch register $r0 always reads as zero and writes to it are
> discarded. KVM does not follow this when it emulates an instruction: the
> results of CPUCFG, CSR, IOCSR and MMIO read emulation are stored in
> vcpu->arch.gprs[rd] even if rd is 0.
> 
> The guest entry code does not load $r0 from gprs[0], so the guest still
> reads zero from the real register. But gprs[0] keeps the stale value,
> because nothing clears it except KVM_SET_REGS, and KVM uses it as the
> operand of the instructions it emulates later. For example, after
> "ld.w $zero" from an emulated device, "st.w $zero" to a device writes
> the old load result instead of 0.
> 
> This was seen with a clang-built Android guest kernel on QEMU. Tracing on
> the host showed the virtio-pci driver executing "st.w $zero" to select
> feature word 0, while KVM passed non-zero values such as 0x21 to QEMU.
> The driver then read the wrong feature bits, and virtio-gpu came up
> without 3D support. A load into $zero is what a compiler may generate
> for a readl() whose result is not used.
> 
> Discard writes to $r0 in kvm_write_reg(), and use it for all registers
> written by instruction emulation.

The fix looks good to me.

Besides MMIO writes, a stale gprs[0] can also affect CSR, CPUCFG
and IOCSR emulation. For example, "csrwr $zero, csr" could write
a stale value to the CSR instead of zero. The CPUCFG index and
IOCSR address can similarly be wrong when rj is zero. Keeping
gprs[0] zero fixes these cases as well.

Since you already have a test using the KVM API directly, would you
consider adding it to the KVM selftests as a follow-up patch?

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

Thanks,
Tao
