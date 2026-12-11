Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954125;
	b=1uwKNEopsk1jHb0A11wpl1wbkhyABmcQ6YLCIuobmpGiAcYY8qY9V56c1frHkBUNtg+B
	 NUWUrpOdWR+P0f1uccpR+3v+zMI1VSSkIPS7EV3gmCuzjFIcs92rvpMTWbdyQ5Qv2Q1wy
	 DuaqZ/CvZ68L9/xRjWIO76caVuscjzoTN3BKxpE1nm9/JuT2oQmCZLErcesyg8klXc9PX
	 /sO8dlM6EPwQwbq8F97ARXhFa8L2oz9GjLev+dCTqTfuiUfO3fZFUroRL5eJg36PFmE6+
	 pPre1znFAiHwmdkr4JjaBELtLmIubjP6PskZYKIr3QLchxEzT66NtoLvkMn8f8BCDuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BcN83Bf3SG8xbEFeIxRT+g5RRLqrw9Um3aKc+Gc0Sas=;
	b=TRXsqZLJr5b+lnUszjGqiX04Cwua0bQ8rIfooXZAw2qJ/RXJ+qBRf44WYQxYrm7lIkhy
	 JGY0wnB4B/+bOw7yz8nKJVb318L/cVexj6VIlYw/S6M8ypcYPat2GUrgQ3oP/ugGlMpKF
	 Hso4tZ65B873DOXcH87TL27oImmaEc/z2TrgdwzsN2/a/y9MghbK1m8h92Pa0Y4hem8T4
	 sisni42vKntpL4tmBYD1XDr/yt9JdQjAjewSC5pnysfe21J160NK5TFCWEsZU1O2NPaDU
	 teqA44WmIqxkM4HVv7AM2wyp/s+RQwz6bSHBB3tIHCP9UyR7LWstgvN4q3bHfeQN9hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIxTA+M3;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E45606A32D
	for <loongarch@lists.linux.dev>; Fri, 11 Dec 2026 01:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E45606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIxTA+M3
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949dcf80821so42147085a.0
        for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 17:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954124; x=1797558924; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BcN83Bf3SG8xbEFeIxRT+g5RRLqrw9Um3aKc+Gc0Sas=;
        b=nIxTA+M3SYjXouB4xWkuatesow/dSsowmk/WBm2VWdnsnZAZXjLDuVFnxUPJ05ZhaM
         TocDqoTiuidzGj8EeZGM3N5B6dKucUZdSY3P/pOOP5z2xGeajaLwdh8u2K0/apDrs/2O
         7EQjimQXRnneT5heUbsnVm0frqrkxH8PeIcV5vfS5utseW3x+lFlqHbQlAePl++vuLEQ
         8oYMPPAxCVcuArvy+uEuLGJdFrKFBjmEmK7zRN1dDw/QGob09831HlosgbCFmJWZceru
         Bw1d6aYW32skwjt1zA/qtamqqbIU7kLCaU4nvo0qY2Bfs5FXlaRkNaOjoNpZZeSMxzyP
         l8Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954124; x=1797558924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BcN83Bf3SG8xbEFeIxRT+g5RRLqrw9Um3aKc+Gc0Sas=;
        b=S69BBxeFBs+qxxXK5THfvOHs11xS7UuCh7NmG9sQgqpiqfOMNEFiyjjyj1CISZ/OWs
         kYAoj+IuLo3FEpFxjmXF5xkJhekBUUeQvmPviJNp6NIWi2YOXxa0lxTti2+ZroUvmK/j
         /394tTSOMVwveLnatfkKiLUd6czXA5PWbFDvL7QDMQxpV/JYPpgJtf8FIpyOiTjuph+3
         xeIHtemVmL+87wTd+ywu8BCS9dpBrs6C3StCnGkZmCW9AqEIqihOSQJ9fuQ6uUtLfilF
         05jl465+XFlrCi2eCQI5LPTY1H6qDwK6+D1TawQlPdbhoi1M8k59CghjgRIVfplYWuys
         f3sw==
X-Forwarded-Encrypted: i=1; AL+hErGO1IabilxTdgLoS/r1GjrXH/cPqN1+//A2cUFYDfP3BekQRMyJs/NA2SETzaX2aDKZ/GVwKPx9ikU=@lists.linux.dev
X-Gm-Message-State: APuU4Z99kTEx99B8EOHEcPcs3MbeIyysyHkKaasaeFkavrbvwQLd1Fc5
	17oKq+y0VoQ2ZDVpflNtpZNQXud2TklIuSYneZxqfityihj3RM3PmGxg
X-Gm-Gg: AZFdTZfAjeEFh6tYnxjSUjlpg0SzOnqO/Z/JNCq6dWvus5ayzesB9fVCcwMwWXXxONn
	vb75UmQ9t7cNEX0PC5LkpFWyVRkMRFt37F52sNZR/tu808LNJof/eEtZGnnFhVOSv5pWN53aLp5
	d/eeSuxtUeb5s5Tqr/bP3N5mxktEnd3ZkxzVdLCTNWJjpVxOIE1AloilIQDUN8MBhwL3tT/Bt03
	pya21abT0HS6kLCFC9zJnDvBW4r4hHngPXRXjZGSnlboqgEUPyOt5/Fyd2wd8118VMbKAdikotq
	ucqZjt++c8eS007231JHPV7Q4fJ1SlNB2QxsuR00hnsrTGF66CGNSED1oNCfwGlev6cC0AhL7/7
	vIUHAownYulasvCRbA2ep7U3uQmE90SDa/7SxuNDVq4W2KBzQllF32cTx2pRsyG4DtDx7p1L4Sl
	hp5R9I3Nox4vHlIG/iDjyxjZYB1gMKn1lOhc0V2fE+z6Jrys21Jg4EIjc+WLShcz9//LcvmwsV6
	xVrETEwCFtvZH+UYxlXNz7QYKe6/HB0KCnKexIETEKOqAatrA3g2Shq2Nuc3DRMH230uplR6g27
	sQplIprraJP+B1Qo5RlGPWNbF6NQuXauJdHeCQ0pyK+k1YDzuFxyeypYFiK3zCkBE1qjwOKGrE2
	Tv5A53KHBA1d/jXQsUll4OiouLcJeyDking==
X-Received: by 2002:a05:620a:25c6:b0:949:bba7:5708 with SMTP id af79cd13be357-94ae6deed4fmr142698085a.56.1796954124070;
        Thu, 10 Dec 2026 17:55:24 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:23 -0800 (PST)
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
Subject: [PATCH v3 2/2] rethook: link the node before replacing the return address
Date: Thu, 10 Dec 2026 17:55:02 -0800
Message-Id: <20261211015502.55084-3-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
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
arch_rethook_trampoline, and only then adds the node to
current->rethooks.

A stack unwinder that runs in between, from an interrupt or an NMI,
finds the trampoline address on the stack but no node for it.
rethook_find_ret_addr() returns 0 and the stack trace ends at the
probed function.

arch_rethook_prepare() does two things: it saves the return address and
the frame of the probed function in the node, and it replaces the
return address.  Move the second step into a new function,
arch_rethook_set_return(), on the five architectures that have rethook,
and let it store the trampoline address with WRITE_ONCE().

rethook_hook() now fills the node in, adds it to the list with
__llist_add_local(), and only then replaces the return address.  An
unwinder asks for the node only when it finds the trampoline address,
and by then the node is on the list.

__rethook_find_ret_addr() walks the list for the unwinders.  Let it
read the list pointers with READ_ONCE(), which __llist_add_local()
requires from a reader that interrupts the writer.

Fixes: 54ecbe6f1ed5 ("rethook: Add a generic return hook")
Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  9 +++++----
 7 files changed, 39 insertions(+), 14 deletions(-)

diff --git a/arch/loongarch/kernel/rethook.c b/arch/loongarch/kernel/rethook.c
index db1c5f5024fd..0ae0714d2f46 100644
--- a/arch/loongarch/kernel/rethook.c
+++ b/arch/loongarch/kernel/rethook.c
@@ -18,11 +18,15 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
 {
 	rhn->frame = 0;
 	rhn->ret_addr = regs->regs[1];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* replace return addr with trampoline */
-	regs->regs[1] = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->regs[1], (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 /* ASM function that handles the rethook must not be probed itself */
 NOKPROBE_SYMBOL(arch_rethook_trampoline);
diff --git a/arch/powerpc/kernel/rethook.c b/arch/powerpc/kernel/rethook.c
index 5f5f47ae82cf..70bbdf055549 100644
--- a/arch/powerpc/kernel/rethook.c
+++ b/arch/powerpc/kernel/rethook.c
@@ -32,11 +32,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 {
 	rh->ret_addr = regs->link;
 	rh->frame = regs->gpr[1];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* Replace the return addr with trampoline addr */
-	regs->link = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->link, (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 /* This is called from rethook_trampoline_handler(). */
 void arch_rethook_fixup_return(struct pt_regs *regs, unsigned long orig_ret_address)
diff --git a/arch/riscv/kernel/probes/rethook.c b/arch/riscv/kernel/probes/rethook.c
index 5c27c1f50989..b69c0dbf4242 100644
--- a/arch/riscv/kernel/probes/rethook.c
+++ b/arch/riscv/kernel/probes/rethook.c
@@ -19,9 +19,14 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
 {
 	rhn->ret_addr = regs->ra;
 	rhn->frame = regs->s0;
+}
+
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* replace return addr with trampoline */
-	regs->ra = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->ra, (unsigned long)arch_rethook_trampoline);
 }
 
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
diff --git a/arch/s390/kernel/rethook.c b/arch/s390/kernel/rethook.c
index af10e6bdd34e..ce651b66eb4a 100644
--- a/arch/s390/kernel/rethook.c
+++ b/arch/s390/kernel/rethook.c
@@ -7,11 +7,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 {
 	rh->ret_addr = regs->gprs[14];
 	rh->frame = regs->gprs[15];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* Replace the return addr with trampoline addr */
-	regs->gprs[14] = (unsigned long)&arch_rethook_trampoline;
+	WRITE_ONCE(regs->gprs[14], (unsigned long)&arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 void arch_rethook_fixup_return(struct pt_regs *regs,
 			       unsigned long correct_ret_addr)
diff --git a/arch/x86/kernel/rethook.c b/arch/x86/kernel/rethook.c
index 85e2f2d16a90..15ec718d4bea 100644
--- a/arch/x86/kernel/rethook.c
+++ b/arch/x86/kernel/rethook.c
@@ -120,8 +120,14 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 
 	rh->ret_addr = stack[0];
 	rh->frame = regs->sp;
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
+
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
+	unsigned long *stack = (unsigned long *)regs->sp;
 
 	/* Replace the return addr with trampoline addr */
-	stack[0] = (unsigned long) arch_rethook_trampoline;
+	WRITE_ONCE(stack[0], (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
diff --git a/include/linux/rethook.h b/include/linux/rethook.h
index ba60962805f6..bf2f8e38c4ae 100644
--- a/include/linux/rethook.h
+++ b/include/linux/rethook.h
@@ -68,6 +68,7 @@ unsigned long rethook_find_ret_addr(struct task_struct *tsk, unsigned long frame
 
 /* Arch dependent code must implement arch_* and trampoline code */
 void arch_rethook_prepare(struct rethook_node *node, struct pt_regs *regs, bool mcount);
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount);
 void arch_rethook_trampoline(void);
 
 /**
diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
index 87a27f3aa4a6..b1cba17c2b40 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,7 +197,8 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
-	__llist_add(&node->llist, &current->rethooks);
+	__llist_add_local(&node->llist, &current->rethooks);
+	arch_rethook_set_return(regs, mcount);
 }
 NOKPROBE_SYMBOL(rethook_hook);
 
@@ -209,9 +210,9 @@ static unsigned long __rethook_find_ret_addr(struct task_struct *tsk,
 	struct llist_node *node = *cur;
 
 	if (!node)
-		node = tsk->rethooks.first;
+		node = READ_ONCE(tsk->rethooks.first);
 	else
-		node = node->next;
+		node = READ_ONCE(node->next);
 
 	while (node) {
 		rh = container_of(node, struct rethook_node, llist);
@@ -219,7 +220,7 @@ static unsigned long __rethook_find_ret_addr(struct task_struct *tsk,
 			*cur = node;
 			return rh->ret_addr;
 		}
-		node = node->next;
+		node = READ_ONCE(node->next);
 	}
 	return 0;
 }
-- 
2.39.3 (Apple Git-146)

