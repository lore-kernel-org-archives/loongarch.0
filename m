Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.74.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795984298;
	b=ICqzHFjLVjHNEoJiX2PUCEk4L0YbhtTFfkHYVTyzlMxAepdm5RjGW4YMscLEqplbVDal
	 prCd96bxCUFvoShGM0pjrpdv0pJkjJEjaahfPFRg4HKbrBIPbqdJ4TjmmXO1m97HVGp9L
	 wKWR7yewylEhVFsVcl4/6Ms/BEMzwl0TmuWdbQnqRic/I2A1wGiAdAbxgiLdMeljRvOYu
	 D9eCTAQcgiE+9sefBbrITEAPzU4FfRXKbdq1bZpVyZbxdnYusATJS9L94bzCvjtlK7Azy
	 tk9V4+vI7QL1y/Do6RH+c9A9rVorElSvlzkS08lelc2VamCin4Mm5eiEXUW1fY/p4vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984298;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=LToB2a60+RI4GrNKL5b8A2apS+5oPA/nX3aSBU50yrY=;
	b=z+Z8jNYWykWMKCkjlXWotzE1pILFrAJvd5S7BUoY9hC4IRCxxiuFXH7YUCw1ibKX7qHT
	 XGVEMJFQNIUwfipcVkGkq3xRHzs7Vp03ZHKkcyxd0JU87YyWmZ8m9irGnp2UQPPjAJ3vR
	 W2mDU4gm2crDNT3p/vPdhLRgLtQzFD5YHDHhQtvhvoWJ21RakFxRI2OanVIktv/ihO1zs
	 lzTG/ueQDxq86pHuMzmSde7/lcfhAku6NgBbPaOaVTu7Ph2PD+qdUfHJPM6IRUy+zRkeh
	 qXp7b++IiHS2/4UR2ER4QESNsvJyAt4G33s6MZF4rXdEaGen/exkIaxfcfoZRl0FOFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="fA/IRdZg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.74.77
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazolkn19013077.outbound.protection.outlook.com [52.103.74.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C38C606A331
	for <loongarch@lists.linux.dev>; Sun, 29 Nov 2026 20:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C38C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fA/IRdZg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mKsVu+E2AbimmYUV2dQFgJgtC7apanY0a4Ep70Y0J2r83usaDZbAwwELmOhxz5O+/LTUtpGmgtN6QXtHFfU9fyxpZ4xU+w7Y+0D6fdLWgr/aBOJ0/nZZFm9tC7hAIVbUuMXxY3O0i3O7EDMf/dV565eRKrGS/kXTiNBU8QXsbWl7TaUW9mkb2vTF82xMHa2IwNWoNE8Z2azlI7dwIwoFCJzMOmco3j8o1qewX1yrjTqs1xLC4PqcFZQFCQ0qjPdh0sVeGtmyWeGh9+RNICq2paur3rV6YGI0VmeZvxt72Y/iyumPNqYwUoezzV/ddRwhsdaz0oqTWdxTTLtGPVwZug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LToB2a60+RI4GrNKL5b8A2apS+5oPA/nX3aSBU50yrY=;
 b=yZqhf2N/p2ZVAQG21jCoklyCY9cKNmY4H10+JE8CYIbMJxAPt+9RZ6MBABEbZ3F0QZatIhXSJivy67CAdtCVizQy3QGHIRPpE9FvbALnUmjYj9y6En7bkfa7oLSZw/KbNZTKG75nnpnBkBZq/cAG5rVCUgTHGY4BdnrENDGwao+vbCELLUF3AqsqSv7+E3keULiufcaeFT5LfXfgy2cBUoXqeqo1+d9C7mTliJicJX51PddTJYwD8SSqKLpjYSxyh/CbaP5s9pVV6/w0C2IApHxqLlQSK6uOeVBle11DqB2xmKy+IqbfPA6muNk/MYCe0RMOzBevYPG7YxbqhqEP6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LToB2a60+RI4GrNKL5b8A2apS+5oPA/nX3aSBU50yrY=;
 b=fA/IRdZg3tlFvfwrxnxHVBBYBRWvxyF1FpxFrRuMbHIA80VUv4oW61CLE2AYdbWg29QzH73MmtlJLsgEzQ/CO4PP/RVhL9HtxbnUb3oDDXQOT1GnWAabjE+5C80KjP4CHIBwS24y7Emkheq47+LG33sJFMf1aRTzF1hOtIU4Yu8hXEVYXOv3YN7sotedk9JbE5OoZpgnY2/QGKgU16+CqN2/yuOPf2KAsYDR6hUPOPwwBKtnwdXtefkl6sTyzsKMsyMlDHHhk2HY1ijBuy1/oUVhP/PSZam+BKDTDfanedplZGbq5p5WkGlD4f2EjLQosNMsOehGJJbwFAJyznw3Jw==
Received: from PSAPR03MB5640.apcprd03.prod.outlook.com (2603:1096:301:61::12)
 by TYUPR03MB7086.apcprd03.prod.outlook.com with HTTP via P2P; Sun, 29 Nov
 2026 20:31:33 +0000
Received: from PSAPR03MB5640.apcprd03.prod.outlook.com
 ([fe80::a7a8:9b1:b466:b1ea]) by PSAPR03MB5640.apcprd03.prod.outlook.com
 ([fe80::a7a8:9b1:b466:b1ea%4]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 20:31:33 +0000
From: Shirong Qu <qc_n3ep@outlook.com>
To: Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] LoongArch: Mask FCSR Cause bits against Enable bits in do_fpe()
Date: Mon, 30 Nov 2026 04:31:09 +0800
Message-ID:
 <PSAPR03MB5640B343B6FB08C5B15BE2E2D94F2@PSAPR03MB5640.apcprd03.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0015.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::10) To PSAPR03MB5640.apcprd03.prod.outlook.com
 (2603:1096:301:61::12)
X-Microsoft-Original-Message-ID: <20261129203109.630102-1-qc_n3ep@outlook.com>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: PSAPR03MB5640:EE_|TYUPR03MB7086:EE_
X-MS-PublicTrafficType: Email
client-request-id: d7571200-ff58-449b-91fb-00226a76271b
request-id: 7c6b63e1-c1fd-47d7-b2ec-08df4e57c1d6
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|4140399003|39105399006|260925184616899003|19101099003|19110799012|20031999006|8060799015|25010399006|5062599005|41001999006|15080799012|23021999003|5072599009|12091999003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?o9dQknX44PeFdIeADNZu9G+iu1TSFqwMaE0gcJ7pUGjRhLgOLJ/WQX3yimzO?=
 =?us-ascii?Q?tNMibFtX2J3G0s2ykGPVuVsK9rRV+01r9PX+xvAEHvjaGqGhAmsJ87Grph+V?=
 =?us-ascii?Q?zrYMGr8pmBHXszOglBcC0069Ab6A9hW0lR87TMkNSC/EdL906ej4aBTn1aeG?=
 =?us-ascii?Q?wZbUdKTpLcrmSPrFVDQDQdA+zPX8mCZ5+orLFY72akORDjtTlJlyq51HHKMQ?=
 =?us-ascii?Q?GXQleUkBA4OVOS8AhCCCqGC3DS+/5nOcN5mP5z+Rq3YvUOK+OCctLDmaT2Rd?=
 =?us-ascii?Q?LPhUJIBV3kok3KkRTAtDGPfocojEZVLZF4MAVZvgyS+eMjFAbHynIwwGNRsK?=
 =?us-ascii?Q?wIBwobHg63J0CHkf7beDRMbDYRxpyNWfenUpUZ1u3ANBgumZvoI2Zrp1TdXd?=
 =?us-ascii?Q?1eyyd+W7Ofvf1Ws48Pf2VPA2hL02z3JKTLkSk7c3XsWjpxSfmzdf5TrQ64MT?=
 =?us-ascii?Q?IDKAq1BCS0GgdYjHnVq1HNAZymWn0Vj86ADBi7sypPXjqVoxZB8AMgILjB6K?=
 =?us-ascii?Q?Qf6t5WQtej6SJvBW9yuhMtPpWWYyaDjYN79aczHHR1q6GyNGaTXguo2s4yLD?=
 =?us-ascii?Q?EHNimqEahqMIC6VBvjZHlrZ1hwY9Izi+xXvuLCH029hQy2pY5ijeIz4c4aN0?=
 =?us-ascii?Q?WTqp1uQpOrp98PNBy7AOobjZQ/bLfNMXMavONGx2cQgm75lUtYToBn+OZt8X?=
 =?us-ascii?Q?YObZW3l7SfYpniN+Y5rw4JjpIbl1p8XvUiCXgwRVsYyt25Xwb3Chs1y61/Ox?=
 =?us-ascii?Q?g4cLXlDuRKjSbL//bSSi4187+8uhFCDd0u3lvIBQSndrkJYelwkw0Lq0qGoF?=
 =?us-ascii?Q?f3Dglh1DnO0uT0u+/fax3TkC/ImLJdD2W977QAnyz4GhH+8TUe1uzVisPZ0h?=
 =?us-ascii?Q?/mUDo08KRk+CvkodToVzsCCzIZdAaFwV+nGF9P3qJjOcRSEO/W1pxnVBvJGk?=
 =?us-ascii?Q?4mOXGh0PJf1KPghbwmqDL+b5UhNNeuM5f6wQfaugSmKxwGY6f5hv4gmXyJQ/?=
 =?us-ascii?Q?8CwUSe+tPtnno0j6TISyqlrQAlb7TIIAiRYodBAeH6JXUk00sIsFMHFCU0BU?=
 =?us-ascii?Q?+6wOhcui?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?J3FNuEOKEtQetD4lI+ojkUU2RiOQ7QL5AWwrid2aFW6oFw9yu4ayREs3auWj?=
 =?us-ascii?Q?fs+3E3e0+Z4FDX4FtXcjSMHxSGbSK6nNU9jidyBS72/hGMUUhD3/HmiKULYG?=
 =?us-ascii?Q?WodUsRK18XcQBNkFWLFu6dm+s+AsPv7u1Mf+qv4+pvMgfGcBK7oGMg0+EvMd?=
 =?us-ascii?Q?bjJbYf4XIrqugFE0Dd5DX6vnUkh55lxnw+uZkn2WjyTnpYvRf34X99t1cLQG?=
 =?us-ascii?Q?WCzVmfWnGGdq2T548987JKhvcZ3q7afOsCEc+Q/tXgiN0IQHPqXg+0WicoZq?=
 =?us-ascii?Q?XiiNcZF/a1JAHQkm/IUV8aGYQoPJ2ryPGLV5uSOQALvkRM1pXOznJxhSXknx?=
 =?us-ascii?Q?Tt45DnPARoYdQ5JS89tSOEzv0QUENwPgjmz/HBNiJd2Dxq2MTbu6YDzAcOvW?=
 =?us-ascii?Q?x4E6omlXd56FpjBuMFarwMufGuEmvoXIDguC/0pXokMGUuk97lSdgAAc1Cpk?=
 =?us-ascii?Q?oUpVIP+mKUo5aS/q5DkBCwvkaODVL6c2d/G7+GgY9rlBlmysCpqFv2Zi5dUv?=
 =?us-ascii?Q?4lxVNh9Z2OaWLcnOWchU3t2uBnIinn0NrSXrNzLQJDOf1ts5SONr18CL/alR?=
 =?us-ascii?Q?ptkh5eznm+2157M5fgdmtD5rR0yMjegMNCyClsNv4zCSU0lyLFzMt4+9VkPz?=
 =?us-ascii?Q?wY5sOb1HBEVjTehgEfjMckFVNkorRUQxVEu4wTogJm7TSEZ6qCPU2f/Pg3UO?=
 =?us-ascii?Q?7P1SKGCl6sgaW5dM2t13d74IXSpftrQoUh7shA2Zch1F1lrTUGbfkl+RBBNG?=
 =?us-ascii?Q?EIUr2X1I1CTDjHJBHkaaYqCsh1P5hU61tYZBLH81n15JNtQ7I2I2d8qIknT1?=
 =?us-ascii?Q?oCahRSzVhWRL2nau4b6zI6qAH1guRwOOpyvmHg4+97Xy6kKSZGVuhLOwakTt?=
 =?us-ascii?Q?5wqtjDxEj9ocq1Ge4met1a/2k3DZATcOQpDUEHiCZ48l6kiwIGwkV7HqEGN9?=
 =?us-ascii?Q?ADKwYZ31h/S783Kv4Ax3m/fLqQIuVxyCEhTVeKZ5tLYamkpvzqY4GkpqYaZc?=
 =?us-ascii?Q?Ec9XIjyoZm8A2Mu5D5vN4pbz35VMZximSS+iWfsMQtyjNDrv3SvcfKyRe4Xf?=
 =?us-ascii?Q?btwbQFqwwZWplDk331MRV+liPtYE7WPiA0Z3lzqHVYAwTAkkzSspqk6YT/yx?=
 =?us-ascii?Q?ciboW4qpijVxGqbGm2YLO4k2AmBi9MXw7h1dHfAVrtli1XL6PxAkBHmtDPO3?=
 =?us-ascii?Q?XWCqAO2OXX+XOp0o2Jb4GDt8clFavL3weke0L1E8Qd5z4aEFI8MF5mkWGJtK?=
 =?us-ascii?Q?cCGW1ChEOX/pe/vA+UGbNHCN381C6+oz2G+oiV3oexj4vM5ZcI7guvodeWvF?=
 =?us-ascii?Q?NdFXkBxZFE7magHjX+2zJ7NWOWfAoQ3jbPCf7zruned5DuEagV+Ow/yzOW4V?=
 =?us-ascii?Q?O+EKeI7HwHPPmSwPBPpSo5Yk/GGW?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c6b63e1-c1fd-47d7-b2ec-08df4e57c1d6
X-MS-Exchange-CrossTenant-AuthSource: PSAPR03MB5640.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 20:31:33.3076
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYUPR03MB7086

force_fcsr_sig() expects its fcsr argument to contain only Cause bits
that are enabled in FCSR0, as documented in the comment right above it.
However, do_fpe() clears FCSR0 using mask_fcsr_x(fcsr) and then passes
the raw unmasked fcsr to process_fpemu_return() and force_fcsr_sig().

Per the LoongArch Reference Manual (Volume 1, Section 3.1.3.3,
"Floating-point Control and Status Register", and Section 3.1.4,
"Floating-Point Exceptions"), FPU instructions update the Cause field in
FCSR0 for all exceptions raised by the last operation regardless of the
Enables field, and trigger an FPE trap when any Cause bit and its
corresponding Enable bit are both 1.

Because force_fcsr_sig() checks Cause bits in fixed priority order, an
unmasked higher-priority Cause bit can shadow the enabled exception that
actually triggered the trap. For example, enabling only Inexact
(FPU_CSR_INE_E) and executing DBL_MAX * 2.0 sets both Cause.O and
Cause.I, causing force_fcsr_sig() to report FPE_FLTOVF instead of
FPE_FLTRES.

Save mask_fcsr_x(fcsr) in a local variable and pass it to
process_fpemu_return() so SIGFPE si_code is selected only from enabled
Cause bits.

Cc: stable@vger.kernel.org
Fixes: 0603839b18f4 ("LoongArch: Add exception/interrupt handling")
Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
---
Tested on QEMU loongarch64 (virt) with a standalone user-space test that
enables only FPU_CSR_INE_E and evaluates DBL_MAX * 2.0: si_code changes
from FPE_FLTOVF (4) before this patch to FPE_FLTRES (6) after this patch.

AI assistance (Gemini) was used to help investigate the issue, draft the
patch and changelog, and build the QEMU test harness; the author reviewed
all changes and verified the test results.

 arch/loongarch/kernel/traps.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.c
index 20ce2c8d77a1..160d9c19d540 100644
--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -516,6 +516,7 @@ static int process_fpemu_return(int sig, void __user *fault_addr, unsigned long
 asmlinkage void noinstr do_fpe(struct pt_regs *regs, unsigned long fcsr)
 {
 	int sig;
+	unsigned long cause;
 	void __user *fault_addr;
 	irqentry_state_t state = irqentry_enter(regs);
 
@@ -524,7 +525,8 @@ asmlinkage void noinstr do_fpe(struct pt_regs *regs, unsigned long fcsr)
 		goto out;
 
 	/* Clear FCSR.Cause before enabling interrupts */
-	write_fcsr(LOONGARCH_FCSR0, fcsr & ~mask_fcsr_x(fcsr));
+	cause = mask_fcsr_x(fcsr);
+	write_fcsr(LOONGARCH_FCSR0, fcsr & ~cause);
 	local_irq_enable();
 
 	die_if_kernel("FP exception in kernel code", regs);
@@ -533,7 +535,7 @@ asmlinkage void noinstr do_fpe(struct pt_regs *regs, unsigned long fcsr)
 	fault_addr = (void __user *) regs->csr_era;
 
 	/* Send a signal if required.  */
-	process_fpemu_return(sig, fault_addr, fcsr);
+	process_fpemu_return(sig, fault_addr, cause);
 
 out:
 	local_irq_disable();

base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
-- 
2.56.1

