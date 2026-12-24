Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086150;
	b=v1GSXOYmKIJQgimW9buTLko23qSF14yn/n1UH7OTPcvQcvVc/sUkVgsY8b6mrfZsKS5s
	 7tBRFBZbiMBW9hh9Ok9nq+VR1pwA9r9hQ/qZI6xQcogqj5i9u1NINvw2xwxL2HOH4Cd76
	 O+4vwWCpkLw0V6yMGtAwdv+NDa6xR89yYUkCiba8iUJrX4o1Mc740+jSQRINsyl4wC+hT
	 VpFgeuxeRHqgGKCUsP1AGuuWiRG1PfVwzAWRcJEXDlwcZ0NznlptPiftdiwqpzPS4vVHQ
	 R++VKOZp0QfuGjzG0KFa4ZTZ7SwDU+8XihRP41KPh7BxoV4+wUNL5HTAe6rNwItkTuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086150;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=mRvlHPpsqHSQozm0x5ZK/KJdzsb7w8Ka1HRCcKrMRq8=;
	b=cVHQ1hMQfRbWUzd3dGcuX0bV4oKojl+URpdKdJ1Cqo5j65ks7QAghwlCD1k0nm2tQx6F
	 wZlzaxl947NVqNhksGz3tHg6onDiYyFrPrTBa8dU/imdjJYNeWbwV4ndlr9+FAbVxSIXs
	 18sSbaXMUAkQwpaTKaHV5ZAg28Nt2AinQiG3HCFvyKu7ZTSWgNttQfTAE8AihrULoeCVk
	 5Omq1gCyhm8tk3ufJZmEo1rQhoys5mGTlTTgadpQp6YCI1KUQLuplIN1JUZKfnu+yBfV0
	 hjtY2+2jO0u7oRNCyCkkfZm90kvt1z1flBCM55Emo/y7Pl19X2G0yUsjw2msRXHR+eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A550C606A31A
	for <loongarch@lists.linux.dev>; Thu, 24 Dec 2026 04:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A550C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxNrUDnixrHcArAA--.24752S3;
	Thu, 24 Dec 2026 12:22:27 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCxtMwCnixreAZBAA--.36119S2;
	Thu, 24 Dec 2026 12:22:26 +0800 (CST)
Subject: Re: [PATCH RFC] selftests/bpf: Enable aggregate-return tests on
 LoongArch
To: Yangyang Lian <lianyangyang@kylinos.cn>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>
Cc: loongarch@lists.linux.dev
References: <20261221092112.602204-1-lianyangyang@kylinos.cn>
 <4fa98ea0-2e09-4b8b-a339-a33c33acc97b@kylinos.cn>
 <2db1065b-7dde-439a-b6d7-7a91a66512bc@kylinos.cn>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <83e0f727-40fd-3696-2c77-566531ec05fe@loongson.cn>
Date: Thu, 24 Dec 2026 12:22:26 +0800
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
In-Reply-To: <2db1065b-7dde-439a-b6d7-7a91a66512bc@kylinos.cn>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJCxtMwCnixreAZBAA--.36119S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj9xXoWrtw43AF15GFW3ZF1fXw1kWFX_yoWDWrbEv3
	97W34kCas2qF1xCa47Cr15ZFZrurWjga15AFykXr4xWa4fWa1fXFZ0k34Fv342qFyrG3s3
	CFs2qFWIkr47uosvyTuYvTs0mTUanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUbfAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_Jrv_JF1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr1j6F4UJwAaw2AFwI0_Jrv_JF1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_
	WrylYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CYjI0SjxkI62AI1cAE67vIY487MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j
	6r4UMxCIbckI1I0E14v26r1Y6r17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwV
	AFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv2
	0xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4
	v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AK
	xVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8EeHDUUUUU==

On 12/24/26 9:30 AM, Yangyang Lian wrote:
> Hi all,
> 
> A quick note on this RFC: the first hunk of
> tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c was generated
> against an older tree. In the current loongarch-next branch of
> linux-loongson, `__log_level(2)` has already been removed from this
> file, so the patch no longer applies cleanly.
> 
> I will send an updated version based on the current loongarch-next
> tree. The code changes themselves are unchanged.

Given that we are currently in the merge window
and the next trees are a moving target, there is
no need to rush a respin of this RFC patch right
now.

You can wait until -rc1 is out and the JIT patch
lands in bpf-next, then rebase and send the formal
selftest patch directly to bpf-next.

Also, a small tip for future submissions:
please send new patch versions (v2, v3, etc.)
as standalone threads rather than in-reply-to
the previous version, so maintainers and tracking
tools don't miss them.

Thanks,
Tiezhu

