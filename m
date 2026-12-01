Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=137.74.80.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115224;
	b=Pv6M6h5ztLHuFhVmQdhfJGLYbYYZR4hpDDfHN/DONhPaUZzTUWcgCiLaxY6C6/6lBt+P
	 9F+yo348bG8EKYxUk8KS9YKGnnUTxdXPBY2Z7icjEOBCSgzI7VNIDM8lDfDcq6NY1lKCK
	 hBq7fnodwpj4OYdsIbqypZf2r/tB6nYnz1DESv4Pz8cgV7Ktjcx8XfajF7u1dVsGgyNPb
	 19uNPb/I9cQgzIUo2/uwsovhfnquT8w1/tTd6YkFE0FrbHVY9hIJrH7AUbAofrgL9c3/C
	 zmf4x8l7mFcczxQ9c3g+NwQlE9Yfb4NiuHIu1mMtdQn/5kobAaZbK7B8TM3hSKCjX5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115224;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Spamd-Result:X-Rspamd-Action;
	bh=V2QGosKt2CHjkLhDlVhJk/MUCzYX6oTfYrUp9EnUniw=;
	b=LV5Dzwl6PCpDSwiXRmNvKOuLGvXkOO91ne+/Hhkrfd5L/TfVkEF71iJGtH3UZ2SSN1my
	 Mq0qC7pkuQaxOuTT1Jk+H69jBfOznWnDrm197lTDmDy3hS5ffVeS22KRV3D0/nxEuRqs1
	 idwz4pdJThlYhseqf3Pd18Ci5qaWoRJ0h9+IdA4Ge0iXa+cnmGyZ3km7qgdaSt6vUzvoB
	 sxB6V9NudMMZOXDGQfNIRRfJAvqkIdiJ0iLPlN/ClCu117TNk3rVwUcWbUqQ8vwLXj9RK
	 pfqahwnFmOLLEb0pjK2/hx5P9w91+HL7XH5w22uT2IzQcLtbU8rMTHI0C0trxeVjqIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aosc.io;
	spf=pass smtp.mailfrom=aosc.io;
	dkim=pass header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=D7khOFv5;
	arc=none smtp.remote-ip=137.74.80.156
Received: from relay4.mymailcheap.com (relay4.mymailcheap.com [137.74.80.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE63606A31A
	for <loongarch@lists.linux.dev>; Tue,  1 Dec 2026 08:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aosc.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aosc.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=D7khOFv5
Received: from nf1.mymailcheap.com (nf1.mymailcheap.com [51.75.14.91])
	by relay4.mymailcheap.com (Postfix) with ESMTPS id 0D9CC209DE;
	Tue,  1 Dec 2026 08:53:36 +0000 (UTC)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.38.223.107])
	by nf1.mymailcheap.com (Postfix) with ESMTPSA id 858444007F;
	Tue,  1 Dec 2026 08:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aosc.io; s=default;
	t=1796115211; bh=V2QGosKt2CHjkLhDlVhJk/MUCzYX6oTfYrUp9EnUniw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=D7khOFv5frWQ1rDqbtUf3SpYxiRiAySQ6O6Gs1f5xQeWiBEGR5psDjgfvIilCPf8t
	 0bn0ml3vHCIjnxU9gy9axouzxyGlnV8w7641w3e3vsKanz2PT560UGT5mGDLn0LOwD
	 nV4Q+/vJoGIz2xHjsRgOuoXyZu9z4ycrKXuWzx3s=
Received: from aosc-loongarch (unknown [113.200.174.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by mail20.mymailcheap.com (Postfix) with ESMTPSA id E5494E187B;
	Tue, 01 Dec 2026 08:53:28 +0000 (UTC)
From: Haoyu Sun <shyliuli@aosc.io>
To: shyliuli@aosc.io
Cc: chenhuacai@kernel.org,
	kernel@xen0n.name,
	lihanlu@loongson.cn,
	loongarch@lists.linux.dev
Subject: Re: [PATCH v2 0/3] LoongArch: Fix LBT signal frame fault handling
Date: Tue,  1 Dec 2026 16:53:19 +0800
Message-ID: <20261201085319.6086-1-shyliuli@aosc.io>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129122728.48472-1-shyliuli@aosc.io>
References: <20261129122728.48472-1-shyliuli@aosc.io>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: nf1.mymailcheap.com
X-Rspamd-Queue-Id: 858444007F
X-Spamd-Result: default: False [1.20 / 10.00];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.10)[aosc.io:s=default];
	R_SPF_ALLOW(-0.10)[+mx];
	MIME_GOOD(-0.10)[text/plain];
	LOCAL_OUTBOUND(0.00)[];
	ASN(0.00)[asn:16276,ipnet:51.38.0.0/16,country:FR];
	ARC_NA(0.00)[];
	RCVD_COUNT_ONE(0.00)[1];
	R_DKIM_ALIGNED(0.00)[strict];
	MIME_TRACE(0.00)[0:+];
	DMARC_POLICY_ALLOW(0.00)[aosc.io,quarantine];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_NONE(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	DKIM_TRACE(0.00)[aosc.io:+];
	RCVD_TLS_ALL(0.00)[]
X-Rspamd-Action: no action

Update: I tested this series on bare-metal Loongson-3B6000
(7.4.0-rc4 with 4KB pages and LBT enabled).

Both reproducers terminated cleanly with SIGSEGV and left
no oops, warning or lockup in dmesg.
