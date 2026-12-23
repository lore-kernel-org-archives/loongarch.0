Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022199;
	b=e7mxQ2vwecuiS03roeU2NF3R2o7ss53k5e786uVGAJM5nglfSvbL9UvMC2hobRHzLK+1
	 uL3JR0pTxkwzMeIC/Krx1LMTbhYbZNwLkLJY40/rnpYmDgYdM2h2aQ8Z81VuALhEw5zi2
	 ufvhaqmgXChDweC2cZqFxuaUUEcYw3FP8wnUw7GzrbLnZPkOSRD/GsX+LJExI2EyPzYdN
	 1bEuQmz2XsCePW72pLbygBO8nl+uNQ7yVig+oKcWFzFIx4SdWAIBF/CqOzzZoTm335gbR
	 4JySCkW+qXQsTA+JdvK9AkXswzF8vhyy7zAGu+oXndYDmttP7TrUsAvYNi+qxblQVHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022199;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9vrT1CgSB+uKiY6exeNZUFIXCDYeP+rnBRbPDKHHVQ8=;
	b=JbGgM0XFmYWX08H2bDXX4LOPiqGoPUg2Etgx/o44vP9euUtMgIw34w/iKKkz4xJ8jmRR
	 zT1jU+d2cn/VDeNm9lkjCMD9a/QR8MvD81HVsrSthvZpjiwYwpw2136sr3Yzdu0CvNIQu
	 mk4Srw/KDoZ9KkVoc2OLB2koUeGmvVz8XHyLWlUm2mq8sJXhj08agl15a17LhFscihT3w
	 ii85dcNnrNwsZM93m0Wymg8tkhe4gOJGTY3E5xefevZnmpcopP78z7HmLReh/Z+QmLLh6
	 t9xcfFW9SDkDzA8vvAf0OL6s57RjJ/t7vHdzpEyldV69r4f+Gz8+OHU5LpiNqQ+4qQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TfGcpFvG;
	arc=none smtp.remote-ip=95.215.58.32
Received: from mta1.migadu.com (out-32.mta1.migadu.com [95.215.58.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B5E606A336
	for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 10:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B5E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TfGcpFvG
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=yTTBDv5AzKxR0og6pxfepxmSQiUtoMVq14WLCpT10EU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798022195; v=1; x=1798626995;
 b=TfGcpFvGFy89huA2AWuIgIoXtwpH/ovaIP142s1zCiHr7WhGmbarEstlw5tztrDElz99m1Si
 DBOLoSZzq8l8aqgOF3pGbZNjpf7A48xryHbuEGkOjOm3QOukRdmoSRW9cW8kU9EvQMGzvG/oDsU
 yAHcFl3tl92hLsyp1uFDZxW8=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id acf477c08d35c907;
	Wed, 23 Dec 2026 10:36:35 +0000
X-Mizu-Trace-ID: acf477c08d35c907
X-Migadu-Flow: FLOW_OUT
Message-ID: <2147fefa-420f-41e8-b5fe-ccdee052f759@linux.dev>
Date: Wed, 23 Dec 2026 18:36:30 +0800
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
Cc: cui.tao@linux.dev, linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 loongarch@lists.linux.dev
Subject: Re: [PATCH 1/5] iommu/loongarch: Add IOMMU driver core
To: Bibo Mao <maobibo@loongson.cn>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>
References: <20261222120057.2134283-1-maobibo@loongson.cn>
 <20261222120057.2134283-2-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261222120057.2134283-2-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, Bibo,

在 2026/12/22 20:00, Bibo Mao 写道:
> +static const struct pci_device_id loongson_iommu_pci_tbl[] = {
> +	{ PCI_DEVICE(0x14, 0x3c0f) },
> +	{ PCI_DEVICE(0x14, 0x7a1f) },
> +	{ 0, }
> +};
> +MODULE_DEVICE_TABLE(pci, loongson_iommu_pci_tbl);
A small nit. Perhaps we could use PCI_VENDOR_ID_LOONGSON
instead of 0x14 here, as in drivers/spi/spi-loongson-pci.c.

Thanks,
Tao

