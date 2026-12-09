Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821577;
	b=ZL43trLdqZ8piMW1zgGrmKaJfvKI673zxOP7uXfgneVjafRLQV5gfgaKUrUJlRqMqUY8
	 0m8Hg56JqwkyNVNEFZt8b6HQWDKmh0tmguCeh0AlFhqa/8uvWyFPBl8av3WucO+KDlbCY
	 nHljW3erGpuJ+y0BYKtLJY35utt7go2LB1pltCNTtCHasApm4qjNagOmLhsteBO5PayFt
	 AkxNAllL2OcVbjuhK29huEKiBbsNigIK5D8BuD5RCUBG0NnCv0DhRgdVVPk4O+r+ktqmk
	 Fy7OYPjE42vjZAEFYjCkLyNXJsAzQmwJNVjfhJ2IGjvqNuKO62AM5KMfIQ9BoQ4r+Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821577;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=fNV3SGixg8tUmLFrTd/q2JW7asv3tcODZlkpLAOdiB8=;
	b=lRZ2MT0u+RDdBjfsfJefPOuIiUmecoq1Zn/t8XbuoX+lDZD6+r+e7DIs8rYdUw7glpF3
	 41Ax1BrGTcdNxD9d6of0Nra2TI5XA4srXD8XugL3xiAcafPXC3UENBdyaKIoEfz+hi0h+
	 pbtYrMXh3JjeiVzepFYbSofexwdaAiRj8S5i3IL3/QyI2EXnWoIGvS0fi8she43S+0cBa
	 KsGL0OJ5aXU4bRh1ioa3qZxnPagWhz5TnZ6FnKt8q2xFPeBjOKa/AUI4ylfTgXEAqIi7i
	 tNpy5gYis1NLoodIYgRYZyyfOff1lJvw/MeJtn6tKcpZEToaMTM4EAC4LDArQbeHN8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 443CD606A33C
	for <loongarch@lists.linux.dev>; Wed,  9 Dec 2026 13:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443CD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8CxQNE+UhlrthMnAA--.3422S3;
	Wed, 09 Dec 2026 21:06:07 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxBc09UhlrhjU7AA--.21947S2;
	Wed, 09 Dec 2026 21:06:06 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 0/7] LoongArch: Add Kernel Control Flow Integrity (kCFI) support
Date: Wed,  9 Dec 2026 21:05:58 +0800
Message-ID: <20261209130605.22237-1-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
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
X-CM-TRANSID:qMiowJDxBc09UhlrhjU7AA--.21947S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7WFyfXrW7tF17Kr4DAw4rXrc_yoW8Gry3pr
	nrursxGr48Crn3Awnxt34Dur15Jr1xGr1ag3WayryrCry2qF15Xrn5GryDXFyUK3yrJrW0
	qFn5Gw15KF4UJagCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
	kF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j1q2_UUUUU=

This series is based on 7.4-rc6, compile and boot tested only
on Loongson-3C6000 with Clang 22, need to do more testing.

Tiezhu Yang (7):
  LoongArch: Make syscall table const
  LoongArch: Implement syscall wrappers
  objtool/LoongArch: Fix build error under CONFIG_CFI
  LoongArch: Add types to indirectly called assembly functions
  LoongArch: Add Kernel Control Flow Integrity error handling
  LoongArch: BPF: Add Kernel Control Flow Integrity support
  LoongArch: Select ARCH_SUPPORTS_CFI to allow CFI support

 arch/loongarch/Kconfig                       |  3 +
 arch/loongarch/include/asm/cfi.h             | 19 +++++
 arch/loongarch/include/asm/linkage.h         |  4 +
 arch/loongarch/include/asm/syscall.h         |  2 +-
 arch/loongarch/include/asm/syscall_wrapper.h | 81 +++++++++++++++++++
 arch/loongarch/kernel/Makefile               |  1 +
 arch/loongarch/kernel/cfi.c                  | 85 ++++++++++++++++++++
 arch/loongarch/kernel/mcount_dyn.S           |  7 +-
 arch/loongarch/kernel/syscall.c              | 26 ++++--
 arch/loongarch/kernel/traps.c                |  8 ++
 arch/loongarch/net/bpf_jit.c                 | 25 +++++-
 tools/objtool/arch/loongarch/decode.c        |  6 ++
 12 files changed, 254 insertions(+), 13 deletions(-)
 create mode 100644 arch/loongarch/include/asm/cfi.h
 create mode 100644 arch/loongarch/include/asm/syscall_wrapper.h
 create mode 100644 arch/loongarch/kernel/cfi.c

-- 
2.42.0

