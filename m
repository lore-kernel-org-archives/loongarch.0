Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821576;
	b=KQugsZu1xvXJLPT4e/oxEtGB5ke2B9P7Nucpcq9tlMY4KLp0ROmO9IUygQd7sU6CqOLa
	 htsrY1VhbgAvnmxCHpoRyEMOBYMhvLryx9y8XGdji9Bd9eqXDpVxk1rHmf0fLQBKu6A/N
	 8fpSTL7qhqIqay3kjsK7C3OtMMlZGMK8lLkKr1PmqiyM/e+Flh2k+fu/DXCQFtF/XNC3P
	 XPX67+KStKtIOgYvI2n9X/23zg7jK46cGrYTbXRBbHhYuz5RxgqVwdk4IRiEzFwd1SFB1
	 NZXmpQ/aB9fb/dKL3MwPwZiU0vnuhtQ9orfvjRCOT20nP84IGq/bfxFTGuce7phxqRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821576;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=CoQRtHxSPUQzlGyBjQ4q/uPWbdpethjUM+X4LPyoewA=;
	b=IlHkuwzpXLv1oV+YOWNXP/VPxdMl781FBax7/24+Ta7iKdQo309pnXvvP/lUBDQR901e
	 smumJEslcM5z7S3XzcgtfKBzt/wjNsweShHfi/ogI8msvxrjeMM1rWky2WyBrXfkbLfJr
	 eGEtDFjZgUidl9ejl9pbD7lNayvsTgZQumRAoGNvu7ir8b8KEfbd+sdTk4cqD2BRGmP65
	 WWE8AneEqSy9d9yjO3F2vaoa7znciYO2WzH/GVc5AHt9ZeHJ00/jDyLAyFC8QzKcB9EF3
	 eUhBfs0SIsUXmnBqfQEsiy1OFjW2l00cUMCZa/IbLjBjnUNtSd/zkG7f7nAOL5nUI7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B267A606A32D
	for <loongarch@lists.linux.dev>; Wed,  9 Dec 2026 13:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B267A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxTNA+UhlruRMnAA--.2833S3;
	Wed, 09 Dec 2026 21:06:06 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxBc09UhlrhjU7AA--.21947S3;
	Wed, 09 Dec 2026 21:06:06 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 1/7] LoongArch: Make syscall table const
Date: Wed,  9 Dec 2026 21:05:59 +0800
Message-ID: <20261209130605.22237-2-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261209130605.22237-1-yangtiezhu@loongson.cn>
References: <20261209130605.22237-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxBc09UhlrhjU7AA--.21947S3
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7CFW7tryrWryfCFWxGr4ftFc_yoW8uFyDpF
	yDAw1kKr4rW3WFyF9rAFyUWrs8Ja1DuF12q3WDKr15AwnrXa45Xr1DJasFqF18tay7GrWF
	qrsayry3tF4DXagCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv
	67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
	kF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j1WlkUUUUU=

sys_call_table[] should never be modified at runtime. Mark it as const
so that it is placed in the read-only data section, at least preventing
modification of the syscall table at compile time for now and preparing
for strict kernel RWX protection in the future.

Before:
  $ sudo grep -w -E '(__start_rodata|__end_rodata|_sdata|_edata|sys_call_table)' /proc/kallsyms
  9000000002390000 D _sdata
  9000000002390000 D __start_rodata
  90000000039b4000 D __end_rodata
  9000000003c64420 D sys_call_table
  9000000004bcfc00 R _edata

After:
  $ sudo grep -w -E '(__start_rodata|__end_rodata|_sdata|_edata|sys_call_table)' /proc/kallsyms
  9000000002390000 D _sdata
  9000000002390000 D __start_rodata
  9000000002f21100 D sys_call_table
  90000000039b4000 D __end_rodata
  9000000004bcec00 R _edata

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/include/asm/syscall.h | 2 +-
 arch/loongarch/kernel/syscall.c      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/loongarch/include/asm/syscall.h b/arch/loongarch/include/asm/syscall.h
index d9275010f548..a98aec1e1a6c 100644
--- a/arch/loongarch/include/asm/syscall.h
+++ b/arch/loongarch/include/asm/syscall.h
@@ -18,7 +18,7 @@
 #include <asm/ptrace.h>
 #include <asm/unistd.h>
 
-extern void *sys_call_table[];
+extern void * const sys_call_table[];
 
 static inline long syscall_get_nr(struct task_struct *task,
 				  struct pt_regs *regs)
diff --git a/arch/loongarch/kernel/syscall.c b/arch/loongarch/kernel/syscall.c
index 62264e422467..1a2a6acd3243 100644
--- a/arch/loongarch/kernel/syscall.c
+++ b/arch/loongarch/kernel/syscall.c
@@ -43,7 +43,7 @@ SYSCALL_DEFINE6(mmap2, unsigned long, addr, unsigned long, len, unsigned long,
 	return ksys_mmap_pgoff(addr, len, prot, flags, fd, offset >> (PAGE_SHIFT - 12));
 }
 
-void *sys_call_table[__NR_syscalls] = {
+void * const sys_call_table[__NR_syscalls] = {
 	[0 ... __NR_syscalls - 1] = sys_ni_syscall,
 #ifdef CONFIG_32BIT
 #include <asm/syscall_table_32.h>
-- 
2.42.0

