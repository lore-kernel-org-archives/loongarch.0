Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893445;
	b=pv1izEnSTVGXUCnBFp/LvnNcSUc0YLfOizxB7GxUSXV4Tft/o23BTdW1Hil5h4aS4z6P
	 8HIQ+9HPXQXxiL5KYpWVHQtpOJXftw9E3dnEm+fwIa4PpeDEIXEMQcZu34yDbYpaoMNgN
	 bQapxKfxmBFI7MHaQuNx8Wc7A+dvFNetAz7bQX/M73Zc305JFqxqmasqCF5JE5c5NpD1e
	 lUmBxOqrQTmfpLt72bINrcYgi2Q/4urYYEjmj0cSjDvnEgUki3atIfm6kuGYFdA1r6n54
	 vGjf7FHBs034MtSk6LVQ3cJwF55HsjnzPzpn4biCM0YrbUArPWy12dL+BujctYWgWwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893445;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=S7H/FJJEATi2v0+0YrD1GqEx0LJNqID85CP/7iDdHx7WXGEvqTXSP8vO3whfpzT9sIWK
	 zn6RjIeCwXRTP/uRaVjsrKf/EW/4eP4PvgFzW1SLWERBovvHDv9nMYvN2MGoPofFRX/1R
	 m233sGaP0nq3dHCP7I/sW1yC4URHV2ik40d94GUSne+RRPSW1WfO3lWQlFzyKPGzb6IY6
	 BsTk3O7gpg+1XnP603R8v/kgTrRDu3EasyAnBdNZ9x0+xBDrEY+8vngj4nRHpWg5poeSd
	 rDssz1RlnZ418ftaLSIEtr2bz5hHzgpbW3yGMEhgWVwy0lFvhrwXrPSupzGzfLdR9pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b="z7Vj/fzc";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=jyyMqLRa;
	arc=none smtp.remote-ip=23.251.234.2
Received: from e234-2.smtp-out.ap-northeast-1.amazonses.com (e234-2.smtp-out.ap-northeast-1.amazonses.com [23.251.234.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877BD606A32E
	for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 09:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877BD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=z7Vj/fzc;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=jyyMqLRa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893443;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=z7Vj/fzcU2VKA3cO1ijPsAjp3s4ufjGjeFXGntBe6/qbixDXoQqHf+xBTrcfx3mj
	P+OkMV1IG+7anAmcTW999sMVuCiCxoPGyJBC4eao0CPr6NF/vjIBsUeG0loKHIfiATx
	DqrhjpWMYg7sVJzJbYK/tCHLu4xYubHuxS8vQwB+5Csd54K/ZN6Wv/7SyGNgQ9mTQ2V
	Jk863DhMLcHchFP7q8gtETsn2LMt01DaSqbBX+b5Cx0c71s+goScDgakjLfB/sQX4hj
	FHQyUOh600zLevTmmMsjGlJezYI515h5ew2lqU083k/dBTXH4jCsGHOxEbeSNBMSpr3
	2TCjOvFHVA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893443;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=jyyMqLRaBAHOohbvCnXlAhh+Rv7W7AoX0SND704JvMmE4uVeYbSjHtshDObLx6cl
	9V8bG9j4djIoJZjWUAg4faQuHoKSyr4rq1aeueFJV02DFlmzedoxjXnqhdjY717lQZr
	L9oS/VMB2Xz7ddxpxW4nPVnJXz/XEhUSXx6atnII=
From: Customer Care <care@chinamailservice.com>
To: loongarch@lists.linux.dev
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8C?=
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
Message-ID: <010601a25f3204a9-c94e02df-34d9-48b1-a498-6cdccade9c1b-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:04:03 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.2

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8C
