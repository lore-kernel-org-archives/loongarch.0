Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176707;
	b=yI4unelWpgGGeDhkbosYhXZTwwpuKjyILp5ZvnkEm9ps6J0IubwBIcfg0Lnk49jga7L6
	 x7yfSv15HDzEvcMgRfrJa5EFrBOu1l8+VQfA2F6EGBr8+7nMkYr2JDFtlYrNF29obSkkj
	 6t02WerPIqNT2VquaQM37a5GMfxkhBjd4knQKAoApc72NTtbU9mAb1uk1aWCD4nmPCVaF
	 hsttKxZMFgsOGzrNVLgj/9YPTDLNThtLvEO8k7g+5P0nKMx+/DXOw9RJvk9tj1wNMziOx
	 xUX/9yqCnRJ2iJ6dw58hKnCgO/RLDiiZ3dXWJZCLWuqk105AU1cLNVFHSpPkv81t8fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
	b=IXWjmO49nbWkIQYTMBkf0GTR7kRYn/axSNsKmYE5noqnslVnKQHoRAqE4V/5yH8Yf2XU
	 uG7rqN6v25+edeYvOY/CpXZ0fSWLQKQVNe7MEPyvXGlU31O+pdO0rXpoDiIx0MnptKE3O
	 UcSJf57JbTleje0uwe2XsOosPwn8P+GDlyjpMiHBW0oH/2J9cY+ILwfbxwh1prghukbSn
	 hWyrdNiI7nrwOHGGSnXiykL+3vEH0h98icVw99YzlK/Muf2sxTofD++Gw/KUKaQvjW3Jm
	 f1oqdgn61yv0Vu/8x2MXRTeN4kCBc/XJgN08LzyNd0DZwW+rqWVmV7VOWSpA04vI/dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TOsUgvcg;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A3E606A325
	for <loongarch@lists.linux.dev>; Wed,  2 Dec 2026 01:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A3E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TOsUgvcg
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-675617e81f9so14674786d50.3
        for <loongarch@lists.linux.dev>; Tue, 01 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796176706; x=1796781506; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=TOsUgvcggCgtFhtXLgjem3KKYDjJlmxzan2pPZzPcIBoNt9YLgHqPbh1UJw9US1q8S
         qjrSO3JD+syhpHTJGDBW9SoyuOu8WuPNyIIIHQ6JNjmfRNXF1IJl6kso4ANCuVCpo3ZW
         oULmnEK3jTKUoDyxOZOVDvwlLq2LT04n11Y4s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176706; x=1796781506;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=HDQMYd4QgXgv480wm5172NszzX7Y7G0Ih6AbRp6H5rUxtffa7DXxRJobXYJ/bCIUWZ
         oLMwISzr00glJaFF3Nybs6t8W2M0jI5husErtgCZyMhe3nYUY6+dbxy12/hXknzfhsz6
         e6/H4r/RyIT/VVWQ2oO0AA+0uWAMNyeJj/38jpZP6cfPKDw0g0+HcsseTT8GVYavQzzU
         IBPK1NmYjoJQe/D9VIj+ZDPYCTZHBrPo8crzIinwvSsHoEgxTZvR4rF+RlsALcRFDTLK
         kcVyDsMhr4qOH6FyS5l4H79I+g9Fl9lxqGxbeE7MkOMnv6xr7N+WFtxQ+cWg4tGXn514
         5EqA==
X-Forwarded-Encrypted: i=1; AL+hErGkFzitmpo4mOiiyBvTMYIkUyz7sdmGEXfj0yzVAkChm277SkXIbtgfg+dKUrGfIumBsClERuR8k9I=@lists.linux.dev
X-Gm-Message-State: APuU4Z9dwL8Ypu6YHEdYXuA9xCnGyrSFJbbL5iO39M2DybAVTv+eUZTw
	EmfxI8LDXJApE9TGMBKG3m/udVcWNZdbEdpo9sHTrjbGyTwoYlBwCK5cWXhok5e4c30=
X-Gm-Gg: AZFdTZfSpA+VkPXXWp4vT0F9HMetnxG7Z4zcfN17UkDjmSTDt2PiyjM18WoxlGO/REn
	i4k7X1I6MST1Ss1e93cgz3v36tRCrhL2maDy1/hjl4xTfNnpdwYFHbA2ac/B/uV918yBY3LFcyo
	GnauZj2IEnWXDSF4YGwyvPOwgPXeaKKPuP5Hfhpx2nNwUzPaVeJodbi1FQT1rWo/b6eUlRj3jsl
	mOcoqu82eUTztHoF3yDN2WACmALzXHeleU+Jx9QVvW90Aodh6GcojSizAezm61SPz6L9ZWu9ooP
	F/ivBIGl8hEedwU6JF9eWuSd7LbJX0yp43KRLsqWVgRUHi72W+r4Sh5o/AiGsF8uu6BnbuAneua
	18YZenQsytWcJwgwZZVMdDkduPUhXU6g2MzgO3q/EY3BWKMM8FaKy5KWnf0Z0grMlEeIrw19+kb
	oEcy4zX7fMS+mNZVl8j6gqzvXuwqmI3wXX8zxn4NGngW57YWmtXRE5p/KzXV8xqs6B5vXWCWiVp
	4txODCSgg7QgjWz9NggQ5FBRJzlZJTvPIM/BiBCviNNFZkHS0jXpQdSLjGNPsZWvAxG+IcxCBPR
	88wMTF1bkNe+UiE/keNLzQ4HArHNCjalPTy1LXFNt4iad4oDXv32wgs/KP6AGpMsr2NW6lxOVh+
	aNFGgg8DoITYQyvTT/7pMIiNFGkHOmBOhBe3OTsHNWys7JgZL53gjm3bO02eZiuKulbUVFuPxYy
	L3C7x96WjMnknlxo1sLcbiy/09OFgSP8UrmmC0QRH1rnP+XiuP8gm8wGyfFmYGGLWabPG9h3pdI
	kF1GH9K3oEvEtQCDZnwioQ=
X-Received: by 2002:a05:690e:408e:b0:67d:b16a:d97f with SMTP id 956f58d0204a3-67df43cf2e9mr19984330d50.16.1796176705692;
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b8352sm17207683d50.21.2026.12.01.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Date: Tue, 01 Dec 2026 17:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at
	boot
In-Reply-To: <aw7kfyJGeLQft7Hj@gremlin>
References: <cover.1793718940.git.chris@chrisdown.name>
	<aw7kfyJGeLQft7Hj@gremlin>
Message-ID: <aw97PxiftNHJG413@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Lorenzo,

No problem, that's fine, and thanks for taking a look at it.

I'll trim the series down to the core, with the cleanups and the
selftest rework separately, so there is less to read when you get to it.
No rush.

Cheers,
Chris
