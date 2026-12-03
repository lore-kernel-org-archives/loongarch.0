Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264412;
	b=fnvnC9uRgm3Z89Bsf3Nensa8NAn2pyG8xtkgk1Rv9S1vPL8VISYRfvk3O43VAWlTJXdh
	 m+qD8OJ7JES1d3Wip8kUde9tVLL+yR9mui//Lb9BGZXAIFr9HgQUq+BoihOR86+87hspp
	 mF+aU8aEIABtFZ839wV2/cAwYVEwEd3MA19JMS1kqYpgChtnHfJNqvz64b75jD4uian2u
	 XAA4AIPfAhqssAX51hYMjbASAdr5L3mZiIXICMjXXoOIR6lmGvsRe0VuOJtTSaepRmiUG
	 yUfQvQFmYeozXTCk7N9PVlhQKVg4BpIzROuyzbYFEZOKeHmRWNDENL9/4OMrf8s7o1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264412;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8pXI14Gc0eWGJNaRar5F3hdPGpQBvkm58CTIBMwDUQQ=;
	b=DhAn1o4Ku3kGGcKODjpLQ6mda5B68WJamziKmh2/9HVG2aOUw7I+oGSDgzpNOxrjBMgo
	 tsy954LkD8uDVxjEVtrFPgHUPQPjDOlpPsnCrXPGvFxQYyVU7YkGZdxM9Ch62M4qAPiPT
	 Fpsp28SNiNfLyf/u1pbDBXUQ2J7LoaZLi1yGT1iFgjp2OXgIyrqXa6FD/4/SQsJfvez8n
	 uFotgwebnfszCgGKERpzu6vkcPnLuaUbd6N7qTdGV/4AdyAj5XA6iD8Llc4/lD2qwUBB0
	 BQLN4CZ/I0ChHvOsfAnaeZpWwpcKwilymI3BvirUWm8Rhn2ZBLhP5D9wr9smJgtZ3ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="lB8Lz/oJ";
	arc=none smtp.remote-ip=91.218.175.154
Received: from mta0.migadu.com (out-154.mta0.migadu.com [91.218.175.154])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2D3606A685
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 02:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C2D3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lB8Lz/oJ
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=8pXI14Gc0eWGJNaRar5F3hdPGpQBvkm58CTIBMwDUQQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796264407; v=1; x=1796869207;
 b=lB8Lz/oJecUdeQUwFf9wuRdjpkQVCQLZ69WSQoTRMRNYUI0NHSV1ALHeTUYyh0IXVoY7hDZp
 rDye1N9Z6iDgxF6guqZT2SiSc+FPz0cBIcr/WDQY0XcN4I62ndZnG+g87i9maiMJNEF2u3na044
 P/YPbAFY1z3Xjx8rnKOXLYHY=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d28ef897923103f2;
	Thu, 03 Dec 2026 02:20:04 +0000
X-Mizu-Trace-ID: d28ef897923103f2
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: rppt@kernel.org
Cc: pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	chenhuacai@kernel.org,
	ardb@kernel.org,
	shuah@kernel.org,
	ilias.apalodimas@linaro.org,
	akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	ruirui.yang@linux.dev,
	guodongtai@kylinos.cn,
	kernel@xen0n.name,
	graf@amazon.com,
	liukexin@kylinos.cn,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-efi@vger.kernel.org
Subject: Re: [PATCH v6 4/8] kho: Add kho_disable()
Date: Wed,  2 Dec 2026 18:19:43 -0800
Message-ID: <20261203021944.11381-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aux8MKSzObmqUBta@kernel.org>
References: <aux8MKSzObmqUBta@kernel.org>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Mike,

Sorry for the late reply.

On Thu, Nov 05, 2026 at 02:53:04PM +0200, Mike Rapoport wrote:
> The idea behind KHO and liveupdate is that the system uses kexec + KHO for
> reboots after the cold boot unless a new cold reboot is a must.
>
> Doing one yes, one no, breaks that assumption.
>
> I don't like a global kho_disable() API. It's ambiguous and fragile.

I see, thanks for explaining. I'd like to keep the design simple too,
so I will drop kho_disable() in v7.

The table is only missing if the cold-boot kernel did not install it.
For that case, kho_fill_kimage() on LoongArch would return -EOPNOTSUPP,
so kexec_file_load() fails at load time instead of KHO being turned off
at boot.

Thanks,
George
