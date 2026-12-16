Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403352;
	b=ItyDtM2fZQ+MG9PQOAgWdbDWPI2wWFEdOmDK1SWnXbS5mDgq1P/gNOBsOuHjjwz4Q70I
	 3TArHR6nkiER+eJ0kQZOOoxm1tevmG3CfQG7TSU3bzqKa2q2lwz58aorTaAZJzspv4Pad
	 mOa+REkeLcr0GPMBr4u7FsmdAXcZ89bXvYw3jf3j0pvk/deEDymWMty/6Ug3ylbgZ/qXL
	 MP34t7xnuCcQeuinQy9zMwyNwUFclqCPF+UMoxE+rNMMAYmx8P40ZbQF0w8WZaTmOwXvp
	 CN5naWtIQxUEjradlxj882IRJF8gBOh7xYo68cqgS8lcGDvn0RWWPFsqVbonoTVyqUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403352;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AOUD9U/SvZUFkhfECULun0amnsf1pwa6MY0Z48y6wl8=;
	b=zZH3i64/UwdMJTRkTW8p0wCKiAR2/fytTp3zlUAaDmLmLr1ZHtbEOOpTHaLKWqthsD6O
	 FRFsZF29fz4VJthUAQc3JQgb5tTkqD7egBLNpmszPThCxilRl9cC7FPFaalAybWRnr2hB
	 sdHEfr+7Lc4qIUkijkpODycxS5g9kSemFv/LAoPKVA6sHYoDF/fBKQm5Yp2/1cTu9e27h
	 BxO1XZkenknI01DUxbzuhV0TXKHhbjwrCXNGqH60vcDJ5EBaNUmaMhkm4lH4F6CCT0m9Q
	 hb5kpUbE20xxUyL5DFSfYN2YMj3EnkkIcVL5/FdDNHDj6TAkSdTofOoJFrBE6zGkb7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MTKBK4D6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9AE606A326
	for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 06:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MTKBK4D6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5DF51F00936;
	Wed, 16 Dec 2026 06:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797403352;
	bh=AOUD9U/SvZUFkhfECULun0amnsf1pwa6MY0Z48y6wl8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MTKBK4D6gyNTq2Tw8PbdvMvD861/JQbX6DVpVR2gyoH8zRuelMFvBU9aEhgOR3hxD
	 oEbnQp65zf2OSIwUJiOKD7+462bg3fxvv2tdVbPIwNVinYqwXvoUnNwR6OvcHJqvvU
	 yaqREhT5bfXeWLQI1Xbn9qH7bydosUChpef15AK8=
Date: Tue, 15 Dec 2026 22:42:31 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev, lkp@intel.com, WANG Xuerui
 <kernel@xen0n.name>, Chenghua Xu <xuchenghua@loongson.cn>, Zhensong Liu
 <liuzhensong@loongson.cn>
Subject: Re: [PATCH] LoongArch: avoid ELF32 relocation overflow in debug
 builds
Message-Id: <20261215224231.c1592055a9d80f32ae6c6272@linux-foundation.org>
In-Reply-To: <CAAhV-H69auzex==858PZVVB8Ca6xC9WXyHbovs4ownmytmHSLg@mail.gmail.com>
References: <91ea80ca73e64519bf037c036390d4e1.1@linux-foundation.org>
	<CAAhV-H69auzex==858PZVVB8Ca6xC9WXyHbovs4ownmytmHSLg@mail.gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 14:19:30 +0800 Huacai Chen <chenhuacai@kernel.org> wrote:

> >  arch/loongarch/Makefile |    5 +++++
> >  1 file changed, 5 insertions(+)
> >
> > --- a/arch/loongarch/Makefile~loongarch-avoid-elf32-relocation-overflow-in-debug-builds
> > +++ a/arch/loongarch/Makefile
> > @@ -76,6 +76,11 @@ else  # CONFIG_32BIT_REDUCED
> >  ld-emul                        = $(32bit-emul)
> >  cflags-y               += -march=la32rv1.0 -mabi=ilp32s -mcmodel=normal
> >  endif
> > +
> > +# Keep .debug_str labels from exhausting the 24-bit ELF32 relocation index.
> > +ifdef CONFIG_DEBUG_INFO
> > +KBUILD_CFLAGS                  += $(call cc-option,-fno-merge-debug-strings)
> > +endif
> Can this modification be applied on both 32 and 64 bits?

I was hoping you'd know that ;)

<llm>
: 64-bit doesn't need it and it would cost something.
: 
: The overflow is specific to ELF32, where r_info has only 24 bits for
: the symbol index. ELF64 has 32 bits, so a 64-bit vmlinux.o is nowhere
: near the limit.
: 
: And the option isn't free. By default the strings go into a mergeable
: .debug_str and the linker keeps one copy of each. With
: -fno-merge-debug-strings GCC writes each string inline in .debug_info,
: in every object file which uses it, so the debug info in vmlinux gets
: bigger. I haven't measured by how much.
</llm>

Please take that patch as a bug report.  I'm seeing a lot of sysbot
reports like this and they keep pointing back at loongarch.

