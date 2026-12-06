Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.208.246.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796539943;
	b=Hbhjw/y1kLgxPiRW3RtMo5RUTR8J4BeGi7satg+yhbG8F50FbY5U61f6BmOE180ajOS1
	 KJZG9injboZ8CSkwDnUSQqnAKgXhOIG1IA6Dq85Mc/gEVNAdOa6uv7yJ/xYbkYvGURsKM
	 adzaFAbkAqpagAU+wt9dcIecFnaLQ2xkOnkQE+X5RuvYNudu8LwTJCXAtnQ8IU8MyrdDg
	 ahTKLHTdGRY5KxzYPYBdpoDZQnmbHyEqhRuoA1CKBcaEwzSGEf/+PRCaifzF6foitvllW
	 bRYWK1Bd1BcKxMtHNCBGL/ttTvjIBg2P4yE27sxbQFuAODh3cdqsCFaax8ZVPw4svcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796539943;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=U9A4utJeRSiAfHIMEJa1qrmM6DiDNqX38lKaZjjBC3s=;
	b=qh5NS0BXpTCUWqu24NkyIsV1VF8Y+xZ/gLRD8gtgz5kLg4T0Y6njClBLxjDyXnFlS5V/
	 iG8JbRgDgn/mghm5+iopg5QhJ1CFrv05C2Rjz918GBlv4vv1/TE9/vsw+guVAxa3NtNu5
	 r3S75GCoqMtfxkj420UO7RbDgB1qw/bPNk4l8KkolA2SVdIFW0Wayu8pI0tjBlCpUbJ34
	 YIzVZ3X6+KJxbRuoC/JudC6bOL8asUUKtdtl+v/CXed4QU3LDB9d12FssTVj2LlOCxs9X
	 ZLhaFVsNbm5xOaPnOjtij+9JJW4RE47R1s8GGwyCQFTwG14GQkwU8MLaYLWSecFIYjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xry111.site;
	spf=pass smtp.mailfrom=xry111.site;
	dkim=pass header.d=xry111.site header.i=@xry111.site header.a=rsa-sha256 header.s=default header.b=EuHAvh1O;
	arc=none smtp.remote-ip=89.208.246.23
Received: from xry111.site (xry111.site [89.208.246.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94D4606A31F
	for <loongarch@lists.linux.dev>; Sun,  6 Dec 2026 06:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A94D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xry111.site
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xry111.site
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xry111.site header.i=@xry111.site header.a=rsa-sha256 header.s=default header.b=EuHAvh1O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xry111.site;
	s=default; t=1796539936;
	bh=U9A4utJeRSiAfHIMEJa1qrmM6DiDNqX38lKaZjjBC3s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=EuHAvh1OyIk5j/62MVYF/tc3ZLHCA88yvzvpRzNmucQWwtLGjGIEqbzk1XK7hnWjg
	 2bXkpoMbacxEtP27gI+DebcUKBNQVH8Vb9vEBjhVuOLw/1zi5rv+K6Exs75bv2aQ20
	 TbXWh+rxqGrEMXqbs6l61/SHqrYaN/4hJM8kyi8Y=
Received: from [IPv6:2408:824e:f07:fc0:1509:e891:d4ba:c559] (unknown [IPv6:2408:824e:f07:fc0:1509:e891:d4ba:c559])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (secp384r1) server-digest SHA384)
	(Client did not present a certificate)
	(Authenticated sender: xry111@xry111.site)
	by xry111.site (Postfix) with ESMTPSA id 1630E65EC3;
	Sun,  6 Dec 2026 01:52:13 -0500 (EST)
Message-ID: <ebfb59235c3d8ceea0e09617d582039fcd655677.camel@xry111.site>
Subject: Re: [PATCH RFC] LoongArch: Enable HAVE_EFFICIENT_UNALIGNED_ACCESS
 by default
From: Xi Ruoyao <xry111@xry111.site>
To: Tiezhu Yang <yangtiezhu@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sun, 06 Dec 2026 14:52:01 +0800
In-Reply-To: <20261205100121.3605-1-yangtiezhu@loongson.cn>
References: <20261205100121.3605-1-yangtiezhu@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-05 at 18:01 +0800, Tiezhu Yang wrote:
> Currently, CONFIG_ARCH_STRICT_ALIGN is enabled by default in Kconfig
> to prevent unaligned memory accesses on certain LoongArch processors
> without hardware support (such as Loongson-2K0300/2K0500/2K1000).
>=20
> However, all Loongson-3 series processors and some newer Loongson-2K
> processors (Loongson-2K2000/2K3000) natively support unaligned access
> in hardware. Thus, keeping -mstrict-align enabled by default degrades
> performance and increases code size on mainstream hardware.
>=20
> Moreover, when ARCH_STRICT_ALIGN is disabled, unaligned.o is not built
> and software emulation is compiled out. As a result, a single generic
> kernel image built without ARCH_STRICT_ALIGN cannot run on processors
> without hardware unaligned access support.
>=20
> Enable HAVE_EFFICIENT_UNALIGNED_ACCESS by default through disabling
> CONFIG_ARCH_STRICT_ALIGN by default so that modern LoongArch systems
> can fully benefit from hardware unaligned access, allowing subsystems
> such as networking, bpf, and cryptography to perform direct word-size
> unaligned loads/stores instead of falling back to slow byte-by-byte
> accesses or extra alignment padding.
>=20
> To preserve compatibility so that a single generic kernel image can
> still run on certain processors without hardware UAL support, keep
> software unaligned access emulation always available as a fallback
> (while hot paths like memcpy/memset/copy_user already dynamically
> switch via ALTERNATIVE based on CPU_FEATURE_UAL).

IMO it's easier to just move CONFIG_ARCH_STRICT_ALIGN out of
CONFIG_EXPERT and let the distro maintainer to decide (based on if they
are building a desktop/server distro or a embedded distro).

The desktop/server distros already cannot run on the embedded processors
like 2K0300/2K0500 because the uses of LSX and there's no way to salvage
it.  So it does not make sense to be so idealistic and attempt to use
one kernel image for both desktop/server and embedded.

--=20
Xi Ruoyao <xry111@xry111.site>
