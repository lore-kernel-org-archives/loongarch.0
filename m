Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677570;
	b=zKypNiMxkTyTu7Ne5pyQnf+VCfjZ+tEnJNADOSgHI/r6uyJdUKu1+whLBHz4NCUX3VAr
	 aKeI7slOaQYk6su1UKQUHpZB9svLGUJRk5qrqet17Hn9VIWEzpCVAysc+oTdpPn9NaEPy
	 Tr4IYNiOzeGevAAqBY8ZLDFRJ8ff1qWkn1HHeWdxJIrSadejiOB36IVC6KJnG+jGbrsPa
	 WHPI6Hw4sqpp7vZ846Vqy/B4oONMsBppziiVkL7wWZhphxQ+X2JGbT5Zy9OQn+m2PJU3c
	 2+1jwCCNVBIvTbF8vTpTnZzm7HkwyJN8wwCWoIsfIjA6T6ERz+d/JjXfhoAMV6AXLXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xwm695OCZ/qkOBgX0t+M3NsLBLh2uN2YNNC7T4YsU+s=;
	b=gPO3mu1ZanemBZzGvs0QsAi5uqkYsWbw14zckHalbGLeJxHANu7Ll8DAFkqMeEjqjVrt
	 /P3W5O9Vr2vLwYXG6IPQsCxMEXQsOq3g1xWpF1JSQPRtupOlppwFKxSU4hbZZdXYQjTcX
	 vJHhV/twR897wcS9uMeeVyCSb1/f64m9gwCtkG9AblYfTTNQcVPBt0quLocpRAGYXcQZ6
	 FdBS0WfLdRJrSrNXkVjpHeMI5lD/6woIK2piGWK6bIW1oIOl8c0cFw92+mbVHDFhiBgz/
	 C/yh0wRkx0LqVbis2LV8M810AerMGhv/HZtgwvqAIMjiaZ86sGHhajgkPBxH0eqcLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5tpFWwy;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B005A606A31C
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 21:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B005A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5tpFWwy
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9217fbf97fbso41805406d6.2
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 13:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677569; x=1797282369; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xwm695OCZ/qkOBgX0t+M3NsLBLh2uN2YNNC7T4YsU+s=;
        b=w5tpFWwyzZExnmhvrkPQT7D/sIrxMT30ibwY6P+LDZnk5t/yPVbSYC6UMkL4kaFTDY
         P0K517oYh4Abj3Vz2On0wNxfR0d8MibrefzarsXCoQ6MJVLWvq9EUvvp7XgAwvzgcfi8
         VJUnXqG+jK4ynqRkaplkkTZdOTnfH49EQg9ViWcHpb/xd9wEhthNHQdKdQk+V/qH6VYu
         /3P1h2Y1KBz43ddkvcTL0ifrchV7xgEwl5tbszpHY67eNkevUna08cKSP+fHvagoYKke
         FwF0G86efnNASq0MJ+8Bv91XlpIrcsjc0XFA4XDYv9tkYdAf8kE2SFOX/mbiCNSPKzRS
         k+bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677569; x=1797282369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xwm695OCZ/qkOBgX0t+M3NsLBLh2uN2YNNC7T4YsU+s=;
        b=TBDeaUTRUHBLjvBAeMPd2YIaq+xqImoCezEuz0AM7ETpmTv5R0W95kNU/0VUlsqdpg
         YxvknFPY7KvaCcGzU8RcEbioIkxa8ghyVa6r6IW66ybicoVNcwEnLCEATFjSTK3wyGcI
         s2Hcq+yUXnjdzCXkUMDfmTXMIE+Z1jGhoNuaz9x7rs45Lvky8UvGUv5tSz1SDBGU1787
         Ck982a35EhTMSYPbJHwyvHw37/9w1U3g4qX01dqXUKzD+PMk0GFk3Ix18wZHWkcTr2d9
         w0Z4A96PKwIXu0DNuPsqJUb4t58DvgAzCluL526p5HKLH2Dt994x+Ok3QM2rS3Mqu8dZ
         o+qw==
X-Forwarded-Encrypted: i=1; AL+hErH3IUGoAyFvP8k4pdXlvQA0vS26tg1L7ek3gWkwk3j9YrSK7WKpNZQR49xqvadCZR3lYuBH6yl8FPg=@lists.linux.dev
X-Gm-Message-State: AB4q+uENUiQisIujBr17Wbw4qznUwqOOTxLnheu1baVVMkzJE4Pff0Mj
	5JwSGHnK5uC7QNpdwqDKpnHYr+xm25OyUqTlPeIUFNVVOg6ki9SbMXmJ
X-Gm-Gg: AZFdTZdpswi3UYezyNb6awdJN3u6XJRjQ8DPjPbXFa8wwEP0cFMvwfLh70So6fWNspl
	cyxwJbW7roy9lTQOVv1mj4kwId1/21ixkkdN6SCUkGLLF7sBk4M7Jhfkibs+99oC59MqnaNjqwE
	6Jic6hvTWbOCXdtu4miUWsQ6GzuZVX6McMXyDs/hr9UoDAxC3tQRx31kxYf98JLVujkFhNwaCHI
	JiBlmIhXb7RnQmjSAbP4kHrccnpRcfY/jxN74/M5MjB0uwfStbiXji6km4fwT+hD0BMFAlolFwh
	El00RTFVyiDD3SV6owmKe8QrBBtb3MOlof3itUeq1gTYn0Rv1tLiq5aNax6RG/AoXX+unn0OjwT
	z4h89pSzxLQRFlRQCRAFjSMXl0+pFMrkKIfllLVV3S5nQzBL3r91qa1e3FZ4qY1Rj3IIsJ3YBWa
	vxCh2Bz2FLXDJoN3AQ4SBVxezf9cP1okFMeB3hVDn9DF+b1JqvzH/E/cnDMGy9tGOSkMOAQdprF
	gyEhet4MZ4mKtW8Q/IQdP6gQX/hYOmKkDPGecLhkmHuuh90bT0TzzGm4HUJJ7/g2dNbhqZotcrH
	Ifd9/YLWQjiPWBNjq+IgHear5Jxb6l1Dwmg5kll1b/bDFfR6YqW/pq6seXoHlt+bRA4OIAWL1jT
	mzoDfUUbtiEXd356Dms0t4Fnjp8WkfHHhU4hlAg==
X-Received: by 2002:a05:6214:c4c:b0:921:d7e3:afe2 with SMTP id 6a1803df08f44-921e23b0760mr179143376d6.8.1796677568499;
        Mon, 07 Dec 2026 13:06:08 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.06.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:06:08 -0800 (PST)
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
Subject: [PATCH v2 2/3] rethook: split arch_rethook_set_return() out of arch_rethook_prepare()
Date: Mon,  7 Dec 2026 13:05:33 -0800
Message-Id: <20261207210534.47295-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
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

arch_rethook_prepare() does two things: it saves the return address and
the frame of the probed function in the rethook node, and it replaces
the return address with arch_rethook_trampoline.

Move the second step into a new function, arch_rethook_set_return(), on
the five architectures that have rethook, and let it store the
trampoline address with WRITE_ONCE().  rethook_hook() calls the two
functions one after the other, so nothing changes yet.  The next patch
links the node between the two calls.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  1 +
 7 files changed, 35 insertions(+), 10 deletions(-)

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
index 87a27f3aa4a6..0ccb4b7c76d7 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,6 +197,7 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
+	arch_rethook_set_return(regs, mcount);
 	__llist_add(&node->llist, &current->rethooks);
 }
 NOKPROBE_SYMBOL(rethook_hook);
-- 
2.39.3 (Apple Git-146)

