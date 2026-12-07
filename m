Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608062;
	b=C3hncGDgrogV30tQJzEdVvwFGU2qoDVgkUuzRCkU+0xJd2o6SDynRQBc7UXUKpu15QIu
	 vj41VA7FWR8x8dPVWUyX0m+PWyVJ6Flp1/ye0vPvUTa24UJigTBF9eVe2diWyiZhDyC9e
	 fx6+hWO3QiZ+MhWlVao2PaPk2vU3Lt16eVWBF3RrGT736CMkJNhi+G73AUS9f+OqoPLxq
	 4XAJKHuovRl+BeOL0hs5DlV53tvOpEByzlPXopJ75X+BslcPDGThtxci0XLYZk82pR6wT
	 QXe3Hh7YeoVtC7uB0lxHphP5nigQC/xQUlx7ON/yftNyCzIKXvtKDBf2VNhaBFpJsSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608062;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=ZmWJLgKnQ1mKHW/PKT+Ox7JC4I2AVxdc+WdaWYARqk4=;
	b=W9qXJkCa7RIO02GFgHOgGh0U/wzkxWgqZ4tR98IWnweoGGy5psnPA8D6YwuY3OUxQu5F
	 vyHMF73dAQvVlc6TPOKgnkfPyEk34gnNexVbHUDQrQN3T0nzzsn+jdTC9chuzTdQkpFWZ
	 N5Ydxr8lcw1TdrkPWcOMV27yMalmrAUGnhg/Uizm+j96wK/afiDa1ntg7L2BaKliAj0bh
	 z/IJrW054OMBzZ6YVPClCxjvgeh4OUZj+A6ltLSmbrz3p0Ewu+vyDGo4TfuRbTusya5op
	 UWv5ZhOxO1HDCzgzYYKjYnQ5KpJysqkFTcVLXJfzYie6ujhntrULVQ0tIG2tj03me5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F869606A31F
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 01:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F869606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.69.66])
	by gateway (Coremail) with SMTP id _____8Bx69E1EBZrkEQmAA--.1171S3;
	Mon, 07 Dec 2026 09:47:33 +0800 (CST)
Received: from kernelserver (unknown [223.64.69.66])
	by front1 (Coremail) with SMTP id qMiowJCxPs8xEBZrphU6AA--.47732S2;
	Mon, 07 Dec 2026 09:47:31 +0800 (CST)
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
Subject: [PATCH v3 0/5] spi: loongson: SPI-IO driver for Loongson-2K0300
Date: Mon,  7 Dec 2026 09:47:18 +0800
Message-ID: <cover.1796607746.git.zhoubinbin@loongson.cn>
X-Mailer: git-send-email 2.52.0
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
X-CM-TRANSID:qMiowJCxPs8xEBZrphU6AA--.47732S2
X-CM-SenderInfo: p2kr3uplqex0o6or00hjvr0hdfq/1tbiAgEOCGsU0oEIMgAAsT
X-Coremail-Antispam: 1Uk129KBj93XoWxCFWxKw48Xw1xAr47ZF48KrX_yoWrXw4Upa
	yrWwsIkr4ktrWIyrs3GrW0vF4rZ34fGw17GrW0yw48Zrs8Cw1jqFyUtas0vF47Cr92qa4j
	vFZ5Cr15Way5urXCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4j6r4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0UMc
	02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAF
	wI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxAIw28IcxkI7V
	AKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCj
	r7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6x
	IIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAI
	w20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x
	0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxU25EfUUUUU

Hi all:

This series adds Device Tree bindings and a new platform driver for the
Loongson SPI-IO controller found on Loongson-2K0300 (SPI2/SPI3), along
with the DT compatible update for the legacy SPI0/SPI1 flash controllers.

Unlike SPI0/SPI1 which use the legacy Loongson SPI IP block, SPI2 and
SPI3 on Loongson-2K0300 integrate a separate SPI-IO controller IP with
enhanced register definitions and capabilities. The new driver supports
8/16/32-bit word sizes, SPI modes 0-3, LSB-first transfers, hardware
chip-select, interrupt-driven FIFO batches, and optional full-duplex DMA
transfers with automatic fallback to interrupt mode.

Test results
  SPI NOR flash on SPI2, spi-max-frequency = 28000000:
  DMA:
    read:  ~3.1 MB/s
    write: ~401 kB/s
  Intterupt:
    read:  ~750 KB/s
    write: ~300 kB/s

Thanks.
Binbin

========
V3:

Issues from sashiko.
Patch (1/5):
- Update commit message preserving DTS ABI compatibility with the optional
  interrupts property.

Patch (3/5):
- Track divider via `priv->brint` instead of `priv->hz` and initialize default
  clock rate in probe.
- Preserve CS level across `cfg_write()` by toggling `SSREV` in lockstep with
  `SPE`, and keep CS deasserted (`SSREV`) in `reginit()`.
- Program first batch (`TSIZE`) before unmasking IRQs and call
  `synchronize_irq()` on timeout to prevent race conditions.
- Add `LOONGSON_SPI_IO_SR1_CLEAR_MASK` macro.

Patch 4/5:
- Rely directly on `ctrl->dma_tx`/`ctrl->dma_rx` and `xfer->tx_sg_mapped` /
  `xfer->rx_sg_mapped` instead of redundant private fields.
- Delegate DMA setup failure fallback to the SPI core via
  `SPI_TRANS_FAIL_NO_START` and `-EAGAIN` instead of calling PIO directly on
  DMA-mapped buffers.
- Add RX DMA completion callback (`dma_rx_completion`) to wait for FIFO drain
  on success before terminating DMA channels.
- Split DMA-capable messages at the 16-bit TSIZE ceiling (`MAX_FRAMES * 4`)
  instead of 64 KiB, and program the first chunk before unmasking IRQs.

Link to v2:
https://lore.kernel.org/all/cover.1796005812.git.zhoubinbin@loongson.cn/

V2:
Issues from sashiko.

Patch (2/5):
  - Add Acked-vy tag from Conor, thanks.
Patch (3/5):
  - Drop SPI_3WIRE support;
  - Add optimize_message()/prepare_message()/unprepare_message() callbacks;
  - Split transfer_one() into setup_transfer()/transfer_one_irq()/
    transfer_one_dma(), and share the idle restore via reset_state()
    between handle_err() and unprepare_message().
  - Enable the OVR/UDR/CRC/MODF interrupts (new IER_ERR_MASK); in the IRQ
    handler clear the W1C status first and ignore errors while idle.
  - Use DIV64_U64_ROUND_UP() for the timeout math (fixes 32-bit builds) and
    derive max/min_speed_hz from the CFG2_BRINT limits.
  - Request the IRQ without IRQF_SHARED, use a fixed "loongson-spi-io" name,
    and initialize the controller before requesting the IRQ.
Patch (4/5):
  - Tighten can_dma(): require both tx_buf and rx_buf, non-zero length,
    4-byte aligned length and buffers.
  - Return PTR_ERR()/-ENOMEM on dmaengine_prep_slave_sg() failure instead of a
    fixed -EINVAL, so the fallback to interrupt mode is taken correctly.

Link to V1:
https://lore.kernel.org/all/cover.1795425389.git.zhoubinbin@loongson.cn/

Binbin Zhou (5):
  spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi
    compatible
  spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi-io
    compatible
  spi: loongson: Add SPI-IO interrupt-driven driver
  spi: loongson: Add DMA support to SPI-IO driver
  MAINTAINERS: Add myself as Loongson SPI maintainer

 .../bindings/spi/loongson,ls2k-spi.yaml       |   45 +
 MAINTAINERS                                   |    2 +
 drivers/spi/Kconfig                           |   16 +
 drivers/spi/Makefile                          |    1 +
 drivers/spi/spi-loongson-io.c                 | 1308 +++++++++++++++++
 5 files changed, 1372 insertions(+)
 create mode 100644 drivers/spi/spi-loongson-io.c


base-commit: 0652ebc58c33f1d35a90ea607bbfbf2a0b6f2c40
-- 
2.52.0

