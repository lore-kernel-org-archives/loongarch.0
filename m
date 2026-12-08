Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699208;
	b=O8treG4RD32jJsdx09uSHusrHH0l80CzFRz0UKJVn2awjDG7QP2yDqMs5EkPPXT4ss5N
	 tfxmuRvBcper3yhi51wTUDWGjnNQgB5Fv559Ud0gaRLgXB7xn4VXuogMwV8cHnVcESVkc
	 O7ABOOMakj3FxdxqwnMfUFlcuKYjrU3ogE5tDTBlPbFeg9ZXaTL3UiVBG8zCu7/BMShXP
	 tEoqEP6fe1ZJJ7qdBCl7Ji8BJCzBg2eYAz2X8VWhkAMjuQekxGKO/rTCr2RqZQYyVbpsv
	 39Wq/WAvgc4Ax2wcshIR4RfCngETEfF488XLHiOD4NGKAWIWx/pZM1rZiGO5rqCU0xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699208;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=7Vj7+Xc6OL5liRu6spvQWEe+Nnvyn5Uy1AyJKh/s3CQ=;
	b=bzubpa1oydQBfV8nGaOSrQcUHR0t+ASALF/FJ9KpR3wK0xrc90bD8/kfFKFYT0x0Hn/c
	 A7ANaC+uT1VbK+cQ92EGAO8rDEzQBDxe7eWGXbEKQhCpsHVmCc/ItZnfNK2PkqqnHHIRb
	 BMnGdNCErVHumBbbKdj5rC9iAz4ynZGeRXzfyNoGaW3cLRKb9bzaTrNi8Su7+6qw7+VL6
	 EU6eskHr0RAnLgIVADpXeWtHFrGiMWbgK99iIHzG1s3fHtRX3/K2M7XR/7YEQ8sibcgu3
	 lDOELucz+mhUYJJtDtceS6IlzabovAPCVq3JZKYaCiYA76+0xToVWk1jsJv9O9C3VFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3BC3606A32D
	for <loongarch@lists.linux.dev>; Tue,  8 Dec 2026 03:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3BC3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxLNA9dBdr0p8mAA--.14169S3;
	Tue, 08 Dec 2026 11:06:37 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAx1cw3dBdrA2o6AA--.20769S2;
	Tue, 08 Dec 2026 11:06:32 +0800 (CST)
Subject: Re: [PATCH v4 0/6] LoongArch: BPF: Add private stack, exceptions,
 large stack and arena support
To: George Guo <dongtai.guo@linux.dev>, chenhuacai@kernel.org
Cc: hengqi.chen@gmail.com, guodongtai@kylinos.cn, bpf@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261201095106.468000-1-dongtai.guo@linux.dev>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <13fabaf7-4c4e-6209-e78d-6486c465e889@loongson.cn>
Date: Tue, 8 Dec 2026 11:06:31 +0800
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
In-Reply-To: <20261201095106.468000-1-dongtai.guo@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJAx1cw3dBdrA2o6AA--.20769S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7tF4rCFWkJrW8Zr17Xr1kZwc_yoW8uF4Upa
	nrZ39Fkr4UGw1xuayUAa1Igr1SyF95JFWxGa1rtry5tr1DZ3WjkFyxWF4q9F90k34Ykw1F
	v34xCFWjqasxGagCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
	AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8zwZ7UU
	UUU==

On 12/1/26 5:51 PM, George Guo wrote:
> From: George Guo <guodongtai@kylinos.cn>
> 
> This series adds the following features to the LoongArch BPF JIT:
> 
>    - private stack
>    - 2 KiB of stack for programs, the same as on x86-64 and arm64
>    - exceptions (bpf_throw)
>    - sign-extending loads from arena (BPF_PROBE_MEM32SX)
>    - atomics on arena pointers (BPF_PROBE_ATOMIC)
> 
> The series is based on 7.4-rc5 with the following patches applied:
> 
>    1. My 1 fix patch:
>       LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores
>       https://lore.kernel.org/loongarch/20261118071444.10258-1-dongtai.guo@linux.dev/
> 
>    2. Tiezhu's 1 optimization patch:
>       LoongArch: BPF: Optimize doubleword loads with ld.d and ldptr.d
>       https://lore.kernel.org/loongarch/20261118081201.10498-1-yangtiezhu@loongson.cn/
> 
>    3. Tiezhu's 4 feature patches:
>       LoongArch: BPF: Support instructions array, indirect jumps and calls
>       https://lore.kernel.org/loongarch/20261123043907.20225-1-yangtiezhu@loongson.cn/
> 
> "LoongArch: BPF: Allow programs 2 KiB of stack" needs the stptr fix:
> stack stores beyond the signed 12-bit offset range use stptr.{w/d}.

I tested this series on Loongson-3A6000, all related
BPF selftests passed:

$ sudo ./test_progs -t struct_ops_private_stack | tail -1
Summary: 1/4 PASSED, 0 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t verifier_large_stack | tail -1
Summary: 1/18 PASSED, 1 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t tailcalls | tail -1
Summary: 1/43 PASSED, 0 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t exceptions | tail -1
Summary: 1/119 PASSED, 0 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t verifier_ldsx | tail -1
Summary: 1/24 PASSED, 0 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t arena_atomics | tail -1
Summary: 1/11 PASSED, 0 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t libarena | tail -1
Summary: 2/45 PASSED, 0 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t jit_insns | tail -1
Summary: 2/52 PASSED, 0 SKIPPED, 0/0 FAILED

Tested-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Acked-by: Tiezhu Yang <yangtiezhu@loongson.cn>

Thanks,
Tiezhu

