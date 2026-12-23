Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013745;
	b=li1upw15i43635BYkn04jqBZHySOt0MlOD9Cnw405nxXVV18C9eZ5rhbGPWb4Ak8l/tM
	 Vd/CBfffcSJS2daaN+pMUPHZfbMNI+DedV6e2GAN3lMFekWn9emJ6n05xvOlgST1CGj+/
	 CNuQFNLX8/ZGNPPlqzw7YBJr0Z8qZoC9sYMIcFQCcvKeTJmsO9nrXbmY/USkdIYJ9JiiC
	 ASQgFnQaioPmhEbeldmaOzI6KwJB2/JpaOQEpKBlW063Ia+10bIiBlADNfSnlMLN9evvY
	 yPTfnhWOgcI8jVcn81L8/uQElPdr/i/uIJB6FgVCi/ksiJ4G1bjAY8UxlpLMsbGl7cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013745;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ATg/1yMwEjhf2QjosNeMEezB7UJVQVsmJ4N2Gsa87nA=;
	b=eRwGBYKlJT9YMJc17PNeDnw7t/uyqzAXpbOdxbFa+N9pvpQgElSzOJ4FmmyMBSnkGc4d
	 38YctT1SQ3f3uDWwKkr3/VShzmwxapL1AYHUZq/2nCfzmk6pykXedj2Yl4oGOeYf9NHL+
	 cJpaWns8sbehBCNEjAIknBgdX8XP1VyCySlbh4UUJnLxlF6O6dzUhDxVOnBT1CabjiZ3Y
	 jV+qQLQHCHw9C6coAukQm0vReFRpMhsuD15RtATBTa9LRrV8MR61btkr4BFSkraeJq2EF
	 G6ObB845tUMogdUNoxscBl/Zx8heJRCiCH+BSOG+Z0r1Z+Ru25lWrzsqq2NC39TxDIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RD4wRWQ3;
	arc=none smtp.remote-ip=91.218.175.91
Received: from mta0.migadu.com (out-91.mta0.migadu.com [91.218.175.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855BB606A333
	for <loongarch@lists.linux.dev>; Wed, 23 Dec 2026 08:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 855BB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RD4wRWQ3
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=7Cc/khqBfjJvjzB/kxA0yQFMUZfE5TiYmFUOyC388Dc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798013741; v=1; x=1798618541;
 b=RD4wRWQ3N5mQt0s5L3ZUSAnAjKCzrPApu3+ARqYX0ufdBHZz2wciSItzDyZM2ScENvzYmBi8
 u5WoAGl/IJd6q86DZ+oZE8w84mQXYLJ9byBv9aMeS5y9raM94jhi/n6xqWEtEGTHdfSopMtk7qK
 q89GyGvV9eRC++gtoqg61+0k=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d9ffeeb77b229f7d;
	Wed, 23 Dec 2026 08:15:39 +0000
X-Mizu-Trace-ID: d9ffeeb77b229f7d
X-Migadu-Flow: FLOW_OUT
Message-ID: <6e1fb042-b089-4af6-8509-3b70fcd26b3a@linux.dev>
Date: Wed, 23 Dec 2026 16:15:34 +0800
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
Cc: cui.tao@linux.dev, kvm@vger.kernel.org, loongarch@lists.linux.dev,
 kernel@xen0n.name, Tao Cui <cuitao@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] LoongArch: KVM: Reject ONE_REG access to GSTAT and GINTC
To: Bibo Mao <maobibo@loongson.cn>, zhaotianrui@loongson.cn,
 chenhuacai@kernel.org
References: <20261222131947.1014513-1-cui.tao@linux.dev>
 <6e6ea163-1e19-a5ff-18ef-5e6b9fcaab4d@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <6e6ea163-1e19-a5ff-18ef-5e6b9fcaab4d@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Bibo,

在 2026/12/23 10:26, Bibo Mao 写道:
> 
> 
> On 2026/12/22 下午9:19, Tao Cui wrote:
>> From: Tao Cui <cuitao@kylinos.cn>
>>
>> KVM reuses the guest CSR slots for GSTAT and GINTC to save and
>> restore Root.GSTAT and Root.GINTC during vCPU context switches.
>>
>> Neither CSR is registered in kvm_init_gcsr_flag(), so their flags
>> default to zero.  Since _kvm_getcsr() and _kvm_setcsr() only reject
>> CSRs marked with INVALID_GCSR, userspace can read and overwrite
>> both slots through KVM_GET_ONE_REG and KVM_SET_ONE_REG.
>>
>> On the next vCPU load, KVM writes the userspace-supplied values to
>> the corresponding Root CSRs.
>>
>> For GSTAT, this can leave the hardware GID inconsistent with the
>> VPID assigned by KVM, since __kvm_check_vpid() only updates the
>> GID when assigning a new VPID.  For GINTC, direct writes bypass
>> the masking applied when setting ESTAT, which only updates the
>> virtual interrupt pending bits in GINTC.
>>
>> Mark both slots with INVALID_GCSR to reject direct userspace
>> access.  KVM's internal accesses to these slots do not consult the
>> flag table, and guest CSR emulation only checks SW_GCSR.
>>
>> Fixes: 1f4c39b9892e ("LoongArch: KVM: Implement vcpu load and vcpu put operations")
>> Fixes: aac656857e9f ("LoongArch: KVM: Move host CSR_GSTAT save and restore in context switch")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
>> ---
>>
>> Tested on a Loongson 3A6000 running next-20261221.
>>
>> Verified that KVM_GET_ONE_REG and KVM_SET_ONE_REG succeed for
>> GSTAT and GINTC before the fix and fail with EINVAL afterwards.
>> Access to GCFG and CRMD is unchanged.  A KVM guest also booted
>> with identical serial output before and after the fix.
>>
>>   arch/loongarch/kvm/main.c | 23 ++++++++++++++++++-----
>>   1 file changed, 18 insertions(+), 5 deletions(-)
>>
>> diff --git a/arch/loongarch/kvm/main.c b/arch/loongarch/kvm/main.c
>> index fb3dc8237499..7b7f0fca5bf4 100644
>> --- a/arch/loongarch/kvm/main.c
>> +++ b/arch/loongarch/kvm/main.c
>> @@ -39,15 +39,28 @@ static inline void set_gcsr_hw_flag(int csr)
>>           gcsr_flag[csr] |= HW_GCSR;
>>   }
>>   +static inline void set_gcsr_invalid_flag(int csr)
>> +{
>> +    if (csr < CSR_MAX_NUMS)
>> +        gcsr_flag[csr] |= INVALID_GCSR;
>> +}
>> +
>>   /*
>> - * The default value of gcsr_flag[CSR] is 0, and we use this
>> - * function to set the flag to 1 (SW_GCSR) or 2 (HW_GCSR) if the
>> - * gcsr is software or hardware. It will be used by get/set_gcsr,
>> - * if gcsr_flag is HW we should use gcsrrd/gcsrwr to access it,
>> - * else use software csr to emulate it.
>> + * SW_GCSR and HW_GCSR identify guest CSRs emulated in software
>> + * and implemented in hardware, respectively.  Unregistered CSR
>> + * slots remain accessible through ONE_REG unless explicitly
>> + * marked with INVALID_GCSR.
>>    */
> Hi Tao,
> 
> yes, this is a problem.
> can we remove modification with comments to backport to stable kernel smoothly? The modification with comments can be added in later patch.
> 

Sure, I'll leave the existing comment above kvm_init_gcsr_flag()
unchanged in v2 and update it in a follow-up patch.

Thanks,
Tao

> Regards
> Bibo Mao
>>   static void kvm_init_gcsr_flag(void)
>>   {
>> +    /*
>> +     * KVM uses these slots to save and restore Root.GSTAT and
>> +     * Root.GINTC during vCPU context switches.  Keep them
>> +     * inaccessible through ONE_REG.
>> +     */
>> +    set_gcsr_invalid_flag(LOONGARCH_CSR_GSTAT);
>> +    set_gcsr_invalid_flag(LOONGARCH_CSR_GINTC);
>> +
>>       set_gcsr_hw_flag(LOONGARCH_CSR_CRMD);
>>       set_gcsr_hw_flag(LOONGARCH_CSR_PRMD);
>>       set_gcsr_hw_flag(LOONGARCH_CSR_EUEN);
>>
> 

