Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171935;
	b=Yftl8uikHZjU2AL0zN13x/JXDpIXniZVzL7Tz4xZcpCH/LfLN2VHNX+LDztOp5ns5zrm
	 c6GVE4mf4JFt1wRwrPzHNIja+AiKDGtmRQvWyFFcugQKFaXbOLFoeO04+t2xDLO5L0cJd
	 Pj9rNs4CY3SuC/RyOqIzIa1csFmv6UTDZvaK82WOXMIj0g82Km+AZeq4KYxc69NDJGryg
	 eR9TRcdnHlLSUjqcNQ6IyYbBugaNrX7HvtXOC7SJW6kBA0Rdjg+hobS+cy/E+ET0NIls1
	 rj5X1EhC83dy/EzTwKK0JY8U2lufAq+cTHkllC8ldFvmJ0MnVVqZj8ZtK2TekPFjQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171935;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=0IMbtTox35B/QyURJz4Cf4SkyfMmaOZLklW8OY62HlA=;
	b=GDcwJ1CMsMQt2AdEsCdQZOgzWiSnhyyxMJPcR6/X03A94rmQabq/c1Ze8FDHLxk08dO4
	 plM0rY8lnuoCsoe9gcJFqB4HS8ecJNx1v3FR9uzFlrf+O7oFMiTIF4Q9fjK84tL6WrYRd
	 OOnBPDUrTxH7FRhkQcJa1C+7HLv0jhaVUJrHMZU/u+skplu8PmXd4xJgLj0jqt88hZZvx
	 BrP6dCCXyMbqOp2rMaFTD89zc2jxYIkYd/dz3kjZueyHiuQQVvh48Ycp4kFHm9fyHnosR
	 C/nnVkEgleUvleZxCbIdv9BF3ii8cxqIlSbaXWfWczxzfZLGaLrJhYIKzkLwsZJ3b8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvXNcem4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F058C606A331;
	Sun, 13 Dec 2026 14:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvXNcem4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67B481F01563;
	Sun, 13 Dec 2026 14:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171934;
	bh=0IMbtTox35B/QyURJz4Cf4SkyfMmaOZLklW8OY62HlA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kvXNcem4XHCJlhRxqXDlRkZDm1UCEij/lEV/9v/GH6Pd6fvZJZ41QP14VWOwh3ELX
	 7MEzAphbRl6qWt3NPlLuIZSd1E97xbTSsAiy8uwPX1QZpi2eVAMOviXY4dBCRledRQ
	 W9uY4EcktKNGb+jvCGYoAzOcGAAT+gH7OcNkDsSbiqEIGg7SCcfhZvC91OrJX0yp4T
	 p3XjZFkP+K7fFgA/Cg/Q7xI/jqESouR+rSrPXCtHyVYbIN9KW4EES7icB5B7d5ftfm
	 hbEz6EjvLIWv3Hmxx1NUVie4+C2AHN1CMtvCjGQZRTrXdiGczkJZdeyiOwzfT2sRTh
	 vdp7XLPf77psg==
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
Subject: Re: [PATCH v9 07/11] powerpc: kexec_file: Use the common segment
 helpers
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
In-Reply-To: <20261127100925.3019877-8-ruanjinjie@huawei.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-8-ruanjinjie@huawei.com>
Date: Sun, 13 Dec 2026 16:24:44 +0200
Message-Id: <179717188471.3624414.7555114513021755089.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi Jinjie,

> load_elfcorehdr_segment() builds the elf core header from the powerpc
> crash memory ranges and places it as a segment.  The header needs
> powerpc specific post processing, so keep building it here, but use
> kexec_add_elf_core_header() to place it.
> 
> elf64_load() also loads the initrd by hand, use kexec_add_initrd()
> for it.
> 
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: Christophe Leroy <chleroy@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  arch/powerpc/kexec/elf_64.c       |  9 ++-------
>  arch/powerpc/kexec/file_load_64.c | 14 ++++----------
>  2 files changed, 6 insertions(+), 17 deletions(-)
>
> diff --git a/arch/powerpc/kexec/elf_64.c b/arch/powerpc/kexec/elf_64.c
> index d9a466cd602e9..1ef4444946411 100644
> --- a/arch/powerpc/kexec/elf_64.c
> +++ b/arch/powerpc/kexec/elf_64.c
> @@ -96,18 +96,13 @@ static void *elf64_load(struct kimage *image, char *kernel_buf,
>  
>  	kexec_dprintk("Command line: %s", cmdline ? cmdline : "");
>  
> -	if (initrd != NULL) {
> -		kbuf.buffer = initrd;
> -		kbuf.bufsz = kbuf.memsz = initrd_len;
> +	if (initrd) {
>  		kbuf.buf_align = PAGE_SIZE;
>  		kbuf.top_down = false;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		ret = kexec_add_buffer(&kbuf);
> +		ret = kexec_add_initrd(image, &kbuf);
>  		if (ret)
>  			goto out;
>  		initrd_load_addr = kbuf.mem;
> -
> -		kexec_dprintk("Loaded initrd at 0x%lx\n", initrd_load_addr);
>  	}
>  
>  	ret = get_reserved_memory_ranges(&rmem);
> diff --git a/arch/powerpc/kexec/file_load_64.c b/arch/powerpc/kexec/file_load_64.c
> index 0cf03cee35a7e..77652db7d1caa 100644
> --- a/arch/powerpc/kexec/file_load_64.c
> +++ b/arch/powerpc/kexec/file_load_64.c
> @@ -416,9 +416,8 @@ static int load_elfcorehdr_segment(struct kimage *image, struct kexec_buf *kbuf)
>  	/* Fix the offset for backup region in the ELF header */
>  	sync_backup_region_phdr(image, headers, false);
>  
> -	kbuf->buffer = headers;
> -	kbuf->mem = KEXEC_BUF_MEM_UNKNOWN;
> -	kbuf->bufsz = headers_sz;
> +	image->elf_headers = headers;
> +	image->elf_headers_sz = headers_sz;
>  
>  	/*
>  	 * Account for extra space required to accommodate additional memory
> @@ -427,13 +426,9 @@ static int load_elfcorehdr_segment(struct kimage *image, struct kexec_buf *kbuf)
>  	kbuf->memsz = headers_sz + kdump_extra_elfcorehdr_size(cmem);
>  	kbuf->top_down = false;
>  
> -	ret = kexec_add_buffer(kbuf);
> -	if (ret) {
> -		vfree(headers);
> +	ret = kexec_add_elf_core_header(image, kbuf);
> +	if (ret)
>  		goto out;
> -	}
> -
> -	image->elf_load_addr = kbuf->mem;
>  
>  	/*
>  	 * If CONFIG_CRASH_HOTPLUG is enabled, the elfcorehdr kexec segment
> @@ -442,7 +437,6 @@ static int load_elfcorehdr_segment(struct kimage *image, struct kexec_buf *kbuf)
>  	 * memory in the FDT prepared for kdump.
>  	 */
>  	image->elf_headers_sz = kbuf->memsz;

kexec_add_elf_core_header() already sets elf_headers_sz to kbuf->memsz
when it is larger, so this assignment is redundant now.

The helper also sets elfcorehdr_index on powerpc with CRASH_HOTPLUG and
MEMORY_HOTPLUG, where it used to be found by the ELFMAG scan in
crash_handle_hotplug_event(). That also excludes the segment from the
purgatory digest. It's harmless since powerpc purgatory does not verify
the digest, but it's a behaviour change that should be spelled out (or
avoided if the index assignment stays in arch code as suggested on
patch 2).

-- 
Sincerely yours,
Mike.

