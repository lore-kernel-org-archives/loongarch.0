Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090976;
	b=QFvxQtFKJPlPk4QF9vngPGCSKpmLn2Em+TnZAEBYKobye5Z/hsK43JRZJPecl2e6O5vq
	 pgfVVpDEUb4BayazmYIZLt8LXzkzYIV6wfYSb9+QDopsUAXyVg/F8Jj6v5DgRRZqRwxpd
	 dda2HHJojozmu/JkfAe+Qn4gRW64mKtYumAQxebRz+5Vvy+ypETl0WHm7Vlm9HNod5M3V
	 fOg7ufwEZUXHFh5ZrKv7d7hWp8noiWke3w6JNMM/yHd67qbRdNpG7kBpO/9Ksgk34MEWQ
	 sOISCevz3pLQiCsBzsw8231d7bYbPsUuztCnxc/F/NsrQ6PN7uQjqL+jvulFMUcCtfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090976;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WqrZVCcRG2CX1D3yEF6IfK9O2fBUlk5FKzjRIGHqJPI=;
	b=ppuJtqgeq5IWKu1RIBaeXnYt/R8TSfXVWY4OEdMO95MQzJuGTq9vA8T+vL8qEFBfLWfN
	 XwRck15P0NEOZn7SzB9hX4ItehtNR87GDo4PEtmRWxXHb8pWY5a4UOQank1XK+kwkG3ti
	 nEtxBFiTWdghJ6P9GeoLMIAoyF7/OkEJsY6B6yPQrcMduPDaWRzywMXsCJyWOPBAgIebb
	 /2Tdo1yvuCEf+pYbWC7LaUI9JqtJnzp1I/YmotF5pPCGxhKqicPRri7C8Lm7tPpJZb+8V
	 8UYzWbmGBq6JwZJfzhhBxPWApX7/LBdYLc7CQIi3qonV8N1AZRiu4NtzBRynmrON2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tS4ndX4S;
	arc=none smtp.remote-ip=91.218.175.84
Received: from out-84.mta0.migadu.com (out-84.mta0.migadu.com [91.218.175.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C676606A31F
	for <loongarch@lists.linux.dev>; Thu, 24 Dec 2026 05:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C676606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tS4ndX4S
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=WqrZVCcRG2CX1D3yEF6IfK9O2fBUlk5FKzjRIGHqJPI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798090973; v=1; x=1798695773;
 b=tS4ndX4SnnL/FtDz/IpExI7863w/PqdYjnpc0V7tHFK8OOWZjoYs6sXq9xb1XoJbXwsJZL+m
 XltIVqhPnQu6woEJKSL0lu8a67BbiDrlk2OfY50Y+j9g8Y+TsS3e8gNMRC+EvAWnpZIH/lO7T1U
 PeZPYqr3JsRKwNIQnpgkcz4c=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 90e30b69d12ed0e5;
	Thu, 24 Dec 2026 05:42:53 +0000
X-Mizu-Trace-ID: 90e30b69d12ed0e5
X-Migadu-Flow: FLOW_OUT
Message-ID: <65544465-bb06-4e3d-8107-6aadaa5255dc@linux.dev>
Date: Thu, 24 Dec 2026 13:42:45 +0800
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
Subject: Re: [PATCH v2 2/4] LoongArch: KVM: Inline kvm_flush_range() into
 kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
 <20261224011801.2691478-3-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261224011801.2691478-3-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, Bibo,

在 2026/12/24 09:17, Bibo Mao 写道:
> Inline kvm_flush_range() into its only caller,
> kvm_arch_flush_shadow_all(). This is a pure code movement with no
> functional change, in preparation for subsequent improvements.
Apart from the minor wording issue already pointed out by Sashiko,
this looks good to me.

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

Thanks,
Tao
