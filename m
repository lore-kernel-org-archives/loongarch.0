Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563850;
	b=WLI3QKkHNqP2rg3XmLmi5AJl4hiozo2RsJXh9jTucpLGeV4bVXGm+FPtimxEnJUviwwo
	 YAi5DDJvmzTcQHR29rOCb+z+H0ABCCnfsF9GssJm5aKlqQTfoGRMdq2E3AL2hKEOXKJUs
	 z2pC3dpDCXzN8a8wTAlRlDcTolNiH55dTXkeKfOD8AylJgo1KVHPuf5caI5+1aomILtjh
	 azbS+yVSOBqFHAnMvgZifwLuXKmkJ28eIpAKxXrEMyaP+ohTZSMg6Z9ep8pCyaQ4axgRS
	 h2zBFF2hEiC6k7VRzSubbHNd8I35XT61MhXJ0xZSSqR9O849Xg5JhvUIh/1Leb1AUtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563850;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=TxnPYCEz+ITGWQkJNF4Bao/8PSFx6RDJWWwx7iFxUVw=;
	b=yqhdC66erTGyoPv7UsfIGoiKz4Q0/31JnqlQZll5SAAEKOc2UcJj5MC+OnJUrFYyvb1H
	 tMkJst94De3sVgfQ5q8F5M64JM9uq+BVlvbcTMbwjMH/SwfBxOMqiJQh5VMBivzHOdTLS
	 ebmwPnACIw1XGqDdxfjHylz0kWSLev9w+t1b0ktbCPZ59VH2plTWMxnhH2lqmFacuONnU
	 kEzCtJNmKJZOp/jrc1hSrWeq7vrWiPoYPhja71OnKO6Nycd29YIRtcCOWnnMA0Jmov0nr
	 rq5t9a5TAMhUYjnFPaL4lVxYj2wtQcgALxuNf4/SG4ecSqyaAe0tx1qDsLrYJshnAOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A1BC606A31D
	for <loongarch@lists.linux.dev>; Fri, 18 Dec 2026 03:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A1BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.69.66])
	by gateway (Coremail) with SMTP id _____8DxjdDGpSRrMtApAA--.21345S3;
	Fri, 18 Dec 2026 11:17:26 +0800 (CST)
Received: from kernelserver (unknown [223.64.69.66])
	by front1 (Coremail) with SMTP id qMiowJCx9cy8pSRrrY8+AA--.29717S2;
	Fri, 18 Dec 2026 11:17:24 +0800 (CST)
From: Huacai Chen <chenhuacai@loongson.cn>
To: Linus Torvalds <torvalds@linux-foundation.org>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guo Ren <guoren@kernel.org>,
	Xuerui Wang <kernel@xen0n.name>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [GIT PULL] LoongArch fixes for v7.4-final
Date: Fri, 18 Dec 2026 11:17:09 +0800
Message-ID: <20261218031709.3712675-1-chenhuacai@loongson.cn>
X-Mailer: git-send-email 2.52.0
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
X-CM-TRANSID:qMiowJCx9cy8pSRrrY8+AA--.29717S2
X-CM-SenderInfo: hfkh0x5xdftxo6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoWxXr4kWrWrAry8ArWfCF13Jrc_yoW5WFyfpr
	ya9F9xJr4rGrZxXFnxt345urn8trs7G347WF4ayw1rCr1UZr1UXryxJr97XFy5J3yrJr10
	qryrWw4YgF1UJwbCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2Ij64
	vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8G
	jcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2I
	x0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK
	8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I
	0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j1WlkUUUUU=

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/chenhuacai/linux-loongson.git tags/loongarch-fixes-7.4-2

for you to fetch changes up to d80805f5e466fe4080aaa8e2889800aa519c3931:

  platform/loongarch: laptop: Fix backlight device lifetime on unload (2026-12-17 14:39:47 +0800)

----------------------------------------------------------------
LoongArch fixes for v7.4-final

Fix several bugs about exception, signal, breakpoint, modules, kgdb,
ftrace, BPF JIT and platform drivers.
----------------------------------------------------------------
George Guo (2):
      LoongArch: Fix PCALA64 relocations across a page in modules
      LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores

Hanlu Li (1):
      LoongArch: Handle faults when saving and restoring FTOP

Haoyu Sun (3):
      LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames
      LoongArch: Avoid livelock when saving sctx_info in signal frame
      LoongArch: Probe ftop instead of eflags for LBT sigcontext access

Luo Qiu (1):
      platform/loongarch: laptop: Fix backlight device lifetime on unload

Shirong Qu (1):
      LoongArch: Mask FCSR Cause bits against Enable bits in do_fpe()

Tao Cui (3):
      LoongArch: Use pmdp_get() in spurious_fault()
      LoongArch: Use larch_insn_read() for the step target instruction
      LoongArch: Fix return address offset in function graph tracing

Tiezhu Yang (4):
      LoongArch: Fix preemptible warnings from smp_processor_id()
      LoongArch: Call fixup_exception() for unaligned accesses
      LoongArch: Fix breakpoint slot reusing between single-step and hbp
      LoongArch: Only send SIGTRAP signal for ptrace single-step in do_watch()

Xuanlin Chen (1):
      LoongArch: Fix off-by-one in bt_address() exception vector check

 arch/loongarch/include/asm/hw_breakpoint.h   |  4 +--
 arch/loongarch/kernel/cacheinfo.c            |  8 ++---
 arch/loongarch/kernel/ftrace.c               |  2 +-
 arch/loongarch/kernel/hw_breakpoint.c        | 18 ++--------
 arch/loongarch/kernel/kgdb.c                 |  7 +++-
 arch/loongarch/kernel/lbt.S                  |  4 +--
 arch/loongarch/kernel/module.c               | 31 ++++++++++++++---
 arch/loongarch/kernel/ptrace.c               |  7 ++++
 arch/loongarch/kernel/signal.c               | 52 +++++++++++++++++-----------
 arch/loongarch/kernel/traps.c                | 30 +++++++++-------
 arch/loongarch/kernel/unaligned.c            |  4 +++
 arch/loongarch/kernel/unwind_orc.c           |  2 +-
 arch/loongarch/mm/fault.c                    |  2 +-
 arch/loongarch/mm/tlb.c                      | 22 ++++++------
 arch/loongarch/net/bpf_jit.c                 | 16 ++++-----
 arch/loongarch/net/bpf_jit.h                 |  6 +++-
 drivers/platform/loongarch/loongson-laptop.c | 25 ++++++++-----
 17 files changed, 147 insertions(+), 93 deletions(-)

