Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677574;
	b=n088F+BFlOBX2QfN/LAyovFMIYVHqNctDgB3oi/i211iCfnlSmFAUVO65X9ZlhBnEiqd
	 m8jHot9QTzq9WfwpAaia1U+F/YDYizU6MePuIb3BlqDwAhtPb72u2VUn6o4+iw6L3kzSp
	 jxIy5+pOnPKZVofmDKkYP2RqXfU9Ykvh47auq6j2AemBWSQc1xPDJ8bGrSjuMf0KYQyhD
	 NDOBgjITHGbHoUdqK8jksCFyRoOf2AUhY8FhMQp+WIzL3r7aXPF6ZHw/C0gVyFprWVM1Q
	 B/Y/1seIHdTysf2/ON4uiKMnJDGx3fk56GOB0bFntencNBSfddpYy9r40VzXcSP0Fsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
	b=Wg/ieZ32M+e5YUYJkuYdWuvIGgMulZ2qXbZOiesmyDVVdGubMRnRx7pwvEBrhv/MGtvo
	 PG7UZ6L/nBV8pfgAnnbmcqRbix2kRERMy1PhOECrJco5ECUBSPnPV2ZsvAUlQ6JTGXcRz
	 3QkZV5OdobiqPndFZZLYYSAQSc+9v42uWEPtfVIB23HkqA/YJsBAW/9CwRiaia9ztuLCa
	 ZSDDpEuGPSHV80RYOuX0qkUf++Wg+XyZPFlj9Z2lRXuY6qpc/UbYy77Ftcg1x9t1/Ucdm
	 XifV80bJtv8O+1/GpxUOoMVjDPlXN37BmkZhnmlonzQiPPAqv6YfhgxUSKw2rKdoQuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvCB47Pg;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF09606A335
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 21:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF09606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvCB47Pg
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55ade1de0b4so39768571cf.3
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 13:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677573; x=1797282373; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
        b=HvCB47PganhY42+qqk2ZhER+p4A2PAcLnp/swOKDSn6kyr6kB5cf3HOFvTSawkxEmw
         Co33M3+UOc22rZGGVYGhMLOCRq9ZKRhb/jPi5oClllPdCxoXDBapV4/2TBpjvLnF0s8M
         LCARhDgmwQKhEmPKh23uussqaGBJs9XREzPaLIWGCMZKIWfZnQ0+1JV9OzSY2VHlBRyK
         MbJTWCCfrbG+7G/y8B3Ev663mQobwlbUfNZmZasUMCC2EhVqRs6iQTHZTq076hAFd9nq
         nfJ6hX8zmSvnnAIZ4ahC7R3EvjPJb10mNzINBnSQy3eUtDIe1y6iCXNqPvzYW3qPoyVT
         mzkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677573; x=1797282373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
        b=1q+pXps6VypItyRSBNJsnQ9z4SuLnND7FclpK31VtCAM28Iomp110tYY6/98tFb6IU
         8bUE7IQna5pWQjv4lwXmsZTDba3LMSZCdnjdCTcMgFZXgsE6ZUr/P7gMjDSXnKiNetMf
         srMsNo1YnzXrJ+QQWyLkfPUawev7GFQTCbQkeqt1LTXyvbXp8VdJW5KgaFG5aARnY0fB
         NwrJwJi8RxTSn7cWL9+FQS93Hh5yB9ECQFzOBKwdkvCaViQ4R2EdH2UaZ/DDr167dV4X
         Qk5y3/+EIiXQ16IwMv2RPWF0W4fijtFtONQcTXbK4VjQdtSPCdWEMbFLGKCHSzpaFXqh
         TwQg==
X-Forwarded-Encrypted: i=1; AL+hErFUgoC6Luh4XVnX8ruGb8YdGzx5QB8+W2JpMfladfzIF1qTQROLYd+T719Tty41aPfB4iieXXOeSTo=@lists.linux.dev
X-Gm-Message-State: APuU4Z9saHg6DGaJACs17ADjcZJ/ofbIcuLYyxYlD411CiN/m2Le8BZW
	TsoBVkYefFTml9dW+dj1McDivMbihFLqzIkj2ywRw3CqYGV8u8PZ1BAy
X-Gm-Gg: AZFdTZekdqwMd+Vc4KzfC1zllOzhC2pVgOgUGet3EH7bKnfQgiGWsD7WNe+cUQx2Fka
	q+inUqKFcgyUTsmMBO8/FfeWkWqCHfYHB/K5u3B7lgOKpZlh4ta3nz3QuChTEuZ3Jbytg72tNwH
	Zboes6oTWCpLyow55A9szyhn/b7dJvGSV0f0E/ZTFTmjt5jLkU5rYxO0T8nDsxpciYUNPNMqRbQ
	Q9JkUI0prW5xNxjHeSc2oM/SfZ+7fK99KmCjStnwrB/iiWJidInAI81cfgxsYg4o0H3CdjK0rH7
	RYpL8n0m1DPwYYuzTdHUvolEe93WSe95e6EgFcwnXvipnUncdNUSJqzGtjZhIiBbc8VGt6RO0It
	Quo917P04ouOKH56bep8kWIK2G3ZbdzaEk4htt1IYatRPlAJYfk96PE8qSlHg/eiuEzNOhA0NuH
	w/hyghWPIryODhdUKvOIRgdWHfrDhRwvieBsin1Y5gAMdZFg81mvNIEw+py1TFn7gaQ7Wm1gtmI
	XgXCgr49o0NgJoPa34bsDhGMTLJRFLEhHcOdAUhAufyT74uFS2YWm8qCdSqtHnFnEo5oNVD75/0
	M3Piz1kmedIH6DNqDRXmexTmeRtG0NVLid0ToMdXbrk+lVyZ1Fbu3fHKXYLDN5rN4B1I5FfxpGF
	OGdUmjxt4Dzz2uFdXcnspoRlYFvxf6O+RS26hdMO0dIp6XD5cjHB6odhhEzIW
X-Received: by 2002:a05:622a:58cf:b0:55e:30df:da8d with SMTP id d75a77b69052e-55e38d623e8mr163583701cf.35.1796677573430;
        Mon, 07 Dec 2026 13:06:13 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.06.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:06:13 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2 3/3] rethook: link the node before replacing the return address
Date: Mon,  7 Dec 2026 13:05:34 -0800
Message-Id: <20261207210534.47295-3-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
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

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline, and only then adds the node to
current->rethooks.

A stack unwinder that runs in between, from an interrupt or an NMI,
finds the trampoline address on the stack but no node for it.
rethook_find_ret_addr() returns 0 and the stack trace ends at the
probed function.

Fill the node in, add it to the list with __llist_add_ordered(), and
only then replace the return address.  An unwinder asks for the node
only when it finds the trampoline address, and by then the node is on
the list.

Fixes: 54ecbe6f1ed5 ("rethook: Add a generic return hook")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 kernel/trace/rethook.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
index 0ccb4b7c76d7..99649c9b4b3b 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,8 +197,8 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
+	__llist_add_ordered(&node->llist, &current->rethooks);
 	arch_rethook_set_return(regs, mcount);
-	__llist_add(&node->llist, &current->rethooks);
 }
 NOKPROBE_SYMBOL(rethook_hook);
 
-- 
2.39.3 (Apple Git-146)

