Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074851;
	b=FtODwSbp+iz7rkIxbiiwvNX8khlqmftGjpdM+PxHFAJX7G3Gl8VKT4InSHja3d3nyLai
	 +1EeklpS/uMWVyUEz+9MR7EjGWQQYSxAGkmVdyLt2ykOG3RAGmWGx60WV4hliTSaCyhjM
	 cHn8FO03tPDCpO/wT68F3yxO7HOVLkSjtav9bufP5C5ofR38mBEHpMPrYPlTvJu5kdg9A
	 p6Am2yscrBLlSwrL8Wy0k/Sf7L0Oh69CIhyWTQJUY2hkbZWB7D09BwJoxGRi5qvosSPU3
	 g7NZXrr22MpIFEIimS9Lf/nHOSFhDe0Gbog710RxoZ3/3LFewDRrqU0T7qMZl6tpIPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074851;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=LSy/YMgI0c5XRHl0h6bIH2C495N3p65dh3pZf+ZNt7M=;
	b=gCMPaTcrRSsPuhbPyCTszTPewHsKxzhW7cBpHbunc8jAA8Jsyh7+cR5t3yyTAiAjZrun
	 wSW/U84C5d/SNowWDBV6x/EqqLe2vdsHidFO+wG1VS6LGtD34PuAT2DYSRdxzHhqPylPD
	 bibnAib2Dq8Ua8utsGJ9KKpg8qv/n8EXwnLPWUbH1qkoRp5ay4z9S4OYAa1kqcXWHvwxD
	 apZqF4u1YzVRHaYAwCDXMDw/p0XtBdTzX8G6nu10lLCjQqOW3tWOrUkLzjsntkJ5thPLV
	 QEtf0CmI9X9Rk3yh/NQ+86tA6VdhnGQCFSEUpP0q6wCnIArolwlFa//aTdtVJjLiN5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1F97606A31A
	for <loongarch@lists.linux.dev>; Thu, 24 Dec 2026 01:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.40.46.54])
	by gateway (Coremail) with SMTP id _____8BxNrXZcSxrL7YrAA--.24668S3;
	Thu, 24 Dec 2026 09:14:01 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxf8_XcSxrwvJAAA--.64860S2;
	Thu, 24 Dec 2026 09:14:00 +0800 (CST)
Message-ID: <ceacfb3d-c456-430a-a9c0-c952cea1717a@loongson.cn>
Date: Thu, 24 Dec 2026 09:15:41 +0800
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] LoongArch: KVM: Remove lock parameter from
 kvm_flush_range()
To: Tao Cui <cui.tao@linux.dev>, Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261222114329.2019762-1-maobibo@loongson.cn>
 <78ed457a-ae2c-4e07-b409-3294d5b8e748@linux.dev>
Content-Language: en-US
From: Bibo Mao <maobibo@loongson.cn>
In-Reply-To: <78ed457a-ae2c-4e07-b409-3294d5b8e748@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxf8_XcSxrwvJAAA--.64860S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7KF48Zw43XryDJry3XFy7Jwc_yoW8GF4kpF
	Z8XFn8Ar4kC3s29w1jkw4xJFyxWw4DWF18A3WrGa97ArW5XF1kWFW7Gr4SkrnFqrn3Wa12
	va43tr95urWFvFXCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUyGb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Jr0_Gr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4
	xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v2
	6r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCF04k20xvY0x0EwIxGrw
	CFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE
	14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2
	IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxK
	x2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI
	0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8xuctUUUUU==



在 2026/12/23 17:32, Tao Cui 写道:
> Hello, Bibo,
> 
> 在 2026/12/22 19:43, Bibo Mao 写道:
>> kvm_flush_range() currently takes a parameter indicating whether it
>> should acquire mmu_lock. This was needed because some callers already
>> hold mmu_lock. However, with the kvm_arch_flush_shadow_all() API,
>> the shadow-flush path is invoked when the VM is destroyed, so any
>> savings from skipping mmu_lock are negligible.
>>
>> Drop the lock parameter and always take mmu_lock inside
>> kvm_flush_range() for simplicity.
> 
> As documented in struct mmu_notifier_ops, ->release() can run
> concurrently with other MMU notifier callbacks.
> 
> kvm_unmap_gfn_range() walks the GPA page tables under mmu_lock,
> while kvm_arch_flush_shadow_all() currently walks and frees
> the same page tables without holding mmu_lock.
> 
> If I understand correctly, this change also fixes a potential
> race, which would be worth mentioning in the commit message.
There is similar review comments from Sashiko, and it is replied at 
https://lore.kernel.org/kvm/78ed457a-ae2c-4e07-b409-3294d5b8e748@linux.dev/T/#m392e9dda6b0b16758ee7f5bc37fa021dd906188c.

By my understanding, the race condition comes from VM fd release and MM 
release from different tasks, such as duplicated fd by forked process or 
mm release by work queue.

Regards
Bibo Mao
> 
> Thanks,
> Tao

