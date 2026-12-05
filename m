Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446311;
	b=tMTPcVYeCl3fKV01he4XcpPZsuDu89DWORKCjzc43pj8CqyAnQ6kxs4GU0lFaeBC1Mge
	 9Kgju3eqiBw/krMdAiym3JUaaOiS4311kDMcHcnODe8vU5q9fv9DLt67m/DREU5vV4ibv
	 HlKc4j+vGBx0ftjtVfrJFrWQReESNRedUYh5w0sks7L6vrMUZl1u2uTI0zxUE1R8W6thc
	 1anYNpadGzeSS7CXSWmALWyEDHg8lTZaTlSee1jsdeoCMEqzBU1WKMunrwZWce01Hp7gk
	 Mgc7Lqvpcn1IVu9msWL55Ystz1X37HdQS9p3g1gl7M8ugUY50n5y6qW2S6puhRqxStg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=9kvZtwMNpAPLolTOKNLSwkrTUVP6pPS+miRKKmIwH44=;
	b=IC5cjWc2wsVYp+vVEzxdq+K3vDrsewreD07rk/Gf9TT88kNcWX+SOUmc+Uf4CJLDS3o2
	 U8AwxRQe4oeDqNwAVeIXszQRGfqHv8IpiU/8DeYJs39vZkVv/botBMXoQhRDxWeDjXvMN
	 //3ao7ntQ+ZeOruhX59vPSTD/MM6XvPs3D02d/FJDCi7t4q/D4QElEs21Pga017Ev9jau
	 vBrLZt/ZSnHM/8WK9qIhVCZwjz0o0ZfAWk0/+buGEIGRD5sJsfO5ZJWnAU5CoAicV54Sx
	 yTA50iWcng3Qgb8MxwfijilxpUOIczX/qpzX7FyD/J669FW27hvbbw8LAwQXqAWoybA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0foN8Za;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F41606A32F
	for <loongarch@lists.linux.dev>; Sat,  5 Dec 2026 04:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F41606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0foN8Za
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dfd7870927so68553b3a.1
        for <loongarch@lists.linux.dev>; Fri, 04 Dec 2026 20:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796446310; x=1797051110; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9kvZtwMNpAPLolTOKNLSwkrTUVP6pPS+miRKKmIwH44=;
        b=b0foN8Za5QMYvZu/xrKpJWGrmzPRrDMsLyzJvxxePH+0RjYqJ7b8gP8qYDpBOFILVI
         dDlGumqTkwCyK9KQlXI13lX/Q+9/TxtDdH9dBSstyw1PbKIjo+R6r0kJ978k8Al71rEZ
         RhadN/s9YYJ1Ahkx6OR0c3OXY68ZQik1v910l96/KflRTKFxhM54laEYKapSnzPrhBdo
         1nr60L0L1cHdo4McLiEcD/hx+5ZpGeZIZdF/j33wuuRlcZGOcyMn1VSqbztxkTM/9Hio
         +LaMYZJd1opVtfX9D0v4CipzhYhjZb8NHUuwy3vHj8W8AZ+VgRsjh3QEsi8viBaYHdBx
         8vdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796446310; x=1797051110;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9kvZtwMNpAPLolTOKNLSwkrTUVP6pPS+miRKKmIwH44=;
        b=X3OVJpqTZJol30+zTUiaUMeoXd1qt05RDUdB50y438EmN8NClAobPhHzX/oc1gKQWf
         ER0HSk5W1aIJ43jSN6GTu1cDPYBLtz4G31KkgElgrfX2t8tdZITocndlbv63CLxIx+fj
         vbTF/rvcc43bUBXDa3DuILFZ2TdP3JwDP8Tw2ftSBCRhJhOJWMVyllO+nYhtWclB6Mya
         9naNDB94ofGkwnpa3kNe5Y1UXRvZrfLNNl1+QKNQxriUJH4arhDwhm1+AJmOiiEMhvHn
         0vFxKGxZvjfj1xhbF2Jsc2Bs0lY7YTm8G4jHq8iojnbZ4x+d71xa0KFytdWEMrWw+mhL
         EzFg==
X-Forwarded-Encrypted: i=1; AL+hErFZ1DyYv8sv9S/40lZ0on5r2984O07sP3Yo1Zex7fJzEOnLW+I8ojr5mMLS3biYEhGjwEEdc0YP88U=@lists.linux.dev
X-Gm-Message-State: APuU4Z9heywFWpszdEjEbcLbQIUayuBzGvIeXdypE58+uWPjsByVjHqK
	wp1vLM/CrvUd0+ObgK5Kg5WBDWoq2sGCVT/EYcOeDLZTRB2rNioy1adT
X-Gm-Gg: AZFdTZfRqsGtueD516YiiXBADXSUBqO7KnU2mOZp5pe+E+m1tZM1EgvckpFIuGTMV+l
	UXZpJ4Fpw9uTjWxC1at/XDYjqc0al6untjkKq4ylN6MAJ1V15EMOXtlqunzoCi1tstxSSOrMT3U
	hnqJazD/GGn1ZyCLq5ougsIRTsFXsdUoBtCtfcLKuJztyuMXLhiTfp7o2SQl3ecv6OPupISmjbj
	W2HjEaFF/9nh5WdB6bY7cUwL6kbKXhcz7PFjDd8f/D/4YOfVijG7u+03cDPYqqbOSGo09tJWkI6
	RkFSvLJ1ozxDuF0lrovK6B45adVjOJT+p6sjTMNUtJY5S5sSgzauhwUDjZeH0+zzzhmKO/lqWCp
	fh3Xu5RrFhRafIDW3ZT0PCziOGWE10m9qRXRPNVtOqlWBT16kbMmJqVl2MKIzYWWcxY7IS1rnrN
	bIB+5At/VptP8tRKBnGrFvocUn17mPw8vkaLg7Y2Hf0ZvCc1wFHFOMj+UXAIAmMfLx86hlB044k
	pe+c66NNFPCVI0FUw0HvJ9CoaOIuFRGKifAp5qvNlPIAhqA3I0TSKfIzUUX8yTJuRXMCMzmquDH
	OqKoPTBsMSjia0/hz1fnFoDYQp03vqxY4A9A95pT2O+7Q9awjYsmXZGdK5pggxJzWRwMLXviuPR
	NWssKLt7kEqwjpEZZscqgQ/RDKTx9aUORSg==
X-Received: by 2002:a05:6a00:39a3:b0:8b1:3137:d78b with SMTP id d2e1a72fcca58-8de2e3dca71mr3600308b3a.48.1796446310261;
        Fri, 04 Dec 2026 20:51:50 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de135933f6sm2674080b3a.50.2026.12.04.20.51.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:51:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 04:51:49 +0000
Message-Id: <DNCJ2HIRGUSU.19RJQE3WO4QTZ@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
Cc: <bpf@vger.kernel.org>, <loongarch@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 0/4] selftests/bpf: Handle unexpected
 failures on unsupported hardware
In-Reply-To: <143195c4-835b-3237-332a-21b0c1fb077f@loongson.cn>
References: <20261116035907.4215-1-yangtiezhu@loongson.cn> <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn> <DNASQAL4SCCB.2FSZNY7167QWD@gmail.com> <143195c4-835b-3237-332a-21b0c1fb077f@loongson.cn>
Content-Transfer-Encoding: 8bit
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 09:08 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
> CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS is not always set on arm,
> loongarch, m68k and riscv:

selftests/bpf/config.riscv64 has
CONFIG_RISCV_EFFICIENT_UNALIGNED_ACCESS=y
x86_64, aarch64, s390x and ppc64el select it always.
So every config.<arch> of the selftests has it.

> Would you be open to taking these three patches as a separate series?
> If yes, I will send v4 for them; if not, I will drop them too.

No. Pls drop them too.
