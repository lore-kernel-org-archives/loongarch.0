Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318384;
	b=CbUHHWkBH74EoO6r1fVn/1r7eDhAS1XtT+bxqeBIK1RPUgIw4+G3a23TxXktb2g03UUo
	 mzl0TDx+gjA3j+ElVV+eA1tAizEsaNAn2CVx3ZXVwrq7E24EO/tunhxq1ay5p0UJc6Quy
	 FBsGBuH+hh1xJOAbT1moW/efDniZUWFbvFQfcEBSJogMcsOlTAdiddVoLhkx0TygVJRpJ
	 kYz3EZ81Zvtol6HimY60JhPHL9qbBs9r4dZHlVfevdqePGNvyYgXfSBbAS8NGgFvovBUp
	 EEuabWGPV78O4ig7lGS97amQ+HSBiJt9tvK5cfUkoeAzZ0owtYujnKWM9+gInG0NG2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318384;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=InW28QVIVvPu6GaNipjVB6hGJGwmPUfVQLLCa0kuNY4=;
	b=RiD0VLaaX2ll66zdeh3dRpTuW2M2jFxKtybCJEAYaG2cowby+67DqjgntL4JrGRN68mN
	 35MnQmih1psCpu7svwhxQbki/el5HYMScFqoz9gM+leicKiyecOBaDedwkrQPGLhde9es
	 Ha9hQtkqTIWCvl+od2VIeJ9Eol2zYFq8TClNhmWIAT/HYjmKF7nmWVM5gCY0gokzBSKuA
	 1tRLSK9Mh878axE6wQ5zL4Xi828FVcJ3Wb4dZ+S/9Uu2omxb6Jl6DfOoPmRDF268Y4+HN
	 ZDJMAb9MmcXF9jWB948W5O1hpTekr6qS44i20/3RJnfmBcmhoLYQaAN9m4HGgpS+GSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5679B606A31F
	for <loongarch@lists.linux.dev>; Tue, 15 Dec 2026 07:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5679B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8Bxn9Hj5iBr3aQoAA--.45891S3;
	Tue, 15 Dec 2026 15:06:11 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxg8zg5iBr0yA9AA--.26215S2;
	Tue, 15 Dec 2026 15:06:08 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: George Guo <guodongtai@kylinos.cn>,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] LoongArch: Fix ptrace single-step and hw breakpoint signal handling
Date: Tue, 15 Dec 2026 15:06:05 +0800
Message-ID: <20261215070607.28522-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxg8zg5iBr0yA9AA--.26215S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxuFWDuF17GF4UJry5ZrW7Jrc_yoWxXw1xpF
	WUurZ5Kr4rAFWUCrsFyw47Arn0kwn7uFyxKryxJ3yaya1jqrWrJryvkrySkF4rG3ykW34Y
	vF4DCa1S9F43ZFcCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0UMc
	02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAF
	wI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxAIw28IcxkI7V
	AKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCj
	r7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6x
	IIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAI
	w20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x
	0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxU70PfDUUUU

Based on 7.4-rc7, but can also apply cleanly to the latest
loongarch-next tree.

Add a new patch #1 to fix the corner case where a debugger
single-steps first and then sets a hardware breakpoint in
slot 0 via PTRACE_SETREGSET (NT_LOONGARCH_HW_BREAK).

Keep the v3 change in do_watch() as patch #2 to only send
SIGTRAP for ptrace single-step, fixing the BPF "perf_skip"
selftest failure.

Both patches have been tested on Loongson-3A6000/3C6000:

(1) perf event
$ sudo ./test_progs -t perf_skip | tail -1
Summary: 1/0 PASSED, 0 SKIPPED, 0/0 FAILED

(2) ptrace hwbp
$ cat test.c
  #include <stdio.h>

  int a = 0;

  int main()
  {
  	printf("start test\n");
  	a = 1;
  	printf("a = %d\n", a);
  	printf("end test\n");
  	return 0;
  }
$ gcc -g test.c -o test
$ ./test
start test
a = 1
end test
$ gdb test
...
(gdb) start
Temporary breakpoint 1 at 0x1200006d8: file test.c, line 7.
...
Temporary breakpoint 1, main () at test.c:7
7		printf("start test\n");
(gdb) watch a
Hardware watchpoint 2: a
(gdb) hbreak 10
Hardware assisted breakpoint 3 at 0x120000700: file test.c, line 10.
(gdb) c
Continuing.
start test

Hardware watchpoint 2: a

Old value = 0
New value = 1
main () at test.c:9
9		printf("a = %d\n", a);
(gdb) c
Continuing.
a = 1

Breakpoint 3, main () at test.c:10
10		printf("end test\n");
(gdb) c
Continuing.
end test
[Inferior 1 (process 58353) exited normally]

(3) ptrace step
$ cat test_step.c
  #include <stdio.h>
  #include <stdlib.h>
  #include <unistd.h>
  #include <sys/ptrace.h>
  #include <sys/wait.h>
  #include <sys/user.h>

  int main(void)
  {
  	pid_t child = fork();

  	if (child == 0) {
  		ptrace(PTRACE_TRACEME, 0, NULL, NULL);
  		kill(getpid(), SIGSTOP);

  		asm volatile("nop\n\t"
  			     "nop\n\t"
  			     "nop\n\t");
  		return 0;
  	}

  	int status;
  	waitpid(child, &status, 0);
  	if (!WIFSTOPPED(status)) {
  		printf("Child did not stop initially.\n");
  		return 1;
  	}

  	printf("Triggering PTRACE_SINGLESTEP...\n");
  	if (ptrace(PTRACE_SINGLESTEP, child, NULL, NULL) < 0) {
  		perror("ptrace PTRACE_SINGLESTEP failed");
  		return 1;
  	}

  	waitpid(child, &status, 0);
  	if (WIFSTOPPED(status) && WSTOPSIG(status) == SIGTRAP) {
  		printf("SUCCESS: Child stopped on SIGTRAP after single-step!\n");
  	} else if (WIFEXITED(status)) {
  		printf("FAIL: Child ran to completion without stopping on SIGTRAP!\n");
  	} else {
  		printf("UNEXPECTED: status = 0x%x\n", status);
  	}

  	ptrace(PTRACE_CONT, child, NULL, NULL);
  	waitpid(child, &status, 0);
  	return 0;
  }
$ gcc test_step.c -o test_step
$ ./test_step
Triggering PTRACE_SINGLESTEP...
SUCCESS: Child stopped on SIGTRAP after single-step!

(4) ptrace step and hwbp
$ cat test_step_hwbp.c
  #define _GNU_SOURCE
  #include <elf.h>
  #include <signal.h>
  #include <stddef.h>
  #include <stdint.h>
  #include <stdio.h>
  #include <string.h>
  #include <sys/ptrace.h>
  #include <sys/uio.h>
  #include <sys/user.h>
  #include <sys/wait.h>
  #include <unistd.h>

  struct loongarch_hw_bp {
  	uint64_t dbg_info;
  	struct {
  		uint64_t addr;
  		uint64_t mask;
  		uint32_t ctrl;
  		uint32_t pad;
  	} dbg_regs[16];
  };

  extern char target_one[], target_two[];

  static pid_t __attribute__((noinline)) start_child(void)
  {
  	int st;
  	pid_t pid = fork();

  	if (pid == 0) {
  		ptrace(PTRACE_TRACEME, 0, NULL, NULL);
  		kill(getpid(), SIGSTOP);
  		asm volatile("nop\n\t"
  			     ".globl target_one\n\t"
  			     "target_one:\n\t"
  			     "nop\n\t"
  			     ".globl target_two\n\t"
  			     "target_two:\n\t"
  			     "nop\n\t");
  		_exit(0);
  	}
  	waitpid(pid, &st, 0);
  	return pid;
  }

  static uint64_t read_pc(pid_t pid)
  {
  	struct user_regs_struct regs;
  	struct iovec io = { .iov_base = &regs, .iov_len = sizeof(regs) };

  	ptrace(PTRACE_GETREGSET, pid, NT_PRSTATUS, &io);
  	return regs.csr_era;
  }

  static int install_bp0(pid_t pid, uint64_t addr)
  {
  	struct loongarch_hw_bp state = {
  		.dbg_regs[0] = { .addr = addr, .ctrl = 0x8 }
  	};
  	struct iovec io = {
  		.iov_base = &state,
  		.iov_len = offsetof(struct loongarch_hw_bp, dbg_regs[1])
  	};
  	return ptrace(PTRACE_SETREGSET, pid, NT_LOONGARCH_HW_BREAK, &io);
  }

  static int single_step(pid_t pid)
  {
  	int st;
  	siginfo_t info;
  	uint64_t old_pc = read_pc(pid);

  	if (ptrace(PTRACE_SINGLESTEP, pid, NULL, NULL) < 0)
  		return -1;
  	waitpid(pid, &st, 0);
  	if (!WIFSTOPPED(st) || WSTOPSIG(st) != SIGTRAP)
  		return -1;
  	if (read_pc(pid) == old_pc)
  		return -1;

  	ptrace(PTRACE_GETSIGINFO, pid, NULL, &info);

  	if (info.si_code == SI_KERNEL)
  		return 0;
  	else
  		return -1;
  }

  static int verify_bp(pid_t pid, uint64_t want_pc)
  {
  	int st;
  	siginfo_t info;

  	ptrace(PTRACE_CONT, pid, NULL, NULL);
  	waitpid(pid, &st, 0);
  	if (!WIFSTOPPED(st) || WSTOPSIG(st) != SIGTRAP)
  		return -1;

  	ptrace(PTRACE_GETSIGINFO, pid, NULL, &info);

  	if (read_pc(pid) == want_pc && info.si_code == TRAP_HWBKPT)
  		return 0;
  	else
  		return -1;
  }

  static int test_seq(int mode)
  {
  	int st, ok = -1;
  	uint64_t pc1 = (uint64_t)(uintptr_t)target_one;
  	uint64_t pc2 = (uint64_t)(uintptr_t)target_two;
  	pid_t pid = start_child();
  	const char *names[] = {
  		"",
  		"hwbp -> step -> hwbp",
  		"step -> hwbp -> step -> hwbp",
  	};

  	if (mode == 1) {
  		/* 1. Start with hwbp at pc1 */
  		if (install_bp0(pid, pc1) || verify_bp(pid, pc1))
  			goto out;
  		/* 2. Switch to single-step */
  		if (single_step(pid))
  			goto out;
  		/* 3. Switch back to hwbp at pc2 */
  		if (install_bp0(pid, pc2) || verify_bp(pid, pc2))
  			goto out;
  	} else {
  		/* 1. Start with single-step */
  		if (single_step(pid))
  			goto out;
  		/* 2. Switch to hwbp at pc1 */
  		if (install_bp0(pid, pc1) || verify_bp(pid, pc1))
  			goto out;
  		/* 3. Switch back to single-step */
  		if (single_step(pid))
  			goto out;
  		/* 4. Switch back to hwbp at pc2 */
  		if (install_bp0(pid, pc2) || verify_bp(pid, pc2))
  			goto out;
  	}

  	ok = 0;
  out:
  	printf("[Case %d] %s (%s)\n",
  		mode, ok == 0 ? "PASS" : "FAIL", names[mode]);
  	ptrace(PTRACE_KILL, pid, NULL, NULL);
  	waitpid(pid, &st, 0);
  	return ok;
  }

  int main(void)
  {
  	int c1 = test_seq(1);
  	int c2 = test_seq(2);

  	return (c1 || c2) ? 1 : 0;
  }
$ gcc test_step_hwbp.c -o test_step_hwbp
$ ./test_step_hwbp
[Case 1] PASS (hwbp -> step -> hwbp)
[Case 2] PASS (step -> hwbp -> step -> hwbp)

Tiezhu Yang (2):
  LoongArch: ptrace: Fix breakpoint slot reusing between step and hbp
  LoongArch: Only send SIGTRAP signal for ptrace single-step in
    do_watch()

 arch/loongarch/include/asm/hw_breakpoint.h |  4 ++--
 arch/loongarch/kernel/hw_breakpoint.c      | 18 ++----------------
 arch/loongarch/kernel/ptrace.c             |  9 ++++++++-
 arch/loongarch/kernel/traps.c              | 12 +++++-------
 4 files changed, 17 insertions(+), 26 deletions(-)

-- 
2.42.0

