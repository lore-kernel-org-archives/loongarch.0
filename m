Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620349;
	b=StzLkW6gBehxgzdVrKRWRQ5+i6IcdfhhvalH4r7symExIffL9XE1IYO9fykk3lLtJfYf
	 5wZDpGBBI/JC3bdgUsEVuF02Ujp2UpepDTCR18msLRxFzYs5rW96C8w4ZVBlq/EJHxVmf
	 bud3tz+9YgCpQAXh5Vw5UuLU+9SudS/gOFWopxN2hI2Jk8t4ykZCnTuK5NBO5IMPn29UC
	 POK7STUsDv9tOGAYxWKRiByQWKqReHQvrWRQtgnde9CYQryXEgpG/LV3lKQE5FdZwW1uU
	 H52QOA/PonL+A7vutNdagfzCX7brve1ACOAJ2GOvjirFCbr9sKmwu7jvNogVUe/lZhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
	b=Ii94WLm8BFnT8bPkv+baUgMm7JN7Zr9rekcpW8zpw2TQSpR7oD0bmD/QaVPIur8YAwtc
	 FBPz31LhgLn+CM0gSvb/u/gsPsBa4Z5kRtGIuayiGJH0rKIjNll76fQR0Eksah/xw3kuh
	 y9ozj6NVaGqZephKF9hT7JLJ4F94roKroSW1/UeUM0svuwYP3WzE7LGtSKyQCwM2N6UQA
	 rX9E9sMtYh1c0ZBf0djKAJngAhEvDNB+7U4h1vJOvuBAn5dWGugcT5t0lTgzFkVscG5X1
	 rf0KT0LSfgZ5t7tuph1Sn7GwI2yNvW84egDQd+TNFc1/OEDD7KzxOpbMnscu9noWAlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGknF6fi;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87FB606A681
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 05:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87FB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGknF6fi
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b3fa8df5c4so1340909a91.0
        for <loongarch@lists.linux.dev>; Sun, 06 Dec 2026 21:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620348; x=1797225148; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
        b=xGknF6fi2NS3Pb1Dwjv3ke3zdtghxD+Fn3vwQocL6pyK1FNSv5LPWYw9b00xeQ7XfR
         5kcLYEPRHsJ5xafheSCtA/0Zha7DNTSh136HhHRhq/x/kTekzc9OxtU28dZOkP/KIOXf
         xlO+Yfb4zLHeavO3qeeCPzBAfkjCs7761VbGSFnDJnKBSSu4zZ+4egxvxgAacf32MdLK
         uoP+hYmIFt5wQRt+QZKqvghxvdJXI0V1DXZCBnXr8uDjm1ReqZ3RxvsBmfgsGJ00M5FI
         woOL9QOXN9YcWnyzOwo+PHOvUFvA2lcBImLg6zjFM9WGfsmLdZtHrl0mno+LcUouLQQX
         30AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620348; x=1797225148;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
        b=zhk1idTw9GGzEmynH6GMkn0iVpjO50qTalF2wDdJ8fTwRGmPbQHizvtqcYbicroPW+
         Qu+vO0q2zmyy1ePAqUjpCcG1ULOsh2TU+bmNLo9gAsor/CEaeI8k6GlH7vZtCkndtfuF
         1XJ02OvCMckpqW3F98tlvGD5BU54iGgML8NW8AchA+98zcyMwnWpMGWYmgOhOaHTtpCr
         OJo0coeJzgYNlqB8G9wwlkqBHCJHa3DSqoxmbYoOjbDpzKCUJ3wVXrxRtB+K1ABcGovD
         tj5QHySShO3c9Sk9Mb3Z62IDXVoJsf1nk1hJpoRB2PxPgvFpAbmAxFrxoSGopQiOXQC+
         fCtA==
X-Forwarded-Encrypted: i=1; AL+hErF8PEPlUGJmmVjOBNLIWTYHfhNHyvI7WQCDqJjhMRS2jH5GtIioufkAPLLmfJfTdSruTNvbs6o2Oms=@lists.linux.dev
X-Gm-Message-State: AB4q+uFOL1bf6d2m3VgyJ9t3+wJPmTE4X8OpFbW75IugxlHVXsQv3jKc
	oC3YMMyGo4C67aMbDQnDbZKb2cG+7wulXacRcym6TiPJD38eCJDsrwJm
X-Gm-Gg: AZFdTZe0xmqzFlm3bM0R9HUvAvju7RDX2HtylC0f7FJAlpfY99s4sjDlS6P7i/QeDSA
	xuAb8ftL/m8nji25C517Iz9DjPmD9o4zN7Vpgube2RBY3vF17sgOBqneAHGJ1B/jGL9WPYJiHCS
	ZjyfXudnKqWQyP9VQj1LRQuB9f+OMjty7dgnCl0oIh9/DmroYRT02D35XEt3axrvgKTQWlKPl3a
	RSjO3Xoa6Kni93rHBVre3tXEJqOuzBs9uz0t2QoFDqZFr3jSGTBgQrMkXzkwLAw+HTEhdGGncZr
	a1CVKDdyUUaS59VuZB6UpT8VjBYUCAxbMmt1OZDBFuhQioTqeJ89KeLTF9LJcz4tUcrKQ0FTweA
	sqY2RmwAC69UZx3cb/JyzIKhAV1vPcyFR7qGY3wEQgYmqX8dS5XrBx+msxLcc5Ypm/+hoAZ+hkA
	ayoTe3VgOnmfMJy9V2x1JeCUZXTPuuV2CqLQyInNtEhhkyPWrU/PQmgDKr1HOtiq5VF/OtcR0VC
	bfsYWbnq3Rx27BslOcj8928kenl+ZrAQlh82iCvlGywT4KMNdMQxSCsKdTtwMENylu6c3MKY2ZP
	SZiT1tz5G6W5wMebSylZ7Xbi1DmzVq481vQ7T/qffQlR2I8IVcnfLqQL0ajvwSlEikIUJt1R8yv
	1NEyzyLiTRG1TLiz07CS1WGCLL4i8/EXiPqdQ/yVyTyXrds8Qd1DfVUetbdZi2ePGzA9O5U72vr
	rcVvqXtGEE0w==
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr8533113a91.40.1796620348168;
        Sun, 06 Dec 2026 21:12:28 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm6507188a91.2.2026.12.06.21.12.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:12:27 -0800 (PST)
Message-ID: <1fd5f6e4-f065-4bce-a6bd-9e8a5c2cee38@gmail.com>
Date: Sun, 6 Dec 2026 21:12:22 -0800
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC net-next] ppp: remove BSD-Compress support
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Qingfang Deng <qingfang.deng@linux.dev>,
 Russell King <linux@armlinux.org.uk>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Geert Uytterhoeven <geert@linux-m68k.org>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 "David S. Miller" <davem@davemloft.net>,
 Andreas Larsson <andreas@gaisler.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Alexander Sverdlin <alexander.sverdlin@siemens.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Ryota Sakamoto <sakamo.ryota@gmail.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 Paolo Pisati <p.pisati@gmail.com>, Kir Chou <note351@hotmail.com>,
 Jan Kara <jack@suse.cz>, "Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
 Catalin Iacob <iacobcatalin@gmail.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jes Sorensen <jes@trained-monkey.org>,
 Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Carlos Bilbao <carlos.bilbao@kernel.org>,
 David Christensen <drc@linux.ibm.com>, Ard Biesheuvel <ardb@kernel.org>,
 Niklas Schnelle <schnelle@linux.ibm.com>, Mete Durlu <meted@linux.ibm.com>,
 Halil Pasic <pasic@linux.ibm.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Julian Braha <julianbraha@gmail.com>, Breno Leitao <leitao@debian.org>,
 Taegu Ha <hataegu0826@gmail.com>, Norbert Szetei <norbert@doyensec.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-omap@vger.kernel.org, loongarch@lists.linux.dev,
 linux-m68k@lists.linux-m68k.org, linux-mips@vger.kernel.org,
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-s390@vger.kernel.org, linux-sh@vger.kernel.org,
 sparclinux@vger.kernel.org, netdev@vger.kernel.org,
 linux-ppp@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Paul Mackerras <paulus@ozlabs.org>,
 Julius Bairaktaris <julius@bairaktaris.de>, Roman Smirnov
 <r.smirnov@omp.ru>, Sergey Shtylyov <s.shtylyov@omp.ru>,
 Linux Verification Center <lvc-project@linuxtesting.org>
References: <20261028063452.25812-1-qingfang.deng@linux.dev>
 <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Content-Language: en-US
In-Reply-To: <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/6/26 21:03, Ethan Nelson-Moore wrote:
> If you fix that (just replace it with "Deflate compression or MPPE 
> encryption"):
> Reviewed-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

On second thought, that's confusing (MPPE uses the compressor framework, 
but adding it makes the sentence seem wrong). Just remove the list of 
compressors.

Ethan
