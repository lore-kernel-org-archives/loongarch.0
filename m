Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787643;
	b=H7sHE4JmLkXtbw5yfO2BvsQ8+WAu8zWWjcmPjWRFVFX3ix3G7clB/wU9C35dqetvufvj
	 iGyu4+tDpmHyH7zcdafQPNssDA+6xmlCwtkJD0ndmAAnYOqqgG9CIC1e1EHe8LzyrL95O
	 63TOCZSi+FxGxwR+sy4SBgS/zLDcu6/o00KSPCXcabTU2ioksfWSqChxpaymAOvEnSYQ4
	 BUUBMuKQdOy9mb2AbM7/qK1CQysKUV2SZoEZuKVzjyGqxdBER3hpYOasfDcyWzoBy/64a
	 I8rGI29GakVrXAxc8TCnPvKTptBpt5ZXLvDz9j4SYKezSivtyqZWQF2LXBoeApSWBkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=qyiX26jNdjDs7YlpykznDpef49kso6V8IGQYqEsI0ng=;
	b=d1eyFkU4LwQXKJewJwVp5amhLKHj/SQtEpc+fi3jk0RL1SnDoPBvNjW85QAQ5/qgtAgn
	 rTiTRSYuKLff2oriNS5uv+oryfCxc+n0jzXmYDYx66XK0FVmOzhxMY51AyZJq2QxO4nWA
	 aQqVFF0w7uF1POYOFvjGt6s8crwShumpYh3RWnsPm2d1943ixeyTTvErFiaO5FnqLy7vf
	 KguHQMUcHTAuZYi4E9PFzJvtYa5tIoq+14b/J/SoEM9WF6Hw4/1xxvyspyoHuYrrKiK5r
	 //6hEmA3MW9GtkJ8IiXsFBtGZoBqjOlwwwZgoxtCB1PATc8/ZLHn83Heeqv/LWVWYJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bzy8QNG2;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4CE606A334
	for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 17:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE4CE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bzy8QNG2
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso2109174f8f.1
        for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 09:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787640; x=1798392440; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyiX26jNdjDs7YlpykznDpef49kso6V8IGQYqEsI0ng=;
        b=bzy8QNG2TfCxufMvQMvaEz6mQCmuGWj1WJg6HxQ4WJWdEEal1w5NU9M6IcKJEkvlbG
         ywTOV84rpjoWwngbEuLOCtoT8gLzn4Mpnydg/0AHGp44coT1/70SBDmULQzD+8pFqQW5
         YWd+UNv3Ky81xlYlwUdk+1r58ZB5DArrUlooY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787640; x=1798392440;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qyiX26jNdjDs7YlpykznDpef49kso6V8IGQYqEsI0ng=;
        b=r2RFEHXX/52q7sHN56dO4rWmLP4b6gMVXovNVDggN9YY+V/IISIDV5zi0pKUAe3oKM
         ukDPDvlVt+QncRue/P7OGuHe+qfliNd2t+ShoCzc+JoD0iiZfBWhKwA3/cYE4jVMDcu0
         3vc0gH6uUUa/O1jBoHWbEMFDW9pUgEKYtIGSYO6bVnaVj+P+T8w5RRANLc4z+1/kwOws
         lrj19UCHroKY8ilvWshPFxp53T+zBvOFm3bhi+RkSOgIKfn9AmIW08sIOwW/AYAht/Be
         g1Sa/T9HA9nyPvHTOE0gbl0ch1px8FMNo+9wJgl/s6NNAbXaNxu3n5cOtKPTvqwGYaSb
         FdnA==
X-Forwarded-Encrypted: i=1; AL+hErFWMe3FlSwfjbLqUGoOVInOxR5T8E43vB1G2zal9MNiLYb1YzMxFzqeQUGOozITpvFteEDEd2B5Rtw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHFesIc97rjZx3GwDEn5zJxCPEYu/fXL6yBMfL1M+haAFjxa1jv
	0A6B17lSYfWQFPhj/JesUYdgefxQ0o7XOs+vN+n1knTYsLQsk/0sS3X0jtuct1gpato=
X-Gm-Gg: AZFdTZeWT3dhXvNYZLox4Kxhsv6CU0ZsNcQe6yIlDF1pm+v5iTKcuaHAU9oLerbgU7j
	HIezIKnAmfMVuBEfNrDZlEPF70e74BFulLXNjg7628U9Gww/zMEL5aO+rHskF3+IsUn0ZBj8Hq9
	ta54P5eZJZR1eM/VZ0FrXa+1VpSf0ajMUK6Dw73PiqkzR/1zOTlV+feDhzS3nBUvoRnV5ZS6Umr
	3pan2couom8yks0v6Pe78bce86x7DXg24xf4lXlpY5zoud4JNTl81eTvT1PzRenJqy+2bsnk3gg
	BScDbgVmBdSyHFOgOB4vQ6Ea3lAcd1yIDPKfd90fGwRkLLIbQQu62BDb38MTBK2s5qUtPQG07if
	FE0g2m8JmCj/56w8DhRmy3e4who6msKUd+m8IQlRMQtdWieobHUG6ci8xAQjQpOM5ycTJ/uhScj
	ELWSuVmt13mhCjkfrNlc++BUnZnJ9RhajFx2Y4fEbuwgS0y0UIh4UJ3kd3go3SkQAz7exgEXxy3
	mNyAIgN08aJvXsGLNqRMnVmn8dNJBnMSdv6ilWM8mja2yVyyBzYrneB0XNB88Nc3Jv7WcRwIOn5
	E+Yg9ILc2ndPgE5Z5/V6vvfEaUAPVAidPDp7um5CsEOjsV8nPiuzkMX24pkjEHmd0zPzW4zOHx9
	c6jjuZBGaZypRnWfHwQYOrNOdJBfEMSZTprHfEzJ/+B6gAor+TJ+yqb6ATJjju+kA71eglmahwV
	PnEHfU3TqGjqiqpWqggxreIaCQa+mRz/YHjjsMCZJHYHgru5jEuUnu8tXVdhv2hxiVAeaNiDgoy
	rEBxpNcRTvLX9aVVzlXF1kCkcoWcFTlZ/O62YYrq1A=
X-Received: by 2002:a5d:5d11:0:b0:4b7:6dcb:e90c with SMTP id ffacd0b85a97d-4eee13230f4mr8126712f8f.17.1797787640282;
        Sun, 20 Dec 2026 09:27:20 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm12109754f8f.9.2026.12.20.09.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:19 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:16 -0800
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
Subject: [PATCH v5 0/5] mseal sysmap: Choose system mapping sealing at boot
Message-ID: <cover.1797787473.git.chris@chrisdown.name>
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
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

System mapping sealing is currently a build time choice. Hosts which
want it and hosts which need to move or unmap these mappings therefore
need separate kernels, which is not ideal. Let's allow the administrator
to choose at boot time.

v5:

- Move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig as part of this series... again
  :-) (Lorenzo)
- Keep the !CHECKPOINT_RESTORE dependency, since without it a failed
  ARCH_MAP_VDSO_* on x86 could leave sealed mappings behind (Lorenzo)
- Stop listing CRIU in the documentation of the parameter, since a kernel
  with CHECKPOINT_RESTORE still can't have sealing built in
- Make MSEAL_SYSTEM_MAPPINGS depend on !COMPILE_TEST (Lorenzo)
- Leave uprobe trampolines unsealed with a new no_seal in struct
  vm_special_mapping, since the kernel unmaps them itself if it fails to
  optimise the probe, and drop the uprobes patch as a result (Lorenzo,
  Jiri)

v4:

- Drop the warning on unmapping the uprobe trampoline instead of checking
  whether it's sealed (Oleg, Jiri)

v3:

- Trim the series to the boot parameter (and mandatory infrastructure for
  that), with the move of MSEAL_SYSTEM_MAPPINGS to mm/Kconfig and the
  selftest changes to follow separately in order to make it easier to
  review (Andrew)
- Split the removal of VM_SEALED_SYSMAP into its own patch

v2:

- Skip destructive vDSO tests on unsealed 32-bit x86 mappings
- Move the sysmap tests into selftests/mm (Lorenzo)
- Use shared vm_util helpers in the sysmap tests (Lorenzo)
- Use PROCMAP_QUERY for the vDSO lookup (Lorenzo)
- Keep test changes in separate patches (Lorenzo)
- Put the enforcement tests before the kernel changes (Lorenzo)
- Move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig (Lorenzo)
- Remove VM_SEALED_SYSMAP (Lorenzo)
- Seal mappings in __install_special_mapping() (Lorenzo)
- Leave a sealed uprobe trampoline mapped if optimisation fails
- Replace the boolean parameter with no_mseal_sys_mappings (Lorenzo)
- Drop MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON (Lorenzo)
- Drop the CHECKPOINT_RESTORE dependency (Lorenzo)
- Document the software which sealing breaks (Lorenzo)
- Keep Kconfig default-n regardless of CHECKPOINT_RESTORE (Andrei)
- Retain sealing by default when built in, with no_mseal_sys_mappings as
  the boot-time opt-out (Lorenzo)
- Explain the security rationale (Lorenzo)
- Describe the Meta/Reverie use case (Lorenzo)
- Skip general checks on unsealed kernels (Lorenzo)
- Add expect_sealed for strict CI checks (Jeff)
- Use the existing -T filter to exclude strict checks when needed (Jeff)
- Test that no_mseal_sys_mappings leaves mappings unsealed (Jeff)
- Add the vDSO mprotect() enforcement test (Jeff)

v4: https://lore.kernel.org/r/cover.1796862702.git.chris@chrisdown.name
v3: https://lore.kernel.org/r/cover.1796692823.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (5):
  mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
  mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on !COMPILE_TEST
  mm/mseal: seal system mappings in __install_special_mapping()
  mm/mseal: remove VM_SEALED_SYSMAP
  mm/mseal: add no_mseal_sys_mappings boot parameter

 .../admin-guide/kernel-parameters.txt         |  7 +++++
 Documentation/userspace-api/mseal.rst         |  3 ++-
 arch/arm64/kernel/vdso.c                      |  9 +++----
 arch/loongarch/kernel/vdso.c                  |  3 +--
 arch/riscv/kernel/vdso.c                      |  2 +-
 arch/s390/kernel/vdso.c                       |  2 +-
 arch/x86/entry/vdso/vma.c                     |  5 ++--
 arch/x86/kernel/uprobes.c                     |  1 +
 include/linux/mm.h                            |  6 -----
 include/linux/mm_types.h                      |  2 ++
 init/Kconfig                                  |  6 +++--
 kernel/events/uprobes.c                       |  2 +-
 lib/vdso/datastore.c                          |  2 +-
 mm/Kconfig                                    | 27 +++++++++++++++++++
 mm/mmap.c                                     |  2 +-
 mm/mseal.c                                    | 12 +++++++++
 mm/vma.c                                      |  4 ++-
 mm/vma.h                                      | 10 ++++++-
 security/Kconfig                              | 21 ---------------
 19 files changed, 78 insertions(+), 48 deletions(-)


base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1

