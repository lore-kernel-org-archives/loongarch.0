Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895227;
	b=5BpIpPd8owSfvfZAZi07gdx3xU4pdcbLqE34Y1t9btKf9qhgOBkPRM9yCYpGmdCiQYZq
	 SxEwqIzsri3dK0DRNJtOtvQf1PiwihY6vOIh6jDDt/Ew232b9+IScD+e5TpsbrqROaWHz
	 y7w752uEdm2jpuBD65kvpITLhjiEKOXwNVDPGF1NJlhGMrdv+tp3RbcR9R1yfoYFnY0lu
	 ArjM4fmI5cQPeIktuyfEf4jIQF7lew6x+MVehHg32HSAtx0r5uKhCBEr9SjkqvIiV5xD1
	 mP23JHvVNMXAe1ON4yvhiwuJFZc6JjU25W6hDJxy+AIjBAzPHSn7rasO33T1qzvnrRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895227;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5iQWRk1p/nC0/RB7u14gFMw4L0bgxQIh+9s42ihboKI=;
	b=RvRO61M7wCmIHIHkyTB6omXFFvLMpIuUODs9VWPZMwDUgfw8+ui7u40TIgPjS+t4dpDV
	 3DrmIOGLPY5rmwi1xGXzIDgfg5vC/qvCk4DjCRAsl14NjnaiYxYKhbEZnXNADisr/ESf8
	 ogYGSuXjNkCw939fnr3pNjiBodqscn5P/DWWphUI5VQOgq0fwCOp0fzJvEYVBL7mqZc+V
	 AVHpIJtNip0elpqwaRfE1BPYCWOyPFwudXqjR2cs/gc9LH/Ck+4yv/XYboPKujVr9WM0W
	 mIjIMDOd+k3mJaJ1cwtrEPbMKAzwD06GatRb60ZSJrA3H9fFL4POT5cCR+9ifQBKOoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m6vgq86W;
	arc=none smtp.remote-ip=95.215.58.179
Received: from out-179.mta1.migadu.com (out-179.mta1.migadu.com [95.215.58.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C550606A683
	for <loongarch@lists.linux.dev>; Sat,  2 Jan 2027 13:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C550606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m6vgq86W
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=McGNzJbNMqgVOxuhd9jlkAlK9HNVUCjAZxnIPNVsMUQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895224; v=1; x=1799500024;
 b=m6vgq86Wcdl3nDhWwv3Q0aGTHofOl+60JZbVYddJhAyTt7MucXQBRyx6973fT5Kie0XTrC5A
 kJWa+cPkGhMZELIjWkNMPCrqeQDWUhsNk7UrCc9iHAhlSBI/UC6O7phVfU3bIhJwUOg2j2oXJMu
 2JWsQqzNuMmLWp1ULFVDlwsY=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 7d603dcaa0dffdd5;
	Sat, 02 Jan 2027 13:07:04 +0000
X-Mizu-Trace-ID: 7d603dcaa0dffdd5
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	vincent.mc.li@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev
Subject: [RFC PATCH bpf-next 7/7] bpf: Allow CONFIG_BPF_FMODRET_SCAN on LoongArch
Date: Sat,  2 Jan 2027 05:06:00 -0800
Message-ID: <20270102130601.362621-8-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102130601.362621-1-dongtai.guo@linux.dev>
References: <20270102130601.362621-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

Now that resolve_btfids can decode LoongArch64 code, allow the scan on
64-bit LoongArch. The checks for BTF, direct ftrace calls and LLVM on
the build host stay as they are.

The trampoline of LoongArch hands a0 to the caller, which the epilogue
of the program sets to the low 32 bits of BPF R0, sign-extended. So a
program which returns "w0 = -22" for an int function gives -22 to the
caller, as check_fmodret_retval() expects. Add LoongArch to the list in
its comment.

With GCC 15.2 and LLVM 21 on the build host, the scan of a LoongArch
kernel reports:

  FMODRET 9092 of 78423 functions are tagged, 0 of the 39614 which were scanned cannot be decoded

and the modules have 20786 tags. vfs_fallocate() gets
-95,-30,-29,-27,-26,-22,-21,-19,-9,-1 and do_dup2() no tag, as on
x86-64. Of the 55 functions in the table of the fmodret_retval
selftest, the tags of bpf_testmod.ko match for 54.
bpf_testmod_retval_compared() keeps -ENOENT, because GCC compiles
"err == -ENOENT ? 0 : err" in its caller to xor and maskeqz, which are
not a compare to the scan.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 kernel/bpf/Kconfig    | 2 +-
 kernel/bpf/verifier.c | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/Kconfig b/kernel/bpf/Kconfig
index 307aa5a2b293..91f59b26309c 100644
--- a/kernel/bpf/Kconfig
+++ b/kernel/bpf/Kconfig
@@ -115,7 +115,7 @@ source "kernel/bpf/preload/Kconfig"
 config BPF_FMODRET_SCAN
 	bool "Find the functions which fmod_ret programs can attach to"
 	depends on BPF_SYSCALL && DEBUG_INFO_BTF
-	depends on X86_64 || ARM64
+	depends on X86_64 || ARM64 || (LOONGARCH && 64BIT)
 	depends on DYNAMIC_FTRACE_WITH_DIRECT_CALLS
 	depends on $(success,$(srctree)/tools/bpf/resolve_btfids/llvm-mc.sh $(SRCARCH))
 	help
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab4..2d410e629a78 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -20835,8 +20835,8 @@ static int check_fmodret_retval(struct bpf_verifier_env *env, int regno,
 	 * the value for an int function, so its caller sees -22. The low 32 bits
 	 * decide if the high ones are 0. Else the 64 bits have to be in the list.
 	 *
-	 * The trampolines of x86-64, arm64 and s390x do that: look here before
-	 * another architecture is added to CONFIG_BPF_FMODRET_SCAN.
+	 * The trampolines of x86-64, arm64, s390x and LoongArch do that: look here
+	 * before another architecture is added to CONFIG_BPF_FMODRET_SCAN.
 	 *
 	 * A pointer is compared in 64 bits. Its t->size is the id of the type it points to.
 	 */
-- 
2.53.0

