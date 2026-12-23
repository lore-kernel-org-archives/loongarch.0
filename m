Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005713;
	b=XbwFzHRfjLUf/+tFFUpNWr2KZjKGnGp3Wrm81DObxcJL/JrqO6qT+AAOnnlCed1KhGFp
	 8Ep6OWwkpppmwuyMNQvVw9Q/6ojhTw2s7GX6Yoi1WUXnE39rZwa01W94Ah/w0uMjFd47v
	 3nIDJRn/t8nvhf/QPOmCU9AIlIJEPsBka2mBd0F7iCEW7nYFcfN8w5BvQVrXnJXOcD1mr
	 SBQGS9FP8Jp2uF4rB9yDv/SiAEi8tBoRGv8PkmJymR1B3hTO5nNYMl8DgaC6RmusTvqu1
	 I9hPhZqFiw3VuqqX0JYbsPtIyETmRUevP06upPPpdbr16d8vB+0B7jWtu54oJu9STgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=qEREo8LxLOuf6YyWPmTzDB+IZElXYROnyMs57bKkKZI=;
	b=3Kqq7SsJ7WU6Twn1DqGMO9ZB/whvFgarfLnJLbq+oWUEvjPTtvO52Jv8RtpVWXMMYVyx
	 ahoycIFAq+XeeA7MtZcP8qCT5YvQxFAdkUal5vw8OvCYwB2KFiKV8rFJ//vomthrOmrWz
	 AnCpkwVK1TMuIgEYEVR4c52zU5BKtFFWdoHf8HWZ00NzvSB9M5lXU9g+AWnhS90gUz14Z
	 /LQYnC2tWYOad7C/bpEF7xa3IX1+Ai3KjmahbPnxq1ZBgXQ9jsGKo4tawmBv5n6EogD31
	 VUXvN7blwhkeJdsd4seHDfcID3o1eO2rp7E6UxxEPZtdkOjVZucfTuPFK6SaKpr//6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awVBmD7O;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C762606A334
	for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 06:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C762606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awVBmD7O
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so515827e0c.2
        for <loongarch@lists.linux.dev>; Tue, 22 Dec 2026 22:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005712; x=1798610512; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qEREo8LxLOuf6YyWPmTzDB+IZElXYROnyMs57bKkKZI=;
        b=awVBmD7OPJ0g4quUEHVVnRIICJhIwBE39oLVEK7zBFPhvN235SOuuYXN6yJIvWwOqZ
         MfCw4lmDqAIt4MlyiHnQ1lTd8DyGXMobfNxOdvtHgmbGIeVbEThiPjIe1HAHSIj1SBi9
         blcBMAfiJ3g/Vr+2dPxq8M4Rp6mmNkHJi/fznvVtyaz++lBwmU0OCNEHGOs5+QUxeUSP
         z4wmEExqpt0SxdMAMbh0O15k4LMyroo6F6REFW0hp/9PpdyqaOlGg7xl+3U/8qRi8Ggf
         BHWqETjYlfWpbPf21KQQy+YkJnQO+M8Dt/fXrllRrd2xoCiLQ9OOf3qTGgZmqP01go9k
         VkYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005712; x=1798610512;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEREo8LxLOuf6YyWPmTzDB+IZElXYROnyMs57bKkKZI=;
        b=EQn8iBX8bTxwXWtilBtUg/ZDM/L0pkvfPBVI/S8+3krM1uD6E0SAXLoVza7oSYL+FI
         Whc0m6B9WfH8eY/GG/8lxxqt2j1GfdpSdU+299sxCMvWq436DRrHkGQ38bb3r7vXwU5m
         /vA5tUocbUBn+QgA654y48840tj6ZEVAf/0ChmMSsnYC9I6xd2ihkmJsRoM5ftJ3bcAF
         pkV+yLM/RjAjA8UvObRXGL2p6HRvBAT1WRUQF7841VloVWDQUW5lgPfQ7O8uRNY1Q+aT
         /ezqcAipQdbL1aA5zHiIU2ZRVRLObc65ZNvaxRmRIMZ/pp6NjDZnFPONVJoSWkYBsI4B
         J2xw==
X-Forwarded-Encrypted: i=1; AL+hErHqwNegB3glB21NEKpk0LdQMOmiDQQto60ER36QOENXniuNG/tCbd2hlskCo07kjFjfP7xFMNHVSAg=@lists.linux.dev
X-Gm-Message-State: AB4q+uFkIUxg/ts3ALesQ6dUM6R4c08kMBCTbrjJEYXjuDGZUs6EDdKh
	n9pbS34qaNxJ2o2cHNeeSe7w26vI0b+7xUPTElnXDLAUn6Rlg7s+umzC
X-Gm-Gg: AZFdTZdwA7dr9NJv6ocGOgcesQ3kkEGMpRXohGDRHg6p1lAyer6h1vWq/s459LDpbJT
	HS+z0gKyEX38/35BLoGJGN2raRNqKwop5YMhdyzsWFdgb7PJiZcHHHJKCEQH7UVWEBUs38lnxZw
	3aHw3ItIlF7+ckfrcoWewSsjckQNLNvXGV1WytxIWcVwj03ShyKk29/nxWM0SCt/RUMbSRj9SjB
	+ckJ+ni0ddue6pmYinZJ3lRtZBbsYHwhTcQ6jZazG+Z2xLBbW8JnC5v8Rur0lSx/f76VxDTu50l
	NRPkM4fYxmwcuMBEZZMsrHVZEv/PX3xrKzcTC/jLEI7KV4gJTUZdZYHnmaq5rpHu0pknma+picO
	yHnjaNjp9Y2fHf5s6xUjNP+lnjzVV7KXfABn5yoLHdJkOUobg+azsy4o4sj1tfctvWUSTgdU9tg
	T1bZLfZC6iHWk7VwcT2+jUzV9AgEmRVSBjqNhMJJj2NM8YuQRPHsnD/08Vfnmvs5syeYW2ZbrdR
	zM+zcXaoalPztHeSU7ji8ruuBmjAMYhOZnZi0QkB7atpfScqPSPexkh9epgKye5Ijyoiitm2yxe
	IHY9Vew8Vi2EpKUuc6wg4HOUtKrQuN6r26hAAR7wt5BBGU+prREfgJFJ9FMLTKP+vH9rvG89CJ0
	9HkgCwxu7aTmTW4Gej52m2VojLzR7KdURiZBab5DbMTzMwXXYEPSa91O9HyKIsAXBdT119r8OhO
	manV1DOm9CG49fazjcxfw=
X-Received: by 2002:a05:6122:469c:b0:5f0:4e65:6b14 with SMTP id 71dfb90a1353d-5f1f4bc2385mr1423097e0c.5.1798005711763;
        Tue, 22 Dec 2026 22:01:51 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm3675358e0c.10.2026.12.22.22.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:01:50 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 22:01:48 -0800
Message-Id: <DNRVTVJ1Y4WB.1ZPSVPHBDI7Y4@gmail.com>
Cc: "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Puranjay Mohan"
 <puranjay@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Hengqi Chen" <hengqi.chen@gmail.com>, "WANG
 Xuerui" <kernel@xen0n.name>, "Shuah Khan" <shuah@kernel.org>,
 <bpf@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <loongarch@lists.linux.dev>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2 0/3] bpf: Fix bpf_strrchr() char handling and
 RV64/LoongArch64 narrow unsigned kfunc args
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Li Ruijian" <li.richking@gmail.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, "Pu Lehui"
 <pulehui@huawei.com>, "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Huacai Chen"
 <chenhuacai@kernel.org>
In-Reply-To: <20261223054712.3047320-1-li.richking@gmail.com>
References: <20261223054712.3047320-1-li.richking@gmail.com>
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

On Tue, Dec 22, 2026 at 09:47 PM Li Ruijian <li.richking@gmail.com> wrote:
> Fix the RV64 and LoongArch64 BPF JITs first (patches 1 and 2) so narrow
> unsigned kfunc arguments are properly zero-extended, then switch
> bpf_strrchr() to char and enable the high-bit selftest (patch 3).

No need to change the JITs for this.
llvm already zero-extends u8 and u16 args in the prog.
The problem is plain char. It's signed in the prog and unsigned
in the kernel. A kfunc shouldn't take it by value.

strchr(), strnchr(), strchrnul() and strrchr() in lib/string.c
take int and compare with (char)c. Do the same in the kfuncs.
Drop patches 1 and 2. Keep the selftest.


diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index b35b37ca09f0..c0efe1cf3e0d 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -4142,7 +4142,7 @@ __bpf_kfunc int bpf_strncasecmp(const char *s1__ign, const char *s2__ign, size_t
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
+__bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, int c)
 {
 	char sc;
 	int i;
@@ -4153,7 +4153,7 @@ __bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
 	guard(pagefault)();
 	for (i = 0; i < count && i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == c)
+		if (sc == (char)c)
 			return i;
 		if (sc == '\0')
 			return -ENOENT;
@@ -4179,7 +4179,7 @@ err_out:
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strchr(const char *s__ign, char c)
+__bpf_kfunc int bpf_strchr(const char *s__ign, int c)
 {
 	return bpf_strnchr(s__ign, XATTR_SIZE_MAX, c);
 }
@@ -4196,7 +4196,7 @@ __bpf_kfunc int bpf_strchr(const char *s__ign, char c)
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
+__bpf_kfunc int bpf_strchrnul(const char *s__ign, int c)
 {
 	char sc;
 	int i;
@@ -4207,7 +4207,7 @@ __bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
 	guard(pagefault)();
 	for (i = 0; i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == '\0' || sc == c)
+		if (sc == '\0' || sc == (char)c)
 			return i;
 		s__ign++;
 	}
@@ -4239,7 +4239,7 @@ __bpf_kfunc int bpf_strrchr(const char *s__ign, int c)
 	guard(pagefault)();
 	for (i = 0; i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == c)
+		if (sc == (char)c)
 			last = i;
 		if (sc == '\0')
 			return last;

pw-bot: cr
