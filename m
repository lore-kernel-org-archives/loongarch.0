Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093843;
	b=fpPqTG0hRqVinbWFqxGTU8KBmxULgJfTTFvlCuK+yfEmEs8Ibpg+Elam7gvSMV7TF/2q
	 H1KiIg41fiWGXpm9Y+EwUuJtZ86oLL1xIEk6PVcxkqhabu3+XTniORb69M2kRVoJ1YjTP
	 tW69N5HC34dZvR2slp010uWIPImMvnWCrNxq5LQAqAENexIIE+DYL1IteytHNgRhz3a0s
	 xhkorccUe84zkS7fVpWiPglwFuwgtXM/GelwmUJv0M2UrMw5ENu0hB+CA21XFL8i0V+6d
	 gc1gfFeiXUOUHy2BFiuK/icfa7icFrzgP7R848+Z2WKzsxiO6fwu7gg/MyygffBXBCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1cAtktuhZa+6L6ypEHOJxuJQRUmiEkGqS7fZbOX6rtE=;
	b=naIomW4LZ2dKcGpQvRa3GwURyvsvTfjssCfvmnSnHGfoiOidD8hpkjZ3puJMRIdXQlQB
	 VtLCUP1F40vT7oqMpvEzpLuWbk9V3VtNq+KdPhoqBDlNj9/m2PcnY+VdJAXmvnQJSiJnR
	 6YTwwbmZBeQawHgpRxtHZZ+koAfg6hdhbAEXjogLIe41FYUITY+4PgxAleDZgCRUkdo7O
	 kxjYpfU5o6PTcmAfZRNuUfmULjpqWxdYBwwQEWqs8ts3Cp1mvBPLpB1HwFZQswJcTWUFQ
	 IZR6q+tkERvICqmm5oLxS6BUI5upn/t2BElwD8bXFM+8ug5m2HizFhC/ENmL28ATl8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kYW0XqdV;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF7C606A31A
	for <loongarch@lists.linux.dev>; Tue,  1 Dec 2026 02:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kYW0XqdV
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f06c2c371aso32062445ad.1
        for <loongarch@lists.linux.dev>; Mon, 30 Nov 2026 18:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093843; x=1796698643; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cAtktuhZa+6L6ypEHOJxuJQRUmiEkGqS7fZbOX6rtE=;
        b=kYW0XqdVn7jwaoVuCqf4QqNLMLPoNDdGzUb1fQ7TGKgO0LmTcPr7HqLtqb6TbczCrw
         bL4DB3EqvsyBSsqNogyIfYMc5mI6lEaZZvk15/NZgrLBPowpUXyfK8MpARe6XCVdRWrr
         xPZoCgwQh8SnVUEPwlFAqa9UmTHaGhX8sKS3eK49welfCq1cSnLfMrzhC1LosCHNs8Md
         ucsNQq+QSNUhMEplYq7VGbYOcPGb4kMe5NRwRpWX2cYpz8UGEGblpBZ50HLzkl78TDWy
         x2cacRFg8l5+T05Tf83WFifzkNxALQ1dLDvv3uhRgZs4UEN2Q3EiFrdOV7jpOnSQqSio
         d8Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093843; x=1796698643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cAtktuhZa+6L6ypEHOJxuJQRUmiEkGqS7fZbOX6rtE=;
        b=dAQzIXOc7uTH92YAI6f3hWhP7ffFG4Yz5vvHkUFAIOn7b0iXWMLHnHxhBflXyoZNZx
         9bZxOkNybrAnHI5KtuA4+xB9n0/FVzPYRIaEVTMFEKXooO89h3GTvPFk0JSrSqqRpRSC
         tvBaHVqNjV8X0I7a6ZOzx2279TUSPean8rIEsspQQaajdB5DcWSLgo2QokQWphdVXtDP
         xvR5qLg48GzXXAgv1w+dqhwGVT+B6MwF7/z5hJ8ZtBfBngxp5IFX4IksWT60cWiLMwPw
         /vJegrpEBOBBr7/amevcGYKrn1nxJ4iS8FAAX7OuZjR2+ErLyySqXsmhDZ0vsJy67Qd1
         iGWg==
X-Forwarded-Encrypted: i=1; AL+hErFVyTIYldwjZWSpuSststynizgStGudfbyeh3FLuM0dpwmzJkg4cG3ongHpuOzg/CyqMYBZnHnBYwI=@lists.linux.dev
X-Gm-Message-State: APuU4Z+Esx9XgwPSoc6ZnTbjK2fjoT6jQqns0ugvlcIwByJ0fnxkODpd
	QsI/ua3aUgW7qiY8FoBXrCTK7kd0XDvfKhChI2clakYLeKT+uo6f25Aj
X-Gm-Gg: AZFdTZd2Gkqrpf/pheDvplcpndgWTLOnTK5B5HMDxiTSmiMF2XqQiLrBJHfAcerwrM3
	vMVVPwcuk8lAy6JWa0ltVQZyEoCwKr3FHw6f0juMtJNb/pL0bmxwGi9JXLOXcJIJsZXWA+SG1ZU
	dn7wzJ+jkaVmuuwoy33Y9gA9+0eni+Z9d28pdHDGDntzp0xkz+5jmkq6Qbs7SHojcbfzXjLqFZz
	7LdLdFmLVF7yeQfpBNH60Xd8UDD4NhjMGAiOhI2iEwxSPzugfuzf2IQAxLjLHZNs2PUqxdPxnm9
	3TyIYu8WuUxyfYHgcB+WGB+RpfrRV4RHe9K6RumrZgn5xp1QG6ISJaICx1oDtdJiVbz1DatNraf
	duDgeUyUsioBiXhOGvsbvxeozsHoCr5kxsGZOQsbWPb1Z5OKwOFMfKE6T8pt+WfWccvJRjltxoF
	lqZFOtZo7zB3m7FRGAlXwBk73o2CPMOAxptml6+DvePsmboTzSNkImwkmbodSkA5elncdpD586U
	d2sjfMVj+99fMlKxyH0fq11Q3kNpzXqI6csfYLGUsvz5/kC//0QPqJ1AvxoOGXZvuZ/cF0l6qy2
	uGZW42ykk0On6gKS/6srCkNK8w0R8SLL7bE=
X-Received: by 2002:a05:6a20:ef1b:b0:3e1:482c:77ca with SMTP id adf61e73a8af0-4014a2765a6mr35016241637.5.1796093842785;
        Mon, 30 Nov 2026 18:57:22 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc613csm18819966a12.5.2026.11.30.18.57.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:57:22 -0800 (PST)
Message-ID: <a7eb5b67-1e32-4b34-852b-11bdbbade550@gmail.com>
Date: Tue, 1 Dec 2026 10:57:06 +0800
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 2/8] crash_core: fold duplicated memblock arch hooks
 into the weak default
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org,
 iommu@lists.linux.dev, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev,
 rppt@kernel.org, m.szyprowski@samsung.com
References: <20261127090723.741253-1-chenwandun1@gmail.com>
 <20261127090723.741253-3-chenwandun1@gmail.com>
 <6339810b-1666-441c-a8b8-17bfb885fc8f@huawei.com>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <6339810b-1666-441c-a8b8-17bfb885fc8f@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 11/28/26 10:19, Jinjie Ruan wrote:
> 
> 
> 在 2026/11/27 17:07, Wandun Chen 写道:
>> From: Wandun Chen <chenwandun@lixiang.com>
>>
>> arm64, loongarch and riscv open-code the same memblock walk in
>> arch_get_system_nr_ranges() and arch_crash_populate_cmem(). Move it into
>> the __weak defaults in kernel/crash_core.c and delete the arch copies.
> 
> The code looks good, but shouldn't the commit message also mention x86
> and loongarch? Loongarch does not implement crash CMA reservation, so
> crashk_cma_cnt is 0. x86 has its own arch hook implementation, so the
> __weak implementation will be overridden by the arch implementation.

Will update commit message in next version.

Thanks,
Wandun


> 
> otherwise, LGTM
> Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
> 
> Best regards,
> Jinjie
> 
>>
>> No functional change.
>>
>> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
>> Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
>> Acked-by: Baoquan He <baoquan.he@linux.dev>
>> ---
>>  arch/arm64/kernel/machine_kexec_file.c     | 29 ----------------------
>>  arch/loongarch/kernel/machine_kexec_file.c | 27 --------------------
>>  arch/riscv/kernel/machine_kexec_file.c     | 26 -------------------
>>  kernel/crash_core.c                        | 27 ++++++++++++++++++++
>>  4 files changed, 27 insertions(+), 82 deletions(-)
>>
>> diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
>> index 14f453dd0946..18695f01043c 100644
>> --- a/arch/arm64/kernel/machine_kexec_file.c
>> +++ b/arch/arm64/kernel/machine_kexec_file.c
>> @@ -14,7 +14,6 @@
>>  #include <linux/kernel.h>
>>  #include <linux/kexec.h>
>>  #include <linux/libfdt.h>
>> -#include <linux/memblock.h>
>>  #include <linux/of.h>
>>  #include <linux/of_fdt.h>
>>  #include <linux/slab.h>
>> @@ -39,34 +38,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
>>  	return kexec_image_post_load_cleanup_default(image);
>>  }
>>  
>> -#ifdef CONFIG_CRASH_DUMP
>> -unsigned int arch_get_system_nr_ranges(void)
>> -{
>> -	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* for exclusion of crashkernel region */
>> -	phys_addr_t start, end;
>> -	u64 i;
>> -
>> -	for_each_mem_range(i, &start, &end)
>> -		nr_ranges++;
>> -
>> -	return nr_ranges;
>> -}
>> -
>> -int arch_crash_populate_cmem(struct crash_mem *cmem)
>> -{
>> -	phys_addr_t start, end;
>> -	u64 i;
>> -
>> -	for_each_mem_range(i, &start, &end) {
>> -		cmem->ranges[cmem->nr_ranges].start = start;
>> -		cmem->ranges[cmem->nr_ranges].end = end - 1;
>> -		cmem->nr_ranges++;
>> -	}
>> -
>> -	return 0;
>> -}
>> -#endif
>> -
>>  /*
>>   * Tries to add the initrd and DTB to the image. If it is not possible to find
>>   * valid locations, this function will undo changes to the image and return non
>> diff --git a/arch/loongarch/kernel/machine_kexec_file.c b/arch/loongarch/kernel/machine_kexec_file.c
>> index 0fe60907b97f..bef459287683 100644
>> --- a/arch/loongarch/kernel/machine_kexec_file.c
>> +++ b/arch/loongarch/kernel/machine_kexec_file.c
>> @@ -13,7 +13,6 @@
>>  #include <linux/ioport.h>
>>  #include <linux/kernel.h>
>>  #include <linux/kexec.h>
>> -#include <linux/memblock.h>
>>  #include <linux/slab.h>
>>  #include <linux/string.h>
>>  #include <linux/types.h>
>> @@ -56,32 +55,6 @@ static void cmdline_add_initrd(struct kimage *image, unsigned long *cmdline_tmpl
>>  }
>>  
>>  #ifdef CONFIG_CRASH_DUMP
>> -unsigned int arch_get_system_nr_ranges(void)
>> -{
>> -	int nr_ranges = 2; /* for exclusion of crashkernel region */
>> -	phys_addr_t start, end;
>> -	uint64_t i;
>> -
>> -	for_each_mem_range(i, &start, &end)
>> -		nr_ranges++;
>> -
>> -	return nr_ranges;
>> -}
>> -
>> -int arch_crash_populate_cmem(struct crash_mem *cmem)
>> -{
>> -	phys_addr_t start, end;
>> -	uint64_t i;
>> -
>> -	for_each_mem_range(i, &start, &end) {
>> -		cmem->ranges[cmem->nr_ranges].start = start;
>> -		cmem->ranges[cmem->nr_ranges].end = end - 1;
>> -		cmem->nr_ranges++;
>> -	}
>> -
>> -	return 0;
>> -}
>> -
>>  /*
>>   * Add the "mem=size@start" command line parameter to command line, indicating the
>>   * memory region the new kernel can use to boot into.
>> diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
>> index dad7f02365d3..fdc6695e8588 100644
>> --- a/arch/riscv/kernel/machine_kexec_file.c
>> +++ b/arch/riscv/kernel/machine_kexec_file.c
>> @@ -37,32 +37,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
>>  }
>>  
>>  #ifdef CONFIG_CRASH_DUMP
>> -unsigned int arch_get_system_nr_ranges(void)
>> -{
>> -	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
>> -	phys_addr_t start, end;
>> -	u64 i;
>> -
>> -	for_each_mem_range(i, &start, &end)
>> -		nr_ranges++;
>> -
>> -	return nr_ranges;
>> -}
>> -
>> -int arch_crash_populate_cmem(struct crash_mem *cmem)
>> -{
>> -	phys_addr_t start, end;
>> -	u64 i;
>> -
>> -	for_each_mem_range(i, &start, &end) {
>> -		cmem->ranges[cmem->nr_ranges].start = start;
>> -		cmem->ranges[cmem->nr_ranges].end = end - 1;
>> -		cmem->nr_ranges++;
>> -	}
>> -
>> -	return 0;
>> -}
>> -
>>  static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
>>  				 unsigned long cmdline_len)
>>  {
>> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
>> index d0bd2d0cf899..faa0f22dbb41 100644
>> --- a/kernel/crash_core.c
>> +++ b/kernel/crash_core.c
>> @@ -281,8 +281,35 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
>>  	return cmem;
>>  }
>>  
>> +#ifdef CONFIG_ARCH_KEEP_MEMBLOCK
>> +unsigned int __weak arch_get_system_nr_ranges(void)
>> +{
>> +	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
>> +	phys_addr_t start, end;
>> +	u64 i;
>> +
>> +	for_each_mem_range(i, &start, &end)
>> +		nr_ranges++;
>> +	return nr_ranges;
>> +}
>> +
>> +int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
>> +{
>> +	phys_addr_t start, end;
>> +	u64 i;
>> +
>> +	for_each_mem_range(i, &start, &end) {
>> +		cmem->ranges[cmem->nr_ranges].start = start;
>> +		cmem->ranges[cmem->nr_ranges].end = end - 1;
>> +		cmem->nr_ranges++;
>> +	}
>> +	return 0;
>> +}
>> +#else
>>  unsigned int __weak arch_get_system_nr_ranges(void) { return 0; }
>>  int __weak arch_crash_populate_cmem(struct crash_mem *cmem) { return -1; }
>> +#endif
>> +
>>  int __weak arch_crash_exclude_ranges(struct crash_mem *cmem) { return 0; }
>>  
>>  int __weak arch_crash_exclude_mem_range(struct crash_mem **mem,
> 

