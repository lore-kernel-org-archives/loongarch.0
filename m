Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318387;
	b=Xm+Henv2vwxN3Z0aLdAZ4XvVEvBnoxEUZOX4TLaJOAJyeNLbTRRPvJcUn4MKhqPmnuP7
	 yFt06bXymatNuPOMJGcePXmNLq5OcGSuTouLftscvsMA7iTGRuqHn53ZQn9I8y9TrkmJn
	 GFfVAJjQvHZ9srwhrRHj65cH7bq1gbcsLZhGy1bwdySRhs0hAzxjmvPoZnkm1+miW8Ja/
	 8Pt5I9/a8CDOpD7/2m4azg+MMp7e0hoo4pD1zA8gsFSp0DDnhKhV9PyM2xsPhaYfYQ4FJ
	 Wi+RdLGnpfavBPWVrYgFGne9P5YvQKD3LBUqWNe3uz8HqMVmJBF3OkhsE29FfCVn5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318387;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=gVNbjzgfDMwjqULavpvoCSzXUgz90BuEfIfAr/5i1G0=;
	b=iC8kmNMFGvqRpLeoxHtn2mL/knfoWC1IU3NhpntkQ1lQYFMztJkU+eRtgBbztrEItxw2
	 5zAeGmzwLUn8SQIYAonnxbJvzVC00AJ596xTcdSWkYqrCrsfAVknCZEPi0A+5lsVYoHey
	 Z/WocWqvLTe3ZR1pRYVjcZuegM2xXYrCYEiLRkCubUe1eD0iwhhlp1AKYNBNNFZI57qnj
	 duW0cWd28Sr+QI6r8TIYTiD7cfFIdt1sCZrYhVRI57EOdEuim1yo7EtsrjKqi7Z+oCTFd
	 1HQ8yKGGFMXGeYiLXUHa91gqV1MZqKFwtT1hDNEp/oeDgwTzoaTHUqsPkArglpzhx0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4BCA606A338
	for <loongarch@lists.linux.dev>; Tue, 15 Dec 2026 07:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BCA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxTNLo5iBr46QoAA--.6052S3;
	Tue, 15 Dec 2026 15:06:16 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxg8zg5iBr0yA9AA--.26215S3;
	Tue, 15 Dec 2026 15:06:11 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: George Guo <guodongtai@kylinos.cn>,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] LoongArch: ptrace: Fix breakpoint slot reusing between step and hbp
Date: Tue, 15 Dec 2026 15:06:06 +0800
Message-ID: <20261215070607.28522-2-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261215070607.28522-1-yangtiezhu@loongson.cn>
References: <20261215070607.28522-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxg8zg5iBr0yA9AA--.26215S3
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7ury7Aw45Ar4xXr15ury7twc_yoW8tF48pr
	W2kw1DKr4kJr4xKanxZa1UAa47A392grW3GanIy3yFk390qFn5uFy7G3s0qF4fG34kWa4I
	9rn5Z3yYvFyUXagCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8wNVDUUUUU==

On LoongArch, ptrace single-step and user hardware breakpoint slot 0
share the same perf_event slot (thread->hbp_break[0]).

If a debugger single-steps first, set_single_step() creates the event
with ptrace_triggered() as its overflow handler and sets the address
mask to TASK_SIZE - 1.

When the debugger subsequently sets a hardware breakpoint in slot 0
via PTRACE_SETREGSET (NT_LOONGARCH_HW_BREAK), the existing event is
reused without updating overflow_handler to ptrace_hbptriggered() or
resetting the mask. As a result, hitting the breakpoint later will
not deliver SIGTRAP with TRAP_HWBKPT, and the address match range is
broken. Reset overflow_handler to ptrace_hbptriggered() and clear the
address mask to 0 when reusing the slot for a hardware breakpoint.

When switching back from a hardware breakpoint to single-step, only
restore overflow_handler to ptrace_triggered() in set_single_step()
(the address mask is already set to TASK_SIZE - 1 after calling
modify_user_hw_breakpoint()).

Cc: stable@vger.kernel.org
Fixes: 424421a7f34c ("LoongArch: ptrace: Add hardware single step support")
Suggested-by: George Guo <guodongtai@kylinos.cn>
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/kernel/ptrace.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/loongarch/kernel/ptrace.c b/arch/loongarch/kernel/ptrace.c
index be38430f7e28..4970fa04395e 100644
--- a/arch/loongarch/kernel/ptrace.c
+++ b/arch/loongarch/kernel/ptrace.c
@@ -533,8 +533,14 @@ static struct perf_event *ptrace_hbp_get_initialised_bp(unsigned int note_type,
 {
 	struct perf_event *bp = ptrace_hbp_get_event(note_type, tsk, idx);
 
-	if (!bp)
+	if (!bp) {
 		bp = ptrace_hbp_create(note_type, tsk, idx);
+	} else {
+		if (!IS_ERR(bp) && bp->overflow_handler != ptrace_hbptriggered) {
+			bp->overflow_handler = ptrace_hbptriggered;
+			counter_arch_bp(bp)->mask = 0;
+		}
+	}
 
 	return bp;
 }
@@ -1061,6 +1067,7 @@ static int set_single_step(struct task_struct *tsk, unsigned long addr)
 	} else {
 		int err;
 
+		bp->overflow_handler = ptrace_triggered;
 		attr = bp->attr;
 		attr.bp_addr = addr;
 
-- 
2.42.0

