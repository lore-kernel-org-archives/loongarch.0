Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031505;
	b=Xss2UiaWMYuRcGuh4zF1c4DeZ25IkfM8BK1xLa9K6TsVOy6ACNBGfBBTsysHRRH+jBWJ
	 A+LGI843298or8XLSdkobbccfcI8anFpkGihdrZ7xKtfmdEGZCJDXaCWiINeRx7uTkQr0
	 RFgQuW/SQ+c3FLPdhlcmIloA11MlEXw9xC/hDcdlZtA0lVxwxEv+5l1IWpRQ8oAqWJUQ+
	 /uJ36ZBwpSzpAanLeNpjQrAC6HE/jFCO2/CWHCedmE5+UJRcOVH5rLXGQI7Hw6sWjkvlJ
	 kPd2RQRcXrbnflnqoumgWZCrKQUa3K6bV66W8jdGgHEkb62LwKqMtWCA8gcy9Zpw7Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031505;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E3WYNGZppL7VPrypPNNXUZ5lf612t/PIzomCRU6UCLw=;
	b=PV7u2cGrxES7f8JNAsuisb1D7w7TA7HTQCoAsXhR8JUx+0a1rS+QXc63aXBSV8sVv9ju
	 Z/2Au+4p+35VqY7tmR3cCNLEfgkEg7PJx32WvGWcY5n+eYFbXoof3oCnmmdDD0868Ut0b
	 p7Icmqr27kxE3Av/KBEr2swG2p3xzc/nh/G671mZ9PraSH385ON+VdvZNrJXj8xdFSeLn
	 Vc3wm663gjNVi+MdgxvSmXo4DnaTbU34P1MdFAps+P1+6Oc8yxr430HTWsfW9gftXdhq9
	 5st66+yk/4JDrg0OxcUbPTL515JvG9hIMa8e8LqppipLnAgg5CB+TTBFTh7PROHrUWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZgbV16j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27ECC606A333
	for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 13:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZgbV16j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F13491F000E4
	for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 13:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031505;
	bh=E3WYNGZppL7VPrypPNNXUZ5lf612t/PIzomCRU6UCLw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BZgbV16j8dQuSiOYw6OEdCeJz87IJ7DdG01vVqRv0A2XeSaZagfj+cQuoWf7q6ICc
	 9UXP8Tbodedj7607aTMQE41/soHvHyQkrFZRnwMuT6goekOCxA3XP6PMyhDMvwddn9
	 fEdFZ6ffjrnT1dMGn4KnfsVDuPKnO2jrenju1q4uAQsuABT72EE27/+SMvV84N6suO
	 yEZ0dIwVDuWlELw2NpU2rgITyqWHWLQ6pNitKGmCjodQ/bjYo+fSw6Buf6+jvVVquy
	 0ZxyGCvP3GUbCPaULbtfkCn+vyurRAQiod73hKM9dSXQY1OV3fb+h7ikxY6f9TtfMz
	 1EhvhrZAh+JIg==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59da68672dso287252466b.3
        for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 05:11:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGQYTFcqG/iIAzu3e6CQh4Z8aroZn4oaO3SLhU1Km0xWQPmLlXPIO4pSjm7RTfboMhSDQA7IZiWOjM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEqKHOPtWLoFndQhzHWLlVKsD64YJZZq/pUcvhv22ERnI85KXK9
	ewHDu+yjjqfekEOQA+0Yi/mKYd9bstcCYA75rAqDegnaSawxrW08b6Smsie32AHTUXGDNHykRHB
	knaOlAmgCBbMY3PlDeOnhi8ByOrQj0q4=
X-Received: by 2002:a17:907:9281:b0:c52:504c:bd7 with SMTP id
 a640c23a62f3a-c59ea80f01dmr371906166b.26.1798031503556; Wed, 23 Dec 2026
 05:11:43 -0800 (PST)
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
 <054ad46a-46bd-4e04-8479-4bc3b19637fb@efficios.com>
In-Reply-To: <054ad46a-46bd-4e04-8479-4bc3b19637fb@efficios.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Wed, 23 Dec 2026 21:11:32 +0800
X-Gmail-Original-Message-ID: <CAAhV-H4fKNpx2UXiPXM=rLrgVkcx0zNWLPqArWoKQcRFa06hZg@mail.gmail.com>
X-Gm-Features: Aa3M54oFAsDac_l7JNGO6tCU8kIe57kf5tEmtqfoU6SZCAPcEKYR_YIMug-eUi0
Message-ID: <CAAhV-H4fKNpx2UXiPXM=rLrgVkcx0zNWLPqArWoKQcRFa06hZg@mail.gmail.com>
Subject: Re: [PATCH v2 08/16] LoongArch: membarrier: Add full memory barrier
 in switch_mm()
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	WANG Xuerui <kernel@xen0n.name>, "Paul E. McKenney" <paulmck@kernel.org>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:35=E2=80=AFPM Mathieu Desnoyers
<mathieu.desnoyers@efficios.com> wrote:
>
> Hi Huacai,
>
> On 2026-12-04, Huacai Chen wrote:
> > I should say sorry because my previous reply has some mistakes.
> > Writing to PGDL/PGDH/ASID doesn't imply a "dbar 0", instead, it
> > implies a "ibar 0".
> > But "ibar 0" is also enough for the current purpose. It doesn't block
> > previous read, but blocks previous write, and for hazard protection it
> > flush (not just stall) the pipeline, so blocks succeeding read and
> > write.
> > So the effect is similar to "dbar 0b11000", and it will still be true
> > in future (yes, I think our manuals should be updated).
>
> Thank you for the correction.
>
> I agree that "dbar 0b11000" is enough here. membarrier needs the
> store to rq->curr to be ordered before the user-space accesses which
> follow. That store is a write, so the reads which stay unordered do
> not matter. I checked it with the Linux kernel memory model. I added
> a fence which orders previous writes before all later accesses, and
> nothing else. The membarrier scenario of patch 8 cannot fail with it.
> It fails with "dbar 0b10010", the barrier of smp_store_release().
> I can send these litmus tests if you want them.
>
> The model assumes one more property. Before a later access runs, the
> previous stores must be visible to the other CPUs. Ordering them on
> the local CPU only is not enough. Is that what "blocks previous write"
> means?
Sorry for the long delay.

From deeper discussion with chip designers, I was told that a real
"ibar 0" makes previous stores visible to other CPUs, but the "ibar
effect" of CSR write is a little weaker (order locally but not visible
to other CPUs). But I still think it is enough, because we have a
finish_task() after switch_mm_irqs_off().

>
> Two more questions:
>
> 1. Can this guarantee be written down, in the manual or in a document
>    from Loongson which the kernel can cite? Without it, a later
>    change to switch_mm_irqs_off() can drop these CSR writes, and
>    nobody will know that membarrier needs them.
Manual modifications need a long time, but it can be written down in
the kernel code.

>
> 2. Does it also hold in a KVM guest, when the guest writes PGDL and
>    ASID?
KVM guest writes its own PGDL/ASID, the behavior is the same in the guest.

>
> If the answers are yes, the planned next version drops this patch. It
> adds a comment in atomic_update_pgd_asid() instead. The comment says
> that membarrier relies on these CSR writes as a barrier, and cites
> the document. Patch 10 ("Documentation/membarrier: Update the
> per-architecture barrier list") then names these CSR writes as the
> LoongArch barrier. Would you ack such a comment?
Yes, I can.

Huacai

>
> Until the guarantee is written down, I would rather keep the smp_mb().
> It runs only when the next mm is registered for an expedited
> membarrier command, so other processes do not pay for it.
>
> Thanks,
>
> Mathieu
>
> --
> Mathieu Desnoyers
> EfficiOS Inc.
> https://www.efficios.com
