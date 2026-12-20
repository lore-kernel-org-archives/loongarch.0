Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782787;
	b=T3L/4U0lg+G3/jXsc6Xw3gGlr67AvyHg7KPtJYfnQi+6YvoU7/afB0v9LGAFcws8Y7Tv
	 iPXq056ktP5DLd437dzBldAWylC8xBphxUazpc6O+sW0vOS/cY5qXHCIRtvK6YZst2Bg6
	 bL5zJbZ0mDQXpL+mkMFU5dZmSgLGC9iMqEHfYXlGDOea5EuxpUZKtx0FZtuanU43CBAlQ
	 4gDH5Ng4yzNDYM0paTez/+0a3oQaa2QTdWzqowV+j7XurL8aP9N+t/SElJBSra49EM3EC
	 Kz1iC0kpVSrfQcA8hj25CcGywA5Fw8p2fBW+OqI6Nwg/abU7rvVYpkFrG4CQHKdwNQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
	b=P7sr2AWqZ/yZAyFjN1I/m6G9IGCVwLvAHrMUHVy3XH+j1u6qixP/UEurPz+ZowZn07Xm
	 +IgbU05StEpyyTiJha0Z8x21Ui0vJCG9y9O2XiORqTggDYuhtzHEX3b+0QTFx/9+PNVhX
	 lRQr9iOAppzX+htTL1ij0ZGWeJoZwsv7ExvT090uRefazNaRq3SzmsOZOkPRni5lBpJEI
	 O8bSOOQJDP/6zIc4SA2Go7TZRk/WeHg5JH0Qk2Zv3HNQLksUmX17GhPIpJTtHdhAlWSaY
	 2ORyrvdP//xNHmyxXKa/fd8qgl2ijoFYJxYTzjfc8uaDeC0lH5dsLAFkTsMLS0RQEOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DBMiLdI0;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00BE606A33A
	for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 16:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00BE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DBMiLdI0
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso30030795e9.0
        for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782785; x=1798387585; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=DBMiLdI0NPOzwCy+jiWk9Mh8ilwvcnj0HNN00TAMp/mQ4RFnxsMzmbMRuFIdUOsRFK
         qcen2YTP3oNwk7yy2y4CQotRkf7H6zuuEn7ypV5Dl5oeVgKk5lCQwygjBulZ1J1+K0QH
         wyLqSX7JqVt2DCvV9jLswKd/Kyh8ntiRn2jNo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782785; x=1798387585;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=MmD4jcMi9y2C4GCq467aQev788VqXiGI3RsDjgv3b90sccvH+QCnLWp1itZqzNOtNL
         0Bww/O9Z+jr7/PT6sCdQUpqzh/BexF8GKpnbPQzx7R1omTgc18f7cGm3C1E4h+97qiNL
         CR96m0HPlJ6LDhYTg+7xX30sQKCFShfQEmTVsZfBXjmwNUz3ZOoT7++PVYB5+uzKITWz
         xNnqv4+uvG6wW7VsE4N8YDBcZMGQ/Hzv7u+JOoIqCp9S4ysZ1HbKar8Q5a1/6xjjqDTd
         Oa+ceQy4G7obO0C7yKtlTZK+pNCltk9Mm2I/0t35XkpLXMmlZD0giXhJAm7Js3jffCq7
         5C4A==
X-Forwarded-Encrypted: i=1; AL+hErFunxvLBrroTcV9TPeJYCYz8VxmBjQNH4Ml7qar3qisJlJGgsKm/h3uIaHV7DuJVH5BX4fiJjrTL94=@lists.linux.dev
X-Gm-Message-State: AB4q+uGM9Ot1dYw682aVnzjmn4hGqPol9kZz0d8CX0POnKTP8eXQdW1W
	j5uHPwH1DZ0E5noxMFkyq2hzXZDY6YIN/3rmy3sp+lDK/iPZIhNz6fLnyjMy4hpW7zk=
X-Gm-Gg: AZFdTZd324X5OV3W3GjEU+eg2+nM0tJQeaDlCFYDHmmtfrURxZkTmfuR9keVUfZZBKN
	lYySnUJDDFcC8TdWnqLS3yjwZxRCaL5lHvZjCp74AtffwyC07OgcZx6d1sychKN0P/IlxLIOBsK
	aDpYTi/LXD+4CB7EI8bDu7scimES3tDBMe+Kxr5I2YqZU8AeiI/DmQm4S/CePxUqklbO6zpEkfJ
	YS+DqaZ+S63G3xzvw03UTOTBHq0zzOY2gPo4/Yo3reI1bz0C0z+doQt+tA10Mrkp0p6BntX9ggF
	Y5W9Y7j1h80YWgHoyFEeXz+eE45p3P0nJLjhWY8rx2jGTAu4ioV3Pe8SabgkrVc9/TLr0cWQa0v
	e49hwkNM9g7Qiq9NSb80CzMXzebhwatAG+OH4S5EQ0joZTWMbBZPlMoTYGs0me0qQmXc1kUKLd2
	lKCCOQXGzjq5dR63FK0AQ8b7oE7/7PB9shIFqDgvpg6c+R1wsEIic9t4n/S0iXeCVCwwP020a7u
	NoTc16W/Ht4kVkzj4Iku7MKO/elXVu+EINJCfUcpZTiYYrMkDTbufhRGY2i9xgOE1tX1bS+DJbO
	0QDdBX66WQAUd8XLU3OM8SiwQLu3kotWOB1ZYSuMJ0WMUbM/cX5HM24g0Ib7EVwsoyU6ETY5rex
	VfI+FaCDlR7W1ouAmDZBuyDiWZnt2OMet0zn6tOWG4aAJV2K3A/nZPwuNSHAa4OrzlX9xbO1H/H
	w2GOxqyaVEdIlPNIqlT0jAa8+XVKH0XfcRgxD8xfVH0t/Uf0EQfJ590jnakrKHCAOZDuOV7OGJD
	9gLud63ImFFBAcByG2CX+yA63viM7ZvpH+CRc6rQ04=
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr80963235e9.8.1797782785006;
        Sun, 20 Dec 2026 08:06:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm86353205e9.2.2026.12.20.08.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:21 -0800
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
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <ayf8_bweOgjTTgUG@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
 <axrVWOMUjMfyyoLi@gremlin>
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
In-Reply-To: <axrVWOMUjMfyyoLi@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>Maybe worth saying instead that VM_SEALED_SYSMAP uses the legacy flags API
>and this patch avoid sthat?

That's much better, thanks.

>For x86 though,your series changes things, it removes the
>!CONFIG_CHECKPOINT_RESTORE conditional, which then makes this reachable
>dynamically via map_vdso_once(), and then you do have a problem.
>
>So you need to figure something out for this or reinstate the
>!CHECKPOINT_RESTORE requirement.

Good catch, thank you!

I'll put the dependency back in v5, so that those unwinds can still only
run when exec is failing anyway.

For the help text, I'll go back to the current wording about system
mappings and take out the part about passing the flag.
