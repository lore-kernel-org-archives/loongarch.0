Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291375;
	b=Ee/t5b8zq5m8rUabQzCFyi1s9rYl0rb/DfhdxeBJ4GEd6mQPOa+ahKSYXKAHb5Bgocxk
	 XTLvNP5msNOy6IxoOoPGx5cfwNbZBUazYj7OKoXm9LLdFlYvtoxRYVTQD0tQsE6z4tXeg
	 l7ghXOe5oXRwOdvzMhrZuSeaNh+EhYhDyW4ANlbtqq+RolL72ujIm3aeS5M5UVqa3DOIC
	 dJwM/migkkTfQyB4l1jw0FWDuI24NH7x1WnMiEqGEEc83+EWyIBVvO17DMJjf+u/PO2DJ
	 yC4t0oPBS3vR0Hyl3teuq9jf7RBSJbiEQqqxJLJ9MpObBf9MnDuP+LFDXXWRn7vC6eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yQthc2JFTgxojfnVSiPP5eVYZb0zkbh5M1chqpMV82E=;
	b=AgSQNfUospihJzjoF5EVrz9dMqpTf4ilOTzzTaXS5WSLQuAe9cJE4xQ9q2v81P4G5twG
	 RHQDxLWeY6cf32VLQ1QLYJAiHlzbEmNCh+Df2Y92R6+PkXGcarfJLAqzv+bLaDadcOKs6
	 8ojR+KWOOa5JUIMv4QayYNIjG2Mv40omy2jZgZoWXo8tvAUkoOOHDvRK0mW99cnDDIFGa
	 MGz3qko8tLKmhRUxEccqfIJw2FGtukgypfDU700+vWGSKjfSqc7MZqRVBWC4y1k1Cvczj
	 KfdKQvihxZuicAQFfVuzF+DcTQr0luv4rMKX9eLuCCjnA2ZWiJ3TUriPpMqwckVwbOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0W5PhR7;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBE9606A32D
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 09:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBE9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0W5PhR7
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso56318565ad.1
        for <loongarch@lists.linux.dev>; Thu, 03 Dec 2026 01:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291374; x=1796896174; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yQthc2JFTgxojfnVSiPP5eVYZb0zkbh5M1chqpMV82E=;
        b=M0W5PhR7gAxUNd6IjgVu26qcZG3jIbV++kRkXcAWH3cZO8tOrbvyYQNwSaKIKUIuyy
         WFTqKlGvMxRwyboNPnNwVNBU3WU7NB6ehEkVZ9i7SwJEycb4EnY1uBSogZqkC/LjS9yf
         opa+Mo7OWXWWU9Nw3x0lrMt8IFZpBYfmruvyjKUeTnky+L/SBdfSlbrCT8t4pLPHhsj6
         wMljTjlW2yDexYsM4eJ0YArRHry+cX61Fc3Kj43MOlFvMfirMKqpd9woQ0H226Nvzd9Q
         CAlQZn0JFL4qM8Y/a/iZBxNPy/qz+JGFa7zlRLCyqV3bqJbNXKGCQHaxNcBIKJnLyNdo
         fy1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291374; x=1796896174;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQthc2JFTgxojfnVSiPP5eVYZb0zkbh5M1chqpMV82E=;
        b=VAQid2h1x924XEcJuiAOfbonKYjVinqzQuUmyfdP6X7jibINgacSkaDOWOmUjX8WLT
         pW01m+c2m5gXXQQfIoznW8TFIPbJdQ0mEIIzOGGJqWLKeBJeA/5i/q2FZ4ubxAjpCD+C
         WzhRn5MDFoGdX5VHz4Dmpy3apLvZJmmR3TXOY8cwH/mFYZ+6Z4n8om4J56X2kEEGhTtp
         /CIdKF8w3m11/dvvV/a462UBmnr8j2e5BdXIgqbOE/WNrcJY/bA11C76Z+3g8xX9/jDO
         mewZ17MaqCpZKAVTUUriSTmx//QLDBPG0YOYKPjGRwY/6qoPiaMtWgHJ238IfV4msdWs
         QcdA==
X-Forwarded-Encrypted: i=1; AL+hErGqt2PM/d33HgQxXvBFGEeaqIq9qDQYJx4K3pv2LsenMgkxe4DQObA6Uf9COF9OqYEA5Ap8fAWue0o=@lists.linux.dev
X-Gm-Message-State: APuU4Z+m3Q8n+5T43TwMWHatoQIwzdZlRYj77jcFpsh/oW23RBMuLtjl
	TFS3gQpl/W/tSFIREmP3UgpxxFWLeUDDCdunKERJ6qnf2X6VX2QEsc5p
X-Gm-Gg: AZFdTZeYkuNAZJFHormy+mrm4rH4xqPRL23DgRzC4k3ZWLJmFJ7GnJxpNiUFk/gmKuA
	XqPQw/M45gnJo292FhPhVFQ8a/y5dVnuCzkK2UbVhN+6khYVTDZr0Bz1i7fBXKoFMvrGVzrrfD9
	eO2g2vz7zD76YTi/V6iO22xG70z/9OcSUFE7W+RfK3tOw1qLZzqOSJhlqvpjMk0rULb7AgJYhkf
	N+rGDd7EMv5siCC2HzrmZePe+RSCEsffpamCQgjzDbrgJxfXt7Hv8YEOArWWEiheU4F+M3k2fhu
	eoHePXPBz4PnaYC5nla6F2FXIwzIjlrOLVCRJHiNVjoHtHv9sW+DIzDl5in6h76MT8M2suVHPN8
	TCCJpbXijoxVlYUYCjQoVgZRoklJj2xuGABT1KIV8DPP+0++2aLo9FIdlYCy201I6hiLA54L5OQ
	O3km40rXJ+o0012PJdE0hqAdRfSd0ZSaSZhjbD9fJ/tz5w5uLoN57K3Y36HH6fPtH3LF4rGd9pH
	gQ5JM7Jbny6GuA8Foi5SDh5Vfuj89o/A2BQ1eHd7nqdgs97rj3yyWl2I9q6mGgmQUiV79d0UReh
	FR5zTQNdt4i60Npl6t6RJ2n1aUjy+D4wYGT2q4cIWwWm4syW
X-Received: by 2002:a17:903:987:b0:2f1:7311:e4bc with SMTP id d9443c01a7336-2f17311e633mr58757725ad.18.1796291374219;
        Thu, 03 Dec 2026 01:49:34 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f15f6c27cfsm47337065ad.35.2026.12.03.01.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:49:33 -0800 (PST)
Date: Thu, 3 Dec 2026 17:48:52 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au, 
	npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, robh@kernel.org, saravanak@kernel.org, akpm@linux-foundation.org, 
	baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
	ben@cressey.dev, leitao@debian.org, mpilaniy@redhat.com, yeoreum.yun@arm.com, 
	coiby.xu@gmail.com, Yeking@red54.com, prudo@redhat.com, bradley.morgan@linux.dev, 
	sourabhjain@linux.ibm.com, blum@kernel.org, hbathini@linux.ibm.com, qirui.001@bytedance.com, 
	hui.wang@canonical.com, sohammetha01@gmail.com, guoren@kernel.org, gaohan@iscas.ac.cn, 
	ionut.nechita@windriver.com, vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org, 
	arnd@arndb.de, tzimmermann@suse.de, kas@kernel.org, rick.p.edgecombe@intel.com, 
	mhklinux@outlook.com, piliu@redhat.com, shradhagupta@linux.microsoft.com, 
	thuth@redhat.com, ebiggers@kernel.org, me@linux.beauty, mclapinski@google.com, 
	graf@amazon.com, tangyouling@kylinos.cn, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	kexec@lists.infradead.org
Subject: Re: [PATCH v9 02/11] kexec: Add helpers to load the elf core header,
 initrd and FDT
Message-ID: <6qertvtuc6g7lx2f2r4pmvivbhw6m3orwlg5m6k3kr3kshzaqy@w33lihepgyhd>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-3-ruanjinjie@huawei.com>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127100925.3019877-3-ruanjinjie@huawei.com>

On Fri, Nov 27, 2026 at 06:09:16PM +0800, Jinjie Ruan wrote:
> arm64, LoongArch and RISC-V load the kdump kernel's elf core header and
> initrd by hand, and arm64 and RISC-V also build the device tree for the
> kexec kernel and place it as a segment.  Add helpers for them so that
> every architecture keeps its own placement policy, which the caller
> puts into the kexec_buf:
> 
> - kexec_prepare_elf_core_header() builds the header once per image and
>   returns the number of memory ranges, which x86 needs to size its
>   crash hotplug reservation.
> 
> - kexec_add_elf_core_header() places the prepared header as a segment.
>   The caller provides the kexec_buf with its placement policy and the
>   size to reserve: x86 and powerpc put their crash hotplug reservation
>   there, the other architectures the header size.
> 
> - kexec_add_initrd() places the initrd from the image.
> 
> - of_kexec_add_fdt() builds the device tree for the kexec kernel, packs
>   it and places it.
> 
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Suggested-by: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  drivers/of/kexec.c    | 35 +++++++++++++++++++++++++
>  include/linux/kexec.h |  6 +++++
>  include/linux/of.h    |  4 +++
>  kernel/kexec_file.c   | 60 +++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 105 insertions(+)
> 
> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> index bb4e0d9bfd38..a6f07c33fc40 100644
> --- a/drivers/of/kexec.c
> +++ b/drivers/of/kexec.c
> @@ -533,3 +533,38 @@ void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>  
>  	return fdt;
>  }
> +
> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
> +		     unsigned long initrd_load_addr, const char *cmdline,
> +		     void **fdt)
> +{
> +	void *new_fdt;
> +	int ret;
> +
> +	new_fdt = of_kexec_alloc_and_setup_fdt(image, initrd_load_addr,
> +					       image->initrd_buf_len,
> +					       cmdline, 0);
> +	if (!new_fdt) {
> +		pr_err("Preparing for new dtb failed\n");
> +		return -EINVAL;
> +	}
> +
> +	fdt_pack(new_fdt);
> +
> +	kbuf->buffer = new_fdt;
> +	kbuf->bufsz = kbuf->memsz = fdt_totalsize(new_fdt);
> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> +
> +	ret = kexec_add_buffer(kbuf);
> +	if (ret) {
> +		kvfree(new_fdt);
> +		return ret;
> +	}
> +
> +	*fdt = new_fdt;
> +
> +	kexec_dprintk("Loaded dtb at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
> +
> +	return 0;
> +}
> diff --git a/include/linux/kexec.h b/include/linux/kexec.h
> index bac11e940e74..491046a90ffa 100644
> --- a/include/linux/kexec.h
> +++ b/include/linux/kexec.h
> @@ -258,6 +258,12 @@ int kexec_kernel_verify_pe_sig(const char *kernel, unsigned long kernel_len);
>  
>  extern int kexec_add_buffer(struct kexec_buf *kbuf);
>  int kexec_locate_mem_hole(struct kexec_buf *kbuf);
> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf);
> +#ifdef CONFIG_CRASH_DUMP
> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
> +				  unsigned long *nr_ranges);
> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf);
> +#endif
>  
>  #ifndef arch_kexec_apply_relocations_add
>  /*
> diff --git a/include/linux/of.h b/include/linux/of.h
> index 44d83133a65a..5934097e7a21 100644
> --- a/include/linux/of.h
> +++ b/include/linux/of.h
> @@ -480,10 +480,14 @@ int of_map_msi_id(const struct device_node *np, u32 id,
>  phys_addr_t of_dma_get_max_cpu_address(struct device_node *np);
>  
>  struct kimage;
> +struct kexec_buf;
>  void *of_kexec_alloc_and_setup_fdt(const struct kimage *image,
>  				   unsigned long initrd_load_addr,
>  				   unsigned long initrd_len,
>  				   const char *cmdline, size_t extra_fdt_size);
> +int of_kexec_add_fdt(struct kimage *image, struct kexec_buf *kbuf,
> +		     unsigned long initrd_load_addr, const char *cmdline,
> +		     void **fdt);
>  #else /* CONFIG_OF */
>  
>  static inline void of_core_init(void)
> diff --git a/kernel/kexec_file.c b/kernel/kexec_file.c
> index 1f128c6e6fa3..66f389346c2b 100644
> --- a/kernel/kexec_file.c
> +++ b/kernel/kexec_file.c
> @@ -109,6 +109,66 @@ static void kexec_free_elf_headers(struct kimage *image)
>  	image->elf_headers_sz = 0;
>  }
>  
> +#ifdef CONFIG_CRASH_DUMP
> +int kexec_prepare_elf_core_header(struct kimage *image, bool need_kernel_map,
> +				  unsigned long *nr_ranges)
> +{
> +	int ret;
> +
> +	/*
> +	 * The header does not depend on where the segments are placed, so
> +	 * the loaders' placement retries can reuse the same build.
> +	 */
> +	if (image->elf_headers)
> +		return 0;

The header is now built only at the first attempt and reused afterwards,
if new memory is hotplugged after that build, the reused header would miss
the newly added memory and the resulting vmcore would not cover it, is that
right?

Thanks,
Wandun
> +
> +	ret = crash_prepare_headers(need_kernel_map, &image->elf_headers,
> +				    &image->elf_headers_sz, nr_ranges);
> +	if (ret)
> +		pr_err("Preparing elf core header failed\n");
> +
> +	return ret;
> +}
> +
> +int kexec_add_elf_core_header(struct kimage *image, struct kexec_buf *kbuf)
> +{
> +	int ret;
> +
> +	kbuf->buffer = image->elf_headers;
> +	kbuf->bufsz = image->elf_headers_sz;
> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> +
> +	ret = kexec_add_buffer(kbuf);
> +	if (ret)
> +		return ret;
> +
> +	image->elf_load_addr = kbuf->mem;
> +
> +	kexec_dprintk("Loaded elf core header at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> +		      image->elf_load_addr, kbuf->bufsz, kbuf->memsz);
> +
> +	return 0;
> +}
> +#endif /* CONFIG_CRASH_DUMP */
> +
> +int kexec_add_initrd(struct kimage *image, struct kexec_buf *kbuf)
> +{
> +	int ret;
> +
> +	kbuf->buffer = image->initrd_buf;
> +	kbuf->bufsz = kbuf->memsz = image->initrd_buf_len;
> +	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> +
> +	ret = kexec_add_buffer(kbuf);
> +	if (ret)
> +		return ret;
> +
> +	kexec_dprintk("Loaded initrd at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> +		      kbuf->mem, kbuf->bufsz, kbuf->memsz);
> +
> +	return 0;
> +}
> +
>  /*
>   * Free up memory used by kernel, initrd, and command line. This is temporary
>   * memory allocation which is not needed any more after these buffers have
> -- 
> 2.34.1
> 
