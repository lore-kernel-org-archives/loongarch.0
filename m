Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568478;
	b=hAJiYSnPyBhnkALC8iLsKYGcGeLgK+MmwSMUSovBxoPkAwT/R9kQFCEbQpfp3qVLf8k7
	 ghHbnrm+5CaEerDB7ouNEgtJGsuVwGkQ5VDachr9J0HXl+jNucctMeH1B8tTxcoiDkdrL
	 iGOqbbpbLjbiukzyR4zDQ/hODXejVkg8ELLB9VQ2vyJrCQDd1neWRMBjgBd/7FIETgRBZ
	 VoBHxDJThhHOhrK77xeMbTquY0cg/zWYLNhibJ9NI/Qjx9paRU1SGHWEdkGVY/j1zsUHh
	 ZC4dUu4jIXAs2tsX/s3nNWCNin72HC4cc5riYHfZJ9NpTguAg9IvWoYsEBmk2CTQXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568478;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=AG8h8jgMOnFMrTlbZHxkUZ74NgO5t/lsLKZM5IbSUjE=;
	b=v0NEeDHD61ertQIv6twpj/Q2aBD+EJvxCMshP+sCL5LJJTknloVA7ymuUaLAfN8lY4w9
	 rBaQzcCqYiaLa91EsdsuA5dqwiCc7z5SP2uvS4i2zuzo58C9rXvrhRALvz18GKvfhFxrk
	 hkZJ+CNbZfyJ08fx86ZCQHzdaIjHMt2ugut8uBxDNLdDyazavBQm3gOoCs/cOdRFhQVcw
	 pqvQEJu3JX/honq3s+XrfqF2Yxn3W7bvAiP4GoViyVyH4PqRO+JFS45Nk7+3D3Xt/2gE3
	 nu/nF3hdpMrVghnCtYz1FqQOHmopxKL6fnj9Pjzm5p3fO44PdOwd70HWzjNzgfYLskQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzrSF2sf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EA1606A32E;
	Fri, 18 Dec 2026 04:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzrSF2sf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CF801F000DA;
	Fri, 18 Dec 2026 04:34:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797568478;
	bh=AG8h8jgMOnFMrTlbZHxkUZ74NgO5t/lsLKZM5IbSUjE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=TzrSF2sfXVLJ8dx3GCT0U2cTtzn0H1N5V12l20sCVvURkl6+DJghaCA/BbL9LrbCN
	 FaK4DckzMXD1zcQ13MXwRB53x7mHRCK3YNsRpF+mUI9DO3VR9qbWhRlw+/MaNSQIcV
	 GUyWJjgTEimlKV8v2bj7R5jasl1ZuFtnhTKHNPI5Q0/XmknAbNpAyB5ZkMX5GhO7M/
	 9UNypwsVzS+SB0fP4bs9WU3RCAyxiyahVMei15qAuXVdK6iuPHjRUidSJt7SnS5ODo
	 XTGV2fuvQ9dlmCLAOUUt6AgyjFC6OcmvGwrm+91ViAxSE3kSd/i/v86j03e+q0CjcG
	 j64AKi33SIkag==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6EFFB380823E;
	Fri, 18 Dec 2026 04:34:38 +0000 (UTC)
Subject: Re: [GIT PULL] LoongArch fixes for v7.4-final
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218031709.3712675-1-chenhuacai@loongson.cn>
References: <20261218031709.3712675-1-chenhuacai@loongson.cn>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218031709.3712675-1-chenhuacai@loongson.cn>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/chenhuacai/linux-loongson.git tags/loongarch-fixes-7.4-2
X-PR-Tracked-Commit-Id: d80805f5e466fe4080aaa8e2889800aa519c3931
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
Message-Id: <179756847729.893981.5962499943250627152.pr-tracker-bot@kernel.org>
Date: Fri, 18 Dec 2026 04:34:37 +0000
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

The pull request you sent on Fri, 18 Dec 2026 11:17:09 +0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/chenhuacai/linux-loongson.git tags/loongarch-fixes-7.4-2

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/93204efc930bd7e1d6c4ac323e77b7d1bd856023

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
