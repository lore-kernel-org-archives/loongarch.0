Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701544;
	b=rfsaNunTfQwUVgaHeUGumXlGfqzBkpk0/JbVEp3AWp7YGonwwU94bImlSP5Vd0CZ4J4U
	 HhNiX57LCX/q09YsOn6epyY+/EZTrAuGV9Bm40sV4BB1QQ5tVIfmT9DRRjsB8miRNx6qJ
	 Rp7Z/J90cQT+QUeqgNweMDcqy618lUYuN72MiGNiUCusUmMJQdlRO8O9ryNDFCm0ASATO
	 i6l6dFxbfYOWfB1fQQsh/9j7q8S5urpcDPPOgAqUL7pvKTYLydF/ni9loBJ43n7hWfzrK
	 UpJug4zBAfVtfUztUFDXFMVAHBRMsUi1cIf6AtYj7NBrMezGHFPXk/E0gIFKd0+KzhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
	b=Y+mn0o7AB4LiXiddCNEFLUxVLBovZh7oY7YPaJJLByJvVLjpG417qBBHLHMUEeE/qAYd
	 0MykJ596sOBQ74trMWCiW89fZIWawQKuShfJzGUoKdqmK9w85SfGHm8PjQ2Gxi0xCHN+m
	 Z3DbGaQcHqASkv7ylP+DhzywhTp2DVo6tQdqs5I+93eqpCPiiSeQhQNB04sgl+QDr0vOB
	 fZ0IfotHqOdMOLVSsEdIdTdO1hF2sJ71m7TnAw+k3l80u0UhOB8dFU6qmzriFbfqhtcXb
	 BhHxzeWMuadE5QIOr7yG4K0DGrtS4A0eOD3lNkvSbSbeed1Sz2+hAJ4IoT9GWbPS0dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=di6u5pqj;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDFE606A33C
	for <loongarch@lists.linux.dev>; Tue,  8 Dec 2026 03:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDFE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=di6u5pqj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso25888325e9.2
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 19:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701542; x=1797306342; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=di6u5pqjSFZhDJqZaL1wc8Fny+LkDQtL4p9T0HUJV9+lwhLadeYm3z9RRYVvv0SQPQ
         LIRxYnwruYKXXKps7I8ygaW7JnJOE3Yg2CpxL5H8+PjdgKMOCTg42A8uQ3Ji3207ucc+
         kI7Y0Y4ZdNITfp3G7sjVsdqrQ2dgHkMBqhcgg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701542; x=1797306342;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=wOnPZjtB3C0TLzMtH8ZCfZXxQ+4R/UAfY2fmJTQ0JjREL3rj5IumLtGrrotCg3OP5a
         T3YOjaL/SBzRBYTezoO5JKg73ovdw+EjVU14G1sws7vLk3Qpa0O+Z6ygHjfYeyJe0IvZ
         vdpBRqDYLoPJ8Xg4U7pQ3dLLecPse4+HSWY0TYhkZChvJyIlFFR/FgfZDWhqqJ4OHlkO
         bcKAw7zHPc8VTUcF1Q4LKr/Aj8jITUa/J0TtMq1Nc2XSlmyQBdKiHv+2cm9IWmeGw+xR
         nTqmmH3Prr+4W5WLKkfgYjbiFCqIRRdr2pXSM0p7ms8sZX4gRbf1HW1NxMCzWrWUu1yc
         ECfw==
X-Forwarded-Encrypted: i=1; AL+hErHz/BA/03XJb7ivOG7QlRn2075e4UND7SFwtKZllF2baHVVkd0M/9v+yTe9UqDZlPE8HWoe44lneU4=@lists.linux.dev
X-Gm-Message-State: APuU4Z9PIbIl6rWWhw2ZVUVadEGHtjfRvnMkWY0dccUeSIEgjdHjpnXr
	v7oIaOZZpTsgXQjWk1maaJqCZoNWws9Qrd+cCcpTJrjrzaxKxy9cQ4JbBGeAaCK3SLw=
X-Gm-Gg: AZFdTZdgffjXCWgpeIMHZJNBjwQ4x3c5eDHFej8XvHd0rKNARrgp2OKU6oZBbO29ytt
	arwwFa925gQJtSICS1Twlx60z7+8QSFTrLXkFOJg1S+FAkXVaR48wPA+zK1MVsAPoithGL0Dxmp
	HvmkYAYmBPD6IN9soILTtdRnvNwu/KNx4RyftshuEw5MFIYWbpAe9sc1k3KDiy9YVBvjOGQ5TQl
	aGWGrNQWydXJJuYw/RY/alEPMy4uSRHyidKt1SL8ph5jvdr+3tpMbbmuxyF/7k7uCH80n0lwDxt
	n0bPcTFDBWuHAC2vKn1nscABvypqr1toeIg2iLBIQ0z4pubKMcFFSOljD3ANdcft5GCawLZN6ej
	5x7cNSpSTy0V2x434dqhCfNLOXjLrt01+2vfNXNArkuh+bEmP38hpyX/OOjBSixXpqCzyVwyxlm
	vI4VWcSMhPk8J/vmpBL1axG8KPbNKldX4H4s+0VJt0xRobCEItll8AGt3xSCI1U8iAQYNQgAKz4
	Hb1q3dFNmcdSA1lofmf7C4RXCZyM5vbnWjL6RZL6l8JUk0iDOKh97O/xL5IsZ2ddW02E5VeEj/s
	Lc7aBN+8N8OvYGzAQLM0YEcOga7xTz9pWPO4nm+L16uKdYAMcFhRr+TduE7SsakwIzKlkNFgP4q
	/jitQtbMdSrdVgBGiamdn8NaBsTXQ0znPBnSV4mhM/7aMTTNhaOx/tJcM0XikMf6yOYel2sgj7O
	xvjQq9psnzgXn73wJ7UFckamXRENqTFJBzRU+3kLNFjCNhaiDap5J2g0t/e5fd8kjlaXKy/7iU+
	K76ObTNtQ==
X-Received: by 2002:a05:600c:4505:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bbeb8f8339mr250521535e9.35.1796701542423;
        Mon, 07 Dec 2026 19:45:42 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4971sm19432125e9.1.2026.12.07.19.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:41 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:30 -0800
Message-ID: <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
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
    kernel-team@meta.com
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

Nothing is really leaked if we leave the trampoline mapped in that
case, since get_uprobe_trampoline() reuses any existing trampoline
which is in reach of the probe. So let's just leave it in place when
it's sealed.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..5427cc37c72c 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1183,7 +1183,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 	if (IS_ERR(tramp))
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
-	if (WARN_ON_ONCE(ret) && new_mapping)
+	if (WARN_ON_ONCE(ret) && new_mapping && !vma_test(tramp, VMA_SEALED_BIT))
 		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
 	return ret;
 }
-- 
2.56.1

