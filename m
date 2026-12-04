Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366787;
	b=W+fl0VS342MTg8zQ87nq10QocHcycZjuzxFo6pAr2KIu80Y78PygRU28Rc5Tm3nANBa4
	 ohvp4CLFyxUw1AvUHTxUoepZh5Y6SKfOw/0SlLn4MTUEEL6UG+kwiTK2Yml4Sug/QTvHy
	 CYA2wIg03swKfHwODEygWxpy1yGeiogdl3DC+7AtWZ1otZA/RzNrsACo9FfA29r2Eyz2Y
	 /tsqa3ZoeetpjhqnWZh1PbeobydLQQ29i05u3qn0mZ547Dgd2tXeH82p+xa4NUFqA60w7
	 BRlID39giVbfL3LGjYqbxYTADOCYAVa63u17Bl2Jt7UgQYIbFi+4JR82isxwcLOJinQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366787;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=cUgkWhtAE2ETOaStG181UFJ1+AzTPEJi7iFug491RYA=;
	b=BZPgDFYtfrQzAqOlP5xWGwWHfpGTJz62ohlUdwptBFt73Js28ErJ11sGDCmMfnfvnLQM
	 wxjODJC8nmlSsIrF7PMPIH5wlqZe/Y5GBFb+N6nGvIzFEivb31s15K2sjdX0+3CrNo5d9
	 edy5aYh4rfO9CASvO2j50U/V9rxeliRztzSI8nCX2Fub+rWxDRiv4vmM/0I4Je04c1LK2
	 MHrPjNzgtzEtQh6J6ZlO+E/CoXa2jbto3A/dN/iybwwLznX4rdLK6BHS7eknzvkLp41mX
	 d6b+2Sto5zwGreHyiwMdd1zN+mTsqi1Tip7UyhIf2B0rsojRbasBzdw4ZfbC+4GSC9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9534606A32C
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 06:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9534606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8AxS_C4YRJrBqglAA--.39969S3;
	Fri, 04 Dec 2026 14:46:16 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxBc23YRJr+WQ5AA--.19078S2;
	Fri, 04 Dec 2026 14:46:16 +0800 (CST)
Subject: Re: [PATCH v1] LoongArch: Only send SIGTRAP for ptrace in do_watch()
To: Huacai Chen <chenhuacai@kernel.org>
Cc: George Guo <guodongtai@kylinos.cn>, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261204035531.10133-1-yangtiezhu@loongson.cn>
 <CAAhV-H5LV-e7sGQ=efuHpBsRYE+DU2YM8KYN_buEboymw7Z=3Q@mail.gmail.com>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <dcb21c27-a7c1-faa6-ab6c-16d4c5604a08@loongson.cn>
Date: Fri, 4 Dec 2026 14:46:15 +0800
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
In-Reply-To: <CAAhV-H5LV-e7sGQ=efuHpBsRYE+DU2YM8KYN_buEboymw7Z=3Q@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJDxBc23YRJr+WQ5AA--.19078S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7Kr1rJF4ktF13Zr15uF1xWFX_yoW8Xw43pr
	Wxur1vkryDGryqqFsxKw47Zay3Cw1vqFWUJwn5t3yDZrZ8Xa9IgFZ3Kw4aqr43Jrn8A3Wj
	qF4vq3WfCF45CFXCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUv2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv
	67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07
	AlzVAYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02
	F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw
	1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8j-
	e5UUUUU==

On 12/4/26 1:01 PM, Huacai Chen wrote:
> Hi, Tiezhu,
> 
> On Fri, Dec 4, 2026 at 11:55 AM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
>>
>> A previous fix introduced attr.sigtrap checks in breakpoint_handler()
>> and watchpoint_handler(). At that time, the aim was to avoid forcing
>> SIGTRAP when attr.sigtrap is 0, but this caused do_watch() to force
>> SIGTRAP when attr.sigtrap is 1.

...

> This exactly reverts f087903018e3 ("LoongArch: Only send SIGTRAP
> signal if necessary in do_watch()"), if f087903018e3 is unnecessary,
> why does it exist?

This partially reverts commit f087903018e3 ("LoongArch: Only send
SIGTRAP signal if necessary in do_watch()"), simplifying the logic
to:

         if (current->ptrace)
                 force_sig(SIGTRAP);

In commit f087903018e3, the aim was to avoid forcing SIGTRAP signal
when attr.sigtrap is 0 so that standard perf test cases could run
properly. However, it mistakenly assumed that perf_bp_event() would
not send a signal when attr.sigtrap is 1, which led to adding the
redundant checks in breakpoint_handler() and watchpoint_handler().

Given that the generic perf subsystem already handles attr.sigtrap
via perf_bp_event() and send_sig_perf(), the extra SIGTRAP signal
in do_watch() breaks perf_event semantics by delivering SI_KERNEL
instead of TRAP_PERF, causing the BPF selftest "perf_skip" to fail.

Just preserve the necessary current->ptrace check, and remove the
redundant attr.sigtrap handling.

I will update the commit message in v2 to make this clearer.

Thanks,
Tiezhu

