Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171903;
	b=OiXhMBB4PKWROx4Pl3nqMhOxJ2KTY9mZE3lzSEyntSYDLdg94f9knGu3zIIJQamHPJkY
	 +0u8MDgNk9m6Wr4ZXgmPxUD+/ffwWElwMD7qDcZhmPw14M8TxaKIq85njhSip/uANUof7
	 kYd0yKnrRKYpu3V0Tx5r7XXa07d+HQiJwwiuuhhzAhmJI+AP5eX2JtI2fKh0vo3OehWE4
	 Cu94O87Dd/OdDr3dqz/nkHtDiQ6bB86gRr+VLuBkF7+IRmOa3L/xfVRJ/jyXP/ZBVsY/v
	 m18aoQ086epGUobJQ0tRQVFujHncv7zaeBU/X/SdSruqaBVfAkYXArumTWbm3nQTVJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171903;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=kCwkfbnekfZDn0CIdNb/dRjCfaVblnqSeXIjF7V8Yqc=;
	b=eixRdN62iRQGnezP1pwWzbHwPWUyTkUWXVHxeASylaYDOtcPzIRDBbFSnofdCH6YJCYz
	 NY/tEc3eEEe8xcUtHh/WfTPBeNgt0aql8UBIamUtZzcEJxTbC2Leh17T0TNompSAMU3vc
	 TqbrjK5aLG60C07Nc71YqAozdKo/ow4BhGymnT/iHQQX8zCTJhzk/KU6l8GXFAmJ67wJY
	 We9i20EUVNE90rZhh0eA3JMAfPuuDwqy7x6hZXCJS2EKC0+btrJBQ8PaqEPStQ/1KDBYr
	 v3/X2vWirmYbKPYJNwTLn5Ldswoo0jyMsT7MlhIls8Vbzkv+uUslZUGgBbJfl0hWMlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBedIzhu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52EE606A31D;
	Sun, 13 Dec 2026 14:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBedIzhu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15DBD1F00936;
	Sun, 13 Dec 2026 14:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171903;
	bh=kCwkfbnekfZDn0CIdNb/dRjCfaVblnqSeXIjF7V8Yqc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BBedIzhuDHf/5xX3Cxpe4r0UjRwBTnS+aHQ1J3jhZszVpBNgs1TvuSwkEwu0tsldI
	 HqwsUekx/dk3zF8dm5Gh+o39xal8X1R+eDeczJhO7GMtSpjRyj01EOVLaIGXiD+NOp
	 A74IcRVmqywSZaHOpyhmB7lSm80N2ApfBgekEGkSV3+DVP7MptCII1B+hMrqNwWCZM
	 GeZx/hl5f6iw/QKxV1tYZRht2rpoepnEG0D9hw+RVBPDvnauQfmFUQUEXHvm7J4vqb
	 W5n+vGf91GI8FXhmxVQbiotKfJcMr5F6g8VyF8VBbQSck+HycaMfxMEdEnYK1RwEno
	 LLkAR3rvsr8kA==
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v9 00/11] kexec: Rework segment loading and fix CMA
 retries
From: Mike Rapoport <rppt@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
 chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, 
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, 
 ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org, 
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, tglx@kernel.org, 
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
 robh@kernel.org, saravanak@kernel.org, akpm@linux-foundation.org, 
 baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, 
 pratyush@kernel.org, ben@cressey.dev, leitao@debian.org, 
 mpilaniy@redhat.com, yeoreum.yun@arm.com, coiby.xu@gmail.com, 
 Yeking@Red54.com, prudo@redhat.com, bradley.morgan@linux.dev, 
 sourabhjain@linux.ibm.com, blum@kernel.org, hbathini@linux.ibm.com, 
 qirui.001@bytedance.com, hui.wang@canonical.com, sohammetha01@gmail.com, 
 guoren@kernel.org, gaohan@iscas.ac.cn, ionut.nechita@windriver.com, 
 vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org, arnd@arndb.de, 
 tzimmermann@suse.de, kas@kernel.org, rick.p.edgecombe@intel.com, 
 mhklinux@outlook.com, piliu@redhat.com, shradhagupta@linux.microsoft.com, 
 thuth@redhat.com, ebiggers@kernel.org, me@linux.beauty, 
 mclapinski@google.com, graf@amazon.com, tangyouling@kylinos.cn, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261127100925.3019877-1-ruanjinjie@huawei.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
Date: Sun, 13 Dec 2026 16:24:44 +0200
Message-Id: <179717188470.3624414.12619726060857444333.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi Jinjie,

> ARM64, LoongArch, RISC-V, x86 and Powerpc build the elf core header
> and place it together with the initrd and the DTB with almost identical
> code.
> 
> This series reworks that path into common helpers that the architectures
> reuse, and fixes the CMA page and elf core header leaks in the arm64
> and LoongArch placement retry loops.
> 
> The patch organization is as follows:
> 
> - Patch 1 moves the release of the elf core header into the generic
>   post-load cleanup, so that the architectures no longer free it
>   themselves.
> 
> - Patch 2 adds the common helpers for reuse.
> 
> - Patches 3-7 convert arm64, LoongArch, RISC-V, X86 and Powerpc to
>   reuse the common helpers
> 
> - Patches 8-11 fix the CMA pages leaked by the retry loops and
>   the loop that makes no progress
> 
> Tested with kexec_file_load() on arm64, LoongArch, RISC-V, X86 and
> Powerpc under QEMU, including the CMA retry paths, loading a crash
> kernel and booting the second kernel, with the agent help.
> 
> This series is also available at:
>         https://github.com/ruanjinjie-eng/linux/tree/kexec_rework_cma_bugfx_v9

I didn't dig into all the details yet, but the approach seems good to
me.

There are a few nits in some patches and they are still missing acks
from arch maintainers.

-- 
Sincerely yours,
Mike.

