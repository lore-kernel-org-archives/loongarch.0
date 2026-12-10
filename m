Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872046;
	b=V0OCR1mDlE5BmtMRrTjjJKWzSrtZgA4zp+g+soSp5FKtvEUG7L7qMPd6jRufSuMBXqPB
	 XSAAZ41Wb0HQGMWMFpv9mI5vE35zdPL/vJ0a4N4uRtDTNfbbdZKET4mv2dTM7FSI+U3fm
	 HiU2gxSwxex2RLHLYFTReOiCwclooxdsaesAeYmodOIoBuvPy+zWkWTtDLwES5sru77zh
	 lEGLy0dPYd5L06QkS7/gvV7bPRZB+RRDo6fOy0wAh8H3hOw652Npkpe/7ZAhjV4YYxps3
	 wvz6NdmN03V0mPmDW2JSACcJ+BPuaE10M9Lys16uCq9UGRXFKslktM9ppfE/ifzA7Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872046;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jmW8QclylOHNzPMe5j8igmxWcnorXxjGoC9uEoxgWxs=;
	b=ZCU+omfXglWDLOtwcgoOKyADjV5anQPXJJ+pe9Le0oigrrcHcIy8vGMXPm0vxCzP0MD1
	 i4L0oFGOCZjT1gJJCgNEZbgHK0MlCGpJPN6Xi90kiqGHeC2YdA9qGju6D0bNZ/xNKRQHS
	 JB4rBhzoaU7zyG+RpFdTeZWMG1Je/AtykYuUmKHOvAhmB2eiwIRLhPTNUQ/6piC/R3hC+
	 pKLI131CIrWrMSBuQO3u9E0IEflBcNy7ZbsWkuMjU7IKB196cp3K8qMhxGDPd93p1ecIR
	 AAMg953DNwwqmwu6naK6c/ZXzYiUkKYGRylhsc1GfOrJp2Hg+OEtH88KG4syNIbkgIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fOcV+svE;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1E1606A33F
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 03:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE1E1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fOcV+svE
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 5319940E0284;
	Thu, 10 Dec 2026 03:07:23 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id Xt1QMlhyzgai; Thu, 10 Dec 2026 03:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796872039; bh=jmW8QclylOHNzPMe5j8igmxWcnorXxjGoC9uEoxgWxs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fOcV+svE00JBF54my4t+jNSrl01Syb5nSUtdvdOW7mhWE+v2sPtGPRn+Hlb9N36ap
	 uJit21QNZJWLxDfQI2GNAH09rZnXV2hvbMIyGZQUvGOdndyHaJA6Z9lbOX5vkgcL/4
	 2oPyDuqu6SPhuYezm/+0Q2a737HgAfiOqzQe4AUrYFmdPFRz+G3wtIW4YG9uadAXUe
	 kml+fQ5lffgChIpLL+rGM0Qr7EAPsojwZIudv5lzrNmFRaBRUiod7n4ageqdPkeHXq
	 JEefoWGxKalmw7HpQD+0pexBGW4qo7LipxbliQZl3GXGuCTm+ZK/kDgO5VeUpTPZLU
	 F3eJCjWNUVeN5vqxm3LAFdJXQKxR5CJIAyibdy4Skp9xuABoJf11BL9aw7cp6CY4kY
	 BXqnUqL3cMmabr3RK/ZNvgNXnflqqbs/E/aMMg4vM99rTs+BwuAHqL0XGwu9ugfO/h
	 hinWFXnFdY9S3rNoFChbgIAf/mrtQEG5TTbvJszAQ1mhgq4eTjoUb1xui2whX8ClEu
	 sXQ0uoxMlvN+6itjyAemmw4Q3QZWNEU6mPPMVt6eZtKnpDHZFudeKpQ81AwpWJ+VnL
	 fSJSimF+dHTPsRfNFyVNDnflgCrfkPEbkbTOf8tYbZgYcMkXrcLwBWbwzLCuTyT6qN
	 BJ7Wge07TYxXNEeR5PA3nqPw=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id A9BE140E0222;
	Thu, 10 Dec 2026 03:06:17 +0000 (UTC)
Date: Wed, 9 Dec 2026 19:06:14 -0800
From: Borislav Petkov <bp@alien8.de>
To: Chris Down <chris@chrisdown.name>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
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
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axoVBuk0ugHqkcgv@chrisdown.name>

On Wed, Dec 09, 2026 at 09:57:10PM -0500, Chris Down wrote:
> Anyway I think I've found my first kata, and it mostly involves sitting on
> my hands for a week and staying away from the send button :-P

Oh, look, someone is sitting on his hands. How about you do some code review?

Just find a patchset on lkml - there's no shortage of them.

Good code review is the rarest thing to get in the community, the most valued
one by maintainers who are drowning in patches and the most unthankful and
most important work at the same time.

But maintainers appreciate it a lot and reviewers learn a lot while doing so.

I wonder why no one wants to do it but they all send patches and constantly
ping when the handful of drowning maintainers will review theirs.

Now imagine if all submitters would review too...

One can dream...

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
