Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797690403;
	b=rNMHAAvM7X/P7fXI8FNKLUvG6UkzNWi6nYApo+TETLfDZ+iNMkvn70qz/Js6h+Iy6HoZ
	 65ymCRBP4HLoAKjY82dzgJLqmRQPxY3S38eE4Wqn4lbj6sqcz3cIuGM3iRNYFbDGcU4uG
	 LiLC+CY49AscF87FfmzOJnnOOf8ScLOPuLsQo+QVYQx88sKr2kfPyO4hYKuC1Ma6cXz5K
	 UZ6DrMtjiVYhFINkhnHLHFGn8YP9lO38VNo6XeycQRwaFD/E1cRuX3epMh/BTJPW6vvRI
	 3fl5NS0kCR/qxFUjBSfSzBnHNfhwXUDqv888QNG9SghAr3bYCkpKJgZVh2ZkJoYDznw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
	b=k47YLRO1vyEDf82h3x0I7eO9oqauaXH+yfLO5NZMKv95HFoPnwzh2MrwA9J9RTanLXpg
	 8C4MzdOAjZauW3iqZEZz3Ztrws+ytLesP/mNww0AoTReQ04qk1FSOZhsS1CCI7jv0QVkH
	 5v5eRYvpv6Taxp+zVFJ9M4LLxGtd6rPvgMzTIry48xRJYyohTwA3Ys38PUMeP/vmcpcN4
	 TRmZkow5j4L1FcwhVZhzdXuwuQT6qVzQl/ur83kz+0eZmcEatg77w7UB5C/qlcuBl5jgO
	 WrlZgN3PwEtc6K4gmV5eUrXUZoaLRjc5sv1Ad1Bt90Gi9yA8NKdQXXbzYy6DzsHOV1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVXr0S7U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9A3606A334
	for <loongarch@lists.linux.dev>; Sat, 19 Dec 2026 14:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9A3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVXr0S7U
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-48eee44b908so1787779fac.1
        for <loongarch@lists.linux.dev>; Sat, 19 Dec 2026 06:26:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797690402; cv=none;
        d=google.com; s=arc-20260327;
        b=KnUs3WUcbmBiB8LDFqkblQRZna7Yfo2v+O+dVNmj/UMBJskibbLjv1CUpuYgI7AF1h
         YrHeURbqO7EKP18ffdK7zyBw4VDr7YwpfR5kEgtdsqKrZhIYejGKU52GsyZpB/FbUohz
         YCEzU/yjYziD+P9Q6TMr7fGuAk14eNqo4WruIfo8W4Iv7HIvl8j7U2jOpYjLyDagF8Y4
         KGaSbOHmVWkfq23ORuYoiSOmCBRHwIJlnNQICwaZ3+XWLHjs+BtVDTubu5cgo5tvzLpi
         Tq4Ta11vAnt1NrXH2HltKctjVwWvsE+GPBcYgS7gCSMaVjC41V53k/Jo+fS1ekUVf9Jg
         FR1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        fh=/n81n2xY69P09wiybY/I/jruLh6IFVV3S5Th4HQdEyI=;
        b=BF/efmdK6T1wfEe0fu2Q8L0v+iRrUqKHSlzjB4QNc7QE4vaK8fixP7DkYzxq3bITYe
         eStkl7MIAKcN+m0dQ+o3XVQe7T0/m/GMilkR+AeraiNAE7ru5sel9Ie1c6sMooyWQWy2
         yDQzz72JwosLEoZF0qxE+EGmpDS1ZrdgzjmK79LV7UDxSGmFxo+dRRZcjIlx7iHZl3M7
         BJgC6/5lbiKmBZbch+5A4hTelzjJciqKyja+hUvfCDsVygh+FHWdij5iOdCHzRreH5uV
         TCtj31T8nuH2Ze5BaowZi38V2Lqq/SH2rYJdhiADc8IEsjncHj60j6QVk12ueN6IKiCH
         UbcQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690402; x=1798295202; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=MVXr0S7UIgLd06dSsbjwaocFMO0mnuKwCzNITlcIvnPdfbyZDemPGnaVHtt3Iqv2cO
         N6Av7qDPdgZQwzbe9koeG3dgW7ySs+5TSmcZvIL/Ju9xOHqCI19IJPI1G8J/dKUPcyaZ
         2AnSAP42p4A86Q4RfMMrQmG3L3NlRZuzXmbqgfpXqFgAnR3NO/hielstQypkY3a6uJdq
         7oNhFIcxuZ6dm2lK+Wxai9NeCKoZESg3p/ne+WYKFcAgCkq4PB5EBIx33xwuE7eCW4Mr
         p8z1N/iNGtH6WdyhTLEk8daCtQkwPPqkzpFm/uy9+S3JFT92hPnkM60BrLmnWnRD1fw8
         j9Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690402; x=1798295202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=EK0lnIO4j/7XEQXxSOhYoMN9i9o0Z1DjOcg03HriDTbRYWdtGEvK6XQiTql2Am0hbf
         1tE/8fkQuFnbCv3Oyp0kaFO2QBtB3FxzDNfhAWtQsSXmhw47gHYDWDNsQoTu3zw43hFl
         J7/vtswnIrzh2VWfy4Thv4FZdf83oq/KRm9Nnvw8Kg2T07bnZoCK893E4qQdgL5ADumV
         VrKTrYEEvhX1pa6NNQD1TBJEmPleuEysbL2zg+3ldxb2/uzC+U90zzraVaCCQCl/FKcC
         ZNBiCJgz9OTLk7iUxtF8+Nd4zar59ebyEAe9wJ1o65YHUWgF4aX0cJZ1qebDBRH1t1dq
         u5fQ==
X-Forwarded-Encrypted: i=1; AL+hErFjbJTYOmBdQk5+flnflvW5o8LjrVqPuvOBonSheyR6ImeoOe9aEDR3X0KSvEWI1rkok5BtWp6ZGmw=@lists.linux.dev
X-Gm-Message-State: AB4q+uH9ScASi/3Irt0q36eZwLnId63fMY7yzi+OsGtbWW8Fe7jBfp/c
	kkXRT1szMMzwYXo8vadOwaRzfxqUwwwdiif5esvOFvKQ6LDJILkdNlarXnVRdg4fWq1dgQlsod1
	tGAUiMLLHrU50Qs2GB0zmbvlqc/MJE4o=
X-Gm-Gg: AZFdTZewvSsDZhcldmkbsKuIeJXznZEZIq6qfZqNxZGunExqOXE6WpLhYLF0LbuBDv+
	68mxMfFedw6DzBR5iqKNhpQBPovzUJEdMNdHF6ki66C2WXKHffOANdLsdKVm+bVmJzGOCu92GxF
	Sppl3MxHtQGre/O9ShFHh66HS14dnxC90DtVm9yZW1I7kmVDs5dpwP73fZvi3DM8PXfaMnmvdhT
	h5oFi5QRH/KEFXyGfftJzib3S6xcqDeH8I+gWiSGWj7qSIicJzXPhwXokAXH+53zB31Dv697Xq+
	PiwvKLmqKzpu7XO4RRkOEbkA94t6nMJdWHIe3xfkH1YOy/0wBn2CDC4kG6SLJu8we0p+AeHbP09
	EEfZoKSYp/LVZaiqBlOnsqe/VKcdePLAqm/9UMbnoIGFCOuI8VtPsX/bDiqqu
X-Received: by 2002:a05:6809:20c:20b0:57e:78df:c210 with SMTP id
 5614622812f47-585429f24b7mr1014810b6e.29.1797690402145; Sat, 19 Dec 2026
 06:26:42 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1796862702.git.chris@chrisdown.name> <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
In-Reply-To: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
From: Andrei Vagin <avagin@gmail.com>
Date: Sat, 19 Dec 2026 06:26:27 -0800
X-Gm-Features: Aa3M54oF53VOT94qogUKbY8b1PyMaclSa4TflS0HHn0lBwsuB_TVCv24L1K6SAs
Message-ID: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Kees Cook <kees@kernel.org>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-mm@kvack.org, linux-hardening@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:33=E2=80=AFPM Chris Down <chris@chrisdown.name> wr=
ote:
>
> CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
> as the vDSO, when they are created. These are read-only or execute-only
> mappings which every process trusts, so sealing them means that a memory
> corruption bug which can pass a bad pointer to mprotect(), mremap() or
> munmap() can't be used to make them writable, or to move or replace
> them.
>
> However, sealing can only be chosen at build time, and it breaks
> software which moves or modifies these mappings. This is not ideal,
> since hosts which want sealing and hosts which run such software then
> can't share a kernel.
>
> For example, at Meta, we build sealing into the kernel for our VM hosts,
> and we'd like it on as much of the rest of the fleet as possible. The
> problem is that the rest of the fleet also runs things which it breaks.
> As one example among many, Reverie (which our deterministic execution
> tool, Hermit, is built on) patches the vDSO of the processes it traces
> by injecting an mprotect() [0]. So right now the hosts which want
> sealing need their own kernel image, and this option is one of the
> things which forces that.
>
> So, to improve this, let's add no_mseal_sys_mappings. That way one
> kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy, keep sealing o=
n
> by default, and turn it off only on the hosts which need it. Kernels
> built without the option are unchanged.
>
> Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
> no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
> default and already documents that it breaks CRIU, so let's drop the
> dependency. For the same reason, the documentation no longer needs to
> say that it can't be enabled universally.

If CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy defaults to enabled at boot (with only
an opt-out via no_mseal_sys_mappings), major distributions will not be
able to enable it in their kernels, because they can't break existing
userspace tools (CRIU, gVisor, UML, rr, etc.).

I think you need to add another config option to specify whether sysmap
sealing is enabled or disabled by default. The default value of this
option should be 'n'. In that case, we could even change the default for
CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.

no_mseal_sys_mapping should be converted to a boolean option
mseal_sys_mapping=3D[yn].

Thanks,
Andrei
