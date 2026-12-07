Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608081;
	b=zr1SQ/pzd5Wqget1BRnViWsLcjM42b4YG90NY5iOhx5fReD/yabkt94yNkk+Aoi2Jnip
	 83ycFOBe7uxzImLy9BWWWbjF3JgD0DimDkOHeCqOz1pczLkYOtxDYaZnwG4hE9Ijh56a2
	 mESe9yIBjnXSlAdAugLGw6DYy85ciO4lWqx6Efa8VfkC7RvtgM5F4z52NmMKWykvupbng
	 dWgWbpeVMPEqnsvb9Mjh+gG6GFNDwvvkjeeurousvg35kOi/pdzcBCTtsIWTFWN5Zy5D4
	 AGOj3OK46ZpQk8KB3ZwJujz4Lsth0z+UCwUJo2c0VBLE3hrukEQGCkOz6rTsNH3ixZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608081;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=wFu1+30K/x5hBausfhiB1YupwQu61FxUdUHHu26FscA=;
	b=actZ5F4eA89snUx5NaqcWZY3w1iFw32yWJ/FF4+3A+QPGKX8nLSIfrHJZbwSbkqpDIHv
	 nKa3FHu/xLAmEbBgHGmYv+kIBC1RqyFTtYqQY/tCAVIy9yTllgrlSNDdXFsBUaaXrT4qU
	 6TPYk6w+G0cUpmOYm0YROh2hJfUnvpg8eVPGRMbp30pDgKGKTMZo9L6hxM2iPjXftx/SI
	 SCSI9unRL0lRuSacEZssprDYlQ//hsyNY5/CI42l8Bl/VOH+46mQVCexyNKz07buzVitt
	 gLM3AjS588Nov3SfLL/BB3R2vljqAl3+2Ry0kcAmXLl5MHon5lwwnz4IHb3VgSp24nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77D8C606A322
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 01:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D8C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.69.66])
	by gateway (Coremail) with SMTP id _____8DxTNBJEBZr6UQmAA--.978S3;
	Mon, 07 Dec 2026 09:47:53 +0800 (CST)
Received: from kernelserver (unknown [223.64.69.66])
	by front1 (Coremail) with SMTP id qMiowJDxxMxHEBZrvRU6AA--.21589S3;
	Mon, 07 Dec 2026 09:47:53 +0800 (CST)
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
Subject: [PATCH v3 5/5] MAINTAINERS: Add myself as Loongson SPI maintainer
Date: Mon,  7 Dec 2026 09:47:44 +0800
Message-ID: <1c3a0d69c9438b0318388f22730915cf15db4b73.1796607746.git.zhoubinbin@loongson.cn>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1796607746.git.zhoubinbin@loongson.cn>
References: <cover.1796607746.git.zhoubinbin@loongson.cn>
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
X-CM-TRANSID:qMiowJDxxMxHEBZrvRU6AA--.21589S3
X-CM-SenderInfo: p2kr3uplqex0o6or00hjvr0hdfq/1tbiAQEOCGsUwn4IuAAAs1
X-Coremail-Antispam: 1Uk129KBj9xXoW7Gr4UAw1Utw1rKFy8Ar47GFX_yoW3Jwc_C3
	WxJa1xWr1kAF17C3y0vFs2vFyaqayfC3Wfu3ZFqwnFya4Dt3s8tryq9asFk3WfCrZ8uFnx
	ua1xGryxur4xZosvyTuYvTs0mTUanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUb2xYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE
	14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVW5JVW7JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU2F4iUUUUU

Add myself as a maintainer for the Loongson SPI driver. I have been
working on the Loongson SPI and SPI IO controller drivers and would
like to help review and maintain them.

Signed-off-by: Binbin Zhou <zhoubinbin@loongson.cn>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ce35bd7b05c2..cad33e3b8faf 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15734,6 +15734,7 @@ F:	include/dt-bindings/clock/loongson,ls2k-clk.h
 
 LOONGSON SPI DRIVER
 M:	Yinbo Zhu <zhuyinbo@loongson.cn>
+M:	Binbin Zhou <zhoubinbin@loongson.cn>
 L:	linux-spi@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
-- 
2.52.0

