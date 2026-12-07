Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673045;
	b=zzO18bxMw4Lrul6g0iTDHr7q5vwVRs5vyNEK0TDXf2rcpA4BcYZjqNUpC+9vrggnYkT9
	 8SGQ+MYL43rF+7gCVCRKNJi+OAelbZ/AQLBWB055z1g4RhayyRjm/MkQ7Z0g7jrOG7ekR
	 N/zDsTAmAmINuMBVgK+YDfLcCB7FMTqwY3u0uXUPNwnja4m+uTth64abbOVPtZQwObKtx
	 uM5/TW+L1yCNvCiExElvdLdF/oUWjEmjJTEL9mTXnQT4+krzaaEpz2aVFEJDYX4eoZ0pA
	 HsToRt0ocVziAQlst1IaFcuXO4ExLsXzrkAnubdfBrUxLC/C8B62XhYxkay6hAHuexg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
	b=zV53FeGxC7lfYIdL4eTJq210R/OOBtKPtD5BcTxpNm8nJqFCyFJjh88DrNJGVQ56MeFO
	 I4IaOeFbySvBbgOT5tauFear+27Tz6rGgmHIlTIzA3kQ5G56USvMC6uK5UIY1+IjlYLua
	 sze1vvHAxTeyUlIMQwiC9MTfxCf2+0C2BI3TfSx4sl0WuTOUdPbyjqnhJ+rgLuMnzQTqZ
	 IGlg9sxSaMdptfgJ7c5C52htm2wIjCbL57jZBFEHkcYzUvsZ1VZsDwl3m1TIJYl67rEq0
	 cImeXl/kY/xs4nYN4cd1DBBHoUcVrRMtTsGed1PXhWKNdVrzqgKhk9xtBObA8bTrgoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bW8maB/a";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5C4606A31C
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 19:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C5C4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bW8maB/a
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94961b68685so334117285a.3
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 11:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673044; x=1797277844; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
        b=bW8maB/a+NPLsA1+NftHA/V0niP2RFtR3A+Gg17+j8Hl8zy/1Gmo3qp3Pn60DPguQa
         4xfleCyfGlxJOWztlM/e1UHjpf5bz5lj0PF3lclb3wSH0V+E/AGWs8jCKQvsZxnNnNMF
         vypBvS6biRIwOgy4Xp+JeDZm40dLfIbObzbCI2YOmXzuviSa4tr60FHLdNj6lVtuKn/4
         hy9Mdxr31NsSCIpfo2TsaXkEEixKXRGBRtQNr1bKCGC4Ynj1Pa0vuZyxfb7mUpynnPk6
         YjyEKFgFqTnkMztACcifW59S5x3clTGkL2UaP8eOuYyABIZcIk2pbYKrhsW6Rj4Lgh8u
         y4Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673044; x=1797277844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
        b=G2i5mv9pWFox46FOYQcw7jaUjcgpHLZ2SAClQ15+UeVcCLBZGb+aJkTlE2bCTcfTs6
         2d+wsGthuUDgts4IYGzI81sPzeC1VdZyuvE+vSTk1PMIo47j7c2ioFF4fknFkYAJPpVp
         exYWFf0NJn2eG7oNwb4poZo1qIkqZaGc0PGIcrrb7DNUvYFDA3m/wY35e6vD6OxI2sxI
         /RcqKOQnv3xLH17uuWKsOctwwP3aSyVdy59u8eCa+rC4DbeZQ57y/j2WmqypTgTBw2Nm
         NfnsdedZfaVvc0+pUGJGsBgWS+757OfgsgPHr21aAkv/orTrjO1Fd+SoMUVliXpnMpCk
         13jA==
X-Forwarded-Encrypted: i=1; AL+hErFxvaIiM6NizYuZDUE964/2ILQtsoUAAUU3SuulpitBi7NGcbtlTMNTbrIOXl1y1KtZaZFbqNl4wk4=@lists.linux.dev
X-Gm-Message-State: APuU4Z9pXljsH00cIXFF50JNg/Rio7W64fc91V0DGi6oW1jr1jI44/xT
	TIUnaBPxbutAVCTKBMb33un/9BQbBIsOBqUR+LOi5j7dGPHU9CqjsgXm
X-Gm-Gg: AZFdTZdZQCnhFXp7IyY9SNErVxqnx17KO931rKt6RRZuKYmPgV7uJE+KkVSFMaT4B4j
	9OxQwfGGGuNu1YIq4ipEIi19JmRvaPYyOOtNRW5xfEYUxDAEBC8tQ1WylT40JU5Excg2xSm92np
	uENN2mymv1MpiHU+mJrC6x2UMwd6ZECazoVfiI4M2NkSkP35ZcDxpYTZjpYJzY5UEy30HcYr/cJ
	DPpAZTy8LesKvlx5sAEUse9jAlNkKlQLjPRJy0aipwz/RW2qIJgqFJtrL8DqGaYnyfr7Oxwoyvl
	Ln2DZLQnJHw/xTbeAoV4qdviXHnZ5o5G+k2BAJFFyy3/JJQMHuRguVgqxGK02WYlptx3RBTS1Ax
	LqyzYfUSPFINx4r972GxabU9cULGiJtv1eIIn97tvST0pSp6hwFKFPC+upU621RB4jzPhSEe+5Q
	jwgGRPxkdQho1myKCQ2xtCYF6mMV4oY/g0sGSeUgVdXQt9UWKbpkV8f0n3PBktI2gk7Lq4R5C2e
	DFJ8hGD54gA4klhW2ndj9q0psPeB/3JaBd6gW1hNzr0n/zoPssxxT2rdw4CGwhNW/G6PdhiIHRl
	+JPjelRK4Vm/i2S1mn+ylOB6Acd5PD6ZfwVofYhKt6SkZVbvDav0Xe1oWcWmWej0Mh5ZnkyYnCc
	2ARe+RyLRT7/VFwIGc3AO5rZmnMZGgCGWJzftEg==
X-Received: by 2002:a05:620a:a209:b0:94a:a844:6481 with SMTP id af79cd13be357-94aa8446542mr493712785a.26.1796673043545;
        Mon, 07 Dec 2026 11:50:43 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f51b655sm1001366585a.40.2026.12.07.11.50.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:50:43 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2 0/3] rethook: link the node before replacing the return address
Date: Mon,  7 Dec 2026 11:50:35 -0800
Message-Id: <20261207195038.15302-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline before the node that holds the real address is
on current->rethooks.  A stack unwinder that runs in between, from an
interrupt or an NMI, finds the trampoline address but no node for it,
and the stack trace ends at the probed function.

Version 1 linked the node first, with placeholder values in it.  Masami
Hiramatsu asked for a cleaner order [1]: save the real return address
in the node, link the node with ordered stores, and only then replace
the return address.  This version does that:

  Patch 1 adds __llist_add_ordered() to llist.h.
  Patch 2 moves the store of the trampoline address out of
          arch_rethook_prepare() into a new arch_rethook_set_return(),
          on the five architectures that have rethook.  No change in
          behaviour.
  Patch 3 is the fix: prepare the node, link it, set the return
          address.

Testing, on v7.4-rc5 without and with the series:

x86-64 (KVM guest): return probes on 44 functions, call chains sampled
by a cycles perf event for 60 seconds.  Chains cut short in
rethook_hook(): 214 of 59777 without the series, 356 of 53630 with
patches 1 and 2, 0 of 54696 with all three.  The kprobes KUnit test
and the kprobe, dynevent and ftrace selftests give the same results
without and with the series.  A KASAN and lockdep kernel with the
series reports nothing under the same load.

riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
(TCG).  The kprobes KUnit test passes without and with the series.

loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
QEMU that I have.

Changes in v2:
- New approach, as suggested by Masami Hiramatsu.  The placeholder
  values of v1 are gone, and the stores are ordered with WRITE_ONCE()
  and barrier(), which the Sashiko review of v1 had asked for.
- Patches 1 and 2 are new.

v1: https://lore.kernel.org/r/20261127184037.71903-1-evanfengff@gmail.com
[1] https://lore.kernel.org/r/undine-1796530688909648146-b5c7d6691b4b3d6f@undined.local

Found and written with the help of an AI coding assistant.

Yifan Feng (3):
  llist: add __llist_add_ordered()
  rethook: split arch_rethook_set_return() out of arch_rethook_prepare()
  rethook: link the node before replacing the return address

 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/llist.h              |  8 ++++++++
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  3 ++-
 8 files changed, 44 insertions(+), 11 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

