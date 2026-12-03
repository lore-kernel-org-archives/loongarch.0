Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299656;
	b=qvGEjYn1UEsSd57wUnM47508qAJB/4r15LU0N1cJ2lrVTHDViZqgntcsM0/J4VCR1HGE
	 UUMssccU8OQ9mBipXaWcZmQPHklmWtzRtY2MxD91VSogN/BLG/25jTfPuGYrOGpMCNe3c
	 STO/aVRfGZ4yb16jxS4ptlo9pPM/q2tYvPYw9pd7rLNLuIuF2JdkfeHjzuCQG5pdWHJ1o
	 u4usYdXrTwkLJkEH6X3Uc44QD1gfK9rz5wIOignxQh9oc0wZ96gbAxKeB79Pm7ZL5Iy6S
	 Aqviue9cdQNg9loOhHgDH8Nq4OmyVZFcGCsdoBQE/Sh/4fKqkymiUSKFGxm6pY6qWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lg4NiCX96LuJcuWlm+E/MTfgjkITSFPl/CFP+c+M4UI=;
	b=khVCHb0Dr7w0a2ncLohFSrzXwYuqb4z6mT1grWknk5llQmvHC8QanfwI/edNkqle5Lpr
	 QbZrhFwV09vaI7Ts8fA2N6Wk31q/4ogM1mV0BF9L6HvUk7rMTwP7Tg/Z+eNM0oQy8aUnt
	 DXJZDsC7fXBqEE9hoUJFDCP9Zqg1RXscTNiBg7l3pnx5QKXenm2L8buDhmJIoxDPHF4ks
	 bGsr3+2sqWrfbKSyNvvpo12Bj5u8E0OCw/xYiqcTPfPSFCN5PjXhVjbfs/6hmOZ3TNb4N
	 w6/qWOHeLdLqV8vmezeDptEhbzuhDamGX2ChKniCIclzRTd/Ec1IQ6lGwg/il9GcmqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ0oq1J6;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B6B606AA4D
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 12:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B6B606AA4D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ0oq1J6
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2efc8c9ba9fso47932505ad.0
        for <loongarch@lists.linux.dev>; Thu, 03 Dec 2026 04:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299655; x=1796904455; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lg4NiCX96LuJcuWlm+E/MTfgjkITSFPl/CFP+c+M4UI=;
        b=mQ0oq1J6kXGvYPhR/hucN4uIL6nSAQhiLkkXERR4Xx6Q8DuML8mNqepOHT0LoQ6mTP
         YQXvpzGwnqDFn1Fp3h85qbeE/RqbgBiUiXjpdS98r18cmQ2pckvjG7Hc9Z9gaNPDY3cf
         FYGBDISFCuyu5gYC5qnkCxi9vXcCWrjCAkhoDS34/pWeET/6+S6LEUMz3oZy9zuVOz0D
         EEg+gdjFho4xHdg5zSq/8pgw1xzKypiPW41jOHC+Kwjkw95/fAJAeamypMHf5VZK7ukq
         kNq0edJVwSDcHNWDsET9iAlgIiqoq9HGklF1m7FdaR+gaDZNhiQhQ6KB2UhJDm1YLL/i
         bC2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299655; x=1796904455;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lg4NiCX96LuJcuWlm+E/MTfgjkITSFPl/CFP+c+M4UI=;
        b=kD8T69FvT6KZiRmvDacp2hdr29EPwq7wdXrmPzQRXgoFPgMHNwBq1sKmRqNDDVC9Vw
         r5uTnlUI01/IDK6rvo7Qi5xpVNc1IynaKXCvL/G0xmvO1R03t0wM9OhzYFRuW3VllUHX
         jcOFYh/hoUa+K+W7W5tCO39s+zorE/T13UmcvBzDqvcxVtH0V0sN5tD9YOdAXVysbi/J
         pJkWHsrd6x74dsCQobvQ8PSQmJM5dSCeF41dUSAo3YhhRvkNu9oze1DI07XP39doRcen
         DfFA7awKTNZ8Z27colATOw1B+/55yNJ7lQlZ4Lt6tnXfIskTcYVHWzDtOIIGrp6E07k1
         tx+g==
X-Forwarded-Encrypted: i=1; AL+hErHdp+8oqjZW9PV+Ee2CT5gT5l0aVfnyxQVZyRLUW8C4UuO8RSgvHTjUSGow8h5XP9Es1nG+E9rjrBA=@lists.linux.dev
X-Gm-Message-State: APuU4Z82CMmRNJG0ZnusCpqPK/uk1n4gPIcI2F/CFTM/qb5Fq60q2Vw1
	rUiiu6k+pYoc4KigOo7V8IM6enm2WQmjWCaPWs7bmwfvX+OWpUq/pGhb
X-Gm-Gg: AZFdTZfdkPUE+/HiaCYUcYTK2KYm3HIodaGAXgY1i3l/YRVmg8i5HVzDaqwybdHMKVB
	qMJLLOUzq4mQ9NbpN9EPTyYjb1fnr0FLn0i9PHriwrd7r9iTkHEeQ7rMe2jae3vzy22GMvfw45w
	oV/8enq191Wy+9bjVn1dm/JgqKN5ADIvqy9tNrGkXN9P+u3QXS19ihjdPuVGRJm0ixGBCr63OEV
	Kqny4CMzS5H3QfM2KGttI0i3c+mbRLh39irjB1W/85nB15TpC7jRxTba4vj7SqP3rVlGXGatHgh
	AljxH7L8hy64VDYNp8Xmrt6+g9kk01mHdJYPR5bcA10MYQXV5gm0YkIuxxsfA9boEBTdIA9InJP
	ip3/M+lEDay9ajHevLemqG1NnrFzlk9fOdqdss05imqHcQEZX9Vy4Ye1wz2QVDlkxC4ozgIBbqI
	kSQ5ZndfuteF2ds49JbUTuf6xgYvztzPAmpTcmyK0WXVQULWdkpb8yunb6s47Nrmp0ohJkIPgB5
	sppYeqGiLPjG3HEOJsVGV3ionPXoMyhPs6AJq6Yuy1NxGI7gFghzePlFFSMaulCGjffv9wFz8r4
	W/mCBK9oMClarA0qQNCCEYODkuBBb/6znUE=
X-Received: by 2002:a17:902:f70f:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f03f118282mr386212085ad.23.1796299655195;
        Thu, 03 Dec 2026 04:07:35 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f14c8a7281sm70278855ad.61.2026.12.03.04.07.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:07:34 -0800 (PST)
Message-ID: <daf856ba-9a50-4979-b4a4-449b767dde14@gmail.com>
Date: Thu, 3 Dec 2026 20:07:10 +0800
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
Subject: Re: [PATCH v9 02/11] kexec: Add helpers to load the elf core header,
 initrd and FDT
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
 ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com,
 robh@kernel.org, saravanak@kernel.org, akpm@linux-foundation.org,
 baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ben@cressey.dev, leitao@debian.org,
 mpilaniy@redhat.com, yeoreum.yun@arm.com, coiby.xu@gmail.com,
 Yeking@red54.com, prudo@redhat.com, bradley.morgan@linux.dev,
 sourabhjain@linux.ibm.com, blum@kernel.org, hbathini@linux.ibm.com,
 qirui.001@bytedance.com, hui.wang@canonical.com, sohammetha01@gmail.com,
 guoren@kernel.org, gaohan@iscas.ac.cn, ionut.nechita@windriver.com,
 vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org, arnd@arndb.de,
 tzimmermann@suse.de, kas@kernel.org, rick.p.edgecombe@intel.com,
 mhklinux@outlook.com, piliu@redhat.com, shradhagupta@linux.microsoft.com,
 thuth@redhat.com, ebiggers@kernel.org, me@linux.beauty,
 mclapinski@google.com, graf@amazon.com, tangyouling@kylinos.cn,
 x86@kernel.org, linux-arm-kernel@lists.infradead.org,
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, kexec@lists.infradead.org
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-3-ruanjinjie@huawei.com>
 <6qertvtuc6g7lx2f2r4pmvivbhw6m3orwlg5m6k3kr3kshzaqy@w33lihepgyhd>
 <0f6c7c68-ef84-4e7f-90f7-e267d8d34756@huawei.com>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <0f6c7c68-ef84-4e7f-90f7-e267d8d34756@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/3/26 19:12, Jinjie Ruan wrote:
> 
> Hi Wandun,
> 
> 在 2026/12/3 17:48, Wandun Chen 写道:
>> On Fri, Nov 27, 2026 at 06:09:16PM +0800, Jinjie Ruan wrote:
>>> arm64, LoongArch and RISC-V load the kdump kernel's elf core header and
>>> initrd by hand, and arm64 and RISC-V also build the device tree for the
>>> kexec kernel and place it as a segment.  Add helpers for them so that
>>> every architecture keeps its own placement policy, which the caller
>>> puts into the kexec_buf:
>>>
>>> - kexec_prepare_elf_core_header() builds the header once per image and
>>>   returns the number of memory ranges, which x86 needs to size its
>>>   crash hotplug reservation.
>>>
>>> - kexec_add_elf_core_header() places the prepared header as a segment.
>>>   The caller provides the kexec_buf with its placement policy and the
>>>   size to reserve: x86 and powerpc put their crash hotplug reservation
>>>   there, the other architectures the header size.
>>>
>>> - kexec_add_initrd() places the initrd from the image.
>>>
>>> - of_kexec_add_fdt() builds the device tree for the kexec kernel, packs
>>>   it and places it.
>>>
>>> Cc: Andrew Morton <akpm@linux-foundation.org>
>>> Cc: Baoquan He <baoquan.he@linux.dev>
>>> Cc: Mike Rapoport <rppt@kernel.org>
>>> Suggested-by: Mike Rapoport <rppt@kernel.org>
>>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>>> ---
>>>  drivers/of/kexec.c    | 35 +++++++++++++++++++++++++
>>>  include/linux/kexec.h |  6 +++++
>>>  include/linux/of.h    |  4 +++
>>>  kernel/kexec_file.c   | 60 +++++++++++++++++++++++++++++++++++++++++++
>>>  4 files changed, 105 insertions(+)
>>>
>>> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
>>> index bb4e0d9bfd38..a6f07c33fc40 100644
>>> --- a/drivers/of/kexec.c
>>> +++ b/drivers/of/kexec.c
>>> @@ -533,3 +533,38 @@ void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>>>  
>>>  	return fdt;
>>>  }
>>> +
>>> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
>>> +		     unsigned long initrd_load_addr, const char *cmdline,
>>> +		     void **fdt)
>>> +{
>>> +	void *new_fdt;
>>> +	int ret;
>>> +
>>> +	new_fdt = of_kexec_alloc_and_setup_fdt(image, initrd_load_addr,
>>> +					       image->initrd_buf_len,
>>> +					       cmdline, 0);
>>> +	if (!new_fdt) {
>>> +		pr_err("Preparing for new dtb failed\n");
>>> +		return -EINVAL;
>>> +	}
>>> +
>>> +	fdt_pack(new_fdt);
>>> +
>>> +	kbuf->buffer = new_fdt;
>>> +	kbuf->bufsz = kbuf->memsz = fdt_totalsize(new_fdt);
>>> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
>>> +
>>> +	ret = kexec_add_buffer(kbuf);
>>> +	if (ret) {
>>> +		kvfree(new_fdt);
>>> +		return ret;
>>> +	}
>>> +
>>> +	*fdt = new_fdt;
>>> +
>>> +	kexec_dprintk("Loaded dtb at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
>>> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
>>> +
>>> +	return 0;
>>> +}
>>> diff --git a/include/linux/kexec.h b/include/linux/kexec.h
>>> index bac11e940e74..491046a90ffa 100644
>>> --- a/include/linux/kexec.h
>>> +++ b/include/linux/kexec.h
>>> @@ -258,6 +258,12 @@ int kexec_kernel_verify_pe_sig(const char *kernel, unsigned long kernel_len);
>>>  
>>>  extern int kexec_add_buffer(struct kexec_buf *kbuf);
>>>  int kexec_locate_mem_hole(struct kexec_buf *kbuf);
>>> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf);
>>> +#ifdef CONFIG_CRASH_DUMP
>>> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
>>> +				  unsigned long *nr_ranges);
>>> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf);
>>> +#endif
>>>  
>>>  #ifndef arch_kexec_apply_relocations_add
>>>  /*
>>> diff --git a/include/linux/of.h b/include/linux/of.h
>>> index 44d83133a65a..5934097e7a21 100644
>>> --- a/include/linux/of.h
>>> +++ b/include/linux/of.h
>>> @@ -480,10 +480,14 @@ int of_map_msi_id(const struct device_node *np, u32 id,
>>>  phys_addr_t of_dma_get_max_cpu_address(struct device_node *np);
>>>  
>>>  struct kimage;
>>> +struct kexec_buf;
>>>  void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>>>  				   unsigned long initrd_load_addr,
>>>  				   unsigned long initrd_len,
>>>  				   const char *cmdline, size_t extra_fdt_size);
>>> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
>>> +		     unsigned long initrd_load_addr, const char *cmdline,
>>> +		     void **fdt);
>>>  #else /* CONFIG_OF */
>>>  
>>>  static inline void of_core_init(void)
>>> diff --git a/kernel/kexec_file.c b/kernel/kexec_file.c
>>> index 1f128c6e6fa3..66f389346c2b 100644
>>> --- a/kernel/kexec_file.c
>>> +++ b/kernel/kexec_file.c
>>> @@ -109,6 +109,66 @@ static void kexec_free_elf_headers(struct kimage *image)
>>>  	image->elf_headers_sz = 0;
>>>  }
>>>  
>>> +#ifdef CONFIG_CRASH_DUMP
>>> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
>>> +				  unsigned long *nr_ranges)
>>> +{
>>> +	int ret;
>>> +
>>> +	/*
>>> +	 * The header does not depend on where the segments are placed, so
>>> +	 * the loaders' placement retries can reuse the same build.
>>> +	 */
>>> +	if (image->elf_headers)
>>> +		return 0;
>>
>> The header is now built only at the first attempt and reused afterwards,
>> if new memory is hotplugged after that build, the reused header would miss
>> the newly added memory and the resulting vmcore would not cover it, is that
>> right?
> 
> The header is built once per image when calling kexec_file_load(). The
> arm64/LoongArch retries only try another segment placement,
> they never change the memory map, so rebuilding the header on every
> retry repeats the same work.
> 
> A hotplug that happens after the image is loaded is a separate path.
> On x86, RISC-V and Powerpc, crash_handle_hotplug_event() will update
> the elfcorehdr in place using crash_prepare_headers() directly, so the
> vmcore still covers the new memory.
> 
> On arm64 and LoongArch that support does not exist yet and the header
> has always been a load-time snapshot; this change does not alter that.

Consider the case where load_other_segments() runs more than once: if
the first attempt fails, the elf header has already been built and
stored in image->elf_headers. If a memory hotplug happens at that point,
the next retry still reuses the old header. Before this patch, each retry
freed the previously built header and rebuilt it from scratch, so a later
retry would have picked up the new memory map. So there is a small behavior
change here, is that right?


Thanks,
Wandun

> 
> Best regards,
> Jinjie
> 
>>
>> Thanks,
>> Wandun
>>> +
>>> +	ret = crash_prepare_headers(need_kernel_map, &image->elf_headers,
>>> +				    &image->elf_headers_sz, nr_ranges);
>>> +	if (ret)
>>> +		pr_err("Preparing elf core header failed\n");
>>> +
>>> +	return ret;
>>> +}
>>> +
>>> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf)
>>> +{
>>> +	int ret;
>>> +
>>> +	kbuf->buffer = image->elf_headers;
>>> +	kbuf->bufsz = image->elf_headers_sz;
>>> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
>>> +
>>> +	ret = kexec_add_buffer(kbuf);
>>> +	if (ret)
>>> +		return ret;
>>> +
>>> +	image->elf_load_addr = kbuf->mem;
>>> +
>>> +	kexec_dprintk("Loaded elf core header at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
>>> +		      image->elf_load_addr, kbuf->bufsz, kbuf->memsz);
>>> +
>>> +	return 0;
>>> +}
>>> +#endif /* CONFIG_CRASH_DUMP */
>>> +
>>> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf)
>>> +{
>>> +	int ret;
>>> +
>>> +	kbuf->buffer = image->initrd_buf;
>>> +	kbuf->bufsz = kbuf->memsz = image->initrd_buf_len;
>>> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
>>> +
>>> +	ret = kexec_add_buffer(kbuf);
>>> +	if (ret)
>>> +		return ret;
>>> +
>>> +	kexec_dprintk("Loaded initrd at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
>>> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
>>> +
>>> +	return 0;
>>> +}
>>> +
>>>  /*
>>>   * Free up memory used by kernel, initrd, and command line. This is temporary
>>>   * memory allocation which is not needed any more after these buffers have
>>> -- 
>>> 2.34.1
>>>
>>
> 

