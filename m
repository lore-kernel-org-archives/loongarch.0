Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796357906;
	b=N6dhxrlBgYRNNNPEKDw46RAwXleRs8jMJ0gjM5lmVDpYNjQQSEdRnl7JZN7Bt40KanBz
	 EYTlfopdI1Yuw5j4YwRe0E5slcK8yFrlKnbxzlw3QM/++1kmd0Am6aowjED4nWWZx/wab
	 96daq4Sm+TYfgtaIok9/Mf0pV2rweyuPiCYL/jC1m8eMYTtUMlWnKKhK3ATjgdrtWeWx/
	 eiKvI5IFKHiOuNmQWWWMTPjFYNbqbWyzTQMWo8TJCl1Xz+jZ9F+I2Wb2fbkVQ0jci6xo+
	 irlcz/v7fUGtEcwtk/f5V8nUO3m1mdct7V05kISlHXHJZDF4WvrO9cfQXYKJV26CLow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357906;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Iq61hm10aOGNXnJbLfRICHMGd6E+CehDzP7K/3gmy8c=;
	b=GAMa7TOGoLxsca4Ta4oLQbitQz+RazKRlzJw3ljQAUDBCfYtDetx2I6TTvEhcYjLorSn
	 mHC+0bv8CvZNK+Q8rTqgrVPXnhTyaV5rO9AybpHRCB73fKZo62BCjSflgf64+aNJjsCVp
	 6VTVapQwdw2rhDGN0FQdYAFhrVQWN7zXZ/YPV173RKFGAix8SIie5cBogxaa+PllM2lqW
	 dDIkjQnXPZuY3FAe3wJ2DK/hUBZb5WeHWRrqSWCprkxYoJhPuV1wP/AIjxg8F9yHa6VmQ
	 CstCwNLZJLgnW1slgVEqAjWHF2CbjGDq2vHoVQWxaY0I8T6PklifkHtLkaXBQgsKrrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=T3MrT8JQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.53
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011053.outbound.protection.outlook.com [40.93.194.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28066606A687
	for <loongarch@lists.linux.dev>; Fri,  4 Dec 2026 04:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28066606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=T3MrT8JQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y+/R7Xq68rb3RzSqOuFZvXYFWqXTusGzJVpIrmUiefbPRxsr+IqRqTFWjpa7jq8l0dOrQslAVNvJ8ZbSfiCeZS5cK+fbc6fKoa3AGQm3w0HJn7UT2ckCdSPrIW8RMlqukeRzCD3x3PMuLjTZcSRWvu0BF55eLSC74bjcWaGgBTIJjZANpYPIsSiYuqJQB0yHm9nhnjg/2Nq2np/tUqcsxHVy9BecctdzsFPx6LiLDTju5PYYF0+slSvAAFo2ljavv2d69S3ncMHqzoZlN/60l0Trl1uC5aKx22YpJLQg2XJbiKLFXJZSWp6klUdad2vVDN+RxwFhvgug48jUOJPqiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Iq61hm10aOGNXnJbLfRICHMGd6E+CehDzP7K/3gmy8c=;
 b=jMtRHX6ZVevSfCkiNSp6CNsHdKzZtI3yI7RiGo3nksRpgbvD5z/uwsgOpzcPzLsbRLlcEgPhZZJcaCtfLLpN1UEn1eyNev7fYOd/yFn96uO/BZMXT7Eg3qTkzLWbzVH2H3l+Qeag6kgDeNStZx8E3Gsi4HY8mztPxJ+0IOC5njk9QrYhVAQaI5GFfbgJuThqzLcsX9rPlFkwzVgjLlXNtfq6OCLkIyAmMT8imZHE98p5YhOUMe5GXXNef++YI7uhJQuUxrUbJwMk2P2h/JmQEpMoLPNwatXi+JCDHSXHHl7Nod/YJzTQXek7DPfS2/GC5tt3GYcR2tzY9d3bNab3Cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Iq61hm10aOGNXnJbLfRICHMGd6E+CehDzP7K/3gmy8c=;
 b=T3MrT8JQhRv575ADuJK2e3+RakYT1ofSGtX3us3u32Lhhp4RF7DHnSF6en0ZDiA75AmyP+DhFqdBz0iZcKRm/J438g26Ko0PejdPmnhrKKBMGP5Utcp5bYqJ4YnN6fmUN6Qvg/r5DSHxoXGIZ9cxBup1lwIXfMKFVTB4uRTPfN+rkrSHmsJvok54holwqR86cbNvA1TpRtohVvqRLmEa8cLb65TmSgPDHTER+Nu7YbjTII0bZm41mvIrGgKR4yo0l2pgALUTzP/IGBPlWWN+Nc7Xtjpskcf5qWymLN+eNW0ZI9S7ZGlR9/Iv89ctUeemIVYuZGA6XMsUIdYLYIOZag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:19 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:19 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:52 -0500
Subject: [PATCH v2 4/9] LoongArch: mm: don't let GUP-fast follow
 invalidated THP PMDs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-4-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, Huacai Chen <chenhuacai@kernel.org>, 
 WANG Xuerui <kernel@xen0n.name>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, loongarch@lists.linux.dev, 
 Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQ1P288CA0021.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::27) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: 6de7b8b3-07ee-4fd1-8874-08df51bd9ffd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|921020|261026140227099003|56012099006|10067099003|261028144727099003|261009223027099003|11063799006|261102123227099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	we2Y+5L+uJ9pZfwuNHdYVUVnuBaXUzPS53BCxvrCYayifhjo1jYfc4+s2Hhli+JyDLCZYvrvdns6ZWX37izXn6QbI+sESD3T/+zXU+IFPwnURrg5V3kSPUuWtysLWcQvnO/vJaQv7F2Gcy/CIGZXFUYvDqJ6CJmyftaDDcwQd24J/zHsFqleXuCEEjz934N6g8joMJyqUZXUn6anvaVq7Nlv669LBcOt9R22F9/GRljEgX4OEophx4Y8pnDozSNsWkJMqI1Cqs1xvIGLRR5pF0L5s4D55oD5jjhp3dDKz9VL+ETjGiDMtKARlN0PTGKclH/uGg75V7ZccYMCKgkFdfAR8oHLB4ZgMBmwYqR5QMCgt70KPDexAD9xjf7iuk/Cq37vIfRi7L4zGk8u6xQR68EkLu0QJ3GaeIXJpYqehv9gjzW+UmOodWbRjVZ+jNiCUZl0JeekRTuQwRudJNiAmavzbYIrzbYxsc1ay3h1XD4aqISpueNiBRhhr3DLnIV7BRzUYp3+Aw56OBAg0esSyF+T6fZr7ffeTOvflK/RtSLKJks914ZGNWuCl7SEmyQHMKL5TMAcVXH/PUoQAUYB3P0FxnptVHncsLFT7zzmyqLpstCsoZ3pRh6zbq/dQ5X0GTc38N/5kHTe+mVLLW6vDJfHj1Z2QPE53QMvOBZSiddFSrp0rhmiFnGiKwIV5YuMbSUmd2Xvte3giQGVD1Rs6A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(261026140227099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(11063799006)(261102123227099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RW1UV1NDcFFDVVEveDY4b3JFaGZHNnp0b3BHcFZJTjRSdjZycUhNNDRINS9l?=
 =?utf-8?B?WkgzbFhXK0ZPZkFDNDN2RGk1aGlJYzFIMGcweTVJZmhwZGR2SHQrQURjcmIx?=
 =?utf-8?B?aUVEend3Qk1ZcXlxcm5NRXlKOXlBTVVUTHhIM2QrejZ0cHpmdDY5WEZpeEQz?=
 =?utf-8?B?b0diei8ySlovbThBRENadEt6RThSNXZDUlJrMkxJZXFRZGpzYVJmaFNvdFRZ?=
 =?utf-8?B?cGNzNmJyMWZPOVY2dUluSEZaTU5vT3N1UzdVS0xubzZ2RE9MNEVSQkxHSFVD?=
 =?utf-8?B?UFUzMU9UaTFMdVVSQVlVUDRiMmZtQjk0c1ZZR056VzJYSnVCNkVXaUNSRmQ3?=
 =?utf-8?B?dE9NRkVFTUt4Z3ozdW01MCsxRFN4RUhvdlRET1Z4UEk1Uk9lWGZjSzR0eTg2?=
 =?utf-8?B?VW5Wb3RYek1oSWhRVjcvVlBDS3hKemdQcm9uZ1VQc0lIRW1FbE94Qk1Tc3Iz?=
 =?utf-8?B?VnJueXlBRGtCWlJwVXhwM1NkUjZhZW9KTWF1cjI5R21nVUR6TndoS05BbFZG?=
 =?utf-8?B?akZyVXZja0szV3BaV1pWQmlnOExNdSttLzhYbkVnQThRK01XR2hHZjhwakc4?=
 =?utf-8?B?MnVvd2JPclRLVGJBZm1oMElTQ0xPVXFYV0pUZEIxWEkydUg2eFRIYTFDWGdC?=
 =?utf-8?B?cTVOakgwdnRpTExoLzZQQk1xQ2VsTkhWUzBrSVNGcmlUN1pFaC9CbnRnM3RT?=
 =?utf-8?B?SUlqWEdZMFNleG1rRHJ4K3FPT3JLcjdjNm4wT3pwUWlFdEJvSjVYd3NoN1dX?=
 =?utf-8?B?ZCtOWW9jWno0a2REdlhid1J0b2wraDNlS0pkSlNCS1p5U1hxWHp5RjhVY2cx?=
 =?utf-8?B?L1ZGeUJtSTBISnVVNjJldi9KSElhMGg3aWNrdTUxWmtPaHJTMThQbWsyL3E4?=
 =?utf-8?B?QVNSMGpTdmRnT2ZlbGxUakplbnJwT0FrbGlsdUdBQ1pKeG1TcnlTa004LzZC?=
 =?utf-8?B?c3hYdnZ4dC9uRU81alB4blY1ejhQb3hJemlPZ3FQV1doeGJMK1pHK0FXTUFr?=
 =?utf-8?B?bkRXM21YLzFtczZvYkV4a1NvbkovbmNTQWwwa0xYSDFQSlZzdm5pcnBDVkVI?=
 =?utf-8?B?Mmd1UStQdzNOQS8rb3pybzdlMEhrMlBMVjdIVG1weUdxSkxjY3pKeTNoTzhK?=
 =?utf-8?B?RHNoRHNwUFNwMlhkeUJ3VG1vRG1VSEwzT3BlTC80Wkw3VVFGbWdjR1Z1TWxD?=
 =?utf-8?B?SnNwNmVJR0RUM1VUeWV4WFd3RHNWdmFGaHVvZitaVm82NkVURHBweU91NVhi?=
 =?utf-8?B?UkxLZTJIK0ZPUU9JU0FOejlmUkVpaWl1NXVNSGZYdU5QeWZ2QnU3Nmc5Y2Fy?=
 =?utf-8?B?cEE1Y2k5REI4MXdTYmF2Ni8rYUJCSnlJbWJSU1dUR2hud2hHbnNSS3E5dmJr?=
 =?utf-8?B?R2RsaUZIT25jUDRPdGwxT2FvajNyTXMxaWx4UU9ZNTlvUHR0a0wzYjE5S09k?=
 =?utf-8?B?Y1dwZ3NUOWFnRkdzS3VUdi9BUUlMZ0R4akpLazJQM1RNSlZIZWJCbkx4S2dM?=
 =?utf-8?B?bEhRd2lWQXYrTHpBeWlLcDJtc1piL0lsZkt5OW9pRHpXS3dzd2xmdC8rVUww?=
 =?utf-8?B?UWY3WURRYytOdldXT0g4RUZwS3Y4Q1FDUDd0YmNnYUwvbjhEc2R6YVVBZnFt?=
 =?utf-8?B?WndHZnhSNzFWNXVYWlJkTmVPTHdHVUg4V1U3ZW9GS1dCVXJpN3IrTzZ5bmhN?=
 =?utf-8?B?bWV1MFZzN1k2Y1llS0ZRQnZwOWRzM0hIVmxTZVBNSHV1eUZkSk1vRmtIUFNJ?=
 =?utf-8?B?N0R2aGwwRERScWtIbVFxMERiV2VRbTlrOTJRWDRaZml5U0xqcVlpZVlnSEdq?=
 =?utf-8?B?QnJ6aGZNWHdudkE3ZXdtWDdycVdwazBDby9HcngvQXoxaGN0aWs3dXo2cE5Y?=
 =?utf-8?B?YWtERDFqK0xwTzJEVTFBK1EyMVBxejNwVWlJaWJwcURITVFwa3VJSk1ReVNX?=
 =?utf-8?B?QnZya21DcVlhL252Y01sb25nczRjcTFqRWhzWUxmSVdOWmVzR3J2MHFmMWZ5?=
 =?utf-8?B?ZFk5ZHhCTG5Eak9aaTRXUWttRTBXZk5uMFBud2RIeStiM3V1VWtGOE1pNTli?=
 =?utf-8?B?U0xEeHpsNnBlVVI0TU1yN3dVRWFERHRpMXoxSWR0UHZla0NVUVRmazBJT1pU?=
 =?utf-8?B?bmtQM3BpUEtmRWxMMERMRVRYQUtQeVRFTHlWK0laQVpoeTFNZUQ5Q2tCb2VC?=
 =?utf-8?B?MEJ5YU1hNFQybkpuVGRjOUM2VkJSV3oveXBTM1IzK3JqUm9pYUJXbVl0WVFF?=
 =?utf-8?B?dDIzWk5Bcno3aU4zOHliMEpxY2xLdUoybFdHTlhKY0lYSFczalZBS2dQZllw?=
 =?utf-8?Q?Mx2ZVg96624lfxDuCF?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6de7b8b3-07ee-4fd1-8874-08df51bd9ffd
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:18.8491
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QOJuU1o+b/QbwoPzK8BdvJMIpP+y2qkZEciDBH5YkjvcV9eUaWUCXbL/WSkhhdE6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D

pmdp_invalidate() does not change a PMD to make pmd_present() returns
false. So the generic pmd_access_permitted() returns true for an
invalidated PMD. This allows GUP-fast to grab a reference on the folio.

Code that invalidates a PMD and then decides whether it may drop the
mapping relies on GUP-fast backing off from an invalidated PMD. x86, arm64
and powerpc already reject invalidated PMDs in pmd_access_permitted().

Provide a LoongArch pmd_access_permitted() that requires _PAGE_PRESENT,
so invalidated (and PROT_NONE) PMDs are not followed by GUP-fast.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: loongarch@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
---
 arch/loongarch/include/asm/pgtable.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/loongarch/include/asm/pgtable.h b/arch/loongarch/include/asm/pgtable.h
index 9a62b87c246de..ac2178fad0952 100644
--- a/arch/loongarch/include/asm/pgtable.h
+++ b/arch/loongarch/include/asm/pgtable.h
@@ -522,6 +522,12 @@ static inline int pmd_write(pmd_t pmd)
 	return !!(pmd_val(pmd) & _PAGE_WRITE);
 }
 
+#define pmd_access_permitted pmd_access_permitted
+static inline bool pmd_access_permitted(pmd_t pmd, bool write)
+{
+	return (pmd_val(pmd) & _PAGE_PRESENT) && (!write || pmd_write(pmd));
+}
+
 static inline pmd_t pmd_mkwrite_novma(pmd_t pmd)
 {
 	pmd_val(pmd) |= _PAGE_WRITE;

-- 
2.53.0

