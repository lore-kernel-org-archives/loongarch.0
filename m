Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499789;
	b=CIjPtXVfpXhKq7cxDtYCGB7/ubwQxBr6odzqGw6Tjzdwfh9u4cn7IKCa9DcASA6cL1H/
	 dKQp6xMXy4apEzUUpqtjc+TkVx+bdWI47UdVnE+enBykjLIHusB/FwNMPjbhXBaAWPSPv
	 CwlldeIjGkyhnHrRpz5DPRQuwGxLYuL89j577tv47Zyyeg7uryjFfOjhJEMYez+1RIPa0
	 YasuK/eOGAzOgvfnmwAEBz1ZiJPUTWUOxa13WdgDFbc0PkqbiVZHxYyVNXKqkb1CvYpZE
	 OB0V+GMGT4odZyjwlouxw8kO6DO+wBobJIGzJE6NBQ71Fy3t0KczgAUTZwXgbBYKncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499789;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kl8MdquuQN0mATR8AIkqwsTH5IDd1D3+01qtXiTHOAs=;
	b=yeiySHRS/0aLCeeoqnGDlHdZKQNK6f3cktu3Aadid6zrqP1C6G3wYEJQDPjc3GKLqaG2
	 bSR6/ZTqft0qlA7d5Z9i3QTSY07W7F8FdCti4oxUVQkZG0KZnpnXKtkfRrxCd0ch0gvxr
	 6RKbV4dfTszIOsGaxt7y3ENdXHRYjt2VMzUTwfH+FBSTny0l8LbmtxkkZ/2O3nRD/u6YE
	 9aLHXuLefLNFX1FwZBqh1u1fOie1susuTFVcdzDiwzOcP3ykwMxdDg8NWnL/a4EtrWz+i
	 fhhL4Je+avMxdpLax2SrQvt/obTIPjSKIguohp8yX6oiNMXQveAjz9YJ2ub+UpJ+Adw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTpzPdBw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D142E606A32F
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 09:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTpzPdBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEC041F01565
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 09:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499789;
	bh=kl8MdquuQN0mATR8AIkqwsTH5IDd1D3+01qtXiTHOAs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NTpzPdBwj2whIMAG8KiX4L+YfwNaILQO1T8XBlDmJRIZ1orGMTGsMqAh8NxJvGaR9
	 tM8/K15MnSr/KLU493D9YitOORpQrp0QYgbPTLFVJ4Z5Mbyav3PD4NINr/jBEAMF/z
	 gMgt/uw8SiyoXm0mLdu7n+PjmVFWh7YhKWlo9hsIn3IIw3j55o4si5P3rigDudpPSf
	 4w/7C/Y39GnSu15saM7wbvK3dxFhCpaMH9AQ4gMROSL/h6Q+j1IGwKWane/6MHDnwa
	 BPoOdZ1kGSkb+0BlYPyOMRVIhEDkQxa347P781Cvo1zQB34nZQ4Osu9BeKa0H/0EC8
	 KKAgznp1TMDcQ==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ee895fc8so87003266b.0
        for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 01:29:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFy+cc0rOs6l5lDX5FZ8yvtWOv029zx3yC+4u5/Xky3+LcsYhEy6+alq/eq7dcqNoU86LwqfFO1CHo=@lists.linux.dev
X-Gm-Message-State: AB4q+uF48/tgf9PlLfJg60ZVA0Y26gyIkQ6orhsYW4pQqdlVpx0LbOq6
	XstMCVf6NtuN52ps4BT3xbYo6BqjmnvCW00YdZuPQUFgg6ue9cZ0C2Q4dorHTxBoNS+4UoMWA+K
	GPakApXICpxDoEdPIxNlRkCbA9q45yQ0=
X-Received: by 2002:a17:907:9406:b0:c55:7351:eedb with SMTP id
 a640c23a62f3a-c56a35c45afmr81285566b.22.1797499788260; Thu, 17 Dec 2026
 01:29:48 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206062404.306981-1-cui.tao@linux.dev>
In-Reply-To: <20261206062404.306981-1-cui.tao@linux.dev>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:29:35 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7k7dOzpSOphF+rHt9K5KSGQWxCoO+nXGBJJ9O38btqEg@mail.gmail.com>
X-Gm-Features: Aa3M54p6KjAUSsnuBJylPwHPi6MqTbhRfT_nCpUz5BBJqN9S9olD6zMHklOU4qA
Message-ID: <CAAhV-H7k7dOzpSOphF+rHt9K5KSGQWxCoO+nXGBJJ9O38btqEg@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: Use pmdp_get() in spurious_fault()
To: Tao Cui <cui.tao@linux.dev>
Cc: kernel@xen0n.name, loongarch@lists.linux.dev, Tao Cui <cuitao@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.

Huacai

On Sun, Dec 6, 2026 at 2:24=E2=80=AFPM Tao Cui <cui.tao@linux.dev> wrote:
>
> From: Tao Cui <cuitao@kylinos.cn>
>
> The spurious_fault() page table walk reads every level through the
> pudp_get()/pmdp_get()/ptep_get() accessors except for the pmd_leaf()
> check, which dereferences the pmd directly.  Commit f93f67d06b10
> ("LoongArch: Improve hardware page table walker") introduced this line
> as the only bare dereference of the walk, so KCSAN flags a data race
> on it against concurrent page table updates.  Use pmdp_get() like
> everywhere else in the function.
>
> Tested on x86_64 host with qemu-system-loongarch64 -M virt (TCG,
> QEMU 11.1.1) and edk2-stable202408 firmware: the patched kernel boots
> with no functional change; the data race is identified by KCSAN
> inspection rather than a runtime splat.
>
> Fixes: f93f67d06b10 ("LoongArch: Improve hardware page table walker")
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
> ---
>  arch/loongarch/mm/fault.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/loongarch/mm/fault.c b/arch/loongarch/mm/fault.c
> index 2c93d33356e5..f54749cb5f2a 100644
> --- a/arch/loongarch/mm/fault.c
> +++ b/arch/loongarch/mm/fault.c
> @@ -58,7 +58,7 @@ static int __kprobes spurious_fault(unsigned long write=
, unsigned long address)
>         if (!pmd_present(pmdp_get(pmd)))
>                 return 0;
>
> -       if (pmd_leaf(*pmd)) {
> +       if (pmd_leaf(pmdp_get(pmd))) {
>                 return write ? pmd_write(pmdp_get(pmd)) : 1;
>         } else {
>                 pte =3D pte_offset_kernel(pmd, address);
> --
> 2.43.0
>
