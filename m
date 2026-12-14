Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217176;
	b=VBlGVYC6AosEh3H4PNaparb1BgQI00z3oZN99DBvfUSZpWw9O4mpSV3eT/BaAxQhfiaJ
	 r8Un5hvTcVzfpcTsD21YM/LpbJUftKzeXQGPnlIPw4pu9nm4uFbjv0/7MBGCC14Uw+85K
	 T85Ohqf2eyP7eQjDifrhKaPrs4sQSRB+gMgZjbPXhVKSsY10yYqttr6+PcQ3lWeJWxafx
	 hlUABToUvlbLF03GW412pA679QQ51DWkw7yiBEoGDrIALySjxw6HXvqxQswOWcoxjRu1m
	 F1N8P3sB/xRVZ99CpiKTTO6+6jyOsa9N2sd+ZbrOnt3XCXXKtF0NPwvcYI1IK7Gt1Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217176;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=Qh8NsKBXJzxWpXaJUYoB2ihcjmr+XGddx6yfIwEDR9M=;
	b=vYzJxuV0/Omk/0PFal/dzayo5mTfEZADuKNCqR3Gb78RfO919ndyt2F9I03be54QG/RR
	 SWSfqYjMaCdpB1QONTkmy5CeccBh0dy58wFje2xGGi0UDXukhca9yPSvU1C4+lVqZsMPZ
	 4bkN2uKYjANHa/x24+m71Fq40jezntmyuiU+s9keXKYlSrlY05g0kVYtNw2RXk6h/eq2Z
	 k64jeDK3VcTxFJVgY/4zVTRuGrWHgwPFXVlU8bh3ZnKN+hz0ZM04BlgmEwUpRiO+Fw8wZ
	 gn5j8oXQwUTiFWssGuilI97IvwHioqSORBUUXQlOqtM/EoWiJmtHG/LLjWpUXAoL5Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88C3E606A32D
	for <loongarch@lists.linux.dev>; Mon, 14 Dec 2026 02:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C3E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8AxX9OUWx9rsUcoAA--.45568S3;
	Mon, 14 Dec 2026 10:59:32 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxf8+RWx9r0pE8AA--.54827S2;
	Mon, 14 Dec 2026 10:59:31 +0800 (CST)
Subject: Re: [PATCH] LoongArch: KVM: Add a vCPU check block condition
To: Xianglai Li <lixianglai@loongson.cn>, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org
Cc: Tianrui Zhao <zhaotianrui@loongson.cn>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>
References: <20261210090206.3696467-1-lixianglai@loongson.cn>
 <20261210090206.3696467-2-lixianglai@loongson.cn>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <1cb55503-3837-1291-f62a-1028b6d8ed7f@loongson.cn>
Date: Mon, 14 Dec 2026 11:00:35 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261210090206.3696467-2-lixianglai@loongson.cn>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxf8+RWx9r0pE8AA--.54827S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7AF47uF17ur4fur4rGrW5CFX_yoW8ArW7pF
	WkC3Z09r4rKry7GwnFqw1q9Fs0v3ykGF1fuFZ2y34Fkr1qqr1Fqr40grZFqFy5G34rta1I
	vFs5K3WY9a1UA3cCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU92b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
	AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AK
	xVWUAVWUtwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67
	AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI
	42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMI
	IF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVF
	xhVjvjDU0xZFpf9x07j8yCJUUUUU=

Does this patch need to be backport to stable version?
If it need, maybe Cc: stable@vger.kernel.org need be added.

Regards
Bibo Mao

On 2026/12/10 下午5:02, Xianglai Li wrote:
> When a vCPU still has unhandled interrupts, it should not enter the block
> state. The following describes an abnormal case fixed by this patch:
> 
> When an IPI interrupt is asserted, the vCPU should not enter the idle state
> otherwise, the secondary core will fail to start.
> 
> Signed-off-by: Xianglai Li <lixianglai@loongson.cn>
> ---
> Cc: Tianrui Zhao <zhaotianrui@loongson.cn>
> Cc: Bibo Mao <maobibo@loongson.cn>
> Cc: Huacai Chen <chenhuacai@kernel.org>
> Cc: WANG Xuerui <kernel@xen0n.name>
> 
>   arch/loongarch/kvm/vcpu.c | 12 ++++++++++--
>   1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
> index 76afd386abd2..ab48ec22b3af 100644
> --- a/arch/loongarch/kvm/vcpu.c
> +++ b/arch/loongarch/kvm/vcpu.c
> @@ -373,10 +373,18 @@ static int kvm_handle_exit(struct kvm_run *run, struct kvm_vcpu *vcpu)
>   	return RESUME_GUEST;
>   }
>   
> +static inline bool kvm_vcpu_has_pending_interrupts(struct kvm_vcpu *vcpu)
> +{
> +	unsigned long estat = kvm_read_hw_gcsr(LOONGARCH_CSR_ESTAT);
> +
> +	estat &= CSR_ESTAT_IS;
> +	return !!vcpu->arch.irq_pending || !!estat;
> +}
> +
>   int kvm_arch_vcpu_runnable(struct kvm_vcpu *vcpu)
>   {
> -	return !!(vcpu->arch.irq_pending) &&
> -		vcpu->arch.mp_state.mp_state == KVM_MP_STATE_RUNNABLE;
> +	return kvm_vcpu_has_pending_interrupts(vcpu) &&
> +		(vcpu->arch.mp_state.mp_state == KVM_MP_STATE_RUNNABLE);
>   }
>   
>   bool kvm_arch_vcpu_in_kernel(struct kvm_vcpu *vcpu)
> 

