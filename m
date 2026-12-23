Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004867;
	b=Mds8kNk1xWSNMCZxp8G3v7ksA1j5nisAalN0cTOfcasYDL0POp+DCKxo4SoQTYNkTOeI
	 YW7sDeJGVMmygNFGTVwud2mTrOPz53mY/PChkJr+Yo8cF5mM8d6Ui+AN0NVgyzdrqKfWV
	 5jM/ntuCOpQ0GSQDEtkPFL7gML4YcgDUqNyBTCUu3brg9+T3RSFxN17SIfjTkj3BYFJBZ
	 Spf2jiZPH7oQtGmzXcdnIAGUYes11MQBEeBYAaE9K0NocnxxqDL/dwSlUfLp86ka5/Y61
	 CywSrtWrCizDvjvaUISoFpJsEoFbJEMYPBxpRbbi64NbiC7dLtU6e50GwCu85t6W5UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3Pxcw/krvukS53g8Zs5GFKfmyrvuUWE2K39wUIl5JLo=;
	b=4HFRGD5ntBHTXdr9wZsbD8N6VD6UuMdpL4/dIclw7j62LzroP3Nl6w0SF5PLwWbbBeDo
	 VISASXwbT89DXB+1xrOssXrzG5eNEuC/v0GYrJrdw5M5DptU2GjZjZBPz8AfUasaVhNzK
	 j1yB3WgMtgUdx7/xRJOfTcRG3Bari2SnaU6ubCnRzUuFjioIvOgi3HID0RpPo4SN6koyU
	 xdQCLlXwG2Twn8ddnvl0YiPBoJ8t9u90Q8dqN+SJiZyN0aVcdTPiFiQ3+7Ekn8MDX8VLg
	 IF5lSOAk4B8zr+QYTXhsHj0ybrh9zoxOvgIyHvV7IVioYzsNDmYWge1G6drb+bQmmDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L35oXGEk;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA82606A333
	for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 05:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA82606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L35oXGEk
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1b56ef9fef7so74106c88.0
        for <loongarch@lists.linux.dev>; Tue, 22 Dec 2026 21:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004866; x=1798609666; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3Pxcw/krvukS53g8Zs5GFKfmyrvuUWE2K39wUIl5JLo=;
        b=L35oXGEkowNb1LDcOCdC6oHMnpUvqUXAv+W7fDicssk3C+eXYYk2Mvf54moDGgieKW
         pknuWQ5RRDHuFpd798uPEX15XRDStsCI3sK2R9KagGI7ZGioIK0tvOuXXvWbZEMVfNUY
         ZkhaITj1w9EBkq78M802o8zQcS/QwDPF4pUGUmdY31hXzug1xzsdGdeP9P9q8qgkd/Gs
         aUIU4lrm75pXgGD74RAji1YBJDirA1H8tJ1zdWb5nwaYKVDd3d4DdTw9pq2JoLh1wYSP
         m9BiOhvBSoLwgSFHMfT5K9tkfcRi+NUQL/kUl9EFqbcwCN6fCl4bYZnaS2LDAXyOtPaN
         HoYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004866; x=1798609666;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Pxcw/krvukS53g8Zs5GFKfmyrvuUWE2K39wUIl5JLo=;
        b=GOIVeafbZbreYlNbz22GpbGZz6Uy2dQH5m+Sd1bKYXenTXrAio8TXlr9iVVkFMZWBV
         /HsN8PqZ7zwqZJALhW1cy9fATgZQwHRlcCcrM/SrMHaM1F3k3X9hDK3eeDctJvpRFySO
         OcDeae0qkU35NgCrLovAlSA8DSuhBQZ6LDxWV536fTCOq8uLtkRpuIA+RQf/PmdQz1am
         r2K/e+XyXN8jR5kyq0tSVXx0N8k76VvDbgvd9PFJ3GQQ/zezcyp/nztnRHm53Von03FF
         g3pWvjNpVolcgNh/58a119Y6IXO8f8jBvpCHg1FOn+MLQuEdOAP8nTe1XKQ5YfJISH0G
         10Ag==
X-Forwarded-Encrypted: i=1; AL+hErFPb4fvjRwWPmJNyzYoyqsrpqY1w9Zdjuupn/zPD1a0y51WWED8Yu9Q66+weqUHEG8nuL9LxVLyDx0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHY2EIgQ40sJKE3ksY9cO2RzeB9570v1+SAlbXK9QQodEjOhqCQ
	bQd7pbDK4i4gwlksAZvmg8FciEBzMX855h/SfszM2U4nY4FISNl1UOt4
X-Gm-Gg: AZFdTZdyqtNMQ7v2aB/brkVio327sAFycJVYyt41Q75wViVIkUfEdyioQszxHgNMP/m
	sgWZg95YJQ2ubb3id9ufx7gvpPgyWZXjLWl+fVc5CgmPX9dHy19IuEiZg7NvvYdvlyuPziSqYZ7
	yockGv6lmeakezQKC7tI9dPC/g54kzqQrwCEcyhWkd72OH3s5cLPFnZiqbqhqCRwV2iNZYC1N3X
	LGx8DQgJ7R4ZtkuB29AZgoXf155zLqYuHm98+NOgio2oErr2or89xGPKCIuqiVGhw5hdB+cDggp
	56h09yrxW5bhjChqa6NirR7Q4HpJ/lQ39RTuqu6fWfyz/L7a5hvQL0cCtr+q5AgLieME50u/N0T
	kz3WZYdEW+qUrVduZ9cReoG9RYRlEj/dC7hTBmY25PFgZHzNEbKAs4tYB7RLNdnHmzUkVc7S3Sb
	znLrYh0+x79C0oANCIY2EtgFVcuMCtDAb0RbAJgGTNQAyrnoWi6bNVFMwvw/KB6IlYDbAbwa3Xc
	8HAMdgitum8nwiNNY1WmQhX/e9Lhhz0MHm/3B0NSbeQ/62SN361Y9yrWB5MXiNCKa0lxN0oO6/R
	5AQ5aefb3mVr9f1I8vHo4up+GoJc07AHyKwljfFToJNC/9NXEKw=
X-Received: by 2002:a05:7023:e4b:10b0:1c5:8625:9f81 with SMTP id a92af1059eb24-1c9b590a470mr4190087c88.1.1798004866260;
        Tue, 22 Dec 2026 21:47:46 -0800 (PST)
Received: from [127.0.1.1] ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm38065383c88.14.2026.12.22.21.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:47:45 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hengqi Chen <hengqi.chen@gmail.com>,
	WANG Xuerui <kernel@xen0n.name>,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev
Subject: [PATCH bpf v2 2/3] LoongArch: BPF: Zero-extend narrow unsigned kfunc arguments
Date: Wed, 23 Dec 2026 13:47:14 +0800
Message-ID: <20261223054712.3047320-3-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223054712.3047320-1-li.richking@gmail.com>
References: <20261223054712.3047320-1-li.richking@gmail.com>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LoongArch LP64D ABI requires callers to zero-extend unsigned
8-bit and 16-bit arguments to 64 bits. emit_abi_ext() assumes the
upper bits are already clear, but a BPF register can contain a wider
value when a program calls a kfunc.

For example, bpf_strchr() takes a char, unsigned in the kernel. Given
the bytes 61 62 e9 63 64 e9 00 (hex) and -23 in R2, the callee compares
each byte with 0xffffffffffffffe9. It returns -ENOENT instead of finding
0xe9 at index 2.

Emit andi with a mask of 0xff for unsigned bytes and bstrpick.d with
bits 15 through 0 for unsigned halfwords. Leave the existing extension
of signed arguments and 32-bit values unchanged.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-281059@kernel.org
Fixes: 3f5a238f24d7 ("LoongArch: BPF: Sign extend kfunc call arguments")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- New patch in the series to fix narrow unsigned kfunc argument
  zero-extension in the LoongArch64 BPF JIT before enabling the
  high-bit bpf_strrchr() selftest, as reported by Sashiko on v1.
- Link to v1: https://lore.kernel.org/r/20261221065554.10647-1-li.richking@gmail.com

Tested on LoongArch64 QEMU (CPU max) with CONFIG_BPF_JIT_ALWAYS_ON=y.

  Tests passing                                 Before    After
  bpf_strchr(), bpf_strchrnul(), bpf_strnchr()    6/18     18/18
  Temporary kfunc module                         3/8       8/8

Two stack argument tests were skipped on both kernels (-ENOTSUPP).
An additional register test with 3-byte and 5-byte structs passed
on both kernels with the same pre-existing invalid size messages.
The corresponding stack test was also unsupported.

OpenAI Codex assisted with the analysis, patch and test harness.

 arch/loongarch/net/bpf_jit.h | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/arch/loongarch/net/bpf_jit.h b/arch/loongarch/net/bpf_jit.h
index d835e256310a..5a329eaa48b3 100644
--- a/arch/loongarch/net/bpf_jit.h
+++ b/arch/loongarch/net/bpf_jit.h
@@ -82,16 +82,18 @@ static inline int epilogue_offset(const struct jit_ctx *ctx)
  */
 static inline void emit_abi_ext(struct jit_ctx *ctx, int reg, u8 size, bool sign)
 {
-	/* ABI requires unsigned char/short to be zero-extended */
-	if (!sign && (size == 1 || size == 2))
-		return;
-
 	switch (size) {
 	case 1:
-		emit_insn(ctx, extwb, reg, reg);
+		if (sign)
+			emit_insn(ctx, extwb, reg, reg);
+		else
+			emit_insn(ctx, andi, reg, reg, 0xff);
 		break;
 	case 2:
-		emit_insn(ctx, extwh, reg, reg);
+		if (sign)
+			emit_insn(ctx, extwh, reg, reg);
+		else
+			emit_insn(ctx, bstrpickd, reg, reg, 15, 0);
 		break;
 	case 4:
 		emit_insn(ctx, addiw, reg, reg, 0);

-- 
2.43.0
