Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368276;
	b=pi7qzbH8PhkfwcneStO+vMx2qZ307+SnvnDuToLuuI+F/OSTZng9jL/dc9vzs+pMeorj
	 dztCIDLkeRf+ozc0K30kv1FXqha/UBrGYmxh0C8txqikDL2Hz4tDHU29mY9xl6zkt++pa
	 CI5HGEt2O9Td0bTXAO1Auv19Ml5/Cph3QguaKml64ojX5QryIitXiDv8OzJUJIg8s0w4c
	 LMHZeObPDvjsKF9c+273nmmYt4d1RTlwi249n3wujJR+aFOk5ZFd6V5nUVa6mTDqEMsvq
	 tOgFFAoN3/JhfXL5MxJ3H2AuI69p381WClYTTTFGdnUxYsfSjt2uscjhT1LbeGppD0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368276;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=RRlKUGc1LfOVr6+HlCnuq2nrEEXDATU3x74dCIQd8fY=;
	b=IU4BGG7M+w8ZbLedcF2QIignE6fETp6L5CZoVGM0Oaw4x7Izpo7+KpwZMGdVEwsHCrkB
	 T/VaBvdOYOn839Tct0Bl7RFRTRfHDweF9EwglmEW+JD7dVQN0Z7mRryEI3g76HguoZawS
	 RgEVhcLxh3VE+4DLNJvIOpKsbRco1++xetFT2k0PeK3YKVQW8QFpIsyONJ08PBR9Jx6xp
	 nVTN8vj8cOq9DOjZwVP1E9irv5QElZp4+SuY0YNJg7j3ZV5CbXCUmnIGrV76R080WeJWX
	 PgE7pwbrw5un6HPLYS6oRtDjiDWBZYqryxgpWoyvEd4AOEj3eXlWN6TFFvksKhz5XTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB456606A32F
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 07:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB456606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxFbWQZxJrYaklAA--.11988S3;
	Fri, 04 Dec 2026 15:11:12 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCxPs+NZxJreWc5AA--.46370S2;
	Fri, 04 Dec 2026 15:11:10 +0800 (CST)
Subject: Re: [PATCH v1 0/4] LoongArch: BPF: Support instructions array,
 indirect jumps and calls
To: George Guo <dongtai.guo@linux.dev>
Cc: chenhuacai@kernel.org, hengqi.chen@gmail.com, loongarch@lists.linux.dev,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 George Guo <guodongtai@kylinos.cn>
References: <20261123043907.20225-1-yangtiezhu@loongson.cn>
 <20261204065654.13835-1-dongtai.guo@linux.dev>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <676ea3e3-ae42-bcd9-b201-2bb575255e9d@loongson.cn>
Date: Fri, 4 Dec 2026 15:11:09 +0800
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
In-Reply-To: <20261204065654.13835-1-dongtai.guo@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJCxPs+NZxJreWc5AA--.46370S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7CrW7XFyfGF47Gry3tF47GFX_yoW8tF48pa
	93Za9FyrWqk3WfuayDua48Cr1rX3Z5trsrG3WrKry5Jr1DA3W5CryxWw1qgF90gr4DAw1f
	t39aqayjqasxZabCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU9Sb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07
	AlzVAYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C2
	67AKxVWUAVWUtwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI
	8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWU
	CwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r
	1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBI
	daVFxhVjvjDU0xZFpf9x07jYSoJUUUUU=

On 12/4/26 2:56 PM, George Guo wrote:
> On 2026/11/23 12:39, Tiezhu Yang wrote:
>> Tested with the series of BPF selftests, here are the test results:
>>
>> $ sudo ./test_progs -t bpf_insn_array | tail -1
>> Summary: 1/20 PASSED, 0 SKIPPED, 0/0 FAILED
>>
>> $ sudo ./test_progs-cpuv4 -t gotox | tail -1
>> Summary: 2/14 PASSED, 0 SKIPPED, 0/0 FAILED
>>
>> $ sudo ./test_progs -t callx | tail -1
>> Summary: 6/89 PASSED, 6 SKIPPED, 0/0 FAILED
> 
> Tested the whole series on Loongson-3C6000. These tests are skipped on
> LoongArch upstream, so I added LoongArch to the arch checks in
> bpf_insn_array.c, callx_func_ptr_map.c, callx_rodata_lskel.c,
> verifier_callx.c, verifier_callx_rodata.c and verifier_gotox.c locally:

Thanks for your testing.
Here is the related BPF selftests patch series, which needs to send v2
once jit patches are in bpf-next tree, maybe after the next rc1, but
can be used to test:

[PATCH bpf-next v1 0/3] selftests/bpf: Enable instructions array, 
indirect calls tests for LoongArch
https://lore.kernel.org/loongarch/20261123045008.23691-1-yangtiezhu@loongson.cn/T/#u

>    $ sudo ./test_progs -t bpf_insn_array | tail -1
>    Summary: 1/20 PASSED, 0 SKIPPED, 0/0 FAILED
> 
>    $ sudo ./test_progs-cpuv4 -t gotox | tail -1
>    Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED
> 
>    $ sudo ./test_progs -t jit_insns,jit_insns_blinded | tail -1
>    Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED
> 
> With CONFIG_ARCH_STRICT_ALIGN=n:
> 
>    $ sudo ./test_progs -t callx | tail -1
>    Summary: 4/77 PASSED, 0 SKIPPED, 0/0 FAILED
> 
> With CONFIG_ARCH_STRICT_ALIGN=y:
> 
>    $ sudo ./test_progs -t callx | tail -1
>    Summary: 3/76 PASSED, 0 SKIPPED, 1/1 FAILED
> 
> The only failure with CONFIG_ARCH_STRICT_ALIGN=y is
> verifier_callx_rodata/callx_rodata_misaligned_read, and it is not
> related to this series. HAVE_EFFICIENT_UNALIGNED_ACCESS is not set
> then, so the verifier checks alignment strictly. The program is still
> rejected as expected, but by the alignment check first:

Here is a related fix patch:

selftests/bpf: Allow unaligned access in callx_rodata_misaligned_read
https://lore.kernel.org/loongarch/20261123045008.23691-3-yangtiezhu@loongson.cn/

Thanks,
Tiezhu

