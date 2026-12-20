Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787645;
	b=e3xKhD1c1acbB2lxG+iAgNMuRMXW9TCpviBz1JIXmZGFVC3PsKixMcvd/l6febcAtsUR
	 3Hzp1/xxwyNIkXqaRWsraBoYFgdUOhxR4+VVBQAnvgLjzyrdLDKg8Twu3fyc3sAk7gvAo
	 lgk0gAqZqxfJEptBLqkivVMLeDgiJ90ZcT7gVUx+zNwrRdd8hFhFW003tR9uaFDkjUmEi
	 3cLsvgt6htEyLkXA6ZYPhRUo9SVAoFaJWWH493j4ZvxFRqkV5IcVMyvzuKWna4P2QgJp4
	 9Zp5wa5sKoNAUbGf0zJ0haPV1gsZ9Tl9kwEMg4QD6jsYT8hCYzH94/dx7oLziKNLxLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
	b=ykYPDUhMN/t1RE9rY4Z6n0qByfDnz8XrFMYwOzFhyHcYBGJ3rlujcOseCEyX4Pbq4z7X
	 rX1ORnFGB5R83iOpPZYSWqcOTk6LaOt3pl9Umqri/AdDiPWS7qhLgiUspeSwiqBVrmy4e
	 pGYRtwXEOCmk3w19mi428oKYDYrfCvPdqUgdHvuO9+6ih8qsW0vavM8FAlzXeBX863HX/
	 KYBaqPY2BevBtx3eAemFDpR2y0tffZAWcVpBpoUJuiAXhR63bz54EBb+LXHJnbSizK7rF
	 eszJQgq5DQAVCpEIIHXyP6FeWCRZ+HgK+gZMry26RoUwkz3Oi+nLXjY4qfIDXWxXgFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WcDhUgvc;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD41606A334
	for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 17:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD41606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WcDhUgvc
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso2109202f8f.1
        for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 09:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787643; x=1798392443; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=WcDhUgvc/7I6BzGVzWk5Cnp3Ci9qiA13Von2wvpzHa88ewi/em8u7F/qVlsCdc9qpr
         x1zao6F6i3tQZXeKqJf3laeRpuveiQBeG/8d0E6orsS55qVitwRGECgSfvfc7nB3h/nu
         qnKi3Pl8bR2qRKveVeNBgY5UAXbfhzaHenMiQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787643; x=1798392443;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=lyeheu/k2u+F0/YCiv7sq3zKlCAhdJGDzF63hIWkw6gbXCVxna/uyFOi5TMimPd3A8
         r2E6Jj/drPCfYOvWJ/QvVtzwYTlXjP8q5f9Gwl+Emzos38vRMJ/0UHFSH4f1ifzVXj/9
         r51iX24kDggjgQCfgDJpb+XtB3INv63Z7SGokTPZvJ2+7A1ay7FoCtlMQOVBjbNN9c6m
         ey7NkT2I7DbVCusErBJjYpAofrfh3RQJJoWvO0/CHNDklShd4mM3cPnTZr0JUP3TUqiz
         LZUZFiyKu1WaKtGmA7nmUXaD29est0bIrK1UGD6Ni8uecR3c/lIdFfdzXHTBuf128Ghi
         Apyg==
X-Forwarded-Encrypted: i=1; AL+hErFokEBF15DlVbO6MoESxtf6llzHiLtXs134WCNEybCwX6/kkUqfgcXtuEsITo77bwAlRkvwsfejRK4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFWgO95jB6I2u/QHRSm5hwLSuu+T3Wm9Gzyte7ZffsCS/2yyvuh
	78ujaS+U+M3sBobzWTX8UurFvXKyjYnMu9jeoIu+n0QEUrYj5DfL632TekjeM6mOTtY=
X-Gm-Gg: AZFdTZdBb2p3xNkU4mYuhgKQrCcEF33RHBmUhvQZVjB5wBm/w4dfmgQ2lrbh7Hak6fk
	tRED58E0XKB/aS9HGMVSdnKPDNAOfiOhMFTaZiTgyoBYYrj0QlJkyAb4vXSuNnozMJQ7FHNiMiy
	6kcSnzJVd4idSEuxSoEfpsP96hi7960Rff1YcG7rWkn0hZdV4C2Pb8qHCNHo8uVsDC83g1jfKsn
	khvxaMmFZ+Jwvz7Z3Xxd+hgkxtB/vGcb3s1lXINoUCVLy3NtGYaD4dLfYjkAUrJ+DGV8FRbyHI6
	dg3tjwtjsOrusgfLHszYc47pvspSyAtnFpUN4XgpOnL/SW3TrusI4ZWisVct6LoF70SWrjJ4fzb
	lJhrOvGZSW6c8CVjiJsDc6P+RYTqWs4rO78yNASHa2Bq97HLBG7kTmjMEIT5CrQgMxBQ6faIzWP
	uyPIWVxkEp024HCchFwRqplC+OiHwYPgQC5TsnzG267xHxFKF64gDShWQ92REMTtwD2NjGxMbaw
	jrYgyOwOgDRw1P+ffZc8V/1Hk/z06YQUy9YEEPi7aEt4DL9FlSuODpWeSeKzSh/9v/6CFQk8dt0
	55sofbU5md1omNgTmqJxvWvfVOlnjzqdAnPbRRjsiQreroKxxaTtLgpRYZLSrTjfEnGAhNEVy9x
	JdMYIfKOUw21n5k0ou/fOLAMR0syFB3jiEh3WGRAOWczy1MxHnSK0hfbUwQBl58G175WR+sEGIm
	zEKuzosNjwXsAVtaGaYZNf9uYzmOLDRGiEmrrLvfkePDV2/bIClHR1QukOuMRst8VmCaGjz/Mze
	+cwBGvLOLZ6gjjm1FOTP5BPfAN/TteaHiLSZCZTbwY=
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr26898835e9.11.1797787643438;
        Sun, 20 Dec 2026 09:27:23 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm64234695e9.1.2026.12.20.09.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:22 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:20 -0800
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
Subject: [PATCH v5 1/5] mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
Message-ID: <bf54fdd073a21193179849c7d952830960c993dc.1797787473.git.chris@chrisdown.name>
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

MSEAL_SYSTEM_MAPPINGS is in security/Kconfig, but it's an mm feature,
it's implemented in mm, and changes to it need to go past mm.

Let's move it to mm/Kconfig, next to the other VMA features. No
functional change.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig       | 21 +++++++++++++++++++++
 security/Kconfig | 21 ---------------------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/mm/Kconfig b/mm/Kconfig
index b0b8bbf8d9b6..ceee5d051882 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1346,6 +1346,27 @@ config ANON_VMA_NAME
 	  area from being merged with adjacent virtual memory areas due to the
 	  difference in their name.
 
+config MSEAL_SYSTEM_MAPPINGS
+	bool "mseal system mappings"
+	depends on 64BIT
+	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
+	depends on !CHECKPOINT_RESTORE
+	help
+	  Apply mseal on system mappings.
+	  The system mappings includes vdso, vvar, vvar_vclock,
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+
+	  A 64-bit kernel is required for the memory sealing feature.
+	  No specific hardware features from the CPU are needed.
+
+	  WARNING: This feature breaks programs which rely on relocating
+	  or unmapping system mappings. Known broken software at the time
+	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
+	  this config can't be enabled universally.
+
+	  For complete descriptions of memory sealing, please see
+	  Documentation/userspace-api/mseal.rst
+
 config HAVE_ARCH_USERFAULTFD_WP
 	bool
 	depends on 64BIT
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..1679e8d009c3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -49,27 +49,6 @@ config PROC_MEM_NO_FORCE
 
 endchoice
 
-config MSEAL_SYSTEM_MAPPINGS
-	bool "mseal system mappings"
-	depends on 64BIT
-	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
-	help
-	  Apply mseal on system mappings.
-	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
-
-	  A 64-bit kernel is required for the memory sealing feature.
-	  No specific hardware features from the CPU are needed.
-
-	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
-
-	  For complete descriptions of memory sealing, please see
-	  Documentation/userspace-api/mseal.rst
-
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1

