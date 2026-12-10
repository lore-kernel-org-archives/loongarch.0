Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863657;
	b=yJ425+tx73F+Z5wW/jl+P6+9eI7r0vGBOLuekIV263srPwbCvBQZ5iBnElaRcBm4QkYb
	 +ZKe2fyk5KUgmkBZTYT3jm2hisyQ8roGX97q1u5lWAOZC5b/KHGW1ub4vX0CYVp+E+Y5e
	 6Z+ktppAUu8bRczsA7PmLQkWOyLaMHa0KRnWB6r7RGyVPkehZMBpiUIrH/V/Lbg1uvf9T
	 yePqinX9L3ctDpN15gpyk3C5vsw5J2TsrgYdFA13hIJUftZp07B2qnn/Mnid/TPK1VvCf
	 zzNmHZBdNqEV8o4WX65vOSCfF4z+iqpzG7mWlAkbW6AU5yfaFKGcXgi8cyac1bsiu4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863657;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=32r0KVg3yvnkWyyfXyGiMGNfCgpksdzQ8przn1vmvlI=;
	b=wdIFlCDhCWHCiHqg67tajriPpNstf6Q4HNq1NDr7Qdv7+UcKNqTpF/BFLc7gtxUacB5E
	 EIPSlvebXCshpPR/npAVvQjn4bkC9Du/7V1OzUxKan+dmhQQhmbaIm359Mv9BisgoII8y
	 UAryIxZQ/ZEuAYdVLgQrgIHq+t15eVxmOiE0yXCc6RXrSbWtXYqlwtnkD5WTqmjEhEB23
	 iBuMvYH2eqcr+zfn31ak1QRwFSrcUkT/9q+4mepBert3tgfXDD6TekzM0JL9Lu7Ypk+Kv
	 BGIy9Z6Dre1lclMtnEEOYGu9ciMNSB5y+9vytGDYVf7CJhgb5vxD6FGpLA6s8bCEW0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iuTNGxZs;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343B6606A686
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 00:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343B6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iuTNGxZs
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id B00BA40E0277;
	Thu, 10 Dec 2026 00:47:29 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 7-9vC0cjG5FI; Thu, 10 Dec 2026 00:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796863645; bh=32r0KVg3yvnkWyyfXyGiMGNfCgpksdzQ8przn1vmvlI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=iuTNGxZsEkXY/Ir8WYSxWFdh8/vKxlo0v5qL42KqTzijm92CqS6HTaDtgR631qwup
	 dZgkcS1SWHXXHevREyvhopOBiOAAV2SxO25/+SaQJgrGKy39bmIDudz852uE0FU4Su
	 5ZQ1LoWFQt5LFWz2vZCrenRj7F9NhKETucX7DKObdGodG14ICivrxa9xGVSqL1aGvF
	 j1igv4SmWh/aLR+Rh2VLVr3zjNrZO9IZaJBtyOEb7AZjNv4/woPr5ChyZ5QO/HqgMk
	 nVKvruA3QnyRju+rk/Vai/q/6qtsNEoy9uQqXs+pXca3Xc3APw8LLmL5ooqILL4tw9
	 lEf2X1XXV12IDLIJjkRZKeSDDJlV27MI/ZWxSwDoYwsU8Q7VkA3t367sIjtamxv3+i
	 iYYnJikxVdj+C1cdVesFIhtkxJX9h5YnNPvOzSPbukqiQwXH1dzz/g6XGehXkJp6w4
	 YS3MkWwyp22kYEb1+ey2HdUiOHC99CwYYjKiieHx3vKqNsYJpFwzDwBwBAtZ+8Q1oz
	 3Ex/iEXjTcxK+TAu+DwTzdQDlGAbmVuPOucPCqsIiN/Ui/248gbPq4rjHnuGrsFNbz
	 SZZNz+IQkAG/0YCJ/qKBGkDTM6cMk8zDHu7EailNfZAIycCP/U8kSSbA9wnoQ3FUyW
	 GR2v8h2c2dTWNlOZWl2v64Jk=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 0E62040E0244;
	Thu, 10 Dec 2026 00:46:24 +0000 (UTC)
Date: Wed, 9 Dec 2026 16:46:20 -0800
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
Message-ID: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>

On Wed, Dec 09, 2026 at 07:32:52PM -0500, Chris Down wrote:
> System mapping sealing is currently a build time choice. Hosts which
> want it and hosts which need to move or unmap these mappings therefore
> need separate kernels, which is not ideal. Let's allow the administrator
> to choose at boot time.

Nov 03 Chris Down [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at boot
Dec 07 Chris Down [PATCH v3 0/4] mseal sysmap: Choose system mapping sealing at boot
Dec 09 Chris Down [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at boot

Please stop spamming!

From: Documentation/process/submitting-patches.rst

Don't get discouraged - or impatient
------------------------------------

After you have submitted your change, be patient and wait.  Reviewers are
busy people and may not get to your patch right away.

Once upon a time, patches used to disappear into the void without comment,
but the development process works more smoothly than that now.  You should
receive comments within a week or so; if that does not happen, make sure
that you have sent your patches to the right place.  Wait for a minimum of
						     ^^^^^^^^^^^^^^^^^^^^^

one week before resubmitting or pinging reviewers - possibly longer during
^^^^^^^^

busy times like merge windows.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
