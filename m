Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970410;
	b=SatwjU9ZrWLAwG0YbI1Et1p4ZLsefDOIjAv/Ssnbqn/fwvVULuaeLu42SA/vLW+4E5RC
	 HKAeVggt49hhCK3H3dE8XGAWLoHa+ONUktc2zIV1DjOHZfqBErqO0nfOlZk5jbQKRiTS9
	 Mj2D5WtOy6cUdOHBE/eCtCS0GsajjWS8Q1EBo236VMmIe1YbhyghEOp4UwEQCfWseNj9s
	 Cq2A2lf8G0JNWAFPNsP6AaD4K7iO3scPETEsII4/oReOUmxy0/S2R+GE114+PsTb2OaLf
	 9L3iS+7LzpQ0BkVi4fqOkr3DA6gkD/m+rtlIoMJFxwFiVWI5bubva3CNvPwogczQzZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
	b=oEuoPvwLVJJLaIaCZwERAAhOBC2LcMiw2ErNiGTuP5XeI9s5YTu929z2tg0aGQRdA27j
	 O3j0yAKASVG9CDdbST58OlVBqMykZ+w+RJ6tJg+XeApawsQR+BxDV2Wnb8fZHYGlvMhPC
	 KVAbQUUaP7V1bCZ5sHlzGwUy/vRDo6aiKAoPU0ASLJC6VTx677F7aLiq4Grg6dzmzKt2V
	 We7s+ibx61EmpcJqWNhZMOjMh2svWxguexwxN4N7cDw84eVTPh1R0AyNu0urfrL1lm5ep
	 qlXazTfwgccsX0Dw+eQFoT/AluUfq/RFYEVjFHpHVLO6Qm8S2zaYspjRBk+oKA32tFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFJk1zDD;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D9D606A329
	for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 16:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D9D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFJk1zDD
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso12831446eec.1
        for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 08:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970409; x=1796575209; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=vFJk1zDDrBAUkJSSxJPTxucIq0YLiqSV/lXsr6JfQZ54tC4FTO1PcHFB0uTB6PrEXO
         8pnvM/RjNpV9V1yDY/GgUBYQa4Voo7dGN+2t/548DaIQKOLIfHcF0YONnYyEiMcCtHab
         qPyhUt4d7zr2RO1CujiDnPHjrgWbsHuNL2k6RMoB8iQ6rQFjKpUQx34xL8HVStP7lcBW
         OW4AF5Ms+VBpHLGkK1EBUEzn80rZEdQvUZgDUu+GNTOnq+3dDFpfJxFavgCKgUagV08R
         G7+yamXYdxgjvR+1onmyNr/8vcJBr7ge2s2O1guz7hdz6NmfQi7nJw5CFWC6U34lsiH9
         +BFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970409; x=1796575209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=huu6becC2zyABQNkFjqT/0xbnmpcC+wuLuzDB8UNty+/izlqE+udT/uzWtevSZkeAr
         fjOVOG782aAc1wxE39aBthOaoTNtoV8gSUHTS2yfn2EfqL0+Jiaz/cfL++NO1qHIEnpS
         z/fUFJ7AMvv6Kaj9jdTmg2qIlHleIEkyc1M8s6R4p8qdXvW8zTWMx1gJSWY3N4ERh75a
         Suim0iibN939+LeH8RLC9CaDOdMe1iQczGSwTwljK0zM2urIamQvVjC3SGwna3dGnx/k
         KTU8LNE5uILiDWyNkzhfsK2CAZx+hkSPPOyNh89PIqgN+r0Ko7btmpiL/Xpu94EUSUWl
         soHQ==
X-Forwarded-Encrypted: i=1; AL+hErFxIGxtDLrEK7vEUbMYgc6BCcBbLtDZZ+3n/zmAlkbCg0clb6u/9wXdgAHwcRIqBW2B/QkmutgO3E4=@lists.linux.dev
X-Gm-Message-State: APuU4Z91KOaXZTb8vFiUbtIcmwu4c+1OjWK6i3g9lBlmJb9BarM9ypd2
	ccfAU8B1p8lRWt8GKXNdA8i9Cz4xHiwtB1YqY4Nlghl9VnbGEvMSXWcf
X-Gm-Gg: AZFdTZdy9+PFZGMKI0JEkFLq8HZvtY/K/lgB1qkIp+npmeZAH8CsqR8y2Sa3aEMZB54
	dNS+zBb2Lab2bi0glqOnBxS3JfJHyiatgLMgzCuiZSJV3uUVhsZeAiKThu2Q4ATJH50IAGyMZbL
	EAWzKE7SCzPV0TcveLjynRPt1rsDU44kLbS2idznC8V5J5Fs86FMCvu73gyGW1pf7feR9dkQgi0
	ii/LQfuKSOMfs/t1IjBH5omNM5E5LbK0z8pyOoynDY84zEgvI/IIOUEVqkXo4XPIL1bz9ab2d0h
	FsTfvX+ly+/yGZqtBNeGK1B+43/5jEAbKDQgL9bQwEHk1nnislRf9rJALMohpU5l63deXmSJSZA
	/TqWtEaMeMdQI2lGHQihQd6hA41KRSWu3gjGhUwz+v/Ncgck1SOAMISBuZSlCrIsmR523T3aR13
	LwTq1R5RGktJ+tiEi4psei2RMvsPffaoTtg2xl9Ng1q3tGuYsg33MQhIIQJJ+iptT4vmXEISXgv
	a27iEPoXI1mlFwYEvKUckE8RcTH/Toz3kCqFj2aNFywgn0jtRogGBOMDjfgDjqK5lpET5sJfdqA
	aZp3GjkKDdXH+l0EkPckn+QIIJeDhYJiZl3JaWdBUD5mBpd3zaJuD9hbSIep3u0tHW4011vRI6J
	pJIs+jWWORQN+6KEX
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr45182748eec.2.1795970408517;
        Sun, 29 Nov 2026 08:40:08 -0800 (PST)
Received: from dev ([223.181.113.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm51901718eec.17.2026.11.29.08.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:40:07 -0800 (PST)
From: Tanish Desai <tanishdesai37@gmail.com>
To: dwmw2@infradead.org
Cc: joro@8bytes.org,
	pbonzini@redhat.com,
	seanjc@google.com,
	thomas.lendacky@amd.com,
	ashish.kalra@amd.com,
	michael.roth@amd.com,
	nsaenz@amazon.com,
	anelkz@amazon.de,
	James.Bottomley@HansenPartnership.com,
	huibo.wang@amd.com,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev,
	loongarch@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm-riscv@lists.infradead.org,
	x86@kernel.org,
	coconut-svsm@lists.linux.dev,
	joerg.roedel@amd.com,
	hmushi@amazon.co.uk,
	snambakam@linux.microsoft.com,
	dwmw@amazon.co.uk
Subject: Re: [PATCH 17/16] Documentation: kvm: Renumber KVM_CREATE_PLANE and restore the kvm_run label
Date: Sun, 29 Nov 2026 22:09:55 +0530
Message-ID: <20261129163955.17613-1-tanishdesai37@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261113002948.53522-1-dwmw2@infradead.org>
References: <20261113002948.53522-1-dwmw2@infradead.org>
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

David Woodhouse wrote:
> -.. _kvm_run:
> -
>  .. _KVM_CREATE_PLANE:
>  
> -4.145 KVM_CREATE_PLANE
> +4.147 KVM_CREATE_PLANE
>  ----------------------
[...]
> +.. _kvm_run:
> +
>  5. The kvm_run structure
>  ========================

I hit the same kvm_run label problem while reviewing patch 08:
with the original placement, the :ref:`kvm_run` in the
KVM_CAP_SYNC_REGS section rendered as "4.145 KVM_CREATE_PLANE".
Moving the label back above section 5 fixes it in an htmldocs
build, and 4.147 is the next free number after
4.146 KVM_SET_MEMORY_ATTRIBUTES2 in current mainline.

Reviewed-by: Tanish Desai <tanishdesai37@gmail.com>
