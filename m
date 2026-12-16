Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401988;
	b=FF1Bj3+nClP4sTrwSJ/EgQnk5RNbx38++Gaohh/tnqR1ud8S8fAKxVscyYDdd151lhOR
	 zNb016xHe7VMoGDb3GXJI9s+x7thFBpR7GsLNEqIYznf9DS7h7rngpGIWJMiIrtYDsfov
	 L3wuQWcqmOzdzMRjjNJhZFpoeQJao70bLeOWuEebwuJT1Det1WyKnVv39/9vE80urnt8r
	 d4nKR22rV1uuLWl3Tu3321njRSQQlL4svMV5/zyZxp0wTgKMjDeUTVVjJo2GyrlwvaIlS
	 dLWiBOPHYrnk03HKIPwuqBHDvOTaEp0jEqHFzALp5wz1bAY+ykguHTrp5ogShoqBGag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401988;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FSp1+5a8fvfxYv+fqJKyZvt3643jFW8JJEvYfmMt3hM=;
	b=T9Ck6WI3+50Yw9lvC7dGif6jGTNXT29XJRCjL3A7BI09Lau8wDQiH039gHze6HEXe+/h
	 Td5DvTuOwFrWnXUgmxZYDHmqqr967GcW703opFX/YnKRsStiOJlmz6i4dFQSw0xzzaere
	 Dzsur3U5OphCXYzmyZihgIGntIp6GIciNl9lT0HYS1y3xDIdcHe5vwtkJdbyCFl0+pBL7
	 zpue+DzrxFtILE4Ir5f8a8vowZV3GVuQ8dOBpO8RNWkvU4v9qu3EnF0JD+owUy/eQOA+u
	 6KSwj2OMWgNqJwD0dgSYCmymqwphv2YRNrW4BIK6GA6CdtTd+YdKNONcWOjL0C6CWVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQ4v+t5n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEB5606A31D
	for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 06:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQ4v+t5n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F881F00936
	for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 06:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797401988;
	bh=FSp1+5a8fvfxYv+fqJKyZvt3643jFW8JJEvYfmMt3hM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eQ4v+t5nsXpHXaSVxZUodl7o0yP7+heSBtKXSzKYq/ltzIJizA9HqvQ7j2q7relzO
	 +NljreywTe2exkKUPbV1RYBDqNdGpqpf/4SaJoAvKye9GKNzWcybO0zr4Pr+Qgfmch
	 5lm0SrwPcXeOnsDGcxnwA9r6gwhxmKnDHXzxvGLbXBu03pKoVhn3TcDYaBvySSAjtn
	 znFX8wURUW0f2v4xyvOsJ5jDqaaVpYc+JEvi0GGcT7qhOfzUekjjBKfwQAb/TPaLF4
	 LBP9kG0cUPxJ5cQ+nt79q/6Hkz2uj/ZW3EFEiB6XumUMAuGhL2lavodhB645UPVWtw
	 Z6uP7DDGKhbbg==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so2558208a12.1
        for <loongarch@lists.linux.dev>; Tue, 15 Dec 2026 22:19:47 -0800 (PST)
X-Gm-Message-State: AB4q+uGhErb8TRg7l7peqkKBxolPhp9BT4ljPRVeR8Z6OX84OIN7oZvf
	b0ayghLgCnO07qdZOQKy3MBw6Xa4W8q5CtALdztZq3SkWIMycOP/cxbIIVBVwYV95WpA++uEOHb
	wt3v1kKexlXvUVOV+/x1jqOMs6B/SBQM=
X-Received: by 2002:a05:6402:69a:b0:6bb:f60d:6a50 with SMTP id
 4fb4d7f45d1cf-6c96067b948mr483218a12.13.1797401986645; Tue, 15 Dec 2026
 22:19:46 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <91ea80ca73e64519bf037c036390d4e1.1@linux-foundation.org>
In-Reply-To: <91ea80ca73e64519bf037c036390d4e1.1@linux-foundation.org>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Wed, 16 Dec 2026 14:19:30 +0800
X-Gmail-Original-Message-ID: <CAAhV-H69auzex==858PZVVB8Ca6xC9WXyHbovs4ownmytmHSLg@mail.gmail.com>
X-Gm-Features: Aa3M54qpFdocgZaFtqcRLwV8bCYfsxeY-EIw9_gObMgQlD_kpU5torjhQQ2CeoA
Message-ID: <CAAhV-H69auzex==858PZVVB8Ca6xC9WXyHbovs4ownmytmHSLg@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: avoid ELF32 relocation overflow in debug builds
To: Andrew Morton <akpm@linux-foundation.org>
Cc: loongarch@lists.linux.dev, lkp@intel.com, WANG Xuerui <kernel@xen0n.name>, 
	Chenghua Xu <xuchenghua@loongson.cn>, Zhensong Liu <liuzhensong@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Andrew,

On Wed, Dec 16, 2026 at 9:56=E2=80=AFAM Andrew Morton <akpm@linux-foundatio=
n.org> wrote:
>
> The LoongArch assembler retains a local symbol for each referenced string
> in .debug_str.  With full debug information, vmlinux.o can end up with
> more symbols than the 24-bit symbol index in an ELF32 relocation can
> address.
>
> GNU ld can silently truncate the index during the relocatable link.
> Relocations then refer to unrelated symbols, causing modpost to report
> bogus section mismatches and undefined symbols.
>
> Disable debug string merging for 32-bit debug builds when the compiler
> supports it.  This lets GCC emit strings directly in the debug informatio=
n
> instead of referring to them by label.  The resulting debug information i=
s
> larger, but requires far fewer symbols.
>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261216011337.EDzg1tQT-lkp=
@intel.com/
> Cc: Huacai Chen <chenhuacai@kernel.org>
> Cc: WANG Xuerui <kernel@xen0n.name>
> Cc: Chenghua Xu <xuchenghua@loongson.cn>
> Cc: Zhensong Liu <liuzhensong@loongson.cn>
>
>  arch/loongarch/Makefile |    5 +++++
>  1 file changed, 5 insertions(+)
>
> --- a/arch/loongarch/Makefile~loongarch-avoid-elf32-relocation-overflow-i=
n-debug-builds
> +++ a/arch/loongarch/Makefile
> @@ -76,6 +76,11 @@ else  # CONFIG_32BIT_REDUCED
>  ld-emul                        =3D $(32bit-emul)
>  cflags-y               +=3D -march=3Dla32rv1.0 -mabi=3Dilp32s -mcmodel=
=3Dnormal
>  endif
> +
> +# Keep .debug_str labels from exhausting the 24-bit ELF32 relocation ind=
ex.
> +ifdef CONFIG_DEBUG_INFO
> +KBUILD_CFLAGS                  +=3D $(call cc-option,-fno-merge-debug-st=
rings)
> +endif
Can this modification be applied on both 32 and 64 bits?

Huacai

>  endif
>
>  ifdef CONFIG_64BIT
> _
