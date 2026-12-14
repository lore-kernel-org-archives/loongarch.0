Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233361;
	b=oTEIzyp4c+/C9xmTFMIgc3bRM7bDNluYgvaEp26vGSyEJYIRDlk/1vr4XPunIlwL35dz
	 Vo65mxYDADTDQxuh+n/yHVedsRMeHpA4aDUXy/rK8TMc2ReU10swRtiOoQShqqOMP27T3
	 aPdGrwDZpatdiCfhLQWX9iiyFuui/eSDAhUS73lWLxgDS97fPEzSfisIpRbpcjiFKhK67
	 IaIibnNA05JfWhKu/67/ub27JE5vWwOROTLv2kFxK/6XhYWUeJb6Z+NjsPtz28Q8l6bhy
	 cI5ntAODbjVm4DN7wWBMNTxVJHVrDWZnhSw9QDl2TLTOfYP//vQUn8ZFoLzhhDvwqNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233361;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=kXbASzy6yunatSBxfGqf2RwEZy9ROLJXi5tumaNyNHM=;
	b=yO7PP0L3/RQtP+x5NVASn52WAPaD6tnVn3Aio8E8tiqN1PlGVXEqSK9dLhgpHJ3QLVrb
	 TQ2vtVHYYzTYAPhCNtQEqlcY8GOP/ZGaPraDySLFMNa0H7FHNmXF/e6py8w8t2RKHq1Vu
	 jR9yZVqhZENKR+Om1LWDBeal+gONXKfCTLYcgjLRfdJl7Xc8jffPaC9B2hIgAEg5LuIqL
	 YsPWJhXnmwVn2aPL1tCe215Q19DV/iXuK90mfR7eX11dM75BDGfpQJCrDKBbAvC8VkE+S
	 3hAI4GxFdMLq3DMnYn18Jbn0QAGzhKWtouZHps0i/C68SWgFVzFvvsELSGG9w9yUGDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1FvtBnUO;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFE1606B31D
	for <loongarch@lists.linux.dev>; Mon, 14 Dec 2026 07:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFE1606B31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1FvtBnUO
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=kXbASzy6yunatSBxfGqf2RwEZy9ROLJXi5tumaNyNHM=;
	b=1FvtBnUODoC1L8B6wMMUtt9ii4UXV78XrExR5+ceQsxRU3rG7vF5ipbOM3OxuRYGfLK/AUl0Z
	X3mxoXP2pYiQJAXwDxIRskRdcwSpgwJYbK5svTzNJ6xVY3bY7qs3iv1jYRiDVfwEkXZqzkStzdx
	J/Ti2dIz+jkOgFfOqdqhb0U=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jnsFy1ph9zLlTP;
	Mon, 14 Dec 2026 15:27:34 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id C24FC40561;
	Mon, 14 Dec 2026 15:29:11 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 15:29:09 +0800
Message-ID: <7ab293da-88f5-4b14-ae80-ded83765c7d0@huawei.com>
Date: Mon, 14 Dec 2026 15:29:09 +0800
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
Subject: Re: [PATCH v9 07/11] powerpc: kexec_file: Use the common segment
 helpers
To: Mike Rapoport <rppt@kernel.org>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<chenhuacai@kernel.org>, <kernel@xen0n.name>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <pjw@kernel.org>,
	<palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, <alex@ghiti.fr>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <robh@kernel.org>,
	<saravanak@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
	<pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <ben@cressey.dev>,
	<leitao@debian.org>, <mpilaniy@redhat.com>, <yeoreum.yun@arm.com>,
	<coiby.xu@gmail.com>, <Yeking@Red54.com>, <prudo@redhat.com>,
	<bradley.morgan@linux.dev>, <sourabhjain@linux.ibm.com>, <blum@kernel.org>,
	<hbathini@linux.ibm.com>, <qirui.001@bytedance.com>,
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
 <20261127100925.3019877-8-ruanjinjie@huawei.com>
 <179717188471.3624414.7555114513021755089.b4-review@b4>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <179717188471.3624414.7555114513021755089.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/12/13 22:24, Mike Rapoport 写道:
> Hi Jinjie,

Hi Mike,

> 
>> load_elfcorehdr_segment() builds the elf core header from the powerpc
>> crash memory ranges and places it as a segment.  The header needs
>> powerpc specific post processing, so keep building it here, but use
>> kexec_add_elf_core_header() to place it.
>>
>> elf64_load() also loads the initrd by hand, use kexec_add_initrd()
>> for it.
>>
>> Cc: Michael Ellerman <mpe@ellerman.id.au>
>> Cc: Nicholas Piggin <npiggin@gmail.com>
>> Cc: Christophe Leroy <chleroy@kernel.org>
>> Cc: Andrew Morton <akpm@linux-foundation.org>
>> Cc: Baoquan He <baoquan.he@linux.dev>
>> Cc: Mike Rapoport <rppt@kernel.org>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>> ---
>>  arch/powerpc/kexec/elf_64.c       |  9 ++-------
>>  arch/powerpc/kexec/file_load_64.c | 14 ++++----------
>>  2 files changed, 6 insertions(+), 17 deletions(-)
>>
>> diff --git a/arch/powerpc/kexec/elf_64.c b/arch/powerpc/kexec/elf_64.c
>> index d9a466cd602e9..1ef4444946411 100644
>> --- a/arch/powerpc/kexec/elf_64.c
>> +++ b/arch/powerpc/kexec/elf_64.c
>> @@ -96,18 +96,13 @@ static void *elf64_load(struct kimage *image, char *kernel_buf,
>>  
>>  	kexec_dprintk("Command line: %s", cmdline ? cmdline : "");
>>  
>> -	if (initrd != NULL) {
>> -		kbuf.buffer = initrd;
>> -		kbuf.bufsz = kbuf.memsz = initrd_len;
>> +	if (initrd) {
>>  		kbuf.buf_align = PAGE_SIZE;
>>  		kbuf.top_down = false;
>> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
>> -		ret = kexec_add_buffer(&kbuf);
>> +		ret = kexec_add_initrd(image, &kbuf);
>>  		if (ret)
>>  			goto out;
>>  		initrd_load_addr = kbuf.mem;
>> -
>> -		kexec_dprintk("Loaded initrd at 0x%lx\n", initrd_load_addr);
>>  	}
>>  
>>  	ret = get_reserved_memory_ranges(&rmem);
>> diff --git a/arch/powerpc/kexec/file_load_64.c b/arch/powerpc/kexec/file_load_64.c
>> index 0cf03cee35a7e..77652db7d1caa 100644
>> --- a/arch/powerpc/kexec/file_load_64.c
>> +++ b/arch/powerpc/kexec/file_load_64.c
>> @@ -416,9 +416,8 @@ static int load_elfcorehdr_segment(struct kimage *image, struct kexec_buf *kbuf)
>>  	/* Fix the offset for backup region in the ELF header */
>>  	sync_backup_region_phdr(image, headers, false);
>>  
>> -	kbuf->buffer = headers;
>> -	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
>> -	kbuf->bufsz = headers_sz;
>> +	image->elf_headers = headers;
>> +	image->elf_headers_sz = headers_sz;
>>  
>>  	/*
>>  	 * Account for extra space required to accommodate additional memory
>> @@ -427,13 +426,9 @@ static int load_elfcorehdr_segment(struct kimage *image, struct kexec_buf *kbuf)
>>  	kbuf->memsz = headers_sz + kdump_extra_elfcorehdr_size(cmem);
>>  	kbuf->top_down = false;
>>  
>> -	ret = kexec_add_buffer(kbuf);
>> -	if (ret) {
>> -		vfree(headers);
>> +	ret = kexec_add_elf_core_header(image, kbuf);
>> +	if (ret)
>>  		goto out;
>> -	}
>> -
>> -	image->elf_load_addr = kbuf->mem;
>>  
>>  	/*
>>  	 * If CONFIG_CRASH_HOTPLUG is enabled, the elfcorehdr kexec segment
>> @@ -442,7 +437,6 @@ static int load_elfcorehdr_segment(struct kimage *image, struct kexec_buf *kbuf)
>>  	 * memory in the FDT prepared for kdump.
>>  	 */
>>  	image->elf_headers_sz = kbuf->memsz;
> 
> kexec_add_elf_core_header() already sets elf_headers_sz to kbuf->memsz
> when it is larger, so this assignment is redundant now.

v9 do not set elf_headers_sz to kbuf->memsz in
kexec_add_elf_core_header(),  becaude we have already agreed in the
discussion of v8 to keep the elf core header reservation of crash
hotplug in x86 and powerpc.

v8: https://lore.kernel.org/all/awgmlnibFRpjgG2a@kernel.org/

> 
> The helper also sets elfcorehdr_index on powerpc with CRASH_HOTPLUG and
> MEMORY_HOTPLUG, where it used to be found by the ELFMAG scan in
> crash_handle_hotplug_event(). That also excludes the segment from the
> purgatory digest. It's harmless since powerpc purgatory does not verify
> the digest, but it's a behaviour change that should be spelled out (or
> avoided if the index assignment stays in arch code as suggested on
> patch 2).
> 

