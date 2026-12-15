Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342163;
	b=dZ7VIObutyx7MkVjXXaolOyQBNeNdg9OUiOJ+6Zq9CmT5UwxJyIz1UArEtm16yiZyra0
	 l+s8BKFO8inxI1RTBGbIaYqupArk8wBQGj0pU+zKKqqZ+PNNQNhGcq6Sae/EuuBGLOIoa
	 4M9lE23zsvQzBlmmKsQggnEqOyACcNwAwuTaplDdkD+M3FfH/G3UhbzmjDtxu37cebOcG
	 YJVk1KgRlvW3hfR/0dqhDkDZ4h3588bf0eZt3Bpr1IScAyu6Nb4SB/xqTdHX4EGOY2mv8
	 aWfJsl7/rBfezKQSCjuTHAz9JQvBI0yMqruGsi9kUKGYTDMu7gtWrgXR5FAVxPGVMTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342163;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5LVGA2RXsy67xCCNkgw7IS8IID1cqZt+Vcoa0wfYd8Y=;
	b=s03w/BPUXZY6EPOO6XpyD8fMJDFruff907WLaexHUR8DNx8rwFbr2aRmmQTdJt6NIR9Z
	 UuSgGqwSel2Ers94GiQR0CYvDdsG73+mfktMbNmSvCPcSAMWWLIJlPLg+UTIWEB614XeS
	 jzK8yFz4DxrrI/6hJYu6NwXYu5BxPg3CRNDpjz9e758mRdwewjbZ6iwnXV4x/fT73Jtim
	 3QmXcOYIUugHf5A+An+WL/dOtHtPPPdr9kMUY4UYkUM7JQSeRTMJFSIuuUayM2ANVY5w4
	 ZMBLyj5ENrkyZSt0mZLEGggNM8pJJLa8bLwulFk8w6Am42mlltwbPmKv53ybiN88pFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnhtiKSF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04180606A31D;
	Tue, 15 Dec 2026 13:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnhtiKSF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE85E1F00936;
	Tue, 15 Dec 2026 13:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342162;
	bh=5LVGA2RXsy67xCCNkgw7IS8IID1cqZt+Vcoa0wfYd8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GnhtiKSF2rrh5cXaoY2/TujefuWGr31+vAJbFXX4Z9xvQsVVgDITegrYD4O2b5uDa
	 N51WChf4EqkOf92CYsbKtuA4HPM5NMXycEylPoa82+qi/5Urw1BA2b1wJRwhTIzz0h
	 0TvrQtOhNn9GB3METpVOqYwzRWc2cK12Ycu76WqhTUzuPinok+9D2+6PCcNXo9/DPM
	 S184jtN12x+D+OgobOWkRGv3Vst+CSpyb7NmlF15hgCzvZkSh6QbSkhAquBOvUqQiA
	 gLb3zmEUEiiOU+tMf58qF7krlnFKhKJhgQtAiQxk20jvtMlM1OWhRhj75I3j1Snwlp
	 WIGEJ+bqmY/qQ==
Date: Tue, 15 Dec 2026 07:42:36 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: chleroy@kernel.org, catalin.marinas@arm.com, sshegde@linux.ibm.com,
	akpm@linux-foundation.org, shradhagupta@linux.microsoft.com,
	sohammetha01@gmail.com, yeoreum.yun@arm.com, arnd@arndb.de,
	tzimmermann@suse.de, seanjc@google.com, bp@alien8.de,
	piliu@redhat.com, mpilaniy@redhat.com, pjw@kernel.org,
	me@linux.beauty, linuxppc-dev@lists.ozlabs.org, kas@kernel.org,
	linux-kernel@vger.kernel.org, npiggin@gmail.com, tglx@kernel.org,
	dave.hansen@linux.intel.com, gaohan@iscas.ac.cn, alex@ghiti.fr,
	thuth@redhat.com, rppt@kernel.org, kernel@xen0n.name,
	palmer@dabbelt.com, leitao@debian.org, guoren@kernel.org,
	sourabhjain@linux.ibm.com, maddy@linux.ibm.com,
	mclapinski@google.com, will@kernel.org, tangyouling@kylinos.cn,
	graf@amazon.com, devicetree@vger.kernel.org, Yeking@red54.com,
	blum@kernel.org, pasha.tatashin@soleen.com, mhklinux@outlook.com,
	x86@kernel.org, ben@cressey.dev, loongarch@lists.linux.dev,
	ebiggers@kernel.org, baoquan.he@linux.dev, coiby.xu@gmail.com,
	chenhuacai@kernel.org, linux-arm-kernel@lists.infradead.org,
	kexec@lists.infradead.org, bradley.morgan@linux.dev,
	linux-riscv@lists.infradead.org, prudo@redhat.com,
	mpe@ellerman.id.au, rick.p.edgecombe@intel.com,
	ritesh.list@gmail.com, hpa@zytor.com, vishal.l.verma@intel.com,
	qirui.001@bytedance.com, hbathini@linux.ibm.com, mingo@redhat.com,
	saravanak@kernel.org, mark.rutland@arm.com, aou@eecs.berkeley.edu,
	pratyush@kernel.org, hui.wang@canonical.com,
	ionut.nechita@windriver.com, ardb@kernel.org
Subject: Re: [PATCH v9 02/11] kexec: Add helpers to load the elf core header,
 initrd and FDT
Message-ID: <179734215526.129132.92345955034163302.robh@kernel.org>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-3-ruanjinjie@huawei.com>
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
In-Reply-To: <20261127100925.3019877-3-ruanjinjie@huawei.com>


On Fri, 27 Nov 2026 18:09:16 +0800, Jinjie Ruan wrote:
> arm64, LoongArch and RISC-V load the kdump kernel's elf core header and
> initrd by hand, and arm64 and RISC-V also build the device tree for the
> kexec kernel and place it as a segment.  Add helpers for them so that
> every architecture keeps its own placement policy, which the caller
> puts into the kexec_buf:
> 
> - kexec_prepare_elf_core_header() builds the header once per image and
>   returns the number of memory ranges, which x86 needs to size its
>   crash hotplug reservation.
> 
> - kexec_add_elf_core_header() places the prepared header as a segment.
>   The caller provides the kexec_buf with its placement policy and the
>   size to reserve: x86 and powerpc put their crash hotplug reservation
>   there, the other architectures the header size.
> 
> - kexec_add_initrd() places the initrd from the image.
> 
> - of_kexec_add_fdt() builds the device tree for the kexec kernel, packs
>   it and places it.
> 
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Suggested-by: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  drivers/of/kexec.c    | 35 +++++++++++++++++++++++++
>  include/linux/kexec.h |  6 +++++
>  include/linux/of.h    |  4 +++
>  kernel/kexec_file.c   | 60 +++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 105 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

