Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538261;
	b=WosZACdEAx0wH4PRFMED5lIJ4rO4OyFmOl7WncF+lRoxLT8a/7BKpI9/YRgWpkpO1+ra
	 B39R/AEv0BMvUhjDetV9VQu/xZ1OP5WBWzLX+/Y5Ibg+I5HuFFEMcLO33zhZo7+IFUQJM
	 JChtNZeiGT6luEFzvOCs+s1kc0chvS1hae9V4+4wNU0dkie3cnHjJ/k1F4MegR0ZMKLJp
	 pJ6ukx5d21W1P9rNKOLY6R0PayI3kLdQ+zL8yfe+FeDAmnAg8N/LsusEUZoYHyHCb3I7D
	 ZYuvfLSkDH6RBrVczK5qA1uMLbniBp7rmMNbav3zFIf3H9yl7DA5l/vrnJh6kdgcaCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538261;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cDA3ez6oKjLaGteAlSz08NZtNJUfEF0ednsegMCd+FU=;
	b=udxVNXZMgnOfDYlaA4bVuXg+IaUTLxDiHjzqxFVReKYTgrg5BHCWZBJsnnSCya+l+1gz
	 8EeOpGWQbdEgq62YCDhyd646TFcnsgjAGLHbbmRstlY45CcVfVEl6HWbS79uHUxZHFZrG
	 BjHGPDCx+1ykJE2Lz3Q72ShO5l5li/TX/n2iYkki68Uac+1QvkVbKSPfiWFhHrG2zIMMz
	 NiLW7A0rjGCkPzS9/MSQeuiatL33iTIGE22VJr88IpkHQwZUS3cSi1Sgq8eKs7xxhkJOg
	 oLH+R5a/cSdzKAK69YqfgeC1rtNScP7XQf9q30IMOYcqjLeB1N0ww1PrZZ6WyQeqU1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jXIgl02F;
	arc=none smtp.remote-ip=95.215.58.172
Received: from mta1.migadu.com (out-172.mta1.migadu.com [95.215.58.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0490606A31F
	for <loongarch@lists.linux.dev>; Sun,  6 Dec 2026 06:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0490606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jXIgl02F
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=PHnQK+kRNGuB/E/0aeAlz5gEj0gFOo5AWiWMBdheYXY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796538257; v=1; x=1797143057;
 b=jXIgl02Fzb0diWWE9lkO+7dXwWEu6uWPeO1K8H1fdj8q4dKKUiXfZb+15mN7i5yaEE/sRz8R
 Xwfpmyuo6tXf3zXTk2MdUy9Q+TJz3aOE0kx5WfO93gb3aUT+Lknqf3cv8fVb9dAxH21aDXwKtE1
 BsapS+Xtmxma5uQSyLE3hLc4=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 14bd78cb96836bac;
	Sun, 06 Dec 2026 06:24:17 +0000
X-Mizu-Trace-ID: 14bd78cb96836bac
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: chenhuacai@kernel.org
Cc: kernel@xen0n.name,
	loongarch@lists.linux.dev,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH] LoongArch: Use pmdp_get() in spurious_fault()
Date: Sun,  6 Dec 2026 14:24:04 +0800
Message-ID: <20261206062404.306981-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: Tao Cui <cuitao@kylinos.cn>

The spurious_fault() page table walk reads every level through the
pudp_get()/pmdp_get()/ptep_get() accessors except for the pmd_leaf()
check, which dereferences the pmd directly.  Commit f93f67d06b10
("LoongArch: Improve hardware page table walker") introduced this line
as the only bare dereference of the walk, so KCSAN flags a data race
on it against concurrent page table updates.  Use pmdp_get() like
everywhere else in the function.

Tested on x86_64 host with qemu-system-loongarch64 -M virt (TCG,
QEMU 11.1.1) and edk2-stable202408 firmware: the patched kernel boots
with no functional change; the data race is identified by KCSAN
inspection rather than a runtime splat.

Fixes: f93f67d06b10 ("LoongArch: Improve hardware page table walker")
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
 arch/loongarch/mm/fault.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/loongarch/mm/fault.c b/arch/loongarch/mm/fault.c
index 2c93d33356e5..f54749cb5f2a 100644
--- a/arch/loongarch/mm/fault.c
+++ b/arch/loongarch/mm/fault.c
@@ -58,7 +58,7 @@ static int __kprobes spurious_fault(unsigned long write, unsigned long address)
 	if (!pmd_present(pmdp_get(pmd)))
 		return 0;
 
-	if (pmd_leaf(*pmd)) {
+	if (pmd_leaf(pmdp_get(pmd))) {
 		return write ? pmd_write(pmdp_get(pmd)) : 1;
 	} else {
 		pte = pte_offset_kernel(pmd, address);
-- 
2.43.0

