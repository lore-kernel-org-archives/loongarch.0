Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561483;
	b=LuV4fV1acvWEcUyTLsnuxK92cxo7tjOSZnz/EXNHvUZf6WNusmefUCw1g+IP7p/vOBXN
	 vOa8FyMhwB1ydDUNqWVFf+qLHt5/6jJAfEUL8VTyHnINSQcZ6CY88X4WAoHidUvJW3woJ
	 4Ey4hNe87qwr4A9Kar/2pt6oCJfM7eB2ZqCOFzJv/eqHSFIFhgX1tqFnJrVVV3Lw+fVEg
	 UGbOrGScn//nQHd4oO13YDE+aBRSPQlBddw5hSh636k0/I0r9Xh4nAhpCIoU3b4BHqi6n
	 Eh3PBkMzweP4yDroso4WIscigaZiCaZaH6lyKTgy8fsCkodDXVukaeLkT7T5ZwSUN6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561483;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KSYul4/pd7QPp9s9sH3yYpTsVEUJ2oxmLGov9zKBaRo=;
	b=Bbqp/N8r46OuQxWE6B4AJN0T+e1LZAkTXTAECq0qTnpqPQ9+LxVbzAvtHA88LWJnSsPh
	 Sdv+8WuFV2PaTh0llPQbPN91CTlZ3Weox6XCSmn5+F6frYslaMQsOsh3FGtCoMkd+mXAH
	 hS85AgM4GnkbQ9bTO82mWYQv2pB08HNsfBaarj3ByPCYXX0l4Nfz2DIvKcaw/OjkMIhYK
	 rGmGfCPSP5B4Uv8qwJDXumSAx6lSrmuhyVuSbIg20vCic57Np/TtFpBIoqtQ6F1xGOz8D
	 b+HbyRelCpv6fU9BSqcwA1dLQTlQnqx4tCvOhDaMvy5Akl+1M7tYgMDOCKIf++FAY8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxFrrSJ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189B6606A334
	for <loongarch@lists.linux.dev>; Fri, 18 Dec 2026 02:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxFrrSJ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B08E71F00ACA
	for <loongarch@lists.linux.dev>; Fri, 18 Dec 2026 02:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561482;
	bh=KSYul4/pd7QPp9s9sH3yYpTsVEUJ2oxmLGov9zKBaRo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZxFrrSJ0RZTHnVyInWaxie9GChNG6agXF1ZQ8HWifHdfSDKvNbxQrCV/xl++fY2ZI
	 mCaBIzAwZuzC0OFEMGHsV3xhZ1J6rBGjymzfjkfJgxyBzfo7G2YNYSA5rGgjcAntPU
	 zG7Md2fPa3LMGpQi0sbTkDPI2pQ9Gf0Al1asGoOddgxRr0durlap4Q2QGF7Fmar3wa
	 r8t4q3HtdpvEFoW5kod+bBH3Tq+MZAse1H5+jvQW8AQRn71WNwK/Zqo9FcbtD5N1HK
	 TMQBBCkQOrHhXULgxKokEv1apgIapH/qGRsCfCl86YQSf01A7EC1odLjC5N5QRhlxN
	 +fHioosmNM7vA==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c521de65d01so251567666b.1
        for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 18:38:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHZZErMwi3dDAetRhF6RGTb/OTCudPeENbHxHTUPGwBfI5KtSfsSiBasigAu5w5w1EABdMMn4An4fQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGk6LWgqzTge6KI7/EuHIJIH9Fyaap1cPvg57qdpeULyUI4CDQS
	DNTbr+vaMFyUWQ5c0t3YVc7GDc8lV4DTzd0/aX9pAvLdE4o4+Db1i9IS2gneDFwcl72wM0fW9yt
	xz3M4ulvMoaufm1xBF/ybEnJRdp9aGBg=
X-Received: by 2002:a17:907:3fa6:b0:c3f:d912:ff8e with SMTP id
 a640c23a62f3a-c56a359d889mr271714666b.16.1797561481387; Thu, 17 Dec 2026
 18:38:01 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201095106.468000-1-dongtai.guo@linux.dev>
 <20261201095106.468000-4-dongtai.guo@linux.dev> <20261217190121.GA603259@ax162>
In-Reply-To: <20261217190121.GA603259@ax162>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 18 Dec 2026 10:37:49 +0800
X-Gmail-Original-Message-ID: <CAAhV-H4rHKRxs935GRRw340GLh4QZRH=AZA5US8DDHVYiAEDbA@mail.gmail.com>
X-Gm-Features: Aa3M54oNUbQmAKtuv4YTlhbcO1hp7KEA5qY2cx2HmLyWuVrCcT-k90p8ZJ-Ca1Y
Message-ID: <CAAhV-H4rHKRxs935GRRw340GLh4QZRH=AZA5US8DDHVYiAEDbA@mail.gmail.com>
Subject: Re: [PATCH v4 3/6] LoongArch: BPF: Add support for exceptions
To: Nathan Chancellor <nathan@kernel.org>
Cc: dongtai.guo@linux.dev, yangtiezhu@loongson.cn, hengqi.chen@gmail.com, 
	guodongtai@kylinos.cn, bpf@vger.kernel.org, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, ast@kernel.org, memxor@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:01=E2=80=AFAM Nathan Chancellor <nathan@kernel.or=
g> wrote:
>
> Hi Huacai,
>
> + bpf folks from 0af9879da4c0 as an FYI
>
> On Tue, Dec 01, 2026 at 01:51:03AM -0800, George Guo wrote:
> > From: George Guo <guodongtai@kylinos.cn>
> >
> > In order to implement JIT support for BPF exceptions, bpf_throw() needs
> > to find the frame of the exception boundary program by walking the
> > stack, and then call the exception callback with the stack pointer and
> > frame pointer of that frame.
> >
> > The stack walking is done by arch_bpf_stack_walk(), which was added by
> > commit e7103e5e3bde ("LoongArch: BPF: Add arch_bpf_stack_walk()
> > implementation") and only works with the ORC unwinder, so make
> > bpf_jit_supports_exceptions() return true only if CONFIG_UNWINDER_ORC
> > is enabled.
> ...
> >  arch/loongarch/net/bpf_jit.c | 82 +++++++++++++++++++++++++++++++++---
> >  1 file changed, 76 insertions(+), 6 deletions(-)
> >
> > diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.=
c
> > index eafa8e8d3e15..04b40558a859 100644
> > --- a/arch/loongarch/net/bpf_jit.c
> > +++ b/arch/loongarch/net/bpf_jit.c
> > @@ -121,27 +121,45 @@ static void prepare_bpf_tail_call_cnt(struct jit_=
ctx *ctx, int *store_offset)
> >   *                            +-------------------------+
> >   *                            |           tcc_ptr       |
> >   *                            +-------------------------+
> > - *                            |           arena         |
> > - *                            |         (optional)      |
> > + *                            |   $s6 (arena/exception) |
> > + *                            |        (optional)       |
> > + *                            +-------------------------+
> > + *                            |           $s7           |
> > + *                            +-------------------------+
> > + *                            |           $s8           |
> > + *                            |   (exception, optional) |
> >   *                            +-------------------------+ <--BPF_REG_F=
P
> >   *                            |  prog->aux->stack_depth |
> >   *                            |        (optional)       |
> >   * current $sp -------------> +-------------------------+
> >   *                                        low
> >   *
> > - * The area from $ra down to the optional arena slot is allocated on i=
ts own
> > + * The area from $ra down to the optional $s8 slot is allocated on its=
 own
> >   * and addressed with small offsets from $sp or $fp. The BPF stack bel=
ow
> >   * it can be up to MAX_BPF_STACK_JIT bytes plus the may_goto slots, wh=
ich
> >   * do not fit the 12-bit immediate of addi.d, ld.d and st.d.
> >   */
> >  static int jit_save_area_size(const struct jit_ctx *ctx)
> >  {
> > +     const struct bpf_prog *prog =3D ctx->prog;
> > +     /*
> > +      * Exception boundary and callback programs must agree on the fra=
me
> > +      * layout: the callback reuses the boundary's frame to restore it=
s
> > +      * callee-saved registers, so the s6, s7 and s8 slots are always
> > +      * reserved for them.
> > +      */
> > +     const bool is_exception_prog =3D prog->aux->exception_boundary ||
> > +                                    prog->aux->exception_cb;
>
> I think this change as commit 051542e6c760 ("LoongArch: BPF: Add support
> for exceptions") in -next should be dropped/reverted, as it conflicts
> with commit 0af9879da4c0 ("bpf: Remove the stack walk of bpf_throw()"),
> which appears to make this patch unnecessary?
Hi, Tiezhu and George,

What's your opinion? If there are no objections I will drop this patch.

Huacai

>
>   arch/loongarch/net/bpf_jit.c: In function 'jit_save_area_size':
>   arch/loongarch/net/bpf_jit.c:153:49: error: 'struct bpf_prog_aux' has n=
o member named 'exception_boundary'
>     153 |         const bool is_exception_prog =3D prog->aux->exception_b=
oundary || prog->aux->exception_cb;
>         |                                                 ^~
>   arch/loongarch/net/bpf_jit.c:153:82: error: 'struct bpf_prog_aux' has n=
o member named 'exception_cb'
>     153 |         const bool is_exception_prog =3D prog->aux->exception_b=
oundary || prog->aux->exception_cb;
>         |                                                                =
                  ^~
>   arch/loongarch/net/bpf_jit.c: In function 'build_prologue':
>   arch/loongarch/net/bpf_jit.c:170:49: error: 'struct bpf_prog_aux' has n=
o member named 'exception_boundary'
>     170 |         const bool is_exception_prog =3D prog->aux->exception_b=
oundary || prog->aux->exception_cb;
>         |                                                 ^~
>   arch/loongarch/net/bpf_jit.c:170:82: error: 'struct bpf_prog_aux' has n=
o member named 'exception_cb'
>     170 |         const bool is_exception_prog =3D prog->aux->exception_b=
oundary || prog->aux->exception_cb;
>         |                                                                =
                  ^~
>   arch/loongarch/net/bpf_jit.c:193:22: error: 'struct bpf_prog_aux' has n=
o member named 'exception_cb'
>     193 |         if (prog->aux->exception_cb) {
>         |                      ^~
>   arch/loongarch/net/bpf_jit.c: In function '__build_epilogue':
>   arch/loongarch/net/bpf_jit.c:292:49: error: 'struct bpf_prog_aux' has n=
o member named 'exception_boundary'
>     292 |         const bool is_exception_prog =3D prog->aux->exception_b=
oundary || prog->aux->exception_cb;
>         |                                                 ^~
>   arch/loongarch/net/bpf_jit.c:292:82: error: 'struct bpf_prog_aux' has n=
o member named 'exception_cb'
>     292 |         const bool is_exception_prog =3D prog->aux->exception_b=
oundary || prog->aux->exception_cb;
>         |                                                                =
                  ^~
>   arch/loongarch/net/bpf_jit.c: At top level:
>   arch/loongarch/net/bpf_jit.c:2821:6: warning: no previous prototype for=
 'bpf_jit_supports_exceptions' [-Wmissing-prototypes]
>    2821 | bool bpf_jit_supports_exceptions(void)
>         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~
>   make[6]: *** [scripts/Makefile.build:303: arch/loongarch/net/bpf_jit.o]=
 Error 1
>
> --
> Cheers,
> Nathan
