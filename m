Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.208.246.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267289;
	b=c549LftzBN7jxSZFpqcO9ATL32XfFSdwVbfpJjZzlgXkOo957B33I7gNd9O43nLQm/Qx
	 KbQF6tHCSJRDQioLE/fklvbtwTzgqLiEpXhLCSFRCc+WREB/GpnOJfgjln+PWP7ReYnVG
	 BZZKj1LW6ElcCQrdfdpvb48t+r+OxL3SomgDUexa7vjbn7vGz1GWKWKRMPRFDFup9b90T
	 Bt393jsln3/FiupSv5Ycr55jep5BIuX2kLwka+OIfCFhio1N3qhARXOEorPqNGQ4J4U06
	 GgXGcfmKjDfNtEtcBO812UINOorinVwzcpvzxEk4NLyZkbUeJzSSZsHXRLyP2bHNXEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267289;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=1jh+0fYuv5u/zLNCljG8Rk3audI0Im2V1iJ0xMY0Ias=;
	b=i8UgIZ4Kt/DIU66HfhaJk5/Rjs/X7X2TfJzdEA8uXns0FDBEu4/4PjVL0q2W0IEqbTir
	 S7/FWzl+FiIdOs/H48neNVuarpxmX2NiSvp4GQ3+oxZKWFFTfrk+txnelMN3AH1WnOnw6
	 KHeEZyFvP3aGKJTRMItoQpM/8olWeycQu/m8tW9fOZXDLq8WGdPk6OS+0rCiPkcNOywWg
	 DdbJxOjaTvtGQalKpE1lYwQ0xq8JiEsupXQDvJ+eYhFOLiXpwJRi/XK2X4S5OWbKHkZ9r
	 nqdrM+02iNA2HtWpoYrRZ3HVkLjmqsQ7NhEsWrp3TlL9FIH1XN+Ue0Q6i3uv4rSax3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xry111.site;
	spf=pass smtp.mailfrom=xry111.site;
	dkim=pass header.d=xry111.site header.i=@xry111.site header.a=rsa-sha256 header.s=default header.b=ZqAccJBj;
	arc=none smtp.remote-ip=89.208.246.23
Received: from xry111.site (xry111.site [89.208.246.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CD1606A32C
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 03:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CD1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xry111.site
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xry111.site
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xry111.site header.i=@xry111.site header.a=rsa-sha256 header.s=default header.b=ZqAccJBj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xry111.site;
	s=default; t=1796267282;
	bh=1jh+0fYuv5u/zLNCljG8Rk3audI0Im2V1iJ0xMY0Ias=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=ZqAccJBjDVsOqSUaLswQryVty0EABmfsC+36f1iG9TsXn22G5s5wEVKuWadRTLsqS
	 Rp9wl2zxe/u+CpYI7D+bioH5ITGayh9adbaCtfg/3TCteUBFn0ytwCD+01ImhXGBdH
	 5uQvWMdlYY4Se1VFIJXMlr5Ib4cM1/ReDyK3dZWo=
Received: from [127.0.0.1] (2607-8700-5500-e873-0000-0000-0000-1001.16clouds.com [IPv6:2607:8700:5500:e873::1001])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (secp384r1) server-digest SHA384)
	(Client did not present a certificate)
	(Authenticated sender: xry111@xry111.site)
	by xry111.site (Postfix) with ESMTPSA id 5261C65EC3;
	Wed,  2 Dec 2026 22:07:59 -0500 (EST)
Message-ID: <77279163261f17aff1ced93152c4ca5d68102c85.camel@xry111.site>
Subject: Re: [PATCH] LoongArch: Detect WriteCombine (WUC) instead of config
From: Xi Ruoyao <xry111@xry111.site>
To: Huacai Chen <chenhuacai@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev, Xuefeng Li <lixuefeng@loongson.cn>, Guo Ren	
 <guoren@kernel.org>, Xuerui Wang <kernel@xen0n.name>, Jiaxun Yang	
 <jiaxun.yang@flygoat.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Date: Thu, 03 Dec 2026 11:07:57 +0800
In-Reply-To: <20261203025641.2002830-1-chenhuacai@loongson.cn>
References: <20261203025641.2002830-1-chenhuacai@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-03 at 10:56 +0800, Huacai Chen wrote:
> PCIe host controller from Loongson-3B6000/3C6000 and newer revisions
> of LS7A2000 supports WriteCombine (WUC) now.

We've accidentally enabled WriteCombine in AOSC OS kernel configuration
and we still observed display artifacts with AMD GPUs and crashes with
Intel GPUs on 3B6000/3C6000.  I don't think this is real.

--=20
Xi Ruoyao <xry111@xry111.site>
