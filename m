Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004856;
	b=DZzoOmIv8lfw0ifZakYjS6t/9zIZLlsWV7VL38EWkrpHa51OxJEPN2/xUDj7nbWZdUdV
	 CZYoevgwyACrTHO3jrw2CLB7r4CMZAhUDsxbhpN2SwexBroYNxUo/Mh2qwEhi5UolWJFb
	 F+OXGqT4v9WTL5bWpPOAyarZMCwn1i6WHWxgHnOQg8VFfYGJQqf+vaA1tgRTJgF9NqZy1
	 qXkclLxeoe28TFmiD2nZcQg6eMTnwV25j9bJh3nLJQ9X5M3OVuuKxs3E0XxRymhIs4c0t
	 bhY7K5os4cwZab9kt/lz8WDv1k453JXRQE1fx/iiOzUjrQjJrnE7vsHvLTYBqocE5Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EjkOVQdAFY4WnVx5x/gcFupr9leBTuQCPmMK3EdVtN8=;
	b=odGfIgGrgTTVikNJgvWdJQlPBZmEo/CvP82dUXnAkjTq9wRwMegi5Mp2R/1MKH1JGSdF
	 C+H7jn4w0jnXCuw29f2Q0lPCO5PwaYUQXwgMAJsUhPyMqcoDUmKIr77005162GgGxuvgj
	 uWDTDCW+HLmppBGrMSJfJ7WLSAU3bAmu+Sht19n/qRAN5kvgNj6mP+/YTmeDmrRMbpS5d
	 sVZP5u8CqsrZTAhElPmG3hfuFFn/6RPLD/YmHVAWlfg5plkgNJSJ3zyEr1a6hnG1eEV1X
	 szmjdDZC5XcDQJp11h3axQEVC5nh0Mbb3jWT5uFyEU0qij1E50XBQyENoqZTTzmStHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awxrqlXq;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80153606A333
	for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 05:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80153606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awxrqlXq
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b26e33645fso48311c88.0
        for <loongarch@lists.linux.dev>; Tue, 22 Dec 2026 21:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004855; x=1798609655; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EjkOVQdAFY4WnVx5x/gcFupr9leBTuQCPmMK3EdVtN8=;
        b=awxrqlXqjAO5OBVsKEkagJj0PRTJAnyv2CFO5QNxtmCC105kCEp7CmGGX0roHZvJyr
         IPAUvXag1ku9p+aG9qZMZUdei9MVeYl9bCa75uBboRDfgfk3nkI3qQTRrCk/3YIUHVzq
         EQg+GiB9c72eJTdRKN1oiYCv6raLupyIw6M9xAYhoaHeo6UMBtSN/HFcZdM3aBjbmrLa
         jyyudF49Hn3ZUGukPlhFEamR7ztHC8NdOt0XZZv3VgTmrwdYFL1ux/wM7G84mvctCdlf
         tSgVFzLQEcMeFCnxdDkC1RaAGPuw5X5P2VPALwEDmTjesvC2yfR57hw6yTdD9PPfAZge
         CYdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004855; x=1798609655;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EjkOVQdAFY4WnVx5x/gcFupr9leBTuQCPmMK3EdVtN8=;
        b=ZOsuYzD3ViCJUsuo76sv+CZNMUL5TdSQy/QKlvSUb8PIEL6V6uLKhC7wWKjwWmfKM2
         ZkNRy7tdy5HQUF+wxGT3NWLLUPnyQKKpWaDvhWxGFv2FtShvToPUK1dLm0caVobccBhb
         sfhh39reTbQMAPwwEWnAfkd56YgsS7m8qCqWlRE4YKIUjFHEOzVkfEc2J+dtmRCCqCki
         QV1CBbendH3hKVNTjKRcXhcPNDhioxzwZ/s+HD08RNc84jnl3ln1oetsU42/nwuIk3mL
         n69nih8ANh++P9Rtk+4M3hZLe3diu8+VDpa4ax+NntTBYARszLF7w9y3SegoeztiGUBl
         FXcA==
X-Forwarded-Encrypted: i=1; AL+hErHvBABdevG4PFDrTfChCoRXLFdSvibg1TIjkDi2vK4jPACvZi7ajXo53MrWOnGiPdQ+qFQ1SfniAE8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEC4qDcpkeTEUKCOyiKSbdr6BX04ztQfrudGCdaLcQMO/oADUgh
	dvlJiGl6E1YDNL/aF3wX9rGbeWaCb599G1M/tbCdy1vCYMTUDdfd183y
X-Gm-Gg: AZFdTZeH6nknGcZpygE1i0MoqnfOnTn43rK/txjrnwqjaBcNi8z67TbqcLWU90FnEFt
	2Sp+t7SpaZHro5TcsR7/h/4qdS7imMgbrb3XXFvVMnrgJeMMwx+V0n5uyZbPMuv0d+cHEhNnHOg
	tBMqcpyAob2PcBbzId96ZH1lNzSTRntK/2YiRz8B/NkYQYNCRKsqA/iYOuNrtZyPqQT08kqoRtw
	dtQ+hkcWqQAS//N4TfXtYCoVzJrPZFNNyE9VCCWB2L0eXIGjO1LpKl/4C4xNNrFlaImsW90ZS1W
	cSRAkUSzKEQ+04gewbY1i4wxR/uont35bqVX001EoDJ3720HvBnJkwSd98T2ERaTShqCn56hklL
	Mwmmuf04wC2iVjut50SfPMANEmzrp/jCIfVqxRIKPfvMCH1rqVkbMntADnyvYOuFu4Z7xvsY9sE
	6YC6rUKWtvBfj7YmIb3JolLr2QrE9oOv/q4GO/ufzYzZm2r5QepsfvCO1hXHdTdSmGyKZVdDe/h
	OrK3G7Y84N64KaY3Dwhm+KrzEdcXEYkPg3xmwbvfoP4OIKx24qiO/1LOZUocMtuki0KiuFceZsd
	OggESXusoPkzAlNU9EnprEFMvFXMd5h59sYB3zCEXN3uoCvM5is=
X-Received: by 2002:a05:701b:4582:20b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1c9bbc5bb1emr4017465c88.13.1798004855407;
        Tue, 22 Dec 2026 21:47:35 -0800 (PST)
Received: from [127.0.1.1] ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm38065383c88.14.2026.12.22.21.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:47:35 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Pu Lehui <pulehui@huawei.com>,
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
	Puranjay Mohan <puranjay@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Hengqi Chen <hengqi.chen@gmail.com>,
	WANG Xuerui <kernel@xen0n.name>,
	Shuah Khan <shuah@kernel.org>,
	bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	loongarch@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v2 0/3] bpf: Fix bpf_strrchr() char handling and RV64/LoongArch64 narrow unsigned kfunc args
Date: Wed, 23 Dec 2026 13:47:12 +0800
Message-ID: <20261223054712.3047320-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

v1 of "bpf: Take a char in bpf_strrchr()" changed bpf_strrchr()'s second
parameter from int to char to match bpf_strchr(), bpf_strnchr() and
bpf_strchrnul(), and added a selftest with a byte >= 0x80 ('\xe9').

As Sashiko pointed out on v1, changing c to char fixes x86_64 and arm64,
but the new high-bit selftest (as well as existing bpf_strchr(),
bpf_strnchr() and bpf_strchrnul() calls with bytes >= 0x80) still fails
on RV64 and LoongArch64:

- The kernel builds with -funsigned-char, so BTF encodes char as an
  unsigned 1-byte scalar (BTF_FMODEL_SIGNED_ARG unset).
- Both the RISC-V LP64 and LoongArch LP64D ABIs require callers to
  zero-extend unsigned 8-bit and 16-bit arguments to 64 bits, so C
  callees compare the register without masking upper bits.
- Both BPF JITs skipped unsigned 1-byte and 2-byte kfunc arguments,
  leaving sign-extended upper bits in the argument register when a BPF
  program passes a signed char >= 0x80.

Fix the RV64 and LoongArch64 BPF JITs first (patches 1 and 2) so narrow
unsigned kfunc arguments are properly zero-extended, then switch
bpf_strrchr() to char and enable the high-bit selftest (patch 3).

Verified under QEMU across x86_64, arm64, riscv64 (both Zbb and non-Zbb)
and loongarch64. AI tooling assisted with the cross-architecture JIT
audit, patch preparation and QEMU test automation.

Changes in v2:
- Prepend patch 1/3 (RV64 BPF JIT narrow unsigned kfunc zero-extension)
  and patch 2/3 (LoongArch64 BPF JIT narrow unsigned kfunc
  zero-extension) as reported by Sashiko on v1.
- Shorten test_strrchr_hi() within 80 columns in patch 3/3.

Link to v1: https://lore.kernel.org/r/20261221065554.10647-1-li.richking@gmail.com

Li Ruijian (3):
  riscv, bpf: Zero-extend narrow unsigned kfunc arguments on RV64
  LoongArch: BPF: Zero-extend narrow unsigned kfunc arguments
  bpf: Take a char in bpf_strrchr()

 arch/loongarch/net/bpf_jit.h                              | 14 +++++---
 arch/riscv/net/bpf_jit_comp64.c                           | 45 ++++++++++++---------
 kernel/bpf/helpers.c                                      |  2 +-
 tools/testing/selftests/bpf/progs/string_kfuncs_success.c |  2 ++
 4 files changed, 38 insertions(+), 25 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0
