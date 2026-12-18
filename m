Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587415;
	b=PhzoRcQQVrusEZv2Tk3TLWz8ULJibhcnZKW3ZKzed553jtDhKibo+frWU+Y2XzINcVNU
	 NcsHHn/ilHHl3vtgpL64VuBqIYzVSn+wR/k4bVunfCRQhskeNrNEYey9856yim2OeGmS9
	 3o+q/5RReM8qYLz5WYCCix2cQsJnpGWGPWaPwrUQeQhxRNtN5B/CpSPk3K179IOAGgZpQ
	 n51Zg64mVx6vpxhwedBGyibt2iCocPDiqEL5u/Rj1jusLc7IvR/xgqj0s/QJ0vHeUlwDh
	 Usk15QCo87ybQQ3l3LYsMNRt/zhLXRa7Wml7SIhxr9nD5exp0XtO6Kns8qZRQpuec0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587415;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iF4jjGrzZWEgDiYDXD0oHgM+uIcfrkDpxRPBs1PZvhA=;
	b=WaLQflWnoyOoWUsJd6WDBqArijaWKz5EsAOhO6ev7DrdmX8kZUTqPxU3Ya4yS0x1HBok
	 T8r/l1/A6+mJP37uDrrNqtp2dTmX231SVyW+b/UyV6KiWd1AstqcCnn04sd30Lgmi4DB/
	 y7kKF/cwwRZ2UqqFxz1UsND1ifvAW0d0IUVB7ee6TggL0BBinLAI62MmSK9hIcwqcOmFE
	 A+M+tBYjqsGMm1nvyqXMVlFeFldRbx5U3Zt6w6wEUAxA35NUDBYy1oKCdYBloOxjqvKdM
	 EEQaT4pQjyfhfr3wbrl5X/lkinN45mkt1gGRF6T+OUHSdYGuthXK3H7N0tWa4IPaClw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UsclH4c5;
	arc=none smtp.remote-ip=91.218.175.246
Received: from mta0.migadu.com (out-246.mta0.migadu.com [91.218.175.246])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDD5606A336
	for <loongarch@lists.linux.dev>; Fri, 18 Dec 2026 09:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDD5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UsclH4c5
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=apHrjbGRAK1NfdaJOJz0PDgQt5KON7+RachtTt/nwMM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797587410; v=1; x=1798192210;
 b=UsclH4c5GRHVnTM/cJi5ZRyZjZHZ3KjmETQcJaXqwbO9kFkWEDMUi+E91zhWS6w7/5GtgbSQ
 PXH2GgzV4L4s5dN2Ef0dd4e7bFTVSdxLAkS4a0lIl+6a+GclfgrhhFMZ1uY2RQ1FoMerUpmjWF2
 2V4ZIEulHRycb53icwq6D48U=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f21a232ee22bf1c4;
	Fri, 18 Dec 2026 09:50:10 +0000
X-Mizu-Trace-ID: f21a232ee22bf1c4
X-Migadu-Flow: FLOW_OUT
Message-ID: <8a49002c-7e6d-475b-abd4-6f25bd734370@linux.dev>
Date: Fri, 18 Dec 2026 17:50:04 +0800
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
Cc: cui.tao@linux.dev
Subject: Re: [PATCH 1/3] LoongArch: KVM: Disable preemption while updating
 steal-time cache
To: loongarch@lists.linux.dev
References: <cover.1797456751.git.avagin@google.com>
 <20261216225235.1537849-1-avagin@google.com>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261216225235.1537849-1-avagin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/17 06:52, Andrei Vagin 写道:
> kvm_update_stolen_time() runs from kvm_enter_guest_check() with
> preemption enabled while vcpu_load() has registered kvm_sched_out().
> If the vCPU thread is preempted during kvm_update_stolen_time(),
> kvm_sched_out() -> kvm_arch_vcpu_put() invokes
> kvm_vcpu_set_pv_preempted(), which also accesses vcpu->arch.st.cache.
> 
> This creates two races on vcpu->arch.st.cache:
> 
> 1. Preemption inside kvm_gfn_to_hva_cache_init() can expose a partially
>    updated cache to kvm_vcpu_set_pv_preempted() (e.g. updated generation
>    with a stale memslot pointer on a memslot change, or updated gpa with
>    a stale memslot once kvm_gfn_to_hva_cache_init() updates *ghc via a
>    struct copy), causing a stale memslot dereference or an out-of-bounds
>    set_bit_le() in mark_page_dirty_in_slot().
> 2. Preemption after kvm_gfn_to_hva_cache_init() succeeds and before
>    mark_page_dirty_in_slot() can let kvm_vcpu_set_pv_preempted() fail a
>    re-init and set ghc->gpa = INVALID_GPA, causing
>    kvm_update_stolen_time() to pass gpa_to_gfn(INVALID_GPA) to
>    mark_page_dirty_in_slot().
> 
> Disable preemption around updating and snapshotting @ghc (hva and
> memslot), and pass the snapshotted memslot and local gpa to
> mark_page_dirty_in_slot(). The memslot remains protected for the entire
> function by the SRCU read lock held in kvm_enter_guest_check().

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

