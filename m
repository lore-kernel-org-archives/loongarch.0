Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112018;
	b=GdJa/y5QQvRM/eOvlgcIUxZFxSKT9IOe8YKHp1tiMPxX9CU7tryXvVQMnkrblyv9PSKH
	 C1yJ1YXMr5/Gnou2v+5CH3IePMOXzpMvB2qkIQ8tsjgph1TYNtS6TtOlemcZChhkNoLhf
	 SZxtzIgGwqgfIgexrGBLLP01v18yM0UD57BtRnAxTRg4Ibf1IE9u52H6jrM+u2UXUDRhN
	 d+DKs6oUZ4iqQo4Sjq4UG6dVIwmQoHPrceyOMSUOBJ0RIywu6Ktfxg+UWLnt50R8u8h4B
	 B076MU20WMOJHkGS7L3EsGZ2T5C2RkcOQh9ss4buZ2yC0YAovDn3yv7PQiCGUdzjQ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112018;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XTD4BDTW2DtzeVICFxwM2jvd37ky4O7ruV58/qKuCtk=;
	b=H6GMJ+LxWW3Ov2ic6a6DBWDESF2mboStzilVDKM9PADG7GWCauXlqgJN1snDA5t6ncw3
	 /A/1G0YszAc2nMpTSSnco2tA2/i+tTWzRX4ta7ljLJrAHQRnFfSTVvOO0ovLGtR/AiUFl
	 lnrZVfVjrAMZFZAmQv9S0Wlp0a+Stri3DFLq5aJvfRj5aCrg5+RAlWyiuK3gR1cgO1vrG
	 ah789QdaRG+NLNw1V5cnhmIM1lC5Th/EmcPid2BQOlGw37qf+OrgkRhq6PXngDO1i//79
	 gdqoq+ZARP5WDBZ3p7GcqachH3bOUlQumCjN/Ct9H3kmn/423J7i0fQo8/ccLzCMXVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fc1frgWi;
	arc=none smtp.remote-ip=91.218.175.37
Received: from mta0.migadu.com (out-37.mta0.migadu.com [91.218.175.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A48606A320
	for <loongarch@lists.linux.dev>; Tue,  1 Dec 2026 08:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A48606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fc1frgWi
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=XTD4BDTW2DtzeVICFxwM2jvd37ky4O7ruV58/qKuCtk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796112010; v=1; x=1796716810;
 b=fc1frgWipkuIgumZqNE9ryoZcPC2WEbyA+rCpz+tUhLbROFMW/76A/5RfLyERH7UcgSmm2X7
 8KcdOxFcCBBbR4YNmZ0Nm5YyTde8xY9A8DRSbxkgFHFMHcOMFMeLWqQFSqm0cosqZh6VhUew0XH
 8jXKMAwhsKHt0P2I8BL07Rnw=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 70d05477d200617e;
	Tue, 01 Dec 2026 08:00:09 +0000
X-Mizu-Trace-ID: 70d05477d200617e
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: yangtiezhu@loongson.cn
Cc: chenhuacai@kernel.org,
	hengqi.chen@gmail.com,
	loongarch@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/5] LoongArch: BPF: Add support for arena atomics
Date: Tue,  1 Dec 2026 00:00:01 -0800
Message-ID: <20261201080001.263465-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <12faac41-62be-eeb6-5706-7788e0a923d1@loongson.cn>
References: <12faac41-62be-eeb6-5706-7788e0a923d1@loongson.cn>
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

Hi Tiezhu,

On 2026/11/30 17:50, Tiezhu Yang wrote:
> To make this patch easier to review, please split the refactoring
> of the 5 bstrpick.d zero-extensions on src (using the zext flag)
> into a separate preparatory cleanup patch right before this one.
>
> That way, the preparatory patch is a pure no-op refactoring, and
> this patch will focus solely on the arena atomics additions.

Thanks for the review. Will do in v4: a new patch right before this one
moves the five zero-extensions of src behind the zext flag with no
functional changes, and this patch keeps only the arena parts.

Thanks,
George
