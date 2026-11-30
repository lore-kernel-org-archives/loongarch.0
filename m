Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032263;
	b=FnCMTfQIL4oquzt/zbvrD9H6LJ37izkZ4pXnZtfhUHix5Fq2U+V1gdxfE7b6D00TNYrK
	 56bzSMEW8UgFaYW4HN1ZZeqFNYdDCpbQrSYcJrLHkAQ7eii+lo5o+8xlownhbLykN6bjw
	 cNSLtyLGB+y6RwgHsu5zxW83rQavLXV1kGjaClKMa0G2IoN+yU/yQNzE9Uf+B4h3qep4L
	 o/o2ZrMTT06TV5k80qDZyDXj008uNa9HkVKRux0tfXPH3RFzLMsSdyO54gmL1Jnj1lsB3
	 OJ/FOPFKNry1QEcbVdCJaedlDF5iqWL2JBlrICFKyvr+31yOTPkxfp7+lOThBUUIkUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032263;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=Hu7CqjJm1ASOq89K1ALmbiEQL/VVELUyjwr6ve/PlE8=;
	b=00EBgwEF6Rz2XYuGWIkIN0frPfg3V3WxPcV8/ikohoxUTs5MRnLWYpQrEDhGucPooBU5
	 xaukdehUSfiHMr0dTqZFnex2i82nMh59+Aq76EVb4QvrsCNoiYw5zTY2lZKWDTiOiHSQg
	 tWYVfTnX9vX/9pijZSmrNkJDgCiiR/2AptmilyR2dX4XeuAJ29j983drzg5Es9ordl2Du
	 K1nIJTXiASnQ+TVlU6IRWZXmUZ8zef3cqbtx2O/Ybak/w7n9riuTZvigWiKt5f/WcHVeK
	 juw29lLUoVI81oRuHv/W96OQtVGpulKCeWiprTLBEoOgNMckAmvzS4JBf+yYv8oV0mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CC77606A332
	for <loongarch@lists.linux.dev>; Mon, 30 Nov 2026 09:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC77606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8AxX9MCRw1rcT0kAA--.36496S3;
	Mon, 30 Nov 2026 17:50:58 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxFs3_Rg1r9D04AA--.53616S2;
	Mon, 30 Nov 2026 17:50:57 +0800 (CST)
Subject: Re: [PATCH v3 5/5] LoongArch: BPF: Add support for arena atomics
To: George Guo <dongtai.guo@linux.dev>, chenhuacai@kernel.org
Cc: hengqi.chen@gmail.com, guodongtai@kylinos.cn, bpf@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261126034048.7370-1-dongtai.guo@linux.dev>
 <20261126034048.7370-6-dongtai.guo@linux.dev>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <12faac41-62be-eeb6-5706-7788e0a923d1@loongson.cn>
Date: Mon, 30 Nov 2026 17:50:55 +0800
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
In-Reply-To: <20261126034048.7370-6-dongtai.guo@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJAxFs3_Rg1r9D04AA--.53616S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxGrWrZF48Jr47Wr1fKw4fXrc_yoW5Gr1xpF
	4kG39Ykay8JFW2gaykJF1UCw43Kr4rCrZxJ345Jayxt3y3Xr13WFy8KFySv3s8CrWvkryx
	Xr1q9r9Iv3W3JFgCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUvIb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07
	AlzVAYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02
	F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw
	1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jY
	SoJUUUUU=

On 11/26/26 11:40 AM, George Guo wrote:
> From: George Guo <guodongtai@kylinos.cn>
> 
> In order to support the atomic instructions on arena pointers
> (BPF_PROBE_ATOMIC), add the arena base held in REG_ARENA to the address
> and add an exception table entry for the memory access instruction of
> read-modify-write, fetch, xchg, cmpxchg, load-acquire and store-release.

...

>   static int emit_atomic_rmw(const struct bpf_insn *insn, struct jit_ctx *ctx)
>   {
>   	const u8 t1 = LOONGARCH_GPR_T1;
> @@ -429,9 +436,15 @@ static int emit_atomic_rmw(const struct bpf_insn *insn, struct jit_ctx *ctx)
>   	const s16 off = insn->off;
>   	const s32 imm = insn->imm;
>   	const bool isdw = BPF_SIZE(insn->code) == BPF_DW;

...

> +	bool zext = false;
> +	u8 zext_reg = src;

...

>   	switch (imm) {
> @@ -502,15 +515,14 @@ static int emit_atomic_rmw(const struct bpf_insn *insn, struct jit_ctx *ctx)
>   			emit_insn(ctx, amadddbd, src, t1, t3);
>   			break;
>   		}
> -		if (!isdw)
> -			emit_insn(ctx, bstrpickd, src, src, 31, 0);
> +		zext = !isdw;
>   		break;
>   	case BPF_AND | BPF_FETCH:
>   		if (isdw) {
>   			emit_insn(ctx, amanddbd, src, t1, t3);
>   		} else {
>   			emit_insn(ctx, amanddbw, src, t1, t3);
> -			emit_insn(ctx, bstrpickd, src, src, 31, 0);
> +			zext = true;
>   		}
>   		break;
>   	case BPF_OR | BPF_FETCH:
> @@ -518,7 +530,7 @@ static int emit_atomic_rmw(const struct bpf_insn *insn, struct jit_ctx *ctx)
>   			emit_insn(ctx, amordbd, src, t1, t3);
>   		} else {
>   			emit_insn(ctx, amordbw, src, t1, t3);
> -			emit_insn(ctx, bstrpickd, src, src, 31, 0);
> +			zext = true;
>   		}
>   		break;
>   	case BPF_XOR | BPF_FETCH:
> @@ -526,7 +538,7 @@ static int emit_atomic_rmw(const struct bpf_insn *insn, struct jit_ctx *ctx)
>   			emit_insn(ctx, amxordbd, src, t1, t3);
>   		} else {
>   			emit_insn(ctx, amxordbw, src, t1, t3);
> -			emit_insn(ctx, bstrpickd, src, src, 31, 0);
> +			zext = true;
>   		}
>   		break;
>   	/* src = atomic_xchg(dst + off, src); */
> @@ -553,11 +565,30 @@ static int emit_atomic_rmw(const struct bpf_insn *insn, struct jit_ctx *ctx)
>   			emit_insn(ctx, amswapdbd, src, t1, t3);
>   			break;
>   		}
> -		if (!isdw)
> -			emit_insn(ctx, bstrpickd, src, src, 31, 0);
> +		zext = !isdw;

...

> +
> +	if (zext)
> +		emit_insn(ctx, bstrpickd, zext_reg, zext_reg, 31, 0);
> +
>   	return 0;
>   }

To make this patch easier to review, please split the refactoring
of the 5 bstrpick.d zero-extensions on src (using the zext flag)
into a separate preparatory cleanup patch right before this one.

That way, the preparatory patch is a pure no-op refactoring, and
this patch will focus solely on the arena atomics additions.

Thanks,
Tiezhu

