Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954110;
	b=iVZgVQ8xR5kvAe0oaZG9K2gFef3lzsm8WBw17ISZOtC2gPBpn2jWMtRJpa9ZCMeStHIT
	 UFrPQ9sx23JbYm2i0NWlK+nWMy9y5AiZdJovrmvaIWbDv7NPWYQ6mjye5iprMblBF0HDx
	 NqLklpeYYkIjeI9y713+fPpz8yvbqvDtYeItpI14R463n4IxbE9r39VpMWDWOViOxUn/4
	 z5yNncQU1gEaaivYAcKy15BGylf4Yde631IkrDUWNe8Lwh3BkfyGtrHT1tC+iC9z7OWkG
	 wiHqabANkSxNsHxDO8XYdfuK/aW+OtSkslU6evKr28cmiCJ3zDnqWI1Qs4VicKQBrOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
	b=MAf5ODdjtqt3AQYOZ1Q1ZIHexXjGN11eI1UgwQ5CTrqY8eNppCE/Eeu478urcXNjiKg/
	 48XeY0lv3yXw6huAy4bny4ig8lFFeNeYvXlZ2xpH/68sEe3bg2RuE2SDRbGdtdX+pF32G
	 KSPtumidQsyklK3c40EjdkZcsyDszJDXNkP/PTs0rTFjrqrcyR3jayN2aumw7sGwcdIUu
	 zT4tVkY6wpkl23M4UfryVKCZj2QlxkafZOQ+xz+fAC3Kdo+5N78n66Ni0A+MJRnMDA7Y/
	 30EvJ/RyqC8PVPHalX0mrY+nWJISDqSfjEHc72xtrXEAQUxFp1zIS00XhYvy6X9AhaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlE3E4o8;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DED7606A327
	for <loongarch@lists.linux.dev>; Fri, 11 Dec 2026 01:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DED7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlE3E4o8
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55d846e884eso2365091cf.2
        for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 17:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954109; x=1797558909; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
        b=xlE3E4o8If3dmFBXbloQShzqY6LcegZZR8S1ZDWtG4WiI2pA7oTVfoEIpj0Tg/mAbr
         m0g5uSBz/l7Hvs4o+blyD70YlT5zCeY/Amx837I3T/5dl0aXZSWR2aZqQhax4bT3ZNci
         6W/ONq67e9hT0PnMNRWk5UHX5OwKHVA6cBcJ6x+VfRlYb5kxdka1jDBfbL25x5+4KYVd
         vkCJ/B1+/cpefTOpMyXL+2f05SwEeIGtUJaecenviZql1Pr3sGdwOApqFJQE5my/bxBm
         Ayu1p9J4SsGUGnV7nQ3XdzPr9zZd2Uq+3gpDWFoneJzE12sgULG+r1fPTWGjFsKJoshN
         YO6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954109; x=1797558909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
        b=m3h8Z9AMJawPE0Xaapu0jBsMUW2el83rKFAsorG9rWUg2Wmbvy0KEyXKJpDsrE/E2c
         Yi516/Gc0hon6IjsP8IMQklKZIT6YxJSh365zdiqjpSZYP8Gv/nM7mNuuMqaA3Rml3kN
         PKxQ1jJNlSDLwjiiS+azIJl+Zy5CnJpLVsbjFgacWKDPvA1TdIRCqhAeYOIlpB2+og9X
         GQsz4k5bJlvfhZtT8RyLa3kgji7sLiJtSTh4tb2uO7Bkr0gJjF/iOnKva/6rl6Fo/pak
         tbfVlx0cx2RfAUVn3RDWs2lTnQvekLj6JOQzFnh5ZIOWYzD3tORp8W6EORFvsdk/i0Th
         v2Og==
X-Forwarded-Encrypted: i=1; AL+hErGcUshyKL+SGwZoJd4LHTrua3hVvUnA3Ku5CtixKCPW3XA1YIgKWYZwsWK3eewR1/j6bpOE4VqOzDM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+81TyTUrRk3Y2CRV2IHyYTo31IEgJBBWXOup2FaogG1220TCuS
	inQXrsfVuOWPviuufsGefcdfTCaxRr/ocg+PUK19k/A/vGVlE/hHc1Qw
X-Gm-Gg: AZFdTZc71AVgN1Shsr8347vp+o/uJJ6t+GI+lnIMR5ZyLwmAQm0Q0Kponj65qDekNye
	LGVY+vJrozTilpjGBslo5HxU8LQ3e2+lO+q/NegVBCYGXGtlfDpksF+UT8en7ZFpzY4N503QYXw
	ACHUDDillpOufAbHH8tjZJ6RmaN+PmWXOvxOonIgI/cZL+hvO9u1oe/gGhb+sXj6ovexoHdvFTC
	jncyqUB/LtY1yT5UyUUhYwA/jUEw5xI5mxu+r91zVQQdzVHMb4qUmofz/dtq2Tf4v4owGlpwxAc
	hEyoWRMGgKiuEkn80airOXtjn6kFSJEuIswmyAVcGLNxdfyFMdoUE8dcgNKTr5Qc7+ft7lQIqly
	mGnxyIip7bEJwGd/VRo8PU0CKjfdSoHq+QQ+JpGoTP0KFpdEp9cZZ5umUBB/b/2rQv24pDuUNkn
	VjQHiURj0qOBCLYdp18g/5dKF0R3mVOcBZ3RzTkMqOa63ir0fKggjtEmVjimmtuMttEHlvwH5dC
	lmNT7unNV/z6ANIMrXNCAXnzZNIt4ev9/kyyP2ajDQW36FaQzieQGSNIiI1DbxXAIx2AO3KMvCq
	KBiJu2Qi+VX2m32nRKvS56/uHQJIU1DOS67Saq4men7I2Ml1fskJQ93tIMMprCt2QriP9NQ39GY
	8QhUXTKQkznQN38izehVkIFiJUy3L6cEHbz1bmOiTyVIlTcQOMs9g+Xk=
X-Received: by 2002:a05:620a:7084:b0:947:90cc:f151 with SMTP id af79cd13be357-94ae6b0c64emr156422785a.7.1796954109158;
        Thu, 10 Dec 2026 17:55:09 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:08 -0800 (PST)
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
Subject: [PATCH v3 0/2] rethook: link the node before replacing the return address
Date: Thu, 10 Dec 2026 17:55:00 -0800
Message-Id: <20261211015502.55084-1-evanfengff@gmail.com>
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

The fix follows the order that Masami Hiramatsu asked for [1]: save the
real return address in the node, link the node with ordered stores, and
only then replace the return address.

  Patch 1 adds __llist_add_local() to llist.h.
  Patch 2 is the fix.  It moves the store of the trampoline address out
          of arch_rethook_prepare() into a new arch_rethook_set_return(),
          on the five architectures that have rethook, and links the
          node between the two calls.

Testing, on v7.4-rc5 without and with the series:

x86-64 (KVM guest): return probes on 44 functions, call chains sampled
by a cycles perf event for 60 seconds.  Chains cut short in
rethook_hook(): 415 of 120527 without the series, 0 of 121677 with it.
The kprobes KUnit test and the kprobe, dynevent and ftrace selftests
give the same results without and with the series.  A KASAN and lockdep
kernel with the series reports nothing under the same load.

riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
(TCG).  The kprobes KUnit test passes without and with the series.
riscv64 and ppc64le were booted with v2; kernel/trace/rethook.o,
kprobes.o and the arch rethook.o compile to the same code with v3
there.

loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
QEMU that I have.

Changes in v3:
- Patch 1: the helper is renamed to __llist_add_local(), has a
  kernel-doc comment that states its rules, and returns bool like
  __llist_add() (Steven Rostedt, Masami Hiramatsu, Sashiko).
- Patches 2 and 3 of v2 are one patch (Masami Hiramatsu).
- __rethook_find_ret_addr() reads the list pointers with READ_ONCE(),
  which the comment of the helper asks of a reader.

Changes in v2:
- New approach, as suggested by Masami Hiramatsu.  The placeholder
  values of v1 are gone, and the stores are ordered with WRITE_ONCE()
  and barrier(), which the Sashiko review of v1 had asked for.

v2: https://lore.kernel.org/r/20261207195038.15302-1-evanfengff@gmail.com
v1: https://lore.kernel.org/r/20261127184037.71903-1-evanfengff@gmail.com
[1] https://lore.kernel.org/r/undine-1796530688909648146-b5c7d6691b4b3d6f@undined.local

Found and written with the help of an AI coding assistant.

Yifan Feng (2):
  llist: add __llist_add_local()
  rethook: link the node before replacing the return address

 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/llist.h              | 22 ++++++++++++++++++++++
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  9 +++++----
 8 files changed, 61 insertions(+), 14 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

