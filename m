Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500000;
	b=J+zcvDGyKIJZdag2/+ZW+0L8bYyYu78kR9PFra8kSlWOtdalPw7+eYP1yFmPGZHi8pRN
	 6ysFt7wxGD/OnhxaxGRlkysfPabOBLwY6JQBLRERDEEIgOkeNrQFbDbS9C2kNADNJsTt1
	 ppKLfJTZCA7sG9LFIJyfnn0TfoXxX3xCSSASqOnYBZjiVocUDBwDFnp8/8t0hsUhQe2k+
	 WzR7bvCCYzmNu+wgpz+B7CIVGRd/jDg/Ke2fSQDKXsIAFxRHT0DOHHoCIu8kR74VsMwpv
	 nx+0Juff3NjHXdKVbgy16fS5WUoriAnMAfoQbRKSAglQOxkPtvJWBN38Yeh8H+LEYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500000;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V0t3TOjS2ku8VEe4sQsrA9tmhX/fnz9d4exX2tqOWKw=;
	b=1OVw9cuYmQ2jfjEv8WjBTZl1aPfJs0GV6QLmcUSZsJGz96wNCpVrlt+sYBsJv5y/UHCM
	 sAqDQSVRGZiTHPjVxmNqRaR9Prh7mCKxgJAd/3DrOkF6YADeEDej1GE5e6VAHEYObDHhk
	 UftIj6LpCg6rQizR/BhL/X6Cdjo5xlUcBZyRKObQof3rfqSem+CLjCujZM+tBceXvm7I5
	 9GeK9Yth3PhyIhHvg0DQUMcErCQ1gYZWyxU4YYyewKY3P5QLcx9Kj2+iRj1ZBri6LPk8B
	 OpBWFbPGPjMfMvzvX87U5jKMARf+tDER3z8iH/ZQ548ozHmoiPJLPpaPPBMDdufTijA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUDPVDtG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DBB606A33C
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 09:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUDPVDtG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540BE1F0156F
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 09:33:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500000;
	bh=V0t3TOjS2ku8VEe4sQsrA9tmhX/fnz9d4exX2tqOWKw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fUDPVDtGe3gUHzn/mfN3DHIwSbISE/Dcd4vZFzvI9Nseu873K7V4WBm1ApS8XHR7U
	 j+7nyGJjTtAlRvAsaeHxPZVBDtvuCIq9KdZwUFLNXJf9h/qUyvRmMbaJWpN9Ug8gEv
	 9LWQhaU9iNbYeUAld0gwe4BKrAhoaOr5UqWtbj8ztwRj+mvFBxNjry8JYP0+odypJ2
	 WzQ32r9LtGHHDrdsd3ZDS0ADW7qWSdQhg0MIo2NXTWu+ZVritKzVNiJRkF+diu0Ekf
	 PBbJvhdZpinVMSaZFrxfmSI/O26myAMnwFfWgAobAtKwVG7iIpRSM9GsrwDX0CYsbq
	 8ldtNaTJDc+3g==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5688a6079fso137719466b.1
        for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 01:33:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGo7CmpzW6JDAshvUMyzTAkPa3OThgzQPfuitUzbbSczGJGyoM0c5P6rbor2akbglLYDChbkQ/tPzw=@lists.linux.dev
X-Gm-Message-State: AB4q+uH2vqu+rnsTx+ee+VNmZ5YOeQHeqtGbTw7IfirjfKdKxMLFfMrx
	u84hz4DmdhaXJct5kmTfhC7abq19S9sc00+MNcqHUFWiNCd9C2kgtuOUhXYxcey1S2ERt1NHJJQ
	tVrknXL0N1ZrLfm/XBedpt/Jmg6isWUo=
X-Received: by 2002:a17:907:2dab:b0:c51:9b3f:454 with SMTP id
 a640c23a62f3a-c56a36fbfabmr89979066b.18.1797499999024; Thu, 17 Dec 2026
 01:33:19 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123043907.20225-1-yangtiezhu@loongson.cn> <20261204065654.13835-1-dongtai.guo@linux.dev>
In-Reply-To: <20261204065654.13835-1-dongtai.guo@linux.dev>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:33:06 +0800
X-Gmail-Original-Message-ID: <CAAhV-H57F_yULLYvVLcogQJ3jk6cSO9L_h6B=E7Ze1c_1=BuKg@mail.gmail.com>
X-Gm-Features: Aa3M54pxM7DLplgC1n4ifTWdKb1nNPzF7b109osvtWBSsQIXr-g3jPgYyzOfIyc
Message-ID: <CAAhV-H57F_yULLYvVLcogQJ3jk6cSO9L_h6B=E7Ze1c_1=BuKg@mail.gmail.com>
Subject: Re: [PATCH v1 0/4] LoongArch: BPF: Support instructions array,
 indirect jumps and calls
To: George Guo <dongtai.guo@linux.dev>
Cc: yangtiezhu@loongson.cn, hengqi.chen@gmail.com, loongarch@lists.linux.dev, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	George Guo <guodongtai@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:57=E2=80=AFPM George Guo <dongtai.guo@linux.dev> w=
rote:
>
> On 2026/11/23 12:39, Tiezhu Yang wrote:
> > Tested with the series of BPF selftests, here are the test results:
> >
> > $ sudo ./test_progs -t bpf_insn_array | tail -1
> > Summary: 1/20 PASSED, 0 SKIPPED, 0/0 FAILED
> >
> > $ sudo ./test_progs-cpuv4 -t gotox | tail -1
> > Summary: 2/14 PASSED, 0 SKIPPED, 0/0 FAILED
> >
> > $ sudo ./test_progs -t callx | tail -1
> > Summary: 6/89 PASSED, 6 SKIPPED, 0/0 FAILED
>
> Tested the whole series on Loongson-3C6000. These tests are skipped on
> LoongArch upstream, so I added LoongArch to the arch checks in
> bpf_insn_array.c, callx_func_ptr_map.c, callx_rodata_lskel.c,
> verifier_callx.c, verifier_callx_rodata.c and verifier_gotox.c locally:
>
>   $ sudo ./test_progs -t bpf_insn_array | tail -1
>   Summary: 1/20 PASSED, 0 SKIPPED, 0/0 FAILED
>
>   $ sudo ./test_progs-cpuv4 -t gotox | tail -1
>   Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED
>
>   $ sudo ./test_progs -t jit_insns,jit_insns_blinded | tail -1
>   Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED
>
> With CONFIG_ARCH_STRICT_ALIGN=3Dn:
>
>   $ sudo ./test_progs -t callx | tail -1
>   Summary: 4/77 PASSED, 0 SKIPPED, 0/0 FAILED
>
> With CONFIG_ARCH_STRICT_ALIGN=3Dy:
>
>   $ sudo ./test_progs -t callx | tail -1
>   Summary: 3/76 PASSED, 0 SKIPPED, 1/1 FAILED
>
> The only failure with CONFIG_ARCH_STRICT_ALIGN=3Dy is
> verifier_callx_rodata/callx_rodata_misaligned_read, and it is not
> related to this series. HAVE_EFFICIENT_UNALIGNED_ACCESS is not set
> then, so the verifier checks alignment strictly. The program is still
> rejected as expected, but by the alignment check first:
>
>   misaligned value access off 352+4 size 8
>
> instead of the message the test looks for:
>
>   read of 8 bytes at offset
>
> Reviewed-by: George Guo <guodongtai@kylinos.cn>
> Tested-by: George Guo <guodongtai@kylinos.cn>
Applied, thanks.

Huacai

>
> Thanks,
> George
