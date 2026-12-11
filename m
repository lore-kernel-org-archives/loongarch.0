Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954120;
	b=HvuPBPK5I08Od71vEZ98mJ055u152v7F14p5XLHoYjaaz7erJnxJTkb2lswJBu5/edmS
	 BCLhnQJDtYBVrvS9fpWwsyI9jOdOgnMfms/62hLhRbg685Cuwt9Knx4McpUfXyRpNeaTF
	 ibfft4ezsZz070oFPb0Rf2WZgJDhQjk/yZ3ASe1Wo2VEFdeWWz8G6qz7Hsn+nXnj6X+qg
	 axeXoF55K0LhFg5Ex1kV6ww8BPFx+cYy0eS8bvJl46HbiJcy+a5KYJCkW/s8pnv489Pdc
	 uV1o7wfXxlfISSJQ3Z3+mVqTKJhtdQZHncQjvBx89p/NiXAudYR7yq5dWTcz+yik7GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
	b=CzmH02QqpzGuZLRXcAOhGnRtzUyKWBWcVfxSZAu809/Nn6X0mfRBjM6+uXN5TXTzrwqu
	 YKCLpmrmGnOEksnmUqG5eWZeAbMpWGFCV1s7r2s9YsXXQwXWvzNqhNYp7A6qMluqiAZz1
	 rwIrwENu/O4tgnh2Btmtb4u1sj45qbENLSeW0icdK0e/pt4sLwep7RYnij6qATVNqTi9Y
	 7LXEy50kqLZUIy47jlnjY+7viNyI8Pn4KGZfnxLLE4ibjXibMeFspka6EJgPQUuCdYsoC
	 t+ceenvmvPYU+sRzMlBz6Qg8HDZAg3edKUSK5QDmnihsJ51C7/tdk180cfr20eGtCjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bq5X20KM;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E6D606A31D
	for <loongarch@lists.linux.dev>; Fri, 11 Dec 2026 01:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bq5X20KM
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f20b304c0so15212585a.3
        for <loongarch@lists.linux.dev>; Thu, 10 Dec 2026 17:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954118; x=1797558918; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
        b=Bq5X20KM41AG6AkOahwooopWZWi8+4xzAlxOzVEQWI994Lf6DNILvJ6GhKuOeZSicn
         QP41YMWHZtF2LL8iyIONhZ8Pu2zGJu6M/ST670N5TvnpBIC+sFtwBNW7Ax6efQK7afUk
         IqTDiBA9/GTtY5Vibtk9svkxAW/W0l6fR8f/TJYRqAJPtCk4b9LwHVPB3J5d4n92KcJa
         BQGdJlSKw8oHl2lk6SmbmgXQwG4N4iEUrrVucaojTW46qjd0m2Yk6OdCwxQv7ykH1CwZ
         RzOlrTzHTFjqjrLqOoS+Yt6MU3nUTa2PvTCHvAGpK0b2fVG17SaX8YJDynkelIZn2rtl
         RG4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954118; x=1797558918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
        b=gTidS7rlZ02dC1SLuIqYyl1jnfmhe90FAqHjuY0GPOFoZGbZY6On2HkQCNyqlPSdZ9
         1XysuB1DC4ZzPSCOEk66HneCM2dpAg1KHk39d4Rn4GeG5AeofFA4y2eqQC9fjur/aX7W
         2gahfLS+xCGMpFBdE2TBWeEojwlQxzwbqQKxPnFHuZf1QOl5QLPtoLTaxhmKf1bgnYM4
         7uxcpRjj6IhX3xbOy00Matuswg9iIMMAvsTK6bV2j6eBRXiJOkk4BvE1Tb4Cp52UlcUm
         DD1EcjcX1FaN0euftvSe5gps5V3XPOt2zVoIdBNTjKe2VcNuLzPY1WzSUv/ySNeWd7aa
         xx8w==
X-Forwarded-Encrypted: i=1; AL+hErH66dpWzmY4DiWGdiJ2ohUpAX4hACjXVHzdyyrIQmY4Mvc+EsnPMzztDzhOIvJExhCZwXPidYRHqKw=@lists.linux.dev
X-Gm-Message-State: APuU4Z/06gmZ9hOtjqbm6KBcIv1WZ9na1ZHhILLWF8Q4d/zPUvcFXEsV
	MFZ2YT6qdRyJrgZNhVKvN6jf0aPfe5kscNjPfO8JcSkAVF/BUlaXKsOW
X-Gm-Gg: AZFdTZdzy3Q+xav5C7gqhubMBCBEslGTQlUxgW4XDyyh/t4AuDcI17DIjFrCpGsdR+7
	jekHg69wUq1MLCiPereuUUE4r15JGfzT0mv0FQzrLCDNEDC+SBF+RyG0Ask+msy99vTASC1/Uc9
	KtKfWhK1DnHKvwbAAcc0Nl9v+60kw49smB2R5JYOfh792dSmVoMD13Rek3YD2uErpcPTVLdR0I3
	Y+tiNytDcpLIcl9gN/Zvn1bW8rRlCc95I/9RDI8By3O2uo/k4OzNDZ3Mpvu8IWsWrqWSDOGBp5C
	eBf9WdUL7v666fRQO4WH0WNHB3+Js8TFKmA0q5FgautYWK9nc2x00wHG3ynMM6URI3zuVEYMa5D
	/ue9Jtwdp25YQqaQ2adkKizP5QnWecnVT6VZj8lRJFPEklfAyHDs776Djxb6VzVoyjaciaWhBrA
	74SjvmJEqEorRtcugDg4K9Fu09+MdkX9MX3eCUqTKvIPeRiWnro7DPGSx0te+Qfrauqj42ZqtIz
	0OcjlciB9qo0qmSdnj6wl4eOfX2PvLrxP1KTdTx6Wi3GlKpa/ojR2LsWVLw/ZrRiwQiLo2TKKWA
	pVrxwXiyUJplHgcMEPoLbe0GudlkJfEfvyLN316vihUgB5PVc6VVcYn/cwG5tpcD8lQM9qU+RRT
	2zFzzqbgHqj44HNhqr/hdZ32TLALrqXW/zn9w8UHoA87WU6eq8B8qTqs=
X-Received: by 2002:a05:620a:1720:b0:944:6d8:9c52 with SMTP id af79cd13be357-94ae6db111emr159348585a.57.1796954118545;
        Thu, 10 Dec 2026 17:55:18 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:18 -0800 (PST)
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
Subject: [PATCH v3 1/2] llist: add __llist_add_local()
Date: Thu, 10 Dec 2026 17:55:01 -0800
Message-Id: <20261211015502.55084-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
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

Add __llist_add_local(), which sets the next pointer of the new entry
and only then makes the head point to it, with WRITE_ONCE() and a
barrier() in between.  This orders the two stores for code that
interrupts the writer on the same CPU.  It is not a memory barrier and
does nothing for readers on other CPUs.

rethook_hook() will use it for current->rethooks, which the stack
unwinders walk from interrupt and NMI context.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 include/linux/llist.h | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..705c7dc7c14a 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,28 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+/**
+ * __llist_add_local - add a new entry to a list that same-CPU interrupts walk
+ * @new:	new entry to be added
+ * @head:	the head for your lock-less list
+ *
+ * Like __llist_add(), but @new->next is set before @head points to @new, so
+ * an interrupt or NMI handler on the same CPU can walk the list if it reads
+ * the pointers with READ_ONCE().  Not safe for readers on other CPUs.
+ *
+ * Return: true if the list was empty prior to adding this entry.
+ */
+static inline bool __llist_add_local(struct llist_node *new,
+				     struct llist_head *head)
+{
+	struct llist_node *first = head->first;
+
+	WRITE_ONCE(new->next, first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+	return !first;
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
-- 
2.39.3 (Apple Git-146)

