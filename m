Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852946;
	b=180ONvwPrfKli7LgkHaqqsUCkPNqWmIhLXQ9aVmHUWcX6PSTyJhYcmozzaczTlHB2P92
	 owGV3klpoUv3f0mOkbmhaIN5E6bKhIN0dqtEbr9kvqEcxq8d0tXS1W5tVnkQ+GaYMW2ia
	 0p1KQJayO2h/IzLggvNsma/vJSQjcTJ9/u0fnL2bbsHYMmaM/UaGRGMr7gHoCRkbNWg+L
	 rPstLsxncAVwAE8c8p22bsQ390YG77J+/L07vEVY8fEgZukHVz2HXzGEshgvg3M80vaAH
	 +Ou0/ck40RTeDpSWul+8/uj8pV5VGXIzI3eA76toZQ2E75+DUY18FyXkvwXIEWITrxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852946;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=0yKG6KGENxMEF/VHW11nMR6+HWoYyDS73/FWX/fqoPU=;
	b=IlGkw3LigsF48MNEATpQ6OHO9wjqTM9/R11MZi6+Lsm+Q/SagyB3bvpB+2G9nSEoRMC5
	 WrDRIDjWeRDDaGi8jiQXv0HOLk+SEqhFu6WNhG9ZR9ilFl0aMSyUgvZR5TSKkJ4xg2EQj
	 Sz92P8nP3gEaSzTAqXXGCmoVlWprni4oo08/OUzp53FuPIZlxn/sWTWPtM0czznhPngh4
	 o51VRtCkyg40Cp4JiGNQc1fVDzEiHl/FuNBMYanqy2M/iqRczKxO+zqSeVeXqKBM3AGua
	 sFl9oNzYmpc/2XHcCdIQW4++mhq3BgvkNA6iG0EzPB7KDqGLPxoEVr8E73QPKUrbXjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0EC35606A6A2
	for <loongarch@lists.linux.dev>; Mon, 21 Dec 2026 11:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC35606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxytEGDylrRdMqAA--.50454S3;
	Mon, 21 Dec 2026 19:35:34 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxxMwADylr2ew_AA--.33676S2;
	Mon, 21 Dec 2026 19:35:30 +0800 (CST)
Subject: Re: [PATCH] LoongArch: BPF: Advertise JIT support for kfunc
 ret_reg_pair
To: Yangyang Lian <lianyangyang@kylinos.cn>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Yonghong Song <yonghong.song@linux.dev>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Hengqi Chen <hengqi.chen@gmail.com>, Huacai Chen <chenhuacai@kernel.org>
Cc: bpf@vger.kernel.org, loongarch@lists.linux.dev,
 linux-kselftest@vger.kernel.org
References: <20261221092112.602204-1-lianyangyang@kylinos.cn>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <b430676f-d670-02ae-05ef-1ed2185c811a@loongson.cn>
Date: Mon, 21 Dec 2026 19:35:28 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261221092112.602204-1-lianyangyang@kylinos.cn>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJDxxMwADylr2ew_AA--.33676S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7Zr47CF48Zw1kJFy8WFWkZrc_yoW8uFy8pF
	WfGw4Ykr1DGr43JFn7Xa1jqr4fAFy3XFW5Kr10kryDuwnxJrWIyr4fKayq9as8u34rWFWY
	vw4xXa9xCa1DAacCm3ZEXasCq-sJn29KB7ZKAUJUUUU7529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUPIb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
	AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
	AVWUtwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI4
	8JMxk0xIA0c2IEe2xFo4CEbIxvr21lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vI
	r41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67
	AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIY
	rxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14
	v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8
	JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jOiSdUUU
	UU=

On 12/21/26 5:21 PM, Yangyang Lian wrote:
> The verifier rejects a kfunc returning more than 8 bytes unless the JIT
> declares support for the R0:R2 return register pair. LoongArch already
> satisfies the ABI requirement: BPF_REG_2 maps to A1, which is the second
> integer return register per the LoongArch psABI, so the upper half of a
> 16-byte return naturally lands in BPF R2 and needs no extra move. The
> lower half is covered by the existing a0 -> BPF R0 (a5) move emitted
> after every call.
> 
> Opt in by overriding bpf_jit_supports_kfunc_ret_reg_pair() to return
> true, like arm64 and riscv64 do. Enable the aggregate_ret_kfunc_precise
> selftest on LoongArch and allow the i128 kfunc in bpf_testmod there so
> the new capability is covered.
> 
> Testing:
>    On LoongArch64, with the selftest enabled but without the override:
>      # ./test_progs -n 2/12
>      aggregate_ret/aggregate_ret_kfunc_precise:FAIL
>        "kfunc bpf_kfunc_call_test_i128 with >8-byte return is not
>         supported by JIT" (-EOPNOTSUPP)
> 
>    With the override:
>      # ./test_progs -n 2/12
>      aggregate_ret/aggregate_ret_kfunc_precise:OK
>      Summary: 1/1 PASSED, 1 SKIPPED, 0/0 FAILED
> 
> Signed-off-by: Yangyang Lian <lianyangyang@kylinos.cn>
> ---
>   arch/loongarch/net/bpf_jit.c                            | 5 +++++
>   tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c | 2 +-
>   tools/testing/selftests/bpf/test_kmods/bpf_testmod.c    | 4 ++--

Please split this into two patches:
one for the JIT changes and one for the selftests.

Usually, the loongarch-next tree takes the JIT patches,
while the bpf-next tree takes the selftest patches.

For now, please submit the JIT patch to the loongarch
and bpf lists.

It is also recommended to send the selftest patch as
[PATCH RFC] to the loongarch list only (without the bpf
list) so reviewers can easily test it.

Once the JIT patch lands in bpf-next (i.e., after the
trees converge), please formally send the selftest patch
with [PATCH bpf-next] in the subject to bpf@vger.kernel.org.

Also, when preparing the selftest patch, please enable all
the remaining related test cases.

Thanks,
Tiezhu

