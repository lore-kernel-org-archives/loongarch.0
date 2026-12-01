Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153348;
	b=peGpOnL4Ww/rA18IGK547EebwATZLCSn/KHZJ6OUumJI/ggNAQVTbRysXPt98NrjrQsr
	 gtPb3KD/34ulbad8C5cxQrl9lQEVsUJcV6tmpqmH8V19nELXRRHTENCoslJG3i6F8V2ZJ
	 wiUzmu3VEgotpaTzArAYGNpw0TT/MT6mtB3MZ6QWg1/lW3usdOgW08OApG8FJJnoziShl
	 uGM9a8GdBqYKnajguAPKIO/8eUkvjLqKrzTpV8defDPaXgTwfAoHdKHSu9u02KHH3e2+l
	 FTnlbXy2Z+3yStUP7qPtywWsaW8DMIQqJRJ4pfsJgyCD1e1rcoqBwdFDXzpmBy8iiIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
	b=xtDT2mcl8taz1xgbkVYcOTIfxldSmOaGflnQB92CvakM55gShuT4ia/e29cAUAz4/DNU
	 0X768gafyzAt89OeCzkYuoS3Ivqx1GyrrDBWxgYzTqbJeemN6cmKhlAmqQragDTXywQNb
	 ymKzoTPs1QqrwD3VoY1y9GcoLGodaO3wrdDS+106nFV5TjafQZDdCfBsX/MdIxh0yqnJy
	 QUumEvXTTPhkp6+JgVGGZTzlMzvLC4iwktftvUE7dNcJopGkSi+FYTpFAdt/VOyqxegAs
	 WZasCC88LPWhrH6cj5WZeclaARb4W36W+kMB9oDtWyI0caLlZp8Z/PRT9KY28ADMrwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bwyEJ3gz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74371606A32C
	for <loongarch@lists.linux.dev>; Tue,  1 Dec 2026 19:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74371606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bwyEJ3gz
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so1720a12.0
        for <loongarch@lists.linux.dev>; Tue, 01 Dec 2026 11:29:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796153347; cv=none;
        d=google.com; s=arc-20260327;
        b=fuTbGdLYkoZfcASkUb0eUgCxByWetURLJJbeqe/1RehCaPmcK8bK2Y80w6quU/PowB
         pZR+JYKXcVSvln5QlENrinVYptSaiDkb6pVyh7XIPR85DuxMdESac1slP4J0wZV5s5dp
         nQckFr8tqT7xJ1RtcBJQB4WI/08tZaxasO0Pwfqw/Gfcb0spIW7zqK/ifyTJZfiYBEg/
         lWqk8dwbPJk4BT+bjj8uqVvzANZvEuIrHN6Ub9o1Eq5vYyF64weIUgpT9SrSFMZWuhEW
         ljgdMuR2nsRuJen+D7EIkdUvtUQ5KNHaVOLUO3FtJgFymajdbJagKoGoVxYzXaBul9Eu
         dGoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        fh=UY71LwWu/qnmKDFLSFfONN+meR8PUKb6NAa+6lIVLDM=;
        b=ouSDk2IF0s8hBMmQBEeMD+GcYxAMQIgB0DuiZEZBVHlOP/3dFKGUpHO1veVe2E9aJg
         zeaLZ5yRGKitPdfl7GfhftqwokDYd11ARJ8BiSvFVEMQqVgVhjDzlNPqa3BVarGTzLfV
         +w1HuadbE+Rio7zdY8c42II5y6KBoDq+vIVuRORPuzHCKW1tjYYTbCjCKOyaIFd0/IWb
         T6BsJQatYjC8ICorKr3TUMzKb0+QaQiZtzZwA2AX2X218ZEuUXhlrxJI+G/jdEqhKL8l
         tyeJTS0hiNimDZ4Lkxe+by82yoEX09I8rU2v/GXz1Xa/ppux4kiwy93iLBK+iWNmMCsE
         DwCA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796153347; x=1796758147; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=bwyEJ3gz5NZDhRBsz67Rb1eBkV0SFgNYWU++OxWJ459pgdjJrsQBLo0ZMrGY3ZBwcm
         hk0G7Za4rZiobQK+ESYhU36vKpAaH75TIVyGFRfFANv6fCycFdLih//XLAqIK9pTT3L8
         GhOb1k/bNXYDI0MqJdYXhL7pqWsBN3KexL/tSjYvl3/rMSdQ02JYKeiJf0eWbD6j7H3m
         g7BIG/SoFGtZ1qhojQuG8VdOJ7U2mBwxTQx8WXiTPXy4VTpXnwTmRFGii9Rw/A0wWGOt
         w4epHERYFwi5DEDbrVToYqr+7ZMEgd5ZyQX9i9xc1Q17E7RxP0VEI5e1PwFK9v6B3aRB
         fjUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153347; x=1796758147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=aXrrkYQsopSmZ/3J6syN5HghLPiVuw0AbD9cVXrKVX5FSqLBmKWLCWA0ud27CP+93K
         H1qY7J3GktgM9hAFTIlObdvu4QttZ37/6DxqlvplWryPWAROk7aRx7w3p8FYv2Mp5ibM
         FE9lfl3/q32RhIenu7OKOzMyb19cgiZ2E6mirQT1NZjqz06h/SWXgdvwl6vtnrggGZ6/
         GOJfuxlOlMJQB3VS25ZXxx0aOcN3w4JJoKIOaJFDh3pLWAQG4fharf2wGEfFWqZOy1Sl
         Aco8724TA7oGtpigmqOKafF9cINjQThcujLt/V2iQIstQNjyTYP4jImtj0aDn9rBlwce
         bEZQ==
X-Forwarded-Encrypted: i=1; AL+hErGwH9HqGqvBdjnqYcz9uHrLlWvipOa5LdjtyrJA8pSE11ibrzqSODmpM4P2GBRk7z8z5/2dVG5qGVg=@lists.linux.dev
X-Gm-Message-State: APuU4Z91q/RG9jvN5Z7x51gUsR+XIBwPdFUc26LKdemmixhspGG/5YG0
	jDhaaAJ+YObz9Ovmvgsb4m4M/7304L82DygbF0j7wOtmjSlZvTbW2yicHRmHr+VFQX4PipFEqbQ
	PvksAF6VHoQQ/bQW/BNSmRHayuhMiGR48AAkgoCE9
X-Gm-Gg: AZFdTZfGUsBYqoCOH5jipdBoui5MaoRRMRWwWoKBKFNp0n9bJNEvzaKB5VDWmF9A4PL
	+ApkjheHPx46ySHMKvMyI18/xWj218XJefM2hk8+Sfb8PtnnFWv7nRK3I24l7bJp+XvSpVxqpoh
	CDHL2tSw6uksp/LHZ3xvH8fBgx3uQ9fZlUMa0tO1VVX8wNUBQ1wUj8OHRCY/ga80yGADAEcPUn/
	+tOkaY/it0gEycxeQa9WCYh0nN86i+yAm18Yl7xzlXSVz9X/s1i31JKIUW7HeFRROE1dvB7QWkw
	Leo/NiXWzwNIcB+2a9TwrWNnUX3f7A6eD45ttbu9cr/rmQNHLZmRCEt8phjtamQFs30KNcOIHm+
	1rjHqyIhViIYdh/0esMgtNY0CGJLEfD1v0sxvwpa2tTRIbdzuYu+QcCA1rvFRyJ40M2LlFTeAc2
	IgN1hXiZTNlhgyTjdZL6iHwqur1q8=
X-Received: by 2002:aa7:d841:0:b0:6b5:65ef:440e with SMTP id
 4fb4d7f45d1cf-6ba6edd314dmr633772a12.12.1796153346015; Tue, 01 Dec 2026
 11:29:06 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129202203.1183277-1-surenb@google.com> <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
In-Reply-To: <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 11:28:50 -0800
X-Gm-Features: Aa3M54rUQgmXSqlzzdQy3_By1AolAevrwMKQbYZJlwBZEBAnZOKt3EjOImQmDOc
Message-ID: <CAJuCfpGoBMP_+KyNHmgKWFJnah2_vcE3qAMmoVo3ZGyCcCakwg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: separate the fallback to mmap_lock from VM_FAULT_RETRY
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: akpm@linux-foundation.org, willy@infradead.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, jannh@google.com, 
	ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, 
	ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, 
	muchun.song@linux.dev, osalvador@suse.de, dave.hansen@linux.intel.com, 
	luto@kernel.org, peterz@infradead.org, linux@armlinux.org.uk, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, 
	ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:08=E2=80=AFAM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 11/29/26 21:22, Suren Baghdasaryan wrote:
> > VM_FAULT_RETRY is returned from the page fault path for two different
> > reasons.  Usually it means that the fault handler had to drop its lock,
> > typically to wait for something, and the fault has to be handled again.
> > With per-VMA locks it is also returned when the fault can not be handle=
d
> > under the per-VMA lock at all and has to be handled under mmap_lock. Th=
e
> > architecture fault handlers can not tell these two cases apart, so ever=
y
> > VM_FAULT_RETRY from a fault handled under the per-VMA lock results in a
> > retry under mmap_lock.
>
> I think having a separate return value makes sense.
>
> just wondering, whether something like
>
> VM_FAULT_NEED_MM_LOCK
>
> would be clearer while we are at it.

I'm open to suggestions, hence marked it as RFC. To be clear, this is
not urgent or critical. I just wanted to post it early to get some
feedback.
Thanks!

>
> --
> Cheers,
>
> David
