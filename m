Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038083;
	b=fTGYyvmlzEliWzgHob18juiobaHaaZDUpBl4UqLAS/lTKKXS10NOEph+9gXUWXQ9mHLZ
	 cSHqnV9rXHc88AcNUgL9fecR4iiqmF83z7cKARqqU4yxk9if5QnBwADDCtR3/qbiU+Stl
	 nZ3pbeou41e3MOSxocJ6t5KkByrX54UQz5uTRAHlM/OMRPJhElFenziP1s1S2dC5PrF9F
	 +YroufoI8mRrTz+a173Md3VDq+XqBKq1YMhPuLC63USm8SW22npXnXWzzewAneiKUIt9n
	 6qtqXvNr1sG4kC7CZ2NjOjBeoivkJVb1yqfTHUOupW8oC3ZS14oBUv198cHLolLPG1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038083;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=LQQiapfj1xRCZTZPGltGUJanOrK6qiABJ2Dp7EHBfPg=;
	b=LpDJOXOkjHSBwhFgURAlh5Ei7ewfcxc6/uq7TG7yivVoQOD17OmR79TPbPihjsRN0u9B
	 W3N5x6d0VHlNwm+TvJo/EHKiXXJF2zARuQbJZz5efB7iV5MQPyhSwD6Zv4B7dLkMVo3JY
	 mtHxM1Kj84J1EhOyrA83UaetZCr4V2kdoXjiDIkJeW3A0joBgQB467kdFM/IFBv6kJIrQ
	 03TQOMQpTpxeycg0/2hDfak5LRgKv+fgIM8nfX1HLvzZHGFK2oszgaN2DJ02fqlqLBkKu
	 cARsohjHGzf0rosnIceKIHcj3J4f+iJ7+W5vztj8TaAbEnxJlKxykJeWi0T7EvpQ2bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 706A2606A31C
	for <loongarch@lists.linux.dev>; Mon, 30 Nov 2026 11:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 706A2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8CxPtO+XQ1r9kQkAA--.36640S3;
	Mon, 30 Nov 2026 19:27:58 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCx9cy5XQ1rWkM4AA--.18133S2;
	Mon, 30 Nov 2026 19:27:55 +0800 (CST)
Subject: Re: [PATCH v3 2/5] LoongArch: BPF: Add support for exceptions
To: George Guo <dongtai.guo@linux.dev>, chenhuacai@kernel.org
Cc: hengqi.chen@gmail.com, guodongtai@kylinos.cn, bpf@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261126034048.7370-1-dongtai.guo@linux.dev>
 <20261126034048.7370-3-dongtai.guo@linux.dev>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <b4b1b7d5-4c9b-3772-b616-110f74d1f303@loongson.cn>
Date: Mon, 30 Nov 2026 19:27:53 +0800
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
In-Reply-To: <20261126034048.7370-3-dongtai.guo@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJCx9cy5XQ1rWkM4AA--.18133S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29K
	BjDU0xBIdaVrnRJUUUvIb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26c
	xKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vE
	j48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxV
	AFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x02
	67AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6x
	ACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E
	87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0V
	AS07AlzVAYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s02
	6c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF
	0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvE
	c7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
	v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x
	07jYSoJUUUUU=

On 11/26/26 11:40 AM, George Guo wrote:
> From: George Guo <guodongtai@kylinos.cn>
> 
> In order to implement JIT support for BPF exceptions, bpf_throw() needs
> to find the frame of the exception boundary program by walking the
> stack, and then call the exception callback with the stack pointer and
> frame pointer of that frame.

Please reply to the Sashiko AI review comments:
https://lore.kernel.org/bpf/sashiko-outbox-234712@kernel.org/

Thanks,
Tiezhu

