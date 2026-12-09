Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821576;
	b=n3Im67qlWe8tvIy1ymtsLlorh85uEtkaN2HbqzXzOsE+aCYHNq7omtKLsWIcJ507DlnW
	 ratYvF63nZBN97NRdCMKb8u3C5F1riy9Zwy5TIR7xKUU/vPH2+8XQtcJ42dmHW6iuVvBm
	 6aVENHBG/4DllTAeTDP2D7Nb9SDtdxaH3+2Ti2lNJunudKyLhkkdx+ddxSM0a1A7Sn73h
	 ZzANHaM7NQQ1+S2ealh+pcb3Qkavh0uD++RXWdm+9VuZonDAusUTHnBPAB6RiUJG9THPN
	 L1gOrAp5eqjNseT1NSLsEZdXF7iHMgO0Kj4thlgv2lRiO2A1wbod5QTZjW61dckbUVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821576;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=Qt+nQ6N5bw3ZzmtRdQWj2x7m44wl0vLhJz9Nos02Ij8=;
	b=10pITZUkAy6hrXxknj9/x2CrHkmuXxvLG3HCxMZTHOcTR8MGak6hwEvwwcLpyy+YovVy
	 GSLlFyaSpLu9pOxUCelYJGq/PrHGblxo3cD74A0gjkJLR5ARcQCIQ6K7Bg1AJYn/ivslY
	 aMVYjYJX5TcIh9vc6EO66yuMLVQq1PSqJgltWIpUdBxRnkkjlKrkOC+RGsuMgGEg3/20X
	 gNx7MZEIoz92/n4KmKbEodPzExiyUggFtwKjSlniQBxIms0FG4mtjqWYV5JfT+sGaDvUY
	 ZkksZ6tBQTm/agEVXWNxWsn9RrpicG6kMgVceI6czdAGR2AijQn7X8gGPL1jlQl3ZUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B27C1606A335
	for <loongarch@lists.linux.dev>; Wed,  9 Dec 2026 13:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27C1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxuLVAUhlrvxMnAA--.15164S3;
	Wed, 09 Dec 2026 21:06:08 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxBc09UhlrhjU7AA--.21947S5;
	Wed, 09 Dec 2026 21:06:07 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 3/7] objtool/LoongArch: Fix build error under CONFIG_CFI
Date: Wed,  9 Dec 2026 21:06:01 +0800
Message-ID: <20261209130605.22237-4-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxBc09UhlrhjU7AA--.21947S5
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7urW7tr1xAw4UZw1kCFyUJwc_yoW8XFy7pF
	1DC34kWr4UWrnrGw1kA3yrW34fJFZ7Wr40gFy8X3s2yrZ0qrn5tFsayFnIkFyDZw4Yk34I
	qFsYqay7ur1jywcCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
	kF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jOdb8UUUUU=

When CONFIG_CFI is enabled, Clang emits a 4-byte 32-bit type hash
immediately before each function entry point. Currently, objtool
attempts to decode these 4-byte preambles as instructions, which
can accidentally match branch opcodes and trigger errors such as:

  init/main.o: error: objtool: .text+0x0: can't find jump dest instruction at .text+0xffffffffffffe2c8

In arch_decode_instruction(), first check if the current offset
is outside any function symbol while the next instruction offset
is the start of a function. If so, treat the 4-byte kCFI type
preamble as a NOP so it is skipped during instruction decoding.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 tools/objtool/arch/loongarch/decode.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/objtool/arch/loongarch/decode.c b/tools/objtool/arch/loongarch/decode.c
index 6cd288150f49..dc65c23bdb54 100644
--- a/tools/objtool/arch/loongarch/decode.c
+++ b/tools/objtool/arch/loongarch/decode.c
@@ -328,6 +328,12 @@ int arch_decode_instruction(struct objtool_file *file, const struct section *sec
 	insn->type = INSN_OTHER;
 	insn->immediate = 0;
 
+	if (!find_func_containing((struct section *)sec, offset) &&
+	    find_func_by_offset((struct section *)sec, offset + LOONGARCH_INSN_SIZE)) {
+		insn->type = INSN_NOP;
+		return 0;
+	}
+
 	inst = *(union loongarch_instruction *)(sec->data->d_buf + offset);
 
 	if (decode_insn_reg0i26_fomat(inst, insn))
-- 
2.42.0

