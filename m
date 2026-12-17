Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500090;
	b=TRCwTG2iSJ2jKmyGXWxX5PVuZQ03DWP3H3VGfOnyYAguOsSGjYxoW2bTtVX95iRegDBP
	 yF4NApIlpylmZVMIuN4wYH/DgO0UVp4smwgKXy16zCfHlFHH1UMW6w0Ldj5p7KnNts4IJ
	 H3ZkcXp+F5Fhm+zBUBVts0BKGWQl2yWZvzwJoxWAeKaEAHKXxp2Mdabnimwp7hMIY0S6G
	 eQKOunbqjr7gv1zkpzga6TyrL32nOmc6hOJ05NaG63ON0qJy6ZU3SMGCZmuA1vQtbdRsk
	 jXoiP3fbTBk+vWd6HxUTyiUagCp9E5RZK9Ap1Ux67uAwyKRhGSuddSNV4vafgzT7EKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500090;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+qOXUW58IL/L+d0lu6ZmA7XKHNF5AiGkDiJ2COL9EeU=;
	b=KfTn9JB946iErGKBucdkKjdlDFA2vDuQtQ1EFNCWrgeWEnH7LUMlzgfGewe8bv1LTcy4
	 FPcYR5SFNokDhRrpIIKz6KGph8o+eixsnpihBTMdRQuFGPrqlckGUk8XZpKmidyEZVyri
	 MG2hmKbJ0eO30GqZz5X1Yql3gh3je+7LMIo8VvmV01ZMCpRCucWpoUg0m/Jov/+YwkFb7
	 3mJ28lyTWKoLRgiTkILB7kYwgxu8Nhdq6S7OwjzCr/3tJQZj10bmsFGLCUUQ/96Twn/Cs
	 lvEbK+/Zi5nrpf+/2EMVf4rUZzL9slqiIPYpNrFe8WdkCRpnduTYg/FZpJ7eAYQboMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5h++ekv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C72606A334
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 09:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5h++ekv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 890961F01567
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 09:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500089;
	bh=+qOXUW58IL/L+d0lu6ZmA7XKHNF5AiGkDiJ2COL9EeU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=d5h++ekvkmEADsoFlOgM1wMSFwynMr+/9uWdsHWe2nCUrSzJH1fthVlvWBEvj4ei+
	 TjPkG0qocRkel4HShBJFxYAMWcSHCbZ7S+xGUzWRU8NM5+/223JU8ujvrCos4ilgBj
	 Gd63aUhi/A8ICxEuEoZiD4gZ+i56zkaR7AtiAeVWQU1nnKJZEGc1BnpZo041HfVDz0
	 WiZTtJ5tsGzHhcpUx5qF8lymtGZMk+M787QjTEfeU9d+xWWCd9TYOmXC0GlG1zBZXS
	 YbJTQ4WsO2oQjwV959IeDHD2w8yzukMlNEFCAowdVDQv9ETlJs4GMNbCImUgU68Zdm
	 tQ3xoPYyMHaFA==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso577130a12.1
        for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 01:34:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEuY15saXQcYejSlj+PPY2c8jP0LivkZrRPe8oZoEKrcviB3mJfA0+Sxem85DTWOTIADilsgRRy/+8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH/REx5r7TkqaIwlv84CM+cd5Qftu9WrlPKiOsc9lMOsv1QthBp
	WscuxIDF+I6RDaq1To+9C65qRPxH2WbKn5q1UPHRpuvnhaWQL5ZmoUu62tjQOU+vpZdb0IFtMeN
	sqiLioCeQuHxTwUi8/rplO/U5Em0a2xU=
X-Received: by 2002:a05:6402:5d3:b0:6b9:c43e:19df with SMTP id
 4fb4d7f45d1cf-6cb350a74e8mr760990a12.41.1797500088171; Thu, 17 Dec 2026
 01:34:48 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201095106.468000-1-dongtai.guo@linux.dev> <13fabaf7-4c4e-6209-e78d-6486c465e889@loongson.cn>
In-Reply-To: <13fabaf7-4c4e-6209-e78d-6486c465e889@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:34:35 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7cPQks8xgoVgk0NsAZJvw_fP8rrcqodMcT22u33gYEAw@mail.gmail.com>
X-Gm-Features: Aa3M54riI7pKrDbS5gcCRGkvl8kfkM5zfDjh5l9cIoE3JJNobWVB8ZRSefRfBRs
Message-ID: <CAAhV-H7cPQks8xgoVgk0NsAZJvw_fP8rrcqodMcT22u33gYEAw@mail.gmail.com>
Subject: Re: [PATCH v4 0/6] LoongArch: BPF: Add private stack, exceptions,
 large stack and arena support
To: Tiezhu Yang <yangtiezhu@loongson.cn>
Cc: George Guo <dongtai.guo@linux.dev>, hengqi.chen@gmail.com, guodongtai@kylinos.cn, 
	bpf@vger.kernel.org, loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:06=E2=80=AFAM Tiezhu Yang <yangtiezhu@loongson.cn=
> wrote:
>
> On 12/1/26 5:51 PM, George Guo wrote:
> > From: George Guo <guodongtai@kylinos.cn>
> >
> > This series adds the following features to the LoongArch BPF JIT:
> >
> >    - private stack
> >    - 2 KiB of stack for programs, the same as on x86-64 and arm64
> >    - exceptions (bpf_throw)
> >    - sign-extending loads from arena (BPF_PROBE_MEM32SX)
> >    - atomics on arena pointers (BPF_PROBE_ATOMIC)
> >
> > The series is based on 7.4-rc5 with the following patches applied:
> >
> >    1. My 1 fix patch:
> >       LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores
> >       https://lore.kernel.org/loongarch/20261118071444.10258-1-dongtai.=
guo@linux.dev/
> >
> >    2. Tiezhu's 1 optimization patch:
> >       LoongArch: BPF: Optimize doubleword loads with ld.d and ldptr.d
> >       https://lore.kernel.org/loongarch/20261118081201.10498-1-yangtiez=
hu@loongson.cn/
> >
> >    3. Tiezhu's 4 feature patches:
> >       LoongArch: BPF: Support instructions array, indirect jumps and ca=
lls
> >       https://lore.kernel.org/loongarch/20261123043907.20225-1-yangtiez=
hu@loongson.cn/
> >
> > "LoongArch: BPF: Allow programs 2 KiB of stack" needs the stptr fix:
> > stack stores beyond the signed 12-bit offset range use stptr.{w/d}.
>
> I tested this series on Loongson-3A6000, all related
> BPF selftests passed:
>
> $ sudo ./test_progs -t struct_ops_private_stack | tail -1
> Summary: 1/4 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t verifier_large_stack | tail -1
> Summary: 1/18 PASSED, 1 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t tailcalls | tail -1
> Summary: 1/43 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t exceptions | tail -1
> Summary: 1/119 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t verifier_ldsx | tail -1
> Summary: 1/24 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t arena_atomics | tail -1
> Summary: 1/11 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t libarena | tail -1
> Summary: 2/45 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t jit_insns | tail -1
> Summary: 2/52 PASSED, 0 SKIPPED, 0/0 FAILED
>
> Tested-by: Tiezhu Yang <yangtiezhu@loongson.cn>
> Acked-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Applied, thanks.

Huacai

>
> Thanks,
> Tiezhu
>
>
