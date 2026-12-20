Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782783;
	b=HUPe0gQzTE/BbBf23ABFt7qi6J1cmmF91/IppdGzTc699JddsXleFjKX7Xi0YcwCyUWx
	 VBa6QMsb2VhPEQ5Zwy16UsceSitkwcHm6rm44w8AKGUQQAk3idAjaxCnM48UcvPyCRkcl
	 1mgGmtgaJTf/dRViPsPUtM0roTHiFzXJtqUm1JquIfmZ4lJ1ysI+E+T8LtLKAB5g5SMoj
	 bmX7kZcJ+tjE8cr9kqkjOlos2WKXXCpoTYqBuWsrhV8yrap7x+tMmFyCrjx4XV7OiqToE
	 ulj6wp22JCnn4YufxVvKLZKPzJ8fM+6BcxlTQljkmtvRm5Lfe8a3c3+EJURKzUUBnLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
	b=cL/rHlHz4ww1R5s8zaT+SxMrbUbyXFVQrKnnX6qjfLSDeZBOhlTKNGKD6/Q1pjZEMry6
	 tJ/BCGP2XIQ4WJLx+3GJUaxZEGbpAu1hsKpXVk4h1w58szCP1b7kj9d/nALmHMb/1AyjE
	 4Hzvcn7KY7EN2o4mwBGRH1lWgbAz69nYL7mFAIN9HLn+/g7JLfZAazJZBjZ1dMP+lB2JJ
	 rDQffei6LO3RltvcBwsPxuzs3W/hdu5xkW9aeAzbqKpZOIrV34rpJccczR5ilZz/msQSx
	 7KZGgI3sQDemGX3MniWVEevbOCflkgfdSJRPFWnpcGYvJFuI9S7eC1MmkRXkhPxTp7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DlCSIv5A;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54213606A334
	for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 16:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54213606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DlCSIv5A
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd999df950so24725835e9.3
        for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 08:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782782; x=1798387582; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=DlCSIv5AYVbyguxMkaYRWX/7DnPr+5uiQmU+lDVMic1H+RAfPsUHRKMhzm6O9b3iYw
         z2V5rxQF4xXvW+3Xx6kQ6rxkNj77hIxCBmUm44qQm8LgwiLq6639mtak9Y3GWn9vn1JR
         +Cr4qoPyokA7DGSZoQgd5LZu3403CZ2FPH/EQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782782; x=1798387582;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=cFWc1drx+L0g5Sc8It5I/Z6K8+QAdw1cqGWKvILjTwKc1oZCjPvlxAyNHY8b+NKV9u
         hyT3jdy6bYQhm8qJcLTo1qgUogkh1/qCmaxGCwMUOwkSO3PdZBTH7XB2jcV9sloUvtKu
         mAQ9ecW6uaJPbbGavFSZsnxfMLf56Ha0J6m3DVXoXJiRYsmVPaGGmsSc1qEneeOO6xcT
         l0a+ISQ7TsZ6jehlJQQMy9EmXt0uDGNHEss2HQDUBC63mAwJOxWdFA4bwCDiO9WPRwDV
         gU2ulWQMukSf4DMy0iO0ersGSmh+NTlcDVpzI+gbMsX6Um2Uh9QFGJg24MGa9VAsCeYH
         TM8A==
X-Forwarded-Encrypted: i=1; AL+hErGJ27mG6ejiBl9K7pOM6ngo9TqgKMBlU3zTwNRn+sxtBnBWuzgzId/tjr5GEB5IZ9cIOt4evF89bOw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGIWwtThHMBAEod2qixAjPBbYTci5bRRFYJ4P61DNxgiTSHTvM/
	tt4TO9xRUvuiotZf2Ki8A8wl01lPQNc/rtKjOwNmCS03HibOJW/z6LDOpexHkEzbbfc=
X-Gm-Gg: AZFdTZdODqgLZXWNyF5Yj4gdF+57lM6q257+boaf1XSeswzRhcHREq/6g7zujjaqIxM
	JWjxd4MriIItxzQqA8JHRsivKy5Xz0g38lRTq7AG4fjPy/Ms56UB38MMoY4cylM8pGbyfNf0+nZ
	jOxdq6qf5FZTk5KfAy0GWkpZ9+oUvvyZdLSbyCVN5/Lc6Q3ZhbjGvpiuDoCZyC8tVdNm4kWC4WL
	cfk68lh3pmmRta9O1k/FYbzAvJ/nVuLaR914Xnn3uawHY0Zazs5m2MzP9bi5dt7tvuZUy7iX8ch
	XiCNWORr23nU19AIyN4BU/6zcd+Q0kDsi41eYC26Hzd/6RTXuURs5AXLrJhr/1pZrzc4cQ0akDf
	TNG1A2upAGty19npq3kBvPY2LqQxkQieNLR5MuiTZdBdgQeNADbzpaYLbXE3rmvWp6zNxg/sCin
	TNYw0ejc3ulsun4WgOa/AqwsoQoUrbnpCOMu+MkL8bChueYNFPIsX8gSPgYfnbqtOStL3QUNQrS
	pp9gtIoBEjVqT5FlxbRrIAECD9vx9cJJRD9HLJFtz7taGnr2PhfB9/kQbbBIYPLbdlCe5v3XR+T
	iqopuWPkbQd7+DOy/N3AdLAybDVBzQ95iP0Op1tOrDUE9QLNQCE3EHwM0P86nwg8yc91HmZfEoZ
	KIF/ky6Ld0Xs2g4JyvT9WTAjh/ers7J2th+3O4gv/r0j9T4FenT78o4SrTDAmfHKzAUo4NeMddb
	V79NjLXE9XKPERkSx4Nz9cH9v2uz3JQAIXjhsJnzyCpIMvNl3Of2cVI2mba0JqK2uGOQiZ2XfnX
	RTYuJHfrEmzPayoYaDC6xE9JCplRGjOMkjZJrf26vM=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdb25557eemr75968545e9.26.1797782781344;
        Sun, 20 Dec 2026 08:06:21 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12583395f8f.15.2026.12.20.08.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:17 -0800
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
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
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf8-VP1Y2Upjag5@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
 <ax-5e60hEViZVZSn@krava>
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
In-Reply-To: <ax-5e60hEViZVZSn@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Jiri Olsa writes:
>ok, I think it's better to keep unmapping the trampoline when the
>optimization fails.. is there a way we could seal the mapping only
>after the optimization succeeds? from that point on it needs to
>stay mapped anyway

Agreed on keeping the unmap. v5 will leave the trampoline unsealed, as it
is today, so this patch can just go away.

From a quick hacked up version on top of that, sealing it once
swbp_optimize() has succeeded works, since we still hold mmap_lock for
writes there.

It needs a small helper in mm to seal a special mapping which is already
installed, and trampolines aren't sealed today, so I'd rather look at that
separately afterwards than add it to this series.
