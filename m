Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295896;
	b=EInGZfr8ZhawotTW8tjQ67qXJmV+duUSLbvJogWlelCx0uAuuCm4QPy6VSQciF77VZuD
	 Yx5qota80zrwfRNERZHLSWcojTZ15ZT0W6agfptfQCcvA2YEpwBQt0l33xyp86GnQzJyJ
	 xP+Ls0kNsshs+wvcd0ft35POOLvs1x3NShu9nyh/eJjkAeyyaReNycsjmLF14UtXPXMr5
	 T5JvVvMnYa+G6sZSXjQ2z3iEfbPfwyUm4T8B/rduQg9CLL2Z9+lOouxiThf7aexym5NSs
	 CvnprjX6lytaDEPuepObnS6y4ZDP7XBsbedbpeN2bLST0bcV2fglR8kRzo+gnaPW9pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295896;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q82/pRq4NGHLxDTZAweU40boP4sw/UK/oZ3iuVuUMlI=;
	b=aDWNd5MVyfavTKlhVFDvjVVmWia6bVQC5bntcaRyBAu0OnFbZ2/j2IRe+KBVdgCI4Tfx
	 XK/ZdwB6wCpGeFwrrp5Gnyoc57Ai3tFphBEC5kG6rCkgCAPOgmdXmAUGykhZry9lMiymT
	 XO2HpL/SgNGOFhF8g+uA/YbxI7GduM+qMTt66F14b93lK+0pTq5ug2tT3NWZdskCCxMY5
	 b3moiiqgM034a8J3eQfDq7atjqG9T1HPI4GUi43/5HNchmqxnZjNRKoDWLtdOgDKQIThs
	 I8mqDMgRBahz6eSGCGfQEU3xFr2zhxQIMI2U1skIW/0bRcqGuibcqLu/HoKpQ+2Jucg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JF/iakXs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F8C606A334
	for <loongarch@lists.linux.dev>; Tue, 15 Dec 2026 00:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF/iakXs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769D11F01825
	for <loongarch@lists.linux.dev>; Tue, 15 Dec 2026 00:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295896;
	bh=Q82/pRq4NGHLxDTZAweU40boP4sw/UK/oZ3iuVuUMlI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JF/iakXsNqK5ON0UIl8lUXq7AoAkKE9g7CDs8DudGWZzKctTIUqKsgcrBx2ZU2lt+
	 RFRRuOWP0MdfZ++QaGrv+jO/X6Te4ijBZ9xOFCeq79D4kJdbtR6so7NdNmdR2ZSU/l
	 Sy6VpAMKbur3AdGete219XTkQHdUEjMbnTwurhgZ7THobUPT4IOrLujwBEM7j6+hcL
	 /RDe6rSpaV9QyJU3hMs4C0ew9MrTre3m49G/tjDG+ESC36ggcPVD+HQzmevcThDmMq
	 B/Wt0RjQNbm0slJT0nFjOBleTu2M8zW1wNj1BWBIJ/Duupriz8+D0G+w4rUMXEI3Hc
	 DNSgQoNF9LZIg==
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93f20c3aaa5so18557785a.2
        for <loongarch@lists.linux.dev>; Mon, 14 Dec 2026 16:51:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEzMOs1WqoHKrfC+82vy4um6oTw3eJx7xunV1afLPSaa9DAOZuQ6vWAqHz1bT6WAq60GqocwII2ABg=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Gf71jJoTGgrf0PPZtV8lm2NtU0uFNGe7fQWojEpdlEZu8MErI
	uwEnQgr7fsIxbAI8ufrBtJbwQ+d35O1OkiP6dG0xFFznuJcaVWc83CwRjbRNTAkDRKMVIasyX76
	JeQ8CAzNGG2+ISTkPFsytR9qk3L6yBSE=
X-Received: by 2002:a05:620a:f04:b0:94a:73ca:671f with SMTP id
 af79cd13be357-94cae950cb8mr106202485a.38.1797295895525; Mon, 14 Dec 2026
 16:51:35 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
 <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com> <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <20261214152708.56270e66@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:51:24 -0800
X-Gmail-Original-Message-ID: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
X-Gm-Features: Aa3M54rXRvxKqTK49oF27tMHIieTKEgGc6g5_1XsZSw7plf6g0nL-IpKR9xcWAQ
Message-ID: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steven,

On Mon, Dec 14, 2026 at 12:27=E2=80=AFPM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 14 Dec 2026 10:48:15 -0800
> Song Liu <song@kernel.org> wrote:
>
> > On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrot=
e:
> > >
> > > Hi Masami,
> > >
> > > Could you please review this version?
> > >
> > > Hi Steven,
> > >
> > > How should we proceed from here? We are already at 7.4-rc6. Shall
> > > we add this to linux-next soon?
> >
> > Hi Steven and Masami,
> >
> > Could you please share your thoughts on the plan for this work? If we
> > decide to delay the set, maybe we should land some of these
> > s/inline/__always_inline/ changes soon?
>
> I would rather have each of the subsystem maintainers pull in their own
> changes. I could take the ftrace ones now too.
>
> If they do not and they have no objection, I could get this ready for aft=
er
> the merge window and make a release shortly after -rc1 or -rc2 comes out.
> Then we can give the maintainers the rest of the release cycle to complai=
n
> about it.

Some patches (17, 19, etc.) in this set apply s/inline/__always_inline/ for=
 the
tracing subsystem. Shall we apply them to 7.5?

Thanks,
Song
