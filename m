Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171919;
	b=yK2fFKw4YyaDc4he6pdFqjXxJTT9yEBNpwpo8KJfIM3Qr8ooU8YT61Nem8ADEE1ocUja
	 w+Xzau0r5nkS9KY/3iUxgS4o6R2OQBM5fc4DSQe3424w6br3CKWc0OcLhDuWUfoFx8WG0
	 oMF2Uj+NjVBKTKE2lYiUwmmtqKT1mtepzLrQqi5UlSoHUmHyHWWdE8rZKcdm34aGtS6Cg
	 K/71upxgi08ZPfK8KqYHylTIh4mk1hoEVaRv8J3e6uZah5ABA38xs7tQMQn//+PsK8X4E
	 aa5pQW/EpEqq/SxwdJELCfit+dB9AZ8kBlZBqdpBUoyCE9rILbQWiW5yvT4zXqzVbmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171919;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=NvDu1zKo5mYx5D19vasXxG3kbNrjSlmW0TlRHsb7jOc=;
	b=BcgPHH6H39LP3N+FYHOFKrc48j0Ve80rAckGuZrlLO08ymCKn2Uw2hWEXPE2q3Hc1pm2
	 L2zrW5vd/yzvD5QnvOwvinG7R/XGoN0tAnmY6am7KD0OqntfmJO7ECL47vG4DZ7QTeeXQ
	 FYznAE4U04iMVlu3LQbIJ/25Oe2aOmRTH86aYADlVAB5YkBu5HtQf3C6TwqEddKYjM2hl
	 DvoiNt81v/hdZegAIazLUEHkzRCR1gpX3WVWOjB5F3cGrE13RNiSOUgglFlUV/m7c6wBJ
	 RACAWrV2NFJpQUCUuNmL8fmNcf54zbeu92vKHZYadmzlMesUtZe9yi4TFqCBpPHaGxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW6aaIUr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9D8606A682;
	Sun, 13 Dec 2026 14:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW6aaIUr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0581F01563;
	Sun, 13 Dec 2026 14:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171918;
	bh=NvDu1zKo5mYx5D19vasXxG3kbNrjSlmW0TlRHsb7jOc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fW6aaIUrlct98uI0UAuB+XonRxmVU7FB/RVFqmvQJ2O7OV4MkbasI2Uwidl9lDgT6
	 hlAVnKBSPhyD5ApNf1ATXyZJfVhvVTosQvE6IGAd+/N/A7XmmAC91lXvHed76TCcG5
	 ZUJUarK8DLvU//lxG1N8YOxDNU8grFQq6wtKhhI/dTW6TQRifccpP/l6vZ+lp4H5pB
	 L7hpCV6WgV1NLndFD+gZiiMcy3dDLE9Mmd+eVFiX1/+PcCPegKa1GuW/1jZHCaPFPP
	 L15DAJxgXCGTPf8ln7vilzsuPiyhn2jO/3+/JhFSYJkI0e9+U5+jexpG+8DLxtX4/S
	 QmPKr3fXhVIvw==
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
Subject: Re: [PATCH v9 01/11] kexec: Free the elf core header in
 kimage_file_post_load_cleanup()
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
In-Reply-To: <20261127100925.3019877-2-ruanjinjie@huawei.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-2-ruanjinjie@huawei.com>
Date: Sun, 13 Dec 2026 16:24:44 +0200
Message-Id: <179717188471.3624414.10153467225864447961.b4-review@b4>
X-Mailer: b4 0.16.1-dev

On Fri, 27 Nov 2026 18:09:15 +0800, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
> The elf core header buffer is generic state, but arm64, LoongArch,
> RISC-V, x86 and powerpc each free it in their post-load cleanup.  Move
> it into the generic cleanup, which also gives the loader a helper to
> release it on error.

Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

-- 
Sincerely yours,
Mike.

