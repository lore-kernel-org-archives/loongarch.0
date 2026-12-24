Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125810;
	b=Ni7jfq+ZA8PQJkuHnwQqIqanUHjFIsDrho2qcKU9Qu0wTASeYIgRAqdpeWtuHy+IHYuG
	 ySweZrF/6/s0+aT8QkfHdBZ7qENLO6lUrgDGGPBo4VMzBmsfn9W0YzilI1YNgDvrJzR0i
	 KhVB7jrB6/xEP8VBtDTvEBeIJ31IUNvLMrNi9elKq3UPrc6lfx1C/GPJOPWu5H2NcJ6h3
	 UeXxfpKbM2wxxvT87m+ZZQHbzHpv68BZVIecvOb8CZHPU1Wgp0gj54hvgaHep9gZh38Fg
	 Kqs7/bRz9H/3WyIij/1vvmyNhuj/BFmq4k/t/Fn5RH4lZvCxmF8I0PTwjQP4Ac7zrfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125810;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3AFqu0TSiwL3IwVAb2tvL6P6HCa38ytD74nU1nAfLuM=;
	b=qtUjxmidcb+x/H0QtLXIGUmgUXhR1ptUN00izi/O/HSiNjrnktzgumAYMLKJotbDh9G3
	 VJSqEPBeW3cr1bKSnMIiPrmI4PWhfWUDraza8nfZo0BDg+kkZRfDel1zSZl14uqjWyLyj
	 VlYsBwWqYEg5ZDYcsMVaJHaqBDRhRSnkOsHVSgZS3M8iLU5XeGsO1W94JBE9GozJRITqx
	 9qi7HJxhulVmgX/SFnG+OjkL8ppfqv0bWyv21uSRlcB7iJb1UL0VhQI3VPKV7tPzuxJy+
	 xvxFRM30C+hx/U5ia2r92UoHkz3mVL+FImv9sA7XUBoCXTEDdsyWsjoh+MEY9kvXNWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9yNOgtk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B4F606A31A
	for <loongarch@lists.linux.dev>; Thu, 24 Dec 2026 15:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9yNOgtk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E88EA1F000DB
	for <loongarch@lists.linux.dev>; Thu, 24 Dec 2026 15:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798125809;
	bh=3AFqu0TSiwL3IwVAb2tvL6P6HCa38ytD74nU1nAfLuM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Q9yNOgtkFr1tHduIsOA91/zO08QmXfKPC/cs8aOdiOQ0tdFfgc9ni7Dqrm5HnoymS
	 3uLningHHmKX0VnRhmQvqZZtz3O/xtCZAin6kaV7nUpTt5rXfbKrt8B94PN5H4HdBZ
	 6HHEfbm2oRGIppWJy+akUOYfWNP3EACJkzY+1hCrOy59DKVUHrjyTnzDoQWvm5T6DD
	 ELG67Qyyr0nhzDzfmrM9W0ror09EPWRPrEt1fPCfnX21mvKKqAx+Vp4wSvDRfwCFS+
	 umfyfrDWaNo4lagEM2PJCITamRPepu0+eCiy91WJtk44eQd+0EYPiGfjT0PYqBDD3m
	 YEO4W3qbHUDZQ==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c59fa9b695aso316311866b.0
        for <loongarch@lists.linux.dev>; Thu, 24 Dec 2026 07:23:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEjWCAfHBAIkfJ48713+tY1lXsEf1dgXRxA+nxxuwqbgWo88w90dqGqt7xnQ/h59lhVX/WN0XbfJ1o=@lists.linux.dev
X-Gm-Message-State: AB4q+uGi0wbcz0NwXLoU0ZxDY1eenx6vsZaD27JuuBFq+KCfyTaMKnpJ
	0lrRPFUU5gQaPUOHpxh74N/ITy5M3LA3N9iUhQyBrZOlEE5aaBZibDrqakqfrpFI4/iUd7xk6h6
	l6/mdKU2i4v6PRmwyHkdN+LfeRNKSNxI=
X-Received: by 2002:a17:906:c10b:b0:c34:e9fe:82ed with SMTP id
 a640c23a62f3a-c59ea80ccafmr589738466b.28.1798125808621; Thu, 24 Dec 2026
 07:23:28 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com>
 <20261127185822.158216-9-mathieu.desnoyers@efficios.com> <CAAhV-H7b5trXwZX6tUMz3DbMAS+vz9xKr0M5Hz0PQc1VsN9vLw@mail.gmail.com>
 <ee333f31-f0c4-40a1-9a85-f58db3263818@efficios.com> <CAAhV-H4ybY_k2Erf1AQgOLXn0-MGSW5kosF+K3K2S7vuixtB0Q@mail.gmail.com>
 <054ad46a-46bd-4e04-8479-4bc3b19637fb@efficios.com> <CAAhV-H4fKNpx2UXiPXM=rLrgVkcx0zNWLPqArWoKQcRFa06hZg@mail.gmail.com>
 <f8422cad-3d83-4416-b391-292f996da156@efficios.com>
In-Reply-To: <f8422cad-3d83-4416-b391-292f996da156@efficios.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 24 Dec 2026 23:23:17 +0800
X-Gmail-Original-Message-ID: <CAAhV-H4+R8gp2StKjwo5oyP5unpDBPJT04A4w3V6w+izOQOW_g@mail.gmail.com>
X-Gm-Features: Aa3M54qwKbLMG1TYXQq7hs_UzFy1ATrRWFj2UIS0_ghWjzyAc1TLCw0kX8PdvQQ
Message-ID: <CAAhV-H4+R8gp2StKjwo5oyP5unpDBPJT04A4w3V6w+izOQOW_g@mail.gmail.com>
Subject: Re: [PATCH v2 08/16] LoongArch: membarrier: Add full memory barrier
 in switch_mm()
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	WANG Xuerui <kernel@xen0n.name>, "Paul E. McKenney" <paulmck@kernel.org>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 12:52=E2=80=AFAM Mathieu Desnoyers
<mathieu.desnoyers@efficios.com> wrote:
>
> Hi Huacai,
>
> On 2026-12-23, Huacai Chen wrote:
> > From deeper discussion with chip designers, I was told that a real
> > "ibar 0" makes previous stores visible to other CPUs, but the "ibar
> > effect" of CSR write is a little weaker (order locally but not visible
> > to other CPUs). But I still think it is enough, because we have a
> > finish_task() after switch_mm_irqs_off().
>
> Thank you for asking the chip designers. This is the answer I needed.
>
> I think finish_task() is not enough on Loongson-3A6000 or newer.
> membarrier needs the store to rq->curr to be visible to the other CPUs
> before a later user-space load executes. finish_task() is an
> smp_store_release(), which is "dbar 0b10010" and then a store. This
> barrier does not order earlier stores with later loads.
>
> Here is an example. x and y are user-space variables, initially 0.
> Threads S and T belong to the same process. S calls an expedited
> membarrier command on CPU 0. CPU 1 runs a thread of another process,
> then switches to T:
>
>   CPU 0 (thread S)               CPU 1
>   ----------------               -----
>                                  rq->curr =3D T
>                                    (not yet visible to CPU 0)
>                                  CSR writes
>                                  finish_task()
>                                    dbar 0b10010
>                                    prev->on_cpu =3D 0
>                                  return to user-space, T runs:
>                                    y =3D 1  (not yet visible to CPU 0)
>                                    load x -> 0
>   x =3D 1
>   membarrier()
>     smp_mb()
>     load rq->curr -> previous thread
>       other process: no IPI to CPU 1
>     smp_mb()
>   load y -> 0
>                                  the stores become visible to CPU 0
>
> Both loads return 0. membarrier() must prevent this result.
>
> The Linux kernel memory model also allows this result. Patch 13 has
> the test: sched-in-release.litmus. I also added the release store of
> the runqueue unlock which follows finish_task(). The result is the
> same. These tests leave out the CSR writes, because the model has no
> barrier which orders only locally.
>
> > Manual modifications need a long time, but it can be written down in
> > the kernel code.
>
> Thank you, but this is no longer needed. With the smp_mb(), membarrier
> does not rely on the CSR writes. So I will not add the comment in
> atomic_update_pgd_asid().
>
> > KVM guest writes its own PGDL/ASID, the behavior is the same in the gue=
st.
>
> Thank you, this answers my question about KVM guests.
>
> Planned for the next version:
>
> - Keep the smp_mb() in this patch.
> - Say in the commit message that the CSR writes order locally only, and
>   cite your mail.
>
> Did I miss something which makes the store to rq->curr visible before
> the return to user-space? If not, would you ack this patch with the
> smp_mb()?
Hmm, I think you miss something (or I haven't made it clear).

I said that writing to PGDL/ASID has a weaker ibar, but I didn't say
it doesn't have any barrieres. As I now understand, it implies "dbar
0b11100", while finish_task() implies "dbar 0b10010". So I think the
"Writing PGDL/ASID + finish_task()" combination means "dbar 0b11100 +
dbar 0b10010 =3D dbar 0b10000". And "dbar 0b10000" means smp_mb().

Frankly, my understanding about PGDL/ASID, memory barriers, and this
problem is step by step. So if I am wrong, or there is still something
I haven't understood enough, we can discuss again ---- I think we are
not in a hurry. :)


Huacai

>
> Thanks,
>
> Mathieu
>
>
> --
> Mathieu Desnoyers
> EfficiOS Inc.
> https://www.efficios.com
>
