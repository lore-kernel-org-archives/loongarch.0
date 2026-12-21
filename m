Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856705;
	b=W1Vb4rzWapj+sb9AhmkYHn8Qeu/EnfCfx19Onrc1xedNaYICzfG/J+aSk7sQ7WakNSYT
	 cpCyQq2anhPntASYqKKcIRvx3oQxFr3Q+DkwNheAldfabc8idXF4E8R+D5LyKQrgDbFgq
	 teaz0RRkaFys5G5sFu2MXhoQtG4pr5haG3rfk8SQlcpuY2NyFvQDCeaxMeIoOuJ5yVK74
	 gx5DABb0hbareAb+6v9ZVedbJwxcIv4nVWJxlbEOPbm2+0SQHXhEOjSdKnMkmVhQhEnj3
	 hJ5BCcns3Hmrom1eubIW1F2jXojUg50yBE8t8UK+Pfu4sYBwHPJsVU0sE9yd/yw1/yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856705;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=qT/laVnKfczj5HviU08u9MGAN2wC5EHp3Nd0EOO5rCE=;
	b=4d/gP4tdHF2ppD/HXipI6zZEuqE6sD1/LFNSTdOeF4TuUIcfHxLACftCov/hSc6KtLYu
	 QpfTZE6Yy70257ZQ/UkxnuiED6jN4vuf2648yYy8lPt9Fj5a2RAVq29K34jM2RaE/vIEk
	 WHCJjubLlWe8fY6/E0WR7mBF4ohFEUPihIUIiskaevlyca4EG2nUKsGwf1KGqPXMu5+bb
	 dYBPseYjKW1zFdY+MhtBUGv5Nhv3a6AGo8HKqvH8DZ84UB8R+rTHPYDKC2ZfbXe+Z/taR
	 tWodH4UsnZoWyc2fI04gUQzxliyBcXzOQNxPkO/Q01fM/y1wq76DwzRWjFvF2wccg4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48020606A332
	for <loongarch@lists.linux.dev>; Mon, 21 Dec 2026 12:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48020606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowABXukO8HSlrch6HAA--.6070S2;
	Mon, 21 Dec 2026 20:38:20 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH] LoongArch: add "memory" clobber to local_flush_icache_{all,range}()
Date: Mon, 21 Dec 2026 12:37:33 +0000
Message-ID: <179785665394.729657.6241991645911330128@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowABXukO8HSlrch6HAA--.6070S2
X-Coremail-Antispam: 1UD129KBjvJXoWrKrW7Kw18tr43KFy3ZryftFb_yoW8JF13pF
	Zrur4DtF4xWry3Cryxt3ZxWr4rX3s3Ga45ta1ayr9xZF1DXF1Uur9agF97uF1UA3s5AFW0
	9ry5Gw1rXa17ZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWxJVW8Jr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkIecxEwVAFwVW5JwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s
	026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_
	JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20x
	vEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE
	14v26r4UJVWxJr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07bOR6cUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

local_flush_icache_all() and local_flush_icache_range() in
arch/loongarch/include/asm/cacheflush.h:40-48 emit
`asm volatile ("ibar\t0\n"::);` without a "memory" clobber.

Because these are static inline helpers called directly after code
stores (e.g. memcpy() in arch/loongarch/kernel/traps.c:1189-1190),
omitting "memory" allows the compiler to reorder preceding stores
past the instruction barrier.

Add "memory" to the clobber list of both inline helpers.

Not build- or runtime-tested on LoongArch hardware (patch context
verified against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/loongarch/include/asm/cacheflush.h b/arch/loongarch/include/asm/cacheflush.h
--- a/arch/loongarch/include/asm/cacheflush.h
+++ b/arch/loongarch/include/asm/cacheflush.h
@@ -39,12 +39,12 @@
  */
 static inline void local_flush_icache_all(void)
 {
-	asm volatile ("ibar\t0\n"::);
+	asm volatile ("ibar\t0\n" : : : "memory");
 }
 
 static inline void local_flush_icache_range(unsigned long start, unsigned long end)
 {
-	asm volatile ("ibar\t0\n"::);
+	asm volatile ("ibar\t0\n" : : : "memory");
 }
 
 #define flush_icache_all	local_flush_icache_all

