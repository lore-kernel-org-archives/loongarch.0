Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862787;
	b=iioryyn5eMglWK/X9JKaedbVIl03CwO1FlH2D/HZbAiUW7AiOtWI0fHbFckKLowpXzma
	 og9r27K790fls0RS0AavfcIQaOusNNypa4CwRdcygICGMeGc0y5n8UgeTDbiBR3sHFIpf
	 9f6CFGksj3SUz5vvyo1mxjGExwfgPo/X16VZP2RP/jCmYMAVhQtaZs84Av3qcqRHfuIsZ
	 1J8y9jINZhS2uroWZUl+EXz1YFrqoXD2ZsHyC77/o8npJU+MsaAcAd6c8n6EtEbK9bVi9
	 c9RCB2YHz2KTaVunsH07i5pjXXqxDKVDjb0vmLLhhtojLGU7ZYBOsB8A0TqPjXmKcaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
	b=FB5ceiiKKC1oJ/ZfDHgv7oK5YZDuJiMDA76ClSLsclyr5N/t2fhhebkFUmUo4OfSKn57
	 fpJiF2HUCyZ6kj2sKljxov8bjWeRY1CB6PW2Kezrfbpocuh5HdyUAJQd/KXzhsmCtcycv
	 iXqo2g/RYjqWYCVIW0eQpQ2IdpK03sllacOBxxL1nLqR56J2xf7TO316fbRA9OPu+s9f9
	 GsKeKRNprPPhGJ90q47pgUD9kYIG0zReFQDlUhYEnfjva90o9c7XDPwt5eNIgBET+CHgK
	 nWjuj1rMFje4w4G45eAjkOfuuR7NRwqW09mFgtrL8bp4vdr7tn8caoRXyRIR9/rlNZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="lq//VCsa";
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF90606A686
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 00:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF90606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lq//VCsa
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67da3d03263so1536607d50.1
        for <loongarch@lists.linux.dev>; Wed, 09 Dec 2026 16:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862786; x=1797467586; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=lq//VCsauiouP2amVvbsPgVAPDPgHy7Riq0ajk7tk9b0pUsU/9Lxh+J7SrM+4VQZFk
         T06dToW3GpWe5sZKIbItkN+8zYAszfPnjZWI9WhuW/bF+n7GgfbOwn6/zWnTuKBFjT9l
         jXQ2sJAgNzl4vZAwPPT+79JvRL9KtFLMJapkQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862786; x=1797467586;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=gsJ+mK5mcAPkWVsCgtkJUkluD6NYCRl9eAq9AuO2YkFHL4g8f7JSt5cOZ6ueMegEWc
         c6lR1x7EUxJyPdLxUfGo3OVaMXbJIruqoshcpl3mLkgTXDus/cSEMyUAMJKrfWuzx30s
         k59V446H0qGP0e7YPR2ycOaCk6dkg4AI/mjMDAKbIPXbptm/nscj3A6W8AVw5nhk8rUR
         NLJfG3GuapoLErY80nzOR/4AkPQpqLywl1dxMSQrvNDHFJ1yAf54hZ0+wSm9X1n2PP3q
         0IeN1/dMzaRxliyxF9qYxyMKs5zQJrKpQJb2ix/xEG28nJfKDb69/iGh6hmQOIqLYBQL
         C7Lg==
X-Forwarded-Encrypted: i=1; AL+hErHwl8izyhtQFHF55VqIdZ6QPxy5YLlwKQQevvaCbmUWi07QKKKX6hVFW1bIe5ArIQcNCpvaqO/Lp0E=@lists.linux.dev
X-Gm-Message-State: APuU4Z8QBIxnz0HEQM+mgUnScuwWDS/QGiTTHu7lk6BP00sDYAnUG8nM
	yzLD25t/Dj4Dp9gkZ1gbrlx5vD8kqCr0woytODan1V9kFUUxNoUTnaV/0bEjNdrncMA=
X-Gm-Gg: AZFdTZeCUofiesa1kUCVxmPi0U6fO48NKor5C0/n1wkSTiEZlvxfN4KQMvhEx9wX6QR
	7Z/pDgNbH8Un7LiTJuPH8LLSaR+QXA7UoTlFccUkJTf6kT4vpwE5cvqg3su4v/AhZTKLG2MoEoq
	SK2lvW1P1sej96Z+ovYzt2Cy69DDO1xMsfRGlpSSMlnGiFN3zSphr1m5nHKwo7oDhi4JZn9XSGp
	sYTd5xNH/iSebwwOGvrbVUpCnAr3J/w1GQDsnpYVH+8965mBClyqqLrmXyV3LYOQpjHCWap/S8n
	H0PF5lQd056RJ7cjEXALOp3ZtWLAkEwaOgAIcmzf+THkae18LBcVtkMNYflD6GuRucXVRaVnC2o
	S7XTHbCwQaipaifyJgR5j2ni1jshlHmjpdH8hY39uvreifv8sZeLJHMAc6552BDyIG4wpRH9vzR
	9v+9H6i1GyC7dgQrnrMpOTWmR2HCn5hQbxB9G+RV5H2LU7bMEHkc8VDJ4187xqlas0iW2DZhXzq
	2hwilnpgrxc9CgVre7YQ6prAM9npklWHX71u0o1lAt1jYvgzzfXUnX0z1xI3eTrpuKkkEorVwlx
	RjmDyrVukMBauwMOnLf/B1aSf2oZ6XZ2zZd2mu/u6yu/h/xnshQrZQfYCwHUqSKqPcFpCoJgRRr
	OWGbFMYF3YcIk0mi2gKrUDCEi+f5134S5O2MOh8igKQ78v2bJomnagzcAYZIE+BI+ueF265e3wm
	aO84PuvaJcayaItm2JgqL/+WP0G/QPgdmqCWFbizgDVDK3Z3J1J8fgnxTErsQ6IeYGCbq7zq3SG
	qbYtyTp/mdqZPQA4A0=
X-Received: by 2002:a05:690e:1449:b0:67e:4603:e7c3 with SMTP id 956f58d0204a3-6802d973661mr1950151d50.3.1796862785698;
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ae766sm17445497b3.24.2026.12.09.16.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:02 -0500
From: Chris Down <chris@chrisdown.name>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>,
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
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
Message-ID: <axnzPnc58rkIiXyN@chrisdown.name>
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

Hi Oleg,

Oleg Nesterov writes:
>Well, lets remove the 2nd WARN_ON() then? Rather than add a
>not-immediately-clear VMA_SEALED_BIT check.

Sure, that's simpler. I'll do that in v4.

Thanks!

Chris
