Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854808;
	b=VMx5VSLx30iPQUviY8NWbOBow7v8tToR/mqMwXCvn835+ZlrYvHz62mOpTrsd5oaVZoX
	 7MEKmpBM+Huwpk+n639iqAqJZST+31l3rTAQofY9YaHt/+G1/R+4aweu2SMvlyi+RT/YY
	 bvX0YdkAZLzNwrcwtAhZjAe+JA2qkuHee9rJPUTLg2o8WLDFxej3jeVPUJdlndbChY1CE
	 pauGhDqtHLvfgqMytzJMIzZhlDYVfKX8CgSnTFK4Z62VvGkXgCWuPetp4q9A2Af6r3CGG
	 dk7ERM3MFzzxwc7k1Sp3QrSW3PhyAV6p9nm1nGRNed2cIn5cbuz1d9NlGURgVKKH+Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
	b=POVZ41BiTfOZAubCEd2lFw+8hjiA5UJao+8R220lxGm05d5GxTzXBclTTtd20oC4BbOR
	 SenzQsmJYgpGr8+TNuUkUkMrik/YTFV2aDgFxT1vvFwDJOf5oz090tParlvJ5usu9i+yT
	 Jj6L3+SVz5t6vZ4HAuFVkQHt2h0+srk6QR6UHqx4LcmcYUySF4h/hWEeDjfFWY8ZbZAs/
	 8Cqi/gGsLWSn/of9QWM4wOZuXlpPgqlH97MjtLqbhKvhQc7O1P+QO477uKeGnl3KUBDZ3
	 tOGJQXJcClaDYC9uyX8y1bl/ThYsAHenPgRZdDASFgKifgQaqkfnzJS5sHTl5l9uTcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1Jv2dET;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017E0606A31D
	for <loongarch@lists.linux.dev>; Wed,  9 Dec 2026 22:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1Jv2dET
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1208646f8f.3
        for <loongarch@lists.linux.dev>; Wed, 09 Dec 2026 14:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854806; x=1797459606; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=E1Jv2dETYfNuvYFGmlWhAI3zQqSE9TU7rB0CHRVkjrignoOAIuNNq1zHOPBFuflTUr
         94DdiyphfDknww8PHypqBVo4CMLc4PhSK5mYaNqivpKLlKztd/a3p7K1Z7P53MSHbWMa
         Bi7FoHK2GlHdJwOsicboLBr8n1/vmf4qgMyhngIRQkEcZImUx1xJezxqlEKtrwjllG2t
         N+S810hvw/RdbWLIhGgfvZwMMm7pUb6vqGIwzPpwdxYBoYXVRLzS1PybG5vsWSPkhnp0
         F6Mmt9P6TuBt/IP55Z9jMyO7DkIobqgRbMCIKWwj4Fhr7BzD8uGZGsM4JZ19GWqo5KAC
         9bYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854806; x=1797459606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=uWh/NDjZXqa3dpWx7fcZynfa92m4z6joPesdrMs4GszSSUh39/b9xfdUYeyCpuVMZV
         z3lYOaAsIbvz/gJwu4rpThSxw3ZhgQSMjA1fBQx1etaYBXUJ1KfV0J9vG6bXokPsNhhe
         SWRlapDDvhC9EnnguN3/n+Jtb0ziYljv0cBGVoGEo5c8sbLzmrxzmRw5jQshh9XeR/UG
         pMrW3KiasoO07yISAdFBJkn08T9Y622gTbs4HrrvwosATxhlCb2zVv/ZndcbYtxNqetv
         CmbJSDEimB1cAMBcGz9ZowxawvJa/QeZRvYebU+UO+xvOmfAuGY+eH0Y9rBtQ4mY1XFq
         lcdA==
X-Forwarded-Encrypted: i=1; AL+hErElNtIPecVhks1dzLoNxJzkg837M8Z6X+dsTBq9604VyNqaJYDLTkNF6Fb5Rhb3NVAUyCRlaOe1Q2A=@lists.linux.dev
X-Gm-Message-State: AB4q+uHS5BNPm0VvI3cK53sUaRv2mwxT3G3lFXU6ctti3Ars26OUj/9d
	ZfPsliD5bK+SgoJTQXEktKg7CMLDl5ZlzWx221QGFeHCqDHPcA+DbdLp
X-Gm-Gg: AZFdTZfv0qGpynUmInYgsg59zCRjLUVeP0fFp2NCGAWIXj99XIir0NZ71lrz5pPC/fY
	bPyi7svIvBlsb0/lfKHmSWJBSMiO/0erU7hR7gpp+8TNckfeu1DB7aHPI0zdXBqig3eFB+qEYRo
	hUs34E0IAwc1MbvylPrUs1bLk9VPrzoeypW/Mm7t1ep7Opb90S3vOtu7k6BtGSQfrHQSnVrqxRQ
	MvYfYz1vNwn+MAjKat+xJ9sSa9TrcE3mZuvcfwHTvD4HlJYmdcrY3sE0KayLTsaDu7CJIjTX0LG
	Q8MjJNEZWErcWbOF7q2Nh6GQqCYw6OoQvU9q4lQdZamGcSl6VU7h6CG/TxH7QcSy1AciwKqJppg
	U+9P58QOgCcK5JbYedk32IYPhTO0N0zOYNCGiFZ5ZyXBR8+f/4B9iUf5Ww7/r1HPYmUlpo7pZdK
	bjHpZrZgTkvlrnloclTVytVvGF+7VZQWkdjn6keiwVDNMpxMotu6Kb1YNNPK3oyc7GKu1tE44CK
	xdQ1+TsovknaUfYthzaui5SDWneb9nFZ7DLGpEfIO/LIYvKUisaglAa3aNSa6b8piEhjzX35zfr
	qeWoH2YuR4Ya5/8=
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr7144730f8f.39.1796854806134;
        Wed, 09 Dec 2026 14:20:06 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm9583218f8f.46.2026.12.09.14.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:20:05 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 9 Dec 2026 23:20:02 +0100
To: Oleg Nesterov <oleg@redhat.com>
Cc: Chris Down <chris@chrisdown.name>,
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
	Shuah Khan <shuah@kernel.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
Message-ID: <axnUEjw0j4mLts1a@krava>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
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
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>

On Tue, Dec 08, 2026 at 02:25:26PM +0100, Oleg Nesterov wrote:
> On 12/07, Chris Down wrote:
> >
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> 
> Well, lets remove the 2nd WARN_ON() then? Rather than add a
> not-immediately-clear VMA_SEALED_BIT check.

+1 the 2nd warn seems useless anyway

thanks,
jirka

> 
> Oleg.
> 
> --- x/arch/x86/kernel/uprobes.c
> +++ x/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct
> 		return PTR_ERR(tramp);
> 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> 	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> 	return ret;
>  }
> 
> 
