Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638898;
	b=d5yb1r9ALdq1/ZMBX3NCAT/46S8YOOqyPDo1/lwO4wz8Ye9bB0XCQkKvx3eXxCHyFcRb
	 4djuuWBAbhuw4y6DFKamO97TZuuuX+Tu4I5QfIzvT6B0h6mGUEifYxNq+M6MMciiDKQSj
	 1bH25IjEtQEDW+q1SDBMMHMcz65EfLbvIKYXMDb0X62lTu8z2pCWP7DKWM2Ggmt+1LlmQ
	 VYOHfBeQDkzUpIdQXooM94IRbG5F2pMRk6LcFFqj3kV5nr4Wn6KrrMFDdahytXLxD9BMC
	 uMvJUQN7gS+VO0jD/Mr7nVXLLke+DYcD3DfETAtve6w4L5j2UR9LLU9uM4SmhQglNSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638898;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=vz3ki7YrVvHW6al0Vwn0xxXsEB3lJyJa8KnwRMBMjxw=;
	b=xy2gTHwsfQMBGWvDwZWQhAxbaIoAy9wR+fwJp1rjB6TcF+Hz4eHIm7tQhd/6wgCp4dtp
	 XFT87xa7BETvU3O2jyscwiEYptNRLe8VORfWfHWvqsJuBb+RjvIFyqRT5V5vC6yrLd4Ud
	 EjehKWFItGMpaaSHo8QvrDgAb35g3vJO+UVmBs8hViaq2WAfhjOw5k8RNRjR4lyWDnV1w
	 RoeMKxZ3mLkr8+d2TTYL2LsVxIH+LYraT2T736NlWTDILLnxApBNaaenbiyaNjHhK/kJX
	 4WvJzCt7pqXlWNnhU++T/K8uNIA84zBswTF0sHR8RV9u/+A+RTKH4hYnjEFhR1lBuXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE186606A32F
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 10:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE186606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxNrWtiBZrRGImAA--.13490S3;
	Mon, 07 Dec 2026 18:21:34 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCxPs+piBZrrjQ6AA--.47941S2;
	Mon, 07 Dec 2026 18:21:30 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: Xi Ruoyao <xry111@xry111.site>,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1] LoongArch: Make ARCH_STRICT_ALIGN configurable without EXPERT
Date: Mon,  7 Dec 2026 18:21:28 +0800
Message-ID: <20261207102129.29681-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJCxPs+piBZrrjQ6AA--.47941S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7ZFyftrWUAF4fKFy7Zr4kXwc_yoW8Cr4kpr
	4fCrWqkrWYgr1rGayDu3s3WFWavrn3GrWxuFWjy34UurZ8Z347ZrsrWr9rWFZrWw4kJFy0
	qr93K3Wjv3W8JacCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU9Yb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
	AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
	XVWUAwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7V
	AKI48JMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v2
	6r1Y6r17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17
	CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF
	0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIx
	AIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIev
	Ja73UjIFyTuYvjxU74lkDUUUU

Currently, the prompt of CONFIG_ARCH_STRICT_ALIGN depends on
CONFIG_EXPERT, which implies that ARCH_STRICT_ALIGN is only
for expert users.

However, most modern mainstream Loongson processors natively
support unaligned memory accesses in hardware, making this
strict alignment requirement unnecessary on these platforms.

Removing the CONFIG_EXPERT condition makes ARCH_STRICT_ALIGN
a regular configurable option, which will always be visible
when running "make menuconfig" even if CONFIG_EXPERT is not
set, allowing normal users to disable it for smaller kernel
size and better performance.

For example, disabling CONFIG_ARCH_STRICT_ALIGN with 64-bit
defconfig reduces the vmlinux text size by ~583 KB (-2.35%)
and total size by ~602 KB (-1.17%):

  $ size -G vmlinux.before vmlinux.after
        text       data        bss      total filename
    25396168   25552384    1788916   52737468 vmlinux.before
    24799352   25542121    1779700   52121173 vmlinux.after

Suggested-by: Xi Ruoyao <xry111@xry111.site>
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
Previous RFC discussion:
https://lore.kernel.org/loongarch/20261205100121.3605-1-yangtiezhu@loongson.cn/

 arch/loongarch/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
index b5ed4881d3c0..0ef660594022 100644
--- a/arch/loongarch/Kconfig
+++ b/arch/loongarch/Kconfig
@@ -603,7 +603,7 @@ config ARCH_WRITECOMBINE
 	  You can override this setting via writecombine=on/off boot parameter.
 
 config ARCH_STRICT_ALIGN
-	bool "Enable -mstrict-align to prevent unaligned accesses" if EXPERT
+	bool "Enable -mstrict-align to prevent unaligned accesses"
 	default y
 	help
 	  Not all LoongArch cores support h/w unaligned access, we can use
-- 
2.42.0

