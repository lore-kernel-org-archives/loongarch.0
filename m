Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907724;
	b=vGOdgbd4rmFeTRN+2S7V5AQwKqtZdhh8aczbi2l5hNOqDXIJzkIkYYdQ6Fp1/g3eeAYa
	 oCgDTv//YcRyCNDsi80rBv0nKiNFjuaAUaF/iIZBLPtQOAXB32qOcLpl2KIEYCXWfUOqP
	 eRI9OIthLFEL4CiCF3x/x5nmQ9+JEfeYd1CdgOVt3Qmvgcoui15iFQx2vF+enUGNVoG1Q
	 yEpf/D5UE5AeJ0anws4eMf1ol/5QSAxNkQ7loTeEGW1xJtF2jnVsztwzYFZkm2qiMPGdM
	 wXekh9miPx+Dzr1gdHSZbVYFlvSUpel4KQ1siS38W2uMjp+sRvQU3aBOVEXRQ64+qxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6N/EuCmc6slBbeOdCdpkvaBPt3wmFtoFfUUQyxF8ybU=;
	b=4MPJEX9mxr9yVOrN5WHA6ihias/XaqDjKFOczbNVOZExNDIF5Ff+9VbPJwWYcn7vIKbU
	 WZ4KXCQbXN5/mIDYTCTlCx3Kqxkp/IFSX5mlA4/nHfvQAWMrgnDE+vDw1zaZfkyd1Neud
	 48SQNsuzQHt53xdMGJ173MDoMrZa7sF/XP4jlmXg/O4TdNPNRcCo7wOuHLiYrwrx3vhxl
	 wlTTh+W5mkTHoOq8Er4aju9dSShSJ/WWhMjhQnZBf4YezLzaX24VeU5HkpRXuXttj3EQi
	 +ke7kVLQXtnBIBHo4oI0LxmhCbOPPVSzUeR4PDrY47DC7MFLdkEg6z+cZNPPSHn84/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLUqIjUm;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A88C606A32D
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 13:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A88C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLUqIjUm
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc20334795so5496505e9.3
        for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 05:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907722; x=1797512522; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6N/EuCmc6slBbeOdCdpkvaBPt3wmFtoFfUUQyxF8ybU=;
        b=pLUqIjUmMGt+73lGFlDX0jHI0083s3pCYPasBaQaYUqilTYasIC7mj9JYqeB5/Ae3q
         DfSk5YHckZ/dVQQrdqBS/KfcuP6Vb4/aPp7Z4E1Gv3OUQ9gcUESY7oxm6Wt06lrfSs6i
         0OW+MRPz8XbnJBNKzYspD626mXlyhupTb9mx40lQY3CoesThq9CsCBnGITfT00p3JKZ5
         1gDvEUhgXnib3C9rYROjJSBYvkM/5mjBRgFlWpQ3W5vgrrWF4kMO85cZpsnjPeu4iyMJ
         zO11nBli+cBiixygNxuzQaBn8gExFyUSNZdTUiQ5FcxND56/xjSuegkQFONytFb6KZym
         Ekng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907722; x=1797512522;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6N/EuCmc6slBbeOdCdpkvaBPt3wmFtoFfUUQyxF8ybU=;
        b=2BZowmUv5s9NUPogNW2jpWdgnMkIvBruFi482NTF+FihwP0n63DKQzTtiZnGhRxDQW
         Iu5MNfeUNMsKokpJWFp2BLV7AXCKb/16ZPBVSDo16GeML+UjPgoWWm4KJ4znj2P9lLop
         njugaDLta9isO0oMenM7hY3iiYGLIO+o+Pd2tCENErqHIJi3uhmPzBCtw3cMc1/hXcHd
         ibjU/7QoU/0vFXyTvg2QlqAak4d5Pt7xTa4A6p+s/fwniHxY6dwXEDRmp3T3hFg6Devl
         pQ8bMCj5220rJBG57ja89LoVZYaqpgw66JxBav2ApTtGIAK0brjBJevvOU2GjP6xBdMN
         lGjQ==
X-Forwarded-Encrypted: i=1; AL+hErGqaTF23D3A3LVf6WshtJS4UPipzUYW0xpvCINdXbfRJYxzrLQTyYPpOWeDIPhkDWazq3qj+Wrs1fQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+eAYpG+Xd3QrVH4eC03ZSpp6evfzsG1gNo2LsVXKA7c/4yqB4L
	j07//5Tiw92Gmf7yD2rzfDOJF02NUDftmtYBqAwEuI48sFvsZ9R0YLV0
X-Gm-Gg: AZFdTZd1Kpuc+xpTdnaK6ZMva91iq5qseY/I1VBtI2I/V6B/7mqrVoupvUuZhxIHbvX
	S+JRRQX22aUTCu8astpJxmA/5i5FODJMv74TCY8Yn4vwapFuAvc3krDGVPFd8drWsO3bUgmSQOK
	zJeC5t64hSo/ziF3EyZcYwnQryyi+kQrpOtN3ogR9aItj+Z5rRJ1VNB1KGgkYtaycbJ1JT0Y2Dv
	YcEX/xgXnSPJvByYARAqwh2kJXE1mg2TlFWpS2ukJQ0/VzixLlPu1Xy1cINBgdXsXTAanqlhbis
	ikcz7qr0HHMXfWWM8WjkyUdHiLKcHMbpoqEcZj0P46aes9Hjq/9HmFpyYmIkuWCePkVf0FOT6rS
	bZvkYWvdMruswbd1t9nfjMwvh6lAIl8kFNwGXATmiztyFMx91UJGQOlfchl8jitF4Kzi3NsYT8B
	iCOJlp8F086nchiYj3gIoSViGz/xe/HJH+OExJio6+TR9mZg3tjfgpe9ixjRwRZrGKtLvqSPI2i
	HNrWDi9mlIalea++8+fVp9OZDTUwO1dm1bsAC5/bMRWW8uKP47FPCknLi/EkXSw3J5QtIlzsv52
	sQUfaQN0su5KLjYohuz8uL4=
X-Received: by 2002:a05:600c:4514:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc1d2769a3mr32977505e9.34.1796907721325;
        Thu, 10 Dec 2026 05:02:01 -0800 (PST)
Received: from krava ([2a00:102a:506c:e195:4fed:efc3:8a2b:e871])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm58921815e9.9.2026.12.10.05.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:02:00 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 10 Dec 2026 14:01:55 +0100
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <axqiwxCKHKxgT8ns@krava>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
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
In-Reply-To: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>

On Wed, Dec 09, 2026 at 07:32:54PM -0500, Chris Down wrote:
> If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> trampoline it has just created. The next patch seals all special
> mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> uprobe trampolines, and then this do_munmap() would fail with -EPERM
> and warn a second time.
> 
> Nothing is really leaked if the trampoline stays mapped, since
> get_uprobe_trampoline() reuses any existing trampoline which is in
> reach of the probe. The failed optimisation has already warned as
> well, so let's just drop the warning on do_munmap().
> 
> Reviewed-by: Jeff Xu <jeffxu@google.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Jiri Olsa <jolsa@kernel.org>

thanks,
jirka


> ---
>  arch/x86/kernel/uprobes.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> index fc07bcd0f462..f3e99ec2c635 100644
> --- a/arch/x86/kernel/uprobes.c
> +++ b/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
>  		return PTR_ERR(tramp);
>  	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
>  	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
>  	return ret;
>  }
>  
> -- 
> 2.56.1
> 
