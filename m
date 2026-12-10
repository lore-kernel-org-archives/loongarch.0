Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862777;
	b=cJjYdALbwJ+VfIuHNGOnvrb5kPt7lJeJjFzjgHUQXkco5+YR5uLsqhPDdX1M78pWBEkb
	 wqx/HYE7jl+dtzzJo/9MjQuTl+ssKA2VLGDdbbUQaEK1eBx1qMaaN+fFoplIHDOaYWwBy
	 MYbKICyL353O/op6Hh+CLLMy5ZzzQfrMellj43uxtw3aIi7A4WnEaSmsH8bpRXebyGAce
	 O6dNNXtoag+gLYDmq3kD4dAI/nGNk9LXz7n1dafH0EkZOKRdtAtSY9gczmMQNHN10NYyu
	 4IgjKg8wzkgTknju9aUGSvwdAcXmuEEZOnUdt6esMiIeITRyr5kvDJWyWutlWfqQe4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=ZDQdt/19bZUSFszwfgW4HNINUJumP1Qauoc+qZHKtcc=;
	b=tyOjl5wxBEy3DG4A+rudtykdfmboV3rHyxl1lI9EDXG36R93KfkUVotA1GIjWajWQCBt
	 SCD6lvjH7blAVRrgR2uigD565OGam9DGLS+FyhuYEUEJ4EEmdNqNcGkaN+egMLZzQd38d
	 LGa/DQyEgVDjzStHXsniXOXUQD8V610f5LaMvDv2BPZQKhNBT8Rc7WYKbx8DJUTINOwUI
	 zukBfnEoi2JPctm9prlLLrdv2Og5RYJ++rIZ7vVMOCooLAuD+JwwGNnq188pcaxq+EZ6y
	 JG5I3hM2tdfXW7vOCQ1SsOJGjVFkW52SmWjb17Q4m+eMkLaReQYCVGrviEEcW1gg4uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rC4RmP9R;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CAB606A32D
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 00:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rC4RmP9R
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67da69e7c31so1819755d50.3
        for <loongarch@lists.linux.dev>; Wed, 09 Dec 2026 16:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862775; x=1797467575; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZDQdt/19bZUSFszwfgW4HNINUJumP1Qauoc+qZHKtcc=;
        b=rC4RmP9REBRWUFetTemEC1qmMlJNKpwkS7OTpgc+1KR56lvb7sQsYVnoE7YZfmk/RV
         +nxk9dHAc0/+8AsnbglbJnhpgcZmoMegPqwjL+A+CZL+JxptAtKfVDm/LRG1RdB6aBr6
         1ZohwWPS3s7Wg1Es0CpVXfwZ1eZjRpEd9+yvI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862775; x=1797467575;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZDQdt/19bZUSFszwfgW4HNINUJumP1Qauoc+qZHKtcc=;
        b=ZJ5Yf61cVgYWU66M82ehkPICz7F25I0pCwCQy0/f+A/61TRr8vWnAOdoP5EEdzIdJs
         YXLE4Q5czmSW9Or2JZPZr2YDzrzLzzYg1J9N179IkxGJBw/c7UbumUuSTMr6hRyxCp4Q
         kaabQP/kSOWcRcX3jeKRKcu2KlTfwd0vaZy5GKacxiw+YE5uoWfe801jGjMLew0+6v6m
         lNRoVgpPIApyD8vhbonwVilKyrnu6VWGMOvL/NRSsSqeEaSxGUi8scep18dpULn5+6on
         9VM5jiyDoK35RM3V/CXG1pIKH/LAsW9ikrdXMM0n3Po+A9NIN0JneHCG3t7einL/vGG/
         QREA==
X-Forwarded-Encrypted: i=1; AL+hErEm/azUgNMl8BgPYuJI62Oni5JSDCDkZCW30Y2U4Yuc2KmQDTakloLrYe3k5sgqb/C+m9T+NgyUm/4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/m7F1IfdnUlztZlRou64vVWl2hVy62bYbYQ+TsLFjRdWXXOLNe
	DdkgFU+o2OTVLtqI24Lj73Zcif5QvVumgiMG2jlLvmoPmCVIs2SJDJtiDimjlhEZXeE=
X-Gm-Gg: AZFdTZesBmg8GtV9c3hhI78YYBQSKsp/GcB0WqZrkz4/7n9BXn3sYYP3mgY7Fck/sn9
	HEpMR5xOqVg7Yx+xTLAV8xy69abnvABYuueNjPEN+j45WAuE+QequSWk/TjoebwBDiSqumLSM9F
	ylzYbDtHaFWXI14sXrhUoqRayyabI9NCCNCyqaU248vIa2BZInmWml/90f3eLQM6J09sv2+xMvI
	WgKpbTsFElH6NvbzydsVok/IJIp+CU9QZVTZK2uE6kGYYjBkdusJjfMnrBcs9G8/kUIKQ3bqTg3
	57hlBuEmHPg1I8TJIaI5Kp9lUvx5okYbX79gNu1CjMxV8udZQiaTZ403dfQp0S8dDcatqt902rd
	QBe96xCeAsuuMXgpfmoggIaWtTMbxDbb9NYt6mA2Mcu16PzJHY0G0e7fqIgrZnRzzS3/yGPCifK
	KLPhhNfHv4UfA5yQgs8P+/7Q+O32yBxJMd89HP7oVHkOvxVr0mAm/vlrDn9LFdfzhwT8mq0/rbv
	m3FrOtHIkohcVcpTYqNPrJP+25pbO2PVnuZkwQU7yaOzsLQKvl6vWlAAU1msURayk7heG3Xh/Fg
	WAMKUwRfl1AO+VIqc1jJ+uyATmiCBrVkn0yk+eEQaSQnGEsLE7M+dEKZOtxxcCpvXomn5uCukIl
	mLq+zAG9Lht6ZtXQieerRn1C9WT45xvhvUAVx8gPT5GD5bMZK2KlaB6kMs+jRipcS/zIsMwNlYn
	SOse/eq2sY2ktDX5OKK8g6jOdZmjSczPlMM3nFf6QsUcLpAgnRnogIcmfV04uK3QWZz1G/PZB3r
	Wnvd+Rz+CFnyGd6GbZq
X-Received: by 2002:a53:ac99:0:b0:67d:be3c:9582 with SMTP id 956f58d0204a3-6802db043f1mr1819086d50.74.1796862775179;
        Wed, 09 Dec 2026 16:32:55 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb6b9sm2143769d50.12.2026.12.09.16.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:54 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:52 -0500
Message-ID: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at boot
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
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

v3: https://lore.kernel.org/r/cover.1796692823.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (4):
  uprobes/x86: Don't warn if the new trampoline can't be unmapped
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


base-commit: 5de611897f30f5c33d3bc62b67a5c51c225917b4
-- 
2.56.1

