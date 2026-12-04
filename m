Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353356;
	b=oYg/T/oXSgZKaThjhZURthJZy9M2FWPKrznQtZg93v0TUFsHFMhgUy+7N1UmBa5PQUS5
	 IT3qiYza/OUlglcwZ0Rbewjv9f8jIAD+6qxVOUWMn6XUboX2FB2bvNG8rblmb3j2LW0dl
	 YieVUqvn75Yqr2ek1V2w5uucP9epPgo0Tl2xd3lCQBjFZ84fcSKkZXpmQkPdaWbFb9JO6
	 /3T0eTtmsnYN/pB8hGndE0atbdiu+viAA5vgk8TkrSspl2lcPehKBqaaAfdW2Zrki6dY2
	 QHgbyAJl8I/oTTVzRJhn8/T5euTO48Dtsp17QnlQQi4vZGQJhEOtWo0OiRzZ7kuIliA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353356;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:Content-Language:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=pqhLhMfzl2okUd2HzPdUGrdQq5BQiT40KIZB4KeTJA8=;
	b=4YUsdOEVNZWD5/crcnX1Wim6j10PTFsRkXViGBu9RxJosojTxR5FjWEEKOJ91NR9XMxW
	 8kU+xg7HLY5zoDsQR8OpixmAZuf+CtMB0DtRBvyFa8Le/6uW0iDn1WaVXKqOqetdWTWPC
	 FWeR/VBSYJwt1bTXEg24og/n2MtaHHzm+CDT5keDvma17nrk57hpkbaqVwIIEquBNFqvj
	 x1We+6w98YLWQb1Ipn1IO2gBe0VVOJg7y/5BvCqt5VUdQZj90esX1uoyhme4fqAwt7u7q
	 t3v58QiG8gCxKdJTILyB1ZYmU/iIRWJFdm4k05ixA3W9TyEdOU6WQr7bUbwr72hHShg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9A3B60A260B
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 03:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A3B60A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [111.9.175.10])
	by gateway (Coremail) with SMTP id _____8DxFbVILRJrhpslAA--.11877S3;
	Fri, 04 Dec 2026 11:02:32 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.9.175.10])
	by front1 (Coremail) with SMTP id qMiowJAx3c47LRJrQVk5AA--.47110S2;
	Fri, 04 Dec 2026 11:02:22 +0800 (CST)
Subject: Re: [PATCH] LoongArch: cleanup dead static ftrace files
To: Julian Braha <julianbraha@gmail.com>
Cc: chenhuacai@kernel.org, kernel@xen0n.name, rostedt@goodmis.org,
 mhiramat@kernel.org, mark.rutland@arm.com, guodongtai@kylinos.cn,
 lianyangyang@kylinos.cn, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
References: <20261203193302.2572186-1-julianbraha@gmail.com>
From: Jinyang He <hejinyang@loongson.cn>
Message-ID: <ff9ace82-1f22-a493-1a39-ef357f90d357@loongson.cn>
Date: Fri, 4 Dec 2026 11:02:19 +0800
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
In-Reply-To: <20261203193302.2572186-1-julianbraha@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-CM-TRANSID:qMiowJAx3c47LRJrQVk5AA--.47110S2
X-CM-SenderInfo: pkhmx0p1dqwqxorr0wxvrqhubq/
X-Coremail-Antispam: 1Uk129KBj9xXoWrZry3uF1xtF1fJw4kJw4DZFc_yoWDtrg_XF
	97G3WxGr48Ca97Grn0qr1rJw1UX3WqqFnYv3WUJr4kXFnxJrsxXr4DXan8Z3s0qF4kWr45
	ArZ5Gw1DZw1jyosvyTuYvTs0mTUanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUbq8YFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_Jrv_JF1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WUJVW8JwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr1j6F4UJwAaw2AFwI0_Jrv_JF1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_
	Jw1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CYjI0SjxkI62AI1cAE67vIY487MxkF7I0En4kS14v26r126r1DMxAIw28IcxkI7VAKI48J
	MxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1Y6r17MI8I3I0E5I8CrVAFwI
	0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y
	0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxV
	WUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1l
	IxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUcpBTUUUUU

On 2026-12-04 03:33, Julian Braha wrote:
> Linux v6.17 removed static ftrace for architectures that support dynamic
> ftrace in commit 9b4d5d330fcd ("ftrace: Make DYNAMIC_FTRACE always enabled
> for architectures that support it"). Now, the DYNAMIC_FTRACE config option
> can not be disabled when FUNCTION_TRACER=y, which makes ftrace.c and
> mcount.S dead code.
>
> Let's remove these dead files, and their impossible Makefile branch.
>
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>   arch/loongarch/kernel/Makefile |   9 +--
>   arch/loongarch/kernel/ftrace.c |  73 ------------------------
>   arch/loongarch/kernel/mcount.S | 101 ---------------------------------
>   3 files changed, 2 insertions(+), 181 deletions(-)
>   delete mode 100644 arch/loongarch/kernel/ftrace.c
>   delete mode 100644 arch/loongarch/kernel/mcount.S
Hi, Julian,

Thanks for the cleanup. The dead #ifndef CONFIG_DYNAMIC_FTRACE branch in
arch/loongarch/include/asm/ftrace.h is still there. Others look good to me.

Jinyang

