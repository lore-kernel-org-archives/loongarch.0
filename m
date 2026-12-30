Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620134;
	b=a+NSpZxAfwWJMBgil3llkR2E2kLKmMKvFlDnRuGXaOlyyVm150YP5sXAU49+1BBH8Npe
	 g+lXaSegeHXp4UUxpDR0YkaT4sEBZD28nT1+G6cjkaxZaBOo0wEMGiGXnPvg6GB33pJpQ
	 VFwtCVtl7SL+Nb5AqLF/EFFHRJ0YSVO62wgLu8g51vBvW8O8/lzJupoOSQb3JP/ASxu+u
	 ieE4+I18BGn2cfJQ/vXnt64l4VCB0tRiCWWgqN+nW8yswxqC8W1QOQHbXTWnqyMrbf7ow
	 Z/Zt4U0DqebmyGFCgBT6Cb55dLlJk79L0rC57yyU/UQJPFsiLYllTGwf+gTqgnH4E6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620134;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PlD2h1f8nO0ySwSnd6p/+VXojyvverpM47DMli3yjno=;
	b=n71rw3Me03pCprSF5dIfl5w6eZ62y4RSQcLr/CYs9nOFOiotNvFJxEDAEhVDvDY9NfQF
	 i0IoIqIrRY1OZEDRaUKOzVcnEGCQY0P74HJl/s798rE+RiYO7Edz3KJg3XfPRku3s79LF
	 spBUf/p29A6tdV9PAt5ea4gaxvleKeDoAFxjHYrUVEDgz+SuytEB+PuaOSwt887V3sUqN
	 Xd3/kWnhjDWMQ976pNVJ1xVW7hOA4P+wOuMzEzd0RzlXTlvxdHDJ8s2rO6Tqk6YfNBQr9
	 iy1xZWZ1kOmATYTXunKtfW4mM3sIgUEETztZ+0Txy4YWC3e7xFYWKTWnuGaCdDg0hEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=reB79YlS;
	arc=none smtp.remote-ip=91.218.175.175
Received: from out-175.mta0.migadu.com (unknown [91.218.175.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1CF606A68D
	for <loongarch@lists.linux.dev>; Wed, 30 Dec 2026 08:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE1CF606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=reB79YlS
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=PlD2h1f8nO0ySwSnd6p/+VXojyvverpM47DMli3yjno=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798620123; v=1; x=1799224923;
 b=reB79YlSt6rGai1gQCCsQiB5NbgONPaOwGbsmNYdpdZHIUXhjW4HQ+wUE0uUiiEjaLF473Q1
 imn20cVLlj182TC4bLZZ/LrVXQpI2Fp9IfsBDb4P76/LoMWjDOCATYniniawnuSoSBwkAynLGFc
 n9pzS6GPbIzKaxMbKl1uDAQ0=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 04c1e87c48f1e9ec;
	Wed, 30 Dec 2026 08:42:02 +0000
X-Mizu-Trace-ID: 04c1e87c48f1e9ec
X-Migadu-Flow: FLOW_OUT
Message-ID: <243ac7aa-997a-4384-9146-edc37acb8aaa@linux.dev>
Date: Wed, 30 Dec 2026 16:41:56 +0800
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
Subject: Re: [PATCH v3 5/5] LoongArch: KVM: Free page table immediately in
 kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261229081811.3406003-1-maobibo@loongson.cn>
 <20261229081811.3406003-6-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261229081811.3406003-6-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Bibo,

Thanks for picking up the suggestion.

在 2026/12/29 16:18, Bibo Mao 写道:
> When kvm_arch_flush_shadow_all() is called, and the secondary MMU
> page tables are no longer in use. Since the secondary MMU page table
> walker is lockless, the page directory tables can be freed immediately
> instead of being added to a list and freed later.

I noticed Sashiko's comment about the additional smp_wmb().
Since the barrier is only issued once per page table page
being freed, I don't see this as a blocker.

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

Thanks,
Tao
