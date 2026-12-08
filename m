Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701533;
	b=I3OYUsPQKoILw9HGoxg52VQXybvaYJdTlxm1mivb4hvH8gVojAlpOUjRwcEw48kIHB+H
	 k2hv6cOzIFd1J9p+sJsDQW8UkuH12mjUBAYBna9dMlvkDJ4VSIAevLCFVaNdBGnKMT378
	 A70bYMx6bZzx4BJPt/dVCXdX69k355zqa+KK2WHGJsLyNhMkO8Ra/xAdNSo4kQGZNvQMU
	 ms/MW2WiWSzdCOPlddT1E6RuAr6SXmwnQIPjxYcFexPaukFMDQA/Zy5KhWECcaBHDn1L3
	 uHyCy0+EHvCulbgf/ausF8ip09zdaTBV/9h0kYK/gE56kKKDwNqhS+a9GOp6Xxc3vlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
	b=nF3BCd/tC8S3gWhMUcviJHcBFbzZSJIb3gOOLFJw7tU3f3WusQ14bMO5kTkzEucFw1jk
	 gr4fLIyqvDohwh/kAg9Yc5D5nC45nJYQlA6bztgVMjOa/ur5vVtBMlwVqQ/14HNBoB2sr
	 b/3Vn47Jx0sW7mmqcTmeoY9YgJ1FolwrWLAnwqxenWIACh9aIekZFLwGFB4dUi9jepUPZ
	 C81BCHW5N/+GCIatC3g75r8WhfeBN+HbjOC+gPkObowjKtsIxbPkB8tPFMVOxYRAaeBSF
	 61OyX0KbyogP1A5GFp1sdlR2HUk/Ebpl4OPCZ1GeUAaLvkqntoKTBiBvweh5HheNpMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=SsTc9m43;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C69606A333
	for <loongarch@lists.linux.dev>; Tue,  8 Dec 2026 03:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C69606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=SsTc9m43
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so24731645e9.1
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 19:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701532; x=1797306332; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=SsTc9m43YUiKOOCAjRjcH8wJRNP2cJ7J/mge3GekqhffS2J74VA4w/2RRSi0s1dQVc
         Vs3SqwdxWJ7yeMZdkM+7taw2hwH7yULqkji/DO06Yl0TWe+5DiUcNaI0V0089pB8nlhV
         5TFK2KFzhRHApfJgzs4RfFGcrQPeIpkNPjjeM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701532; x=1797306332;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=eqTtqBz/dVuGaiVZaaGIZlitId8UVQ3SZy1TtUUbZBk7qbUHxkQLKeuUwvupq9RpcP
         tJ/trvK6U56+ew0nW1hH7Eu68P5RTCZT38O4wOlhh9OHjX+kuyCMdniW++FU7GWvppKp
         1qNWCelL/vULGZ0IK8J+esPNy6xP8KQxL0gNHytnFzvl3UJBxM8sKNOTk7pBOMK19cIO
         3scagHvCXm0hAeb02qlfRpGqKoQP27ns3wPtJt9WF7JprmEj+zAT4/t+06tTYaGY/MS8
         209MOd7lkQXXc+679bi5J5gdM+Q9XI+igkadTYdc463n6NmPzPYW2v4Pmg1PwMYRvOGX
         TyOw==
X-Forwarded-Encrypted: i=1; AL+hErGCrPMzMletSAL3Hf6JJgqzJ3zu0KuD67wK3rFFvkJWyqdp1Xj3Ife068x3FbCHidIu6U01HzAlLuQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z/zvp9izjT6QWetES4e5vHCzAVPVm8Jm5wb+DzZ/bZzedBFJWAl
	cv1SyBikkcTrlRMINie+h7X6XnRlGBN9e9JVCfuI7bqQryEcD3CzPMzeQhO9HJmsnCk=
X-Gm-Gg: AZFdTZcJpjXTAC5Qr9+UtksslZJ+KIbqeww6+ksNYWiFBOZnB3OfpSw2vyMbrWt4ZTK
	d3NQTlAOAl30E7Jg2n4ULcYT0BuyQKSa3BMKw41Pr9v7ylqYxdE7+O6isgK4Xm6ou/dXNL6IfXv
	GnCTLz/apEIaD8g9oLmNkYsCm6ctKJyoswFTcMdu6CY2fOZOv4hb1tLXUzY13uh8JgjHL011MUx
	bhUUjwy3OzgjAN9icPsk2MqNyR77gDhrJWiW1Pcgecls8qrZ5Dax5DYbqVut+fdqZC86j/e1b9V
	T6rERf7pda2+OkYLQJRjrBUP8StRvGauIeRyUBmuzKvym29454095jEwFEHML7wfZOfoNLJTeLM
	ko20pyKPvIQdfbt8/ArQvnr1ztt4Jq45i+niyv0UGhbEqN9bzlaTkr1gAn3dYaSoNyXDrFIChJK
	kLjrE0VCoUMrXssMRXh2FH0YI3CcOnuoYvdxSB/3RpD1sjFyxXPVzQ/Dbm3I7e7gz2XTqY+LtVE
	TNJMxtNcKoEiPPMAyYhLPZI/YKs/bpor+u8jS3LTxdmzTfm9yjrQSiP+sGxTvD0CvHxsn6RXv2X
	jqAYrzJ6qGJA7N0I0B4pVoPxm649BPdl7A+G368Xf1u2tpunn3zyFLt0bdbfECJ57wXQmtshc0N
	cOdAj1w1mCnFuQi2Y+ooHCmrD2/Pl91ZWBZi4h9OhBj2PWJLFJquV7TS1dtYbNHC7/k4pKYVZea
	V9APT2NmXMFrZz4NnFBT7XH4sOY0OCJIvqqdRB+hqxIhySQEHFPGDWJu7sMiUh
X-Received: by 2002:a05:600c:a318:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0696ef22mr24338425e9.7.1796701531662;
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e58439sm21140115e9.3.2026.12.07.19.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:19 -0800
Message-ID: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/4] mseal sysmap: Choose system mapping sealing at boot
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

System mapping sealing is currently a build time choice. Hosts which
want it and hosts which need to move or unmap these mappings therefore
need separate kernels, which is not ideal. Let's allow the administrator
to choose at boot time.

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

v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (4):
  uprobes/x86: Leave sealed trampolines in place on optimisation failure
  mm/mseal: seal system mappings in __install_special_mapping()
  mm/mseal: remove VM_SEALED_SYSMAP
  mm/mseal: add no_mseal_sys_mappings boot parameter

 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           | 12 +++++++-----
 arch/arm64/kernel/vdso.c                        |  9 +++------
 arch/loongarch/kernel/vdso.c                    |  3 +--
 arch/riscv/kernel/vdso.c                        |  2 +-
 arch/s390/kernel/vdso.c                         |  2 +-
 arch/x86/entry/vdso/vma.c                       |  5 ++---
 arch/x86/kernel/uprobes.c                       |  2 +-
 include/linux/mm.h                              |  6 ------
 init/Kconfig                                    |  5 ++---
 kernel/events/uprobes.c                         |  2 +-
 lib/vdso/datastore.c                            |  2 +-
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.c                                        |  2 ++
 mm/vma.h                                        |  8 ++++++++
 security/Kconfig                                | 15 ++++++++++-----
 16 files changed, 59 insertions(+), 35 deletions(-)


base-commit: c3d678a97d8033920cf1ce048dc5aea22c9c81ea
-- 
2.56.1

