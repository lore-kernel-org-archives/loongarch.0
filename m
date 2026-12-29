Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509472;
	b=GlC8vwCGAb2nQgEKDMKR7AkYUvXxqvgUPY6f50mj2axR0BKKcHwakGor2ZkfKk6lMk6O
	 Bwvazwv+lyoNRrD/Ta78gamaRkRYVDzIl+N0vMUZ07vZLnrLfpXCe85rTQy4n4iVb1ySl
	 jIcatEoxUvgl5Px2zweOMFPZx8rswuW/rocv7zryBxyDp6Xn5Lz7gGF/FWxDZXfgUshBq
	 Mm3SOxs35nTiFXdZxzOfyVcNQKTfBl0/+B2Oxvm2DipgcuNkNq3bsWRHxMbGDYCjdhHX7
	 0ee9BR2iIX09i+aTyWjMfcvfLDyrJE2xcdUyFWBqmSI8W0H8lBjRsS/O1VPTYYjNZrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509472;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=hE3sYJwGgzaC7U+5LrYNDsUF6+xWjah/+PpvZcqD0zY=;
	b=XiCROjkST587FcCFFRZFXo4Q9gwGCGmbyzHx7FeHrzpot+rPfQXM4x+hvQ52X+URKxf/
	 m6mge7lUvpU/EYqPEJHMDofQuQBwadyIzvVyOhZALwN9cWt1o9kWiJPEuD8YCoGcGl8Gj
	 kb2UO9oyvVfp1ebpicUvRlDWm1p2xRZjZO03AioR4iZvRdjdnJ51cenC6F5whTv84vE8l
	 oKNBXjxOQj+k38p37TyNrTXjdWXnGGr6DnmdhrsDNGsoiqUiKdDtAVSI95R6QF+s++AiT
	 Y3gaF9+CgJIWT2P2RsxQWbZ4Ed6Jh0sB+WDA/oYSdipCHPTi9kzWTfElDUHn39Llinw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDCFF606A689
	for <loongarch@lists.linux.dev>; Tue, 29 Dec 2026 01:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCFF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8Cx+9GZEzNrFQstAA--.15348S3;
	Tue, 29 Dec 2026 09:57:45 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJAxQuGZEzNrQwIAAA--.82S2;
	Tue, 29 Dec 2026 09:57:45 +0800 (CST)
Subject: Re: [PATCH] LoongArch: KVM: Don't write emulation results to $r0
To: Haichen Wu <970308389@qq.com>, Tianrui Zhao <zhaotianrui@loongson.cn>,
 Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org,
 loongarch@lists.linux.dev
References: <tencent_AB5D379B053955DCEF6A55923421DD276B05@qq.com>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <dfa9c7c1-deb4-28f2-bfea-3b3aec60c8b8@loongson.cn>
Date: Tue, 29 Dec 2026 09:58:52 +0800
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
In-Reply-To: <tencent_AB5D379B053955DCEF6A55923421DD276B05@qq.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJAxQuGZEzNrQwIAAA--.82S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxKw1fXw4UJryruw18GFy7CFX_yoWxZw13pr
	W7C3Z7urWrK34IywnxJwsF9r4aga1DGF1xZryft3yfWF1j9F98JF4vgrZrXF4jgFyrAFWf
	ZFyF9w1xur4UCacCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUvYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AK
	xVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
	AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jOb18U
	UUUU=



On 2026/12/18 下午8:16, Haichen Wu wrote:
> The LoongArch register $r0 always reads as zero and writes to it are
> discarded. KVM does not follow this when it emulates an instruction: the
> results of CPUCFG, CSR, IOCSR and MMIO read emulation are stored in
> vcpu->arch.gprs[rd] even if rd is 0.
> 
> The guest entry code does not load $r0 from gprs[0], so the guest still
> reads zero from the real register. But gprs[0] keeps the stale value,
> because nothing clears it except KVM_SET_REGS, and KVM uses it as the
> operand of the instructions it emulates later. For example, after
> "ld.w $zero" from an emulated device, "st.w $zero" to a device writes
> the old load result instead of 0.
> 
> This was seen with a clang-built Android guest kernel on QEMU. Tracing on
> the host showed the virtio-pci driver executing "st.w $zero" to select
> feature word 0, while KVM passed non-zero values such as 0x21 to QEMU.
> The driver then read the wrong feature bits, and virtio-gpu came up
> without 3D support. A load into $zero is what a compiler may generate
> for a readl() whose result is not used.
> 
> Discard writes to $r0 in kvm_write_reg(), and use it for all registers
> written by instruction emulation.
> 
> RISC-V had the same problem with MMIO loads, see commit d8538f942fd1
> ("RISC-V: KVM: Don't write MMIO load result to x0").
> 
> Tested on a Loongson-3A6000 host running mainline after v7.4-rc7, with a
> small test that uses the KVM API directly: all four paths fail without
> this patch and pass with it. An Android guest still boots and works.
> 
> The problem was analysed, and this patch and the test were written, with
> the help of an AI assistant (Claude Opus 5.5).
> 
> Fixes: da50f5a693ff ("LoongArch: KVM: Implement handle csr exception")
> Fixes: 81efe043a351 ("LoongArch: KVM: Implement handle iocsr exception")
> Fixes: 13c82f5e6e50 ("LoongArch: KVM: Implement handle gspr exception")
> Fixes: d5b65882d57c ("LoongArch: KVM: Implement handle mmio exception")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haichen Wu <970308389@qq.com>
> ---
>   arch/loongarch/include/asm/kvm_vcpu.h |  4 ++-
>   arch/loongarch/kvm/exit.c             | 40 +++++++++++++--------------
>   2 files changed, 23 insertions(+), 21 deletions(-)
> 
> diff --git a/arch/loongarch/include/asm/kvm_vcpu.h b/arch/loongarch/include/asm/kvm_vcpu.h
> index a70a32103..b69d48471 100644
> --- a/arch/loongarch/include/asm/kvm_vcpu.h
> +++ b/arch/loongarch/include/asm/kvm_vcpu.h
> @@ -139,7 +139,9 @@ static inline unsigned long kvm_read_reg(struct kvm_vcpu *vcpu, int num)
>   
>   static inline void kvm_write_reg(struct kvm_vcpu *vcpu, int num, unsigned long val)
>   {
> -	vcpu->arch.gprs[num] = val;
> +	/* $r0 always reads as zero, writes to it are discarded */
> +	if (num)
> +		vcpu->arch.gprs[num] = val;
>   }
>   
>   static inline bool kvm_pvtime_supported(void)
> diff --git a/arch/loongarch/kvm/exit.c b/arch/loongarch/kvm/exit.c
> index 3b6daa946..e8f6849d6 100644
> --- a/arch/loongarch/kvm/exit.c
> +++ b/arch/loongarch/kvm/exit.c
> @@ -43,18 +43,18 @@ static int kvm_emu_cpucfg(struct kvm_vcpu *vcpu, larch_inst inst)
>   	preempt_disable();
>   	switch (index) {
>   	case 0 ... (KVM_MAX_CPUCFG_REGS - 1):
> -		vcpu->arch.gprs[rd] = vcpu->arch.cpucfg[index];
> +		kvm_write_reg(vcpu, rd, vcpu->arch.cpucfg[index]);
>   		break;
>   	case CPUCFG_KVM_SIG:
>   		/* CPUCFG emulation between 0x40000000 -- 0x400000ff */
> -		vcpu->arch.gprs[rd] = *(unsigned int *)KVM_SIGNATURE;
> +		kvm_write_reg(vcpu, rd, *(unsigned int *)KVM_SIGNATURE);
>   		break;
>   	case CPUCFG_KVM_FEATURE:
>   		ret = vcpu->kvm->arch.pv_features & LOONGARCH_PV_FEAT_MASK;
> -		vcpu->arch.gprs[rd] = ret;
> +		kvm_write_reg(vcpu, rd, ret);
>   		break;
>   	default:
> -		vcpu->arch.gprs[rd] = 0;
> +		kvm_write_reg(vcpu, rd, 0);
>   		break;
>   	}
>   	preempt_enable();
> @@ -136,18 +136,18 @@ static int kvm_handle_csr(struct kvm_vcpu *vcpu, larch_inst inst)
>   	switch (rj) {
>   	case 0: /* process csrrd */
>   		val = kvm_emu_read_csr(vcpu, csrid);
> -		vcpu->arch.gprs[rd] = val;
> +		kvm_write_reg(vcpu, rd, val);
>   		break;
>   	case 1: /* process csrwr */
>   		val = vcpu->arch.gprs[rd];
>   		val = kvm_emu_write_csr(vcpu, csrid, val);
> -		vcpu->arch.gprs[rd] = val;
> +		kvm_write_reg(vcpu, rd, val);
>   		break;
>   	default: /* process csrxchg */
>   		val = vcpu->arch.gprs[rd];
>   		csr_mask = vcpu->arch.gprs[rj];
>   		val = kvm_emu_xchg_csr(vcpu, csrid, csr_mask, val);
> -		vcpu->arch.gprs[rd] = val;
> +		kvm_write_reg(vcpu, rd, val);
>   	}
>   
>   	return EMULATE_DONE;
> @@ -236,20 +236,20 @@ int kvm_emu_iocsr(larch_inst inst, struct kvm_run *run, struct kvm_vcpu *vcpu)
>   int kvm_complete_iocsr_read(struct kvm_vcpu *vcpu, struct kvm_run *run)
>   {
>   	enum emulation_result er = EMULATE_DONE;
> -	unsigned long *gpr = &vcpu->arch.gprs[vcpu->arch.io_gpr];
> +	unsigned int rd = vcpu->arch.io_gpr;
>   
>   	switch (run->iocsr_io.len) {
>   	case 1:
> -		*gpr = *(s8 *)run->iocsr_io.data;
> +		kvm_write_reg(vcpu, rd, *(s8 *)run->iocsr_io.data);
>   		break;
>   	case 2:
> -		*gpr = *(s16 *)run->iocsr_io.data;
> +		kvm_write_reg(vcpu, rd, *(s16 *)run->iocsr_io.data);
>   		break;
>   	case 4:
> -		*gpr = *(s32 *)run->iocsr_io.data;
> +		kvm_write_reg(vcpu, rd, *(s32 *)run->iocsr_io.data);
>   		break;
>   	case 8:
> -		*gpr = *(s64 *)run->iocsr_io.data;
> +		kvm_write_reg(vcpu, rd, *(s64 *)run->iocsr_io.data);
>   		break;
>   	default:
>   		kvm_pr_unimpl("Bad IOCSR length: %d, addr is 0x%lx\n",
> @@ -501,31 +501,31 @@ int kvm_emu_mmio_read(struct kvm_vcpu *vcpu, larch_inst inst)
>   int kvm_complete_mmio_read(struct kvm_vcpu *vcpu, struct kvm_run *run)
>   {
>   	enum emulation_result er = EMULATE_DONE;
> -	unsigned long *gpr = &vcpu->arch.gprs[vcpu->arch.io_gpr];
> +	unsigned int rd = vcpu->arch.io_gpr;
>   
>   	/* Update with new PC */
>   	update_pc(&vcpu->arch);
>   	switch (run->mmio.len) {
>   	case 1:
>   		if (vcpu->mmio_needed == 2)
> -			*gpr = *(s8 *)run->mmio.data;
> +			kvm_write_reg(vcpu, rd, *(s8 *)run->mmio.data);
>   		else
> -			*gpr = *(u8 *)run->mmio.data;
> +			kvm_write_reg(vcpu, rd, *(u8 *)run->mmio.data);
>   		break;
>   	case 2:
>   		if (vcpu->mmio_needed == 2)
> -			*gpr = *(s16 *)run->mmio.data;
> +			kvm_write_reg(vcpu, rd, *(s16 *)run->mmio.data);
>   		else
> -			*gpr = *(u16 *)run->mmio.data;
> +			kvm_write_reg(vcpu, rd, *(u16 *)run->mmio.data);
>   		break;
>   	case 4:
>   		if (vcpu->mmio_needed == 2)
> -			*gpr = *(s32 *)run->mmio.data;
> +			kvm_write_reg(vcpu, rd, *(s32 *)run->mmio.data);
>   		else
> -			*gpr = *(u32 *)run->mmio.data;
> +			kvm_write_reg(vcpu, rd, *(u32 *)run->mmio.data);
>   		break;
>   	case 8:
> -		*gpr = *(s64 *)run->mmio.data;
> +		kvm_write_reg(vcpu, rd, *(s64 *)run->mmio.data);
>   		break;
>   	default:
>   		kvm_pr_unimpl("Bad MMIO length: %d, addr is 0x%lx\n",
> 
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023

Reviewed-by: Bibo Mao <maobibo@loongson.cn>

