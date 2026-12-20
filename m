Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787658;
	b=Nb3ER8HY7TTME3JtaC20Xo7K2xX/ZXUU6SWJ7WMUeBimF+Pay4XjlhBQz1XRXBcwj+Vz
	 wyqjyEa5+2M3Vti52btDgH6BUOwm58pWxRT+u17/PQhknfr+uHDur/i48KfpQGriPKKQJ
	 UC8+LNAnCEuod4WMi4r+v7HMEm9mBaY/cUf57212Efdbpw4gzSDP0GrG0sfj1JYUbMyHT
	 JO/4Dul+J2x8iHVlqSYb0Mz014SXDLLP5byOTQMWj80Q7O/gUrR7J8fc89PGIXIgQbgBP
	 roZxP1wi8BLjfaEBC56jFg/TA+zqpH5uTxeaKOHXUxjUWOghOgq96+3cRgflQT4WaPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=nNvM5s2koW/XwS8QAsQaiaedgVEBFa+NmvawiUXzdNE=;
	b=P15MGXFt32IZJIAehBsBq0jKkzjhjTGbON33F3IOJXnXFh5d5EcOFhZDdT7cS7zbWn79
	 X+Wv++NxC0BFOFU4gDSRdTeOQ4l5LseIluYzIfxLY/So/vktGYDzsPOoYZONNj9PY0JEO
	 ljYoknU5XDjxfgeNrefi1sY/ve/C0at3ppWQRgK1YE6kio3Ik0OBbPS1tLsebSdR8qMBT
	 ncmktZPJSAh26/wYPZdIoQogY9X35apDCcDYWjbNqKWZbMP+q0SNqqKiI4FIjy1AG4WWl
	 BB4rUNMX0p0fwLj+Qk9ZP3Cr8xrCC1clu3L38LsArfgRTqE9YEaxmapdpwmjq30foLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WC9LB7Ed;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA5E606A6AE
	for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 17:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA5E606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WC9LB7Ed
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1545899f8f.1
        for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 09:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787656; x=1798392456; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nNvM5s2koW/XwS8QAsQaiaedgVEBFa+NmvawiUXzdNE=;
        b=WC9LB7Ed+MrS0rvyArowYxoO0xSqiSQZF2a1/hAv6VRvvjWiY4ecwlsVSqj8dnxZjB
         s3DfP1tbqiOqbNZcuHocBM9rv224AK83AvbOCAxNq2OfNT20O8XLHZ74QWAJ8I9tBEaS
         GOk6ZRZo25Jyi6dHsJkyEtjfAkxjOWdEJjIZg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787656; x=1798392456;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nNvM5s2koW/XwS8QAsQaiaedgVEBFa+NmvawiUXzdNE=;
        b=OgkW0aiWfrDnAAjgKljEGMo8r1lcyqCRG1Vu2e2qk/oUzLir/2sgy4zO7WQFi0w6LA
         vYZL/9XlMPcVnnmFfbhhr2Et7UBlQ97vZ2stMMQw5l8I+6gsTUgDFmNhUHHDYzQ0VXt9
         uCm1PBH/MeiFDmgSq3i69Ox3KM0C/fdoEEy6r4JyVFDMaDk3elVbmSlH3MFHQD4utJQ4
         1XA03IMnjYhut8cMvjHQ1qiGitACMTsOfhrecS5xEU9k/yYPeKzi40ZPJ/oz81BhqFnL
         71n4RF8qm0HDmXNRZN90eLe5uueXkD1X+jK1f+UppxbPF56xaq605wEo5p4ReOtdFtFO
         Dnmw==
X-Forwarded-Encrypted: i=1; AL+hErEH7xGXyjmb+uPUITDpULd/52ow1ZWRp/5bA+kXkfD6llQmC8jrgXucDySlWbpVIf0Hx0hMAo+Gu3w=@lists.linux.dev
X-Gm-Message-State: AB4q+uEKyiVISuBMgfzLjOuQ8/Ij+40Z7IlPXboxi2E0YEaM5LfoXqXY
	VJ0WS5CzfbVaSwYayW4ZMUpmjGBPQxv37NAmmDMHp508+2h7CT+plkmWx5SjmhJNkDo=
X-Gm-Gg: AZFdTZcTRISVnU0k3nJPjoWRg7XB6rnYBjn0qcSBA3Q7Pc+YFl3PfFfyhLCgS24Dkox
	TvK0QqvyMWJCSua5O8X9No/Y9p7Jwoz5g6UHWYNYm0mRRRFJKcjhKzJbaMuIuyrTY6h9capj0fO
	ESdXNsoufzkuFw5zAO1YAEPxYge6tl1R4RSd5R5/C86S7GaFcUb6lKUOmCzQMLgYGm8ImCbp3Y/
	TMQT0MaDxTFvBfGL1Q0qXZAgntusPvbr2UZmneJVVV+9TOWAbRaCiyBug94BpETL+WfJZPTe1f0
	RoB1dqmpMRuMt+zseAJxjFXSu4gFrmGP9J913hNyvTkgLNvVYeqGQe3BWkJCzefBe+x4Pn8TxSR
	mmt1Qjkw5tDE16oepAWHNJ+E7uBiDKCbMITlAqrIntkNDxEClSGwtd5c8xjiMBNzV33rCN5ikUz
	0teMvJJlwR6DE/mVBCJqogb0nKUu9ewcNnw4jqKuypIjKtctQkOgy+BaAFKbkxMaxamOjaZbgW+
	T9Poijsj5hAVu4yft0PdF8Zf83Bb9GkTQwL9e8Xxe6DUs0k2xUs+fqXJoV9YJAOM/+WBLRcT6oU
	uwIe8N/ke/G7o80nS41viPz2KiwOk+/7dcpsqgIgniNK9BMo96ZXuBR2lc9Nj6VsSWb6UR9Oa5z
	9jHCQRmRxDBpYluk+u4W/fjTZ3KU5/mP2gHWvJxjGMkwqQxRrYvI9AWwnz8+bQLX7OktIk/zsTC
	WrdPApHPm+3d7GTAJLv6FT5dp6oTEgs+2HsSuAfqRbzJPPgxIuEErY5AUA802hvtSaWt2VIDnCC
	PQaZCP4tj7z7ImRmUqmtUyyJVTgs/CYqInXZ1X0/8c=
X-Received: by 2002:a05:6000:2c0e:b0:4ec:f2d8:3bf2 with SMTP id ffacd0b85a97d-4eee4b00a98mr8840972f8f.55.1797787655800;
        Sun, 20 Dec 2026 09:27:35 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e04e1sm11474756f8f.34.2026.12.20.09.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:35 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:32 -0800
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
Subject: [PATCH v5 5/5] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <fd0e3f2774741f89b5a06b7d6e077a45a0686804.1797787473.git.chris@chrisdown.name>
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

CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
as the vDSO, when they are created. These are read-only or execute-only
mappings which every process trusts, so sealing them means that a memory
corruption bug which can pass a bad pointer to mprotect(), mremap() or
munmap() can't be used to make them writable, or to move or replace
them.

However, sealing can only be chosen at build time, and it breaks
software which moves or modifies these mappings. This is not ideal,
since hosts which want sealing and hosts which run such software then
can't share a kernel.

For example, at Meta, we build sealing into the kernel for our VM hosts,
and we'd like it on as much of the rest of the fleet as possible. The
problem is that the rest of the fleet also runs things which it breaks.
As one example among many, Reverie (which our deterministic execution
tool, Hermit, is built on) patches the vDSO of the processes it traces
by injecting an mprotect() [0]. So right now the hosts which want
sealing need their own kernel image, and this option is one of the
things which forces that.

So, to improve this, let's add no_mseal_sys_mappings. That way one
kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=y, keep sealing on
by default, and turn it off only on the hosts which need it. Kernels
built without the option are unchanged.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html [0]
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           |  3 ++-
 mm/Kconfig                                      |  5 +++++
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.h                                        |  5 ++++-
 5 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 4a5450f01d40..aaa6e638a22b 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4606,6 +4606,13 @@ Kernel parameters
 
 	nomodule	Disable module load
 
+	no_mseal_sys_mappings
+			[KNL,EARLY] With CONFIG_MSEAL_SYSTEM_MAPPINGS, don't
+			seal system mappings such as the vDSO. Sealing them
+			breaks software which moves, unmaps or modifies them,
+			such as UML, gVisor and rr.
+			See Documentation/userspace-api/mseal.rst.
+
 	nonmi_ipi	[X86] Disable using NMI IPIs during panic/reboot to
 			shutdown the other cpus.  Instead use the REBOOT_VECTOR
 			irq.
diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index c039d782f9f5..c5c624212ae6 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -142,7 +142,8 @@ Use cases
 
   If supported by an architecture (CONFIG_ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS),
   the CONFIG_MSEAL_SYSTEM_MAPPINGS seals all system mappings of this
-  architecture.
+  architecture. The ``no_mseal_sys_mappings`` kernel command line parameter
+  turns this off.
 
   WARNING: This feature breaks programs which rely on relocating
   or unmapping system mappings. Known broken software at the time
diff --git a/mm/Kconfig b/mm/Kconfig
index 09b0c26a05eb..2902f0f8fc1d 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1365,9 +1365,14 @@ config MSEAL_SYSTEM_MAPPINGS
 	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
 	  this config can't be enabled universally.
 
+	  With this configuration option set, the feature can be disabled
+	  with the no_mseal_sys_mappings boot parameter.
+
 	  For complete descriptions of memory sealing, please see
 	  Documentation/userspace-api/mseal.rst
 
+	  If unsure, say N.
+
 config HAVE_ARCH_USERFAULTFD_WP
 	bool
 	depends on 64BIT
diff --git a/mm/mseal.c b/mm/mseal.c
index 7a8ac66dc215..271b44e628c5 100644
--- a/mm/mseal.c
+++ b/mm/mseal.c
@@ -7,6 +7,7 @@
  *  Author: Jeff Xu <jeffxu@chromium.org>
  */
 
+#include <linux/init.h>
 #include <linux/mempolicy.h>
 #include <linux/minmax.h>
 #include <linux/mman.h>
@@ -16,6 +17,17 @@
 #include <linux/sched.h>
 #include "internal.h"
 
+#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
+bool mseal_system_mappings_disabled __ro_after_init;
+
+static int __init early_no_mseal_sys_mappings(char *buf)
+{
+	mseal_system_mappings_disabled = true;
+	return 0;
+}
+early_param("no_mseal_sys_mappings", early_no_mseal_sys_mappings);
+#endif
+
 static bool range_contains_unmapped(unsigned long start, unsigned long end)
 {
 	VMA_ITERATOR(vmi, current->mm, start);
diff --git a/mm/vma.h b/mm/vma.h
index 8ed50a9813a7..8f289f0815f8 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,9 +799,12 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+extern bool mseal_system_mappings_disabled;
+
 static inline bool mseal_system_mappings(void)
 {
-	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS) &&
+	       !mseal_system_mappings_disabled;
 }
 
 #if defined(CONFIG_STACK_GROWSUP)
-- 
2.56.1

