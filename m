Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787654;
	b=EeNizM1wpdnHPssg9t8dzwfLLtOO8KEr4GuMrAX6WHOAdlD7/zYHrYPGuUE+v0E403xo
	 v4aF2UYrJu8Saz/bKTaaJA3BOFEcwoPpipdkW6pdZGFnK/sWYGwIMwBKk9qLnxQknBWP3
	 20nNxfzPdnHsxUPwOkt2yF8nVdfbqO7sLgJwHRfY02nPwV5kd4vb8I0+WuJxGSjlRUhqC
	 wRlmUJkwv3RSVvHODYPsoahTNIrgU+/DIdQHeEEFcztvi5lwOttMvWpq2AvE1QjViv/Z6
	 ZZCkaWSx1MY9AF7PGLEPHfjAPBTKTdZofjLQOQghmSYxQ6ZR70fJMD8LiAbgqS0l1BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Tk0PvN6n+RJ3HYbmxD3WLqZaoqst0Q+UmF8nc8xOGrU=;
	b=sIwt5Z8yfNJdGeU8G4CyOsLC3VePiTiJ2IUfhocbIc8vH+6GR3mz3Rs97hpfCNWUu9YI
	 jE7TIVVM9Btf89SA2+TN3EpZoJfrQ0eKbRuZuz4NVxQCJqV1czz661z7q1nSGFKN+DlvO
	 FO3GS1GiPW39jq2x8iwuCGaIJNaXKzLPg6/EzcCpkZwoP5KbgaVd7CX5eb6CTsUsVZa/u
	 TuK/4LOf2emrfFkj842HnpGbW7NUKlhWlm3iTPd7YLiIVS+c6CuJRd3eIzGM98Prl2sFs
	 QwovIYLzdEw669XucCxV6JiH6Zz+NQj3e8z/4bmvFFxEnXeiSJk0hzSP8UcRze8fNmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c+5JUA1f;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA87606A69B
	for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 17:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA87606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c+5JUA1f
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so15050635e9.1
        for <loongarch@lists.linux.dev>; Sun, 20 Dec 2026 09:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787653; x=1798392453; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Tk0PvN6n+RJ3HYbmxD3WLqZaoqst0Q+UmF8nc8xOGrU=;
        b=c+5JUA1fxH+iDMo3DXoEPWigUof+GcC5qk7PbYo3QssnbipsysbbQShC/+R8IXSFDZ
         hZM1/3sP6x/wor2JeGIq08a2mz3oPMF1LTOw+qEBoehlFgC2+NLVNK0v326zRrsjQaPd
         h9p1sKE4bVS7qWKx8OoTxFlcqiwGIUKBuw88g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787653; x=1798392453;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tk0PvN6n+RJ3HYbmxD3WLqZaoqst0Q+UmF8nc8xOGrU=;
        b=nzJLzOAFK/JU8+VQ3wRbYW3PA8PeQHXLfADAAQotL42NU3tIa9xI4UHwiG8Bhkvh4w
         NbguEIgpMhfQlhAM/G53zvNzCSbdDT/3wD6lphPy01rOgyZEOi2kVtfn4g2ohoauFCoF
         U+N8i9hUZof8XhOaerGtbM2oYb+ToEWHm7nkXNr8kZf+KF7TVgWTJa8jWp+rKwb/ASWc
         d7HO49dSo89I4JEQOm16ChCsfTbGeUWZqFfW9I2UMqOgp1YhTNWBEjoCJRANMBhihT4e
         QWjDsv3VybNlLeoY1MwVqmjGsqSYoj6b/MIfotHtvCou2XK8Qz4m/of23c1+s9DwqOI7
         r0Xg==
X-Forwarded-Encrypted: i=1; AL+hErGBv51/a9PYccYskD7DVj/BuMrtVp4ImAiBhVVmQzLO9tZcBORKcqC73AG1ct9w5oRzOgPEFXyKTQ0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHoYja+7RQzaGU96uP5rCr0iYl+71Vz1AKT6MN6WhXszeI8X3tx
	hzQUdLq6AJYcm5SkC9tTaIzM5bFZWX1Qi0PQwYofVU5bTYFKrAH6FNOy8CIDnlWb7kI=
X-Gm-Gg: AZFdTZeyRBVXDE3oNcL7AAhG5w+TxRjScZHK16OhImwPp8nsguRJmtAbbKlyhU/EJtF
	iW4KPfihlneMLLouW7OF5AUTUbzgMNDvrVGU2ZH2InxJkUMGqTthYjWQxLkABmzaBlufVPXoPiL
	iL1qF/ZMiuOXf8+z7HHf3bip7sgpgbS69PX70TPVtF8ZIcLLU0WJhOQmfNRjp9eqBlx198YyGOO
	NBLQT4lXg3WwCsKpV15/tnfyu/ZX/ERYdmKQF5xuPT7cAiSwlKMKrdnw3b9IHbGTOgsxMYT0+sF
	4k1AVBkkgP1LmmmygIcBFNe/sjFsLs3xjEeapsvJ/bPGQO7RVunU+2MNfJiqeYUYM1SI7hdTewZ
	wrYf5hOB04o0Puf2HkVYk+cnojcot2yh17fbQ3Oyw+2IqbiAWrYdNbrVBu62vv3OXNix9da3VTF
	C6XZ2gq9msuLEfv+Hr6WF9cW9qZhfwdW9jP6qPaV+5XyvnGuiNn2NNrpXQOaOaMU4UUiPGqbsus
	A0f22PV6bTzFQBmJe4P7LwIu+JMXyOxv6IlwZwSm21qO3K/jXaNNQEYkdrnyIa6fCfbZypiVaoO
	N48ggZm5Q1RiGgfHuWx9o6LYzzEgU3ujIhv/Jf9vvcdu6AYIDEraZ+cqkGfY1113lbhFynKhfNj
	G9s2LoyFVOOmIfU1HVvpW/cMW/mGZgxyrxyh/X5tctSR6p95t5O9hZNbgK7L6jFNgqbCYehHGv7
	aqTjg8ftm/sPDXapsM81jfZadzdNVIAogeKm7ClaxAz2dc4Fp2l+ucHmW7n6PGrMvnxM5Qnzhha
	9kZmL8inhVFdM2RtE1niYoLLeGBuYZbXPlvJCWFK4S/iTGmd5zNYHbKEZ7C6t5p
X-Received: by 2002:a05:600c:4183:b0:4bc:231a:e655 with SMTP id 5b1f17b1804b1-4bdade3dcbcmr74216125e9.5.1797787652933;
        Sun, 20 Dec 2026 09:27:32 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm11260094f8f.50.2026.12.20.09.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:31 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:29 -0800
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
Subject: [PATCH v5 4/5] mm/mseal: remove VM_SEALED_SYSMAP
Message-ID: <76c2bd69b470104eacb7bf3191a3b154dc77803b.1797787473.git.chris@chrisdown.name>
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

__install_special_mapping() now seals system mappings itself, so
passing VM_SEALED_SYSMAP to _install_special_mapping() no longer does
anything. Let's remove it from the callers, and remove its definition.

No functional change.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Acked-by: Will Deacon <will@kernel.org> # arm64
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/arm64/kernel/vdso.c     | 9 +++------
 arch/loongarch/kernel/vdso.c | 3 +--
 arch/riscv/kernel/vdso.c     | 2 +-
 arch/s390/kernel/vdso.c      | 2 +-
 arch/x86/entry/vdso/vma.c    | 5 ++---
 include/linux/mm.h           | 6 ------
 kernel/events/uprobes.c      | 2 +-
 lib/vdso/datastore.c         | 2 +-
 8 files changed, 10 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/kernel/vdso.c b/arch/arm64/kernel/vdso.c
index 50596dab23f9..542adc47cd02 100644
--- a/arch/arm64/kernel/vdso.c
+++ b/arch/arm64/kernel/vdso.c
@@ -127,8 +127,7 @@ static int __setup_additional_pages(enum vdso_abi abi,
 	mm->context.vdso = (void *)vdso_base;
 	ret = _install_special_mapping(mm, vdso_base, vdso_text_len,
 				       VM_READ|VM_EXEC|gp_flags|
-				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC|
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       vdso_info[abi].cm);
 	if (IS_ERR(ret))
 		goto up_fail;
@@ -254,8 +253,7 @@ static int aarch32_kuser_helpers_setup(struct mm_struct *mm)
 	 */
 	ret = _install_special_mapping(mm, AARCH32_VECTORS_BASE, PAGE_SIZE,
 				       VM_READ | VM_EXEC |
-				       VM_MAYREAD | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD | VM_MAYEXEC,
 				       &aarch32_vdso_maps[AA32_MAP_VECTORS]);
 
 	return PTR_ERR_OR_ZERO(ret);
@@ -278,8 +276,7 @@ static int aarch32_sigreturn_setup(struct mm_struct *mm)
 	 */
 	ret = _install_special_mapping(mm, addr, PAGE_SIZE,
 				       VM_READ | VM_EXEC | VM_MAYREAD |
-				       VM_MAYWRITE | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYWRITE | VM_MAYEXEC,
 				       &aarch32_vdso_maps[AA32_MAP_SIGPAGE]);
 	if (IS_ERR(ret))
 		goto out;
diff --git a/arch/loongarch/kernel/vdso.c b/arch/loongarch/kernel/vdso.c
index 1edc8fb720de..c9ffc124bfb1 100644
--- a/arch/loongarch/kernel/vdso.c
+++ b/arch/loongarch/kernel/vdso.c
@@ -109,8 +109,7 @@ int arch_setup_additional_pages(struct linux_binprm *bprm, int uses_interp)
 	vdso_addr = data_addr + VVAR_SIZE;
 	vma = _install_special_mapping(mm, vdso_addr, info->size,
 				       VM_READ | VM_EXEC |
-				       VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC,
 				       &info->code_mapping);
 	if (IS_ERR(vma)) {
 		ret = PTR_ERR(vma);
diff --git a/arch/riscv/kernel/vdso.c b/arch/riscv/kernel/vdso.c
index 5666cec180ac..4213de6afb9a 100644
--- a/arch/riscv/kernel/vdso.c
+++ b/arch/riscv/kernel/vdso.c
@@ -140,7 +140,7 @@ static int __setup_additional_pages(struct mm_struct *mm,
 
 	ret =
 	   _install_special_mapping(mm, vdso_base, vdso_text_len,
-		(VM_READ | VM_EXEC | VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC | VM_SEALED_SYSMAP),
+		(VM_READ | VM_EXEC | VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC),
 		vdso_info->cm);
 
 	if (IS_ERR(ret))
diff --git a/arch/s390/kernel/vdso.c b/arch/s390/kernel/vdso.c
index a905f989f910..a9dd3876e7fd 100644
--- a/arch/s390/kernel/vdso.c
+++ b/arch/s390/kernel/vdso.c
@@ -65,7 +65,7 @@ static int map_vdso(unsigned long addr, unsigned long vdso_mapping_len)
 	vdso_text_start = vvar_start + VDSO_NR_PAGES * PAGE_SIZE;
 	/* VM_MAYWRITE for COW so gdb can set breakpoints */
 	vma = _install_special_mapping(mm, vdso_text_start, vdso_text_len,
-				       VM_READ|VM_EXEC|VM_SEALED_SYSMAP|
+				       VM_READ|VM_EXEC|
 				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       &vdso_mapping);
 	if (IS_ERR(vma)) {
diff --git a/arch/x86/entry/vdso/vma.c b/arch/x86/entry/vdso/vma.c
index 4bd3b22beea9..e49d4e4d7b67 100644
--- a/arch/x86/entry/vdso/vma.c
+++ b/arch/x86/entry/vdso/vma.c
@@ -178,8 +178,7 @@ static int map_vdso(const struct vdso_image *image, unsigned long addr)
 				       text_start,
 				       image->size,
 				       VM_READ|VM_EXEC|
-				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC|
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       &vdso_mapping);
 
 	if (IS_ERR(vma)) {
@@ -198,7 +197,7 @@ static int map_vdso(const struct vdso_image *image, unsigned long addr)
 				       VDSO_VCLOCK_PAGES_START(addr),
 				       VDSO_NR_VCLOCK_PAGES * PAGE_SIZE,
 				       VM_READ|VM_MAYREAD|VM_IO|VM_DONTDUMP|
-				       VM_PFNMAP|VM_SEALED_SYSMAP,
+				       VM_PFNMAP,
 				       &vvar_vclock_mapping);
 
 	if (IS_ERR(vma)) {
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 94fe03e968d6..f55316b14974 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -569,12 +569,6 @@ enum {
 /* Temporary until VMA flags conversion complete. */
 #define VM_STACK_FLAGS vma_flags_to_legacy(VMA_STACK_FLAGS)
 
-#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
-#define VM_SEALED_SYSMAP	VM_SEALED
-#else
-#define VM_SEALED_SYSMAP	VM_NONE
-#endif
-
 /* VMA basic access permission flags */
 #define VM_ACCESS_FLAGS (VM_READ | VM_WRITE | VM_EXEC)
 #define VMA_ACCESS_FLAGS mk_vma_flags(VMA_READ_BIT, VMA_WRITE_BIT, VMA_EXEC_BIT)
diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 6015289fd92c..e1d08f68f646 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1729,7 +1729,7 @@ static int xol_add_vma(struct mm_struct *mm, struct xol_area *area)
 
 	vma = _install_special_mapping(mm, area->vaddr, PAGE_SIZE,
 				VM_EXEC|VM_MAYEXEC|VM_DONTCOPY|
-				VM_MIXEDMAP|VM_SEALED_SYSMAP,
+				VM_MIXEDMAP,
 				&xol_mapping);
 	if (IS_ERR(vma)) {
 		ret = PTR_ERR(vma);
diff --git a/lib/vdso/datastore.c b/lib/vdso/datastore.c
index 1426bf4e0c12..e8933ff44aa4 100644
--- a/lib/vdso/datastore.c
+++ b/lib/vdso/datastore.c
@@ -124,6 +124,6 @@ struct vm_area_struct *vdso_install_vvar_mapping(struct mm_struct *mm, unsigned
 {
 	return _install_special_mapping(mm, addr, VDSO_NR_PAGES * PAGE_SIZE,
 					VM_READ | VM_MAYREAD | VM_DONTDUMP |
-					VM_MIXEDMAP | VM_SEALED_SYSMAP,
+					VM_MIXEDMAP,
 					&vdso_vvar_mapping);
 }
-- 
2.56.1

