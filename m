Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998352;
	b=0o6jUoZxPp5OKTKIUopmfE8O9fAD0S3w907SNCJIWNcea0zccDswSq5ECso1tAZ126lp
	 llJwjnn51tD7KsvZnTXRzfwD9CKVi8UkWTBgjHYyfarlYFsKTlKZlLwJtkkz3H5OoCdIN
	 TVkzU63HoOEmSQI1wK69KHOn9yL2JsdfcL2vfwzKbH4DAFlDJtcSPRrRVgDd78XAv0qf6
	 dILGYI78UtBFpgVzZC7Q1VNdQUhaVUXvoI32Vf/4vuZKmxSDvY+yPFC7aMYGb/NhZSxsH
	 /H5FCQ8CkQS+4ItIatWSsWKodqMpwzzddCbwvXaCpsF42IrHSqzyXLZtfZ38zibcTLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998352;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JEXrh9i9wspnESxWO7FBtapSviXWA3K0n1kTgB7m7uI=;
	b=LO/tk/L/Nzqbs1dNeh22ETK4S7kxZ7SH2EDD24x9R079boJqrgKKy1+1exQq4Jmk3BSU
	 1WulH6wEA+h1uwCrJe+FTutLLmopMJqhuZR5UumzHxy7MHW0TrfiOflglJXq0UvnC59t2
	 EKUAZKh8zVD8wpFk+/M43NOaMcVKtNgnTd8nDPLPck5x1dC8wW+PsKgRwY4o3FVQViaHs
	 B4cEhEYzR0h5zwC9mbe+2Trk167QI9bYMxb69rKzux9pLpet17KhDxLnvowbvBX4p69J7
	 a8t2RxbnELi6ea0ILvWnOdsReYaeFgCEoV1ZIbszLgY4duFd2EGNxmpl3b6tnyoyWAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzWg0cq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF75E606A331
	for <loongarch@lists.linux.dev>; Mon, 30 Nov 2026 00:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzWg0cq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87E781F008A0
	for <loongarch@lists.linux.dev>; Mon, 30 Nov 2026 00:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998352;
	bh=JEXrh9i9wspnESxWO7FBtapSviXWA3K0n1kTgB7m7uI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EzWg0cq5sp/P3kMxWfFFZ4iI+lus3CS3b45qYVwPYcd9jEWxG8K6sAQF6gb/Qe5Ra
	 v+2wOG7xBKouBkfsMISMeYwnHrecqG3amwBo3qBMUde4XBnPcmptxrph+jl97Tk8S8
	 J5JUuXbj+ZKJetah9hiC2P7A6iTBkmXZFFUe4BugN4Z6IZPKT+ePSAml0ew6ECHmIt
	 FS91w1B8Ey0B/nGWUUJFKagxrPE7o6dRBbydl5uyKcVZaywiA+RTp0YTxQrdYcxfXF
	 G7H02H2+ifBOxTYrS0JFTtL4cRzzLE2Z7njfOIk7ilagd3wqcmamGqadYWpki/u5to
	 r2sbtTMectiEA==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c1479a959aso7615928e87.2
        for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 16:25:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFYhfEkR4vUCI8Y1OjI9G0RdfPTzdD8dG8JfSOhdev+eIsLKVARqJx/3fv+8KMvI544QAykFsP/qrA=@lists.linux.dev
X-Gm-Message-State: APuU4Z934JW9plZHvkEMS4ggWUFpZumUODYR8oz7YA/zjmSIi0I6FQot
	9+ZckixlfHb3LzdxCavn9sSBwJTyBr6K4QzyK1G2bmSsdYYnY08PexxPoAT1mfLkZalbAJj/wKt
	O5QrQADovTJnzVg1DOXwK3w2gpHuCb4I=
X-Received: by 2002:ac2:4f0e:0:b0:5c3:282d:4ee9 with SMTP id
 2adb3069b0e04-5c3282d4f55mr5429579e87.48.1795998349836; Sun, 29 Nov 2026
 16:25:49 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
In-Reply-To: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:25:36 +0100
X-Gmail-Original-Message-ID: <CAD++jLmT-D8gbeJM+w+s6=MYuYnHN1pF7t0Osbwn4nxM_Y1CBQ@mail.gmail.com>
X-Gm-Features: Aa3M54ozV4kMo1J7VtYrlzDggA1CUr1VdoqjrnoVzCJUDm0WakBPQGzWS0HfFNw
Message-ID: <CAD++jLmT-D8gbeJM+w+s6=MYuYnHN1pF7t0Osbwn4nxM_Y1CBQ@mail.gmail.com>
Subject: Re: [PATCH] irqchip: Convert chained handlers to guard_chained_irq()
To: Peng Fan <peng.fan@linux.dev>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrew Lunn <andrew@lunn.ch>, 
	Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Benjamin Herrenschmidt <benh@kernel.crashing.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Tan Siewert <tan.siewert@9elements.com>, Eddie James <eajames@linux.ibm.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Caleb James DeLisle <cjd@cjdns.fr>, 
	Marc Zyngier <maz@kernel.org>, Miodrag Dinic <miodrag.dinic@mips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Herve Codina <herve.codina@bootlin.com>, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, Anup Patel <anup@brainfault.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Samuel Holland <samuel.holland@sifive.com>, 
	Qin Jian <qinjian@cqplus1.com>, Changhuang Liang <changhuang.liang@starfivetech.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, Nishanth Menon <nm@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Michal Simek <michal.simek@amd.com>, Anirudha Sarangi <anirudha.sarangi@amd.com>, 
	Tushar Nimkar <tushar.nimkar@amd.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-i2c@vger.kernel.org, openbmc@lists.ozlabs.org, 
	linux-aspeed@lists.ozlabs.org, linux-rpi-kernel@lists.infradead.org, 
	linux-mips@vger.kernel.org, imx@lists.linux.dev, loongarch@lists.linux.dev, 
	linux-riscv@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, git@amd.com, linux-arm-msm@vger.kernel.org, 
	Peng Fan <peng.fan@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 14, 2026 at 4:06=E2=80=AFPM Peng Fan <peng.fan@linux.dev> wrote=
:

> From: Peng Fan <peng.fan@nxp.com>
>
> Use the scope-based guard_chained_irq() helper in all chained handlers
> under drivers/irqchip/ so that chained_irq_exit() is always invoked when
> the handler returns. Handlers that duplicated the exit call on an error
> path or jumped to a common exit label simply return now and rely on the
> guard.
>
> No functional changes.
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>

Nice.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
