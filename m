Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.74.79
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798487558;
	b=L2KChdZGQOTFDn0+U8uHODM5BbdaFfyrGxM00yKOsXTrhoT9ZJvDxKXX1OhEe5HM9fi/
	 6anTtgr8zwiYgZ34Bz0vul28b1UwVrspK94bObRvBxYcLnIqVC5+Hg+9utz1kppVRp/ew
	 d/5QL+0p30pOodzJ3ON6mTGYMEPSrKBpl67Q11JRCKLmUjAYiZSOcKbbkL7CH5L+kueqB
	 WKH4haRuz9lz7sKO10cApUYBpttsCDIFk/Wmlv/xmApuX+v+jgxIzylaX3zdaPQBwtKnD
	 rCv4ES6xr6XPZs0ERceVwQW2/92xzN6/H8LITDUScaH6jCoJ1FQOBqA7hzhDu6TLMGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487558;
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
	bh=zYMswKFVjpsbV+5Dy9DPkgfxYRTtmmtjOK3FLTdoa4c=;
	b=y+v/K1aqf2VTkKmEVZcRvXN0hiH09j3dXzJAX1/NoUAwzGshpp6WprzM8nhTNEBlVxDF
	 gwALNmaSM4SI/JrI/6633+otKnW7e7SRQ+PBhjUjT2eE39B0bk449X6ZVKXR9i0RenpS9
	 0/OaCfilqXjzt8aYbH7S9vDVyHPiZUGqmvR/vk7gXR7mXpg3MwFcvw4giDIV8yefRM/l/
	 YZw38RvCf+gpRjs6cyGZSdyH9iyOd80Mb7oW8IcVz84wpd4zZo2YNA2fPHyvktbPMI5k6
	 mEKMhn6CEbytFPE5Y5gDpdZ3rNIbkZzgETrmL7hcTzjtKHjI7PfNEO5GPkgu+gKzapw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=jP+OjyvV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.74.79
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazolkn19013079.outbound.protection.outlook.com [52.103.74.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787AB606A31F
	for <loongarch@lists.linux.dev>; Mon, 28 Dec 2026 19:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 787AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=jP+OjyvV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Aj4S2Xup/Kz0EGrRh+ptdjaVR63RKXKS29nVj2a5uz0pADtWqEb5e9w6azzgA4yRtNqKKe1U1qjciGBY6/+93EZjF5bbYmNCj+2bKUhHodM/Cq4DA+LPpi1l6gVXzp1CjKUh+hMZf2nWKhCmSJvuOCNBs3JmHfu/6fHsnco1Ac4mjzydy7dv+l3qCbhl4wI4pemJydQX1SNUuy8oXMvZF9ihyIpNbP/xIz5cYDPsj2CQxrWJvaoRHuwK4nZ9zMZc38UTkQ3M70Ddm9G7Jz8HPIjsaekr6l5ZhKBZ5SDiQum4seFW4vUlHzQxIVHt4qVUT5FbC/2Z8B8JDCaW1YItOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zYMswKFVjpsbV+5Dy9DPkgfxYRTtmmtjOK3FLTdoa4c=;
 b=RxDFBNN8O8KPz+9+xM7X+p1+jn2VXnr6qLS+rP6Na3zCstLiA/skZKj4axZuz7B3BoN57ttiWw12BsnpUL7lVroC1rYqNMeDYASCJEy6+ekQp58iqo42d65H8RGbtNrBrcUYPOUac4MzDaqJnOdlo20UNdlbXnNHd+uixx2i6ESm9PqV86KQ5FXinCbE/hGMVjf15xbO9yV3SSZMnWM2vTpvh5UxrFCUoNY501MTEpWHRF62FrsuB5iziQgU8MROvhQkaB+ftzkxEoLB0DDNNV8RccPPG+ZtVlOH6odW0u2q5P36Y2ELpAm7vHQCH5y4tDzlpFkEubwIv82Yh4AgjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zYMswKFVjpsbV+5Dy9DPkgfxYRTtmmtjOK3FLTdoa4c=;
 b=jP+OjyvVRcj85sb1XrhQoCxrvkMB+TorVYZ27YAccgEAacOL49+a57LnYGcP51J5ngmkkIdhXXSXAEAxTxirBiAk/HKh4GvRHhIujz/fBDlWKMOBXum/8koNu9rsIGM3Zg9XtH8m809amsQjkJb21bvUANeKcUoliysqvPiHhOp8YoWZSEOlIRX0beWoZXUaj1cGGV2h88NvA1PrgldBZbfyRHfHu68KDa8ZoTWvl7F/NuT98DBHHrfmRN8+AL1/wJlwbKiCFfhJ2GwAMfzVtBejIUxOhb5YzG2IlONI8ozWYKlqcuO35c/l3c8gaFILVnsY5bE7vMnUUlDS+xIGHw==
Received: from PSAPR03MB5640.apcprd03.prod.outlook.com (2603:1096:301:61::12)
 by KL1PR03MB7152.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 19:52:33 +0000
Received: from PSAPR03MB5640.apcprd03.prod.outlook.com
 ([fe80::a7a8:9b1:b466:b1ea]) by PSAPR03MB5640.apcprd03.prod.outlook.com
 ([fe80::a7a8:9b1:b466:b1ea%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 19:52:33 +0000
From: Shirong Qu <qc_n3ep@outlook.com>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	WANG Xuerui <kernel@xen0n.name>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>
Subject: [PATCH] LoongArch: Copy full task_struct in arch_dup_task_struct()
Date: Tue, 29 Dec 2026 03:52:16 +0800
Message-ID:
 <PSAPR03MB5640C35582EBB83166A0DA15D922A@PSAPR03MB5640.apcprd03.prod.outlook.com>
X-Mailer: git-send-email 2.98.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0361.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:79::17) To PSAPR03MB5640.apcprd03.prod.outlook.com
 (2603:1096:301:61::12)
X-Microsoft-Original-Message-ID:
 <20261228195216.1275848-1-qc_n3ep@outlook.com>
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
X-MS-TrafficTypeDiagnostic: PSAPR03MB5640:EE_|KL1PR03MB7152:EE_
X-MS-PublicTrafficType: Email
client-request-id: 80e67dc5-9fb5-4d1e-9240-10af1c4689eb
request-id: fb723bae-ecba-499f-f347-08df651c1cb9
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|5062599005|41001999006|4140399003|25010399006|5072599009|19101099003|15080799012|261223233016899003|260925184616899003|19110799012|8060799015|3412199025|440099028|52005399003|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?usOmD5y8MzCQFQqdvdN+z/jsW7KG/GevU7wAgfGrseRGUslIptcMIb2ePhvJ?=
 =?us-ascii?Q?AEVHa+9LVe6CeCntyWoe7YQ+Aj6SNtBAnbUGUud/bn/0kH4xwV4RtibP9y86?=
 =?us-ascii?Q?SnJV3qXzf4O6E8bOwSMdKoMkotAsN1rKmrdaqB48qwRpLab5WNAMHsNo1GBo?=
 =?us-ascii?Q?d52JWUMqLpAkX5UggQbpY5u43z3MvkPyHFZjoPfg/szamoEJ7f1G7XR07hUM?=
 =?us-ascii?Q?kIr1t93x7hhMWJJ3yjkyRXaECXjI9hryRz18scJaoieSJ130ebBuMILX3VoB?=
 =?us-ascii?Q?xALKxjn4n2U/NXb78k/h/4GMIjB8syZfJ/rgKqqbvxtX70VQwmjsYusnlZfa?=
 =?us-ascii?Q?6ip06V2ahLAnfnFphn+17NOQWrf59nzbue8pCEX/Bx99OQX3+QU+XGGjaTiy?=
 =?us-ascii?Q?yQ48EbY+5PArnNyqPqtUzw2RqtUSAKJyJoxFV5iK1FHCDUFkUQ3N3eQ/vmDb?=
 =?us-ascii?Q?raFg/sXaS7/1Se4sf772jE5cvHt68LHWZnXnLZTuZsG5HO3BLrTGRZ7lpc+e?=
 =?us-ascii?Q?esMa8oV9SF84WMuoKq6RjG2ru7y9zyaRtjuO24Ygpe8XbwQ5wZOJB+Bjm4zA?=
 =?us-ascii?Q?pAx2L67To6DIhIpSWf0UeIBXUzY73ZeFrS362HeTepD0TNyVx0bfPCBPrN3l?=
 =?us-ascii?Q?9lUJl7sfX4bJwti1o2o2uGvqstZ9uPKaQePwBueyG843JOzbr07/nnwG6i4I?=
 =?us-ascii?Q?5VGdcyEgI6FvFWN+fRRlB1MFbxflpH/yRTyQ0SRhyEXP+7PRt3c5gLJ+BInL?=
 =?us-ascii?Q?JV+atAAW17DdhANJY/rmYrJ88wSmU55cCx6X9HV/f++J72OnhRe5KfW2gT5N?=
 =?us-ascii?Q?GZSFQCbthqm6p8MR9yNT5BYhzz7HdRpLzZXARoAszleFv94VkFih7jWMAg/L?=
 =?us-ascii?Q?lZqb7ivAD0S84Mp9t4zMLz1ztuOHf1tda9F5BiOa6B/RfVYYy0eNODTCh4oi?=
 =?us-ascii?Q?9G8lA3l/vTbgY1Auc49HrZCRLUSK/6QKGk8AKSFtTSojBotnjc+Xc5s4NuQq?=
 =?us-ascii?Q?JeB7?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mMJNLW3TK/Bzq/TygejciWmUTQnU6lZundUuB2TgPHSh/VQgfRCJAaGEHVA2?=
 =?us-ascii?Q?I2zUggBKsMuNtoxLvvJFRlUFu4TSxae1gRD20JaXmz+Dp1ulvp8Rp8PPLXQn?=
 =?us-ascii?Q?DO3Pf/DC47JpbCJOmBU33EeAdMIPuuZHET3pG1bG8qcN+ryB8/eqYejroe37?=
 =?us-ascii?Q?hdAWaCppidvYFWO1pIJGKT90SD/JQGm9Y0W+X06fKofdyugNhYFy4JzM/98n?=
 =?us-ascii?Q?Ohb7ReTYqgXPSguEODnIiWmsrUAWr36T7z4ffm12FqmpQK/CD7X4lXvp9TAz?=
 =?us-ascii?Q?UJgVbiUdcwGD4YyZ3jyHGDqVBoHCej/rGChXjHV9w2ZL7d2WWsFLxJTg/4+V?=
 =?us-ascii?Q?cNRMJRwIQrvWhuvOVeY3ZEb/veCqIbSChSBCjhCl0FrwGbBoA+igDrVtymhz?=
 =?us-ascii?Q?HacPwHITpPlmuXYeJBYunBuzQQkeSQf++ZXxSqx4SeLkdtQ30GCnjS9bHrKD?=
 =?us-ascii?Q?RkyRf7Zu3oWQT+k916VnjqHkipDIvmgstljf4VQYjXv85HZQ9JCD9XlGPX6B?=
 =?us-ascii?Q?hGp8Pvz9IxefeaxLqwGqsv/HJQGWFf1WOmIHBKW2eYTfmd9a0jpFbTpBuE8h?=
 =?us-ascii?Q?efZoR9aERvANJ/rv6KmlHr7tZTWL0Fp+WJWPO8lB6p45ruWKE1AXe7ERPD5g?=
 =?us-ascii?Q?yIydnA5CFLaw7IwL+Wl2Pe/wI3FBurutfYPnVj5kOGcglYrB1kzmE41/5nh4?=
 =?us-ascii?Q?kKx8v/WxKGcPelLUH6j1HsYsPktek5J/2PBGbLyvvWncGhqodAHjU97Dh1ct?=
 =?us-ascii?Q?1i8XPt1213TJ8W3adqRXkIsJpRndjbCJV5unac5JeVA2lv0sDxQL4Ar7OO4/?=
 =?us-ascii?Q?rYNjcjyhRY1SXoU53TpS0GhH99djIr4L2oc7w61Ftu1Jfc16bp5c5qxlhTvk?=
 =?us-ascii?Q?WhT5jxDdFDDJxqjJRrQM2m0pbXkEqPzOg3P49/V4Rmjl45IGOH083tz23KR2?=
 =?us-ascii?Q?KMWfSK/etOmgK+namEKI/OimarrtzpjqgFcUq3eFyX4FInPuiUo/DyubLP3Q?=
 =?us-ascii?Q?rwv6npF0XP1WgfCrVENm7Rmmkf5icrIXwQsg1gJgvPN6T4Z/0GSZ1Nr1e7w+?=
 =?us-ascii?Q?6dCIOpXo3CUPmje5V2NUbGrBIo9HWBAQ3Fgp0PB5bC8XEbdr+7MHh6QWrexB?=
 =?us-ascii?Q?h8ity28nf4FEMVRkY7rwZn8oyJxoLUrHebRFjojwGerC2ZNIZWeyJFM3/hpZ?=
 =?us-ascii?Q?NnoDpx6lN0lAMXrBzU89nM/KNl00S68Xf+TYpiOUtIbGhL+9Io0sb3fL5XUi?=
 =?us-ascii?Q?K+xUyWsaSQS6rdRVsDa5FWYFwGwh5WbFJL+Mr6n+Hz56b1bEglBb3bFuhmac?=
 =?us-ascii?Q?wq7J26y+pwjg5nbeOP7NVh3+OJE0K2o+KblqQvJgUBgzxylxjOd3e2Nu6zW+?=
 =?us-ascii?Q?RTwjHm22+om//4WiCvgi1eXnW5ps?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb723bae-ecba-499f-f347-08df651c1cb9
X-MS-Exchange-CrossTenant-AuthSource: PSAPR03MB5640.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 19:52:32.8248
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR03MB7152

arch_dup_task_struct() writes fcsr separately and, when !used_math()
and CONFIG_RANDSTRUCT is disabled, calls memcpy() only up to
offsetof(struct task_struct, thread.fpu.fpr). This leaves fpr[], fcc
and ftop unwritten with stale data from freed task_struct slab objects.

fpr_get() calls gfpr_get_simd() on 64-bit kernels, which copies the low
64 bits of all 32 fpr[] slots and then fcc to userspace without checking
used_math(). When init_on_alloc is disabled, an unprivileged process
can read stale FPR and fcc values from dead processes via ptrace
NT_PRFPREG. Core dumps expose fpr[] and fcc as well, and ftop is read
by lbt_get() when CONFIG_CPU_HAS_LBT is enabled.

Copy the whole task_struct with *dst = *src so no thread field is left
uninitialized. copy_thread() resets FPU ownership state afterwards.

Cc: stable@vger.kernel.org
Fixes: 803b0fc5c3f2 ("LoongArch: Add process management")
Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
---
Tested with loongson64_defconfig on QEMU loongarch64 virt and on a
physical Loongson 3A5000 LA464, running the fork and ptrace reproducer
as unprivileged uid=1000. Before the patch it leaked sibling FPR values
on both. After the patch it reads all zero FPR values on QEMU.

AI assistance by Kimi was used to help investigate the issue.
The author reviewed all changes and verified the test results.

 arch/loongarch/kernel/process.c | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/arch/loongarch/kernel/process.c b/arch/loongarch/kernel/process.c
index baa683fbfc53..d2fa5e0c6c88 100644
--- a/arch/loongarch/kernel/process.c
+++ b/arch/loongarch/kernel/process.c
@@ -133,21 +133,7 @@ int arch_dup_task_struct(struct task_struct *dst, struct task_struct *src)
 
 	preempt_enable();
 
-	if (IS_ENABLED(CONFIG_RANDSTRUCT)) {
-		memcpy(dst, src, sizeof(struct task_struct));
-		return 0;
-	}
-
-	dst->thread.fpu.fcsr =  src->thread.fpu.fcsr;
-
-	if (!used_math())
-		memcpy(dst, src, offsetof(struct task_struct, thread.fpu.fpr));
-	else
-		memcpy(dst, src, offsetof(struct task_struct, thread.lbt.scr0));
-
-#ifdef CONFIG_CPU_HAS_LBT
-	memcpy(&dst->thread.lbt, &src->thread.lbt, sizeof(struct loongarch_lbt));
-#endif
+	*dst = *src;
 
 	return 0;
 }
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

