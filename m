Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018357;
	b=KEnNVfxMJzgIqee5y5uw8x1zxsT1w/tTl3St7X10pRNALP0/hddGUG4xkvJABcObkPqd
	 8EgNnZREPGCK2WColR+BB8LsZt9Utqm/0Nu+/bTkqr3zsjCdO7INUVPQf974brpmuPa2J
	 cMdEOkR1H5b9kSpPCoLBp+KQA8VTSQ2C0DRvTJESMdIdYeLd4dWn6p3sNYecPAaa6GKAu
	 GPbSHkgSDPYyh0lfJzxsmpXJZOJ0NdvxI6a0NMUcZ5UnEkUgsI17GVVnJbSHKxes+9POl
	 DMhl67WlZZt47MQ+83tAUedniYuWvjv7OTDlZfWtk+9AmY6Kuw4Jgjc/tjbW6Tl45uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018357;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NpgThPSmAN72f3CTy9UrMpTO+UdYRdm7TIyxa4HY58M=;
	b=V7UoShGkO4u4ZepSFEJ6PTs8/Wg+opH+uarDnkJAyFvbmdf9q7eWQuXpN1UbYS/SmnET
	 HBeSfx3b9ha2Ys+FZBsUynMkd+1Xu1ZmR/y2bsP77kVkb/xjJbQahjxLpEECA28oIxQbX
	 bPSKidi8eexxi3+ahMLvZowp9IFF/tocOZ5CPmMqS4TGtj36dRVn9yGCsUQ/vcrmTFEN/
	 Xl8569oN4SQ71N07zLkmSVmWYdP0ippheU8bswyU2ovTKjbYE0K6DBDbFe6NyB/LIa7xZ
	 tomFR0LErUoaaJc+KmvCvjIhRnXJUpHhpwxI0rkxwRLBYH3fwhjvafC4Grh9nlrp+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p0PsZU3m;
	arc=none smtp.remote-ip=95.215.58.34
Received: from mta1.migadu.com (out-34.mta1.migadu.com [95.215.58.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E76606A31A
	for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 09:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p0PsZU3m
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=lKiOp+PUbZAkmTcqP3jI4HnmjpXbLQiEe/IJ8/R5JSU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798018353; v=1; x=1798623153;
 b=p0PsZU3m8jy/2aplbFsoKPvYf8TWfkpdil2joOE1UhxeMECLlC+aq/HmZGSzDzbPYUWMfCmz
 vVcmrsRhmsh/z8cflc5ul6r4xKTVanG2h7Enu3kMxP+h+Bm2Xp3dB6DXY6kL13hs3Slj/tHWOdO
 Q0HbOMjh58WoD02Xv3z1ZPNY=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ea61159877affa1e;
	Wed, 23 Dec 2026 09:32:33 +0000
X-Mizu-Trace-ID: ea61159877affa1e
X-Migadu-Flow: FLOW_OUT
Message-ID: <78ed457a-ae2c-4e07-b409-3294d5b8e748@linux.dev>
Date: Wed, 23 Dec 2026 17:32:24 +0800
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
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] LoongArch: KVM: Remove lock parameter from
 kvm_flush_range()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261222114329.2019762-1-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261222114329.2019762-1-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Bibo,

在 2026/12/22 19:43, Bibo Mao 写道:
> kvm_flush_range() currently takes a parameter indicating whether it
> should acquire mmu_lock. This was needed because some callers already
> hold mmu_lock. However, with the kvm_arch_flush_shadow_all() API,
> the shadow-flush path is invoked when the VM is destroyed, so any
> savings from skipping mmu_lock are negligible.
> 
> Drop the lock parameter and always take mmu_lock inside
> kvm_flush_range() for simplicity.

As documented in struct mmu_notifier_ops, ->release() can run
concurrently with other MMU notifier callbacks.

kvm_unmap_gfn_range() walks the GPA page tables under mmu_lock,
while kvm_arch_flush_shadow_all() currently walks and frees
the same page tables without holding mmu_lock.

If I understand correctly, this change also fixes a potential
race, which would be worth mentioning in the commit message.

Thanks,
Tao

