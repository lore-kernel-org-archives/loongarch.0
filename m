Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388941;
	b=XzteBOWwkQjn4a2yeKn6GU8HTvmtx8OZjEAiLcmhu2HBU1IzS+3KiC3bOwLUIXZaP5bk
	 EylpXjyUzyXEB5osXPxJ/y/AKk8NSm9KyUFe1S4K6teehRwSxL5SdDjE0cMPflolHeNeR
	 vI69ygnIdq7h4R2EDmun89R1ZqZCP/U91Oq0QjBbW3lI1OaRnAC0llS6HT2hLgs4e6WYp
	 4LJj0dWCeU09sBusyj54qmBnqidYOwlRt1EFzJ6djYyiw+OUG2yXNcpXTIM2wu869BFup
	 xMCB7yyaj7M8eXhpDo2NHInwob0lidXBAaIFWxbNiNF1NaMXLI60SAoAHHTcNXmlTOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=R0pJ9+kdSrHArHWnxW++rz/KF+YUsf/Oto729iAWarc=;
	b=qNwNDnkb5RfErB2RnwPvDI2MHpPifud67eEWpz4GgqKHe9gGHsCjn9HGt+4j1ri35eG1
	 A7onUaXr6Tid5BaCHUQW+skP9VyKyXsRSbY4wLKye9PT8t2NAz+YOaVS1/lzvJ65ajgny
	 D2L/YvdOLhhJMAqCOAnhxHfL5JfKJip92S8Zyo4JDi/YXVGfQyFav5sGoGxtOEbIYkDMp
	 ETbdwzO0IdZ489IKLEHjMvf5zUGj4hXZo2ino8psL8OGjMBp09TQdu6Lap5jL/pYNhXqX
	 6jtwYKZciVHSSm4xncFdGhEPtqI9/ea22wDcb9IG1jWC8oX/nTsGqvu7uEGR3qfAGfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrwmFS3P;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4CA606A33B
	for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 02:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D4CA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrwmFS3P
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2676536c88.0
        for <loongarch@lists.linux.dev>; Tue, 15 Dec 2026 18:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388937; x=1797993737; darn=lists.linux.dev;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R0pJ9+kdSrHArHWnxW++rz/KF+YUsf/Oto729iAWarc=;
        b=WrwmFS3P1gaMDvzhpOH2SbZalPo115iXnnO+h67n+fTqlc/cHiK5S/dXnAiABojYRo
         oyaP/L06M5LXQbVWVlTZHq9tG67KqS18JW7aXEXHAtx/9pT03nzUkLU1Q77fSG/6owHC
         PWwQl1qtVWj5TbgIvrMXUdpUDhxbuO5br9l1wsJ9rhD/wMlcoXnKpDlL7vAJ/mhcMl6H
         +sK+lRMzCuOOKzms2bxNbXaXWAY1a2Bq5arEifzSHlow7c3CpXpwZ1qYy6wu3Y1Y90zv
         k9KICmRrnjfrpDZmIoELo92EVSirxBzTv5/I8/cQ1zwMwRWK47YHKzUTS2Km12v8VurB
         ODmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388937; x=1797993737;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R0pJ9+kdSrHArHWnxW++rz/KF+YUsf/Oto729iAWarc=;
        b=FUFGivWMoy60alW8YmqfjOGXpfGheJ8DmRj1oKQv5OFgCpXAE2e7qkGgwUD4iuT8bY
         XO2Dnh8kueI5ROUjq4L8Ic/Zp5IdbJMbpOVZTjqeOlPV/MEhxkOojKsGs7JIiAYvuzzk
         SxIvV9O+7X2X1Y74FbFCtBxLD3XBV6XW23XtnKnmzTxUvBM7jPuwj256qW4me78S+GEv
         lHnb6QLir3jqnN04oOmBuQSpZnh1u/uKvLmzeEKIqOmtHcbkfWFsmDy59wtqZ4kr+Q+m
         mA9hbHOcIusyxqUL0blCRdmKdhNKPE6yJRUug8bwYwAfi/gXuQWcFbUZYLMnGPhy/FZj
         Hj2Q==
X-Forwarded-Encrypted: i=1; AL+hErEiKN+K5pbVSAuMKZqM9lEQg/kJU6yMVdIE/u3/8G+tHOoSLZ1AYujG/JZIrl2ugljYaAaFWf0jY6U=@lists.linux.dev
X-Gm-Message-State: AB4q+uEKYdquXU8BnhAVvFv2y7kP7ALpMBofKq1iXxm0/4YPHFaCTK7I
	YfSI/yV1T/O793WVUUg6athUBWLbisr9y+FYUZh0nmgsFCrd24K/WNaM
X-Gm-Gg: AZFdTZe55s5+5X7YQ7INNE8pNjJLFx863uG2/buV9dGdW8sz8KGIlj9TSAPVxi/xWMk
	FR3SaMtE7cW38xyJ6QNZN6GGnHOY6MZztyNKlsu83wTqoOU0yj9yNiCMbW1L9RFUxe3uSEW/S7F
	dGJkWnx2qtog+AstUUqR/RJ1u4MPf6r/p9aokjQTQmPtha4Qc8cu3dldMEq0SoBX3rmfpqCJOR2
	K1XhzG96MOpuyHK1vzOcunut/89J9hKpigUyhRcQfwjp77/pzDEdZqN5wkRVFu0xmPbYzb9tOqL
	XSmRbtyR+nJRzCJi72YieZCY9aZd+M538vTyL/gDwP85ZK8idc+2RvafxZGo/TGwdaFU16sJRDA
	Un+h58tatPQc/3Fk37sCy2/qMmgYBRxGJgbDaZBVBhLGFHd7S4smz8+nw5mZ42Ch/uop0lQwOrF
	B56rWTAtHHUX6GfJ5TfrznMc+4PKais6L4JAjJvcLTrk7lk8Vc4iRe1dbI0+lCvB88dWfvTrygH
	QRW5uTN2EwFeUzicGZgdLFSn4hx8yteYSnHqsZ1xLMfUL48HmV5IzJyLCa063ZB/6SPn7QNgc97
	qdVDrhHpDmOf//T/lT9dbC9p6y/s5dTjE9tmvEeBUsqoUZ9PsHHq
X-Received: by 2002:a05:7023:cc9:10b0:1b5:283:79c8 with SMTP id a92af1059eb24-1b8e6e7d9d0mr843794c88.4.1797388937096;
        Tue, 15 Dec 2026 18:42:17 -0800 (PST)
Received: from wg-vpn-sf2 ([138.197.218.192])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm7707743c88.6.2026.12.15.18.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:42:16 -0800 (PST)
From: Vincent Li <vincent.mc.li@gmail.com>
X-Google-Original-From: Vincent Li <root@gmail.com>
Date: Wed, 16 Dec 2026 02:42:15 +0000 (UTC)
To: Huacai Chen <chenhuacai@kernel.org>
cc: Tiezhu Yang <yangtiezhu@loongson.cn>, Xi Ruoyao <xry111@xry111.site>, 
    loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] LoongArch: Make ARCH_STRICT_ALIGN configurable without
 EXPERT
In-Reply-To: <CAAhV-H7NA=-bdQUjRwqpX+H0J1qi2yOcbrzqiWBh98-1crt3iw@mail.gmail.com>
Message-ID: <a65732c6-95fe-4ee-c297-45b4c3551e2@gmail.com>
References: <20261207102129.29681-1-yangtiezhu@loongson.cn> <CAAhV-H7NA=-bdQUjRwqpX+H0J1qi2yOcbrzqiWBh98-1crt3iw@mail.gmail.com>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1446115190-1797388936=:8008"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1446115190-1797388936=:8008
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8BIT



On Thu, 10 Dec 2026, Huacai Chen wrote:

> Hi, all,
>
> First of all, as I said again and again, don't mix kernel default
> config and distribution configs. Distributions are free to remove
> strict align if it is supposed to run on UAL-capable platforms only,
> but kernel default config should keep single kernel image rules. As a
> kernel developer, you may meet any kinds of machines, a bootable
> kernel is very important.
>
>
> On Mon, Dec 7, 2026 at 6:21 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
>>
>> Currently, the prompt of CONFIG_ARCH_STRICT_ALIGN depends on
>> CONFIG_EXPERT, which implies that ARCH_STRICT_ALIGN is only
>> for expert users.
>>
>> However, most modern mainstream Loongson processors natively
>> support unaligned memory accesses in hardware, making this
>> strict alignment requirement unnecessary on these platforms.
>
> Even if 99.99% processors are UAL-capable, a single bootable kernel
> binary is still the most important thing.
>
>>
>> Removing the CONFIG_EXPERT condition makes ARCH_STRICT_ALIGN
>> a regular configurable option, which will always be visible
>> when running "make menuconfig" even if CONFIG_EXPERT is not
>> set, allowing normal users to disable it for smaller kernel
>> size and better performance.
> As Arnd said before, CONFIG_EXPERT means "you should really know what
> you are doing", which implies that if a user build a unbootable
> kernel, that is his/her own responsibility. But if you remove the
> EXPERT dependency, then an unbootable kernel is the kernel
> developer/maintainer's responsibility.

I recall I need to have CONFIG_ARCH_STRICT_ALIGN on when testing BPF, but 
I am not aware that I need to have CONFIG_EXPERT, the config I borrow from 
Fedora may just have the CONFIG_EXPERT on. I assume there is already some 
kind of message clue to notify user to turn CONFIG_ARCH_STRICT_ALIGN on, 
user need to turn on CONFIG_EXPERT?


>
> Performance is a goal of distribution configs, but not a goal of
> kernel default config.
>
>
> Huacai
>
>>
>> For example, disabling CONFIG_ARCH_STRICT_ALIGN with 64-bit
>> defconfig reduces the vmlinux text size by ~583 KB (-2.35%)
>> and total size by ~602 KB (-1.17%):
>>
>>   $ size -G vmlinux.before vmlinux.after
>>         text       data        bss      total filename
>>     25396168   25552384    1788916   52737468 vmlinux.before
>>     24799352   25542121    1779700   52121173 vmlinux.after
>>
>> Suggested-by: Xi Ruoyao <xry111@xry111.site>
>> Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
>> ---
>> Previous RFC discussion:
>> https://lore.kernel.org/loongarch/20261205100121.3605-1-yangtiezhu@loongson.cn/
>>
>>  arch/loongarch/Kconfig | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
>> index b5ed4881d3c0..0ef660594022 100644
>> --- a/arch/loongarch/Kconfig
>> +++ b/arch/loongarch/Kconfig
>> @@ -603,7 +603,7 @@ config ARCH_WRITECOMBINE
>>           You can override this setting via writecombine=on/off boot parameter.
>>
>>  config ARCH_STRICT_ALIGN
>> -       bool "Enable -mstrict-align to prevent unaligned accesses" if EXPERT
>> +       bool "Enable -mstrict-align to prevent unaligned accesses"
>>         default y
>>         help
>>           Not all LoongArch cores support h/w unaligned access, we can use
>> --
>> 2.42.0
>>
>
>
--8323329-1446115190-1797388936=:8008--
