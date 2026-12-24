Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091293;
	b=PdYRAoZAYZ+M3YKzIP79c/gM++Y53LGKa2NS15KbHHXnpmhQICGsOhRhacOBc7gSqklm
	 lZWm+T2Kx+/8IPp9POqMcq6wZMciSAQzM3lMIxMekiqOy9tcMAQa0jn1D0tuHFcwzlnAy
	 PM6ahLWEPmtmxgkN4KgtgQNt4VyRjUrWiwjEfxrolAheVTFpmV8/wZgz67/Jo4cRMoqs+
	 dVRBGUrR8AERFYalZw2eWBZm3144bBnXdLwKutvH1iR8jvXp+YeDVMLeQYparBM6noFXg
	 hde4aDFOL0XFhSXsi/NJdEhhVFgW5vKQSXv9agALfGM+MLhkhRX4Kpow1NbkSaVrGVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091293;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9NJ0JT7P2Gxfi6x/diVCBPuNV78SL1z7v7Ic7PqnLNg=;
	b=1+ueJjNkt3qFSn38ZdsF0h8d9BY0mOC/cTvhWyITsHG1q2fbZYkK2fBA3CllpNpHL7ai
	 6Qi4WRU555j8JENSYdgHo0+kI4yptbV4TNpbuV9QthXLzCUyMP+0GkVTbrayqS0ZZO0yb
	 dY+9w+aEQA+Uyzo5QYVjc2DoBk3w9llnWr4oLkP/2rvmSDWRUfCKEBQVP0jI2a7SUQCeN
	 n7eekpPh9h8U+vX2eRv/AO0NV+W9YZsLRWEgetavXnC07/tx6rNT4w1PrF0plJYYrdgvk
	 Gv4hcEBPe9CZhy+uLJ3tqGTPOB+9HQiaLiourHbrHYGdUuQB0IDxGT+ZWmsgjM+PbDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VwU4Upzz;
	arc=none smtp.remote-ip=91.218.175.112
Received: from out-112.mta0.migadu.com (unknown [91.218.175.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F048B606A31F
	for <loongarch@lists.linux.dev>; Thu, 24 Dec 2026 05:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F048B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VwU4Upzz
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=92FgtD1A5MEG1xLKJOLqVUVtATZHULz6Nbvuyf+pqYk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798091291; v=1; x=1798696091;
 b=VwU4Upzz8emRO+Gqt+0nrdW82AZOngrLtPyrdOGbSUssf+dOIxTuUlf/ZIOQqOb0u1k6Q0Au
 queGzCl7zBN9JxfCRElB1P0oGn18duzwXMHxjQnjRcAr5phi7QX5O2fqdrnibmspAa2r2c4cLo1
 /J3jnlMcHquhMJxjYEQJkpGk=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0c7c54aeefada00d;
	Thu, 24 Dec 2026 05:48:11 +0000
X-Mizu-Trace-ID: 0c7c54aeefada00d
X-Migadu-Flow: FLOW_OUT
Message-ID: <dd9f1ec8-f221-4094-8852-fe1ffc15aa0c@linux.dev>
Date: Thu, 24 Dec 2026 13:48:01 +0800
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
Subject: Re: [PATCH v2 4/4] LoongArch: KVM: Move page table walker out of lock
 in kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
 <20261224011801.2691478-5-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261224011801.2691478-5-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, Bibo,

在 2026/12/24 09:18, Bibo Mao 写道:
> +	if (pgd) {
> +		ctx.ops = kvm_flush_pte;
> +		ctx.flag = _KVM_FLUSH_PGTABLE;
> +		kvm_ptw_prepare(kvm, &ctx);
> +		INIT_LIST_HEAD(&ctx.list);
> +		kvm_ptw_top(pgd, 0, kvm->arch.gpa_size, &ctx);
> +
> +		free_page((unsigned long)pgd);
> +	}

Since the PGD has already been detached, could we free the page
table pages directly instead of collecting them on ctx.list?

If we handle the mapping statistics separately, perhaps we could
also skip walking the individual leaf PTEs.

For large VMs, we could also consider calling cond_resched()
periodically, as arm64 does in stage2_destroy_range().

Thanks,
Tao
