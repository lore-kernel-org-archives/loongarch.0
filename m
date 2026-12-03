Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270447;
	b=rD5JaWp8YwQJOfkuXwHcOpwbK7rmmb3EyYupJhD7jtQkAgUCY85fkC7k1m5cqbbSIkq8
	 rH24UCNlDMgqjFRvwGTTcv89nPaGKrxSh6P4bEr4g+jA+lYm3uLz5BFaJ1aiw7Ioqafwj
	 CzeVB2hT1gmxDeTL7lslpgKkJTtjfb27GU1GA75E2HcKHJcon/3Ue2YF4LyKJZoWP+cCR
	 E5syLgTQvK4ssbtkAO+kvlrjUsK635AZHFVPVpzISLYsIys7W7pCGJ+6eTdpjEM22cMKK
	 rsU7WqfeeUX9Zx3rqmCjH38JuRBEGq6h37o12CvqgACo38apS0+KyQbNQUYyJ9dGYfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=DEDuujyyiaMvQq7nUBwm+SWNAMu21XWhwFQ5BUPB4YM=;
	b=zDofdreIwI0NB7iOhv5KHHf9ab6FY+zKaqankZMPgjmL6eumNK3bPZm36zcv66FGJiPl
	 3HIa+a5UmhJ/7ptB7wQqc/4idyLLEWejLrGytbT+Re7go59cOzLoPBpZUYqaL8xXoFCi3
	 kzTfzB8P8J3K+C16vybocdP5thZc/Y09jDzPIJEnwIlvsEp+gseVQtN1SdZjZJRBiawaz
	 0qebAIJGud3aUBEnRmTgpsUUMaOSOOLalj33uPesT52Cg+a2jkFoOdGw5mqGqkMezKlQL
	 d4i4+Qyi/qWtunHvRoynVJ5H8G5a+6/6G92dkiZM3V9VbWxpizLWOwJKhiA53LPbdnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CztjgEKd;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5D8606A685
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 04:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F5D8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CztjgEKd
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso9605459b3a.1
        for <loongarch@lists.linux.dev>; Wed, 02 Dec 2026 20:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796270446; x=1796875246; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DEDuujyyiaMvQq7nUBwm+SWNAMu21XWhwFQ5BUPB4YM=;
        b=CztjgEKd0YvqDR//6DNBuNc3fogK+8DVKHc9Hfb3SPL0VghLCNtMHu6TFjxIeflS1r
         aSjs7xEHuDZYPHeRr32PPZlDLndG8XNl/PaPBjX3EP6+pNSY27g3UICsdHT4RJV9bsjg
         790yPY8L4ouRLK/N0eZeRfN+KkKN+CQAYM9QOMLfpZvecbQr+Cm3fwPU/pgHiB5BEKrF
         RYG+zvj07CPqibBBa6RGRN1vukXVPdvz+HylQQcQtOx+LBRFzbVpsQrEf5980TCTiH5z
         00RithqqIgp6OXXElAeRWRNPkwCqE9uTSwaI5+ApKpzS+RPGwcoA0U5pFJezVfXjRRLQ
         SxOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796270446; x=1796875246;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DEDuujyyiaMvQq7nUBwm+SWNAMu21XWhwFQ5BUPB4YM=;
        b=LAdUU9ZhL/Qd0T4ubs26jhsmoA1QpZum6ALSUXuCMXciqlcA7rEUrTUfRr62Xjez7e
         xjLOYSlszyPzakR5bu6p+hRGcTwPl3D3mhYbdwUakfnvGRC5cGlp7wf8+oPJCr14OFrL
         IfbQ4Raa2DN4raylG8I2SjZ07Bp/Ejl3iZcAj6O4ulVFkhcDgrcxZhSdpoxq0ZxmJsVX
         ONQc4FiN6Bl9NvQGnKGMXdNq2tOpu/dcAkYRSaZOUwr6VGwF1ZYC4Qia6yPr7P2FqMV6
         h096HS90mZwtPA2tNgFgSplpL7Ht7gOaOzOqKFp32fWs5cPNRmrfFWSOK2z/D7XdNw3f
         iRAA==
X-Forwarded-Encrypted: i=1; AL+hErH7RUzgaJFdwBx/lqH9UyXnjKc8Xk2wvv1dpgdnCnCJCBD4gF4bbt9/XIoe3PDwB1iSSXvh9cBGgy8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8NNpm6TR/ngN2dzbDpn4hrYxuJvtduLNHI8ovfsbx2X8Nl85x0
	8tdzhcVIQXuG5OUAIjr6pTfXCOw81dXM1OGL0YCI1r5rS5NBi92hrgD+
X-Gm-Gg: AZFdTZdzz87B6wFqPwUvTUNFVzwansqpaAdOiJMg9IHQkRd8iqgWvz95SK0Q6QNrk27
	d/+25UfmX4HL5CdonrSNlEt1iczth5JB33tRMIKjrRzMuu1HZpA8bhrTDCAb1f5ukz1RCBW0lQH
	o4J4nK7JMI8L/MozOhKW9MnWc1i92xyVlm2qWiv+tdvQE+oD6eaNi4Xn6RziPJJLL1wf7FFUSsN
	GJJDccC21fAxdu/J6KRsJh5V/WfSqQSyeXddDVRKbXrmU5/+nC72aDm3lQ1OAz5v0ib2TZCCvnc
	LFo9FSgLgDFTjY0Up0IHNwuXwcHPVm0NqT97z5E3gBBS2KtpcYWr+8Dj+tFdx6Uy+kSAGxajzTc
	0acUXKnlOKdP9DHRt44H6meuIGu/frT7/n2Mk4Hhrw/IrcFowAQLG+okZIsprxuww/uiYD3iHR2
	fX6sedoEPPLG7NXtu4DKP4trgwEeuSnzElHBZ259S4JlEjppsYya5OdWdf4WSVjX92Tzeuw5LVU
	RpENfAKhcdAuZoW6OQsTw/dp9AUGu2Rq8ZYFFxvNXLMDADYzByIe7QavFER6Ip8MhcbyHsBmsJ3
	IOZ2WY3bxWAbBDbaMUwTjtp/gdNKWtUACo0Nj+9QwFi0/v5pGosiwx5OscRMZL4ZlgRMPw58KjB
	N5xwvtLhMszF9dpRWri6PsbotEHPloyXhYS7JNCBzMdX4gyrIto1lmV0R
X-Received: by 2002:a05:6a00:4391:b0:899:5183:acdb with SMTP id d2e1a72fcca58-8c8796a7efemr38207948b3a.1.1796270446029;
        Wed, 02 Dec 2026 20:00:46 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077a058sm23022108b3a.8.2026.12.02.20.00.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:00:45 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 04:00:45 +0000
Message-Id: <DNASQAL4SCCB.2FSZNY7167QWD@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
Cc: <bpf@vger.kernel.org>, <loongarch@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 0/4] selftests/bpf: Handle unexpected
 failures on unsupported hardware
In-Reply-To: <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn>
References: <20261116035907.4215-1-yangtiezhu@loongson.cn> <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn>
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

On Mon, Nov 30, 2026 at 05:29 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
> On 11/16/26 11:59 AM, Tiezhu Yang wrote:
>> v3:
>>    - Introduce SKIP_TESTS() as a generic utility to avoid fragile
>>      hardcoded string arrays in test runners.

Every runner still has to call it. The series changes one runner.
More than 20 objects with an arena map go through test_loader.
verifier_arena, verifier_ldsx, verifier_zext, compute_live_registers
and stream fail the same way on 3A5000:

  run_subtest()
    bpf_object__load()              creates all maps of the object
      arena_map_alloc()
        bpf_jit_supports_arena()    false without SCQ, -EOPNOTSUPP

I'm not going to accept any selftest tweaks because loongarch
doesn't support some feature.

pw-bot: cr

