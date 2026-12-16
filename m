Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390006;
	b=zkqtSftvjgFWalrdHxva4ZgT24KQ7PsVOgxh46iLLLrWESBBtJa6+DwqZR6GcNYaWyX+
	 mdP3xs4BmU/eK/RQ957MABUTg/RAFYs6BFtEZBSG3twVpcSJWWOJQK5ro0olEukruyF3z
	 rXEqAMgJxUbRPZfKIVaYhu73BBKel82XxKgnuNUedjTrWw7YgYPVYEyLc/izPeXVbguKS
	 e3XXMNMu++yL75sM+qUoVdgmIsk9GoOpKtlrpqJSJ4D1Ce7DDUrMrqxHwuwC3AfUctOm9
	 XbPBPXA6VLW1IMzC2tYJjeiTbqLDzWUya/U+9djQF1K6mlkaLDTbzJMpN07sM7kYvqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=f5TbIIJcWZjrIlei2TnCtuVvRLOrogXDSOBsrftOjUc=;
	b=J8uouIQW0uPmN/SI8TeGHH4+yqY5FjtLg5fCN1G9pVqufThISxrdXFIN53j4FU3r6Zo2
	 cmpumBJP3dpf6D2wEO9MzriZqjNVrS0zIJjN1Q/sripDy99rE897ZRIwYwNQVvXqJaAxD
	 IOYIoNZjYztoNXlfqLEOUIxEzpkT5Tl/v/ErCDEcxWngNjs8DQM5PvcyujNkXFaHqDebO
	 rqA3FQ3YALYv/yQGuybiVvg6loqdJwApDp/TWmGonvD8Xcdeiya2xtL8IlRe+Obv2Awie
	 J47q1g2M53wdox+4vXWaUmYgq4kxMXHULNbP1umTGu2pg1RRMkVqBj0bP8nQL2Xjikg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzaHXWfz;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D88C606A31D
	for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 03:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D88C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzaHXWfz
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a43c0b706so2315379eec.0
        for <loongarch@lists.linux.dev>; Tue, 15 Dec 2026 19:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390005; x=1797994805; darn=lists.linux.dev;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f5TbIIJcWZjrIlei2TnCtuVvRLOrogXDSOBsrftOjUc=;
        b=gzaHXWfztJBwOVfIQ0HpvmmTAT7kUkRxqz12QkxYOc73izSJ/FISAZtUI7m/hswcG5
         6SzJag1sylAoEJHvPXbuIdIBZT1ShDVqwhOUa0F9jE66taH3r1spMqz+WktVd8+kRbX8
         PUmFUxQdOusOYpOxFmHTk/mBvjKf8mVJdpxGRy75322bjDnTE1290jC47Y3zYXGbnklp
         8sKCe6v89q2sah7tE7kXpbBkgfGYs0sT3gTMkWa7yrlciv9wL9R76tSNL9PnIuMbWGxu
         2Z9BnW+9UbbZlDXz/7D7u1+aSVP1WzqiLXeNtrq6Q/VgQMn3Ao1nv6LyjkFdrJVW/2pp
         X+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390005; x=1797994805;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f5TbIIJcWZjrIlei2TnCtuVvRLOrogXDSOBsrftOjUc=;
        b=rUWrnj0whnvdpCQketA0bdUFDCmtqE8PdArW+ClSCGykkET5B0Yl2TmZfEHt4eGeLm
         B/CWF9DDX2kBMkjhmlqxNEHEZfVGroPkNluV7xABr5Eiwi49hUznsx1AJeVCCUFK/BWY
         pnw4HisdN4iU/303LlhthyTWUKpYtTAUcNRzyHXCtZzzh+IKBu5A2zWiACIq/fRkE+Pg
         RbGF9AVBjfttR0Q3M/vy61ijWSYdgGujN0/KM9HXF4/3dROOa1jYLQF1Bb/HuQ65wx6L
         gW1432FANqugectawDvvkBZa5MQlvwhh5l4MBG5Eelaze2b3BhjRuf6btFF9ZMs5vwPc
         R54g==
X-Forwarded-Encrypted: i=1; AL+hErHM7eFgh/MRJRyyQIVdLqTA8Cws5aJT23Dje0xuUkcud+RQEjAGnKMXdiwruvOvVbmql96lLwX9fiE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFY3wX4YbO6yaqF9/08mIqCTgpIQCgmb8tl6CeifusgBMn8fZvO
	oc4OXQolfDfuSuK65TaGnQ7Ah9tN7eoadIuajLx/SOO9wVpXcdvB+2CP1TCmBQ==
X-Gm-Gg: AZFdTZctrZPX432bTM//7GUI40px6x2+gVa6r94YmXPTtOQyVTPiivHv2LBBhTPgK1I
	vhDIJi32nyjcWhHLEj+gMvED5UZ9QZr3y2HInbdFlAHKK1CG5yKHSRJeuQFao/QHRyDZ0lArhVJ
	gAEgiyWNvpy6BOBf4SUim+xLQF04yxuErRDU1PNfBczIZB6jybj+AHXzbouXBp0B1a/jIS1Pp/y
	xdpYPygEVGCXT0QjtLvmEk9Pi8mVwkEL9NCS3vnSmaurdWmT9t/wOkXDb7GUZ7qbRdGUmUKDfcr
	vCh8A9oDc1T2yNt2of+3ycPa/E8icQlnS+XtuKw/+luwq8xyNa3on+jLRZk4CMeiSeRScv40jtU
	6RBthfEynAGeMPyETAMTuFl2xGNe8h8NpJdVp1sQlBtP5cj+9YNvCmVtEYE5BUgfvDENyZ0Z5e7
	OHxY+vEfWmyZc9KsozX0LACpGRtv/bmO382yUpCx+nMbz4eLF0eaaN2hAoYNUhO13iy8Z6eOaBK
	6BEUjrjaIMMd0B9wUiOtGW6EO8k9zWWxgvPR1j0vxE69QQzluZWrvHI8qzhaZ7hAmcxR61Eiyy6
	C2LNtCGeKe/uNX+FEMIpbbjZ6tHA44gzATkCj7Nrx+Dum6Prjxg=
X-Received: by 2002:a05:7300:c86:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a57151d86mr960753eec.0.1797390005038;
        Tue, 15 Dec 2026 19:00:05 -0800 (PST)
Received: from wg-vpn-sf2 ([138.197.218.192])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm8614775eec.11.2026.12.15.19.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:00:04 -0800 (PST)
From: Vincent Li <vincent.mc.li@gmail.com>
X-Google-Original-From: Vincent Li <root@gmail.com>
Date: Wed, 16 Dec 2026 03:00:03 +0000 (UTC)
To: Vincent Li <vincent.mc.li@gmail.com>
cc: Huacai Chen <chenhuacai@kernel.org>, Tiezhu Yang <yangtiezhu@loongson.cn>, 
    Xi Ruoyao <xry111@xry111.site>, loongarch@lists.linux.dev, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] LoongArch: Make ARCH_STRICT_ALIGN configurable without
 EXPERT
In-Reply-To: <a65732c6-95fe-4ee-c297-45b4c3551e2@gmail.com>
Message-ID: <6223a842-594-13a7-ef83-d023be7dc656@gmail.com>
References: <20261207102129.29681-1-yangtiezhu@loongson.cn> <CAAhV-H7NA=-bdQUjRwqpX+H0J1qi2yOcbrzqiWBh98-1crt3iw@mail.gmail.com> <a65732c6-95fe-4ee-c297-45b4c3551e2@gmail.com>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1713394806-1797390004=:8145"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1713394806-1797390004=:8145
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8BIT



On Wed, 16 Dec 2026, Vincent Li wrote:

>
>
> On Thu, 10 Dec 2026, Huacai Chen wrote:
>
>> Hi, all,
>> 
>> First of all, as I said again and again, don't mix kernel default
>> config and distribution configs. Distributions are free to remove
>> strict align if it is supposed to run on UAL-capable platforms only,
>> but kernel default config should keep single kernel image rules. As a
>> kernel developer, you may meet any kinds of machines, a bootable
>> kernel is very important.
>> 
>> 
>> On Mon, Dec 7, 2026 at 6:21 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
>>> 
>>> Currently, the prompt of CONFIG_ARCH_STRICT_ALIGN depends on
>>> CONFIG_EXPERT, which implies that ARCH_STRICT_ALIGN is only
>>> for expert users.
>>> 
>>> However, most modern mainstream Loongson processors natively
>>> support unaligned memory accesses in hardware, making this
>>> strict alignment requirement unnecessary on these platforms.
>> 
>> Even if 99.99% processors are UAL-capable, a single bootable kernel
>> binary is still the most important thing.
>> 
>>> 
>>> Removing the CONFIG_EXPERT condition makes ARCH_STRICT_ALIGN
>>> a regular configurable option, which will always be visible
>>> when running "make menuconfig" even if CONFIG_EXPERT is not
>>> set, allowing normal users to disable it for smaller kernel
>>> size and better performance.
>> As Arnd said before, CONFIG_EXPERT means "you should really know what
>> you are doing", which implies that if a user build a unbootable
>> kernel, that is his/her own responsibility. But if you remove the
>> EXPERT dependency, then an unbootable kernel is the kernel
>> developer/maintainer's responsibility.
>
> I recall I need to have CONFIG_ARCH_STRICT_ALIGN on when testing BPF, but I 
> am not aware that I need to have CONFIG_EXPERT, the config I borrow from 
> Fedora may just have the CONFIG_EXPERT on. I assume there is already some 
> kind of message clue to notify user to turn CONFIG_ARCH_STRICT_ALIGN on, user 
> need to turn on CONFIG_EXPERT?

Never mind, I just asked AI and AI gave the clue.

>
>
>> 
>> Performance is a goal of distribution configs, but not a goal of
>> kernel default config.
>> 
>> 
>> Huacai
>> 
>>> 
>>> For example, disabling CONFIG_ARCH_STRICT_ALIGN with 64-bit
>>> defconfig reduces the vmlinux text size by ~583 KB (-2.35%)
>>> and total size by ~602 KB (-1.17%):
>>>
>>>   $ size -G vmlinux.before vmlinux.after
>>>         text       data        bss      total filename
>>>     25396168   25552384    1788916   52737468 vmlinux.before
>>>     24799352   25542121    1779700   52121173 vmlinux.after
>>> 
>>> Suggested-by: Xi Ruoyao <xry111@xry111.site>
>>> Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
>>> ---
>>> Previous RFC discussion:
>>> https://lore.kernel.org/loongarch/20261205100121.3605-1-yangtiezhu@loongson.cn/
>>>
>>>  arch/loongarch/Kconfig | 2 +-
>>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>> 
>>> diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
>>> index b5ed4881d3c0..0ef660594022 100644
>>> --- a/arch/loongarch/Kconfig
>>> +++ b/arch/loongarch/Kconfig
>>> @@ -603,7 +603,7 @@ config ARCH_WRITECOMBINE
>>>           You can override this setting via writecombine=on/off boot 
>>> parameter.
>>>
>>>  config ARCH_STRICT_ALIGN
>>> -       bool "Enable -mstrict-align to prevent unaligned accesses" if 
>>> EXPERT
>>> +       bool "Enable -mstrict-align to prevent unaligned accesses"
>>>         default y
>>>         help
>>>           Not all LoongArch cores support h/w unaligned access, we can use
>>> --
>>> 2.42.0
>>> 
>> 
>
--8323329-1713394806-1797390004=:8145--
