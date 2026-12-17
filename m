Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520340;
	b=LzcvXkD4Yz050ZgKLzstKk7kGNngvQJOi7sqdaMoB8u1ThW5yKIINLKI0n54g6Zo/QtH
	 2hkqczruU9cW23vL42rCu8DFnz4xbPCvfYwmK/7S9TDXghMO1BTnOdRWmLCNnbHEoexrs
	 3BJ6MopdhMe9aLTQNzTKpc0LVf4fK3dRwo2z/kBfS/YXTzZWa2+I11ehfdCYQGAh2J7tp
	 dx8F/FdV1RjeXCn8knhznvppgNmRmSB1UZEncru11hmkXC7unIfgo8OqiLa0kiYkSofM+
	 b04QSWQRCs64SyQE+XaFaEt0rQGYoFhNSdcpxjETe2cdHa7y5FO10pT9IiI5AJXqxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520340;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XBdK9RM60JNHyEmCLULX/Qxy93gXxX7+Mm0Q/Xn71bA=;
	b=Uh+3dgOHS+u90Qkopz8vic66fuKUzCSkioN2GY8XXQKS6qRwx+N226z9yeQF2qUeJcZU
	 c5QkVzbn9ehWwE3H02lk8V2SIDgYRzomkX86lpp0g1B6QKvC3Pzqcxr7lXrWaQJOzPNEV
	 VjEh1G/I2Q5HHbl7UrgxZU2S0QzCJSb/t1s6nGiCEzlHldClDxCNrJ4MYuE9AmGiYK2wD
	 fN+0YDbOhkJdoiefNKYC5VKvcLeYPIxdaCgKVbbGzpwrpw5bMGvzX6PT3xsI3gXaP9OJL
	 G+bIci0Gn5zAQNoF+t6O92AU18WXkrV0bA4dckYmceQPXtvnGpX9L7Sh6Kwh8Ujxu1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="Dpxvn5/u";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85864606A31D
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 15:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85864606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Dpxvn5/u
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D5EC1143D;
	Thu, 17 Dec 2026 07:12:15 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4C6D63F632;
	Thu, 17 Dec 2026 07:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797520338; bh=iBXAgzni2PfACNLu7jEhT9ihpsbYQyVQB0abPYZVLP0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Dpxvn5/ujki8vjPpFSQxAqspFpjVs3knv/NUw4euQwVesAz/uFoDHqMjOOLVTFxod
	 PFXrFhY/5zOyT0+gsN4HNKasW9GK1ZJyC3KLLTLx8rVS7qY2NH9ESA4bL0pCpFXfZ5
	 bRue0k8cSvC2E26W7bj/CSP6Lh8NDUcgDNq1uLBc=
Date: Thu, 17 Dec 2026 15:12:06 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org,
	kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au,
	npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
	sshegde@linux.ibm.com, pjw@kernel.org, palmer@dabbelt.com,
	aou@eecs.berkeley.edu, alex@ghiti.fr, tglx@kernel.org,
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com,
	hpa@zytor.com, robh@kernel.org, saravanak@kernel.org,
	akpm@linux-foundation.org, baoquan.he@linux.dev, rppt@kernel.org,
	pasha.tatashin@soleen.com, pratyush@kernel.org, ben@cressey.dev,
	leitao@debian.org, mpilaniy@redhat.com, yeoreum.yun@arm.com,
	coiby.xu@gmail.com, Yeking@red54.com, prudo@redhat.com,
	bradley.morgan@linux.dev, sourabhjain@linux.ibm.com,
	blum@kernel.org, hbathini@linux.ibm.com, qirui.001@bytedance.com,
	hui.wang@canonical.com, sohammetha01@gmail.com, guoren@kernel.org,
	gaohan@iscas.ac.cn, ionut.nechita@windriver.com,
	vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org,
	arnd@arndb.de, tzimmermann@suse.de, kas@kernel.org,
	rick.p.edgecombe@intel.com, mhklinux@outlook.com, piliu@redhat.com,
	shradhagupta@linux.microsoft.com, thuth@redhat.com,
	ebiggers@kernel.org, me@linux.beauty, mclapinski@google.com,
	graf@amazon.com, tangyouling@kylinos.cn, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	kexec@lists.infradead.org
Subject: Re: [PATCH v9 10/11] arm64: kexec_file: Fix CMA segment placement
 retries
Message-ID: <ayP7xut2AUUv3AJg@arm.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-11-ruanjinjie@huawei.com>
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
In-Reply-To: <20261127100925.3019877-11-ruanjinjie@huawei.com>

On Fri, Nov 27, 2026 at 06:09:24PM +0800, Jinjie Ruan wrote:
> diff --git a/arch/arm64/kernel/kexec_image.c b/arch/arm64/kernel/kexec_image.c
> index a2a7c283b331..1cbb3c73c6e9 100644
> --- a/arch/arm64/kernel/kexec_image.c
> +++ b/arch/arm64/kernel/kexec_image.c
> @@ -109,11 +109,15 @@ static void *image_load(struct kimage *image,
>  			break;
>  
>  		/*
> -		 * We couldn't find space for the other segments; erase the
> -		 * kernel segment and try the next available hole.
> +		 * kexec_alloc_contig() ignores buf_min and always returns
> +		 * CMA memory, so disable it and keep buf_min.
>  		 */

As per Mike's point, maybe something like:

		/*
		 * kexec_alloc_contig() ignores buf_min, so a retry could get
		 * the same CMA block again. Disable CMA for the rest of this
		 * load and search from the current buf_min.
		 */

> -		image->nr_segments -= 1;
> -		kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
> +		if (image->segment_cma[kernel_segment_number])
> +			image->no_cma = true;
> +		else
> +			kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
> +
> +		kexec_rollback_segments(image, kernel_segment_number);
>  		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;

I don't have a better idea, so:

Acked-by: Catalin Marinas <catalin.marinas@arm.com>
