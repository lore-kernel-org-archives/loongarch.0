Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795930958;
	b=mQFw/jnBvt9otZ/wfam09o+EhOv1mWn4zJWDJQoTyIIcTf7BmEnk6bm4P02oarF80L2C
	 V2CWBCBbFkHpBNLY8/D8fL6XZOAlUy6XP5vLU1eAiuXCmbXnt0ZJvfddU73Xo5mNUtbC5
	 U63kfQayGReMo01s7NdnHhaVRX4snlL3IFfZlD66hv9fAnV23IRxdKfsAj4AlVTsFcoBs
	 lBWAvf/abqnY9NVUqyxHfe6YaL3rlE/jqR2tL0WMfzqI3rtc2r9tpnkRu4Due5S5fCF9F
	 jm7OWrhgt1D54p4UbwrgieMEXnWlzS9eX34pJI+CqarEp2yMNOBCsHXelXuXXit5qMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930958;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=OmGj7K0oVkr/GAxn/bB3QLc8t4yy9pnIfqXEjxkqGmI=;
	b=u7RY4dRSVW2zNAhxz2VpIkgEvLYGMYSa/e9Ezi58Q5ywaU4O3CJ4iAbs0IvE+LH9qr5H
	 yheic16bJAyzE5jzps5tVapM4fmfndoWUpRB+KZmgtt74muSMQnVz0ZDakUhyccoEnavG
	 wxZlJno5QEuaKA5oH9DoDjoWIx7wuRBt11RFgGVB3AWYFdXx3JHmjSq2PnsrUUcri/3nk
	 t4eO9aaZuS/Idh8cfQai3aaplWnpf/0LhWHwwEMJ0uXslrwbaEgdk1d13yJM2aRFclJDi
	 JXOWuN9gZ74QPV7/K1r1OT7FXiHZbHn3X7yWR0kWlMIsuC7SF48QoeGEGfGrZfD7Y3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 620F7606A31C
	for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 05:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620F7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [112.96.228.60])
	by gateway (Coremail) with SMTP id _____8DxjdJIuwtrU+8jAA--.35857S3;
	Sun, 29 Nov 2026 13:42:33 +0800 (CST)
Received: from localhost.localdomain (unknown [112.96.228.60])
	by front1 (Coremail) with SMTP id qMiowJAx2c0+uwtrIAU4AA--.45364S2;
	Sun, 29 Nov 2026 13:42:31 +0800 (CST)
From: Hanlu Li <lihanlu@loongson.cn>
To: chenhuacai@kernel.org
Cc: kernel@xen0n.name,
	loongarch@lists.linux.dev
Subject: Re: [PATCH] LoongArch: Handle faults when saving and restoring FTOP
Date: Sun, 29 Nov 2026 13:42:23 +0800
Message-Id: <20261129054223.87070-1-lihanlu@loongson.cn>
In-Reply-To: <20261129034433.95323-1-lihanlu@loongson.cn>
References: <20261129034433.95323-1-lihanlu@loongson.cn>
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
X-CM-TRANSID:qMiowJAx2c0+uwtrIAU4AA--.45364S2
X-CM-SenderInfo: polkt0tox6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29K
	BjDU0xBIdaVrnRJUUUyCb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26c
	xKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vE
	j48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxV
	AFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAF
	wI0_Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv
	67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64
	vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8G
	jcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2I
	x0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK
	8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I
	0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07UNvtZUUUUU=

Hi Huacai,

Haoyu confirmed his preferred attribution after I posted v1. Please
include the following tag when applying the fix:

Reported-by: Haoyu Sun <shyliuli@aosc.io>

Thanks,
Hanlu

