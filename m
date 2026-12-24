Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090898;
	b=1gT4josugEqU/CWzn+iICApxinQ4+yGt1pimgHpDKfPVVUb0kjm43BsrxmfPXaQV0SMg
	 5W4+Rsj1iTK0q3GaYrAxrE6TZ7RtWQcyfczV/zjmpZRUcOJC8ix3dgeTW3IqFx62egnpx
	 ntVmPAEXP9LcdtlnYaUWVOFgbXhfgM4nMjRz/CYwKi3KMFZOv7ga29vnhFqwSUt/HASFZ
	 MqF8L0gkEX8RUVKdYjSSwd2GbLXcmIMedDxtKq5TS96lqiw1atbYIQVXe/Nt5783SVmOX
	 8xMHDmiksa2VrAJnU8I37eoTvXvrMB4uUsr1vG0h4DGmsZui30CT5thp8IivYmZt+tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090898;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jVaR2S+/KqtYUkdcxzk1MxDx+yjEUErKYwEOjJzsGXU=;
	b=sKAkbeZDmf7ODiq7zOs0sjFYME0LNFQHoX57LHvpR0lwlP82KeRsgI6H3/pnYsWc7NrY
	 X47HhVJzoGgTu1EVy2xbgt+Bq6EjjrWTPfFpg54+siVVnBWjiuaLaguTU66hdQyovB0Y6
	 PSxl/330oRRFrtXGyb8/aZnXs6nVQnyeZJCHb815DWyHIgRO7Wm9UHZtfWsCiYOHgKzaE
	 VEepIxuDpcWcYZ4Et4AIYB82ZbXB+SQzHokMuFA+XkU+eBI0uSTQ+lTxRhvL1dspEXw1k
	 cZq1OcRPJUhTy1hUk5a6+rTPBhVqB2gpu1dK99ZBgtIWbQZq7Q0w2yCO+EXzXYzjiyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tu+z9GtK;
	arc=none smtp.remote-ip=91.218.175.79
Received: from out-79.mta0.migadu.com (out-79.mta0.migadu.com [91.218.175.79])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B26C606A334
	for <loongarch@lists.linux.dev>; Thu, 24 Dec 2026 05:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B26C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tu+z9GtK
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=tVimdz7R4kKhQJOoh12JxIftUYQYCEzQuhu+0gU0Mss=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798090895; v=1; x=1798695695;
 b=Tu+z9GtKj+r0NzFDR0En1D4GwBJCKTizHrsGaoytu70JtZMQ0Zk7x32m7lYYY7vaU4N8P2XW
 p2A1oy/IvpeqWU+7CuG2uwVhHRYDsAehvDuLjMzPbQHXXOV1SmmBpXcVypWOg5XCCQ+eYtPvOzv
 80kyv3Ze4ptFywTOgv973hoA=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id e5314f288b906d1d;
	Thu, 24 Dec 2026 05:41:35 +0000
X-Mizu-Trace-ID: e5314f288b906d1d
X-Migadu-Flow: FLOW_OUT
Message-ID: <7353817e-5ef9-4c87-9ba0-ca8914793321@linux.dev>
Date: Thu, 24 Dec 2026 13:41:27 +0800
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
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 1/4] LoongArch: KVM: Add lock protection with
 kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
 <20261224011801.2691478-2-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261224011801.2691478-2-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


在 2026/12/24 09:17, Bibo Mao 写道:
> There is a race condition between mmu_notifier_unregister() and
> __mmu_notifier_release(). Assume two tasks, task A calling
> mmu_notifier_unregister() as a result of a filp_close() ->flush() callout,
> and the other task B calling mmu_notifier_release() from an mmput().
> 
> Here add lock protection with function kvm_arch_flush_shadow_all().

Reviewed-by: Tao Cui <cuitao@kylinos.cn>
