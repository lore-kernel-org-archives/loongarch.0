Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865345;
	b=zH29Krxk2kfLyF4jlHu2Al7VQDmGAz85r0lnvFqNKIaikpPrW3nh1e020rskmmJWAcz1
	 BA7Jh7Jl5AlR8tDIUZPSOGo5dMIXUMosryVbs3rSaQbOwpcwCxYvGnvVYI3+QnharnsZy
	 Vl0OuYVW/8oQBDnzj364JlFL72mB/jSmrptBapI5v8g0vG+YZ2iwMPiFV1vsRXKM6KsVl
	 Ynw48OOTSGC7wffq/YSKQAYclwuMOYq/DfNtjFU3CYY0EkzauzCj0wrrjeL32W2Va0/iC
	 9bq3CjR2A6HvvRmUjX5C5SNuytVxC2YGnJqA4aJkqOVUwCMWww8hA8A9atI8GjY4Cag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865345;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rraA9oCv8vJlrBHchA9Y/7rYzrzNqY/mUzY15ohOy18=;
	b=xjIEWJLtj2m0a2w3LRM6NKnyUOtwnCdiCDYfoMzULzdjlBJegK5T87tdQy0wBXohnZhA
	 trE5YHFSXSuIBtIw4sVdLr8+0+Z9XxcTW5vVSUVDMbY9TTl67gAd85z7nWrZMIbLiNDZv
	 ScKbwm9EVi8t2vID2H1cCKlqMfI2hxUu/ynCKmLBghsQCLR2biJLNlavn/fNSc1QZ6mCz
	 vemocXy2gClzWX+bJstCxj+A7fgQYfrsa0HoM6vTHQn85tQnuLKlWTT9MKSVfN5rwzUgH
	 ohRGS2kmCb9TxmOH7p4PA2/51mWsBE7pb76xlkVbRGYlrlK6kUBuwaufKUhGqQ8u0qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fgEAvc6K;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EF9606A338
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 01:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68EF9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fgEAvc6K
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 3C2AC40E0279;
	Thu, 10 Dec 2026 01:15:43 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id jvSukwNeb4qO; Thu, 10 Dec 2026 01:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796865339; bh=rraA9oCv8vJlrBHchA9Y/7rYzrzNqY/mUzY15ohOy18=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fgEAvc6K3z5DB9uKBYbit4M7IWIyt4SWYvOZU1ItpsNRj6LYvIFJbjjgw4DP5LXED
	 VIdItMwpqenyX1QfE6NHd+Yp/p6HecaEMpbbdAYyQxTSORBfgLDFRWAVJR60RQUGmQ
	 51PlqOZGwbsc+A4mxpUJTMI3W/T0Qbf6m6m1/f6DOJE7hyNBREsUNs1EMkQDAftGn2
	 Yp8uT0dZuGxdG3Pr11XCX97hdDNyjdTNlkZ2WJFnVHHGpexZUCiUb189bhZgK0awaQ
	 ED/kfA8icBTQIWsDCEHi7mAhwcRb001V3zR59vfG0XMecd347vzPTSifYlWADdnj3L
	 jcdDrRNFjkC2cuWtdE2S4sWsIKqNzDLxqROhbSSLT3KvuFn7HGpuh3wHUTzK42+YWH
	 8i4KpMA6YNc35+dv/91xy0m4Dy52MZ3u2oYorAB9xlTLje4YbMyxleTT3BLbgiU2Xq
	 NWkHCKq3TLfzmcnbeurvYh++kg2IdkSH/933qH3aYINiA+xHvTKD6ugQIkk4kx1dHh
	 daJuidm7cU05fPoMH4fPSGwLqjBbZ3dQLe1ipcm17y0F8oCOI098Q4ywVnlJTVe1C3
	 oUBYLo4o/8m0kpP51uF7LLARyz2V7I7xv39hikrr6tKxzq5YeDC/z+AGaHkcrZqW8S
	 70ed0xcOV2mVT6vsU6uYAbWs=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 89FE340E0222;
	Thu, 10 Dec 2026 01:14:38 +0000 (UTC)
Date: Wed, 9 Dec 2026 17:14:35 -0800
From: Borislav Petkov <bp@alien8.de>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
Message-ID: <20261210011435.GEaxn8-_6tQQ_eWdIa@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <axn7JSK4riZF-vUz@chrisdown.name>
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
In-Reply-To: <axn7JSK4riZF-vUz@chrisdown.name>

On Wed, Dec 09, 2026 at 08:06:45PM -0500, Chris Down wrote:
> Hi Boris,
> 
> Borislav Petkov writes:
> >Please stop spamming!
> 
> Fair enough, sorry about that. v4 only changed one line in patch 1 after
> Oleg's review, and I should have held it back until v3 had been out for
> a week instead of resending two days later.
> 
> I'll leave v4 alone now and won't send anything else for this series
> until it has had at least a week of review.

Thanks!

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
