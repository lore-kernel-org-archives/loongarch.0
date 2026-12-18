Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587346;
	b=WOGPlX6a+i8i74Zdy1CUjXHt2cZSsebRaXekE8GO5SUl9aOgnsjMZRf+e9Cb5t6YgnMs
	 V9jlZTEfglihPeXnGdO/PaVAKKQ2fWaGCDiQuE4IybhXXaeTmqnewifC9pa5P+g497+Zx
	 mOW68X0wQyTHSELglXOWebLRHqwITVC3Er16hXh+QEXUdsGPdoPk0cP/SciHht6G7qJxi
	 1sT6Q+ffF2IxUgiSzpwfj75hwmE7Z6NKbyDjt3gVsPToyKLY77L2q32WZqmt/K5DqEZah
	 33Kf6D567I+TsYVCVOMSzUiB+dmmbQX/KDJIgymi8KeZZLMo279jLmonpwY3Bq1aMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587346;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jIzoPbXqXn6B64XGrdcVj3PhfA0FkdJq3ZG+w04kljc=;
	b=F68q/x5jOsEsWpfF2rRce+8s5tfPL3AfIB97ZH5Rxlwy05ZNhdfSNmP/xWNx8J4FkIvE
	 sQCJMDGMUj7AXjEn0D1hWI6SpDG7IffEgpbZhq7pb8sYLkFBxhwqKgLTIVC+UUgY2LoTu
	 OBR281K1Sfe8Xe3lgpMDsQgI7s9dNdAT3H3t56Ib3OPoB+wgTd1yyLVmRH3YjdTlp6jZ9
	 rgwvneLBPjw+cRCloqWv68eL8goLIHsZi8T5/b1Vil6YVfSxY1VL1hniPLlTkdA3yWQh1
	 /HiJsv56A6N4w+LlVfxnLzePA0bjL6/dBxnWN5KdDTT0jMG4+dWVTOy8Y3fsTwjcCyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qOnZoiyM;
	arc=none smtp.remote-ip=95.215.58.186
Received: from mta1.migadu.com (out-186.mta1.migadu.com [95.215.58.186])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E5A606A32D
	for <loongarch@lists.linux.dev>; Fri, 18 Dec 2026 09:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E5A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qOnZoiyM
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=VVM1/ORPCCMepZ7X0tGKufRXaRP2OTZOzY1AdqbOiPE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797587343; v=1; x=1798192143;
 b=qOnZoiyMVHquaY40lxlztUtbh38uWu6EDpMxpc+32kMbPa7Su6wwAJArGCFcrl2aGYJkmB41
 g93+6yI2Fpt+kYG2WvKTyd0fZHLnJyYZGpHbI2pARewc+nMLzrjAaJF1IcuvfnT3LRVqoBjfsKl
 VAZQt1v9MOABDMbyzm+zbad8=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id daa13bc1f5206c9e;
	Fri, 18 Dec 2026 09:49:03 +0000
X-Mizu-Trace-ID: daa13bc1f5206c9e
X-Migadu-Flow: FLOW_OUT
Message-ID: <7d97333b-e505-485d-a911-05915c354d92@linux.dev>
Date: Fri, 18 Dec 2026 17:48:56 +0800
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
Subject: Re: [PATCH] LoongArch: KVM: Fix off-by-one in pv_enable_steal_time()
To: loongarch@lists.linux.dev
References: <20261215082615.3477299-1-zeng_chi911@163.com>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261215082615.3477299-1-zeng_chi911@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/15 16:26, Zeng Chi 写道:
> pv_enable_steal_time() checks that struct kvm_steal_time is in one page
> by comparing PFN_DOWN(addr) with PFN_DOWN(addr + sizeof(*st)). However
> addr + sizeof(*st) is the first byte after the structure, so the check
> fails when the structure is located at the end of a page. In that case
> "Illegal PV steal time addr" is printed and steal time is not enabled.
> 
> The structure is 64 bytes and aligned to 64 bytes, it never crosses a
> page boundary, so this is the only case where the check can fail.
> 
> Use addr + sizeof(*st) - 1 to get the last byte of the structure.

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

