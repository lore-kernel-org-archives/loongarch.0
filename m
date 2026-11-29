Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923888;
	b=2f2HidhjzO9z6HOw/Ft9rH31sbqSb5WalLRXKjI9ctRRzRqp7af97sPmZiVTD1YNx10g
	 mU1MxhL81Z7OJ47PkvYpnxTBDKZk/a3VtFnsfiBe2YI2VOxH+Z96TuFDw32W05f8kSWKO
	 wpyz6ApaR8FWbDA0QkAHlWTokv/Gplwm+AVtQkWvVWViFH9CwQd4IR2ziihGHDHpNb6na
	 Gr1URR5Bdx+5fbHOfO2gCU4MLv1SwK5lc3Rw6WXeNJnDnc1i1+vnRLocsjzk4jxbv0Nvd
	 Aro5oJ77AtR8zbJtPGwIOddqj0rLYB19jQ+bdG7jsj4kQ4khpRyXA3R9bUjrJyeG+WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923888;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=GreEItQ/PJ13Nv/8NIN8EKNImfDsGOaL4BvE9uIvNiY=;
	b=K0zBKyOEjDiBe7pfON3jKxbEiQ5T1TYgtV71f8WS1L+9DsL5UK/+1iIMfI9sE+9WZHVz
	 xEQiQH/QJwrbTgTWwNlrMH1Tfn651SR1/iWQKa9w8Ss4t6E3SdrQnbK5ZJ4jL7OksKwhD
	 JcrsNBAqQPWwTwu0HAQw06CSnEpByLdkNjnIJIAfdxyTVRE6XmlPkIpcP3nb33a8DzqGh
	 hLXgFhwzdoFlzWwIu1DXxJUZ/Tu0O7If6ZgKSqcvheYVthSfUYXotYbnKBtrKpopaYbb0
	 XJNkUi/V7f1hbg6wbVdPW79TZ0Xdkem0pvdYXU6oxY+aBXKFm8ixKbFloRzmNcPsVPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D511E606A323
	for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 03:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D511E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [112.96.228.60])
	by gateway (Coremail) with SMTP id _____8Dxl7WrnwtrPusjAA--.8191S3;
	Sun, 29 Nov 2026 11:44:43 +0800 (CST)
Received: from localhost.localdomain (unknown [112.96.228.60])
	by front1 (Coremail) with SMTP id qMiowJBxJs2gnwtrzAM4AA--.3027S2;
	Sun, 29 Nov 2026 11:44:43 +0800 (CST)
From: Hanlu Li <lihanlu@loongson.cn>
To: chenhuacai@kernel.org
Cc: kernel@xen0n.name,
	loongarch@lists.linux.dev
Subject: [PATCH] LoongArch: Handle faults when saving and restoring FTOP
Date: Sun, 29 Nov 2026 11:44:33 +0800
Message-Id: <20261129034433.95323-1-lihanlu@loongson.cn>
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
X-CM-TRANSID:qMiowJBxJs2gnwtrzAM4AA--.3027S2
X-CM-SenderInfo: polkt0tox6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxJr1fWrWrCrWxGw4UGr47WrX_yoW8ArWrpr
	nrCFn8Kr4kKFyfAa4kta1UXa98Wa95GF1aganxtw1rJrn8XF1DZr1IyrsrWFya93s3CF4r
	WF4rWa1a9a1DCagCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUyGb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Jr0_Gr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4
	xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v2
	6r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCF04k20xvY0x0EwIxGrw
	CFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE
	14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2
	IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxK
	x2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI
	0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8czVUUUUUU==

Shyliuli reported a kernel oops in _save_ftop_context() during signal
delivery on a Loongson 3B6000. The FTOP store to the user signal frame
runs with page faults disabled and has no exception table entry. The
corresponding load on sigreturn has the same problem.

Use the existing EX macro for both accesses so the helpers return
-EFAULT to the signal code when the user access faults.

In a LoongArch KVM guest, a boot-time test observed -EFAULT from both
helpers. On the kernel with just the fix, all eight FTOP values were
saved and restored correctly across 64 signal deliveries.

OpenAI Codex assisted with the patch, testing and commit message.

Fixes: bd3c5798484a ("LoongArch: Add Loongson Binary Translation (LBT) extension support")
Closes: https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594
Link: https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594#issuecomment-7242272873
Cc: stable@vger.kernel.org
Signed-off-by: Hanlu Li <lihanlu@loongson.cn>
---
 arch/loongarch/kernel/lbt.S | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/loongarch/kernel/lbt.S b/arch/loongarch/kernel/lbt.S
index 71678912d24c..208abc82960d 100644
--- a/arch/loongarch/kernel/lbt.S
+++ b/arch/loongarch/kernel/lbt.S
@@ -118,7 +118,7 @@ EXPORT_SYMBOL_GPL(_restore_lbt_context)
  */
 SYM_FUNC_START(_save_ftop_context)
 	x86mftop	t1
-	st.w		t1, a0, 0
+	EX	st.w	t1, a0, 0
 	li.w		a0, 0			# success
 	jr		ra
 SYM_FUNC_END(_save_ftop_context)
@@ -128,7 +128,7 @@ EXPORT_SYMBOL_GPL(_save_ftop_context)
  * a0: ftop
  */
 SYM_FUNC_START(_restore_ftop_context)
-	ld.w		t1, a0, 0
+	EX	ld.w	t1, a0, 0
 	andi		t1, t1, 0x7
 	la.pcrel	a0, 1f
 	alsl.d		a0, t1, a0, 3

