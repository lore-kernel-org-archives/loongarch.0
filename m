Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241217;
	b=BAHgFaFoUUeSbnZGN0wkXMlGfD3pZ54YGU2iuLiyjJ9nbkTYtxUmOO92GeyB2HmKpqDW
	 WlemWCwj6mZwf6oTVnCUMK1uhm1lIIasp/moZ5GmiuVibYH8FmMGYpazRa6xxYN3GKosN
	 sDglYEGJBPklX/Ns/hJpBzaffrgsDQXazB+XxmHakq8QxDLio2G2EOvj0PuYpTaKIj863
	 zPnQm60oO8oCxMt/A5TXXPycJ1rC/xy53MtfDYq9yTmaDA7uiLbWLuRAO6eAJdSRr7CvI
	 MmL/rhzG6V+sc7l1Z35PvO9dMQXfUVlckXwi3fUfC+25g8zeP4S9JWNNIHpGbLqkXmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
	b=ARfCgE1nNRyvWs7mglacponqWjfJw1du1ltDpetjpqUJ9uq2EmNv5ZPv7FJtXYq5pYOl
	 oTw8SXFJEq3YncDi/6mKOU1YNWLIq5mD1giLlCrEJ6q4DJmqU2JHE4tlXgnxeyetL4jw2
	 KU0cq/dtD7qa3d2HtUx5byhjPEL4+PkMDMZ0OF6902LmkXsGebSjELueb9IhyQYRIf6cO
	 DYGFxu3zotHSWfLaNgL57V3ijVG2Gjd45nAf/6Q/QEKq64GyqxNQIQVAh2TL8Q9H6GVgc
	 mBOZlONsvxSJ7t0xP2ULe+oVh83shSS6MOGf2MXx5yJS/5UHlNJnlkbyEXqKw3h2ojQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCxNHhiY;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F02F606A330
	for <loongarch@lists.linux.dev>; Mon, 14 Dec 2026 09:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F02F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCxNHhiY
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so1863414f8f.0
        for <loongarch@lists.linux.dev>; Mon, 14 Dec 2026 01:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241216; x=1797846016; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
        b=PCxNHhiY3G+nXwHqdu7fdLgiRBdUe0ZXH4N82U4eP332vNobUBDtZzgmtImXIPtjyX
         NcsT+2uGlNWvIAdRCaiPlIC2Vn1uI0rHb8S0hrT9agky+PprGPByITyllropnZKZvF52
         R0WygHrLMV3pfXjJSYI503ri8VnMayXU90V/XX3x67T3TIhgUT4sWh1sIJWxUCe20Vao
         RlySZIAok3bouovsb/qqKLLXIdzzY/LyGkkyU6iBO5ZjkB8R2BtuCGQhVr2lYmOGC+xe
         Ht6Ciya0kPllZUjQYC/nxIlrPTGtW5dazoCZgBGWpjHbdU2w3k/QAFJyRh/vccIYQwB7
         pFdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241216; x=1797846016;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
        b=tduMuhcPftZNFKYo/4/JLROMkm5j+rIb1Tqp6SVcSDxMeXJrEvgeWhtI1bNxkPMj0W
         1VgcslRCrcPB3EClTYKb2XIB9CwDCoihEtyKsad5UQx9t+VMtwQQAXlakcjV69SAA/ou
         qUnjJ88KO7zd88XlH0X10LV3N7uaL2qrLlMYK9pQhN0T5kTQ1RnAJLSlB5pSONeY5pdR
         /ajTieqB+ztGzKNmJfAKpcWY5IRA6YwXmbYbu4nzb3Vxr+ropH7QuM1deD1e0WDCaYHE
         GHqoi/7cJTQV9ZLF6hOuN//rG2i4OcOatWgXqV0v2PfzGWnXy3N9KYSPPvJv5dWDbHJQ
         ipBg==
X-Forwarded-Encrypted: i=1; AL+hErHBKiK292H6mz0PIDapKLncLBSQMtL5HzwYEMscpPpdL+QPRe9cHgKZhKVRQm3kDhYAB85VpQux/YI=@lists.linux.dev
X-Gm-Message-State: AB4q+uEAJEjdvFJ65PDGTXI+gY/9ThKN9h8z+0Sbkwo3T++bpkK3vhs9
	MExmo3XKC3NOWS3AzLgsehGkEfJmlN/dzYqsEUUdUFLoZL8ucTnUQ+9M
X-Gm-Gg: AZFdTZcvZBSp23nKn/r7kMV0AHgT2yifswubNi6N3UNszZD+PGcSmvNDXXlPf4lG+WC
	ID2sqVIl9S9nOvOgYDuJMtfvPQbHAJ/GVBp2WHqaO0/vVXkahetbFhwQ1WROU6yMFDqsLuh9Xzm
	PDspFjzu1WsrpOcEt6XmCwz5TIDK3wwXs2IRvUzdPWraf7+JpmfCwybqX2sGYuE/O3p0N95JPip
	SH9aduEfiuOHCe5GH8PRWUPAGN7N3g9AFmrTPgFqtwUGWqBldF36VGLU5lx92PoVBb8Y2z7FD53
	wRO42HJ3uveIkZ2i9xe/xMfpIYzBY26P5ELEcBTnoUqpheuRjNwP43Umizzik6NjQzfbixybjzN
	joRee0DvvU3nzpFu4WkH9KbtsIiZd6WwC60vAePgIb6cHO5mHLsgn4BcQ6it0yh3QWt99cU1Kk/
	1Bg7GrdVl/PeA/Ldr4hUXaSY9UF8ujFuP/J+yWiou7nmpUPMDLzU8OUkJoe1ufd2hbJM6Bzo6sb
	j7t6RAri7eENfsA7ypxWaWDCFhNU0yGeaYaz3F//dvOLaQzWU/bCQ9N3ONi37Yzx31IrNw8U5S6
	lQ==
X-Received: by 2002:a5d:5c81:0:b0:492:20e0:f200 with SMTP id ffacd0b85a97d-4e4e472a57fmr9512794f8f.14.1797241215436;
        Mon, 14 Dec 2026 01:40:15 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm9237747f8f.51.2026.12.14.01.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:40:15 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Mon, 14 Dec 2026 10:40:11 +0100
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ax-5e60hEViZVZSn@krava>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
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
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>

On Thu, Dec 10, 2026 at 06:39:47PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 09, 2026 at 07:32:54PM -0500, Chris Down wrote:
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> >
> > Nothing is really leaked if the trampoline stays mapped, since
> 
> Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
> ("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
> whose whole raison d'etre was to eliminate a leak.
> 
> And this seems contradictory to the documented requirement of mseal sysmap (even
> though it's already incorrect in practice) that you're not allowed to remap or
> unmap special mappings over their lifetime, but here you now are in fact doing
> that and just hiding the error?
> 
> That seems broken?
> 
> > get_uprobe_trampoline() reuses any existing trampoline which is in
> > reach of the probe. The failed optimisation has already warned as
> > well, so let's just drop the warning on do_munmap().
> 
> But the warning is now a direct product of this not being sealed?
> 
> This feels like a lazy fix - honestly I think the series must actually establish
> the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
> to unmap if you really want something sealed, or if it's sensible to unmap, then
> don't seal.

ok, I think it's better to keep unmapping the trampoline when the
optimization fails.. is there a way we could seal the mapping only
after the optimization succeeds? from that point on it needs to
stay mapped anyway

jirka


> 
> >
> > Reviewed-by: Jeff Xu <jeffxu@google.com>
> > Signed-off-by: Chris Down <chris@chrisdown.name>
> > ---
> >  arch/x86/kernel/uprobes.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> > index fc07bcd0f462..f3e99ec2c635 100644
> > --- a/arch/x86/kernel/uprobes.c
> > +++ b/arch/x86/kernel/uprobes.c
> > @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
> >  		return PTR_ERR(tramp);
> >  	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> >  	if (WARN_ON_ONCE(ret) && new_mapping)
> > -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> > +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> >  	return ret;
> >  }
> >
> > --
> > 2.56.1
> >
> 
> --
> Cheers, Lorenzo
