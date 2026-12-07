Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640719;
	b=pg/Dbr+/ylmHB6nrsd6fNU9DtyP76H2v5XlZvkAxNUjpNKm6U8DFAjPxWlwy49fbBq7T
	 k9+gu8Gd0us23u1ryPJbnF7zdNPZNLzcTCG3fBcvP4bMg7KrpDMiKtZgpYbhAd+5FyKZR
	 b/MD+xOzNtvqasiNFSo+EEG46JmnvqDlIv9eGGsvM4YZn5ZyPCL6m6TeuSeL1ZGW6xwdQ
	 qNXfq+lSBLcdKRc5shDPRvDm02LPNLr3AUd/m9MQBDLzGyA6VQjyvqhadNNtqCYElLBdO
	 MlA+1F4vbh11qlrIjxl9zHH3WvN9RtjYU3W3OjIplwX3Z41HWR5yan0ecD3PHkc9ppQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640719;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ne+TjuIWNVkpJLVL9Tm9XsRN0aumOV3AonY0/+Zq4F4=;
	b=wfbOZp4i4fmuZIjI8FrcUgvGYIgANqxaFsMw6ld6BB2RV0c4z1IL2SPvvqEjqaw3eLvG
	 7lUny9K/khrjrOaYdJtf5j+vd0xlhNalx1HZVT77kaR/eyDXWh1cc6gy72BT2JaRQwE8N
	 YQ7zSNVu9ua0X+H27uN5i9j/Y/fIUXQdKBjyiQ6KAgEVKCcjFv+3qUEkaSkfPpZvL6/eh
	 Vm+uyvlOLouNUD8R4ah5o2I1q62HwGdCPQ8jh+g6s68fH0awMQURIlRjcWeTPVcjRLuTb
	 Tj8aaNPi+upo+NT4fB1OY/39eANj93SfN4Elx+iKatO70+oFMAm3w3pGgYP3nQgbYag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D9D606A31D
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 10:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f02042fd22so1481867e0c.2
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 02:51:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640718; x=1797245518;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ne+TjuIWNVkpJLVL9Tm9XsRN0aumOV3AonY0/+Zq4F4=;
        b=qdiq8i3oqiWNI17E+RM2d1UrtQ/4Wt1nij/hSxnz3SIGHTmZSC96foaEmZlwB/PY2l
         rkKwsVtjkL0rklvmc34dovGyePcP+CHcDK405vQgrgVHnfHhRJ0RByPDu4yHistzZ+Px
         6FjyzYHR6mH/reqjkLkrLzfBy/k8X1maPZb4AZGRy7JgSBapxROXb/RzqDzVBWTMeI9I
         RFW8/mIwxRYTGwdxMEefO5SGvYlIBWu9cUuqIowMCFqRVaVrqNy5ucJ9HwvH0bWtwAKv
         OH0i7xbQJ8g8Csp7e7swkMfSwQmZzsRJq7e55EXAFDm/MnN33s16t7fYfHGnUQOObDxF
         0F3w==
X-Forwarded-Encrypted: i=1; AL+hErEhah0ZaBKhPTO49LnUKQLpEqBXhC9a+HLPWqak7VBB74OJMYBbbnahRitrCCpu5tBzglqnsotK9Tw=@lists.linux.dev
X-Gm-Message-State: AB4q+uFqy7dbqvqimNmKZhg6T94kjNKWaikmfy8BWhi5AUK8sNY1Rxnb
	4rJdQKvN1WrkjYMpD2gJXExl86oExWkQrsrqn2r/IZZVgjmaiEWmjEFeDaVFIkTV
X-Gm-Gg: AZFdTZduvdRdBPfWg1MKqfF0+BviM8bIXJBOwuTp2NhOPJ/eA+Q821CNG3tv04oa68X
	K4R6KephcjbZoIHuB5zFdxRMOn1AcT9laIeu5EP50McNuQkeTqy6cDWYWmwDhVYFHq2/vf34P6a
	qCWUd474k7n5uYWrzRxiS+2KNSWLqXyNf2yjIUOsJiE/0eonUfIKkZonGd0q2EEeIL1ULdEABIm
	t1pLrfnptPGqgwGhwijGAJ9EyTDziRhUkqvKRkmwnxqJJEbBjv0L8I7+rb62NrCk646JXRB2mLX
	wGlm0NOtIUYQPwalRG75c5aDwyTGt/QNZuybZBaVTxPBR2IvD8R0ewwHLApEKwjHKM194GZUo2+
	4JXK8s+TVGjumJ6Ygzt9OoRyHKz6272EmeLaHuW4ARM/qez1nfm/b9Pmkx0g+7sJ4RWMvZVqNSD
	/2VekVms0lkooO4rkVgKZaUNAGq5ZWhEGpIfMrOGqW+ZmIyKxUpPjGzFQ9Po1Te60m/5yXdXchY
	0gyG2PIrcOB3oecKrLZ4cuUqCD3zEbyqljQBIidnvHXEt9pIgtxKsygslABh1LosBUfbuixOHuq
	QXMI4uCVQ2fGTiBNrNqW23/sqtjHFj7cuAM+iP1XdZ19zrl2fb9csHBXLMS5cuklBg==
X-Received: by 2002:a05:6123:3:b0:5f0:1453:12ed with SMTP id 71dfb90a1353d-5f01d0ed187mr7012237e0c.6.1796640717969;
        Mon, 07 Dec 2026 02:51:57 -0800 (PST)
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com. [209.85.222.42])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3bf4d6sm5678745e0c.10.2026.12.07.02.51.57
        for <loongarch@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:51:57 -0800 (PST)
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso1829680241.1
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 02:51:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGprPCy8XEJY6aOHM+RcQck8/+pzLupUomEa6ksEeVzm8kep4Z+suPsulTeyVKlGABtg5AtsXf2GfQ=@lists.linux.dev
X-Received: by 2002:a05:6122:4697:b0:5f0:d6f:75a with SMTP id
 71dfb90a1353d-5f01cdfb8d8mr8966818e0c.2.1796640717555; Mon, 07 Dec 2026
 02:51:57 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261116035907.4215-1-yangtiezhu@loongson.cn> <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn>
 <DNASQAL4SCCB.2FSZNY7167QWD@gmail.com> <143195c4-835b-3237-332a-21b0c1fb077f@loongson.cn>
 <DNCJ2HIRGUSU.19RJQE3WO4QTZ@gmail.com>
In-Reply-To: <DNCJ2HIRGUSU.19RJQE3WO4QTZ@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 7 Dec 2026 11:51:46 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVcjiX=Ne7d64tVxXpaiC0wmJFFydV44m6LqjfoWOZ2nA@mail.gmail.com>
X-Gm-Features: Aa3M54o32lDIPv5r0nNfAZbqkxL4zHiipSW7B88aKTAonGRJ-O-KkkG1PW6AFVg
Message-ID: <CAMuHMdVcjiX=Ne7d64tVxXpaiC0wmJFFydV44m6LqjfoWOZ2nA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 0/4] selftests/bpf: Handle unexpected failures
 on unsupported hardware
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Tiezhu Yang <yangtiezhu@loongson.cn>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, bpf@vger.kernel.org, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-riscv <linux-riscv@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi Alexei,

On Sat, 5 Dec 2026 at 05:51, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
> On Wed, Dec 02, 2026 at 09:08 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
> > CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS is not always set on arm,
> > loongarch, m68k and riscv:
>
> selftests/bpf/config.riscv64 has
> CONFIG_RISCV_EFFICIENT_UNALIGNED_ACCESS=y
> x86_64, aarch64, s390x and ppc64el select it always.
> So every config.<arch> of the selftests has it.

arch/riscv/Kconfig:

    config RISCV_EFFICIENT_UNALIGNED_ACCESS
         bool "Assume the system supports fast unaligned memory accesses"
         depends on NONPORTABLE

selftests/bpf/config.riscv64 indeed has:

    CONFIG_NONPORTABLE=y
    CONFIG_RISCV_EFFICIENT_UNALIGNED_ACCESS=y

hence it is not guaranteed to run on all RISC-V system...

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
