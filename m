Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782779;
	b=thBfUcRNgIR6QisOZpYdlQEBvRFnOZ0+W+vbBd4Kr6mw0FnfssKhI4qUmcgc5ZcVzv4Y
	 lVEj4V4f1OGPxLfHwVE487X4UuI3TItL9HlhRSz8hLkQAvHm9dKW3Xf8/QBxmgdYUBbvv
	 IwoYgjH4FIycUVALCQ0f7XNTYWCVFdFIFP+qg4FaVi4FShAAwEJe4Xg28kl4BK7wUSIhr
	 DW+JjODNcqTH61g8k15T5bOCfoTVBafaksYuXkpzPUgVq0XPBCNtdxi5A/OWE5AciIpHa
	 bGknaoKlQfFvonO/+DgVmj5SvIcW/N6Ui9/UjsgL2FGKSZNNPcl9L+W9uB2QU8GOBdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
	b=qLOErvbERseKRsaI1+IO84ZyI4ownvEdr6gf2pnGs4gvBnO45dysMEGIRgGsDdNWbcra
	 Qi80F1ZqVVTU0qFoYGeKPmndDtTgacNHuUW+2zEVjd5+SD7771f3SPQGGq9xVsoAolgIE
	 u40w/yWPdurbKz/TKRFJ33HaO/MoECyadK4uTabUKOfGfVRURubDqDNUpiPoRnaeM8npy
	 SdMMAV/yzpFhaxCeKnZDUkTiIxwUpj08lYMy2xiPoIsrSjmuZUq/XjXpHX2tsgcexBFS2
	 tVa4KrJ2lSiBFmEoSElZvpDf+C0xkEMFqJk3PRvzzVFi5duyCM0G5FePz8Wn0qW7owQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=i6wsmzBY;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96329606A33F
	for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 16:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96329606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=i6wsmzBY
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so30755415e9.2
        for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782778; x=1798387578; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=i6wsmzBYq/9Nab7OCbXkSKRCd4ctDwaHoE8+14DNq1lUjnpw6lPil9nbVoDoFf5uIJ
         mHBW5PTgnuoSBIn7tRpMkzewSn66qcUIsqeR55bnGsjcEKaT4yXwHfmi0REKpRpvKxZK
         hUZeyTBnnsjp1nVVsOtx/KDC5xL5lp2UtfO+M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782778; x=1798387578;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=za1vUBPMcY/6uKeWPuC6dxBo2QBESaim4XY7/LosnsJkrC4LMBKpedh8fj3tPiCejb
         PKEBIrH4TCBUINSikXQVteoCAFvGjIA99pnQXJQ6PjXFqQV08tvSE627eCxJyL/G+Gzl
         H5cSHcaaITWGRlspAwEHsYmQyBfJuvZ2VIy2DphjYJBOFST/0Y4EzOiPYEKtU4Ooh0iM
         AT3iisdQu8NV7LUWd3Fma/MenHJZLWlHvRy849dYv37SvB7XjFtFOj+6vwfcuSXhqstH
         lWYyw71h0fC5+Xv7b/ueix99JktST47yyqKaPRmJh01e1CeVNPkLT1V54HDwKQQmiqkV
         GLDA==
X-Forwarded-Encrypted: i=1; AL+hErF5mCfAzV5dODCefyPc2xXG7Ek9DtCO/KMU7vJBPxzZaV3605TIQKuMd+qePxcgSqhxqoS7YjimKtY=@lists.linux.dev
X-Gm-Message-State: AB4q+uE1FX0mvLbjveRGqcg3+39opkoxeXx7VIss3ok0OI8N5pU6kttz
	5IoAS0O84T8/34VgVeyAt3BjcrIL4axsgQENmhJbXJazYkaA1WlRd+uOvZyskKC9m2c=
X-Gm-Gg: AZFdTZc+icg344Mto3A3VsBwxXh3pq3nCPYg8Wdkal04FW4qaHaNYePPfWee4QdVhX2
	IyeXX03F9xWoYDszOPHlHDvxqCcXOme0j0lycUJ3OqloKBYrEV1mU4w5kRmuuVR1TyYuuC1fIyG
	hoFItcd80kWWC60xrTgUokR77WrFg6xK29Ka96WU91gCVJDw428Oo1xOAZTdC5jRvYq6acNWt9N
	aQmd/EBPkBHWr3uNwic6LXp/r5tCe0IXtn8emuiJ9+yxUObIrn8S5xpSZEPqTPF1kRunc3hlo3c
	ckEVGNkIeICs5QxREVVBMwPauaDcCTX2Oj5bqUrkiI547qUtgXKLwwQuW7RL/spvqIOuo2iRYE4
	8f2QdqsFVEhXhXQy7ITbHhcKDaMyZFAGQTCSEGPIrZ+q8r8SBvKqi074ycZOgzPbgHWlV+n/JFu
	okukC6TMWAgFGgluqdqnPJmJ3nf9k9kNMT39yRcHiBuOehP9QVBlP3wOfw04aNz9eh7enAQM+xd
	XJs4FXIEHy97KZS6A7KrnjZ03mkboO5hRIlH4W5jOJruDtKz+NjPvCsl0Fcxj07gR86xtJzY0Wc
	UXpaYB4WEf/JYFa0l0xw4isHT1c/H215DaMWcZlmFKrZBq6SO811GhEaO1ybme4CD4LdmRUPdNu
	Ka+J2h8TS9Du5pN/NYD4YlyS+vXlfTwkqNg89NqgJyxeX/Qv0/SP8TfsjCO1B5qLj5y+IDlPiNM
	v9wU6st7NQskHavkNMoxPiOpsi8OpHtnmooXXuwUKwaAe48mPHdBPLaLXg0RIjkN0b3GLwPdNu4
	9gdXqF4tNG2wZ1h4Zae1EOo4KRn9jKEJpVLb5Voyepzc9TdTp+Pq8KHcD7Gwlnq
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr74693415e9.26.1797782777845;
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11317806f8f.31.2026.12.20.08.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:14 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf89obmuvTrW33B@chrisdown.name>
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
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
>("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
>whose whole raison d'etre was to eliminate a leak.

Hmm, what I meant was that the next probe in reach would pick it up again,
but yes, I agree with you that it's not ideal.

>This feels like a lazy fix - honestly I think the series must actually establish
>the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
>to unmap if you really want something sealed, or if it's sensible to unmap, then
>don't seal.

That's fair. Unmapping it is the sensible thing to do there, so for v5 I'll
leave the trampoline unsealed. It isn't sealed today anyway, so.

That does mean __install_special_mapping() needs a way to skip a mapping,
so I guess I'll add something like a no_seal flag in struct
vm_special_mapping.

(Oleg, Jiri, thanks for the acks, and sorry for the back and forth on
this one.)

Chris
