Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296371;
	b=GYZgFk9Ohtt8Y06sSZOKrhl7NJGUPR2OU1UUalRQUIZsanpEhvGzS7tWMxRpybWXeYtL
	 KO0l7RrTiT+kpBo9qHPwEdRBfw8NsOtqksZMYWW0M2nf8mB7B/A6MNUdA3Ob+DToKSXZi
	 i1xGRd276c4329PX7H+34kYseriMyegraA6g0K+b8T/bbueJrroK1MNowGbA9/cCpxNxA
	 FEgIuEQjScc+YTM9XXWH/QYx01AWqiLlaK6twWp1/2H6I9pLWdgh/UOjvPaUlDSblWgD7
	 +80CF4+A9UZte6gEDAbs4QRknU/6weOQjrlgD9RkJR8oahGT++9i0EvZfMoNF0VV0Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296371;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=lyEx3TLpWYOmNpSppAlzN5BziGk+7lfIVU0w+EFWPjE=;
	b=Qq9jD/3BN42ni8lruTEnm1VNVCai8d19gnL5cLKQbQbILWy2p/dTp6EtJ23v2b9XEcnQ
	 1rQQiDC3DJ37uQD+KjZY+eROEz2y9pULzq/hGceeNpcwWDEx8cjzyAF+c600oQetNW6dc
	 1boYnMm3HadbxJdogh1UXXXDDfks/00Hts9g+mTQ84FFJGgEd/n6p7xFTaCa66h+kq/pf
	 dTm8u29GULceZ3oGFJvDX9pR/P7sbXrkQFD/0K9799cWVX7S2JfKRo5dS3TqizpaAyI8o
	 InrwMNzPwc62r0eEIpo6BCJHaIkSglPeygHuCTr/4GF4OuctMbn8TA3Lz42fMLNNSoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HE7QheJO;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E7F606A322
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 11:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E7F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HE7QheJO
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=lyEx3TLpWYOmNpSppAlzN5BziGk+7lfIVU0w+EFWPjE=;
	b=HE7QheJOUfQqFFrqnvYarzOxY7Wy9h/cxpVby7VNUnST1qbESKAPud+7Tdkdl4jmSqaFRQVpL
	1gBcR6yIGydjAspP4lxcb23hzNMS6yK766Pqh7VXw67CX9NozswoB7tLRhwLC/cAqxiwwOj0fxF
	3W8dR3hyji6t3ZLmB2g1RHg=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jgBmH5R8mzLlY4;
	Thu,  3 Dec 2026 19:12:15 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id A2F3940563;
	Thu,  3 Dec 2026 19:12:44 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 19:12:42 +0800
Message-ID: <0f6c7c68-ef84-4e7f-90f7-e267d8d34756@huawei.com>
Date: Thu, 3 Dec 2026 19:12:41 +0800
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
To: Wandun Chen <chenwandun1@gmail.com>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<chenhuacai@kernel.org>, <kernel@xen0n.name>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <pjw@kernel.org>,
	<palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, <alex@ghiti.fr>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <robh@kernel.org>,
	<saravanak@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
	<rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>,
	<ben@cressey.dev>, <leitao@debian.org>, <mpilaniy@redhat.com>,
	<yeoreum.yun@arm.com>, <coiby.xu@gmail.com>, <Yeking@red54.com>,
	<prudo@redhat.com>, <bradley.morgan@linux.dev>, <sourabhjain@linux.ibm.com>,
	<blum@kernel.org>, <hbathini@linux.ibm.com>, <qirui.001@bytedance.com>,
	<hui.wang@canonical.com>, <sohammetha01@gmail.com>, <guoren@kernel.org>,
	<gaohan@iscas.ac.cn>, <ionut.nechita@windriver.com>,
	<vishal.l.verma@intel.com>, <seanjc@google.com>, <ardb@kernel.org>,
	<arnd@arndb.de>, <tzimmermann@suse.de>, <kas@kernel.org>,
	<rick.p.edgecombe@intel.com>, <mhklinux@outlook.com>, <piliu@redhat.com>,
	<shradhagupta@linux.microsoft.com>, <thuth@redhat.com>,
	<ebiggers@kernel.org>, <me@linux.beauty>, <mclapinski@google.com>,
	<graf@amazon.com>, <tangyouling@kylinos.cn>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <loongarch@lists.linux.dev>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-riscv@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<kexec@lists.infradead.org>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-3-ruanjinjie@huawei.com>
 <6qertvtuc6g7lx2f2r4pmvivbhw6m3orwlg5m6k3kr3kshzaqy@w33lihepgyhd>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <6qertvtuc6g7lx2f2r4pmvivbhw6m3orwlg5m6k3kr3kshzaqy@w33lihepgyhd>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)


Hi Wandun,

在 2026/12/3 17:48, Wandun Chen 写道:
> On Fri, Nov 27, 2026 at 06:09:16PM +0800, Jinjie Ruan wrote:
>> arm64, LoongArch and RISC-V load the kdump kernel's elf core header and
>> initrd by hand, and arm64 and RISC-V also build the device tree for the
>> kexec kernel and place it as a segment.  Add helpers for them so that
>> every architecture keeps its own placement policy, which the caller
>> puts into the kexec_buf:
>>
>> - kexec_prepare_elf_core_header() builds the header once per image and
>>   returns the number of memory ranges, which x86 needs to size its
>>   crash hotplug reservation.
>>
>> - kexec_add_elf_core_header() places the prepared header as a segment.
>>   The caller provides the kexec_buf with its placement policy and the
>>   size to reserve: x86 and powerpc put their crash hotplug reservation
>>   there, the other architectures the header size.
>>
>> - kexec_add_initrd() places the initrd from the image.
>>
>> - of_kexec_add_fdt() builds the device tree for the kexec kernel, packs
>>   it and places it.
>>
>> Cc: Andrew Morton <akpm@linux-foundation.org>
>> Cc: Baoquan He <baoquan.he@linux.dev>
>> Cc: Mike Rapoport <rppt@kernel.org>
>> Suggested-by: Mike Rapoport <rppt@kernel.org>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>> ---
>>  drivers/of/kexec.c    | 35 +++++++++++++++++++++++++
>>  include/linux/kexec.h |  6 +++++
>>  include/linux/of.h    |  4 +++
>>  kernel/kexec_file.c   | 60 +++++++++++++++++++++++++++++++++++++++++++
>>  4 files changed, 105 insertions(+)
>>
>> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
>> index bb4e0d9bfd38..a6f07c33fc40 100644
>> --- a/drivers/of/kexec.c
>> +++ b/drivers/of/kexec.c
>> @@ -533,3 +533,38 @@ void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>>  
>>  	return fdt;
>>  }
>> +
>> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
>> +		     unsigned long initrd_load_addr, const char *cmdline,
>> +		     void **fdt)
>> +{
>> +	void *new_fdt;
>> +	int ret;
>> +
>> +	new_fdt = of_kexec_alloc_and_setup_fdt(image, initrd_load_addr,
>> +					       image->initrd_buf_len,
>> +					       cmdline, 0);
>> +	if (!new_fdt) {
>> +		pr_err("Preparing for new dtb failed\n");
>> +		return -EINVAL;
>> +	}
>> +
>> +	fdt_pack(new_fdt);
>> +
>> +	kbuf->buffer = new_fdt;
>> +	kbuf->bufsz = kbuf->memsz = fdt_totalsize(new_fdt);
>> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
>> +
>> +	ret = kexec_add_buffer(kbuf);
>> +	if (ret) {
>> +		kvfree(new_fdt);
>> +		return ret;
>> +	}
>> +
>> +	*fdt = new_fdt;
>> +
>> +	kexec_dprintk("Loaded dtb at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
>> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
>> +
>> +	return 0;
>> +}
>> diff --git a/include/linux/kexec.h b/include/linux/kexec.h
>> index bac11e940e74..491046a90ffa 100644
>> --- a/include/linux/kexec.h
>> +++ b/include/linux/kexec.h
>> @@ -258,6 +258,12 @@ int kexec_kernel_verify_pe_sig(const char *kernel, unsigned long kernel_len);
>>  
>>  extern int kexec_add_buffer(struct kexec_buf *kbuf);
>>  int kexec_locate_mem_hole(struct kexec_buf *kbuf);
>> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf);
>> +#ifdef CONFIG_CRASH_DUMP
>> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
>> +				  unsigned long *nr_ranges);
>> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf);
>> +#endif
>>  
>>  #ifndef arch_kexec_apply_relocations_add
>>  /*
>> diff --git a/include/linux/of.h b/include/linux/of.h
>> index 44d83133a65a..5934097e7a21 100644
>> --- a/include/linux/of.h
>> +++ b/include/linux/of.h
>> @@ -480,10 +480,14 @@ int of_map_msi_id(const struct device_node *np, u32 id,
>>  phys_addr_t of_dma_get_max_cpu_address(struct device_node *np);
>>  
>>  struct kimage;
>> +struct kexec_buf;
>>  void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>>  				   unsigned long initrd_load_addr,
>>  				   unsigned long initrd_len,
>>  				   const char *cmdline, size_t extra_fdt_size);
>> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
>> +		     unsigned long initrd_load_addr, const char *cmdline,
>> +		     void **fdt);
>>  #else /* CONFIG_OF */
>>  
>>  static inline void of_core_init(void)
>> diff --git a/kernel/kexec_file.c b/kernel/kexec_file.c
>> index 1f128c6e6fa3..66f389346c2b 100644
>> --- a/kernel/kexec_file.c
>> +++ b/kernel/kexec_file.c
>> @@ -109,6 +109,66 @@ static void kexec_free_elf_headers(struct kimage *image)
>>  	image->elf_headers_sz = 0;
>>  }
>>  
>> +#ifdef CONFIG_CRASH_DUMP
>> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
>> +				  unsigned long *nr_ranges)
>> +{
>> +	int ret;
>> +
>> +	/*
>> +	 * The header does not depend on where the segments are placed, so
>> +	 * the loaders' placement retries can reuse the same build.
>> +	 */
>> +	if (image->elf_headers)
>> +		return 0;
> 
> The header is now built only at the first attempt and reused afterwards,
> if new memory is hotplugged after that build, the reused header would miss
> the newly added memory and the resulting vmcore would not cover it, is that
> right?

The header is built once per image when calling kexec_file_load(). The
arm64/LoongArch retries only try another segment placement,
they never change the memory map, so rebuilding the header on every
retry repeats the same work.

A hotplug that happens after the image is loaded is a separate path.
On x86, RISC-V and Powerpc, crash_handle_hotplug_event() will update
the elfcorehdr in place using crash_prepare_headers() directly, so the
vmcore still covers the new memory.

On arm64 and LoongArch that support does not exist yet and the header
has always been a load-time snapshot; this change does not alter that.

Best regards,
Jinjie

> 
> Thanks,
> Wandun
>> +
>> +	ret = crash_prepare_headers(need_kernel_map, &image->elf_headers,
>> +				    &image->elf_headers_sz, nr_ranges);
>> +	if (ret)
>> +		pr_err("Preparing elf core header failed\n");
>> +
>> +	return ret;
>> +}
>> +
>> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf)
>> +{
>> +	int ret;
>> +
>> +	kbuf->buffer = image->elf_headers;
>> +	kbuf->bufsz = image->elf_headers_sz;
>> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
>> +
>> +	ret = kexec_add_buffer(kbuf);
>> +	if (ret)
>> +		return ret;
>> +
>> +	image->elf_load_addr = kbuf->mem;
>> +
>> +	kexec_dprintk("Loaded elf core header at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
>> +		      image->elf_load_addr, kbuf->bufsz, kbuf->memsz);
>> +
>> +	return 0;
>> +}
>> +#endif /* CONFIG_CRASH_DUMP */
>> +
>> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf)
>> +{
>> +	int ret;
>> +
>> +	kbuf->buffer = image->initrd_buf;
>> +	kbuf->bufsz = kbuf->memsz = image->initrd_buf_len;
>> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
>> +
>> +	ret = kexec_add_buffer(kbuf);
>> +	if (ret)
>> +		return ret;
>> +
>> +	kexec_dprintk("Loaded initrd at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
>> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
>> +
>> +	return 0;
>> +}
>> +
>>  /*
>>   * Free up memory used by kernel, initrd, and command line. This is temporary
>>   * memory allocation which is not needed any more after these buffers have
>> -- 
>> 2.34.1
>>
> 

