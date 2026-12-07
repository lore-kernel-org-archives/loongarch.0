Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682152;
	b=Y6ycoY4M2GKg3zm9nnaWZl3aYtg2S4QaxKeBGT+hrcOqnQYsiqgTFfDTk65/tk9Y9woF
	 7Hy1Kevn7e1P8xxG/kfeYwRE1j+UHLZ+TeYXYaQo46h2cvfWq8X6w+RlM9jSjiHjm93uA
	 CYtOAC3X+GKl47ZlHcFoofO3zFEJ6VzmdoBIVQtVKltChtsWpo6AC5zc4lpVvBjpDaZPk
	 hGjxClp/czLj5YKwR8yD/z/uot+lSJCdufcXwd7ZPPMr3F6BWe5ut+qFrGv/DAzOIUjLh
	 rrco1s8DveoOLoy58MlqXfRRzU6bNoV0tLaKDTNlNP2GGrvC53rSziQuc5nLzZBLsUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
	b=C4LAvD2U6vCX7AS+GxqYMGNI+6cC3slZIvoyBT66zG6klmpYZby6ct18iBO2OmlOF5E/
	 YPIlhIqaiOlL433M2PEQlYsN92Xj5HNDWu+uyO8I6tmqkzFYG7HJDZm4TKmCUBvlJMZHJ
	 3372NFECIAtSSSKG955d4nuvXOd3vxYArU0XWVgMLjFPQnwdI+fhXTt0WDxDiko0iUMrS
	 iAU7b/PYlfh5C1r/YFb+W2ONHC4lGBC/4o0wp7puBJmfe18YIUmojSYHoC3m03kent4pt
	 7kyP1RDL3qCLFmU353BQRzWH7VZOVgyxEfFWqHGu2SjLaJiQKWXLIXqaDPRqtC09Nrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMdkMss4;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3F7606A338
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 22:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B3F7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMdkMss4
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491846221ffso3371415f8f.3
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 14:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682150; x=1797286950; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=wMdkMss4c15tT2k/pBW6nT5FtN3e/f56idrJwnGgGT/7M070vfNsyVC4MjgjsJo25e
         HZpaeUUfuOHTRnJu45SfZaRF0yZRvATCjjzx6gKtFJIbPyLCt6FiPpy6vnsBjDZbXX50
         iUFKalDCNDhL7tDlO3h6C3O2vVfLOfV9sKvbee/Q9D5/Pl7a4K+6Ww9QOUYsHpQsu90B
         EiQWrELnorymEiwLvDtadgjQHwVGggpxIlY4BnQhEXs8wUpZ5XHVo4ymLwXA0UPsCMK9
         b3ABbz8mPBTykKUjbZtWh6VQIpQyiK3/VE7YCandJzuKjzphyfOA1gJfNzvFAJJ2OIua
         0IdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682150; x=1797286950;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=h+l+m5u+nmow6ggAwyEQi7rpq2vZXmE7s04mg5qpabxaP/vRy5IHUOjfVtkHm0GBXT
         yDCdfuif584jATp50l8CIRN/wqd24jZo7YXtKLY9x+2xaFWNE4q6kXNMl6nkFCGMvphh
         KV5ysE8Ay8mJYCOqNkMZtN84M2OFWuVqqOnGnNH0yokOnjzN3UwJOvTH3M6/OmBNaK7o
         kUZKVOXI9nu7Xcca7n8QGnMt5pS+RVAqT8reHFQzrp/8dJmpKsLeqxB/New+CYkI0NQg
         lviGB2HUQ+ju/+ljtgN7UBwcfvuz2cHS31O8v8kuk0c1zCcDEHmC8jYoxKtNuyTRRDHE
         k4xw==
X-Forwarded-Encrypted: i=1; AL+hErGociH2xSnJwXQT2ELDfrUWJL7VXyLFXMPxANaFNSB+Mo2x7letqZtBKySp+WGOQg1hrA/gV7VF6vo=@lists.linux.dev
X-Gm-Message-State: AB4q+uE8uHV9nKK3aWXS4Kuqs7HPCI00csKFrmqxw3AUPVR0dLRNJaKG
	w1E3ti3ejFARG0pa1lFx37sfvQC3+ifUtse1YJJ4qrRO1uW9P6NjB8Ot
X-Gm-Gg: AZFdTZcPOisbWSb0WYDR0nRnJNXXhl36SsOe/tQMLAXb4Jcw9mKilFEkyqPn6K1cc+v
	pEB9m7GQP80EYqeBOBRFlKNNM9FbV0WnRhJuejavFp6yM9cvvN6job3o6xuWXhYkzE/nb0xjNrC
	XCdrcy1m61wtWSdMIfbsC3YWFNIQD6HsD/4HTP5SxFza8qsFyaU5Cr0o4IgDyLgS6uT1UMIK7tF
	csEBluNADudMerddM7NdH95gEszf9Mjtu5iHxX7wS6indNWVegHEJl9veXQPc23A6uBcwOYiISm
	sxvFgLvLFP+sZoa86rMgolXA7kY3/F0US/r1Fy8+VeLnMPWng/Y5lB8eKYjT+DdbKBCVpvjwcYq
	TReTAocqf5RDM6/8stddIZfsuNZlTC4QizB5SmdoO0lm3C7iB4jWCEm+AaqqDL2dZGpZtQc9BKD
	UgcLZItlVGHS4hpa13YJveOgd8bjBZLciDxAg87H/MTdpcade27mcLZTpjKed9JNzADdhHaZ/J8
	7uAlOjjVqh71NiEcyg/7Mp5PY6C1nVL4kd1ZvRCrF9YzQZ/mQVWGVQjUo0WF2F5Ird/tUiHlx6k
	tAUzNwgFFmVlbgZt92Rw1LBs18jjSfI3II2q6zDrL9qt/Ttvgfu35TLZ4DE7OvMY
X-Received: by 2002:a5d:6f18:0:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4d1ec63441amr22736891f8f.49.1796682150328;
        Mon, 07 Dec 2026 14:22:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm25251606f8f.13.2026.12.07.14.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:22:29 -0800 (PST)
Date: Mon, 7 Dec 2026 22:22:27 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, linux-mm@kvack.org, Adrian =?UTF-8?B?QmFybmHFmw==?=
 <abarnas@google.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Andrew
 Morton <akpm@linux-foundation.org>, Andy Lutomirski <luto@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, Brendan Jackman
 <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand
 <david@kernel.org>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Huacai
 Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, Lorenzo
 Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal
 Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley
 <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Russell King
 <linux@armlinux.org.uk>, Suren Baghdasaryan <surenb@google.com>, Thomas
 Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, Vlastimil
 Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261207222227.0c03ae0a@pumpkin>
In-Reply-To: <axbcpoFlFd0Rrliv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	<20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
	<20261203104925.77590A0b-hca@linux.ibm.com>
	<axF9BESVLl_aMnLm@kernel.org>
	<3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
	<axasUJOknSdOWZfc@kernel.org>
	<20261207154905.27838Ecc-hca@linux.ibm.com>
	<axbcpoFlFd0Rrliv@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 7 Dec 2026 18:19:50 +0200
Mike Rapoport <rppt@kernel.org> wrote:

> On Mon, Dec 07, 2026 at 04:49:05PM +0100, Heiko Carstens wrote:
> > On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:  
> > > On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:  
> > > > RISCV names it set_memory_rw_nx() not set_memory_rwnx().  
> > > 
> > > True, but the essence is the same :)
> > > And I like RISCV name better.  
> > 
> > s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
> > would have been named set_memory_ro_x().  
> 
> > But maybe it is only me who sees some inconsisteny here :)  
> 
> It's inconsistent indeed, but unlike rwnx, rox can be pronounced as a
> single syllable :) 

sphynx is a single syllable, rwnx isn't that different.
It also depends on your native language. Never mind Eastern European
languages, Welsh has crwth.

> 
> Do we want to vote? :)

Pink with yellow stripes?

David
