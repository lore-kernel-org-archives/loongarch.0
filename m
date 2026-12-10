Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864814;
	b=Cf3/emFQQWsH0jBr/NQrKpSucBIROuQL/Jrdl6dEgTtzY1tzhKRDzJW0M2pPMZ6Qx0r2
	 m7yOURA9JYN6KYz1VCTgFbQ441XkOsh421361pamNlrFsDX3vKcD7h6GAo8ZhUo96lNXV
	 qcZCPWWlQVgeypmB6TQg0QkUVaKGNPJkJkxJX5oLjYM/FYt6Xxaol/jyvwgAtpPzpu4rz
	 XMCzv8hINhetTbOF3HJsfMaKgA33sMzToK7zX57dlETIKwgHiolMFkYFqFI1hVacFYeIv
	 Pi0Law6yCvuTsIClmW1cT8c47mNVvA7gwlvTSBUPiyfub/vScqbktUX1UqVoV8HdIKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
	b=XcJ52znQjI7FvIVlF91flrJKVa3Vw3YxKuvO2W4U/xrOXhynYgAtDleQYBoJ5iV5OsNL
	 q4VK3iZR9bK95PY23x2z+Px1up0ALbcPV5KF0pDMkTaH2Rm5lJ/PKcAiBO55vBNUFQdMM
	 LWR7IOMAK+NTTUaSHzqgG/e1b0Hzw7i/9Xy5YnRrc8lQpbxhrhnIglKvfaDGafQFD4MwG
	 qbREtT0yld61usvPfu6zRffnmIbwQEYKOJZUDSOSl21t20vgyJW/5c2trgdyhUKJhUfb8
	 3W14y/WAu0E6syfUb+8O9QqJ+wb5vz3hGlOg1rrNbpf+YJ5pO9LAIFcCVfpMqDVgpNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hCtWCDQb;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83F2606A31D
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 01:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hCtWCDQb
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db6d4054eso1570901d50.1
        for <loongarch@lists.linux.dev>; Wed, 09 Dec 2026 17:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864808; x=1797469608; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=hCtWCDQb+g9ckfjzgr+kXLMu5sdXKuB7FSX59oPdeX1jTjoPfvAkCkYZpUIldjLhSk
         O7vADZriJPmX2P0037CrYxU5TbAmc4bB9SRq+vBZ8KWpydLHxnIL91xqYp13yZJaz0+C
         3gck1Vxhps/3lJT1eME2fvxeyryGQpoKRnAHk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864808; x=1797469608;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=q9sF1cYMBuo/O8DJrXRoik24YBuqn5dZlgFgboWIgHiFnjNGQyTaUCaM/6459cDGU1
         4yfb6O4CbaR+yC14x2g8z05wltTWTfQc9yYWtJYog4N+P66S9YY4Gs5YElKJ/bEFt7aD
         kuE2R4SBKR/UR2mPZ8K+ScbOvMiugDMRrPnh4vHhitU/q02mk+4KyGXbpirsJGCMKpcN
         LBgNbr9QGMKKHe/gee67bud02O5prR+xJ1JwS0Cf5kvewmYtIFggP8Vyg3WDK1/01cCU
         jqWlOZe8cYiSQiSp986LvdXPL3uUbLa2ExPRRE314x2D0TZJIzCq9n84gXJhgbJ0skHg
         7K3g==
X-Forwarded-Encrypted: i=1; AL+hErEKDW2xFXuZFgieB4h0ox3RO0v2QE73Rv1v3NUwW05tgise/RNWypzrh7EpmhZQiGaD/gnmC+oxCvg=@lists.linux.dev
X-Gm-Message-State: APuU4Z/c6O1txP62Y6xckPyl2ZuKM7fjB4sIeIDVdpcruQ9XZIJ9f1V8
	FxotxzVYMJp5Pbs8SK1ceRGZK6wmnBeV9wl3DB/xEsptTVdDZK/9sW6yQ3dFrMj9yD0=
X-Gm-Gg: AZFdTZfeMgCLDGpZD6OecSLqtA8e73u7Rquy3pvLAlX6yCw8AqCBCLAc5npKtT/MP+w
	5fDo3jBSga3iIVTgqNOMkINnEICguOajry6VwrF6DhbNm6ke3xad5AQ6feMWkQaBOwpum2v2aET
	25oA/1ZFNQG9yUr+u3hdDUFhvPA5v9rcZ8JajcSg47APgWNpJc2XIQxhOxFLlJLWaT7swbdJ4/i
	KzZN7WBD0ETGiILAxNdw02CjRYakFunCJbIVms6m0e7MGA5qoPZ7fSbAFkHLTqPh97MvtzGxAli
	a8suvztGPd9AewFd/Vmx3TxQlYhB3M15PhaCRuNfZUXuu0C08PzgJq5aePG3gfN32q3cRQXZDgw
	ZQq9JrLtT3kmLrA1z+scWaEFfxYVcpLz+0JthTbwGPRXOU3CNqXCKCzDOKvC0CWoOcaNvguTnbW
	vb1a6jmWBuK54k21PeLu7mCfVZzcJEWAlfnknPXgN0Jh8Feq+mQBxlH+9D7e+icBlZnHfPM9ng7
	ESUt05aKDenCfe/pDU7jiKIZSI06cWg9rbbcoBljzVevZO5JRg4Cs9Id4FuxQbHccsFR6PYl2Gn
	uDiu6t3M3O3NAtfpyLS13jGksVJqFK63YCG7hBq8hGDLG+Igs8YD8R4mTqNt6Hd4oCsXAggmZlL
	CS08k/600bEdZ/Z/elCXdygEpKvHMK3TxK+L+r9X76a6sLvomuJJpelph+jW3k5AoET4RB6q7AN
	zIgIGpHAfqVl1YL3czfXYZXUjNT+UWQRHUfdJZD3BOGIy3tFLlBZHm/CO/tit/QgXsiMpKoCAfJ
	B1FIn3qF1/a20cEon6qIrgq8EX8KHTcZ5Lj9QqX
X-Received: by 2002:a05:690e:408b:b0:67d:d7ec:57f with SMTP id 956f58d0204a3-6802d926e7emr2251137d50.6.1796864807646;
        Wed, 09 Dec 2026 17:06:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17392557b3.17.2026.12.09.17.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:06:46 -0800 (PST)
Date: Wed, 09 Dec 2026 20:06:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Borislav Petkov <bp@alien8.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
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
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
Message-ID: <axn7JSK4riZF-vUz@chrisdown.name>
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

Hi Boris,

Borislav Petkov writes:
>Please stop spamming!

Fair enough, sorry about that. v4 only changed one line in patch 1 after
Oleg's review, and I should have held it back until v3 had been out for
a week instead of resending two days later.

I'll leave v4 alone now and won't send anything else for this series
until it has had at least a week of review.

Thanks,
Chris
