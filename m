Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=151.80.165.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955280;
	b=yEJsx5R5SvhObJ5kPgIsYq0Xs0AGKVR8/QBk+XlOXx2PI7kYhsCn30NHEUKkCPHEvUa2
	 QKCSRDI8sqcx/mhr3+0GGvJxr1AYiK7huV3+s/9NCtDEX6UL2nKc+iBuq/xetODnx9oDA
	 h3UyWffm1nJIpUW2X19PVpQBcQmSfnyhkr41UjdeyROv5TVTEysQ7Kf8NuL7F/FcrBiyq
	 I0T/vE/6CziiTc8EZcC9VK7kuvMTTXTekPxrSsfsxwwB4XO0grkRZsSGsrJcKcHJ5D3Mp
	 gcZBX/k4Q4zTyY9pm7O1MsfCXY5ajULOXfFFrVFyaZa1u8OaWoFanAPNHmQBASGa+NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955280;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Spamd-Result:X-Rspamd-Action;
	bh=+0rQdl1inLkl/WymZ64nviHV1YZbMVPtcDa6xQ1UuOw=;
	b=tcnJ3RriWyeXuAJrck9MidBm2ky6fizfRwgO30JE7Y0QSEAqQM9OHLlhNQaf4AaHC5ih
	 RuTo5WEIFAeGVI1RNHlOPihA6RZ2jz/HUZAw9ktD37GGHKTKR9NCfd/JCLsn3jMKiFaib
	 DIEKlJD+y9uE8hYetNZ4JXaDNCsBremLtJxIsPBO+goeH1BRED36rp6oSzY9NgtaXhl+B
	 kbKeYYDuTS5SHidRyWyfh3043Sk9cOutNHbVW+ZJtwTHMtnXX12m2W3NkiHG+CSqphVW0
	 R72AdZBB6zeciW+6lV4Tm1r4ATIM874eIAvYgbsqPv2qKHBIUKoWyuQYqwU2gPrjxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aosc.io;
	spf=pass smtp.mailfrom=aosc.io;
	dkim=pass header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=YuaoVfQm;
	arc=none smtp.remote-ip=151.80.165.199
Received: from relay2.mymailcheap.com (relay2.mymailcheap.com [151.80.165.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6070E606A323
	for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 12:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6070E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aosc.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aosc.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=YuaoVfQm
Received: from nf2.mymailcheap.com (nf2.mymailcheap.com [54.39.180.165])
	by relay2.mymailcheap.com (Postfix) with ESMTPS id 247123E88C;
	Sun, 29 Nov 2026 12:27:52 +0000 (UTC)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.38.223.107])
	by nf2.mymailcheap.com (Postfix) with ESMTPSA id C19FA40102;
	Sun, 29 Nov 2026 12:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aosc.io; s=default;
	t=1795955266; bh=+0rQdl1inLkl/WymZ64nviHV1YZbMVPtcDa6xQ1UuOw=;
	h=From:To:Cc:Subject:Date:From;
	b=YuaoVfQmmFpcDp4bzRnETfUY+VbsXNlhHhIEarr8Q50VMjdlnOvCAAXSqD+fIpLt6
	 WA/dgw17fMR+O5CiSttR9Nf+10Fg5ABgYA6rieLBx7cM7FqBT1kZW6zwOjDwoIeHxd
	 zhnqzE5tAY3JGzLiCRd4o4bRnF/tiaxgxSfJAhj0=
Received: from aosc-loongarch (unknown [113.200.174.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by mail20.mymailcheap.com (Postfix) with ESMTPSA id 7D2BEE2009;
	Sun, 29 Nov 2026 12:27:43 +0000 (UTC)
From: Haoyu Sun <shyliuli@aosc.io>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	Hanlu Li <lihanlu@loongson.cn>,
	loongarch@lists.linux.dev,
	Haoyu Sun <shyliuli@aosc.io>
Subject: [PATCH v2 0/3] LoongArch: Fix LBT signal frame fault handling
Date: Sun, 29 Nov 2026 20:27:25 +0800
Message-ID: <20261129122728.48472-1-shyliuli@aosc.io>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: nf2.mymailcheap.com
X-Rspamd-Queue-Id: C19FA40102
X-Spamd-Result: default: False [1.20 / 10.00];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	MIME_GOOD(-0.10)[text/plain];
	R_SPF_ALLOW(-0.10)[+mx];
	R_DKIM_ALLOW(-0.10)[aosc.io:s=default];
	LOCAL_OUTBOUND(0.00)[];
	RCVD_COUNT_ONE(0.00)[1];
	ASN(0.00)[asn:16276,ipnet:51.38.0.0/16,country:FR];
	MIME_TRACE(0.00)[0:+];
	R_DKIM_ALIGNED(0.00)[strict];
	TO_DN_SOME(0.00)[];
	DMARC_POLICY_ALLOW(0.00)[aosc.io,quarantine];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[aosc.io:+];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Rspamd-Action: no action

During the discussion of v1 [1] and the related issue [2], we noticed
that once _restore_ftop_context() returns -EFAULT via EX instead of
oopsing, a userspace program can craft a misaligned context laid out as:

  struct lbt_context {
      __u64 regs[4];
      __u32 eflags;
      /* ---- page boundary ---- */
      __u32 ftop;
  };

and trigger a soft lockup in protected_restore_lbt_context(). This
happens because rt_sigreturn() does not check 16-byte alignment, and the
retry path only probes regs[0] and eflags instead of ftop, implicitly
relying on 16-byte alignment for correctness.

To avoid introducing a soft lockup in the middle of the series (e.g.
during git bisect), this series is ordered as follows:

  1/3: Follow arm64 to check 16-byte alignment for sp in rt_sigreturn()
       and for each extended context record in parse_extcontext().
  2/3: Probe ftop instead of eflags in protected_{save,restore}_lbt_context().
  3/3: Hanlu Li's original v1 patch adding EX entries for FTOP save and
       restore (with the Reported-by tag from the v1 thread).

Tested on LoongArch64 (CONFIG_CPU_HAS_LBT=y): both the FTOP oops
reproducer and the misaligned rt_sigreturn() reproducer (see [2]) now
exit cleanly with SIGSEGV (exit status 139) with no kernel oops or hang.

[1] https://lore.kernel.org/loongarch/20261129034433.95323-1-lihanlu@loongson.cn/
[2] https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594

Hanlu Li (1):
  LoongArch: Handle faults when saving and restoring FTOP

Haoyu Sun (2):
  LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames
  LoongArch: Probe ftop instead of eflags when retrying LBT sigcontext
    access

 arch/loongarch/kernel/lbt.S    |  4 ++--
 arch/loongarch/kernel/signal.c | 16 ++++++++++++----
 2 files changed, 14 insertions(+), 6 deletions(-)


base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.56.0

