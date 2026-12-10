Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871435;
	b=TxJZoVkd6wyP3zA8EIWX2dUVleq7q58DkC+zIuO2pP4EnlKbizTraNc77WrasZSfJiUd
	 6g6MBl+b9nWO8t7rr4Q/vKgWf0N1HotiTvCsqmeNJ0f9nPLZ6zIgioGN8axyhWDhmaPn7
	 R3x6PeRH+9BfW3KXKCLrMuLW1g9jnPA2/BObVdlmrHkF8PlaF11jKtleSCAu1B5AU9XjF
	 NRv4a2g69Vt7FhztUvfTuGuH1FKEv8n4Wri5q2XwBHumL+nnqFyHhFpoHrkKNdVy1SQf0
	 qBE1PyAutCImbVAlnSpfgUvvueJDU3xlRMQB8+PDdrjzZ7wjqzIblMciL9RWEGt8NpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
	b=bv+Q8V33JIS6AW/bt1s2bvh8ENykOs3lW3HeSx48xnnT7JavKpd9UPR8imEZjCapWPl6
	 JBj2jRGU/eP0OCsMDp/0ievptzDv8K//IK35rtQ87OoSmPpmyiW09ch6tE0LsUI+I3r3R
	 fKUB8Bia26+VGVIdgrr8/ts6mooVwdh6V69TcAG7SXbQ2huaYnEVx6pe0lOounMwCw5Jw
	 i5rrHW3rTwCqQo3j6CruD5IHnnfVnf6GDwiUzq3LA8z8lGksdWeox1GqZiglU4ePKMyJr
	 l80F2TFIBVEB0f/CVDXd9CuVw2aLIEw/PIVJXzbzud+YnpUMscoHjBJPTt1kbsrsimQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=J1aElPkw;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E63606A327
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 02:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E63606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=J1aElPkw
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b315dd057bso8540567b3.1
        for <loongarch@lists.linux.dev>; Wed, 09 Dec 2026 18:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796871434; x=1797476234; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=J1aElPkwohSjKmq5232TsXVwz9eV2vBhYeJhzf5LgghMA+4xyOFF+vUw4UsLiVEYLN
         0zP2P6NAzcMiYF8aYVvir1CuXKjMqdjhbltsULMPgE/KUVb08CfkuQRwl/kZEunt7bR0
         8bg5dUAERlGo/ZsYdawBVMSyIQ0PbzztEjU9A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871434; x=1797476234;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=C7NbEN6IwbwAEvaRi3HGxW7Z/0ghZUKqD4g2j6ZbXFBSD1Y6mAVQ6GCwG1lLilfPgQ
         8KXq7y5tTOpAK6anoAzqgvPCERVxtoNh39imrWk8ArUfKxj3AESmu9VIVj0D3NbOCkkE
         YGDYORk2HOr5+bW7tElKie1TBsX/tIkdJBjCc+ib4zuJg40EF9WUxcTFypcGBb47fHrm
         NuGzifKVn4dg7YhiD4dk6PZhdd0zBlxMmtimnDadzId2e6kyFBIx+F4ViDbbc+f4AWCG
         RIakLt9ryGsUsSQbsV/D6wjuYsYcQNKoI0VyGdrzel+V0+M4KqeuZSthOo3gvOQkcZNy
         8g9g==
X-Forwarded-Encrypted: i=1; AL+hErFkAgGEXA8suQLyoB5SAn0SCYRCSnK4s/MGZE83eMgjmS4zd1OAusa/CcgyCHj5bnc3HpJmheyJCqc=@lists.linux.dev
X-Gm-Message-State: APuU4Z8GVjgfwU6/uK29pEhRn9LTZ6b0cpj8LoOrsCeCr/n8Qot7K3Pa
	+httLlqgKhBSb8a5HgNNwQ8F3fpggPtDGs3qzN6TppmdySA8MzhVzOVRW0ml3az2Guk=
X-Gm-Gg: AZFdTZdcEzh9j6YDSzWDTlKad+p+032DS0rf4wzCBswGspoWKn6pzlk4B7hLaobjrvY
	X3Kke1ME56hpXdrZbAUArsLxKvBd6jvz/xxsWRRDGcZ7ntiAgMs5B3V7i4HIkL0HA6BCbWry5VJ
	YH3enq+9YWkdBml2YO7FA1dLTsG9txhSq7lu03d/4k0PIvUx8ezaWNYuBp7WPcgu8oaZN2yeFVw
	Pf44YFVGx7A0irukndv5KNN8TkJ8kyjkGSH4+kNSDHR4i3//ZhFLTJYqsp2By2bDUytG1YmYBDA
	TFz8GetDhPSnqq9IkQSugJWI9NkRO/KXTZXVW0w6hn7HURrUGHQIJRjM4QKTEh8ocUcFwY50Y1T
	iht3e23QFqAzG/9kSPmRzYqUYaThFS0pq8OxLXZf/h5NAj8DAHz01xnVlcDYc4hSAi/QNeeKbms
	OOZOEKeqjihOQ65ljbpY+VzgsCiiA+NeePpf8IsLxwT0cZuZ8LCeyocC+nKLhLamqZHkyFsxYwH
	0v5kDmSnLR/wzas7kvRkfLTcqWaT35pJnNn4UoC4tvvkLNBCjUz2ZWGv46JS4mcZa/S5Fq1eD0/
	0qbswq5k0c/UymkHTrf/AdFUHuQxbYBtf8H1LL9n8S6q8vcu9a2GlQxGmILh/TUxeq9FpUo3kEz
	3VLwozhk06JMY8mfuVM+VbPinNXYR1KMFw8bvH/VweScmDHApcc9DP9Y+NdNJEQyFM633P/BbJu
	fQIhpEeUvMSf0kDnbq7SErnw14nYxCo4/KJ0F0F5PjbylM9IZz/XV8ZIeN42rgk/6xWONe5YjOb
	h7tfjXMOrS/gb3mslhG
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr27603167b3.19.1796871434104;
        Wed, 09 Dec 2026 18:57:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73668b017sm18876757b3.21.2026.12.09.18.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:12 -0800 (PST)
Date: Wed, 09 Dec 2026 21:57:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Andrew Morton <akpm@linux-foundation.org>,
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
In-Reply-To: <20261209203133.6942f991@robin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
Message-ID: <axoVBuk0ugHqkcgv@chrisdown.name>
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

Steven Rostedt writes:
>Sashiko review! After it comes in, you just submit the next series to
>get the next update from Sashiko. :-p

Please don't give me ideas, I've only just promised Boris a week of good
behaviour!

Anyway I think I've found my first kata, and it mostly involves sitting on
my hands for a week and staying away from the send button :-P
