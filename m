Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499646;
	b=1/0ixsJQGDJRGqEJO654o/I16J38JHsZyQJdCTl0gl7f06ZGyEJaF0ewPpx7jdWjoSnj
	 jYxwR8aFmz1k6uoPl0WrNgvmM0jPTiTcoGJ6oA5WMEO2CUwe06f1uVgKLqFqa7CXnoL7/
	 hll1eNaP/mwnHebv4LHdUE3EcHDS3JFSUvSdlTHINriWgjuslmlPD8sbHVmyacI/QT+ps
	 zWls52eQKR1+TB2qW+3IgWVZ7FVaNkXyJwSrO0EE17nl8Yvo1XmW1nEyi8rj3slAICqMM
	 Jeo6wQ1wRBYe5FSWo3RXxRtZVLUreb3nYCHRB6cyNdCZrKQTPcVVbK445Pv96a+A12Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499646;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J+6oXNCxcug+PMOSER2KKLfa0+/gc0YsnhZiAKGFk4k=;
	b=BaBjrXc0PhY5uUXKKYRdWN0EG7pjDGbCCA+MfZq/7SN3Mt11CTUN6AVtwPw105jVQB9z
	 oHCtBnGP/uTcXCg6Ro41LuzAXj/3RKl7In2t/nIskr+zlaeH7jGlJ6xNYJafomIVb19ok
	 1QRRQy52jmjNWHEVJ+pAWxPORlQ/oxRzNuSg2GtKHok5Nk9mJKKmZGl/9ClMK/Q/6YUwO
	 21WnZmM/tZmdy8LYJpyM5Bgguwij40awhR4GYur1AdP/CSt78EIPGRLaZ21T+unWz7wcH
	 rTHuz9ZIJ5db+lgPAc5y04SJeq6SnfcwTqw1i1WTaAjBWEiHoaSBkVVj3kH8J6jaQag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1Ld0xAc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F6E606A32C
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 09:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1Ld0xAc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02E21F0157F
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 09:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499645;
	bh=J+6oXNCxcug+PMOSER2KKLfa0+/gc0YsnhZiAKGFk4k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=c1Ld0xAcbSQfW7JoOLpOfRkSNeVS3dQn/mnw9sBYQRLxComxctza77KiBDRfGxSk2
	 m/vhP5zP1a8zYGgiecddsDgRcjR+1rhzNw6BucTc/FD0+tFXSRQCG64org9lcUvYjg
	 vlCPQmzQDFJ0BNcnbXVoaySZ3tg3ByAKgNMVPDXYhn86ao6+0q81jj5sY48kJbuKTm
	 wlO8pQPylCMsqmnzmQKXc3zaXfEBsFhvl9qwoBroIiP6myuDikI8ieS5U3BAW2Sz53
	 WxT3F/BFwK/3NRqsSWulLUhWkGymLQSe6wWXN2XqC34Mkl4zMV04bvEGQ1iKb3kBSW
	 41leeoIAU1zaQ==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c566cf8359cso91864066b.0
        for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 01:27:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHeaVn6ObCSY3uynuhz4xdt6KeMrXxniCcfC4Md89u3u32G/hglU8wRQ7bq3cItd9tEu5EsnlUsFdc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFVNablegeIWqyr2luavr3peraoCTwJ91oO4YQ7ZgQ9FSadJI1h
	vVTgZANPUyK7qL918IoI/az+pup4WoHkYzNbQwz7L9ObNtWkIx0dYVGiXC8m0Z+rKrak0CnHHdu
	Xsyz37f2o6zx4RrkDFvJt/+Ny5m7K6x8=
X-Received: by 2002:a17:907:940e:b0:c56:42e0:c2db with SMTP id
 a640c23a62f3a-c56a38b4ce9mr83868866b.44.1797499644530; Thu, 17 Dec 2026
 01:27:24 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215070607.28522-1-yangtiezhu@loongson.cn>
In-Reply-To: <20261215070607.28522-1-yangtiezhu@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:27:10 +0800
X-Gmail-Original-Message-ID: <CAAhV-H5PKhOtoc26sDa-yQxG1=LBg+0qSFDUWRiV816_qq0Azw@mail.gmail.com>
X-Gm-Features: Aa3M54rQhvkTackUz_QvF-L7sYE9E7_b31harVSoemRmxafxkgtaJXRE_BH_EBE
Message-ID: <CAAhV-H5PKhOtoc26sDa-yQxG1=LBg+0qSFDUWRiV816_qq0Azw@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] LoongArch: Fix ptrace single-step and hw
 breakpoint signal handling
To: Tiezhu Yang <yangtiezhu@loongson.cn>
Cc: George Guo <guodongtai@kylinos.cn>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.

Huacai

On Tue, Dec 15, 2026 at 3:06=E2=80=AFPM Tiezhu Yang <yangtiezhu@loongson.cn=
> wrote:
>
> Based on 7.4-rc7, but can also apply cleanly to the latest
> loongarch-next tree.
>
> Add a new patch #1 to fix the corner case where a debugger
> single-steps first and then sets a hardware breakpoint in
> slot 0 via PTRACE_SETREGSET (NT_LOONGARCH_HW_BREAK).
>
> Keep the v3 change in do_watch() as patch #2 to only send
> SIGTRAP for ptrace single-step, fixing the BPF "perf_skip"
> selftest failure.
>
> Both patches have been tested on Loongson-3A6000/3C6000:
>
> (1) perf event
> $ sudo ./test_progs -t perf_skip | tail -1
> Summary: 1/0 PASSED, 0 SKIPPED, 0/0 FAILED
>
> (2) ptrace hwbp
> $ cat test.c
>   #include <stdio.h>
>
>   int a =3D 0;
>
>   int main()
>   {
>         printf("start test\n");
>         a =3D 1;
>         printf("a =3D %d\n", a);
>         printf("end test\n");
>         return 0;
>   }
> $ gcc -g test.c -o test
> $ ./test
> start test
> a =3D 1
> end test
> $ gdb test
> ...
> (gdb) start
> Temporary breakpoint 1 at 0x1200006d8: file test.c, line 7.
> ...
> Temporary breakpoint 1, main () at test.c:7
> 7               printf("start test\n");
> (gdb) watch a
> Hardware watchpoint 2: a
> (gdb) hbreak 10
> Hardware assisted breakpoint 3 at 0x120000700: file test.c, line 10.
> (gdb) c
> Continuing.
> start test
>
> Hardware watchpoint 2: a
>
> Old value =3D 0
> New value =3D 1
> main () at test.c:9
> 9               printf("a =3D %d\n", a);
> (gdb) c
> Continuing.
> a =3D 1
>
> Breakpoint 3, main () at test.c:10
> 10              printf("end test\n");
> (gdb) c
> Continuing.
> end test
> [Inferior 1 (process 58353) exited normally]
>
> (3) ptrace step
> $ cat test_step.c
>   #include <stdio.h>
>   #include <stdlib.h>
>   #include <unistd.h>
>   #include <sys/ptrace.h>
>   #include <sys/wait.h>
>   #include <sys/user.h>
>
>   int main(void)
>   {
>         pid_t child =3D fork();
>
>         if (child =3D=3D 0) {
>                 ptrace(PTRACE_TRACEME, 0, NULL, NULL);
>                 kill(getpid(), SIGSTOP);
>
>                 asm volatile("nop\n\t"
>                              "nop\n\t"
>                              "nop\n\t");
>                 return 0;
>         }
>
>         int status;
>         waitpid(child, &status, 0);
>         if (!WIFSTOPPED(status)) {
>                 printf("Child did not stop initially.\n");
>                 return 1;
>         }
>
>         printf("Triggering PTRACE_SINGLESTEP...\n");
>         if (ptrace(PTRACE_SINGLESTEP, child, NULL, NULL) < 0) {
>                 perror("ptrace PTRACE_SINGLESTEP failed");
>                 return 1;
>         }
>
>         waitpid(child, &status, 0);
>         if (WIFSTOPPED(status) && WSTOPSIG(status) =3D=3D SIGTRAP) {
>                 printf("SUCCESS: Child stopped on SIGTRAP after single-st=
ep!\n");
>         } else if (WIFEXITED(status)) {
>                 printf("FAIL: Child ran to completion without stopping on=
 SIGTRAP!\n");
>         } else {
>                 printf("UNEXPECTED: status =3D 0x%x\n", status);
>         }
>
>         ptrace(PTRACE_CONT, child, NULL, NULL);
>         waitpid(child, &status, 0);
>         return 0;
>   }
> $ gcc test_step.c -o test_step
> $ ./test_step
> Triggering PTRACE_SINGLESTEP...
> SUCCESS: Child stopped on SIGTRAP after single-step!
>
> (4) ptrace step and hwbp
> $ cat test_step_hwbp.c
>   #define _GNU_SOURCE
>   #include <elf.h>
>   #include <signal.h>
>   #include <stddef.h>
>   #include <stdint.h>
>   #include <stdio.h>
>   #include <string.h>
>   #include <sys/ptrace.h>
>   #include <sys/uio.h>
>   #include <sys/user.h>
>   #include <sys/wait.h>
>   #include <unistd.h>
>
>   struct loongarch_hw_bp {
>         uint64_t dbg_info;
>         struct {
>                 uint64_t addr;
>                 uint64_t mask;
>                 uint32_t ctrl;
>                 uint32_t pad;
>         } dbg_regs[16];
>   };
>
>   extern char target_one[], target_two[];
>
>   static pid_t __attribute__((noinline)) start_child(void)
>   {
>         int st;
>         pid_t pid =3D fork();
>
>         if (pid =3D=3D 0) {
>                 ptrace(PTRACE_TRACEME, 0, NULL, NULL);
>                 kill(getpid(), SIGSTOP);
>                 asm volatile("nop\n\t"
>                              ".globl target_one\n\t"
>                              "target_one:\n\t"
>                              "nop\n\t"
>                              ".globl target_two\n\t"
>                              "target_two:\n\t"
>                              "nop\n\t");
>                 _exit(0);
>         }
>         waitpid(pid, &st, 0);
>         return pid;
>   }
>
>   static uint64_t read_pc(pid_t pid)
>   {
>         struct user_regs_struct regs;
>         struct iovec io =3D { .iov_base =3D &regs, .iov_len =3D sizeof(re=
gs) };
>
>         ptrace(PTRACE_GETREGSET, pid, NT_PRSTATUS, &io);
>         return regs.csr_era;
>   }
>
>   static int install_bp0(pid_t pid, uint64_t addr)
>   {
>         struct loongarch_hw_bp state =3D {
>                 .dbg_regs[0] =3D { .addr =3D addr, .ctrl =3D 0x8 }
>         };
>         struct iovec io =3D {
>                 .iov_base =3D &state,
>                 .iov_len =3D offsetof(struct loongarch_hw_bp, dbg_regs[1]=
)
>         };
>         return ptrace(PTRACE_SETREGSET, pid, NT_LOONGARCH_HW_BREAK, &io);
>   }
>
>   static int single_step(pid_t pid)
>   {
>         int st;
>         siginfo_t info;
>         uint64_t old_pc =3D read_pc(pid);
>
>         if (ptrace(PTRACE_SINGLESTEP, pid, NULL, NULL) < 0)
>                 return -1;
>         waitpid(pid, &st, 0);
>         if (!WIFSTOPPED(st) || WSTOPSIG(st) !=3D SIGTRAP)
>                 return -1;
>         if (read_pc(pid) =3D=3D old_pc)
>                 return -1;
>
>         ptrace(PTRACE_GETSIGINFO, pid, NULL, &info);
>
>         if (info.si_code =3D=3D SI_KERNEL)
>                 return 0;
>         else
>                 return -1;
>   }
>
>   static int verify_bp(pid_t pid, uint64_t want_pc)
>   {
>         int st;
>         siginfo_t info;
>
>         ptrace(PTRACE_CONT, pid, NULL, NULL);
>         waitpid(pid, &st, 0);
>         if (!WIFSTOPPED(st) || WSTOPSIG(st) !=3D SIGTRAP)
>                 return -1;
>
>         ptrace(PTRACE_GETSIGINFO, pid, NULL, &info);
>
>         if (read_pc(pid) =3D=3D want_pc && info.si_code =3D=3D TRAP_HWBKP=
T)
>                 return 0;
>         else
>                 return -1;
>   }
>
>   static int test_seq(int mode)
>   {
>         int st, ok =3D -1;
>         uint64_t pc1 =3D (uint64_t)(uintptr_t)target_one;
>         uint64_t pc2 =3D (uint64_t)(uintptr_t)target_two;
>         pid_t pid =3D start_child();
>         const char *names[] =3D {
>                 "",
>                 "hwbp -> step -> hwbp",
>                 "step -> hwbp -> step -> hwbp",
>         };
>
>         if (mode =3D=3D 1) {
>                 /* 1. Start with hwbp at pc1 */
>                 if (install_bp0(pid, pc1) || verify_bp(pid, pc1))
>                         goto out;
>                 /* 2. Switch to single-step */
>                 if (single_step(pid))
>                         goto out;
>                 /* 3. Switch back to hwbp at pc2 */
>                 if (install_bp0(pid, pc2) || verify_bp(pid, pc2))
>                         goto out;
>         } else {
>                 /* 1. Start with single-step */
>                 if (single_step(pid))
>                         goto out;
>                 /* 2. Switch to hwbp at pc1 */
>                 if (install_bp0(pid, pc1) || verify_bp(pid, pc1))
>                         goto out;
>                 /* 3. Switch back to single-step */
>                 if (single_step(pid))
>                         goto out;
>                 /* 4. Switch back to hwbp at pc2 */
>                 if (install_bp0(pid, pc2) || verify_bp(pid, pc2))
>                         goto out;
>         }
>
>         ok =3D 0;
>   out:
>         printf("[Case %d] %s (%s)\n",
>                 mode, ok =3D=3D 0 ? "PASS" : "FAIL", names[mode]);
>         ptrace(PTRACE_KILL, pid, NULL, NULL);
>         waitpid(pid, &st, 0);
>         return ok;
>   }
>
>   int main(void)
>   {
>         int c1 =3D test_seq(1);
>         int c2 =3D test_seq(2);
>
>         return (c1 || c2) ? 1 : 0;
>   }
> $ gcc test_step_hwbp.c -o test_step_hwbp
> $ ./test_step_hwbp
> [Case 1] PASS (hwbp -> step -> hwbp)
> [Case 2] PASS (step -> hwbp -> step -> hwbp)
>
> Tiezhu Yang (2):
>   LoongArch: ptrace: Fix breakpoint slot reusing between step and hbp
>   LoongArch: Only send SIGTRAP signal for ptrace single-step in
>     do_watch()
>
>  arch/loongarch/include/asm/hw_breakpoint.h |  4 ++--
>  arch/loongarch/kernel/hw_breakpoint.c      | 18 ++----------------
>  arch/loongarch/kernel/ptrace.c             |  9 ++++++++-
>  arch/loongarch/kernel/traps.c              | 12 +++++-------
>  4 files changed, 17 insertions(+), 26 deletions(-)
>
> --
> 2.42.0
>
