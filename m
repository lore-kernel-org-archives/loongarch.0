Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369450;
	b=pXjr8pbSuDgR5gTjbtNgvJDD/oSYNV17g8y/z0ydnSuqeZv+QDiFMErtazeWpbr83CZU
	 n1gsNNrAHjKC4bCNE+Av0mOGgTelYRo7KfpYhghZ6RZhx8h+Hoz2cRnJE5gFdwbTK/4lc
	 T9CuE2ggX0YrWEHhRxaIJTASe7AHNCszgQZN5NLDsVLKRi2KnPlEHZgP7F6kNtehy+dLI
	 RtnaEudpk+SoV6V8LP611BL5ogknuMlQtdvZcU0OCuPbpRTbI7mm1/ybX2yjO1MSpDcsZ
	 GxSWey6aVPe8AvfHPMkYg9ElTTw+a6GcXNTwmR0dlQSnGsv9otA+SVVtzIoL0SrsJAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369450;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=fNN0YD2/SLBbaIe1ElgUrDm1XI6BK37nYQz0KTrzjm8=;
	b=WrXf5nzMRgCZB/QMIlbq7JKL6FQhzbp8rMQpErDtejO/4Hdl2EKphc7TWJFoSOQO+1pu
	 BDlWqT5DYOw3KBvXYXjGuMf6VMO+OSPmnlO0VdINHll1VH1IE16koeYadEdyO2QdUqXM2
	 uUuaVoXljISYAmPEt0TuyLr8qDjSSZMjdJ1jnplTtdjW+jNwQrq9nRqm70+3CRAr+kfzd
	 bmcwunSP9XRcVuqEekkbd0++X/4PDSvhDDW5wSLohvEaGuATE+y5WHVvPT8TWWA+ybybs
	 HYfJuiK7o1ISKdpsKb38PLHBCSgIvRliXYu1moMAjRQu++DWjttFWfnkn5jT/p+blcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=imf4gRdL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BJHxzVKy;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74A0606A334
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 07:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D74A0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=imf4gRdL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BJHxzVKy
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fNN0YD2/SLBbaIe1ElgUrDm1XI6BK37nYQz0KTrzjm8=;
	b=imf4gRdLPkNSEgpdqgUVlDLe468KybcdnyC3wez9t0qUE2iDkrsSpm4OYGXaqOmPPNuGxY
	RPnFpOYFNpxYQR+f14XjkcBU7Pf0l9WfFvZ360BBwx1u+H9PasJSHv+p6V1ypaH5Nsk296
	NdzTjoseO6q9PN3E4/zLEJEwfvf1e+erPBsTqJBksyve/1PoXgtMojWU7og15G8Cc7FWeN
	TJDhHShhpuu5dw2a38AfCom2bbeM8ueM5x/86m9tihKTSM4Tsu0x3tcnCuv4AQ+oOLCVM8
	QQybrCEResvfmBQerECN90LUb4mLm3rjOxuCaF1sT8vhutAtGZdxd9G2jxkeng==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fNN0YD2/SLBbaIe1ElgUrDm1XI6BK37nYQz0KTrzjm8=;
	b=BJHxzVKyAYN0+yI7rns6AB4c1x//soTyJs0xxee+ZrPBreAzTHRK3kMStHy25PQ9//z0N1
	p4kIfBH/cztpQ6CQ==
Subject: [PATCH 0/9] vdso: Directly include the generic vDSO
 implementations
Date: Fri, 04 Dec 2026 08:30:27 +0100
Message-Id: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MOwqAMBAFryJbu5APWHgVsdDkqQsSJUERJHd3s
 RmYYualgiwo1DcvZdxS5Egqtm0obFNawRLVyRnXWQXfsRy8ImkWWFLYrwjuvDeTmz1gHWl6Ziz
 y/NthrPUDpTEmQmYAAAA=
X-Change-ID: 20261202-vdso-generic-include-6330a2b3ee12
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=2294;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=ULQvjIh8REXByvfQnwYSVApqh4zThFcRzhYZGZfBznI=;
 b=eFcIAkzpRFJ5AF1L8nIZ4nfdwrBQ4I0p+ejezRQtNDyl4mXZ8hhuVXipZwNgrlsArchusk+4+
 pmuIr5DTa1LBGGEtvEoqrIgwi3GlB4DoCZRn+hGTzxQWVcuQUFlSOB9
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead, like it is done on x86 already.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
Thomas Weißschuh (9):
      csky/vdso: Remove all gettimeofday() remnants
      arm64/vdso: Directly include the generic vDSO implementations
      ARM: vdso:  Directly include the generic vDSO implementations
      LoongArch: vDSO: Directly include the generic vDSO implementations
      powerpc/vdso: Directly include the generic vDSO implementations
      MIPS: VDSO: Directly include the generic vDSO implementations
      riscv: vdso: Directly include the generic vDSO implementations
      s390/vdso: Directly include the generic vDSO implementations
      vdso: Drop the old inclusion machinery

 arch/arm/vdso/Makefile                   |  4 ----
 arch/arm/vdso/vgettimeofday.c            |  2 ++
 arch/arm64/kernel/vdso/Makefile          |  8 --------
 arch/arm64/kernel/vdso/vgetrandom.c      |  2 ++
 arch/arm64/kernel/vdso/vgettimeofday.c   |  2 ++
 arch/arm64/kernel/vdso32/Makefile        |  4 ----
 arch/arm64/kernel/vdso32/vgettimeofday.c |  2 ++
 arch/csky/kernel/vdso/Makefile           |  9 +--------
 arch/loongarch/vdso/Makefile             |  8 --------
 arch/loongarch/vdso/vgetrandom.c         |  2 ++
 arch/loongarch/vdso/vgettimeofday.c      |  2 ++
 arch/mips/vdso/Makefile                  | 10 +++-------
 arch/mips/vdso/vgettimeofday.c           |  2 ++
 arch/powerpc/kernel/vdso/Makefile        | 10 +---------
 arch/powerpc/kernel/vdso/vgetrandom.c    |  2 ++
 arch/powerpc/kernel/vdso/vgettimeofday.c |  2 ++
 arch/riscv/kernel/vdso/Makefile          | 10 ++--------
 arch/riscv/kernel/vdso/getrandom.c       |  2 ++
 arch/riscv/kernel/vdso/vgettimeofday.c   |  2 ++
 arch/s390/kernel/vdso/Makefile           |  4 ----
 arch/s390/kernel/vdso/vgetrandom.c       |  2 ++
 lib/vdso/Makefile.include                |  6 ------
 22 files changed, 31 insertions(+), 66 deletions(-)
---
base-commit: c18138e0f879f98b30de2e6e1ffa916d28630c0a
change-id: 20261202-vdso-generic-include-6330a2b3ee12

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>

