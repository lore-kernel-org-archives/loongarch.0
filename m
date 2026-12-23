Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030571;
	b=pt9Zb2jpkbnHz/NOmGgLwTmZ8GE/VDEnr52TO4PfzsvBYxMGHgzvXBYvZcRKFzr+xN57
	 qkDMaTDLvk1TAm0CkO3TH2JRkrth5TpIGxtEUxg0RafSVQ0LHHiwgPbjoiHfUjqnf5IkM
	 PNcXKB6vURZMkNTInZubnzBxSXZOp6dGNdOc54HuV37yym/aolT37CzbZ3kvYgL/GeJg6
	 BtDWZNzKrWlx4qVxx8ZgXGTRn63Ik15u4ASmnZ2ug93EW+Q7CpTmJl+zJrTHSPlZZ3yEr
	 VooqzyFMlKdNtMhUQY3n7aAjLO9Q+p4v6nwh3oZvvD43d0SSRL/cCfIc/pFYjgj9PvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030571;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rJZyVTXnbIri+RiVP9M9NpV2Ht7g6uyY0K9Xgf0BOeY=;
	b=sQvCGaN1NrGh18LHg9XSZewhP2SAyOfFtlj/PKC6ewynMAR/dreVgAMW1Fo1syOszPnk
	 d9QWTJ7bnZbdUTMIBo3Wc2NyrCb3CZMz6ofSADMnuKcz7guV4qkoJfO0qXkjWkRpA3Ey1
	 7mf6K6HXf+HguSRCNt679FACM7mqcZIeQBl1e76gd/Toz5C8GJbGSpIjo4C1e4/ky2+ga
	 lt/Vm7NKIpAma+uoqgHI44yOXrS/kMdtiQH4NPB/lkkzMIq6k2103BBoY6j0SgaPjO+jY
	 JuMTOudzZs940/NJyldDVUrp7Se6oi3crc77N0ZIbGQVjTR4s1BPWUu28XKTSnHqOhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ik3hGY5G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12163606A337
	for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 12:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ik3hGY5G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A37B41F008B0
	for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 12:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030570;
	bh=rJZyVTXnbIri+RiVP9M9NpV2Ht7g6uyY0K9Xgf0BOeY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ik3hGY5GMc4rrMlHCYxEyXFwyvb0rTBzywITgJECiUFIi37GSEG6imRCmNUWKTnfs
	 E8QImPoRhq7zAH59wQ/nV41myLG/0LbOa4jXO1h9dyolqFFUSaYe0T9GNQjxAB7Nwy
	 S+mpMqZWhtWpDWbeIDBTWRBsp1isc3dtAJ9WLK6GL1KW8AD28jl6Ev+xubYYkxNE7k
	 9Bjnkb6cPGcb0i62MwOBm5PEqdKb2CPY2FyBxwx9wdK2MpjdQ3K0aW25YhPR7vUy2Z
	 FKIzUQ1Fw6vycpJJClHjT+Y4gJSmjs4QGInJUAHTbEu1P/5dFfoYyJEg+em1rrZQIY
	 y9t4tp0FGJyYA==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598e3634b5so346983166b.1
        for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 04:56:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHD5sVdK/c3/jXN5DE6XmIl7A6fXYad2bMbWt261/qU8FI0h5tscDBAFQd3hl41ChjXRPe5O/0dOCE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFAiBs53D2ALpyOSHMGO4beXUEn+p/RzWxDrYwWjspUvut3nRCw
	o5gkKWdYvgeU7vsAivft2cSVfWFk/ldl2wQft3iWNbOsaJZyJ1QcPWrWLyInVZ1RmghdKvNLcP+
	osxXAvk+rZcimO8ZP4EV3N6wcwFQVKHM=
X-Received: by 2002:a17:907:7baa:b0:c56:4f24:7459 with SMTP id
 a640c23a62f3a-c59ea80ec90mr374237966b.25.1798030569362; Wed, 23 Dec 2026
 04:56:09 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179785665394.729657.6241991645911330128@otcaix.iscas.ac.cn>
In-Reply-To: <179785665394.729657.6241991645911330128@otcaix.iscas.ac.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Wed, 23 Dec 2026 20:55:57 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6PwqJRmDaWzVVYPXP4sEaE4+wxQ-BB880o-73VzY5CSw@mail.gmail.com>
X-Gm-Features: Aa3M54oRLayrtWvRpr8rsCCVTOQlOY7NSJkSyq-514xdRY3XGPPNxavx_CGl9dU
Message-ID: <CAAhV-H6PwqJRmDaWzVVYPXP4sEaE4+wxQ-BB880o-73VzY5CSw@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: add "memory" clobber to local_flush_icache_{all,range}()
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.

Huacai

On Mon, Dec 21, 2026 at 8:38=E2=80=AFPM wangyang <wangyang25@otcaix.iscas.a=
c.cn> wrote:
>
> local_flush_icache_all() and local_flush_icache_range() in
> arch/loongarch/include/asm/cacheflush.h:40-48 emit
> `asm volatile ("ibar\t0\n"::);` without a "memory" clobber.
>
> Because these are static inline helpers called directly after code
> stores (e.g. memcpy() in arch/loongarch/kernel/traps.c:1189-1190),
> omitting "memory" allows the compiler to reorder preceding stores
> past the instruction barrier.
>
> Add "memory" to the clobber list of both inline helpers.
>
> Not build- or runtime-tested on LoongArch hardware (patch context
> verified against current mainline).
>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---
> diff --git a/arch/loongarch/include/asm/cacheflush.h b/arch/loongarch/inc=
lude/asm/cacheflush.h
> --- a/arch/loongarch/include/asm/cacheflush.h
> +++ b/arch/loongarch/include/asm/cacheflush.h
> @@ -39,12 +39,12 @@
>   */
>  static inline void local_flush_icache_all(void)
>  {
> -       asm volatile ("ibar\t0\n"::);
> +       asm volatile ("ibar\t0\n" : : : "memory");
>  }
>
>  static inline void local_flush_icache_range(unsigned long start, unsigne=
d long end)
>  {
> -       asm volatile ("ibar\t0\n"::);
> +       asm volatile ("ibar\t0\n" : : : "memory");
>  }
>
>  #define flush_icache_all       local_flush_icache_all
>
>
