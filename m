Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782792;
	b=NT+SKKybN5NP6jXb1JLfEfce2mM6yTAFqttlNWlyvS+1LuE0B5mWMETOJ55ZYfz/2UiH
	 B/STyQhElRAjuS1m2P/CmUxfjT0g/jXw6N3dt0fkGe66VgCKpyTOoSUgMutMUSeRbBXAN
	 wojwp86A4Kq0dGnoX305v+KPlMlgevsqQinMUQKomMWiVq6FEaiaawGawR5PWz3/GE5Gm
	 8RCgLBypiFwZgLeOtQW8yRhLS/G4x3U0DqyLWBl9s6dqTIttzh9mi6ziQUD9DLg+5qdCt
	 oYc3c3T0ZVWXHhqQSQRXsrmIl9UeVF49oL0LEHnrhVqhFA9RiEKcWaspQx3dsh93tww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
	b=CEhP2EVIX5g+hge06aa7fNpS/yk6ZMdrWheTBCxqIfahnRcfNt1iTSwgxkxDrY9GfYYJ
	 9BKfba3gy8uhjH39IHKmahXA5eZ0OgSqlxehwJAa78xbOvKpGbhfbTklNctwQzfNkNBjs
	 +UFBKtxHRcXLNS/P3LjOnpsXz3V8+B+s2vk4LVUbIQzkG9q6rSC53VJjoozlBUbpBVMNi
	 rfB/mRugK+F1ufK6bBQSn03NYxNi3mRmEVB+940AdCvuU2kNB9iYBdcIyquQjpAlnIAgt
	 TcGzuf+R7eisy8JIhTfiYvxdeeYHGTLMaEL3t1S5Ai6QJT1JbMF3Vo7XMMaT4ESNOEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=LoKOGU+g;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394AE606A325
	for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 16:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394AE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=LoKOGU+g
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21438095e9.2
        for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 08:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782791; x=1798387591; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=LoKOGU+go7x+7cmruCD32Y5Ncn4/5k01RDTqdRJuseLYCHn2OjsY2f9j73R8/dDC6z
         pmixQwpZgnYaEt/lcYhQiPt63HeyUMuwEqe9HAFAvMxn+3uA7yhiaKBh6zszjmrktBWt
         DwaE8JOJJlDOdztqyOBdjfK6hZ/n2DUkqCE1M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782791; x=1798387591;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=TlaTwzUTtBRdO79BnoIVZAwubybjiKgEGyVSN9l2aCGTSbPC4rmBQ9RI2YFn+EpqHm
         kF27xFyEat9MPHVaIGNiirDSBv1FgUaXwpgs0tT8lnvDpLiC1Kmv5PRjhQL2kMN8+kzd
         gQTytmA0LxfpDyOtxLPk3JnyZjh3P76HgoXwvkMCmQ7bNB6GyFy2Tm/htJRU/k8IXPXz
         lBlJcuHq77BXqzKIhi0XQqCMG9ndp1CNXgy78hWdSUuJuTVr+XcjuAPJGJJ+SSRTsMg9
         JOMO4mHySz02MJWdvdzsHqCWQ02uqKnkYlkjDW6mySditiqcNxCzYOn+x5eAg35xPeru
         Iwcg==
X-Forwarded-Encrypted: i=1; AL+hErF+q4VGeeNiSIcWIGBqCR98xaCiQwTdFbXmWxHhnGfPpo3/h+ziKgBdIXP4m/OuAYa883nlKaUyqtw=@lists.linux.dev
X-Gm-Message-State: AB4q+uFoB8fF/ABR+O00rDAwhntYaZx1kB8k6YjYH7FSczKlacOAr26E
	XwWB9VSq/qQ5smZ3EZJs5jcms5aDAs4fqAfQ35XrG/eFQ3pInyDI/pQl0JOJcrnRYXQ=
X-Gm-Gg: AZFdTZd5Mgz7saEN0r8u1tkSiV+swD3hy+cNBLWrUSq7QXaXuR/8NVOArNSz4aenTBs
	pWnL351eahiIOezE+I3J12pvUnUhwRJWgIOd9XB/Zn9M0fVqD6+tp8Aoa0nyJt0hc6JSFGGzRpU
	Uz+6SaOfqS/kwSKbiEQC/XS2bcVn6mELEfhZpXe29txWtE+mk63R9ZIjSmzN9S7aCUJolswgK9H
	9rccmDnO0hwZxhbVPcYfSqytwupKELBgl0N7wesxOy3EuFXnvql1OJJRLWNqI8P//KoCEP75H+B
	GP1pBUfm0Br8IuvYT/H8bV8LwWRoHig0L6QUyn1fmZ5z/VWKOyg0GtIxkPvctySmNvuaL9tQKZR
	fX5Oh2PMP/GW2xIC6c+BTZKL6VBC2EGgZgvJ8jujnVmI6PYxtIVbxMt6loqHHLZb4XZeU7pTaeX
	1XelAmwJts3lsPvLeGLHy7ErOKOovDgtK4CGXvvDomU/MZt4R4rBGz39tt0qnHvpWmPa7Be6uaI
	7jx+EL1VljCP4oq5B6s4vAc9kDWRsGtt3X6iRTaCbemK+SIyalmmo/xpNNVwPgrq3VOiTatqXum
	xDAeKHBLU4X5zXZP3NfKMm6zTkXefgBWm5Ft5Hi3HvoCxd00xtGJyClJUj8K5KoRwMYQ/X1oWls
	ocMp5yTazYDcEMSbvPNz9kUQckmTgZByZk7fcN/g4f6y9KsetiHVh2hl1Wle+2/jcRtNrCkaThS
	xlwzK0vQFMLduKuDAYWX+uJhcb7l8b+cxbDT9Wqzo27jmrgHYHUDAaV7qSkRhf0KDC98f94/a5r
	zAPAAt16KaYhTuSb3x5WEgPp76P2yC5cSV9ILHIMJg=
X-Received: by 2002:a05:600c:6290:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bdb28c28e4mr82823415e9.22.1797782790704;
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm11897858f8f.26.2026.12.20.08.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:27 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrei Vagin <avagin@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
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
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9A_FuQW7nn3Lc@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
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
In-Reply-To: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Andrei,

Andrei Vagin writes:
>If CONFIG_MSEAL_SYSTEM_MAPPINGS=y defaults to enabled at boot (with only
>an opt-out via no_mseal_sys_mappings), major distributions will not be
>able to enable it in their kernels, because they can't break existing
>userspace tools (CRIU, gVisor, UML, rr, etc.).

The last paragraph of that commit message (dropping !CHECKPOINT_RESTORE)
will be gone in v5 per Lorenzo's mail [0].

>I think you need to add another config option to specify whether sysmap
>sealing is enabled or disabled by default. The default value of this
>option should be 'n'. In that case, we could even change the default for
>CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.
>
>no_mseal_sys_mapping should be converted to a boolean option
>mseal_sys_mapping=[yn].

That's more or less what v1 had, with mseal_system_mappings= and
MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON [1]. Lorenzo found the second option too
complex [2] and asked for the parameter to be negated [3]. An opt-out is
enough for what we need, so the series has had that since v2.

I agree that the series doesn't get a distro kernel any closer to turning
sealing on. But for that, sealing has to be allowed with
CHECKPOINT_RESTORE=y first, which means fixing the map_vdso() unwind, so I
let's please look at that separately instead of as part of this series.

Thanks!

Chris

[0]: https://lore.kernel.org/r/axrjE_5ZiEKI-twA@gremlin
[1]: https://lore.kernel.org/r/7ff59c2ab6c234ca4d799f862eb7c3f22d671f99.1793094611.git.chris@chrisdown.name
[2]: https://lore.kernel.org/r/auC7SFhV_qj-agQp@gremlin
[3]: https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin
