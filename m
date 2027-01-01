Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809465;
	b=RA7SBMb/oClXTb5hQDaqs55oC23U2n47vOlv+B6hUwcj+Ygq+Mw1JKn6AyIF3gDV4Qcp
	 5BC1lb51oQ775G3rDcvNAIZMC2J3CpFc71kseQqX1Rzj5WETRycLjz+gANvJgFI8AwT9e
	 CHFSy+6/5o+aXEef/8jfPaJ1Dhw8MXiXAEaq8+ZHlmeX688R4+zDvebLaxVuHqoM56jTL
	 sqzUdwHaACOViR8a4X6rLXBlu7WVXZr6sSISvub1rIg2udvHwdZ8AM3flZI4LWKYTG5sN
	 nybDOY7+AcDLtRN4FwrVgpfcz6QKlj4/iomdYP/Rmc0Ftj8LybwnXwkNT7H1rdMPfgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809465;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9jmskdALJgckHr7lcR/2SmcKqqTXpPV65fdaGG5beEA=;
	b=fFRFl9nO3m2wlVKoKNS5j/uo4BX45AUmv1QVmJ8p2tz+/IpvLzajRjIQ6YgLJ23gXw/v
	 m7O+eOBKsZs7paKSfcwvFmHz+UToUBoe1onfJHZVNK9ANXGmbnoYvJ8+3EzToRh5kCkLl
	 /Ss2ewLeUCUYlWiTDg4vjXfh1LTGiofMQxUDlbtpwRpil0Y5MANXCvEKZp/KMaaAm/0FC
	 S7uhzASaQrEfBqYMP2bP5TB3uaOtDm2Ww192J7YISbfxWCvyiSsLjDLT1M8/5Nmq/TgkV
	 EDGdFURLnzOy4iSuhBNyPMQlGFrd9Vy8qMYtiIjF+3YfChPH4kWmY4JsMIZhxaZ8kjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/WfmVYT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D60606A684
	for <loongarch@lists.linux.dev>; Fri,  1 Jan 2027 13:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/WfmVYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DC051F0283D
	for <loongarch@lists.linux.dev>; Fri,  1 Jan 2027 13:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798809465;
	bh=9jmskdALJgckHr7lcR/2SmcKqqTXpPV65fdaGG5beEA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=F/WfmVYT2Kpw9usj4+lgjG8qlBiudPt37ieNK983cREhHFTb/TYD5khQmTPHaYamo
	 T8uCNh0Uv08tPKqNOAcp46Tsd6mKpgXJJM3CSFAkCKU0U47u9WmGjIF1CxLq3Y4obD
	 +p7bASaO3gysJSqf7+W8IRQzD3WB4A11LhZEAI+ILsAK/1TlsH4iSWr0zyTl5xBC45
	 ptoA7iMUUV0yhFcp8CoA4Q0zqkB2EpPSKArofy5f33kD+jja4X1vMRsm5UJve28jXF
	 dwaeDYuoUc+TbCd8ZuMsLoEoupMCVC+VmSjNxNqJZUarC4q3n6NVfmwSmPUtdmuYqg
	 iDCwHSnTQQWuw==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so11655315a12.3
        for <loongarch@lists.linux.dev>; Fri, 01 Jan 2027 05:17:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGB0Dj+LiYVc+YYlrF5oX8BH7UOm1nBJLI6DDmCEErfml1cFB6+lBs/kQEpLE8kiLxkA3vz5dO5FYU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGwoVpxv+Cf6b0K1LUboLA8Ank05GJCCmBR1vgJS100Zj7+zJki
	p1R8/VRAKrPxV5MA95bqwgUMO503hX7ol3X5+OcfXCxAzclXt8EMNFPnUO7zNAtt2UD4F3VFXmc
	Llw03Ti5T/D4eG4woRyPCY11KpT5ip0k=
X-Received: by 2002:a05:6402:2811:b0:6d4:55ba:6443 with SMTP id
 4fb4d7f45d1cf-6d455ba6786mr14062971a12.20.1798809463623; Fri, 01 Jan 2027
 05:17:43 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127100925.3019877-1-ruanjinjie@huawei.com> <20261127100925.3019877-12-ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-12-ruanjinjie@huawei.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 1 Jan 2027 21:17:32 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7ZxwYB0Wa08XjJmTB6h66HiJm5qNB448rCquD7OfZV-A@mail.gmail.com>
X-Gm-Features: Aa3M54qvMvAUnginbKZvwzOuKnHBIPVB3viL2z2_-Qn97vtMSsvPegV14iMEoHo
Message-ID: <CAAhV-H7ZxwYB0Wa08XjJmTB6h66HiJm5qNB448rCquD7OfZV-A@mail.gmail.com>
Subject: Re: [PATCH v9 11/11] LoongArch: kexec_file: Fix CMA segment placement retries
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, robh@kernel.org, saravanak@kernel.org, 
	akpm@linux-foundation.org, baoquan.he@linux.dev, rppt@kernel.org, 
	pasha.tatashin@soleen.com, pratyush@kernel.org, ben@cressey.dev, 
	leitao@debian.org, mpilaniy@redhat.com, yeoreum.yun@arm.com, 
	coiby.xu@gmail.com, Yeking@red54.com, prudo@redhat.com, 
	bradley.morgan@linux.dev, sourabhjain@linux.ibm.com, blum@kernel.org, 
	hbathini@linux.ibm.com, qirui.001@bytedance.com, hui.wang@canonical.com, 
	sohammetha01@gmail.com, guoren@kernel.org, gaohan@iscas.ac.cn, 
	ionut.nechita@windriver.com, vishal.l.verma@intel.com, seanjc@google.com, 
	ardb@kernel.org, arnd@arndb.de, tzimmermann@suse.de, kas@kernel.org, 
	rick.p.edgecombe@intel.com, mhklinux@outlook.com, piliu@redhat.com, 
	shradhagupta@linux.microsoft.com, thuth@redhat.com, ebiggers@kernel.org, 
	me@linux.beauty, mclapinski@google.com, graf@amazon.com, 
	tangyouling@kylinos.cn, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Acked-by: Huacai Chen <chenhuacai@loongson.cn>


On Fri, Nov 27, 2026 at 6:10=E2=80=AFPM Jinjie Ruan <ruanjinjie@huawei.com>=
 wrote:
>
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
> cma=3D64M@0xe8000000, which leaves only 64 MiB above the CMA area.
>
> Before the fix:
>         The retry leaks the CMA pages and kexec_file_load() returns
>         -EADDRNOTAVAIL even though RAM below CMA is free.
>
> After the fix:
>         The kernel and initrd are placed below CMA and the second
>         kernel boots.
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
> Link: https://sashiko.dev/#/patchset/20260729031235.2840255-1-ruanjinjie%=
40huawei.com
> ---
>  arch/loongarch/kernel/kexec_efi.c          | 12 ++++++++----
>  arch/loongarch/kernel/machine_kexec_file.c |  2 +-
>  2 files changed, 9 insertions(+), 5 deletions(-)
>
> diff --git a/arch/loongarch/kernel/kexec_efi.c b/arch/loongarch/kernel/ke=
xec_efi.c
> index 4824c47907ac..1fbd0ee1deb6 100644
> --- a/arch/loongarch/kernel/kexec_efi.c
> +++ b/arch/loongarch/kernel/kexec_efi.c
> @@ -82,11 +82,15 @@ static void *efi_kexec_load(struct kimage *image,
>                         break;
>
>                 /*
> -                * We couldn't find space for the other segments; erase t=
he
> -                * kernel segment and try the next available hole.
> +                * kexec_alloc_contig() ignores buf_min and always return=
s
> +                * CMA memory, so disable it and keep buf_min.
>                  */
> -               image->nr_segments -=3D 1;
> -               kbuf.buf_min =3D kernel_segment->mem + kernel_segment->me=
msz;
> +               if (image->segment_cma[kernel_segment_number])
> +                       image->no_cma =3D true;
> +               else
> +                       kbuf.buf_min =3D kernel_segment->mem + kernel_seg=
ment->memsz;
> +
> +               kexec_rollback_segments(image, kernel_segment_number);
>                 kbuf.mem =3D KEXEC_BUF_MEM_UNKNOWN;
>         }
>
> diff --git a/arch/loongarch/kernel/machine_kexec_file.c b/arch/loongarch/=
kernel/machine_kexec_file.c
> index 00940f20b45e..adf7416ff49f 100644
> --- a/arch/loongarch/kernel/machine_kexec_file.c
> +++ b/arch/loongarch/kernel/machine_kexec_file.c
> @@ -190,7 +190,7 @@ int load_other_segments(struct kimage *image,
>         return 0;
>
>  out_err:
> -       image->nr_segments =3D orig_segments;
> +       kexec_rollback_segments(image, orig_segments);
>         kfree(modified_cmdline);
>         return ret;
>  }
> --
> 2.34.1
>
>
