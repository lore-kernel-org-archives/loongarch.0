Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367427;
	b=HRs/mzKs2mrD/sno1OSarVQy1hmCUbzBE8fsQCQduGcdDy4G48ymClLQbCrvHIkWyXsF
	 3Uc2FG3Iv+k9BqFLGzd6NwX+Q03bUR0u+sSZhlKSGdyDtDxhITBZlLM72lb85WHqv4kmJ
	 8HFfQQDGxidt2p4jpDo5OWkPKcZ0EDxsndpiIOWjazYwWckJ+puojIvIQTJIJf2gRhGRs
	 w2CGWZ6oaI2eV4Le115/wnCbwKKK8cHLgiUsDiJ3NsyFsyQPc8FH0bGOSGbe+bKvEt0Gz
	 QAueuc8EV8ncmsv4RwEaKNhSncWOxnK0EDfVuXwuzrYSSKyJqd1M9G8XYD3NRmNpA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367427;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YCw2zcrSdpkQFQUEYPPilJy14G6RYDQLIadoRaEZUe4=;
	b=F4GGJhzAORtL4virsonTeXuj2JMVuitiaAhnJvbo9o46Hrko1kT79aOklsiuNYV5P8F4
	 M85zpH4PTXKtvX1WFN+R6cDTT0DRKWgcTsPENUbf4yV3sV7RorocN573+i7idKeGTQclg
	 m0AMq+AdqEj7NfQfp1nd7A+aJmX5ZPKe5KO2DWD8TJRQqTO4YOd+agrj1XlojE3d1fGk+
	 dvp71Eh21yOn9kcgRFiZ/uVox7FGCaxqbU/7C94ak6eh088sAegsUBW7ucEBcMKvlLrt5
	 EeVGMbvfgEZEG4HS+bn1DnkGr0oZ+dQgE4BGRI+aqIDTqoaDpwIFslrQ7pC/Pqq9YDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rmJ0iBy3;
	arc=none smtp.remote-ip=95.215.58.192
Received: from mta1.migadu.com (out-192.mta1.migadu.com [95.215.58.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D881606A322
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 06:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D881606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rmJ0iBy3
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=H4g61ryDlFM2nx3QEmxhZwa5lyGH9U1RJUJ/svrwgEs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796367424; v=1; x=1796972224;
 b=rmJ0iBy3WMzkTAaNtU06+NHzYiDPCf1e4NBOYMbOIhdH9SAqIs2CDM0xBZIvDY4ek9RIaa/p
 dZpELHdUdlU+HZfddSUDSH/kBYUeAAhRa/uXO0jNvLFndUOCuSB6j6+XFzN5ObXP2PgGooZTuUb
 69abGphlDgtfWbvV5iYlWqRQ=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id dafa76d8770a6c11;
	Fri, 04 Dec 2026 06:57:04 +0000
X-Mizu-Trace-ID: dafa76d8770a6c11
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: yangtiezhu@loongson.cn
Cc: chenhuacai@kernel.org,
	hengqi.chen@gmail.com,
	loongarch@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	George Guo <guodongtai@kylinos.cn>
Subject: Re: [PATCH v1 0/4] LoongArch: BPF: Support instructions array, indirect jumps and calls
Date: Thu,  3 Dec 2026 22:56:54 -0800
Message-ID: <20261204065654.13835-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123043907.20225-1-yangtiezhu@loongson.cn>
References: <20261123043907.20225-1-yangtiezhu@loongson.cn>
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

On 2026/11/23 12:39, Tiezhu Yang wrote:
> Tested with the series of BPF selftests, here are the test results:
>
> $ sudo ./test_progs -t bpf_insn_array | tail -1
> Summary: 1/20 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs-cpuv4 -t gotox | tail -1
> Summary: 2/14 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t callx | tail -1
> Summary: 6/89 PASSED, 6 SKIPPED, 0/0 FAILED

Tested the whole series on Loongson-3C6000. These tests are skipped on
LoongArch upstream, so I added LoongArch to the arch checks in
bpf_insn_array.c, callx_func_ptr_map.c, callx_rodata_lskel.c,
verifier_callx.c, verifier_callx_rodata.c and verifier_gotox.c locally:

  $ sudo ./test_progs -t bpf_insn_array | tail -1
  Summary: 1/20 PASSED, 0 SKIPPED, 0/0 FAILED

  $ sudo ./test_progs-cpuv4 -t gotox | tail -1
  Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED

  $ sudo ./test_progs -t jit_insns,jit_insns_blinded | tail -1
  Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED

With CONFIG_ARCH_STRICT_ALIGN=n:

  $ sudo ./test_progs -t callx | tail -1
  Summary: 4/77 PASSED, 0 SKIPPED, 0/0 FAILED

With CONFIG_ARCH_STRICT_ALIGN=y:

  $ sudo ./test_progs -t callx | tail -1
  Summary: 3/76 PASSED, 0 SKIPPED, 1/1 FAILED

The only failure with CONFIG_ARCH_STRICT_ALIGN=y is
verifier_callx_rodata/callx_rodata_misaligned_read, and it is not
related to this series. HAVE_EFFICIENT_UNALIGNED_ACCESS is not set
then, so the verifier checks alignment strictly. The program is still
rejected as expected, but by the alignment check first:

  misaligned value access off 352+4 size 8

instead of the message the test looks for:

  read of 8 bytes at offset

Reviewed-by: George Guo <guodongtai@kylinos.cn>
Tested-by: George Guo <guodongtai@kylinos.cn>

Thanks,
George
