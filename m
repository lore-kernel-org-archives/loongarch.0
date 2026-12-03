Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267401;
	b=AKExz/Nv2UOd1tfrX8OtvF4IhD6x8054vKyAsnce+T1wUFh81niwz9QTr/h8cGQgzK63
	 WWw0xe1GGZo3Eb6zqE4IVvY+VHNxUVdWl0Arb7mC7uLspE+0nz3d4OnjRmoIsXgZ+8zQB
	 UgajuPmrqYM1Lz85xBIQcs0yDGhqE69Ye7Ti5QwMnPi02rpPhUZXL/kPEAvPblA2ArE5v
	 hzfrEQ8B7iXPqBj0YUav4G6DPjMBIdfcLn/tNHnaBiL2AlPcHM9MilHBKurbEdmpHiD2X
	 Gj2d+BpS7WGR1cr7QOGXjfz0BVvXtv/dG5id+K8UbLX2w/si+WJsmlL+mi4Z28L36sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267401;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rBjKJ7ex+iRFSbzrOPfvPE3PmYmB9WoLhbxIUF0nzd8=;
	b=d0TCWSnfMSlkSe49IO8gmIheEHErYOBKtU2ClMgAK8xwLb4rUQJUarqSl5TfT140hGZC
	 TKcwrbyK2/w/jZdbSjL8Ebhbjh7zgnvPX/0fiJuUI1uyjFTa3yuQxq6Ye20w9XHcCrieW
	 4qT1RrmxGhGPQ6GR30yIlWvQtogrs1Cc/gntQkAZe6U1xljSVn9PwSLtAnoN8liQmU08w
	 dMt9q0oHP2KZS9+j8lWtB+YAmQj9tGjNNrPHtgXcW8xY9enGGOCS2aLBwX2GLpt9s/joR
	 GMYgTwo4v2waVvAxpwN8NU+dfMezrzefmfNiGGFaG+CMq7g3k0li4Huye/FM918D6Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fU0oxoq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CB9606A32D
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 03:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fU0oxoq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72E7A1F00919
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 03:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267401;
	bh=rBjKJ7ex+iRFSbzrOPfvPE3PmYmB9WoLhbxIUF0nzd8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fU0oxoq07+FhYKcKOqea7i7SgPj3PeHxDKFD8CmipDPNTfELzzmxv3vor5+Kegbfo
	 a7gcmJ7qGqeKRu9iQiBNtI3ucMrn0+l5wAdf9BzU8kFpLi1R3z4blsh8MMshp3CdC+
	 2LjvxAc7rzZRDB7snSHI/SZjgvDsmKcLk7ItTlaupgYAUpxtnNDXE7bOf/us2qQVBt
	 Gq4rQspjLytO0vvddqX4NJhiEKXoyezQElgBVVuDa2mvXg0kLKWs3whf0ly8z4xN2p
	 QheZPIVMwtWwiq3al5Fl/rvQjCwuoyWcs1UFxaGunA1cbox4TZOsMpcQAfgSvTjkeo
	 pLZr57topPBMw==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so20680992a12.2
        for <loongarch@lists.linux.dev>; Wed, 02 Dec 2026 19:10:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFByBDrsIiPdBG59CVFSRgjt8dZdYUzcDQqRRXlxi9Suj4m4/Sn838JRpfTzJINkJhcdgnL+3R9iZg=@lists.linux.dev
X-Gm-Message-State: APuU4Z9VCKc96JXR2Ydtng2GjaGCFrlq5T713GBYDI/ui/p641FqBj1A
	6kOZb3xJlHLeqnzSJiXeyyS6sUYU4DOPNjwDpwQQNLxwpLNm0B/4n1t/4GPKpyK/3sWOgHnWqip
	nSG2nwbnWBeg2J440Ivi02U10dYWDUHE=
X-Received: by 2002:a05:6402:4593:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6bc786e8af5mr2293052a12.33.1796267400064; Wed, 02 Dec 2026
 19:10:00 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203025641.2002830-1-chenhuacai@loongson.cn> <77279163261f17aff1ced93152c4ca5d68102c85.camel@xry111.site>
In-Reply-To: <77279163261f17aff1ced93152c4ca5d68102c85.camel@xry111.site>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 3 Dec 2026 11:09:49 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6=h-7bi=t9AqOyVK0xbuOY66qXYazWiPqWLpnc-S_6Eg@mail.gmail.com>
X-Gm-Features: Aa3M54pnRdilJkpy1xFQNx38zyQR4kXYJj0672Qbr2UWb48Fhk0QWwaY55DQADw
Message-ID: <CAAhV-H6=h-7bi=t9AqOyVK0xbuOY66qXYazWiPqWLpnc-S_6Eg@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: Detect WriteCombine (WUC) instead of config
To: Xi Ruoyao <xry111@xry111.site>
Cc: Huacai Chen <chenhuacai@loongson.cn>, loongarch@lists.linux.dev, 
	Xuefeng Li <lixuefeng@loongson.cn>, Guo Ren <guoren@kernel.org>, 
	Xuerui Wang <kernel@xen0n.name>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Tianyang Zhang <zhangtianyang@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:08=E2=80=AFAM Xi Ruoyao <xry111@xry111.site> wrot=
e:
>
> On Thu, 2026-12-03 at 10:56 +0800, Huacai Chen wrote:
> > PCIe host controller from Loongson-3B6000/3C6000 and newer revisions
> > of LS7A2000 supports WriteCombine (WUC) now.
>
> We've accidentally enabled WriteCombine in AOSC OS kernel configuration
> and we still observed display artifacts with AMD GPUs and crashes with
> Intel GPUs on 3B6000/3C6000.  I don't think this is real.
Cc + Tianyang.

Huacai

>
> --
> Xi Ruoyao <xry111@xry111.site>
>
