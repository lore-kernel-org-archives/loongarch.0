Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556303;
	b=5O4lpSMvCPcw7iuNZ+X+zjU1DtHWR5E8bjfauFGsYR4p+76/rndHSAFfEy9xV6x3BO8O
	 2stCy52qY+/yXeHQhERu/QRSTGNO5EnqRDRF7gQ/DOIj5EQtCvIPBXvZGwuHGwBc4uQZQ
	 +4ANLg2OhmUto2gbEEjgDFJu5PlGLTcQos57jdjsg9yqP0vjyRwezuVprhxgNPZLJ4TmB
	 4qFliW0APSHIeFhgnHUdkmwO9OQtqAf1WOb+gmr23AGEa8j49T7XwmmJPZ/4gXgBcYrhf
	 49c/WW92yTyiIc8bfiJE3HExHO0sJQV/RtzSNcx907JB3DtsT01LLVRC0AqOTRR1EIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556303;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3cS0x+zV0Pv32aLfMsWWbYU0VJkZ7CPie6FueJbf7+k=;
	b=tgMUupColS3vANBHpnayQKRzJi5R8vtpiW4oKsqCAk1QhIXsqILMhu01oNbrIb325/hT
	 wodl3wE/ycttAnwxkzrtsviLG1x+LGlp7aNezLoZnNXcsr2kjmlbQpX6ZA3YarDGuhiQS
	 q5zLx0xOIrQGvWeTbPE/WNj8r9gCNbHiVPb813Fz7wWO/lp5DXt4Zii1RgpaLnun2Mipn
	 g9waR5VIN+kK3yj4mX0rC+hG42I7XijTS3oAb+g2EwbpQbkijIqhvs0QLoo1d2bYsHO9G
	 GXmHurINt/pyF0m332GcsRWCJVzpZcOxTddAO5cllsTNQi9DlVqwkMB9TarhG3YiP6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Jw6BS9gP;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E56606A69A
	for <loongarch@lists.linux.dev>; Fri, 18 Dec 2026 01:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E56606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Jw6BS9gP
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3cS0x+zV0Pv32aLfMsWWbYU0VJkZ7CPie6FueJbf7+k=;
	b=Jw6BS9gPvUvaiRf/KPH2cHi+4bFCW+Q7FwyvWjBcUkud3vzcW92E/MmFVwZ5jK9zZhPoR78iu
	PTR9YGTdkZPUfkiC5ca0q+pInxzozyflTrORmCz0mDPtBcJgZQmrSdHtkptLoAcaA5oScrC8U1u
	hOvFNp2C1JNEcjRfiMnd+ys=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jr8hk24XVz1T4mp;
	Fri, 18 Dec 2026 09:10:14 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 7AE644056E;
	Fri, 18 Dec 2026 09:11:36 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 09:11:34 +0800
Message-ID: <c99fa4fc-c85a-4086-90b0-08a82c15d520@huawei.com>
Date: Fri, 18 Dec 2026 09:11:33 +0800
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
Subject: Re: [PATCH v9 10/11] arm64: kexec_file: Fix CMA segment placement
 retries
To: Catalin Marinas <catalin.marinas@arm.com>
CC: <will@kernel.org>, <mark.rutland@arm.com>, <chenhuacai@kernel.org>,
	<kernel@xen0n.name>, <maddy@linux.ibm.com>, <mpe@ellerman.id.au>,
	<npiggin@gmail.com>, <chleroy@kernel.org>, <ritesh.list@gmail.com>,
	<sshegde@linux.ibm.com>, <pjw@kernel.org>, <palmer@dabbelt.com>,
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <robh@kernel.org>, <saravanak@kernel.org>,
	<akpm@linux-foundation.org>, <baoquan.he@linux.dev>, <rppt@kernel.org>,
	<pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <ben@cressey.dev>,
	<leitao@debian.org>, <mpilaniy@redhat.com>, <yeoreum.yun@arm.com>,
	<coiby.xu@gmail.com>, <Yeking@red54.com>, <prudo@redhat.com>,
	<bradley.morgan@linux.dev>, <sourabhjain@linux.ibm.com>, <blum@kernel.org>,
	<hbathini@linux.ibm.com>, <qirui.001@bytedance.com>,
	<hui.wang@canonical.com>, <sohammetha01@gmail.com>, <guoren@kernel.org>,
	<gaohan@iscas.ac.cn>, <ionut.nechita@windriver.com>,
	<vishal.l.verma@intel.com>, <seanjc@google.com>, <ardb@kernel.org>,
	<arnd@arndb.de>, <tzimmermann@suse.de>, <kas@kernel.org>,
	<rick.p.edgecombe@intel.com>, <mhklinux@outlook.com>, <piliu@redhat.com>,
	<shradhagupta@linux.microsoft.com>, <thuth@redhat.com>,
	<ebiggers@kernel.org>, <me@linux.beauty>, <mclapinski@google.com>,
	<graf@amazon.com>, <tangyouling@kylinos.cn>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <loongarch@lists.linux.dev>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-riscv@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<kexec@lists.infradead.org>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-11-ruanjinjie@huawei.com> <ayP7xut2AUUv3AJg@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <ayP7xut2AUUv3AJg@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Hi Catalin,

在 2026/12/17 23:12, Catalin Marinas 写道:
> On Fri, Nov 27, 2026 at 06:09:24PM +0800, Jinjie Ruan wrote:
>> diff --git a/arch/arm64/kernel/kexec_image.c b/arch/arm64/kernel/kexec_image.c
>> index a2a7c283b331..1cbb3c73c6e9 100644
>> --- a/arch/arm64/kernel/kexec_image.c
>> +++ b/arch/arm64/kernel/kexec_image.c
>> @@ -109,11 +109,15 @@ static void *image_load(struct kimage *image,
>>  			break;
>>  
>>  		/*
>> -		 * We couldn't find space for the other segments; erase the
>> -		 * kernel segment and try the next available hole.
>> +		 * kexec_alloc_contig() ignores buf_min and always returns
>> +		 * CMA memory, so disable it and keep buf_min.
>>  		 */
> 
> As per Mike's point, maybe something like:
> 
> 		/*
> 		 * kexec_alloc_contig() ignores buf_min, so a retry could get
> 		 * the same CMA block again. Disable CMA for the rest of this
> 		 * load and search from the current buf_min.
> 		 */

Thanks for the review, the comment looks more clear.

> 
>> -		image->nr_segments -= 1;
>> -		kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
>> +		if (image->segment_cma[kernel_segment_number])
>> +			image->no_cma = true;
>> +		else
>> +			kbuf.buf_min = kernel_segment->mem + kernel_segment->memsz;
>> +
>> +		kexec_rollback_segments(image, kernel_segment_number);
>>  		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> 
> I don't have a better idea, so:
> 
> Acked-by: Catalin Marinas <catalin.marinas@arm.com>

