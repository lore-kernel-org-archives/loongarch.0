Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112597;
	b=W08QdyEyv6b+pazO/KNMKeH32M3v58LFX1Yir4Hgi8TDXhpZbOttnZTbSgSkApTZ5Kw9
	 /ZFplAz6QIEkXQoBsp47i/tfMcBBfSl07LuFQz9P26A0CepRAWQsCL0cD/zcF1SOWFWi1
	 jtLfmfhYKievcZjKZB+DoEzJhz03AXznXMyxdqylmMa6qMZ6NABsg9cJOSYjyxmUFKVal
	 g5XuqDj27rKtbQfD/UF15tCIyaj2cIY/j6QdUIAGS7ElwiHNKFoDaefPRtkIcYsrzPgiP
	 S+Ct7Fqsu0bHtkVMck/iEM86+cALN/kz215l1lmDv92mDMOI02rAlg6cMq5xm4oZKqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112597;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ikdeaaeQRTeKFqLHFUXgCpT78dT2PeUGjeeJLjsHyRo=;
	b=nJ5KndZZ4YwCc6bSEoFHC+tdZoeNf42HuuTYz24mKCjBthaavMJPt0rRxwDXgQhSDlI6
	 4zl4QHD1lyarO8q6FxNnKTw2v6e/MgIqmq/oOJ/k28XeUVA+V9REtU+8x125Kpwf//E1o
	 z5dSNzQ+zXvsL8Px617UT00km3NXnA9DD/1OeidyCf3JYtamUr3fiLJwZFFGiOgJ/s0pV
	 ei/ee+Mdw7mAXT4rWXl937JSPWl5NfoLzWX6agK+eDAMx23fzwPONMpRirGrlL7YCBvaU
	 JAVWOxhn6w7FKUHT+Vrjr8CELV/RzKvH8K8rwRKstdu9nUWFteaB5v/vitYp6e9SC/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FirSiI7v;
	arc=none smtp.remote-ip=95.215.58.126
Received: from mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB4C606A325
	for <loongarch@lists.linux.dev>; Tue,  1 Dec 2026 08:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB4C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FirSiI7v
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ikdeaaeQRTeKFqLHFUXgCpT78dT2PeUGjeeJLjsHyRo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796112594; v=1; x=1796717394;
 b=FirSiI7vK35gS2R4Qmxptr5DPfBVkEPc79LQWQbVB64ddBiLRmxbczLAADABzH7rwAF12974
 KRIeAUGwfY5AmgvSOSbUhbALkE45T2csSdWryeKcYQlNg0v9lo/oCnT6XGk1Q9enrcQ7065HdsZ
 +bCZNURVga4ytAu70UqiVf9Y=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ab3cc96539fa735e;
	Tue, 01 Dec 2026 08:09:54 +0000
X-Mizu-Trace-ID: ab3cc96539fa735e
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: yangtiezhu@loongson.cn
Cc: chenhuacai@kernel.org,
	hengqi.chen@gmail.com,
	loongarch@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/5] LoongArch: BPF: Allow programs 2 KiB of stack
Date: Tue,  1 Dec 2026 00:09:39 -0800
Message-ID: <20261201080939.286311-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a4e07c34-3cb7-caf0-002b-63386b80f726@loongson.cn>
References: <a4e07c34-3cb7-caf0-002b-63386b80f726@loongson.cn>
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

Hi Tiezhu,

On 2026/11/30 19:36, Tiezhu Yang wrote:
> Patch 2 modifies the frame size calculation and this patch
> immediately refactors it into jit_save_area_size(). Please
> order the 2 KiB stack patch before the exceptions patch.
>
> That way, the exception frame changes (s6-s8) only need to
> be added once in jit_save_area_size(), IMO.

Thanks, that makes sense. Will do in v4: "Allow programs 2 KiB of stack"
moves before "Add support for exceptions", so jit_save_area_size() comes
first and the exceptions patch only adds the $s6, $s7 and $s8 slots to
it.

Thanks,
George
