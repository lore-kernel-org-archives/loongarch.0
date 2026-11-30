Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006038;
	b=0lzR95uBT1G2KjIQ2EqdICQ8qOKYlnEGjnPtdiVx+7KFskGM/v8JytVO5KFWVhVyI2g+
	 HfPKdwiicXmN1V1SFzrj24bh/NXlc8jTUX7y9AUxXQusdbLgt0AUtLLdRMs/E9qBO4ELR
	 GXIOtOhQKFObKFYjtQK+JmeXbXk+zXWPD+rcFGgJubebvYdkP/r8hxDe9+pvUMGJStY/F
	 En818kg5Rft9d802bU4fdgpjad0cvuYVp+YPh54W5VVT+pYLyVqkjBbvLncWQCuJgRKbQ
	 +SGXZvQ9xRgo+PXU6nn/wAWnASJWuB61zHRj6xJIy2AQelT3sW0j1MP12rTwqFyEwJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006038;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=QYZRjnFM2gXm/Pmcv5FPYlj2zPmRuMjTa0ye+SYewPc=;
	b=mFXkps9GAal7PMptnyqtJSn83W0Ekb1TjvoKnQZ/WtCMGUH0FzD26GzNYzh885524hrc
	 ihlfQ6uZN7+rZ3Fg9ZfhhA2pL7ACqsgwJEKUYvACEJPyyL8H7gwjW1agrZo6Owd0K+TKD
	 j/E9aeawMTLW75zcV0kyK02l3y9CKEDbJHjUTZ/6DqSOZMLeG3Yp6xfaEdRgZv7nHDqC2
	 aA9dnAnAIBWZKho6PKInqQEdfe4QlvBA01X6sNLbuPWL2UFUP9Mh+B09FD+zPNDD8z0Ij
	 sy7XzjdbFmnSiwM79itcAc1MtPtRhUna46oWD1mF/qqo6ifb1y6fJsiutzDaHueWdnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D7B2606A31D
	for <loongarch@lists.linux.dev>; Mon, 30 Nov 2026 02:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D7B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.69.66])
	by gateway (Coremail) with SMTP id _____8BxrtKU4AxrfyEkAA--.36649S3;
	Mon, 30 Nov 2026 10:33:56 +0800 (CST)
Received: from kernelserver (unknown [223.64.69.66])
	by front1 (Coremail) with SMTP id qMiowJAxmM2S4AxrXyk4AA--.44194S3;
	Mon, 30 Nov 2026 10:33:55 +0800 (CST)
From: Binbin Zhou <zhoubinbin@loongson.cn>
To: Binbin Zhou <zhoubb.aaron@gmail.com>,
	Huacai Chen <chenhuacai@loongson.cn>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yinbo Zhu <zhuyinbo@loongson.cn>,
	Mark Brown <broonie@kernel.org>
Cc: Huacai Chen <chenhuacai@kernel.org>,
	Xuerui Wang <kernel@xen0n.name>,
	loongarch@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-spi@vger.kernel.org,
	Bingxiong Li <libingxiong@loongson.cn>,
	Binbin Zhou <zhoubinbin@loongson.cn>
Subject: [PATCH v2 5/5] MAINTAINERS: Add myself as Loongson SPI maintainer
Date: Mon, 30 Nov 2026 10:33:38 +0800
Message-ID: <cc4427b388c3c197bc3830acc96fb715852ae410.1796005812.git.zhoubinbin@loongson.cn>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1796005812.git.zhoubinbin@loongson.cn>
References: <cover.1796005812.git.zhoubinbin@loongson.cn>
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
X-CM-TRANSID:qMiowJAxmM2S4AxrXyk4AA--.44194S3
X-CM-SenderInfo: p2kr3uplqex0o6or00hjvr0hdfq/1tbiAQEHCGsM2X0AhgAAsK
X-Coremail-Antispam: 1Uk129KBj9xXoW7Gr4UAw1Utw1rKFy8Ar47GFX_yoW3Jwc_A3
	4xJa1xWr1kAF17C3yvvFZ2vFyaqa1xZ3WfC3ZFqwsrAa4kt3s8tryqk3ZrKa43CrZ8urnx
	ua1xGryxurWfZosvyTuYvTs0mTUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUbIAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_JF0_JFyl8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE
	14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7
	AKxVWUAVWUtwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02
	F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GF
	ylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW5JVW7JwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
	W8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU
	cCJPDUUUU

Add myself as a maintainer for the Loongson SPI driver. I have been
working on the Loongson SPI and SPI IO controller drivers and would
like to help review and maintain them.

Signed-off-by: Binbin Zhou <zhoubinbin@loongson.cn>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index fd12d7e68774..3acc7a7ebf72 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15732,6 +15732,7 @@ F:	include/dt-bindings/clock/loongson,ls2k-clk.h
 
 LOONGSON SPI DRIVER
 M:	Yinbo Zhu <zhuyinbo@loongson.cn>
+M:	Binbin Zhou <zhoubinbin@loongson.cn>
 L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
-- 
2.52.0

