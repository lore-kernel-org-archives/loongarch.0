Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338272;
	b=sjL+w05pypOurpXqFSfwVBvewFyXhzxiVtauNaYkSYi2BiGpo2IAxgAOaKbLYEsYBYu6
	 XRcLTjBM+hDFsolbHfo7RfI6mFt+Ip+IRN0c6Yni7Dm1e6lu74cikEP4dUuwvzBXWRTHo
	 AV1SFQXBYV6OIUhfFGc73SL4Y5pVZNYj2nvs1YtD18VBKeJDvjNSXhLC4b3D+Ev6Bu2oR
	 jqCsvljxKdysDh/6MXSKliwEKNB0ICOwwSq1YjxietbMRK1TZn47Ptt20aCD6CJtIWuDN
	 A9ZsSRuGGRiJeN1RlDvF44Z5/b1sAqCHz682AmgMTDK0hoJFjVmt1B8wAjNXg29mGHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338272;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=YyDMyaN4HleO65j/AmEmnRNviUK8D8xoHa1PTYYr6As=;
	b=OY7zmZejZqj9YJyI1OKvUbvDVdeLXxqH4gG4SRAf4tG4c/4hpa1n1hB0hlwWbGArLTxu
	 aFrBq+h8u7OCUeetjqcZB642KYFhUHJUJnd2k+yXHCloZdCwiumXOStzp3pm2TH5cElod
	 lrsSZbnSrqJ8UaT9wh1K8cKsOpbuUqw6Z7fW7TWwU4Tnv7L+jCi+pmZwKaJZYiIkUP+Pp
	 dKVcl0fisbXoqLRSQiD+nwIHNWEqt+daDNYcvZ6bkwdsq4apcn+1IDaRIGMxuyrCq5bQb
	 RxkHholTHj7TcffqzwAaeDhiPz6gegUuAEsaFScWYsaYtP5F0ijwie9oj1QqB7lWHIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIBQpFTo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00367606A31D;
	Tue, 15 Dec 2026 12:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIBQpFTo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36671F01566;
	Tue, 15 Dec 2026 12:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338271;
	bh=YyDMyaN4HleO65j/AmEmnRNviUK8D8xoHa1PTYYr6As=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PIBQpFTo3aEZ6UxcuhQSzSGTLEZXfH3WgjIKz5Ctu69S7/eWjvF4nvHu8To4PLGfK
	 A7w5sWEgwq6jZ5re3CMe3W3BOgObmCcutHEu5dgm6fsfx67Otku30q18k7PMRPdkb3
	 8SYBbPUCMbpBMMlWvqO5NrYYNQxTMyfUYLZ8vSiXHt1Uw5XbNaY8TwamKLXbzKtibi
	 KhvYt8BzqzvM7sWXF7IyVNGybqpebsTtGJqMZ4dgMumtfDlW1yMR077GMAA3qYqijm
	 NRfwDHxz0WqxRozstoNzz1uGIsmXMtU9ggJ+I/5itu9ie016O/GS4a68X2ev15BVYJ
	 dSEihhEsdQqDA==
From: Vinod Koul <vkoul@kernel.org>
To: Binbin Zhou <zhoubb.aaron@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 dmaengine@vger.kernel.org, Huacai Chen <chenhuacai@kernel.org>, 
 Binbin Zhou <zhoubinbin@loongson.cn>
Cc: Huacai Chen <chenhuacai@kernel.org>, Xuerui Wang <kernel@xen0n.name>, 
 loongarch@lists.linux.dev, devicetree@vger.kernel.org, 
 Keguang Zhang <keguang.zhang@gmail.com>
In-Reply-To: <cover.1792986696.git.zhoubinbin@loongson.cn>
References: <cover.1792986696.git.zhoubinbin@loongson.cn>
Subject: Re: [PATCH v3 0/2] Add Loongson-2K0300 APB DMA mux support
Message-Id: <179733826749.276377.6540028360975865599.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:07:47 +0530
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Mon, 26 Oct 2026 12:33:04 +0800, Binbin Zhou wrote:
> Loongson-2K0300 integrates a CMC DMA controller with 8 physical
> channels. Peripheral DMA requests are not hard-wired to these channels;
> they are routed through the CHIP_CTRL13/14/15 DMA_MAP fields.
> 
> This series adds support for that DMA request router.
> 
> Patch 1 adds the DT binding constants for the peripheral request IDs
> and yaml file for the DMA mux.
> Patch 2 adds the driver, Kconfig symbol and Makefile entry.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: dma: Document DMA mux support for Loongson-2K0300
      commit: 05ccef110a722deeca7ec9196daaec68c57ca9a2
[2/2] dmaengine: loongson: Add Loongson-2K0300 APB DMA mux driver
      commit: 1fd90981c779cbaaa53fb330efcda4f423a2f97d

Best regards,
-- 
~Vinod


