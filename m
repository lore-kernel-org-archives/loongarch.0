Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564787;
	b=J9Txs52nVIqYr9jj9QdosuBzTvOg5y4gTyYLsoxDe4tnZK+8JDW564nJgQsMr5TA4knO
	 +u80BeQgGLXnnHFtI1aOfIN/WByzPpRuCJ9CCxkKIgsFNRbkoSHlMXxZ0PcyBo/syw8wL
	 oE4aZxgwdRzoCsv8wr99ZULykWG5eUy/HogflxRJrHNhNaXbaJVM9ns5XY78d2wpUjmL8
	 lZ4pKn9Ztgbh1l6wsk4EjpCfjXsFN6zVTr2EEy2zXYsdCr/sT/M4fWnjOARLsqRQ1F3Pz
	 U6KbF91/jzn3AOmBtJBwvukV7d40bu5I9YqJeDU1ujUxTlxMJXlOTeenh98z/HAU/lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564787;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=q4IZ928we4/paX0QjeHXo/0lgHLHY5uKZ8R2VEr7vl0=;
	b=IbbK1jb/wfnc/0g9yZGPmP+Tnk0xB15DpwaZPNftM0GInbp+YUp0vxWbyGdQ0tEI3n78
	 J1KR8CZpyA4fdRjDgtRq5Or1NFzM9POA/agPe7WM+J+Ck1+SK3Qo73EXxEGwlRBwyYUu9
	 c/vDK9D1e5i6o/Rxv72sNvaJ/66zz65mzaCC8l91xN9EDUInAqVKW/yPZDUYkRyfG8AU+
	 FLsnogSjRKE26WcPqij3exOeMwTyu6PiXAy6tEwLZNK4CYPBuEK5BfXi8Leaq8EN209eZ
	 8oV+BiHLKN3UIGrboJbFZuhdYVsmsOFRotFaewUfYzOPXiaEIWg5x2tpAoEIhPHMr8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA242606A31D
	for <loongarch@lists.linux.dev>; Fri, 18 Dec 2026 03:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA242606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxbdBpqSRrGtEpAA--.9167S3;
	Fri, 18 Dec 2026 11:32:57 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxRs1mqSRrypE+AA--.43884S2;
	Fri, 18 Dec 2026 11:32:55 +0800 (CST)
Subject: Re: [PATCH v4 3/6] LoongArch: BPF: Add support for exceptions
To: Huacai Chen <chenhuacai@kernel.org>, Nathan Chancellor <nathan@kernel.org>
Cc: dongtai.guo@linux.dev, hengqi.chen@gmail.com, guodongtai@kylinos.cn,
 bpf@vger.kernel.org, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org, ast@kernel.org, memxor@gmail.com
References: <20261201095106.468000-1-dongtai.guo@linux.dev>
 <20261201095106.468000-4-dongtai.guo@linux.dev>
 <20261217190121.GA603259@ax162>
 <CAAhV-H4rHKRxs935GRRw340GLh4QZRH=AZA5US8DDHVYiAEDbA@mail.gmail.com>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <a03be6df-7083-a993-9785-8ff613ddefdf@loongson.cn>
Date: Fri, 18 Dec 2026 11:32:54 +0800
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
In-Reply-To: <CAAhV-H4rHKRxs935GRRw340GLh4QZRH=AZA5US8DDHVYiAEDbA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJDxRs1mqSRrypE+AA--.43884S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj9xXoW7Jr1DGr4rKF13ArWruFyfAFc_yoWfCrb_Gr
	43CryxGw1UWrWUCa4vg3Wjv34DKa43Z3WUtrWktr9rZ3s8JFWkCFsrua47X34rWFyxArsa
	kwnFqayrAry2vosvyTuYvTs0mTUanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUbDkYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_Jrv_JF1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY1x0267AKxVW8
	JVW8Jr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2
	x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17
	McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7
	I2V7IY0VAS07AlzVAYIcxG8wCY1x0262kKe7AKxVWUAVWUtwCF04k20xvY0x0EwIxGrwCF
	x2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r
	1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij
	64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr
	0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF
	0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8m9aDUUUUU==

On 12/18/26 10:37 AM, Huacai Chen wrote:
> On Fri, Dec 18, 2026 at 3:01 AM Nathan Chancellor <nathan@kernel.org> wrote:
>>
>> Hi Huacai,
>>
>> + bpf folks from 0af9879da4c0 as an FYI

...

>> I think this change as commit 051542e6c760 ("LoongArch: BPF: Add support
>> for exceptions") in -next should be dropped/reverted, as it conflicts
>> with commit 0af9879da4c0 ("bpf: Remove the stack walk of bpf_throw()"),
>> which appears to make this patch unnecessary?
> Hi, Tiezhu and George,
> 
> What's your opinion? If there are no objections I will drop this patch.

Agreed, this patch should be dropped,
because bpf_jit_supports_exceptions()
has been removed in commit 0af9879da4c0
("bpf: Remove the stack walk of bpf_throw()").

Note that the remaining patches in this series
(especially patches 4-6) may need a minor rebase
or context adjustment after dropping patch 3.

Thanks,
Tiezhu

