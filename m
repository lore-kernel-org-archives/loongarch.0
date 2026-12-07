Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677543;
	b=tI2tLkEyit3bTuAGznDVf+KYT5mvFJ0MKI6RVGLnhAeR45ZtyACsIY0gOXyU8MkTyOt/
	 Vhf5CgYKIeYeh8uhudwcID+02n1KTCNa0A7dcH6PN7WgMWsbnmDKMEqEnGq49RmAnPJ+b
	 KqcjO/dlnHSkg1L4Yasa/u0F5Yp/agEJPLV3HcIs2bgMcwEslbZXb2WCkoGU5AFHWeMzZ
	 bWX+whzXhSvRLpru4pGSTlJjLsQKMX773e8xTkgOpFl9SWD/pqayHEHZd+Bonm8MO5CXb
	 qxkmPXtN45JAI2ZIy2slU0nKVsaJ9he4xSf1W8+WYCWAmLBhZ4THQJOukY2FdMrSsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
	b=YR1QJsYhXolg74iLwXi3wv2HNvY/xok/JSKGxhc6R/BdTXRJ82g+YsyLth57FImudd+K
	 tUpdJDHbqqQ7uIAp7eGFsDNHHY8pGD0gI92KFN6NcUsFWouzNejM1fd+ov60cor48w+7Q
	 GZSQh8sXmYw2eGSuaikw82kI+vw2Dvs0/SDAXzjtlp78W2/i5llcnp3r0jlZq3Rq8Q6UE
	 cY6jyK2h35dtMyRnqG2+AkvQ3e54RTzhjvwB/grGqRePIvIl7cdQmn5S+ByorxI1sdTI7
	 SgBsoebAC3G1wx6DU4h8dLpAT3/UH76YlUaBN8cFkQy8luIATxyvk1EWwNb5MQ0s/RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Srg6ToCl;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455EB606A32D
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 21:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Srg6ToCl
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d4d38913so42364346d6.1
        for <loongarch@lists.linux.dev>; Mon, 07 Dec 2026 13:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677541; x=1797282341; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
        b=Srg6ToClfeEB/ehm7VB/f+G4S1f8UvMoYfj61nWp+dNhGYRNI7zuTbaBJ+w64+vsWL
         ZjSz8RVzpjXJq4Ys6LYJgdwUS4r+VyrCjpsPNup5d3+IMlZ0LlPkcONcl8/prbgaQX4I
         Ei7YM4GhgAQphE53u9V+xSrcdVDDk30nynqGPEj9IhblRlUq9z232ZcdVWfFMadYZWZl
         Unfpt7oXxZBbdM0suOi1TPXeTOAqHT7FqGI7L9iJkeGIdrcwaTGmojDEHgmUL5NJ3HHd
         yrrKgvOXn+OQJoQdFFWcUcvLlDE3LFjH8iR8tH7Aati4etBit9KJrwBmQVO9w49ocqo3
         0vfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677541; x=1797282341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
        b=tSLZzgvybp8Qg/NyfCVePUUIAFg/D8I+mB2KPUhO/LAO+Bnsh7iK7jtMej0lTpB3Lo
         RigCrMiug7A2boMfp5THqw45tEce9KCzaqxmj2ItmC1LV+mXMP02uJtT7H86FjL12eCw
         z6aM5TJW9qJw6dleVKAO2mI4E5ZsNCmO8Iczg7wxJims24NdQl8ivcB5IVfyNYGb/ng9
         vLVOOBKTyDeeoj+PiUFl7c0dnWnaBOlYcVxw26HuIEoMJz+4EAIEgTXTECBZmic3TR64
         +XGxyYYP+SRzv5eVpKdlrcEqXOYnxDY1weMkvMDB2wSC+rTRWnpFXEFro46CKJbWoIf0
         9n1A==
X-Forwarded-Encrypted: i=1; AL+hErErfspTQaRyduG3LBSriK4xZU9E5x25qvzU8sFnw+Ga40qferKlhnkJkV44KDsjhslXKbHmgYSdC1I=@lists.linux.dev
X-Gm-Message-State: AB4q+uGIRZ/rK8f8V/PS2PYbESUqZk5QdFTtDBGtuZDlotBozUD5c0Y7
	UiZNekRMQwdw5wwiYuyIt0qDkd3XG4rmdJU3zhdF6TuxDmS5yBT5zonl
X-Gm-Gg: AZFdTZfg90ggTEBpNOp8kmaZa6hmDEsWGZ6bmO9RtzF1I4DHyeRRCPosEP1+ekH5cPq
	XD68ZiwnASqkZrYFBCq9HlU/wehAytAO/h6LsTdBB9BjYboO1tqJtXVHDJMmaCVoieK58wfd/Rr
	HDmtncnciiI43kNpdQSi/n4JtwXHzizCAgJz0hPXOukX6pTymnFeAZkJopJoC062HX5lpKbwy2i
	QKV8w61/LoArFma/h10aSturEZVK6/lJf4RFrkDGNUsenkE/OfquVLBKGv49cdKYYJTQmvmcRnE
	AV3a+jxnT2Oil7TV+w+gt9sb6xszzHIBt3ySV2sGdnk/i7qwwQobOjZBWv0lkYpA8ptAFku77sd
	L6NM0lCDCaOMvyMyFmpwnsTUjBXzJ5lOVLoJW5R2Pes+llmGiOLJ9dqcLOySMTX0BjS/gO0PLOc
	OJSQwwUBlXoBR/VD85azETATDOur7wY/NB//v0v1iAKKVW/boOhSfpZk8rCcwXp2c8GGsulEx23
	X8CP1ZGlqX4LN83u8gFoKl/D9pbLR/zhOaKl6MPBdkCKf/ijbRh4jc+XyFvsM4aLTgtzVOFqglq
	r6fHHrWtx6r91bQuScOO0NzxedwJbNOzV913rZ2dJmKwmaPjTwUKwxtGXEXJRQ+a6GHMfHsrp//
	5EYSSQKjsvtJLIl5stf8S7VqB2onFpiaUoizysw==
X-Received: by 2002:a0c:f08d:0:b0:921:efac:ba70 with SMTP id 6a1803df08f44-921efacd8a7mr122434796d6.25.1796677541047;
        Mon, 07 Dec 2026 13:05:41 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.05.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:05:40 -0800 (PST)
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
Subject: [PATCH v2 1/3] llist: add __llist_add_ordered()
Date: Mon,  7 Dec 2026 13:05:32 -0800
Message-Id: <20261207210534.47295-1-evanfengff@gmail.com>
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

__llist_add() adds an entry with two plain stores, which the compiler
may reorder.  That is fine as long as nothing else looks at the list
meanwhile, but not when an interrupt or NMI handler on the same CPU
walks it: the handler could reach the new entry before its next pointer
is set.

Add __llist_add_ordered(), which sets the next pointer of the new entry
and only then makes the head point to it, with WRITE_ONCE() and a
barrier() in between.

rethook_hook() will use it for current->rethooks, which the stack
unwinders walk from interrupt and NMI context.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 include/linux/llist.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..129f38ee6acf 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,14 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+static inline void __llist_add_ordered(struct llist_node *new,
+				       struct llist_head *head)
+{
+	WRITE_ONCE(new->next, head->first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
-- 
2.39.3 (Apple Git-146)

