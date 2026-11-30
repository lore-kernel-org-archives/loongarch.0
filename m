Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006018;
	b=PWp3BpJlqnuaq9anAPG1Gu5dTYeasjHT4itQaf1rI7q114iHvQ7Q9N2pk+OPAzcpVXge
	 g0yhaSGJWLsf8ERe/f8ZH0yFQP5CUt7BU/khvXb95lcms8QOMHIMj0MLnbLlTS5cFXtOh
	 U9igHyF8YH6Q3DGOUXiKFf/uPVZiXBZSGXks2SYQd02GsIv1qL731Y73PvPqZQ4taSMqH
	 cT2A/CM53coKFE3IpBzOhBIX33SfvqbmPk+bTC4vdZPfUcjgxibDISTVVeIV73kIxVm/T
	 p0LnL+/J41IzUMLhgE+QP2ZYeJofaeqNgLD+/OoYGbIVQ9ozq8J/gLsnZqmvOnEV35g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006018;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=o4jSlu9LPwepl/zf0gdbtY14bS1V1GINEdA2sNFEfDU=;
	b=oOZqoJGUtYEaXZuMChrDsaCqKLkC5bmbbLz/7jp5ALNTtoN8FL0/r+yWuYB/crEELJ6/
	 8iRFB4ydL5volQETAQaxnBYjxXP5Lb4F+GOyAuqY8/G/B8qaLIldohaApc3Ix9tN58Pbi
	 CxEK2QXRP3L0kkGBITwHUX9xw7DDWbO7OBrDpDaHpTKmw82qTRsP7ToRZXb8IZ6FBTett
	 u6t4jYsJ4gZ/ogkFXXtxdVB0GjhH5owfwNAGlMrx+PHflAyQW0n0zuxW/5xKxzCBBKasZ
	 1SDbIZY1PXh4mu02w1AVVXJPcsfnbMVmqloougLNsntDZrZwPQAtx/92mb5c5Q4UUWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EC6A606A33D
	for <loongarch@lists.linux.dev>; Mon, 30 Nov 2026 02:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC6A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.69.66])
	by gateway (Coremail) with SMTP id _____8AxX9N34AxrMCEkAA--.36307S3;
	Mon, 30 Nov 2026 10:33:27 +0800 (CST)
Received: from kernelserver (unknown [223.64.69.66])
	by front1 (Coremail) with SMTP id qMiowJBx5cxz4AxrOSk4AA--.18519S3;
	Mon, 30 Nov 2026 10:33:27 +0800 (CST)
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
Subject: [PATCH v2 1/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi compatible
Date: Mon, 30 Nov 2026 10:33:00 +0800
Message-ID: <2e9e45a031c4b65e36756cfdf0e575b46ccb34ea.1796005812.git.zhoubinbin@loongson.cn>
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
X-CM-TRANSID:qMiowJBx5cxz4AxrOSk4AA--.18519S3
X-CM-SenderInfo: p2kr3uplqex0o6or00hjvr0hdfq/1tbiAQEHCGsM2X0AbQAAsh
X-Coremail-Antispam: 1Uk129KBj93XoWrZFW7AFWrZryDArW8GFW3urX_yoW8Jr1DpF
	ZxCw4xGF48tF17u3s8Ja48Ca13Zr93Z3ZrWFZFyr17Ga98t3yYqr13K3Z0qa13CF4xXFyU
	uF97Kr45Ga40krcCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r126r13M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2Ij64
	vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8G
	jcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2I
	x0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK
	8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I
	0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jjpB-UUUUU=

The SPI flash controller on Loongson-2K0300 shares the same register
layout and functionality as the one on Loongson-2K1000. Add a dedicated
compatible string `loongson,ls2k0300-spi` with
`loongson,ls2k1000-spi` as fallback to allow proper DT binding.

Also add an optional interrupts property, now that the driver supports
interrupt-driven transfers in addition to polling.

Signed-off-by: Binbin Zhou <zhoubinbin@loongson.cn>
---
 Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml b/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
index de9d32feadf5..8a36dbece788 100644
--- a/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
@@ -19,6 +19,7 @@ properties:
           - loongson,ls2k1000-spi
       - items:
           - enum:
+              - loongson,ls2k0300-spi
               - loongson,ls2k0500-spi
           - const: loongson,ls2k1000-spi
 
@@ -28,6 +29,9 @@ properties:
   clocks:
     maxItems: 1
 
+  interrupts:
+    maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.52.0

