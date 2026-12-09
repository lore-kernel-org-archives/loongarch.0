Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810275;
	b=DWJpAITXhdN/+ioOGeOM+DHLZ1pH0gAln53u0k/dUS5wl/u6mnLCNhE5gGqR1mqOd1R+
	 Lnk6DEYKm9GAFnQCphIWBu+MK20LunIES9ndy0oXeW7+dbwVpO3PAGq8O96+JFsGN0X2X
	 sZWtmnOKk1LQ5yA5IuVvc2hdO0MYKYsAgJTA2OCmYSrk3u+tMOa17UDSyFs0vIH0/Ir4c
	 OgmfQF7CzeCbFqUKogliSKtSCCZ035MsG9gMkXB/iJimLHgE5O9g8GAsq6bMDzs2BfaHx
	 lZHwgeMQQRc6MXTkz9RPjEpW4VfoQz+z5E5hkT7L6Z8UcHLvg280N78JvKQGOfdtxnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810275;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=KGEM1sXYXhNY++eJJp7j82UnMoT1pjHBUD+3m6htMIi3n5eugvY/lFr12W7VQyOJUyoQ
	 ooKS6dWocnkLwmtGL/CJ5gk44xwg7UlqbhTfAbgJKN0E2GutYY0ogaZqs3dMX/WgD2T+X
	 MnL/hYJ9YsR4tQorITc65cr4xXHkUtGwP5enrDbUu/x0OiMFx4NYiap6pwRfvmuoZQnFd
	 O0w+3sPbpyUbGF4QINbJb+H89y+VlJJzoErbkJl6ew6snFtk3Q1JfO4AEPwtc3nYYelr4
	 GrY0BGm6/r/qYjPmL6cvjTRCbXznNHqt2sDsgWWuUivBoNBxq0eyYYrPTfnkspBkABw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rBql0RbV;
	arc=none smtp.remote-ip=54.240.8.200
Received: from a8-200.smtp-out.amazonses.com (a8-200.smtp-out.amazonses.com [54.240.8.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED5E606A32F
	for <loongarch@lists.linux.dev>; Wed,  9 Dec 2026 09:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED5E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rBql0RbV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810273;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=rBql0RbVselA6fczQRO+Q6ffpIGw8KP7MqtkLwbNErBekh8v0cdpBILunm/csYqE
	uLxwtUajqW6KT8Uv258Rkbr04lDKtnZE43jBtPBfLde56K8ZegMYFSbzOfxc0U0knfE
	OIm1lgGXM5stLffndjedZAK7wD6KEj88zs7OH58k=
From: Customer Billing <support@mslogicmx.net>
To: loongarch@lists.linux.dev
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8D?=
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a3cf3a2-0ffff002-b981-46f0-969a-5e0f93318d0e-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:57:53 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.200

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8B
