Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693466;
	b=DQjzjlmsPpqq+UuW4qp91LCp4oqHgxRLVQSD4CNAEK9x5DXlcIVYLNxachUyTZv+8iw2
	 4tqUESIeIGQEB60jSC15sjZqegE6SbadongwhURQdGjDGdb1ts/HoCGhHxsgl/qCxFskL
	 R2UdXFCYDIxGMlEQTY5fTLsvfE9WCb2OxRjdVJK78NTiPdjE0junWkGkIlTNi0hQdvFTy
	 1L8N0PceqGPN9AbT1G8YfsNnY+SEiP/Y6aMx2RodAnlbiBkZWUmgVx3UMwxeMQz6IhRVX
	 UtWT+jvN5uaOVwb0+pXAzl5kTRzqy93EgpRHDixCo9FzgRrHeSzmjxz7U1UhV1Zdk8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QEEsECLoYpu2BRGssvAkCzhjZ5TZyIJnrrCZReHTRJc=;
	b=bqTPoLSlg2dBp5ofuY7yvhRQn22i7MO2C4UGCg0SJkptpC97qHNQS8+qxURyAVQFRvjC
	 W+rBIXrHLVxn+zI1W8ieLFI9ztkO+3ew5DTLhCaFsEnSNCkwfUSRJL4AV8Qggy9mzOk0L
	 woLB4rWPeMRvi8qlcE83CxgLaXbrmrRudfErVBnIbYGDGtibi81sKt7IpP6KSnhOgTwW6
	 6xiWBNlILSXpDcs576Mcsa8s1PIhXfnmpFsFhFJZt55Wa0ypD/i+F7YkwqIJkl1Gaozcj
	 T+KwQdE9AJDTiM0ELtjC+ranxKU8nRRQru2wsev/W1mUaRp5ijsnBCqh3IGvZ9HwuPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJGhJwdQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FFA606A32D
	for <loongarch@lists.linux.dev>; Tue,  8 Dec 2026 01:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJGhJwdQ
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so4488117a12.0
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 17:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796693465; cv=none;
        d=google.com; s=arc-20260327;
        b=LiL6ATJmHEyP/onoy/ymX1wcJVRz6zWylyRqqJTCHSBREEToVBWw3NFakn2Ta0HTIR
         AVnP/mqY5s3XAH+tmIxsVYdJ8ahO2ZGALnaRwNI3FjRXG+bMZKhR2PzdcI8ql7noYgYG
         vj5cRS3PfI38PySo7Kcm24AHQeVlfw/KHvwJ6CNZNrCHUS3ItaxP3rhoCQW4pQOyjxZz
         STsXEXsbF0gL2C6d5S/79tOFkOu7G6uU9r1a3olPjbMeStomhpO4ViPQ5i++C2eay0h7
         xrIhQJHDiHMabBO2GMRNr9dEDkZFcgx5NZDXDeXK6Dvle2h5pua40jBk3/eyNaWb7bOO
         HVww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QEEsECLoYpu2BRGssvAkCzhjZ5TZyIJnrrCZReHTRJc=;
        fh=qxPiK5IN3mVvBI+7tmqpghf5et3vVh8WJ/8fsxJXIDU=;
        b=F6v+QC5w/XUnXx5ep3wGUDJfoCDoXsf1HYN7fNbjxb3HB6mRDkje+VcJ4UA/BIS07v
         C6jI3AnKP4YBeLfvZ5c8QN/b+/tj+eWiZ+rFg89qc8Qq9TIT3vdMXBqVOL4gkizzIUIT
         3fVfRaZkbV9DBgfZeKrFg0nBwShWKoZ3u2jz0J68JkNP2tRQJsYbWGU1btpL9663RX5M
         tBa4CLG/fG5MzqhJxSsN738vIuJtv9wDfQ0saPLE9mWdaOlpuebDJKBleI69+h8uSiZR
         SV6MN8V9ykGVZMuISM/XW41oSh2oDC35gskqXedTV1XNA5sf+nW109397zcFis3mbK19
         LVRA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796693465; x=1797298265; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QEEsECLoYpu2BRGssvAkCzhjZ5TZyIJnrrCZReHTRJc=;
        b=BJGhJwdQKOlUL3dJ95vNRime71yAaSUmCPwpGqyW5aQbJfO7wshaZ13d9EAxuRYEc8
         QN4eKIJ0BuuCDqlCBwsC78np1XqQ35e9AbasCvC8rty0cbj7VaG6syFUTMl+hhZcQe/t
         Xsha0l2k3Rn19ENfUmZno7uZKYgTjJmVhogGn/yeiZzTsjWuVxIqf8Uu4fzGErXifwPM
         nEtzWzBjuk7UIbAaEhMh6nMbABFC2MaljHDeiXcLLPjWsqLF9FwcnWgcO3kGSkaK+sK2
         KXvVj1vIf02Eaqo7lHjAjoMy7JFh0JO0VOLAj/F5WpROeaE5ecJJDj6wZWi6aEfAZTPH
         dJYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796693465; x=1797298265;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QEEsECLoYpu2BRGssvAkCzhjZ5TZyIJnrrCZReHTRJc=;
        b=cnK/azk1p2qrUiG3/MMR1ikOOb5cxR1D4Cl4d7aCZ8K0KBw6h0UZMwR4xOnKWY4yv4
         MqZoKS+rkXDjE4RsrtkNPLecERaCEEX8EGx052aPOSiFOUeBc7wdiwBYp52WIEKybY+x
         sCTMwIq1K9uQP93WHNbz6EFqd6Dx/JO8GCnoOZf516TZhSPnGQD+5xhSwvQCDCCkGkE9
         wAN79h0tjlieVPZAztsh4cZQsqbJiLnsnP5vlXTXD2EzQvAJ6SIM5R083klD8iOGHPr6
         383CxbguHRxcnF/H47JZnjKkVF5jKTmvRzeU+A7/hyLZcIAzhE5aQYGj9YXq4QvBc+EZ
         5/Tg==
X-Forwarded-Encrypted: i=1; AL+hErH3TRqUAa+TXNMfk2/FXAGxry/060tn3zl29+sKDh1Lb7Xg5x43Xc5dUWXrCi8tcVBVMY6kTWcbqAY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEZV1i9Evq1jTYw6jznjW57iall1BudNuQ50awnLIipV0q87P1K
	wQjny14OqnEkKkKrxc/xQagghUd205djkMWeMQx/xXrB/5JT1Lky/V7+MpHWC6TiEqv0nLh4d8E
	1RxbFPh1yJTfsceUfxqG8YDW4xmG/aOc=
X-Gm-Gg: AZFdTZf7ECKKDjQykIaXYL9QoQeqN3a89XaxTpzn2/pAqddnwsPJK5Yb5H5KjYRximG
	nrQUOfDj/O5OV1Zv5KYK3B5zth4zhBsyoKxtJAzrsXrcnTrbNWflrZjD6cWMB6jm0434Eet6Jtz
	GDnr/mNI5GEbZDnQSlqXaPBRbM0JgpHOiZ6uvti6wzkfm3Xrdo9FLzHL6pd09NJNQN6MFENVehM
	EwYANIx4fbis8T4C+YRKgIGd1KHZx+aGmQ0sVn2covvmtJ2YYjW3j4tLleo5EhVjVD17PCcszhX
	q2poBlvx2S902Ok/BLmFXVY+U9Wc2HaOOC9iJ2ceXqLinZ8/glwHgjEt4w4mG5SLVoHYrkX6klZ
	VXb4Y6mJV7KUowrpMRRWYPz2geYHrWOvDVFpGJcrCgeR+MbCvhysB5b6XOA==
X-Received: by 2002:a05:6402:1f82:b0:6bc:a422:faa5 with SMTP id
 4fb4d7f45d1cf-6bcc125d87bmr7124168a12.42.1796693464457; Mon, 07 Dec 2026
 17:31:04 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1796005812.git.zhoubinbin@loongson.cn> <179640966005.164407.8143107641004101651.b4-ty@b4>
In-Reply-To: <179640966005.164407.8143107641004101651.b4-ty@b4>
From: Binbin Zhou <zhoubb.aaron@gmail.com>
Date: Tue, 8 Dec 2026 09:30:50 +0800
X-Gm-Features: Aa3M54qw0zlXAHjfE6HNH9x6R5q5rEFO-Vy0vMwouQD2BNkC4pPLUBayAjgO8Js
Message-ID: <CAMpQs4+=KyA6ZW_hbWvYfYb9PZaeApZLQAPMZHuXEYMDZWKjAA@mail.gmail.com>
Subject: Re: [PATCH v2 0/5] spi: loongson: SPI-IO driver for Loongson-2K0300
To: Mark Brown <broonie@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yinbo Zhu <zhuyinbo@loongson.cn>, 
	Huacai Chen <chenhuacai@kernel.org>, Binbin Zhou <zhoubinbin@loongson.cn>, 
	Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-spi@vger.kernel.org, Bingxiong Li <libingxiong@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mark:

On Mon, Dec 7, 2026 at 8:56=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> On Mon, 30 Nov 2026 10:32:59 +0800, Binbin Zhou wrote:
> > spi: loongson: SPI-IO driver for Loongson-2K0300
> >
> > Hi all:
> >
> > This series adds a new SPI controller driver for the Loongson-2K0300
> > SPI-IO blocks (SPI2 / SPI3). On the Loongson-2K0300 these blocks reside
> > in the chip IO address space (0x1610,c000 =E2=80=93 0x1610,ffff) and on=
ly
> > support IO-space access; a separate QSPI controller handles the main
> > SPI pins on the same SoC, so this driver uses the dedicated
> > compatible "loongson,ls2k0300-spi-io".
> >
> > [...]
>
> Applied to
>
>    https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.=
5
>
> Thanks!
>
> [1/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi=
 compatible
>       https://git.kernel.org/broonie/spi/c/95d4f0e78e12
> [2/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi=
-io compatible
>       https://git.kernel.org/broonie/spi/c/ee9f90f47cd2
> [3/5] spi: loongson: Add spi-io interrupt-driven driver
>       https://git.kernel.org/broonie/spi/c/5f826b02881d
> [4/5] spi: loongson: Add DMA support to SPI-IO driver
>       https://git.kernel.org/broonie/spi/c/0ec25ae95f09
> [5/5] MAINTAINERS: Add myself as Loongson SPI maintainer
>       https://git.kernel.org/broonie/spi/c/5745abe3ffe0
>
> All being well this means that it will be integrated into the linux-next
> tree (usually sometime in the next 24 hours) and sent to Linus during
> the next merge window (or sooner if it is a bug fix), however if
> problems are discovered then the patch may be dropped or reverted.
>
> You may get further e-mails resulting from automated or manual testing
> and review of the tree, please engage with people reporting problems and
> send followup patches addressing any issues that are reported if needed.
>
> If any updates are required or you are submitting further changes they
> should be sent as incremental updates against current git, existing
> patches will not be replaced.

Thank you very much for your acceptance of the patchset.

However, this is my V2 from last week; I updated it to V3[1]
yesterday. I believe some of the changes in it are necessary, such as
directly using `ctrl->dma_tx`/`ctrl->dma_rx` and `xfer->tx_sg_mapped`
/
  `xfer->rx_sg_mapped`, and removing the duplicate definitions in `priv`.

Should I submit a new fixed patch based on this, or would you like to
review the V3 patchset again?

[1]: https://lore.kernel.org/all/cover.1796607746.git.zhoubinbin@loongson.c=
n/
>
> Please add any relevant lists and maintainers to the CCs when replying
> to this mail.
>
> Thanks,
> Mark
>

--=20
Thanks.
Binbin
