Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787648;
	b=WmyLW5QOnBvnFjYd1tulrkYD+AI2fy3+Bj3UtJkWWPv96O1aaajl+MMr70rAwwLVuZ2l
	 u0G0YVWfo1TuH6vlKqz737CcKLmivY/ZkeDistN3dHTiaUnS80as818wqN3p6QkkvPFbf
	 0MQpwxj0CLKX+rhNuFtqOSN4+fET/pGXbmNI6rXqUftrl9lVTjPoVsysTwcoeiu2yCucx
	 SJiEJCAE/Wie7hPo1CAjkxBjSYqxJx/2MWbFx6RgLLL/y+H+3olq7cqTf5Gj2rn3K6UuU
	 VwgDdHLNJiOT7KB+TS9y85xHDgvc7rDo7ha3wvga583pPsTht1CvfQpsSvnSbPIAzgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
	b=yyKz1o6l18//47ox/PaH5bf/gkAwemVhq5s8xTyYwHNaU5Og2Wh43Jys+6+1M/boEuYL
	 TQOGnYxe2nsZo5w8WqN0YMMldWl4rnKgYzrzTGJShABvJWePh0heNFpF3/SaYI0sYcqbG
	 fHO1A27sxUYyYGIA6/TNk15DvMTsLwavbefeykKNztTZ9Ih5lZqpY80ZvSls/SwFWHFo4
	 JxG81kKWbb9wR1ORa4MfT59yz2c3CQ+kji+xN939E/rpOZUXFOoh0svztTe8BadFFbYHq
	 5luWgzAtLkMrO1+wIBz7t4AgV70CLUDhr+CD03N83+elQ0vY2v7J0cN/tcl28CR8uIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pPmqpHyB;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E000B606A688
	for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 17:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E000B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pPmqpHyB
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1545841f8f.1
        for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 09:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787646; x=1798392446; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=pPmqpHyBMHGuGdea7hT+ef8FxfJVAB4pUeueziAaneG/8QT3Mk/uZSjaT5T67drqjk
         w7KB2caHUHhmJjygjMYP20jeCXOYg5X/CL9HbSuUewpQpAm8ke693+NFTSy//qEh/yaD
         jH162LS8+OLK79VOq8DZcbJKQ2jaJGm1lXAho=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787646; x=1798392446;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=d7IMewDkvslemC7rtWASpzlV/PoZ0/2BkKbZTGfGhn8aYVo8sXztt0OUuQklaX7u2m
         9rhkedM5qt/z9rQ7piwYoNP8fxBvlfEkzVhLmJEZYEee+XAYmXWozJnIk8McLw9e2/sQ
         2jamKnBgNi+XaCLHpmxodxyOr/VyBCkdSpl80vsQ6dUx2mB3aM2Tx86/15PNS4oWVWZi
         rQCVmxnGBUyX8sjH3XZxfwPhJdC6D/AuaofBfXThraysfuHopiCbIislhuxVpmLi8ZKp
         GGB5tx3c3cUAf3cQzBnhji9ZdWCFZfQqJfR5g3JjTUU2aK1Tz20aW2beSSSEikWicufH
         Lp/A==
X-Forwarded-Encrypted: i=1; AL+hErFz/Sn49TUPKDq+o+JWgKSXLdpLhrYo7bRqwKi1p824W9ocMVQ7X7qOxjw64ZTuX0CZPF4Mxf3QRgo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHqAn8fkw5A1mgtJelI2uMjq5SxXBs4AF79Q2gCtRRBg9NV+XdC
	bXKacnXc4lBFMWv9dwnKP+2AK3af3AB/JSY+9R7UC6faN8EIqCkoVt98NvhSKvzNank=
X-Gm-Gg: AZFdTZflTp4EUJxQW45k0eYpUH8xCPXVBpQ793+NIYbKCbpCUBW3mGr+yrMyccvFh4S
	2h/YjXRmvs0yYKBdlYxDl1uHobD+uhSz+uXZ9T2vUBj/KROkCfn8SsMXVs3X+E/rQhJVufYFsDi
	6wQQGxDjaiTuqEIjUtKSvdv78/fcwoUJiATl+CA5VuL/ZahYbU5oNNNEIuMWwCLiJxMfA+BBDBS
	vz1BNTLXG3vID3ZWlO+TgtyBPnEhK3+h78b9utd8w+B42q7T1AhI9k9lC9VprWzA/WiGI/mvQUa
	3ZZjhkAJ1uczxXnHbukOcWhcdba7rqh2PiGouJe3x3lVq5UTneULxX26ctIQ7ncV8VLEJWfdsJy
	QV1B7bUteaoqN6pbPB8xB0IFcm5sKcvxOKBejBCUhEYay/2PfGS+MMzhb3bUe/iaacBz0MEh34Y
	l5SMWxA/pZ85S5oq7/YAqfC25W3xrun9Yn05QUODHU37EjRMG2gPtrG/1SkbyHjnhorpbYzKlHR
	eL2+ofnrRKyrAXKfVXO+3UGUxVS1s5Mjr4cMKGg+qH7pAiURYtK7S/sGZsAhV9YDvYu4A73IXL6
	OPghIJmqOjcmnyO+aFVVE8FJGcZFnauf4fttzNEhTWpHCN8ic6Mj8s3tGPwz2q70yko0gZZwojj
	F1s/s2HuVZvKyVHpv/7Uou3ElMFgh0Uqys9BsFkQC9uiZ69TsC+X+1KwPz9uDP3ViQ6Iw7BtKz9
	LjkmGs5cxq5Wf4xb13SpRnG5S6aT68Uq1GvpJFi7joDc8FxffSbsRzgbO7lsqr3VSKIIFFYjw8v
	nQx53OADAkJIAvsAAttjofWApe2SSSuaLQXqPV67hc=
X-Received: by 2002:a05:6000:178a:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4eee3c8d27amr8443178f8f.29.1797787646205;
        Sun, 20 Dec 2026 09:27:26 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11749159f8f.31.2026.12.20.09.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:25 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:23 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 2/5] mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on
 !COMPILE_TEST
Message-ID: <f928c05b51f1398bb9160b55aeef4388482847f7.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

allmodconfig and allyesconfig turn on everything they can, and a kernel
which seals system mappings breaks software which moves or unmaps them.
Those configs can't select MSEAL_SYSTEM_MAPPINGS today, but only because
they also set CHECKPOINT_RESTORE.

Let's make that explicit with a dependency on !COMPILE_TEST, instead of
relying on what else those configs happen to set.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ceee5d051882..09b0c26a05eb 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1351,6 +1351,7 @@ config MSEAL_SYSTEM_MAPPINGS
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	depends on !CHECKPOINT_RESTORE
+	depends on !COMPILE_TEST
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-- 
2.56.1

