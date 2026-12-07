Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679585;
	b=lQ+m1THgjWioTNJuRy0Ys1jA5RjngNSdwDBDFCeo25cj302PDXgOoXzwYkDuCOBLxD9k
	 ZrADR72xE/f0CUjzXTXNY+CJu2NTmemBPfpWQ16+9gl5B35+2UwNeNWDnXLk5fHYPJzFJ
	 SXr/vaky66hCtBlxhrMSYspYczGl23rgCQZ36Wa/0KxB7r8c0lK2vTEr5pq1Iqa7mhe2s
	 eCHyQbtDcjXxD8JaJq8pEhKpgJWrTDDJROmWY0tPZqqEVGS5eUawW9HFssGRY9r1lHEAY
	 qNwLZQQWRDRmVcOAcaWHFeM7B5nug3PULX+UTnuA+1dgDOy+Qvdd1iUVKje2SDFH7Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679585;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=rhSdicwfJU/Pc4Q+NDP157mb75h6ZWql/yp3hRDQ5zY=;
	b=IraJ/w7xG+o6DAewIV2mPT9tAP2pWHfMx31OlRIHqz8lbkN4hyg/h45TlG9cO1Eq7fcO
	 iVF0Yt/XplRMWg2uPrnE+TUsHJpk/8Yt22yUBuz4mfUeoVX1AXwflTvGdWV+0QKTchLTL
	 EsePTZ7SF9Y8Gs/ycVLDHA5fPjunofAkT9jxYFdbsr5yAVMWa6KMT5rgD/W0vKUTPxsi6
	 PiTRXfLdgPF3rKDjKn4l+Tk/uA77uZcSpfiRHPbpEau0aIjfmkvGgBlObV062Sc7RVyfc
	 2z9vmkTzdr3v1ENmmBM2aAOjpsmGokrqKa0R8U3qVyA6YbL1WDdpWU7rN1fLvJw1McA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=4ZZFRpNS;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CB5606A334
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 21:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1CB5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=4ZZFRpNS
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AF8A5C0A1C;
	Mon,  7 Dec 2026 21:39:41 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 6D4C218;
	Mon,  7 Dec 2026 21:39:37 +0000 (UTC)
Date: Mon, 7 Dec 2026 16:39:35 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, x86@kernel.org, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Huacai
 Chen <chenhuacai@kernel.org>, linux-trace-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 linux-s390@vger.kernel.org, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] llist: add __llist_add_ordered()
Message-ID: <20261207163935.4b062d87@gandalf.local.home>
In-Reply-To: <20261207210534.47295-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
	<20261207210534.47295-1-evanfengff@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 6D4C218
X-Stat-Signature: fygwwhers8zdz4nkpi6ig5ef1qyxfq9q
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+3eA1Cn5Lyu3T2SPSRvohs6CJWzxbgq2o=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=rhSdicwfJU/Pc4Q+NDP157mb75h6ZWql/yp3hRDQ5zY=; b=4ZZFRpNSUpPhQOCB1rOtwuvIw8a2t/kZspH5wpePx/PiU0ZPBlGqOAIHgU898Y7t9BCUlWKWyaMoCNePGL7+bopYDm3on+TnDrf3sBJEgVpXtB3aiIJo+Shn9eGbqiNBb/PAZNwve+Fuy/clatJU6vuIPoxsc/Tx6a1dCrqRDvY=
X-HE-Tag: 1796679577-760866
X-HE-Meta: U2FsdGVkX18KQRa8ObG2i1au9/x0joHw0nzHirFzdKEWTUtVenF3oS/aj8G3iroYHLfygDpW1CwF6QjUMugTTnlmQVB12WJL6q+Bpm1swQxQSrkiPbpYU9q8R+yfauGwu2YzxBXkfE088Dr01t+O2rcnAxzHjN+/QFI8oBcxYb8J0Jogaf1xEyMXjJj94n1GYeSNR9OG/zHdA47tfBQCd3OjP1KHgfnouNBEudombMXA2TWmG3QqK+SD+Cyvxq+HZ9V+MXWnqGdmTRsEgC7nMhZYrNd+ZhLW/FxyF2Z9vS7zIAGy3xiCqRL5R5pDRqCafdLSmZKfvxcmZqLxQrTdMY0+RkYCy9SaDag/5pf0QQ4AZNl697d+Dw==

On Mon,  7 Dec 2026 13:05:32 -0800
Yifan Feng <evanfengff@gmail.com> wrote:

> __llist_add() adds an entry with two plain stores, which the compiler
> may reorder.  That is fine as long as nothing else looks at the list
> meanwhile, but not when an interrupt or NMI handler on the same CPU
> walks it: the handler could reach the new entry before its next pointer
> is set.
> 
> Add __llist_add_ordered(), which sets the next pointer of the new entry
> and only then makes the head point to it, with WRITE_ONCE() and a
> barrier() in between.
> 
> rethook_hook() will use it for current->rethooks, which the stack
> unwinders walk from interrupt and NMI context.
> 
> Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
>  include/linux/llist.h | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/include/linux/llist.h b/include/linux/llist.h
> index 413249764f7b..129f38ee6acf 100644
> --- a/include/linux/llist.h
> +++ b/include/linux/llist.h
> @@ -270,6 +270,14 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
>  	return __llist_add_batch(new, new, head);
>  }
>  

Please add kernel doc to why this is special.

-- Steve

> +static inline void __llist_add_ordered(struct llist_node *new,
> +				       struct llist_head *head)
> +{
> +	WRITE_ONCE(new->next, head->first);
> +	barrier();
> +	WRITE_ONCE(head->first, new);
> +}
> +
>  /**
>   * llist_del_all - delete all entries from lock-less list
>   * @head:	the head of lock-less list to delete all entries

