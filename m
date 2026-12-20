Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782789;
	b=loOMUp5DvSMTrRpRamSSwuFahsFYpk+QTMQg/o9A0lVaMM5MADEZ3r3XYzdLFhImjpGQ
	 jELnNuiscIsJGYNK3lj3plE7AJWWtHElox+ZNtxMrnhpDJeU6yXVu1kJNzA05Maxd8pwx
	 H2tWY518K0vp4D5j9ym0wQIm53pM1Nkszr02aR0GRhNP1ZRa026DNZsPyAKyg0Pz1HKuT
	 WtCivAvolFphI7ITkSvfawJg9DnyoBWdgBdBBLrHq1SKpfIvBi4Dg9Keo3LUnwC2FUbFz
	 11OvMb6VnEkVEAOtVyqkxCEyhHX7S6W644qiF+L7WGVXVVgX+0TBjUE+41DTgfkw6ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
	b=df5wSKYJcjWS7g1JombmyFstufnbB0sMyS6BC6IjqU5EIrZ2++Nf1ccqDQszsxvHK+w6
	 T4cTcCFnYryYQ+c0DE0+RMgu/KZz98ulbbgjapeh+gviH+UppY6daFS2jFD24farcLOgz
	 DTUFFRP/iJ1R0N29gs0+YTHl4mKjdBDHaPu8taIZoknkLvZjFDfBQShifG1MiSkH6oC/k
	 eZN48Yd7LnLfceTq6MYbTleavFYDHOKOhY9tOx9ES1RO3ZunK5kUDpBh1SA+f94tfh/1U
	 JHHD0PpkreH5ngpSdZ8v9SWeHNKg3Tcj4b0cNaUqQRYqkrKL7ZhFiZkyWI1OPStK8kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WGavYZjG;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C026606A680
	for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 16:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C026606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WGavYZjG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efce28383aso156514f8f.1
        for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 08:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782788; x=1798387588; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=WGavYZjG4T26DXYlked4tltKmRbyN693f8s07Wa1z4n7AXlWvLAsvE9Aa/LpLYTA0m
         DmlO9vNsNmfRac/I2gOwyTnPtHgUZMvxvQr8s26SkjFrspcG8623FLVaKNKmwhJiOV6U
         yXDq37p+wIauQz0poecTFgDojXrZMzwpooHWg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782788; x=1798387588;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=zZ8DVBlRS5C7JDBom8BxUchOxlHupBz7b/2nREkiXXSg4gRQCKyIMj6EticfU/fW09
         i2eDD/NizG96E6e0eB1V/7KQwv4t41ZyJZ9I3aOOv4zC3pJnSMtUhZF9ZUICtPt7mnm+
         GaRf4LWWxgVWWob52jZsvIr5eYvDjfRf3iYQWDSYfVlBM0wIiG2fOJbBIA1agoSNtLOk
         VL4K/xar5VucHgxe9I080MpBw3p7jMLYlrNY+mMEQbaccpcrVgRPjJk13hIfX6zgsRPx
         dKVvcJb/cORyrLq7+z7Y0f0DdH1E6aZp6Dcn135tLyCzkv1JBt6QHWMvldph5cjnl+S+
         tDUg==
X-Forwarded-Encrypted: i=1; AL+hErFeHLggRw3lx1M4zlqfWQi3N95QQ9qsHt8p6BXU8tIiHUdzbTW0pneZei/N6g0n/FUE6o2l0UlOrNg=@lists.linux.dev
X-Gm-Message-State: AB4q+uFsWF0E3jhgy4prPTGIQPVHrWIB1Oh222anPCr3Lz2MIbSEVvSp
	8JDak2pHmMiwZqcZMnCmk+h2He6nuLI5MxNpMRqpGVFEnjGCx5Di/sBcXYplK9/vZ1M=
X-Gm-Gg: AZFdTZcQPFU/v5j8PvDtNpCCh64WaCI8sLTXwbTVlYP9vLcLw7R+K8xAmKqWAi1irA2
	84BofPg1SLXBsB1dzQl8TIxIrG8IqrKDOrtlYBTKo0f6iXpXUt+e5fny49H8/VlJK6Ij+l9kRXH
	Hf5Wv6sShEziSZhkogZee2mBU/GDTIYV04QPQVrVPk2ReiQnTz3DhMp6NuYxD5p1GKwtGppkHiW
	iK/j1lmggaHFiJgUZQKXdqTVhdRNkeKwVKjV2Rv0RghO4wOmnAo3KhEh0mt9OB0/U0jw9Nyk3SA
	NiX4n1AQ8uhDa+deVyrH7ZyBuNNdAemZUwpvrYRyLDkYQINWe4Y0V3Axn87jQ4f7LMkjK6Ba2HH
	SFoMPY+dhUUVQvO5m6XL8MBjF/WNxo8OMUqk6ZQorcFmxSDTeOdSXS0W+9NaVuVM9+2yjjsbHL4
	PCyXDYZQTUeDrH3/dHBM78d2DscJbGWqg4zQszRkXDSsJvj60gA1YoCAO4axPi0RFmRW19w6aMb
	V/BbIN8u/SiqfEw8KHmi3jhrIF3ewx6xPQL4PAMDZWZp08JdNz4pKr+gR/Ude4SSCOq9zR2tCTE
	toJ1/CzKM3sK6gEe+NTOH1GWwTKPURqdP3fpSw5IYJQMZkwdwW3eUn5okSumIxZ9WBFbyaXT2kL
	BjBIp+pvHtwP9MuO24L0pMHN6lIk85A8tu4etXkd3aEy302qtpxHvRkreulpHcgzPOTxmAtvPSm
	fuaGOfwYyurt/rEasuERm4lePZxdWgoYlWi/qRZ7b52fW0r6RuTetRdbFwQ0TysqQHryOM0MfrI
	6yjejqraJly7sFV7YAlykRAONepqG9nmHPD+5h4PPptA16b0/ZCKtuOBTdNRB9w
X-Received: by 2002:adf:e014:0:20b0:4ec:6361:e484 with SMTP id ffacd0b85a97d-4eee1510bd3mr5950143f8f.25.1797782787899;
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2486205f8f.7.2026.12.20.08.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:24 -0800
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
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9AEhvYnzoRgAm@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <axrjE_5ZiEKI-twA@gremlin>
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
In-Reply-To: <axrjE_5ZiEKI-twA@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>So can we retain it, please :)

Sure, it will make a return in v5 then.

>You might want to also set !COMPILE_TEST to be explicit about this, though.

Sure, I'll add that as well.

Thanks!

Chris
