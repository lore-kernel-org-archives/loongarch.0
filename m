Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486235;
	b=YX7Cir8TOWg207p9UUaBRRv9vq0ieY/d8knSH46xtEKPz1UDjADjnV8TqJQQ8NzBXp7q
	 kGRrtQW/kFtCMPZnS6V4LldNddHjwiPJbrUTspQHmqzUMByfp3ncFJ6tcj7rCgNSB9m8P
	 06hDsuy6uX5zHtSUj4YEvsVeZozMCGkHwCZY14ceB86RIvQHV8w/4QeTqTgFOHbZnWQBl
	 C/YE94Uc5czii0uiNxxmEeah4IrL8EhmSNSwWD8rDWbUHYhFdb1Xt/mFVmzFe1V0NaO0P
	 xEr4ZVYpQlz3xyzDpEC1duA7aA6X6jloOtSQG6zBL5h30UJYK4CSYJ7Yq4JGNnBaQew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486235;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=SZ0RPoUUhQiIHTo8/7JVDYgmTnCT38qNqk+jvNdsXWc=;
	b=W/JXgdXAd2C/NoNMpzz1KfIKcBwpGf1ikMDXC/CciunVnAs1YPobd6+3la7KGyEef/kN
	 cnjx1EbLpasQWemiE4eqQbUcmp1BGw/PNV8gWKpniSUfGGv3KLYwea7V1Rt3wJKG5zatu
	 bDfG3CyHV7Mq6+ai44wKdQeG3afY5zHp94fAfYDec3XXlXnjlUJ7SUf+IFmGqfI8Mksvl
	 xamnc93PUPCqlbB/zWcpjRjEeif0JAY3EtCglpgLogPD27fbk2rwFn0I9G6rTWcESL9oL
	 HqBRmh6/LIhs45ihIoDyrGYSeJ4a1Xv2Y9pCb8MGqgCZ8O2AGH3kGBs3w/AIcEnZXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4yoeJqE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4643C606A68C;
	Mon, 28 Dec 2026 19:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4yoeJqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227B91F000E7;
	Mon, 28 Dec 2026 19:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486235;
	bh=SZ0RPoUUhQiIHTo8/7JVDYgmTnCT38qNqk+jvNdsXWc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Y4yoeJqEU4xZw/bo+C6u3/apIlM5qStu1gD1yUOhCr6EVLWowykHvfAIOs/zn1VwT
	 g7mU4hN6IGu95a9HqcNHjOjUncxydR0TJu+O3h805Gj8msJVxC4qt5IHyH2EeNf0/t
	 sVeuzbMsUQPOs0zTmjIdJQ6UKX70pTqnbm1bevAVIZP74jDu0y7TY+gD4BFRlGe6ie
	 Xecg31X6enI5pmikthMAA4mxDxL4s4UW3w4QSKM333dGPYN0EV85VNwtqy0cWZxUUZ
	 N/3v3S6r2xImISAoXyuCFztnVCZqqQbyuAutuxCwDUvPk3/w7Mix9nfXSUpdqxD8+A
	 HrIB836g0tf3g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1393A3931061;
	Mon, 28 Dec 2026 19:30:35 +0000 (UTC)
Subject: Re: [GIT PULL] LoongArch changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261225152254.1256425-1-chenhuacai@loongson.cn>
References: <20261225152254.1256425-1-chenhuacai@loongson.cn>
X-PR-Tracked-List-Id: <loongarch.lists.linux.dev>
X-PR-Tracked-Message-Id: <20261225152254.1256425-1-chenhuacai@loongson.cn>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/chenhuacai/linux-loongson.git tags/loongarch-7.5
X-PR-Tracked-Commit-Id: f1ad6ce22dc10e772df981efb6c0658db737377e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2e14f3d14478dd9bc4382b3721dbf23214f3e8d6
Message-Id: <179848623377.1943044.9463764928660444059.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:30:33 +0000
To: Huacai Chen <chenhuacai@loongson.cn>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Huacai Chen <chenhuacai@kernel.org>, loongarch@lists.linux.dev, linux-kernel@vger.kernel.org, Guo Ren <guoren@kernel.org>, Xuerui Wang <kernel@xen0n.name>, Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@loongson.cn>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Fri, 25 Dec 2026 23:22:51 +0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/chenhuacai/linux-loongson.git tags/loongarch-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2e14f3d14478dd9bc4382b3721dbf23214f3e8d6

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
