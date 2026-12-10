Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862778;
	b=C0stRlTzL75Ttd8SI7w+O2S18y2OiNMu1XR4A9TcctrLtLw81PETDoijePtYexEfVviH
	 UgJ7EDd07qbAzbbC56IgfK0e8vgf+0g0nKEKIXjX0va5OedtmRAdvrA3kbB5OpuCdcqwV
	 2E88Nm78I8PzXJ8N5lGAKQJ02nkwQKnntbD7TtQqmER1Kz6p1/JalKxi/XIZM6OcoZzrE
	 YvbPEec6u9MbgLR8hd/jBrt2t68p19kmQ4nzYV4hO4E2dvj2ZHQKYM5zXdStVLXq8sh14
	 KFUljlUHdJlZP8nwpZaqn0nLyrUwq90pcH0SGDZqA7xApMy6mrd2OmZjxrGPTmcl9kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
	b=A6kg50A4QH6QXxln1+gERO7Q1sgiJRWAarnQu/mT+9RdZzyojdKxKMqGdbZEBI2h5moI
	 yEZIZKKWYkYWyMN4Rs9NpsKXw40re3teEuFbLzWf4fKzrprmTscy8DgPkF/Y8JZIApHN9
	 fTcygcBmlZi56m30SRJ2zFGZtPjpzsw018z8kGYaZry3YuLQHPmGs94Y5ID0CHrH+sHON
	 RNYhOT9mfSeQSENVvOIERfYeqTCS99n1VdfCk92NCkFmEg/h/M/tSXGKmUoupz7VI51LU
	 chaiYUg2CNBlDUW/NqwsxcYtJTTtweC4IWpfuuGNCYVYB7FVhMjR3CrKrepTxuJ+ctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=simIuQyg;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD4C606A680
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 00:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD4C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=simIuQyg
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b32daac9d7so4131687b3.0
        for <loongarch@lists.linux.dev>; Wed, 09 Dec 2026 16:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862777; x=1797467577; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=simIuQygofceoEutNg11aAjVcX4NMlMf6WSDOG4yFUELe2M2dxuJIXuSG8IMl9JNLb
         tG4Unyz93mZ6nnNdZfp+p8jfJw7LtaQTUa3GYWUd3G+QJTY3ufRDWLtWhNNO/HG9+SJc
         Vxuec8jNw9cAxYQPIYtA8fZlryqkq9968lESo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862777; x=1797467577;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=rzsRPFGLBkB4jTmU+LWtHymeSlrr09vFHbwXUNTP0WZQNfcGQXHNqOIqKEuaZU0qVL
         KN6SGT8Saass+YtgEixr65rvZ0TrBcD/JCp4YOwWJoPIDn+okp+OPrqK7ORMVmfBkUk8
         Ar4EkOhxa9N5mjujDTvnkZRORx5q0T+hjRLugDpN6UXxgDowqeGuyCs3/Gcu9FOjNEko
         uVUXpqXtSJeIWDisdST6QF35R3BQvmWt8nAJXbS767y/+4dU8pCjUnRrLQxzWwEkerO5
         AZLT9pyO8etoyIrU+0JlNDP5IkzmRyIzVuCwBWJes+irvdY996/ANP6JFtNbyT0r5cyk
         uO5w==
X-Forwarded-Encrypted: i=1; AL+hErEtyAGjPH2oFu3iSbp2nVycKL5YAYBhk0x+cRevGsNFNBabzn3YFsicWVHKnlHm2Tw8irsbRVIgiQg=@lists.linux.dev
X-Gm-Message-State: APuU4Z+w1X3BHb4fv0t2fXPaHWVvt4mOAi+3agJjnoZmsNtI4o7EAnwO
	Li+j+3/5hQI3N3PCAykk65+HRUayXZxNEKaYyPVXQekiUjYSlAO1vLPDK+X6VN5gqXo=
X-Gm-Gg: AZFdTZfmys5I720l5ltyxq4ZHSE1qdGu7F2AQBxPex4WyXhsO9u89/nAO+CoLZWxGxu
	1SBHeZiMrikx+HOUD0F+NdamN9vqa3q/vnusOVK+KwN0h1l3LrIxIyY0edCby60qHgYzm6lXDd/
	o31Jhu3KpMj7ccInMwUho2dJt6V1biFODZj0WY4Rn5xZjLVBSl4QidhbUU6JCWvoIsHI413gRUp
	2NvdwUSZRa5Cw/1JnGjpVXCpKt6vNsmlwZdJIli76xaonm+WHGwceVK9jFUtPhth/SRuXYtsSPM
	gDc08P/DNkqKTjk/NTkz5LNN/jaliu58rXUXGRQiwyP1OYjyspqjOh6+PUpgE+D//sur6iWG7bf
	LnLZFA8mKLV+NL5qagKQrxSdLxn7AYk/iZrzQQuT5RG6V9YHqcP2xdv7ayArxhC2s5Es1B8BTAt
	4bHFUHyXMQScolZKuOLL2WudVw3eIe2x80loJYLYu35kh6Tv8Kag/ekSL4BeUFrWT+4nduZO+gk
	u2Cozab3z5mGyEAKuJ7b5Je8pmtKA+YFV/L8D1vbF6zKcW4rO98HmUsbkoaKA6j+nEa0exQhihP
	8w5np2WWNUMFydQ1PVwr/63FpdcZf3M3/qGSxykZrvzb4RjeEsz2iKVKa8ilJJAV+n/uya7VQn7
	iIJpIDGnpzxeL/fRODCHTs51NCjFcQ3vsgxIJu9PYIoUU5ksriYHWmaovxLFT8V+aCZbwl4RAZY
	jT/rgGnTIK+kI8skO2+GlxIUykeBTc5OHuL9D02aNNoB3flEzPFVmm9bpmmwJ0U5TVv3l7A9UQB
	s4w8O+Ku6eyyb4wK9c=
X-Received: by 2002:a05:690c:689:b0:8b5:9d75:1856 with SMTP id 00721157ae682-8b74866f24bmr6112767b3.11.1796862776725;
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm17652797b3.19.2026.12.09.16.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:54 -0500
Message-ID: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline can't be
 unmapped
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if the trampoline stays mapped, since
get_uprobe_trampoline() reuses any existing trampoline which is in
reach of the probe. The failed optimisation has already warned as
well, so let's just drop the warning on do_munmap().

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..f3e99ec2c635 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
 	if (WARN_ON_ONCE(ret) && new_mapping)
-		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
+		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
 	return ret;
 }
 
-- 
2.56.1

