Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212194;
	b=n57kycH749Rfd8MjGOwLVy2hE8oWhfLgAErrxld5shMlfboQdIVmUGFBDTjpd/0Pvsc+
	 kWJ1P5ZK48jFT61Wl2dlaV1dwgjcld2xFtslj7/+6q0bwvyedVMykVXVJLPH9MS8PFJzO
	 We6hgzVbxco0ZgIKeaVgikvLDfa7ZSQ1o+n0461NmMBExZ3Fw/Z8pE6uLM1R09Ryc4WB6
	 J25I1bxtmYGllR80r4mz08lIjAF59Vz5N68h2QehIzLnG65fkBWMAbrwCU1vgtzMAurCv
	 ulu4ChUy671KGDa+Cvr75cKcCgAuXotuAZHFO3Wh7lCjyUGWhrO/JfY1GGyLSCnKcKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212194;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=GaIS8rDbSp1Dk3yjAYKlmErp4corP4Bt81/3Yt/pSmg=;
	b=uuTcAu958991CBpcWevTJQ2TqTbe99Ch0JVzLj5f46uvihtRNOFvG6MmCjOyhH1KZYEO
	 4+Hd+hEpfpuE7RCYNjQ6ymKJSdDnRyTvkCaRaMGAxmjB4DxFU8xkpNGz39ywNSQjoOQKJ
	 PIs6MinJbOgvYT7G5NfXd6/FIcQrYIm8+6mUmtORShvhzgZvggQUGISWMltepcr1kbBlv
	 nQA7v8/5Qe6R3wgSIeh5f34IMkne29M2srtX1bRjbsxSF4qpQYVTMDY1fpvW3b8bpRhod
	 +EyTcv08ihggx+5XjobbpyiDPvdWcij9o7NAKGKhCIkJ4cEsFdZ4x0giPvb7KKbDDXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15CA5606A31F
	for <loongarch@lists.linux.dev>; Fri, 25 Dec 2026 15:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15CA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.68.129])
	by gateway (Coremail) with SMTP id _____8AxqLVZii5raQMsAA--.12644S3;
	Fri, 25 Dec 2026 23:23:05 +0800 (CST)
Received: from kernelserver (unknown [223.64.68.129])
	by front1 (Coremail) with SMTP id qMiowJAxX89Vii5rjYlBAA--.63956S2;
	Fri, 25 Dec 2026 23:23:03 +0800 (CST)
From: Huacai Chen <chenhuacai@loongson.cn>
To: Linus Torvalds <torvalds@linux-foundation.org>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guo Ren <guoren@kernel.org>,
	Xuerui Wang <kernel@xen0n.name>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [GIT PULL] LoongArch changes for v7.5
Date: Fri, 25 Dec 2026 23:22:51 +0800
Message-ID: <20261225152254.1256425-1-chenhuacai@loongson.cn>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJAxX89Vii5rjYlBAA--.63956S2
X-CM-SenderInfo: hfkh0x5xdftxo6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoWxZw1kXw4kZw4xXr1ktFy5GFX_yoWrJr4kpa
	43ur9xKF4xGr43ZFnrG3yUurn3trs3CryaqF4Ykr18Cw1UZryUXr1xKF1kJF98t3yrXr1F
	va4xKwn8Wa18J3cCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8zwZ7UUUUU==

The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/chenhuacai/linux-loongson.git tags/loongarch-7.5

for you to fetch changes up to f1ad6ce22dc10e772df981efb6c0658db737377e:

  selftests/bpf: Enable arena atomics tests for LoongArch (2026-12-23 22:10:27 +0800)

----------------------------------------------------------------
LoongArch changes for v7.5

1, Allow memblock arrays to resize;
2, Detect WriteCombine (WUC) instead of config;
3, Add KASAN_VMALLOC support;
4, New BPF JIT features: instructions array and indirect jumps/calls;
5, New BPF JIT features: large stack, private stack and arena atomics;
6, Some bug fixes and other small changes.

Note: There is a conflict in kernel/liveupdate/kho_block.c but can be
simply fixed by adjusting context.

----------------------------------------------------------------
George Guo (11):
      kho: Include linux/mm.h in kho_block.c
      LoongArch: Allow memblock arrays to resize
      LoongArch: BPF: Consolidate zero-extension in emit_atomic_rmw()
      LoongArch: BPF: Add support for private stack
      LoongArch: BPF: Add support for large stack
      LoongArch: BPF: Add support for signed arena loads
      LoongArch: BPF: Add support for arena atomics
      selftests/bpf: Enable 2 KiB private stack test for LoongArch
      selftests/bpf: Enable struct_ops private stack tests for LoongArch
      selftests/bpf: Enable arena LDSX tests for LoongArch
      selftests/bpf: Enable arena atomics tests for LoongArch

Haoran Jiang (1):
      LoongArch: Add KASAN_VMALLOC support

Huacai Chen (2):
      Merge tag 'bpf-next-7.5' into loongarch-next
      LoongArch: Detect WriteCombine (WUC) instead of config

Thomas Weißschuh (1):
      LoongArch: Remove ifdeffery from vdso/gettimeofday.h

Tiezhu Yang (7):
      LoongArch: BPF: Optimize doubleword loads with ld.d and ldptr.d
      LoongArch: BPF: Optimize BPF_CALL control flow
      LoongArch: BPF: Add support for instructions array
      LoongArch: BPF: Add support for indirect jumps
      LoongArch: BPF: Add support for indirect calls
      selftests/bpf: Enable instruction array test for LoongArch
      selftests/bpf: Enable callx related testcases for LoongArch

Yang Wang (1):
      LoongArch: Add "memory" clobber to local_flush_icache_{all,range}()

 Documentation/bpf/bpf_design_QA.rst                |  13 +-
 arch/loongarch/Kconfig                             |  18 +-
 arch/loongarch/include/asm/cacheflush.h            |   4 +-
 arch/loongarch/include/asm/inst.h                  |   4 +
 arch/loongarch/include/asm/loongarch.h             |   1 +
 arch/loongarch/include/asm/vdso/gettimeofday.h     |   8 -
 arch/loongarch/kernel/env.c                        |   5 +
 arch/loongarch/kernel/setup.c                      |   8 +-
 arch/loongarch/mm/kasan_init.c                     | 132 +++++--
 arch/loongarch/net/bpf_jit.c                       | 378 ++++++++++++++++++---
 arch/loongarch/net/bpf_jit.h                       |   1 +
 kernel/liveupdate/kho_block.c                      |   1 +
 .../libarena/selftests/test_parallel_bitmap.bpf.c  |   1 +
 .../libarena/selftests/test_parallel_spmc.bpf.c    |   1 +
 .../selftests/bpf/prog_tests/bpf_insn_array.c      |   3 +-
 .../selftests/bpf/prog_tests/callx_func_ptr_map.c  |   3 +-
 .../selftests/bpf/prog_tests/callx_rodata_lskel.c  |   3 +-
 .../bpf/prog_tests/struct_ops_private_stack.c      |   3 +-
 tools/testing/selftests/bpf/progs/arena_atomics.c  |   3 +
 tools/testing/selftests/bpf/progs/bpf_misc.h       |   3 +-
 .../selftests/bpf/progs/verifier_large_stack.c     |   1 +
 tools/testing/selftests/bpf/progs/verifier_ldsx.c  |  17 +
 22 files changed, 487 insertions(+), 124 deletions(-)

