Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093857;
	b=ay2IEu/9aWCwgaziXRgohIKFSFDdk8OqpeK3xon5QTGJg/t/x+8lu2YWq6CdcvA5/hif
	 mkfiApfz4dvugOWWiMhW5UZhasNk8fS7x0HCA1OYCCvO2tMp1aueXaQjBPwUV729YCYAD
	 313qeHVMYcSfvDKAuzF6TgfYL91Xrt3gq2uBtXbOKb4grfx11YPlpK8aAQHCcBYqJMx2i
	 d4RxbGJtRy/kwoM6MFXWerznqNfU8gyRDwhvn9NEN/OUngsDWABys2lHuApNUpkjbYwtc
	 S15tkDGPh+CFTp4Cnhl1CehwdgQzuEALiCd3D+48skB5YS3d4RvEGpxGCPLXn9qs+vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dggTIeWDTIjTIfK84MqQQK1Cvw5HilxNSi3ORsSolUA=;
	b=nT/yiU9hhUrg4HyL+FsDmXGetVxhhF8lH5shBdTrBZLaysyOHftJXnJnUOajZJcoJSw7
	 7Lxt0sQwBOkQY0icVy1jXfEw1U/ZcYrhVS7cibIxl0Up3TDtTVmHs9y/mlqJIjM2DX3Bk
	 cGrzoxtS2xPQdoP5rMlEFrKR5EmIkod0GmngAj3EoQ4Q3iS2RSiYJ4cFj2p2qP9B0DMv0
	 spE+blp/LpZ39jqWPY1Bx9VmGf5Ebrq1aakCaYO//mGq8LinphBcyiW88UunDpXsxjk4y
	 oAC7ZgaEBHBVzBLvCoqtFxinY+I7uJ8XW7LbdG78/vME28rth6DQoNxGgwO01wtAw5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OOAp/SUA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C90D606A31A
	for <loongarch@lists.linux.dev>; Tue,  1 Dec 2026 02:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C90D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOAp/SUA
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1801947166b.2
        for <loongarch@lists.linux.dev>; Mon, 30 Nov 2026 18:57:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093855; cv=none;
        d=google.com; s=arc-20260327;
        b=HKY1E/vaIt6+wQTo93kL+wQr2T2S+sbWCcmpgba1HOTSBNGgfDUifhxUxovHOxjwb1
         iUaTeUxkY/P/+PKaSRqDGmWkrNChj7coFxUyMdeXZVlz3AYQFWV+mRj1QZqq1B8bFbKI
         3RupM/MxMsi89Hsicgwn5q0LnPXc4vYyYjtordk9nmvaQgZbTxlQnsfm6tyf5ChtsC4x
         QHC6oW6zYpho+xgOoz92jQ3FW8A8/O609RJjUwKiF/0sOeQ1V6IBMl+0sk8R8XC9YCQj
         44PCK2/BM4K+VDTnw5TFNtwy3uv7/RYT34SNF8C0pO0zoaolnFADXGdxphT71bckExKl
         dr3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dggTIeWDTIjTIfK84MqQQK1Cvw5HilxNSi3ORsSolUA=;
        fh=3BCfo515nJHIaQxcwmwsF/ESyhaeBwveo72T/y820/Y=;
        b=AIGHOmW/+pHlc8hjm/CpySLAxCOPLXV+OQTiIMMvBqJ3YpiesRuF9hqogxT/kHV6ft
         g+95gZM4/OJ0Z4s+ByfTPkOBKCCDceoedYMnsRbA8buJ+7nbJawdRU4k93wj8SFsQZZx
         2WrKiGMvfb3i0Qcj+zI7YO8C4se344wlA7grJv4tuG9hHG/PNk0hnDYGLTuYgq2zmI1i
         uD6vrPZ1JEefVwpm3ugPdthC9naEsQtEF0kEW0S+7u/kQsBRYjxj8c8S0S3Myws+3m9r
         wNf1LWaFxo8TuElp73zy2wCh4IOcthNq7bNpwUXOpc9M2Lqwsu/ZBLRNWT8z4jKuPmAE
         HeoQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093855; x=1796698655; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dggTIeWDTIjTIfK84MqQQK1Cvw5HilxNSi3ORsSolUA=;
        b=OOAp/SUA3y/nlzdgo5MSe64vVmErWssLOZqFi+Cy8faLoAHTSdh5hlrkcWFv8Gn55S
         5gF5nPMbtIMgRgnS27KD45qXxne/7Q1389HUcJrYo8k2cNkrBt74iE46Qg9QMwRT/jT2
         ueEoz1UEcFYL6utoGzE7ezieYwHP8l9N6JXs3OuWwgpWtO2c7n7VuDAZsTK5IvmULEyG
         c80P0+M7K52bpfEyDs1OfEFjXzK4D1jnLsScmLehORePJ3bCbcLMFI9rGtyHlKrRWSLx
         8BEKKiwbQl/X43y8fiV9jDNenB63HBLnBILHI8SRU9dzr5MFiVkaY4WNr6Q+YuXOm+7A
         VnLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093855; x=1796698655;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dggTIeWDTIjTIfK84MqQQK1Cvw5HilxNSi3ORsSolUA=;
        b=Nqr3CMtqhUdmbICaTzc17clfVTa7mFt1UjLbS+52lPJVJMXtyGwzJE8YofFRSSFZRW
         JiVf/0++anrRWtUbtwycBlFifYpaBsQAu+y3UbxS006w/fPvrNiyAgTYOg9rsd2Yxnu5
         2RHfBOOaFCd3Epjm3+vzQIEa9gDmuymqGCUzCKyvq3kRAZZhAem52roMCM4viH7A5Uho
         MC12eDOoP3Hm5dm9ksR8mkbEasm3xJJXuE2JaCYhSE0OoOnpjLDK4IaL6uPFlwDb/2hv
         RuFgeTiiNUhT63Z6q4rpJOy95DNQFO2M5ETyN25q/fucqWAQrwrme1xmfIaStphWvcFa
         FCGA==
X-Forwarded-Encrypted: i=1; AL+hErEs15xpEOfWjB80k3h6akBF805ELBOYhIu6Sf6GmjtGs6sKyLWw+AcjqcYGNHz8DCw8DIpEeERa19A=@lists.linux.dev
X-Gm-Message-State: APuU4Z9EdKT+rbSDDruDBBZS+0pY4GqYDoocKhVykruFVTxhoiXfwY63
	xzpVaHb8Tvf755Pgzt99lDlAaZ4lSvOdDXOY+uHgUPvn9vPE1oiL12ZOCNSa3+6tX/AR/Jixp5C
	L5UNiZ5xTGotMmqjwJxb+3gGI3l/ClYc=
X-Gm-Gg: AZFdTZfoLaoSwfEHcwjX5ZFMWeu5fnzQa6lFBf8CnrU8BrwCULxRhBAzHozAXRAs9N2
	D3jNw1vNkgsZWa46hhg7OyUNC2iFIynzep803pTX3zMy6sNTqnCr+pqsal96aC/DG5sviAniaer
	SbORy/8Qi4j9AkpjKsBmy8QJQcdP/Um8YhK73LJhVN9vqdKsNv+f+OzBEYrPRupBlwJZkj003dB
	1HNH9GA+JzP1oQcufn0ztjQPAcOV947uKHC3NyUWAB2bdxRhdayYfGqK3VvViW9/EosClBepvUO
	mQL2L9cdJiP3jnBuvOsyKeg8+hP/Wq3U1ywuIE8tYbQjq8aYl5CGkxewGaIQuCyHRXPOU79irB7
	pg4vp1s7cSI9RiHilh/Fd0S1Qx4baEM5lfNJL1704+vsXwOVYUv9ElgGEOg==
X-Received: by 2002:a17:907:9341:b0:c52:1b7a:5e57 with SMTP id
 a640c23a62f3a-c521b7a6537mr285565766b.4.1796093855299; Mon, 30 Nov 2026
 18:57:35 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1796005812.git.zhoubinbin@loongson.cn> <2e9e45a031c4b65e36756cfdf0e575b46ccb34ea.1796005812.git.zhoubinbin@loongson.cn>
 <20261130-rocket-broken-44afed17c091@spud>
In-Reply-To: <20261130-rocket-broken-44afed17c091@spud>
From: Binbin Zhou <zhoubb.aaron@gmail.com>
Date: Tue, 1 Dec 2026 10:57:22 +0800
X-Gm-Features: Aa3M54oahehobbM4jpgygTqTpiWmC_B693QoBa2VOQrIT_g99urlSMtEINBqP3Y
Message-ID: <CAMpQs4L-MO==Dh0PWx6MOO5xfNqU+KYAKXDYDVhD4dXAccQhLA@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] spi: dt-bindings: loongson,ls2k-spi: Document
 loongson,ls2k0300-spi compatible
To: Conor Dooley <conor@kernel.org>
Cc: Binbin Zhou <zhoubinbin@loongson.cn>, Huacai Chen <chenhuacai@loongson.cn>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Yinbo Zhu <zhuyinbo@loongson.cn>, Mark Brown <broonie@kernel.org>, 
	Huacai Chen <chenhuacai@kernel.org>, Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-spi@vger.kernel.org, 
	Bingxiong Li <libingxiong@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor:

On Tue, Dec 1, 2026 at 1:53=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 10:33:00AM +0800, Binbin Zhou wrote:
> > The SPI flash controller on Loongson-2K0300 shares the same register
> > layout and functionality as the one on Loongson-2K1000. Add a dedicated
> > compatible string `loongson,ls2k0300-spi` with
> > `loongson,ls2k1000-spi` as fallback to allow proper DT binding.
> >
>
> > Also add an optional interrupts property, now that the driver supports
> > interrupt-driven transfers in addition to polling.
>
> Driver has no relevance to whether or not the hardware can do it, so the
> explanation should use that as a basis.
>
> I assume 2k1000, 2k0500 and 2k0300 all support interrupts?

Yes, the SPI controller hardware on all three SoCs (2K1000, 2K0500, and
2K0300) support interrupts.

Actually, adding `interrupts` is something that was missed in the
series (commit bb8651fab896[1]). Would you prefer that I split the `interru=
pts`
addition into a separate patch in v3, and reword the commit messages based
on the hardware capabilities?

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git/commit=
/?h=3Dfor-next&id=3D46764ef4de201e0de647bfa35f018d30fd80d3f0
>
>
> Cheers,
> Conor.
>
> >
> > Signed-off-by: Binbin Zhou <zhoubinbin@loongson.cn>
> > ---
> >  Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.ya=
ml b/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
> > index de9d32feadf5..8a36dbece788 100644
> > --- a/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
> > +++ b/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
> > @@ -19,6 +19,7 @@ properties:
> >            - loongson,ls2k1000-spi
> >        - items:
> >            - enum:
> > +              - loongson,ls2k0300-spi
> >                - loongson,ls2k0500-spi
> >            - const: loongson,ls2k1000-spi
> >
> > @@ -28,6 +29,9 @@ properties:
> >    clocks:
> >      maxItems: 1
> >
> > +  interrupts:
> > +    maxItems: 1
> > +
> >  required:
> >    - compatible
> >    - reg
> > --
> > 2.52.0
> >
> >

--=20
Thanks.
Binbin
