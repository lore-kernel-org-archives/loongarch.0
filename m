Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386208;
	b=Bn6nn4VCWns/mmPrIMVIKqh6xyyOXbs6zANP3r+a88qMnxnSOukbzrjAHn9SVGlPhp7n
	 SLMDUXuY8KbavahHOo2XSlRvF7xbngAjH3QqOo6DWopW0d18ZIHzpJxpdhVS/7JXr2z/D
	 PhB71COOPgTXQGYaRn4T8vYzkGacIpdp1i7dqq5bnnzKrxtnS+NUz6nuyhf2eD8d28iD1
	 X9KVZ8CjdHysNJmUmYnHbrfXG8IIpssWuQYu7yd/34YZXznebhNMzoGGl8DR0Kb6jrORZ
	 IHliVYMSSmgaIp9LTgetz8Z2sfqnHF093UuoT15aOWn21NwBEUZPXcwcCs/GeXBahqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386208;
	h=Received:DKIM-Signature:Date:To:Cc:From:Message-Id:Subject;
	bh=J4BEmbgJfmDvvBy2IJx1azAsGH0XsHUDk5Mc9FNqk1s=;
	b=S3wr4mL/VMMHXRc67YPL/gajEdLBnJ97jpm3xZWoJH5T4SUI+y1MH0/32nRHo0sYLSfM
	 rmGChGUsPqTibNnWbIASELF1rP7M1ZvIW+u9pceR0pY+lOcCS7CTnmdIQJhRs6dIVP3KV
	 kp0j8nHEHuojp08HiVf+JlFlfwVcpI6aLUKGBUFRkcZrhddSuilkYU5ZpJuhbDoSF1is+
	 Ap4xfB/ThB/DVylaMQC1gWia/DBQobaPLoKhmu1vHVzZ0z+qO+M07EHzLQ0i9RK4aSBMK
	 MguHCvVLLizaBs0PHcL2vQEEmzlbrpKGRPt1r1n7zwB42kbe+RiIXN7jCK67BospagQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2crOOeB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C418606A31D
	for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 01:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2crOOeB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE0D71F00936;
	Wed, 16 Dec 2026 01:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797386208;
	bh=J4BEmbgJfmDvvBy2IJx1azAsGH0XsHUDk5Mc9FNqk1s=;
	h=Date:To:Cc:From:Subject;
	b=2crOOeB2IcZBWTb/zoXL5v33DYPF5Cjuk/bFaonHa+qys/AJhcivm/7WA6RMwFrMR
	 uTR69jbo+M3NSOVXWGY05U8Ar/Hjxsu3K1wLS39FpcHE4kf/DfXFAAwVnM5vVQEyv6
	 9NGq+Hn2gAr2TdOSqzehEw619RO9yJ7VJI0UhmL8=
Date: Tue, 15 Dec 2026 17:56:47 -0800
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 lkp@intel.com, WANG Xuerui <kernel@xen0n.name>,
 Chenghua Xu <xuchenghua@loongson.cn>, Zhensong Liu <liuzhensong@loongson.cn>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <91ea80ca73e64519bf037c036390d4e1.1@linux-foundation.org>
Subject: [PATCH] LoongArch: avoid ELF32 relocation overflow in debug builds
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list

The LoongArch assembler retains a local symbol for each referenced string
in .debug_str.  With full debug information, vmlinux.o can end up with
more symbols than the 24-bit symbol index in an ELF32 relocation can
address.

GNU ld can silently truncate the index during the relocatable link. 
Relocations then refer to unrelated symbols, causing modpost to report
bogus section mismatches and undefined symbols.

Disable debug string merging for 32-bit debug builds when the compiler
supports it.  This lets GCC emit strings directly in the debug information
instead of referring to them by label.  The resulting debug information is
larger, but requires far fewer symbols.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261216011337.EDzg1tQT-lkp@intel.com/
Cc: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>
Cc: Chenghua Xu <xuchenghua@loongson.cn>
Cc: Zhensong Liu <liuzhensong@loongson.cn>

 arch/loongarch/Makefile |    5 +++++
 1 file changed, 5 insertions(+)

--- a/arch/loongarch/Makefile~loongarch-avoid-elf32-relocation-overflow-in-debug-builds
+++ a/arch/loongarch/Makefile
@@ -76,6 +76,11 @@ else  # CONFIG_32BIT_REDUCED
 ld-emul			= $(32bit-emul)
 cflags-y		+= -march=la32rv1.0 -mabi=ilp32s -mcmodel=normal
 endif
+
+# Keep .debug_str labels from exhausting the 24-bit ELF32 relocation index.
+ifdef CONFIG_DEBUG_INFO
+KBUILD_CFLAGS			+= $(call cc-option,-fno-merge-debug-strings)
+endif
 endif
 
 ifdef CONFIG_64BIT
_
