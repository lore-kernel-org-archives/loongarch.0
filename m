Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782777;
	b=3eJUGE6mR/HnEizFaJUjCx6brIQEb/qmP2MJDqsPWIdwU8zjJFTdpv8piAe1jHG9uZTG
	 B+J+y71uA7a7yI9ffsXBd7fENyXG4ichQLIlCe/Ls9YOiSTrrU3rx9N292EVKzyMBiIrI
	 TiH5K8LYB8I+K/MkY4MvcsBXPFMViB5YzPMQOeWAP+8MSUEeAUuOtzBlYvcLoiO7CQTfb
	 ehd2YSTnga4yzAs5MbljB62RAiErVM+2EbQx2NYu8Tb5XZPLTYjwbUYTmAp1E6/NQrfRB
	 qQNmrp5HdVsRHPl6JxKlqh7WJ4NirugaDNFXq4WuQ/wg20IEXs11rbyaSNrapOV84VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
	b=2Bkv9AfNz59Rr3a7prydrAdP63wQuqpSh7D4Yw+Tf+onzQle5YXv8tMPhJm7DKS/DKDJ
	 mcBUtXxZ6fc8WGJQzPJ1+90RWH6viDrNY56KyEnmsDZOKLI4pIbV9j4AuiasmMdC0b2ao
	 CmOK0VhhnSnxeNt6YxLNmPyjrk0dhIKxnOgRH+TVdCBqOOhiA75CtRdZ3ZhFauAQybqP9
	 hEuTHJmjRVp91qcWUcSL5twvk9pkR72P+Pirha8PBKxVeDz0Xqet+Fk3X6HzJw0PfpPtB
	 avDcR+nCo1hMMfSQHeAVOisNW8CJ7zZwNpIz+wJZBxPrTbAyohI0JjZK10JBm0zR6iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Ec+u1k2g;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0113B606A335
	for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 16:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0113B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Ec+u1k2g
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so26880035e9.0
        for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782775; x=1798387575; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=Ec+u1k2gclXSUq2cdRA9tTpOfsSykwsCjhbuvQRtQi56YK9D1/qyDQ2mzUuli/eMrD
         IZIQZfknQANnxhmeWsNP7801cCWJZ/h43/WhBlug2DyBTY7flr9U0rtEXis3niJVziMW
         BCSIYjLLkyrDzUzsbAXVtDmT6coPbzUJQZtxo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782775; x=1798387575;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=x2f7bFO1kePjv3tyWHIUXT+1CcK6I+KhiEUD7YNZohtSz2cozZAwM7DTi5BYV6EIS1
         +3vYxuvtmfT4lKWIPA/u70CyrFizikkElN1W/p/ULvahceUavXhCE3L6frXueORYAgsS
         DIRq9qh24tO/RYJ9ocyt0QKg4vXnwQbsFUmmDw9HJHCzDexgQBHR7x8NkzBp7yaA1+if
         ummUez5imS6Ev2LINr8c6q8Fl1ouYLw1YHOmWBP3GXad4amnf5p7hbvUA4QtTSMlDUFi
         HIV7vAclg/91vU5f8xDfsrpYgVn5zcbo3ukK3qi8Dm6AQ3LpS9SDjfgZCquk6/cFyb6t
         MXTw==
X-Forwarded-Encrypted: i=1; AL+hErF19YQjw2EEjrjVKVoOIqMYGoy5G2ER3Es0AhqyWqHYZgdprlr7DUswPR6wsYJpqY1pNI++nBmx0R8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFzdavSr1/QcSuPtsOvg57UxlkPNTW+EtZBb1h4OnISs5APy/4J
	90Z5ngQF7/kd/U8SXrxIslWJ/kNgrCCoQiD3T1mBI7XtfgUGgIZxufPvz6gp8tYH6AA=
X-Gm-Gg: AZFdTZd3UFzT5Co5FKBHBJ0eTzCYU12MNU8qzoQXd9zdTVm2smqcMgtytrLmK7tiwi5
	hwHReZW/WsqWp430cBZnMSvue9XlaaT1Yi+40jY5gKO/0HabjyquRjklcU1lqKCLa7bKrg3MX9s
	MVNXu48KaQtuz3hWxuxS3uHzr2NkoSxwHRt0/mv7blmfQ51hPvubgsd3w/WTX7DrLGkSl0VINhG
	XRs6iYPIO2bjKnH2dUEyrdGuq17aJcBuWmH6xhk0p8yhKrMD36hsifPZ2VHy9K+28haYEY1uPDy
	NJz60iwiDovYr4rNyumaR9lcGWtcSJ665yCJCEQA3zRE2fRVTFhl16b3xVZ+tt3G0VHW1ZeEZ+V
	SI/GKlF76hqZVlPD7pNu3nlkljdU2UbBt4Jr2eYhkvjsRWLt6M7dU5K0KAhk4OxnIuMiO07rKLz
	1kt6FNEP/u5KWOXD5JHNbVfI9UKqKSsxzk9z0jI1Z//LMCHdBgm+pR9iymk7YQuV/Ksdmehc66r
	/lZL6HGv4sts/oQDqqQRV/wOvtrtfVKOITGeyAJhxiT0OoDvqU244edS8+1JviY/ptUaRgDqPTs
	JRI2H7rn0VXExCqy128KvGm9vgf8e86I4K1x3gknwr2UorSuXLebRpT4Rd4P8xVuOf+TdiF8ZJS
	Cirz7RN5VuVWuNUb1/bdwIap5+2ImptkXWpgu3dUfJbgcQ2M1+ofv+LyWrYtk1Y15q9gu99ed1Z
	R2pBHlsKrwia1qtA12C6VqaR/fWiu3YQds6RVLDaD4mLPIm9RX4SE1qTye2KRFP1rb711BNirxR
	vg7rhiDQmAWTwRk5mexu9aaQc8lNyRRz7onxmLnjI8OwJyH5IrZxD/HcaYVV+9qtw==
X-Received: by 2002:a05:600c:4e91:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdbf11cab5mr28171825e9.16.1797782774562;
        Sun, 20 Dec 2026 08:06:14 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm117593885e9.13.2026.12.20.08.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:13 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:10 -0800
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
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <ayf88sLKTwsm7NuD@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <axrTVeU4vOf4hM33@gremlin>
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
In-Reply-To: <axrTVeU4vOf4hM33@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Andrew? :) I don't see anything on-list about this, so presumably an off-list
>request.

Yes, that one was off-list, sorry for the confusion.

>Can we not just have that change be part of this series?

Sure, I'll put the move back in for v5.

Thanks!

Chris
