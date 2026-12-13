Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171966;
	b=lOuSfN9wkeC69xVSJrSXtEnjCkJfU77Jeus5rRQ5YhQEQTXPUKDxg7t3aehVu/Kq2emu
	 01nw4GxKsTxgMyjzRRL72szPWGxX+1QHAzAxTGC9ogFgdPzyK8QuQtSwmiZCtayazAjfs
	 NJswue7bmTur6o3YyPL6Bxm/kZ7amXo7Vbw2WRGWJp0qqJfFUvyIV0ky7pejYtP49rXZQ
	 r+xz6iRumF4gKucy/QAfcKg95ibGTnH3VUXCnD6qEGG7dqKPdhmM6ye3QULUeH3w1WIZH
	 /HkLfRWFTH4ZJQ0CkN1JD+/WrTgZ+WYNr+vzVhM/9rBMA3vsxwL7kDTroGS2zHzHsTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171966;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=UZL4Oih+lIQhbvFQe0A3leasKYm4LYExWehpUzWz8Os=;
	b=IXciq1b6r1yDRPKrnNhWY6VWf29OdTAe/sqefMDyHBUNXWKqbzuO8+eFLb3YnSf9OlDj
	 4NEq/+6RQUEA1kHn8B2S5fjAhevOu+4PIoGEjvp7BdUUfBDUeYd5EJfEcC8MUmLdKXWZe
	 u235d036hqqrKHJCSz5gyJMdok3mO880+GrZzzebZ5nwH6Lp//GkyaJ7CtXtyY+qmoiMC
	 /cCFJQqLDt+Tj2PpoxBFsxQPsTCQMDbf2f+Ba5uYG8voOWAoSHlORplUOctwvLP93ZQSZ
	 7WBvfsZgdBbaYxrFWwsd4Ak/W6+eRGJ5/b8F2hasQM+QZ14s0vED5f8q5MW29fdVFpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpUVk93d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B15606A329;
	Sun, 13 Dec 2026 14:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpUVk93d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F73B1F0156D;
	Sun, 13 Dec 2026 14:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171965;
	bh=UZL4Oih+lIQhbvFQe0A3leasKYm4LYExWehpUzWz8Os=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=DpUVk93dZ/7VCqteBQSmB+dHs71nVgYcCOmtqdXPiKglG1+c0GaUIlL0cej/PM+hU
	 nqxD3oNtkqF4JXASqoK9aLGIEjw7jbSIxFxYUOYLBKU/Fbrsz74AJiSEbNNZBw/MGL
	 tdEPsQTCaW1xVSX3vL0WOsTJNMiGoFOvtlBJQrF3LnmgwrrT2a0gSeoaeHdLNppb6K
	 /IOkCuEEA3JRrA6uwIQ53gfVZyJwE4pw54DAEaJtx7S/x8qGgidpQP8cCMxy1YCXWi
	 AlC0B1TCHkqRGaGUYYczKGl6BQo4Q/RxcaZHDgSEOI5/s1wkCJqtBPG+BZJ/nXC2oq
	 xza/3QEjsq1tw==
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v9 11/11] LoongArch: kexec_file: Fix CMA segment
 placement retries
From: Mike Rapoport <rppt@kernel.org>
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
 Yeking@Red54.com, prudo@redhat.com, bradley.morgan@linux.dev, 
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
In-Reply-To: <20261127100925.3019877-12-ruanjinjie@huawei.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-12-ruanjinjie@huawei.com>
Date: Sun, 13 Dec 2026 16:24:44 +0200
Message-Id: <179717188471.3624414.6781832429749562516.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi Jinjie,

> The file-based kexec system call places segments with kexec_add_buffer(),
> which takes them from CMA when kexec_alloc_contig() succeeds, to avoid
> copying the payload at kexec time.
> 
> When load_other_segments() cannot place the initrd, the segments of the
> attempt are dropped but their CMA pages are leaked.  Release them with
> kexec_rollback_segments() in the retry loop and in the error path of
> load_other_segments().
> 
> The loop makes progress by advancing buf_min past a segment placed by the
> walk.  kexec_alloc_contig() ignores buf_min, so once the pages of a CMA
> segment are released, the next attempt can get the same region again and
> the retry makes no progress.  Disable CMA for the retry.
> 
> A CMA segment can be anywhere in RAM, so moving buf_min to its end can
> raise the walk's lower bound close to the top of memory and leave the
> retry with too little space for the initrd, failing with -EADDRNOTAVAIL.
> Only advance buf_min for segments found by the walk.
> 
> Tested with a non-crash kexec_file_load() on QEMU virt, 2 GiB RAM and
> cma=64M@0xe8000000, which leaves only 64 MiB above the CMA area.
> 
> Before the fix:
> 	The retry leaks the CMA pages and kexec_file_load() returns
> 	-EADDRNOTAVAIL even though RAM below CMA is free.
> 
> After the fix:
> 	The kernel and initrd are placed below CMA and the second
> 	kernel boots.
> 
> Fixes: 55d990f0084c ("LoongArch: Add EFI binary support for kexec_file")
> Cc: Huacai Chen <chenhuacai@kernel.org>
> Cc: WANG Xuerui <kernel@xen0n.name>
> Cc: Youling Tang <tangyouling@kylinos.cn>
> Cc: Mike Rapoport (Microsoft) <rppt@kernel.org>
> Cc: Sourabh Jain <sourabhjain@linux.ibm.com>
> Cc: Kees Cook <kees@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Link: https://sashiko.dev/#/patchset/20260729031235.2840255-1-ruanjinjie%40huawei.com
> ---
>  arch/loongarch/kernel/kexec_efi.c          | 12 ++++++++----
>  arch/loongarch/kernel/machine_kexec_file.c |  2 +-
>  2 files changed, 9 insertions(+), 5 deletions(-)
>
> diff --git a/arch/loongarch/kernel/kexec_efi.c b/arch/loongarch/kernel/kexec_efi.c
> index 4824c47907ac1..1fbd0ee1deb61 100644
> --- a/arch/loongarch/kernel/kexec_efi.c
> +++ b/arch/loongarch/kernel/kexec_efi.c
> @@ -82,11 +82,15 @@ static void *efi_kexec_load(struct kimage *image,
>  			break;
>  
>  		/*
> -		 * We couldn't find space for the other segments; erase the
> -		 * kernel segment and try the next available hole.
> +		 * kexec_alloc_contig() ignores buf_min and always returns
> +		 * CMA memory, so disable it and keep buf_min.
>  		 */
> -		image->nr_segments -= 1;
> -		kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
> +		if (image->segment_cma[kernel_segment_number])
> +			image->no_cma = true;

Same as arm64: please fix the comment wording and note that no_cma
stays set for the rest of the load.

-- 
Sincerely yours,
Mike.

