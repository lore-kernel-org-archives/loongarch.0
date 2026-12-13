Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179750;
	b=Pr2kbAg5y98kOfO9xDfSV9LsLOWLtlUsq/fcXblVrDBMTPem5dySX2bkU9U2Mziw3H9t
	 I55pFyf2p1tioWyASJ0u016CsKYAv6VqtlrrPeppXdsxYzxt2F6M3qc8iT4/wPjvDBFwQ
	 UN6C6qgsPp4o+yNNX2qVKlFaAj+uljT8o6l8kQmkg+a+46NxhJzOcCJZ8o1+c401wNDMF
	 USo+XMseU8Gl6z+BzklQXdg2EsoH96wcaYCTOPO/TN+361Bgvg1dOuTP0k5Mtk6ZB2JPZ
	 pKS5JQU6DlV5pJodvX0wssZAknQt8PUR8YTzxjymvDdz2NeBI2N3ylLIBdoMX1yLlhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179750;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BNWrWpYZvO1vXlOkl70io9s8gFqRqE2NDJ/Q15wAQaY=;
	b=Mj1pNK0jbKeQgY5DTh5fOr42WvDv6oNBfCKpQTU5IWPEGPqrRjjmzMI7vhzhVMEvj/Kr
	 /36/Eym5+L2KjSFCkBYUvCkVMNXh4p7a8I5lCTgdhTNx0BWWiTauCIFh5WqLNPAFGKwWZ
	 k/F//QRc1ZdlL2yjFp3TINGNvoHlvimRkG4s3avDYDstDmz/jRVZDtIlFUwa4md7JCDKx
	 fP3CU9AvtNGy/+x3Obd50k/ZhwZq4rXeJvIjKiis1RIFBf218wXcyWUWGwhdi2JxTL7x0
	 mkjwVdoORtAre1qT49XvFPjWRF9UYTxRgroS7y3fNylfk5Wta7fbpCpmP1kFBX4sCkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HMfQosTU;
	arc=none smtp.remote-ip=91.218.175.190
Received: from mta0.migadu.com (out-190.mta0.migadu.com [91.218.175.190])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C3C606A31D
	for <loongarch@lists.linux.dev>; Sun, 13 Dec 2026 16:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HMfQosTU
X-Envelope-To: loongarch@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=BNWrWpYZvO1vXlOkl70io9s8gFqRqE2NDJ/Q15wAQaY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797179747; v=1; x=1797784547;
 b=HMfQosTUDiBkz9axZacUmc3mtaxfAOw7ByIQs3HLMdQRwNKttny2+Qk/wB/qtA8/qE5ghqHT
 kxagaIvNWW0XGndJnqvBywKD9oA0rbfd8Fgr08sH5OpdckkCcI+GGiQGMdfKlYyApZw7DHx1gcD
 87ke7HHP+f1ZJfqhdwjhFF7w=
X-Envelope-To: loongarch@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ddb615ca4cf5092c;
	Sun, 13 Dec 2026 16:35:32 +0000
X-Mizu-Trace-ID: ddb615ca4cf5092c
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: yangtiezhu@loongson.cn
Cc: chenhuacai@kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] LoongArch: Only send SIGTRAP signal for ptrace single-step in do_watch()
Date: Sun, 13 Dec 2026 08:35:16 -0800
Message-ID: <20261213163516.542000-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210070814.7447-1-yangtiezhu@loongson.cn>
References: <20261210070814.7447-1-yangtiezhu@loongson.cn>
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

Hi Tiezhu,

On 2026/12/10 15:08, Tiezhu Yang wrote:
> (1) For ptrace breakpoints and watchpoints, ptrace_hbptriggered()
> calls force_sig_ptrace_errno_trap() to send SIGTRAP with si_code
> TRAP_HWBKPT.

What happens if the debugger single-steps first and then sets a
hardware breakpoint in slot 0?

If slot 0 is initially empty, PTRACE_SINGLESTEP causes set_single_step()
to create thread->hbp_break[0] with ptrace_triggered() as its overflow
handler. When the debugger sets a breakpoint in that slot via
PTRACE_SETREGSET (NT_LOONGARCH_HW_BREAK), ptrace_hbp_get_initialised_bp()
reuses the event. modify_user_hw_breakpoint() leaves the handler
unchanged.

PTRACE_CONT then clears TIF_SINGLESTEP. When the breakpoint is hit,
ptrace_triggered() only disables the breakpoint. With this patch,
do_watch() no longer sends SIGTRAP in that path either, so it looks
like the debugger could miss the stop.

Could you check whether the debugger gets a SIGTRAP in this case?
I haven't tested it on real hardware yet.

Thanks,
George
