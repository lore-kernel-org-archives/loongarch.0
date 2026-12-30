Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620073;
	b=arEsmuUK2KiTWgGTR0BRvuSi178KBZp0QExTSJKwcGrbl1lkwYKm59P3QAcoRw5bgYiv
	 TLY1wlkT1b9uhAddLX4KHS2j6g8cL7EBSHCXfY0ON4JZHxJmCZH9uDw2tDmSGcblytRQ+
	 9/Ui3f5kE/coqK0yVF2j+ZzGRUTcq+MdqF2B4KrRO007spUic4fifY9c7bRXy0Dz+i+DS
	 O7RGDvl+5qM2MX56vG/U904iivynWHucOEqzCVsLr2vH9bk3Ul4kD3KHMXGtINhmpQLVS
	 JTynbY2/a46CgextecSB3CBT3b4erE9CZw7eUJPV/7qggjRRIKu7t2u+8meX/kesJuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620073;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sO2WJeh0FXVTLAdrJ0A117MOypB9Qc2UxLBOhjSmIHs=;
	b=Ed5yuERWzmCdQj8LLCL3Fh7n8srdSCCdDUkhF/Y3SLQOJctyCQBFDHXTrXMkS6XP3eVi
	 20dqyMh6G7NPyRO1gv9yUtnTd/lxkDJovScujcoHkNIRyhh0CYSFHVKYmRjveXBG3Ezxt
	 oovwNEXso09iQYcC21aLJ+Hi0QPGzeE3ic4afL6n4o9pmlAIXJjzeUT+9CE1YKm8+ivTB
	 NQyLypmKDkQTG2LgkWbC/0irs5D4eFRWg+COZvTLi+QbuJ32DtSNKK2HXxdObVpIqkf5T
	 kGzhpbEb1dtn5zV0Cr7cnrcOkQ4G8qrQoRptXFDki/4Q8w35yaBVsrP+RjoXxnHkDrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tWmdRfGz;
	arc=none smtp.remote-ip=95.215.58.129
Received: from out-129.mta1.migadu.com (out-129.mta1.migadu.com [95.215.58.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DEB606A682
	for <loongarch@lists.linux.dev>; Wed, 30 Dec 2026 08:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DEB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tWmdRfGz
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=zYGIn2uNN6lkXAVNQIwpfUJIMY5bGG0YRNMyp4XVZTk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798620069; v=1; x=1799224869;
 b=tWmdRfGz0AnNyRMA2ZGaKvnbZg9f3PUoPyt9i7K+pwINX7Fe9onDoXXRVxKT1ac8qpTCFt4j
 z6tMxITvif1WEiMD4ISG1D0CVGPvpgn2P0v3Lx8vj+9WTA39je+41gn2/0FLqlcJvMt6jXaVwvU
 SsC236zCAFV4LmKdQuG1si6k=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ab1ab36b1d2ba12b;
	Wed, 30 Dec 2026 08:41:09 +0000
X-Mizu-Trace-ID: ab1ab36b1d2ba12b
X-Migadu-Flow: FLOW_OUT
Message-ID: <dc674856-d916-404b-8584-55f13e850fb0@linux.dev>
Date: Wed, 30 Dec 2026 16:41:00 +0800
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
Subject: Re: [PATCH v3 4/5] LoongArch: KVM: Move page table walker out of lock
 in kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261229081811.3406003-1-maobibo@loongson.cn>
 <20261229081811.3406003-5-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261229081811.3406003-5-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/29 16:18, Bibo Mao 写道:
> kvm_arch_flush_shadow_all() is only called from
> kvm_mmu_notifier_release(). At that point mm_users is zero and no vCPU
> can be running, so after kvm->arch.pgd is published as NULL under
> mmu_lock no new walker can obtain the old page table root.
> 
> Move the kvm_ptw_top() teardown walk out of mmu_lock to shorten the
> critical section and avoid holding the lock while freeing the whole
> page table tree.

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

