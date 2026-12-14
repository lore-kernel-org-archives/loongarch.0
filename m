Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280064;
	b=WAq0P7xmprmLBIYe50Dssyt62BA/5ayuQf1FI5Q6C4g5D/tuGmG+0Kq1YPK7WcQ+foLw
	 NZJZG+Ehved11iLHeCEJlQuojELp0LoJf2oMHOhhoCisyULtQ8dSKxqkYcovW3oZKtBo/
	 Ebv/BWPodAp0qYhR6BNQAnkndxmHmJ+T2Z+nCW0xLohZ2s75U4ixjmwero7pzUTt8opD/
	 jZvnkKmrtOd4VHaMkQL61/hbBnLQrW9Z3zl4YQma7k0FsBatEviBcPzxbSxzL8eRlLdmv
	 WOLnfyXoABPkJBZP2F7tFPcEDyTvTvaP0YvaoByTtqWozaKoYxFMXCajKVWbQN4UVrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280064;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=T/u6jg1z3iEKDHl0CsJ5KOldd8y+M6O8xZVD6qsLyzQ=;
	b=3B23Ox1yRe6foRdtP2yxXTm2avm9CPzgPmEmTJmXbrGf9SUWk3O4ADsrBlsJmEpIChif
	 aVvCWRP/W4Vcii072FKEYbaazL1t6RNfErdesUeagPAQ5YrgOfzN7YaqPjzA7ghQPsi9I
	 W8xDyblTxl4zDh8ETUjaM5aPYccaVnRuOGL4beJT6xzF3oYb3ooiIdL4uaJrG0Amf3USZ
	 +/c2T9NWznQ+c0GLob7zz/lsG3xtHmO3WPSqOT+oXDyGj5ucWuBMrB0fktG/7h9wWBn83
	 ZuD5oH/lbo4M0IedF4oqDX+PzRyTLz6w7G1TegHNqg59/evcGMAPVS3hJYnXgi4ZPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=zb4s9ZwD;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA950606A33A
	for <loongarch@lists.linux.dev>; Mon, 14 Dec 2026 20:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA950606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=zb4s9ZwD
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D85B6A8DCB;
	Mon, 14 Dec 2026 20:27:32 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 3D67F1B;
	Mon, 14 Dec 2026 20:27:10 +0000 (UTC)
Date: Mon, 14 Dec 2026 15:27:08 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, live-patching@vger.kernel.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, x86@kernel.org, Juergen Gross <jgross@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 bpf@vger.kernel.org, "Paul E. McKenney" <paulmck@kernel.org>, Frederic
 Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, Tejun Heo
 <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon
 <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, linux-arm-kernel@lists.infradead.org, Madhavan
 Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>,
 Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>,
 linuxppc-dev@lists.ozlabs.org, Huacai Chen <chenhuacai@kernel.org>, WANG
 Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, Russell King
 <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>,
 Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, Arnd Bergmann
 <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org,
 Michal Simek <monstr@monstr.eu>, "James E.J. Bottomley"
 <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>,
 linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, Chris Zankel
 <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, David Hildenbrand
 <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, Anup
 Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
Message-ID: <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
References: <20261208212023.2149318-1-song@kernel.org>
	<CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
	<CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ghauert6e41nppt185k1fbdkw5cri8h5
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 3D67F1B
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19r8n2jPt165Omq+sxdDy939uDdbY8PB/Q=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=T/u6jg1z3iEKDHl0CsJ5KOldd8y+M6O8xZVD6qsLyzQ=; b=zb4s9ZwDoK1mfG05JX/BjK9KsAM2Gz5DTl+DCvCfioXLS5CC70l8gdSkCzWu4Ji0b5jGv6c5KT1RcaWP+olEebyKIj//IZ5iuaXiUv2NebC85D+fl8/HqAKU37kCjplD5yrv47ZvULz5jVR97YLkC5DxUoanAZqlrKUlq179aWU=
X-HE-Tag: 1797280030-478856
X-HE-Meta: U2FsdGVkX1/x95XFJNRrt6GluZTjKEs+1NIfpmeYlx4VRJ+Oy728YxsWOcFMSOYkAsJ1A1dvClNwRpWtGEdDIF7iEnX53sm5xMqn11u9faDuOd28VeTOE0EsYwAA54ucWApOG0qY8OI2qhlGEtOIA4Ieoa4pkg0lzr5r9QohM0xqQHcQiEuccChfU6hivzvPt7qRLRmf6RmOtvwm4yXZtbUGC8y4ulSOiUVseK887ACRLj0WZA5TkkRMZBQgLYHMsltTu9N8HJWveARhhG/Lb2qr46+9oxqPacGXsSfCT9fekqLhA/0aG/IbG47Fi/Vit+ZVQb4aOeqlnpJTk5RxCVMIMd+NINKC

On Mon, 14 Dec 2026 10:48:15 -0800
Song Liu <song@kernel.org> wrote:

> On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrote:
> >
> > Hi Masami,
> >
> > Could you please review this version?
> >
> > Hi Steven,
> >
> > How should we proceed from here? We are already at 7.4-rc6. Shall
> > we add this to linux-next soon? =20
>=20
> Hi Steven and Masami,
>=20
> Could you please share your thoughts on the plan for this work? If we
> decide to delay the set, maybe we should land some of these
> s/inline/__always_inline/ changes soon?

I would rather have each of the subsystem maintainers pull in their own
changes. I could take the ftrace ones now too.

If they do not and they have no objection, I could get this ready for after
the merge window and make a release shortly after -rc1 or -rc2 comes out.
Then we can give the maintainers the rest of the release cycle to complain
about it.

-- Steve

