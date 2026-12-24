Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075821;
	b=mhlXltdUxHIUAvIwahZJMOyAnec4SOZN9iQ8pSbtcpvNw6NPez3Gchz3q02PiX/+sWUx
	 BJ5PC/Ppj8ToDN5iflMtUhVdN571Xjtu6O1vD985XBbkseHfYc7AUh6H6qYamsAvN1yiM
	 sjlvSgjTiM0kB6XECJd755bMkYAxL462mLP4HaDq1sIFkJipxll2zhuVEllDRLRgKX73h
	 YcW96gppigeIGS1ygD/+DoHF9/5WUnqq3fo6qnAgJ8RlcjfAG5MVHAk8xhxDHtSDiJiMk
	 T8mrUY4eFQThp4tdayioxNVafIGEvUUR3YrWTDuSrl3dFGnqA9THlRPLqGXuJ+SSvXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075821;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UTgMUpNJNaJHwZBi66zfO5iKiUmTsqkdVDVEc9VTqO0=;
	b=bg3bkS8hFxbAJO/yt7i37lsklj1l6nkVR5tDNyLPZ8IQyt57kCds5r4EEPWCMS8bFVMo
	 9Xy4BbHzX3MGMk3/toqca8b2y1GVmsF3OhFeo//IqKAOFuMBddxWHkDNT18eh/yJiKEd2
	 QC8fAkKQMEMvIQyWj4CisAMNkuno7hQidAYG8+hlUPUJrVKUmMqwH6LTQcIpyerkhYfdO
	 eZ804cXGqUxeW2SLqqWbB7an4sLs4ZoFzo1uCzRc/S32c5cIJICLzYgFuilgSiPHAtwfg
	 WmTzdD1Gp1JkvMXNnSHWRCWHSKINb1hZnXyeDX2c6RKTJGzhlKS5xcQsAEWzJL7GaXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34FB606A333
	for <loongarch@lists.linux.dev>; Thu, 24 Dec 2026 01:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E34FB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 910ceb22ff3911f19a56ed5b684f684d-20261224
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:70c5972a-3d03-4270-b2df-5d0472ce7d0a,IP:0,U
	RL:0,TC:0,Content:-5,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-30
X-CID-META: VersionHash:7db8b62,CLOUDID:99b8a0fc17f2e14b5157c5aead4c1b4a,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|865|898,TC:nil,Content:0|15|50|99,EDM
	:2,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,
	AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 910ceb22ff3911f19a56ed5b684f684d-20261224
X-User: lianyangyang@kylinos.cn
Received: from [172.30.80.68] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lianyangyang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1104456667; Thu, 24 Dec 2026 09:30:13 +0800
Message-ID: <2db1065b-7dde-439a-b6d7-7a91a66512bc@kylinos.cn>
Date: Thu, 24 Dec 2026 09:30:10 +0800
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
Subject: Re: [PATCH RFC] selftests/bpf: Enable aggregate-return tests on
 LoongArch
From: Yangyang Lian <lianyangyang@kylinos.cn>
To: Tiezhu Yang <yangtiezhu@loongson.cn>, Huacai Chen
 <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>
Cc: loongarch@lists.linux.dev
References: <20261221092112.602204-1-lianyangyang@kylinos.cn>
 <4fa98ea0-2e09-4b8b-a339-a33c33acc97b@kylinos.cn>
Content-Language: en-US
In-Reply-To: <4fa98ea0-2e09-4b8b-a339-a33c33acc97b@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi all,

A quick note on this RFC: the first hunk of
tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c was generated
against an older tree. In the current loongarch-next branch of
linux-loongson, `__log_level(2)` has already been removed from this
file, so the patch no longer applies cleanly.

I will send an updated version based on the current loongarch-next
tree. The code changes themselves are unchanged.

Thanks,
Yangyang
