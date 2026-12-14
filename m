Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211331;
	b=J4aM4rdF/ZXzIuWBq57GQyHxE45QurQPu6bBC5ELGv3TGS70l01bVOV7ROV0qDNrrbmf
	 szrCmZ9zHj/vq/1qaEx3dMHOd15PZQMDbImdGgbUwgxUF3P8+KxgQNAG3OGq1aLDudnLP
	 DlgXxDcEHko4R0XEv6BaDeC8rqJYvyC5L9SQ8zowjkLdAEC8T8Jh2S8XXyZBhXfpMVAB8
	 738kAF08/Ay1DxDcysb7TuXsYKQMC4y2dkrJVYtfqTpN9avUGcEBYBrF+aUbpFaDh5VCn
	 8ba4ufYxyZ4rca/Y5mClIQ4+6O0pdXX7fnvlMukkC3SZMwJF/7Yf9aATJUq17FveCRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hdnWLka1MqKBWcs6LeMlXRcIMQ/M1Ks3ZO9UQ/5vJbc=;
	b=HkbEWZiKAEoTmnx09aQZBnCACyiiAiwwVvKyEAb0Y/y4N2ko/ULiEEy11cXCO1IRPvgM
	 h5t+ppn4mnu8wT/6qXahZhZquxExp5rSERvvhkhdRXHM4Dy1CY/O9PJt7Rl/qIhjTxNq/
	 BHPsRf0FDh89s9rcxTecIz0dPAKN8uhJyHuczjMDcNTAW+I8iO9jf3bD43uEsIPG3Uj+y
	 Jsnw+CzBApOP21ROhzygXqhf5jLzmEQ5a5FvqrQzfeIOB7pbClk35QCHsKNU9azR5Ih2a
	 OwMUG23vnwgbKDVa2Be3IKtc0nfnsV81Q13JbHnDUUYjGIIJ/7adhX4NhB8I9FC+AIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3cbWOqq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925F1606A329
	for <loongarch@lists.linux.dev>; Mon, 14 Dec 2026 01:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925F1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3cbWOqq
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe71bso2340436a12.0
        for <loongarch@lists.linux.dev>; Sun, 13 Dec 2026 17:22:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797211330; cv=none;
        d=google.com; s=arc-20260327;
        b=hZHstFQAaWJqZXK8X9CnY3wzAimRDYPqMrSCcxKElUEl7Ie/D5A34yqkl7wBlrcC0W
         qjBhyX4dxUYI7TmkP0I8hkVE0+h9ifF6MY2bygpxf3GyiytnDh08GgQNr4pC8sfmm92M
         HI/o/MuJDEBhVREhRXLyoU6Go+PYGNFIzpylT5TrqkvRBKw+e6Fp6t+YLlPjmjVql30H
         vjri07Qdri1tPSLj3meIPVppAuOI9XBjLEE900x9Sq+RVchkGI1pomIaLlU30TVnTd2M
         XW+i5nJhG/1eo9OFuIHnStvWh2uaBpcBWtdShLBI5hs4UGzpygkqCGf0J+70ZH6cLfsW
         hTZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hdnWLka1MqKBWcs6LeMlXRcIMQ/M1Ks3ZO9UQ/5vJbc=;
        fh=7YBOpFbCnVVWhN1dPn695jFiabOZ04jnm7BltkJM/G8=;
        b=kBIfkT5gqh03m4srFyFg18dhEQY5vuw5lEH3VBR2QPvJ8A9Pgk7pVA4FOUXCNbs83Z
         eYiQ6JAwgzMjkhZf/Ml26NLlA9JAf85xXaCA4xAvtNi6TV8ohLtU6hK4EPpvy69iU0ws
         W4HgiDLIOHOazfiHuKSvlAHr3pTzpTP5LYLXrZkAd34ZqL12oSD0FcjufCVQsQPXAybD
         2FURBWGjilYVJ5VG/nK7lRfveeI+/7zByD2k9VixD9Tkgv3S0N40/T/IPjZwgOleBPzr
         NprPNtT8EVHujckcWftvqI9O+/K9YTY+STtpjeD9uQXGLSIIgD9oYtdU+JjUNjpS8KVb
         O+3A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211330; x=1797816130; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hdnWLka1MqKBWcs6LeMlXRcIMQ/M1Ks3ZO9UQ/5vJbc=;
        b=G3cbWOqqEjK5h0BRVHH8O9oI6tS1gakbPyxy1bnPHy8lJskyeq32e6kiEWEwm6SRTw
         DHz4kjUphiAz53Y6a80BIlAy7UXUokVTqmcTW2aJmypJMz0TjPFbZdFXxxrdLZj+3kwL
         OzDJEADWUBhFPku96pD44YzAzSF1Aqwm12pPHcFg5p7vnky+CdptT3NyK4VVOeDqmvTp
         qrkNCWsfV7ND1jYjDPKFu3s2UK3MSf8DF34eHcihF2DfIxFTDDeKiPSaFXCmIVy9qnzZ
         87JZXS6VJBoXfcgz3pe9S/OdiX2IuRnalR+NQVQuIEY3Oy+Lmd4UOumhHLtWaOJhGCyd
         jD7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211330; x=1797816130;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdnWLka1MqKBWcs6LeMlXRcIMQ/M1Ks3ZO9UQ/5vJbc=;
        b=YHI8+Jx/bD4FAV0WYlUghb5LHZsfb/g/pK/dGHokHHA8OeORd8od9r0PjQtGyddYm9
         F2SQp9U6/07ipyJ3V/LewBopsCMbtoiNsMgIO8NaL7QI0RLp21JiKbovRtYXsHFDXlP+
         N0zGmQ2f1xF6ymIAZNb9qw+OxHtoUJHXo942O3dSYrGZ1ULCMLzCBbtE/sj/+Z19b9e3
         ZeWVtjJwMzdWNi6lGteDSu7/X7pdGa/LkGzgxGYNOJRW72/WkbRkFLpOF9FSuV9jO5cy
         zRXn1suKn1PQIfhRTker1QHn8/eYS+Lgr0QtTqMyWPb1zq3R8uZMfztpGAwpssBAoUb0
         USdg==
X-Forwarded-Encrypted: i=1; AL+hErG0KnXnNHXN2+FfEuvZRL+Q7fBUeGo5SKrSkyaVOMdV1IMhv0k6wUO1SaA0sYFmR2Fwpu100qzkp8I=@lists.linux.dev
X-Gm-Message-State: AB4q+uHjsTdlY+2IFJAH7Bq4k71NM/yMpdA+2CDWOZsBXUqKM5++tH6y
	RYaoeR8ZtrjEwN7eHG9jBhobwiAsb/IiQiZMZ+99UnBgzQAnP+u0Bpe8UcRStxYWWVBE/KUvKIx
	w2B3uzY/HOeBIjtFplpag+8hXfPbVWG0=
X-Gm-Gg: AZFdTZdJ2qo0UrS7DsQ6tYpheAROXDmLwSDLxzt1FYemI0CbwJRUPfwSWfmuOxTt0vY
	EcbVSd/c+/bRP4IbhZlB3UKZDaHoZy4aFNzWNxhA8aWxFm1Us/Y3g/xzA4jAaTc31HZfz2jV1s5
	b+8eb/oyHqHWnEQ4SR4SHMLs22xyqBULroyv9wrpEKoHyJaZGeHgtzQnmY23jdYJEE4ImnzLV3K
	pdsCX8J3kK/hKqsjg0emxprvOY0iHJsDPX8GoXs8IaoIEvf6s3k/CRGfYDC1+8o+qtHWO+NvRCm
	MctH+iL1eTjX8ti6Etun0Ae2kYWQi56HQqK6r2bghQY4inQeakmDjRH0ppU2bBoBseRReWbjPZF
	X0j0m3UJLGxJAmh0D6UKXFqU3ODN3uOnnc/EzPQ==
X-Received: by 2002:a05:6402:4504:b0:6bb:3e3f:2cc5 with SMTP id
 4fb4d7f45d1cf-6c3c2827bd4mr2052208a12.3.1797211329840; Sun, 13 Dec 2026
 17:22:09 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1795761142.git.zhoubinbin@loongson.cn>
In-Reply-To: <cover.1795761142.git.zhoubinbin@loongson.cn>
From: Binbin Zhou <zhoubb.aaron@gmail.com>
Date: Mon, 14 Dec 2026 09:21:57 +0800
X-Gm-Features: Aa3M54pgwVwho84nRQiy4hpWStmrcJx23y7j_9S1KiDAnQLs5Q-amumzeiFfHfQ
Message-ID: <CAMpQs4JSiRbe07KhUsstfCGUQKvAdjBxZTUt9zxuifPXzipH4w@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] serial: 8250: Add Loongson-2K3000 UART support
To: Binbin Zhou <zhoubinbin@loongson.cn>
Cc: Huacai Chen <chenhuacai@loongson.cn>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Haowei Zheng <zhenghaowei@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>, 
	Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all:

On Fri, Nov 27, 2026 at 2:54=E2=80=AFPM Binbin Zhou <zhoubinbin@loongson.cn=
> wrote:
>
> Hi all:
>
> This series add UART support for Loongson-2K3000.
>
> Thanks.
> Binbin
>
> =3D=3D=3D=3D=3D=3D=3D=3D
> V2:
> - Add Reviewed-by tag;
> - Remove the original patch for the Loongson-2K0300 UART;
> - Add ls2k3000-uart to the existing enum instead of adding a separate
>   two-item block.

Gentle ping.
Any comments about this patchset ?
>
> Link to V1:
> https://lore.kernel.org/all/cover.1793776192.git.zhoubinbin@loongson.cn/
>
> Binbin Zhou (2):
>   dt-bindings: serial: 8250: Document Loongson-2K3000 UART compatible
>   serial: 8250_loongson: Add Loongson-2K3000 UART support
>
>  Documentation/devicetree/bindings/serial/8250.yaml | 1 +
>  drivers/tty/serial/8250/8250_loongson.c            | 7 +++++++
>  2 files changed, 8 insertions(+)
>
>
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> --
> 2.52.0
>

--=20
Thanks.
Binbin
