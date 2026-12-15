Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327306;
	b=Il7RSgUe4HuZ1b0ra7+8QhUw3IaiWyOLzYRm8dsd+74hFcgfuMqtcSH4QI7fRpnUhbF9
	 IU+rnu4aScms+hezqCRVwq/ViIrEWO1s6fFYFjRtVqRrVP0ckc3RL1eYHLnQUQna5IdoJ
	 uxGqwBz+aJ9yS4XYGniENqfIZ2hlGySqLMMLQRp7y3imwYMOXw1N/zMv/FJ53VzQsYpw+
	 YBO/5S7dyjpbKf8eVGxZKTTs0uaD5UImJ7tH6GPMWXzvYEwHZ2bcwgl3SXuxluF5Z55g1
	 H65xrK8UkT9VRL+Z8pswoFEnx/4U92NsoMMufO49yixdztCzxIo6NcB9UuFx5Ockczg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327306;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=4z2zqH3rCZs2wGgAqIVZwvudN+s1kSvh6zQ3hl5GDTA=;
	b=q//SY+nkIJgJh2QJrGFakmaRhq7BBKLaXDW6KQ9F2y0e+gxFOkZYTYFZkEN9b3LmhhSW
	 SwYwm1mkPIPYehhPvN4mUuDSk909Ar1i3Tuo5vyjUFwVF4Kgkvm5tsHUNstuZLvCGvXEF
	 KyMoU+9+ZPTJgDvZtAPhbuYy0v9Ao+9OZY1Q+r2P8+cTUxMdHI4cuDtAbUryP23ODAsGz
	 U8OK0dcPTG3cME2c8XmykJJU6Gdh6LpCZUlDUvH0/f8PblNbJ0vSe0UrGJqS/bDY+BwbB
	 hBgW0gZgi7oCvjYBD10SsL391Pjqzz+t1UhujLKG+yZU5d2AQJFa/V/DdFmASt6/4QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F903606A31F
	for <loongarch@lists.linux.dev>; Tue, 15 Dec 2026 09:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F903606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.69.66])
	by gateway (Coremail) with SMTP id _____8DxTNDECSFrC68oAA--.6434S3;
	Tue, 15 Dec 2026 17:35:00 +0800 (CST)
Received: from kernelserver (unknown [223.64.69.66])
	by front1 (Coremail) with SMTP id qMiowJDxTs+9CSFrWzA9AA--.54168S2;
	Tue, 15 Dec 2026 17:34:55 +0800 (CST)
From: Huacai Chen <chenhuacai@loongson.cn>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>
Cc: kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Xuerui Wang <kernel@xen0n.name>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [GIT PULL] LoongArch KVM changes for v7.5
Date: Tue, 15 Dec 2026 17:34:45 +0800
Message-ID: <20261215093445.1519062-1-chenhuacai@loongson.cn>
X-Mailer: git-send-email 2.52.0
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
X-CM-TRANSID:qMiowJDxTs+9CSFrWzA9AA--.54168S2
X-CM-SenderInfo: hfkh0x5xdftxo6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoW7WryfJr45ArWrXFyfZF4kXwc_yoW8XF18pr
	y3urn3Jr4rGryfJFnrt34DWF1UXF1xGr13XF17Kw18Cw1DAr1DJw18Kr1kXFyDJ34rJr10
	v3W8JwnrWF1UG3cCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8j-e5UUUUU==

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/chenhuacai/linux-loongson.git tags/loongarch-kvm-7.5

for you to fetch changes up to 6bf6d4183eb806bfcd683f7e65aedd5556903042:

  MAINTAINERS: Add the LoongArch KVM selftests directory (2026-12-14 10:27:13 +0800)

----------------------------------------------------------------
LoongArch KVM changes for v7.5

1. Add a vCPU block check condition.
2. Delete kvm_is_ifetch_fault() usage.
3. Remove unused macros and declaration.
4. Small changes in selftests and MAINTAINERS.

----------------------------------------------------------------
Gokul K (2):
      KVM: LoongArch: selftests: Free the VM when the PMU test skips
      MAINTAINERS: Add the LoongArch KVM selftests directory

Xianglai Li (2):
      LoongArch: KVM: Add a vCPU block check condition
      LoongArch: KVM: Delete kvm_is_ifetch_fault() usage

Zenghui Yu (1):
      LoongArch: KVM: Remove unused macros and declaration

 MAINTAINERS                                      |  2 +-
 arch/loongarch/include/asm/kvm_host.h            | 12 ------------
 arch/loongarch/include/asm/kvm_vcpu.h            |  9 ---------
 arch/loongarch/kvm/exit.c                        | 13 +++----------
 arch/loongarch/kvm/vcpu.c                        | 11 +++++++++--
 tools/testing/selftests/kvm/loongarch/pmu_test.c |  3 ++-
 6 files changed, 15 insertions(+), 35 deletions(-)

