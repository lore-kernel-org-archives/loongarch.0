Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879243;
	b=DOZJVoYChnX2c20BEwsu+ajU9krMv7bdc2dkKGiP+tlVVS6A0ykmUfxh2TOlZCagxHmc
	 XWsd1yvhHohYX5qOR3AoHe48uNzJwhlfJTqiQndp5RSA5XG+CLK9VuuXa02EhZ4rL3l0N
	 xO3zPhLxHhTdFl4Srh7maoijHcmqh6HozsTte//PrLaomxmO8quuqJbJcGeS3u+7lLwYk
	 godUYxdKfbXz0oAskc49vCJVeX6vP377d6Fy90tQ3L8AwMNO+7g1yja4LvgDPbvaUT0gR
	 Zq9qTkmNN1lPTnB2WJzsx5DgIulFudy99KwItblK9aiqpZV/p1DW3X9T/0yNSrG8vBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879243;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TjPuPfJxcUuwwPPAuRFVKCHBiZUhVrxYn0M3Y3NQm5I=;
	b=1is+08NdzM6bX0HuCiXxhHIIN8Tz6OQan3yl7qn1vEMSEUb2M3ITa23mGpajVRC1X0/I
	 YA3vkIDZkbv5uPCaJPyNexIQp+owyhAqY/keZh7CYwW1aeX8+iVP3I36WxKg/vH5Lc/IJ
	 dW0jOHfunOCC3Jn0BqQRVgxX8BbgShxdTTWAMssCInGQW4OnRCRVJT4j0pekBzQFr8T46
	 7xJL8qkog1U8uc9aMTx7FKLx3ILwK1YYHla4Rqb9KQwtTt73XXAuwxRnCvtCxgAW07o0R
	 QwaWQT9ADxn70/DXnfbiS8QlbR/bR3kTw1GzbHwpSkCuUWPafFfD3k24Q97lDYmWUEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyEytLfl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B82606A323
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 05:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyEytLfl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273B11F00936
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 05:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796879243;
	bh=TjPuPfJxcUuwwPPAuRFVKCHBiZUhVrxYn0M3Y3NQm5I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PyEytLflUNle3WeEgjG1rO6q3GYWH/xLwZ//lnzLX2+t4jQYk1q8KcvqukXMqnL6y
	 8fW9PvygSozrfeUsDzSXZkm9RwIUIMWqLaDW53VEN9zRqBwtsyTJfnd+N0sMK8zkHO
	 yXAxqtPNaYs6gHxjRMSaoL/bzfc+jQxj2XdEf469wcYxDr0oIKFGi4frRSlSKWCphm
	 ZUSHio8/3rO7OW+jNMtKryVZQzyTrB7uiGRi5PNVoByby39GXMCIjPG4q0mskC2G15
	 tuQocuu2BOFND5qrWjDLlIhsGfJ686SDlcvASB0LMqing9npwXWfzj1lrzw47bAC8+
	 OO851WUGFQVpQ==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c559e9bf774so34189166b.2
        for <loongarch@lists.linux.dev>; Wed, 09 Dec 2026 21:07:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHGnTcVf25k3eK8HJHQqxD6Z3hKQRdB6lAFLNFHtSd4pTmHfsCNt8AEJvMrmmEQUM7B/wlcWrC65RY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHDNR5V537lry2bVL5hSHcO+f5ozWOl3w0xHfkF6XIfqDBUQmNk
	kFOyPv/6tKFPtJ+kz8Mq239pVY+P5LzztFzVfii0fmUCmNeMVc/pOjbrvJWw9rfZ4UVbjWMwW+d
	eyZ5Up2snSHHHqvWzhXbs9f2N/M++zQA=
X-Received: by 2002:a17:906:1710:b0:c55:4ffb:cd9c with SMTP id
 a640c23a62f3a-c55961e4f52mr327922866b.29.1796879241846; Wed, 09 Dec 2026
 21:07:21 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207102129.29681-1-yangtiezhu@loongson.cn>
In-Reply-To: <20261207102129.29681-1-yangtiezhu@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 10 Dec 2026 13:07:13 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7NA=-bdQUjRwqpX+H0J1qi2yOcbrzqiWBh98-1crt3iw@mail.gmail.com>
X-Gm-Features: Aa3M54rIgSm-rr5MK6SiIwerhEzRcfTCckNX9s4dh2eksBkbOVwdyUXoTvlTffo
Message-ID: <CAAhV-H7NA=-bdQUjRwqpX+H0J1qi2yOcbrzqiWBh98-1crt3iw@mail.gmail.com>
Subject: Re: [PATCH v1] LoongArch: Make ARCH_STRICT_ALIGN configurable without EXPERT
To: Tiezhu Yang <yangtiezhu@loongson.cn>
Cc: Xi Ruoyao <xry111@xry111.site>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, all,

First of all, as I said again and again, don't mix kernel default
config and distribution configs. Distributions are free to remove
strict align if it is supposed to run on UAL-capable platforms only,
but kernel default config should keep single kernel image rules. As a
kernel developer, you may meet any kinds of machines, a bootable
kernel is very important.


On Mon, Dec 7, 2026 at 6:21=E2=80=AFPM Tiezhu Yang <yangtiezhu@loongson.cn>=
 wrote:
>
> Currently, the prompt of CONFIG_ARCH_STRICT_ALIGN depends on
> CONFIG_EXPERT, which implies that ARCH_STRICT_ALIGN is only
> for expert users.
>
> However, most modern mainstream Loongson processors natively
> support unaligned memory accesses in hardware, making this
> strict alignment requirement unnecessary on these platforms.

Even if 99.99% processors are UAL-capable, a single bootable kernel
binary is still the most important thing.

>
> Removing the CONFIG_EXPERT condition makes ARCH_STRICT_ALIGN
> a regular configurable option, which will always be visible
> when running "make menuconfig" even if CONFIG_EXPERT is not
> set, allowing normal users to disable it for smaller kernel
> size and better performance.
As Arnd said before, CONFIG_EXPERT means "you should really know what
you are doing", which implies that if a user build a unbootable
kernel, that is his/her own responsibility. But if you remove the
EXPERT dependency, then an unbootable kernel is the kernel
developer/maintainer's responsibility.

Performance is a goal of distribution configs, but not a goal of
kernel default config.


Huacai

>
> For example, disabling CONFIG_ARCH_STRICT_ALIGN with 64-bit
> defconfig reduces the vmlinux text size by ~583 KB (-2.35%)
> and total size by ~602 KB (-1.17%):
>
>   $ size -G vmlinux.before vmlinux.after
>         text       data        bss      total filename
>     25396168   25552384    1788916   52737468 vmlinux.before
>     24799352   25542121    1779700   52121173 vmlinux.after
>
> Suggested-by: Xi Ruoyao <xry111@xry111.site>
> Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
> ---
> Previous RFC discussion:
> https://lore.kernel.org/loongarch/20261205100121.3605-1-yangtiezhu@loongs=
on.cn/
>
>  arch/loongarch/Kconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
> index b5ed4881d3c0..0ef660594022 100644
> --- a/arch/loongarch/Kconfig
> +++ b/arch/loongarch/Kconfig
> @@ -603,7 +603,7 @@ config ARCH_WRITECOMBINE
>           You can override this setting via writecombine=3Don/off boot pa=
rameter.
>
>  config ARCH_STRICT_ALIGN
> -       bool "Enable -mstrict-align to prevent unaligned accesses" if EXP=
ERT
> +       bool "Enable -mstrict-align to prevent unaligned accesses"
>         default y
>         help
>           Not all LoongArch cores support h/w unaligned access, we can us=
e
> --
> 2.42.0
>
