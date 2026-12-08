Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698765;
	b=4Db9MfsBeZ1DjBPd0ZCLHUwTaW8trZtRXT4nwY5CPWbxGdUa2r73BvmfLPUXZ7ABCYWA
	 pBvVSvMTk/W5gADfvieycsrjfR9iC8NLswk9Ew35O65T7NBxS+g/NQUFuND6AxRTCKhSz
	 AsaYL8mBiENt6s0FY2DW4q19/3e3a83fazNR5b7Am5WMe78vgBDyHThxsQt4NVGB9jZca
	 bmVSDJYo4AXQ/va3TRcY1XxQJ4OjlW64E6ej8aaynl9PN0qQdS0VW1pzZMWx65YRhTee3
	 y0Gh7kB4W4j+29prtO0FslDmUmikzT6KR39GwT20nj7B1/LnpMNQNYAQbHZ7D5twW+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
	b=flhuEuzC0aNZD6LwDPUowAqIHfj/ktGjCafS+qW+U/d5EZ8+cdSAQ2oGQAg/M9XmvHMD
	 722fTsh5Tcl0bmUEnjk4RiN20ltlIB+5iVoYJFiB4J3zAE7L322DrxcN1+nIMtaEyk+Wq
	 W2rGa+zLR4rCPl1Ru3dRsRIM3CXqZ3DB+yC24CqTH3nKMNQTRbNUMkDXB1A5UhDiChKWn
	 ueP/vKRbFVswZr7OpsKt3PDu+mVEjnPa2YX39WQ8FLXORb4WiLfKkQlTVuEBBdrd+Rbxw
	 NP3qoZcik9EBi32nRRFGl7qRLXrqgdZYQBQhYGczpBXb10MFRpdaqF4koc3EwKo5oxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scaewkvy;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B15606A330
	for <loongarch@lists.linux.dev>; Tue,  8 Dec 2026 02:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B15606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scaewkvy
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b40283c001so1138207a91.0
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 18:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698764; x=1797303564; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
        b=scaewkvy8EtgHFiXoj8pPrtu+8cjfAr0pdcGUdKGaMOlKPp61UKtr8rpmss6aO+slI
         nmi0gMvV6aC+yXbRX+8FotmIoRu7ksREwBKh01sIKOIMXs3+49QRrKaJHLT9C8VCA+er
         2Q6NSVJbtBSHoSdorSVpHBH5F+XGrXuxBiQid1pEnWOtdtqOzvXvTYQNXuFQw3+qJopC
         GB89GydmWfzZbjhG/ZclP0lAYUpR8ki8Fn/RRw8e5Icw97jN8cU03GwqMQq1SgBqZwfr
         ipOJj/KhJVBtbVj9FCPhNT0FEd0FJpvEMGG1cJw2CNH+CALHJ96GblIy1wqG/Vc3fKdS
         VRhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698764; x=1797303564;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
        b=paA8MgLgHhftxa56MdWWthT3VPTXgUPY0eFQBmgvpibS7NcyRRxiPmUVF/kuGvUJ8h
         MUb5FkBOw8X852AsqYxQX5d9RqnF/VH6tEOsO2EEuKN9i3ZtDKSDL5gHYvBKAZGmA4KI
         AsHHTPUisq9TJnhXvjS4ICBMooZPrG47V5hXN9tl6ROX52vC1+YTMzBpZI9ZK6cUWKOn
         tp9OV9nZETva4CC2NZtgWV6A8fIwdfgZWbzBHw1bzNSU+MX7iEARfy8mVESipBBMoO5z
         fkVBsDcyGkmazV1yU0rjBXCX+xGlDDB7UGe0qnbJZ3oP1YMymD8xPFxSSpfal9ycOsXM
         YZ5A==
X-Forwarded-Encrypted: i=1; AL+hErEZq51XQOWIkJcIPk4egJ3sfjORYEk1wuczumO7XqALgx/dvyEc7cOd5OiJcnkXeqyLRAYJKKQo7Pk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFCl6J3Qr5D0Xvj6XLd7U1PKkajePTkiTkOgP3WMPokcGnHCO7d
	usz5hzLvzTc8PZ90IPPaJGhulzTpV8bxDzHwueizxYqghDe4ruYSd/Ci
X-Gm-Gg: AZFdTZea6ezkeVJ37P+PS7VDy1Obtm6Mqr/6qqSBCJ/pzpWkkmSvMZ0tLm713TW5VQb
	GtHBSZn2sQ6YT7xE4R/wBoaAUmGHHYbdctSKHs46y2wKbq5BCJbRKjqKlGfv4DeqFvj1psiWnyY
	jcHSh/SL/tMq+GTRpPquIRg/hlE/7PPk6zrTXmIZKLC8P91oLED+oos3+/VXhLV7+mSG+sZW4EK
	wwGBNXPbF20YQgV0tpAj5P9bv2ELxG2PQzYTDNcsdSFcouRaUGfAdvrX2Mpk+QbcTmO82WNt4w8
	x5LZIH5Gchp2nD5oH36uLj++z1M9bfqksBGUH3PNq/PCrEZ3whxT1/Vh9DfnM0o18TKW1q1Sqhh
	z9ef0QZ0L9UARTUqPaH5Y87AKahM7Y3dXcWqBs3nvo6acheq7kBEE/zslk3J6oAydLoBzg6g1jP
	RwA2z/HoWP/vgbyP30HC+woUHRh85PXhyaQskAL680q54RWuTtM1f0kO30Gy2HSms+lGaDgPuGX
	hhEFclx4rG0BoMoLEmF3dk6a8DdgWQWLY5qqyvhZRoTeVrwNXzvXZy5BLiIUwB/s1td5mELlxLl
	G/A9/3W473F89mzk+vceUl79gMlhHiCLpFI=
X-Received: by 2002:a17:90b:4c4d:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b5e067c394mr11578076a91.60.1796698764040;
        Mon, 07 Dec 2026 18:59:24 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8cc85sm1760609a91.4.2026.12.07.18.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 18:59:23 -0800 (PST)
Message-ID: <06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>
Date: Tue, 8 Dec 2026 10:59:10 +0800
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
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
From: Wandun <chenwandun1@gmail.com>
To: robh@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
 ruanjinjie@huawei.com, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
 kexec@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 baoquan.he@linux.dev, rppt@kernel.org
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-8-chenwandun1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261208024932.2843062-8-chenwandun1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 10:49, Wandun Chen wrote:
> From: Wandun Chen <chenwandun@lixiang.com>
> 
> Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
> kdump can omit them from the vmcore.
> 
> The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
> or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
> ELF headers do not pay the cost of splitting memblock.memory entries
> at NODUMP boundaries.
> 
> Mark the regions from an early initcall, after iomem resource
> registration, KASAN initialization, and arm64 pKVM setup have
> completed. This addresses the boot-time issues reported in [1].
> 
> The main reason to use early_initcall() instead of any other initcalls
> is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
> to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
> which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
> as early as possible in the initcall sequence.

Hi Rob, Marek,

This patch was reworked since the version you reviewed: the marking
now runs from an early_initcall instead of unflatten_device_tree().
I dropped your Reviewed-by and Acked-by accordingly, could you take
another look when you get a chance?


Thanks,
Wandun

> 
> Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]
> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
> ---
>  drivers/of/of_reserved_mem.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
> index a5cd8c2fffc3..4c1ae270814e 100644
> --- a/drivers/of/of_reserved_mem.c
> +++ b/drivers/of/of_reserved_mem.c
> @@ -610,6 +610,35 @@ static void __init fdt_init_reserved_mem_node(unsigned long node, const char *un
>  	reserved_mem_count++;
>  }
>  
> +static int __init fdt_mark_reserve_mem_nodump(void)
> +{
> +	struct reserved_mem *rmem;
> +	int i;
> +
> +	if (!IS_ENABLED(CONFIG_CRASH_DUMP))
> +		return 0;
> +
> +	if (!IS_ENABLED(CONFIG_KEXEC_FILE) && !IS_ENABLED(CONFIG_CRASH_HOTPLUG))
> +		return 0;
> +
> +	if (reserved_mem_reserve_failed)
> +		return 0;
> +
> +	for (i = 0; i < reserved_mem_count; i++) {
> +		rmem = &reserved_mem[i];
> +		if (!rmem->size || rmem->dumpable)
> +			continue;
> +
> +		if (PFN_UP(rmem->base) >= PFN_DOWN(rmem->base + rmem->size))
> +			continue;
> +
> +		memblock_mark_nodump(rmem->base, rmem->size);
> +	}
> +
> +	return 0;
> +}
> +early_initcall(fdt_mark_reserve_mem_nodump);
> +
>  struct rmem_assigned_device {
>  	struct device *dev;
>  	struct reserved_mem *rmem;

