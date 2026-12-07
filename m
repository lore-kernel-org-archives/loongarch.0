Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679525;
	b=cY3npsxa6+i5zl+o8s9YYLAm6R4JUMvANKJMxboxB868WW9PEyVr3xjnuO8hKGdvX94q
	 8Pqe9frgA79gQ38unRD7nYbwGyMyDCXiCBLEzstU+KC/qiHx76JbJWyKcsdxx0zJdWVoO
	 evFnQbB5KHny5HdeNdJKosxU2poAouMkONiR48EYzpUBumfHEgvdHM3ewdMgk/ZDXaBAP
	 dysSxX1GTzb1znuNHOK8ybieJuDKa12QfcD1fL5yByxS2ObTRQiKjrdz+X7upus9msYe1
	 M9xEksnMyQBI3PhDeW9GQkANHrIKcuLLHH7AvR9Ux83kLdGylY8HE1GL4AJwx45BwZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679525;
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
	bh=yiPIw27B1svJ5+4mBbHvKjd6TAqpzgAInzDOuGa1luA=;
	b=RaMoFbKppq3OgLwax1jufrSIqHwIv7tSCXo4bsApgXRI2rpBs9UJU3Aec/NdvJxq6EAM
	 t7pcb7XfZoZ9FML7GGNcHD3jdcVUyhmf37QH94LRYDUAi7SS/+EssNyrO+wkwx+J0r0qv
	 Z4XvETEtbcehcImJvXjKcthsZGe8K/miz39bJzOfYBpCo7qTpkBVr5gBxjz2WY9YsZfk3
	 Y1AmAl/R7ezvdSNOu8JZ6tYRmll87896JqpuE4cf/9+Hi6cufDXo+b0JARnoOmSBzwQi0
	 6Ivg2J8qkK775HBtk0ErD8gOw48iDblNpcC48tSLpxhvQOGDf3CSyKS5ZW6BNex46SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sqL6c04P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010026.outbound.protection.outlook.com [52.101.56.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28058606A33C
	for <loongarch@lists.linux.dev>; Mon,  7 Dec 2026 21:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28058606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sqL6c04P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vojaa9YVRmDZx2FQcO9kTGgSySuNUbV9X+Efkp47ZYu6n/KpnQt1RFBJuBAHAAFpF92KcaVgaBcVtyClKT5bTWm6S6MsOuGeQtSVkxawNGKdUgU7xWhUVzFQxTqE3KZCKLZeKQ+S9qFeFPgrQwypEgSkzF3FCQgkDmAbe7rp7b6F0TJN9o4NRI/auCkjaTZSoxWrzqnleqk4OeN5F5zlAxOMd0gTWrypgRxcvNN6KEpev70wZtLBG2CLIPLV55HWQ8wWzIaVO0+1PVQVPHda6hbYYgbW60HBXR3fFtcn8cod6iD8Bd9pZ8qpLUYP9606/CoTxKO0za8OseqYvNRuDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yiPIw27B1svJ5+4mBbHvKjd6TAqpzgAInzDOuGa1luA=;
 b=ay7twreOBfIrxrqp/EVtboID2KlkcySS3TBNbhuAs+DBrAMhFbMrlGNUzM5M6X+0+KhENS+nWJtKh+tCU+w05CkGA7Mrm+78sSt4vBE2gOXuaZALVT+0DzM9J88o7gsHY3LsIG8qrv4pVgRrBQOcaNeasTzViHpZOCq11zWM7L0nrcwWGFy5yQ5HNluSs/VSJgOZiZjHJL3LR2xxEAelkXid/be+pIi2aB460uvG5iZDOQxdntDWFmdtVUR3V9DlZafHVvnW6PPIkhHYRBPJzCBpl9XsUNKfOZ22QSVu6lM+kr4BXa+0mwxnHJNX8ViAkN/c6SzSABmEVmhnfMAKNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yiPIw27B1svJ5+4mBbHvKjd6TAqpzgAInzDOuGa1luA=;
 b=sqL6c04PFYAEZgd0A/a70bN5bRKhmxdYh+GpflEgfpYIpgvHo+QWOZ6mJGrgt3mMc6YBbnL0zzsvfNtofVxVjzLUO/aXIxpNP11/c7YcRYz7aBPgQhPyeJVv4UfqoO61SLHS+szV4B/VTQ2RodCVzdtmhHIxnswh7QA5gJ1j65XeDULy9EHg0PWNX93Fcp5B3CpW0TPJLNFXPrb9IUGukAHy63hQFVXHgpdyP+T7UQItbtJwpic0cqe5MzXAS7uwdbx2Z2qYOAiNgapaynTCpRDCghhFpy9U2AeUkde+JjS5MOGQd80rhNHkOO/DTTZxamUjW5f7demCoSVT/jhNdg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:38:36 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:38:36 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Mon, 07 Dec 2026 16:38:05 -0500
Subject: [PATCH v3 04/10] LoongArch: mm: don't let GUP-fast follow
 invalidated THP PMDs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-anon_vma_uaf_fix-v3-4-1f2bc85c5583@nvidia.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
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
X-ClientProxiedBy: MN0PR03CA0017.namprd03.prod.outlook.com
 (2603:10b6:208:52f::11) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: fa86c69b-06d6-4d91-cf25-08df54aa706a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	w6lGKKw2/r9xSAvN6XX5sVAgXUwjzothYxq6sjH06sEeWPiv1vjDU1seZRPWrTjitrrtfXmQZDVFoWoP4WVwIJ5s3sw+IeTXYij4uoXKHTb8AVUJhl3OJGN2+rcthxUuruvfrTb6K9WjMkKAMZY10mfTPTJwcEhOBUkmaV0xrsJ7Br8v4PjSwRYz1UQ0hkeoyqK6qHetzj3AgrUrdWHMljTggCQaVrYOydSLet0XfN+BUqOY6Hf8MSw27H/DFM37GdmFnNEacJJuIIFNJSnzsWQVksSAaCax8ZK4KQaL5DBN6cN5rU0gm2UYYNw1jP5TvkTcUSL3jXDvdlY3dZl63by3tUmzOM4P3YVjGKIR3Uo8oAjDjYdD6T3ghZItGNWYrHL7gamkNm222qBfHR7pzu1WYu0+vKKb6c55WqLnyvrehuTZoiIXlbMvv1f+VfXlyMePvry4f7K/276OIZ2JC7w/zdQt1s1vacFrslEiHEnA2c5txbKLksPKoesx9GTYVSWzJZalI15WFA7vtUdrKsnzqV0Xj8RsahmguJSSMC3qjI7Pw9/urQGQbp1NOmOQoZYmzsp+5+tdT5nId4rmJ/k4zbevBLDlsRsIgp47L6K4X5/pMjpH2c1AQLYE+swBSsEOrprCBUOCA0K1UrYHuUQup2g0AyNxGVcRcThELy2H/9Vvgb4DJDAlHsqMc84stO64i0uoLYG8b40dNbrkYw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VTU0S2ZmT0FhL2dhWS9VTFllSW1hbDZtak5NM3luT1pWc2VPM0VFR0luRjVr?=
 =?utf-8?B?aEM3dUNxTHFPcHh2QVA1b1pvOURPWmptVURPZWl3VVN4WmlZMU10UEcwQmxl?=
 =?utf-8?B?UUxJWDhqcTFtZEEyR0pmMWlXbCtrR0doMWRjRnNhOUhsS0hjWTRFNnFiQVlw?=
 =?utf-8?B?NzRNWWwzWUQzVXdFVjN4RjRMcHR3eHQyRElXVkhSSjRwL0lLS28vZU8yQ0pV?=
 =?utf-8?B?OGNjZ3lHRmpmMm9CMi9KL3ZidEdaSEsrVGFTZ29taEg3bzg3NjNXYmx1VVRx?=
 =?utf-8?B?a3ZBZ2pGWmVQdlkrc0lOeDEvZjAzdFNzU0paWFlPZ3pnVjVUTURyM2ZmaUh1?=
 =?utf-8?B?YUR4cnpkb2xzY1IyWlR6SFdFTTQvTDhEZ3N5Y1NpbEplRkdydk5Vc2g4U1I0?=
 =?utf-8?B?b0RQcjJha1hWSnVTM3c4OE0zdjVGT3ZDSlgyU0pTamh6OWp0cHZGWGsxUHV4?=
 =?utf-8?B?Nkh5eHJwdktSMGt1N1NOVWZJZ0VHQUw2N014YUI5WmlKVS8zc2czNDhlS0w4?=
 =?utf-8?B?dTBNdExRMTVMeTVReXg4T25kdlNiN01qUGx2d2JLL0xReEFEcHZpeWFWcmlw?=
 =?utf-8?B?Qkt4LytZQmhoTEhCZWlpdnF5RTZWZ2Z1czFaUjZUeTNqc01hTDJNclJ4eWo2?=
 =?utf-8?B?UDRjbWtxL081dEhkcWtjd2FlUmhaL2N5UVRibnJLdGFIajY1R3pqQkd5WnpQ?=
 =?utf-8?B?TGNIWldYVXdlSlc3ejNKUko3RkFwOHl4V2FWazZOYm9hNmpEbVdESHMrNldO?=
 =?utf-8?B?STdMT3VyRWJDWkFoUGt2K095bVZ3ek84cjV4bTlVdnZtRi9PcXZCQmoxZ2Zw?=
 =?utf-8?B?V3MxSmZGZXBKOExXMzNTcmxlQkNZaXA2Q2xWU1VzVjhTMWsycU5QTUpGMzZK?=
 =?utf-8?B?MzRiRFJyU2laQTIwSWhKMXphbjdlbWVQTC85czNoRGVvV1Q4UCtlNjdiTnVB?=
 =?utf-8?B?TVhseklQLzdJUUIxMTV2Q3ZzU2hvTmxIRWtLSVlJYTIwL05tTHJUWmdRTkRW?=
 =?utf-8?B?SDhjYUtmRVdMOXNWUDhFY3pGUmFaVENLd21ka2xRd0tMaDhzcFpNaE1HUDBh?=
 =?utf-8?B?Z0w2eWpGTWZla2JWU203Q1FQeHNPOU52SEt3cnNuZXk2b0o4eXFLWWYzRVpt?=
 =?utf-8?B?RFpDemdmbWxjNWRkQjl3T0o2dll0SU5ESGl3V0R4NGNqaTRSRnM1c1hBQlVy?=
 =?utf-8?B?YmlpQ2JuMXJoQmpXRFRyQ2I4bjF6VnphU2N3OHg5cFBwaHMvVFFHelRLSlJK?=
 =?utf-8?B?YzNsVW1XZDdGOUJMUDJSeVRFd1Bscm4vc3ZwMWt3VzNTYy96bktxZkI0TVZp?=
 =?utf-8?B?RGw1b0FDN0ptajRYcjY1cEpCcVlDaW02VWRHZDhrL0hZYmd3U2JZZUtSdnRw?=
 =?utf-8?B?dGNaMkprSEl5bWFFb012RzBCaWZKQlNvcFZIZTV3RTVQUnA1R1ZGNCtFNHBs?=
 =?utf-8?B?SHFiZmhzczI4L1JUVnBtL2NmWUtmVmFXdENmQ213ZHUzSkl3MmZxV3ZDYnUw?=
 =?utf-8?B?d3BjdmgwaGlRa21zcURQeG1aZlFFKzlXNGlUVitidTE2REJCbE9lMFFaaXBR?=
 =?utf-8?B?d3JJVlBreTByMVNCTTAwV0pVOXVxeXhlWTdLa0d1QkFWM3Bmcno5OVhjeldV?=
 =?utf-8?B?N0NJQVY3UnkrUUJ2aGtmeC9tRzV2clJVcjJjTkNxVXNQcERkTXNZemViazZP?=
 =?utf-8?B?dXVZQ0RPZ3BPenNWYU02bGFUUGtRM3dDV0ZpY3BMbThjWEJjSlpXYUhMUDhB?=
 =?utf-8?B?UWhOQ01jOWdCYUsxNVk0bXk4ODJiNll0dDl0OEFyVEpSbTYyTFNNejIzZDhq?=
 =?utf-8?B?bXdJVkpkV0o1Y1F0VzVteGc0czZkcy9tTFp5R3FERlFsZElNZnNVVCtVUUg2?=
 =?utf-8?B?d1QzUVQ5cFpnaHR4RDQwYkY0TEh6WUFJeHBIQm9iUzEvTXQvdU1qM3NsYVJa?=
 =?utf-8?B?Y2xob0QvR3V4RGM3anRPcWhyd0F5TkxjN0NuMUlSNHlJUlFRNmRSdllaQklp?=
 =?utf-8?B?Tlo3NXZIYUJKcGtqSS9sSE5HMlcrTDNqaDNPT3J5Tm9la29FM3BiRDJUNFEz?=
 =?utf-8?B?SmFxeFRVRitsZGxCTUJjVjRhRjJEWlpvd1Z4SVBWYzNURmkrelBPaTdXOHQv?=
 =?utf-8?B?bWV6ci9nOEV6NDdHanV2aVhRVW9CK1FGWmM2UEEzNFI4cElTcytWQ09IMGti?=
 =?utf-8?B?ejdEbmRiaWoyQVFyUklra1pCWURvUXM3Y25KeS9WNTczcVFab09TNWVGYy90?=
 =?utf-8?B?WmcwZ3UwTGwrK1MwTHRnTW9FYStRMmNoeExXZzVINC9IeVh2REcrcnRrb2FJ?=
 =?utf-8?Q?4VFchtaH1hPpMq2cZc?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa86c69b-06d6-4d91-cf25-08df54aa706a
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:31.8243
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6xnoEv41iMnwTPJ9ZGfGlLNhEAx8p2QmLb8L0woFUF0uRSKOU5zRTGZqMnc9RGvT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844

pmdp_invalidate() does not change a PMD to make pmd_present() returns
false. So the generic pmd_access_permitted() returns true for an
invalidated PMD. This allows GUP-fast to grab a reference on the folio.

Code that invalidates a PMD and then decides whether it may drop the
mapping relies on GUP-fast backing off from an invalidated PMD. x86, arm64
and powerpc already reject invalidated PMDs in pmd_access_permitted().

Provide a LoongArch pmd_access_permitted() that requires _PAGE_PRESENT,
so invalidated (and PROT_NONE) PMDs are not followed by GUP-fast.

To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: loongarch@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Fixes: ddc1729b07cc ("LoongArch: Let pmd_present() return true when splitting pmd")
Signed-off-by: Zi Yan <ziy@nvidia.com>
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

