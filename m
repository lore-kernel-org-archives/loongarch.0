Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085701;
	b=z318z9sNqlfcC+wxWHo1zJd0HPPl+OzWCUUqkFL93anVzXI6X96hsWXu0sVOirhuLFBm
	 xuiM4PrRSu61hr9V2bsK4Skw3FSs3VsPVQ6FWuMhrnsrw4eLSSlL0oGsf95F8qKd9eMY3
	 XJTRboPsizEE5T5Eeco6Xe8R83fpiXlhxvZEMKVQNoz4WVwTmhHAOPsuPIJpMIl3radbQ
	 M537pFRbyEaLLpClPwCHggqumQ916X8PBFLNh5irCBHSlwTzJZUIn2CYlL25a1QsyvnUI
	 aNHeMiKW0wPArKdzyTjPj4t8dWaqxY4A/89hOy8tVgb9Z47nHnH7Vw0uRbctW5Ei/Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085701;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=xSNa+/B48eTL8f4z/iodrISOAK5pkZsoofICN1AOv1E=;
	b=YB/w8U8Rbrqhn2Q6GY2J/coHIrL1+EdDBYBJRzR8JiXy1dWXG6MrU442NScixK5jpWrz
	 5a75RnX6UHHx5mu1APJgeY3lWjFwN4T2XsuF8iobt3kV+rz+2CGL0a3NTPt3PxKge2tb+
	 FhHdTL/v/NmVa+v1E/AG5305PgcD5iWdzPjNamTZf5iY9+XrtAVNJD9c2lM5iZQlgtPxo
	 EoaBIGpKbqwcc9X4Y4zKg1qcgGgXmoKX0gh/vZV4MrJyq6U4ulbwtklGTsFHHIEjjR7Lx
	 I0fyKt8DS28YBXyI0ArLChDMFQ3wwxPMXII/nTYy7FJZI3WgKGoTyoU9PhuRbPV0ueg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2675606A31A
	for <loongarch@lists.linux.dev>; Thu, 24 Dec 2026 04:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2675606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8Bxn9FBnCxrm78rAA--.52223S3;
	Thu, 24 Dec 2026 12:14:57 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCxPs8_nCxrFAZBAA--.62069S2;
	Thu, 24 Dec 2026 12:14:56 +0800 (CST)
Subject: Re: [PATCH v2] LoongArch: BPF: Advertise JIT support for kfunc
 ret_reg_pair
To: Yangyang Lian <lianyangyang@kylinos.cn>, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, martin.lau@linux.dev,
 yonghong.song@linux.dev, eddyz87@gmail.com, memxor@gmail.com,
 hengqi.chen@gmail.com, chenhuacai@kernel.org
Cc: bpf@vger.kernel.org, loongarch@lists.linux.dev
References: <20261221092112.602204-1-lianyangyang@kylinos.cn>
 <c9a0dd08-f0f5-4f51-8e32-19cf00fa8500@kylinos.cn>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <6d0d798c-7dd5-dc51-9e7e-5ced94bca59e@loongson.cn>
Date: Thu, 24 Dec 2026 12:14:55 +0800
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
In-Reply-To: <c9a0dd08-f0f5-4f51-8e32-19cf00fa8500@kylinos.cn>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJCxPs8_nCxrFAZBAA--.62069S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7uw1rtr1ktFy7tw1rGF1fXwc_yoW8CFykpr
	WYkrn0kr4DWryxAFn7Ja17Wry7ZFn5GFWIgF1YyFy5J3Z8X3WxWr1fGwn09FykXw4fK3WF
	v395KFy3Ca1DCacCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUP2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y
	6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr4
	1lc7I2V7IY0VAS07AlzVAYIcxG8wCY1x0262kKe7AKxVWUAVWUtwCF04k20xvY0x0EwIxG
	rwCFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14
	v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkG
	c2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4U
	MIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8m9aDUUUU
	U==

On 12/23/26 6:38 PM, Yangyang Lian wrote:
> Split out the JIT change from the previously posted series, as suggested by
> Tiezhu. The corresponding selftest enablement is sent separately as [PATCH RFC]
> to the loongarch list only.

...

> Changes since v1:
>    - Split the JIT change out of the previously posted combined patch as
>      [PATCH v2], per Tiezhu's suggestion; the corresponding selftest
>      enablement is sent separately as [PATCH RFC] to the loongarch list only.
>    - Switched the Testing command from -n numbering to -t name matching, since
>      the number of enabled selftests grew from one to sixteen. The JIT override
>      itself is unchanged.
> 
> Signed-off-by: Yangyang Lian <lianyangyang@kylinos.cn>
> 
> ---
>   arch/loongarch/net/bpf_jit.c | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
> index 15af1abb5cb6..4779613cc477 100644
> --- a/arch/loongarch/net/bpf_jit.c
> +++ b/arch/loongarch/net/bpf_jit.c
> @@ -265,6 +265,11 @@ bool bpf_jit_supports_kfunc_call(void)
>   	return true;
>   }
>   
> +bool bpf_jit_supports_kfunc_ret_reg_pair(void)
> +{
> +	return true;
> +}
> +
>   bool bpf_jit_supports_far_kfunc_call(void)
>   {
>   	return true;
> 

The code change itself looks good to me.

However, the commit message needs some cleanup
before being merged into the git history (e.g.,
the notes about splitting the series and the
"Changes since v1" changelog should be placed
below the "---" line).

Maybe Huacai can clean up the commit message
when applying, or you may need to send a v3,
that is up to Huacai.

Other than that, I tested this JIT patch on
linux-next-20261221 (with the BPF selftest
conflicts resolved locally), and it works as
expected. Feel free to add:

Acked-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Tested-by: Tiezhu Yang <yangtiezhu@loongson.cn>

Thanks,
Tiezhu

