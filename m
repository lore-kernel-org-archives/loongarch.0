Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519801;
	b=Z2qvm0jqQA1rj+ftKIPmXERHaItcocy+kWfmBP14cejsUcDn4JzHITgXqFai30SeAgsA
	 GBX8oCDJ6e8cAybHtXaCa5tg8xj7rN0qTWwb7UymjpYAw+L5Y2tiurvaSYK2+jNYAENWO
	 Xj+zOwSIi4nWCSBDLIULf7OmAGKj/uxONJdPcnLOXujvoKDr7aW7VhoLwzclcKpDxw1Kn
	 z/FTZidjeNzdr9tKoSZnznq6OCxOyIkdbr2+pLrgHn98XxX8o7eM/t3lbf7uSnaYNL318
	 jaUcyabzugBDtT2dA11Z5F27CbvBUHMBLidAXsYN34DU0hU/2dGzy0JMlR5p0etrpOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519801;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nR3jETB78626sDVdBtDLGsbgcIO6nlIdiwmYBCrvGkc=;
	b=DjTL5okpcxLpR+a+fQXkcTqCSO8b0jzA1LyKTx8wkNzAf+9Gm7Oe1v/sQH5WLeX7SENo
	 fPnKyj0yA7Ysjo1HezplQblhrDQCWZ0RQRiVI2TnFIuVuXY48JrYDT5mSVm9nUEgEkdqj
	 aH0U/np06XNQ+ujk8GzsX/mjujzxsfU1c8+SW2YUfmw+AcaEMmKs/PJQOhpOANNeCYcAr
	 uezEDnJF99KwMCZxHGs8jT7SDwZu01lpAi3CYaJpSGYg8BN6ZKa7yio1UakVd3Un5iOFX
	 M5+KnDhAfRZ6zG7LyQi/XsSruweTNMoU1BLYJZTYBg3+G4oJ1NlzkqK/jok8pQaoiYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VTewGGWa;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F40B6606A31D
	for <loongarch@lists.linux.dev>; Thu, 17 Dec 2026 15:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VTewGGWa
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 64A7D1476;
	Thu, 17 Dec 2026 07:03:16 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C54DF3F632;
	Thu, 17 Dec 2026 07:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797519799; bh=VyKcN3Pxne+6vSJhF/BTdmsM4dbjycGFIR1ZTMDusHs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=VTewGGWaHS7j4zhKAlLWBdkCChnkMBHxsQA+kMkkj+hDnq2yzDwR56MVodgcEKJof
	 2vIXf1Qydtl1QuQuyxlecdkJKue0s68Z7eamq25WzNBGkhzWcGzBiulK1qHSt4pkl8
	 dxyshKVtyjvb9SfiBHjca3nJWNLPmMzB255Jw8i4=
Date: Thu, 17 Dec 2026 15:03:06 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org,
	kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au,
	npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
	sshegde@linux.ibm.com, pjw@kernel.org, palmer@dabbelt.com,
	aou@eecs.berkeley.edu, alex@ghiti.fr, tglx@kernel.org,
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com,
	hpa@zytor.com, robh@kernel.org, saravanak@kernel.org,
	akpm@linux-foundation.org, baoquan.he@linux.dev, rppt@kernel.org,
	pasha.tatashin@soleen.com, pratyush@kernel.org, ben@cressey.dev,
	leitao@debian.org, mpilaniy@redhat.com, yeoreum.yun@arm.com,
	coiby.xu@gmail.com, Yeking@red54.com, prudo@redhat.com,
	bradley.morgan@linux.dev, sourabhjain@linux.ibm.com,
	blum@kernel.org, hbathini@linux.ibm.com, qirui.001@bytedance.com,
	hui.wang@canonical.com, sohammetha01@gmail.com, guoren@kernel.org,
	gaohan@iscas.ac.cn, ionut.nechita@windriver.com,
	vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org,
	arnd@arndb.de, tzimmermann@suse.de, kas@kernel.org,
	rick.p.edgecombe@intel.com, mhklinux@outlook.com, piliu@redhat.com,
	shradhagupta@linux.microsoft.com, thuth@redhat.com,
	ebiggers@kernel.org, me@linux.beauty, mclapinski@google.com,
	graf@amazon.com, tangyouling@kylinos.cn, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	kexec@lists.infradead.org
Subject: Re: [PATCH v9 03/11] arm64: kexec_file: Load the other segments with
 common helpers
Message-ID: <ayP5qrWsfi8zhCxs@arm.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-4-ruanjinjie@huawei.com>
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
In-Reply-To: <20261127100925.3019877-4-ruanjinjie@huawei.com>

On Fri, Nov 27, 2026 at 06:09:17PM +0800, Jinjie Ruan wrote:
> Use the common segment helpers to load the elf core header, the initrd
> and the DTB instead of open coding them.  The initrd and the command line
> come from the image.
> 
> Cc: Catalin Marinas <catalin.marinas@arm.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>

IIUC with patch 3 there's no function change for arm64.

Acked-by: Catalin Marinas <catalin.marinas@arm.com>
