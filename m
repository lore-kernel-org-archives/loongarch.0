Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798487589;
	b=XH4F+81yXAVAduvdJm7bXVtwOsWBw3Ra1jOr6TQwXygJqkhwtdLKAAqROkmXS1s0KiNf
	 0Y/wuMIHZ1GPBzdXuJhJ29Af9WpZEvWHrOA3kotP+p+V5ELA0VV+oV40bVDnYifzXreYy
	 /PgjC82AIzwjM/Rk3GTz9o6jb5D9uQXsae5SpzHw3+NXXATVaUIrgooDk/0juk7+sXXUz
	 crmcVHvL53w2pnOSfY56bGDRkoooPZ0+gZw0iKok3RGGm7mVaK56Px4usmBVF9DiKCozI
	 DuePjLeH9tLh7bO8mCbxoeMkEI+/jKjAC7aDKYIl+d9qONI6TBcUCpzX20z9GSbTwEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487589;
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
	bh=hHV+QTn2/i/CVEAMbdIF90QKmtVBeVSm/bR5jj+tNcY=;
	b=yj5PLGicki0S/FCcKE0JMV5x0beTn/P7nEPMYWhUjfQts5GXqB+iQpG6/afxm8c1AmKX
	 qdeFBEXV/51OzdjYHAuEXJdJD+Fwom+NUwoSCcM1D5+c4vFvGYJzQ37KVHWjDynib0TOd
	 u+KFNuVgT3WgPl6fmeqhc6DZmuY11xuq4/e6zlhfUgxoKA/1tmHM66czSrqE/jbqbctoq
	 AmTRJ2d9qU3OKxQizcWT02kr4HB2M0ga6lGfYaZ/qw2zX5CA44GpgqxJnfNzAlr0fGb0r
	 gL08Xu88xEHmaccP4WBC+UShiWXFl7zCUNb9LRmPUw0cZgO9frGp1iJZhsqDgckzTrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=J9MPeuNh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.60
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazolkn19012060.outbound.protection.outlook.com [52.103.66.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A60606A31F
	for <loongarch@lists.linux.dev>; Mon, 28 Dec 2026 19:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A60606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=J9MPeuNh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QnurVMJDeWmuJ6dSjvYtap/Y3DMlaK/hmv74/SEgMJTKknT3CrZZk0IuXLduDAVWh7cu79TxRVI2k8AomTW+RfjS1TXVY3Ea9UZsZJbcpRLtY0tUUt/IkuNXkLlECnADPRZ9AqPkCHt9A33QUf+CJ/K1JhbZYVd9htXRRl3kK1+/wAm9F+d3pQBo/u+gIHKWPUJ1Du1FLcXPQ6ExOcC6Al/uHTMuNsHN5SdVAv2Y2carh90gH6YkHE9ceA6bb3fgQUNVAKr5gHTnXIXQS0V6cKZepu+cx2bjIbEpoOdao6Xsc7Xmyhkn7rJhGcn1F7quznV+QN44vBYrVbsu6a4Ulg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hHV+QTn2/i/CVEAMbdIF90QKmtVBeVSm/bR5jj+tNcY=;
 b=fy3vC3bsDl3PqVFj2Q2vUpl5mfnkocGLy4ivanxdOsLi1uUgnIkicEtduNiGwvHin3vKdh5lSHst5yY6hPIk/tcVqZhYA4h5MNSvLj1bo02NqLu5KR9AAPRu2FyYADokaC3Y3CJfxY8EIR4OxNIaWXetIM27AVEGm4ftlFzeQR31tICkxCiTH/CrnS3Yq3AhePKiZiC0jl3FCqBt3iD0Nys/0zQ87EczlaXrzkDXkJilQ7kmMvRrto58/mYH363IqfDsZg3cThG4HgBLZv2792NWy+Lf48Twi+Okf/NFB8ht/MH7mTVmDitSIE676wNtkxxUc9pCMRYFJ7cRqNfotQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hHV+QTn2/i/CVEAMbdIF90QKmtVBeVSm/bR5jj+tNcY=;
 b=J9MPeuNhalplONtoSTpOuPUHSH7kfSWgZ9J5Fy2SY808HaiZHpQ2Xn4L5nS+fJsnMlopfEa3eAaaE+hJnKObyYHlZ+wDJEMZsE4MKWUgHlcKRdL156QkBZlXNOFxtw/qlDFyV6Quk9qClINwrpgIq2WU205GYnLPyDGYJ9aM7dFxEqLtp9NpQS/zydty0DI4ffsNyaEqQ2VLfFBMuF4Mt1/vtSEO6sWq2hpAWk9G3l8OMv/0rZBOyigswvZ6t3tq6KCFjqk/aR8eocYKW3hrQPdc+/nJyqnESb9SSZuy7Xuyd4Fp6HnIRnviqNck6N7ONqXlSUoz2s4LWnuDuFCtaA==
Received: from PSAPR03MB5640.apcprd03.prod.outlook.com (2603:1096:301:61::12)
 by SI6PR03MB8595.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 19:53:04 +0000
Received: from PSAPR03MB5640.apcprd03.prod.outlook.com
 ([fe80::a7a8:9b1:b466:b1ea]) by PSAPR03MB5640.apcprd03.prod.outlook.com
 ([fe80::a7a8:9b1:b466:b1ea%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 19:53:04 +0000
From: Shirong Qu <qc_n3ep@outlook.com>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	WANG Xuerui <kernel@xen0n.name>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>
Subject: [PATCH] LoongArch: Fix uninitialized pt_regs slots in handle_syscall
Date: Tue, 29 Dec 2026 03:52:33 +0800
Message-ID:
 <PSAPR03MB56408B1C9A28D1107A625AACD922A@PSAPR03MB5640.apcprd03.prod.outlook.com>
X-Mailer: git-send-email 2.98.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P286CA0126.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37c::19) To PSAPR03MB5640.apcprd03.prod.outlook.com
 (2603:1096:301:61::12)
X-Microsoft-Original-Message-ID:
 <20261228195233.1277056-1-qc_n3ep@outlook.com>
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
X-MS-TrafficTypeDiagnostic: PSAPR03MB5640:EE_|SI6PR03MB8595:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6b482a05-9734-4c67-b33e-c1451bbfa817
request-id: 5252ae57-03ab-4634-6771-08df651c2f5c
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|261223233016899003|5072599009|5062599005|19101099003|25010399006|23021999003|15080799012|260925184616899003|51005399006|3412199025|440099028|12091999003|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?7uHgBUaSnkb46je82wW/CH+lW76hrZtQp6+z2xw/oxT4SwJDstuDbO3MleOf?=
 =?us-ascii?Q?KmNqYuZ4SUAyCLyc3TpX1gjojPKpt9A27FZ5WAl5U06mYgSo2P45Y9Vmm1kP?=
 =?us-ascii?Q?LUXAIOsK7gNnZGVmVT1SRmbeFsX8MNAN4QOGCIrc7YWD9eETBrEvrwjJMKx3?=
 =?us-ascii?Q?7xr3Iy+osVdus6fM9HML8ifHL9b3eYTKSZgduVkXIckmFC2Du97DhmjHKWqK?=
 =?us-ascii?Q?20mu3KinpYWYporBR0ng4o3eIDWWvGqx8oCtSBu2HHiIb4yLUSOZdRSX6Dhm?=
 =?us-ascii?Q?jieVz9sfWB/O8lBUwS8pNi3MojXogCUUYehLlB0VfjwmNvb6Z/bW3ywSYZcN?=
 =?us-ascii?Q?nXFy+1krnR7ZjSwBSINjh9cDDGjayJjJdvgM4sAEE1uyYpfYpCMJoGdkAw0D?=
 =?us-ascii?Q?oNGgH9NsZjLQJsD+kfUPRbF7nkkGI9TJumahgB8X2a3QFosH5mkVeS1R/29t?=
 =?us-ascii?Q?q548lb2CL8ryRxcbhAPMz2vM5+5Y1VGwj7VaN8xvX7z3e0/Z5gvjdRETqwIM?=
 =?us-ascii?Q?fgDqWK6l6yFd8+OBuVva/XglJ2JIgX33oQHlfbYuuoo8fThE3g7aah10n151?=
 =?us-ascii?Q?uV54jSUimyzjx/+qXvOY8VPgT9AL/Bs6u9P8JNCCoWFexz/BKprUn/+kK7a2?=
 =?us-ascii?Q?eVdChoA49Japrva6YP+88r1rKS1Tg/ZFOXru7qVzDKgt094OKrZ7yuxRTRdC?=
 =?us-ascii?Q?eREo46zzXi1Rsbpq5DOKyH/wU4NFmaoyRlKMiKWNlUWVKsORJuHy0D6jiB8+?=
 =?us-ascii?Q?tQ6lVlD/tvMJB0ZLo2ko8VZZWL8UwTccsVdhWiHZgG3nT0goR+Z/W/xveAFv?=
 =?us-ascii?Q?m6e54I4b7uQtK0KNAWTbG5UVn9+Q+xCNT1rKtXwnxybJyCPKVxBjgJtsu79J?=
 =?us-ascii?Q?cBxtEN7T0QFcPi0Y9UDPxB/tnpMPKG2MZ4hVPHl/JaRhDLEclVvwpYqAQKna?=
 =?us-ascii?Q?d5SJWzuo+OepkzPUQzrKPSAdlPER8L1ZuZoN71xJe9X8TEKJtxhMpvrqeQxg?=
 =?us-ascii?Q?5JLl?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OIK55ubuMV4GbHs6at8ip1O5xylS46R1CujaNK9vrNrAuAoKy9b8w8y0zAD3?=
 =?us-ascii?Q?sW3hF/OviJIF1j1aaBjPaluFkwYouvv8uIvFLy8RGOZhpXGHthcjqYpiZUag?=
 =?us-ascii?Q?MYJ3RIIXYZez6lQUC6V1oVta6uGIsKEygy9xTQBIF4SRF9myNKDm0PHwCuOq?=
 =?us-ascii?Q?t2NwZ8y02BeKB9nbxWVzTEwVw1xP1jdfYyjqQPJPGRJBDESpiTpEg7qoaT81?=
 =?us-ascii?Q?Ai3g3GKtdUd4K3b0RFGP2POUKBOlXDi9GVAP7ur5Sw0O+GjvmeChRCrqKqne?=
 =?us-ascii?Q?0cvNkI+1FMoC7IwIkAEsqqVjKTLVR7tllYb6C+iJCGKZ3W0vuUKrAXmgA2iq?=
 =?us-ascii?Q?hadxOG0jzA2iisKzlCPSLLZx+ShWCakNx0n2h1jQ0gOsKQtV1gmfYbJsBy2l?=
 =?us-ascii?Q?KvjRmZB0ym2AlmcADiImK2CxNE4yJgRlqR3mey7zeQUTJuELQFzZWepBeaPT?=
 =?us-ascii?Q?6SdFBIyEbThW2C7VaZub6cgvPNpxFQPFLJXJSZJSwOSUqGJEEPnxsw85eSOK?=
 =?us-ascii?Q?iqqdt/XuBwhH/L9GYF5mk5fkawWnKs31aG/co1kCHnMbz3f8f/kUHX5ummvo?=
 =?us-ascii?Q?xgndECIrV7Tu2k0YgjLMN4B3d/K1Kt5IpmNLtqOtxjDLRx46XZDhDkPs4Ft2?=
 =?us-ascii?Q?1aGl6SeUXHwx3Uf9f8cuBeHTwBfE2FpuB31OgvTn5bOZlaf/nYRtPCcCjY/J?=
 =?us-ascii?Q?PBCQ1+ADCQRmDWI+gytwf6YTJslWBBCMPNKi+AZXqMG9JKcGInYQ6ak7Ctxh?=
 =?us-ascii?Q?IBBav8GU1BctqDmGPez0f3wOLWN16v+nRZMT8PLI/AKpOepKxhDHfNyIGBVb?=
 =?us-ascii?Q?EHUR/vEY2cwiPWrnxB28f/jJJenN90xD+RAc0wQIXZhuCc3PHsoGK6LaX6kx?=
 =?us-ascii?Q?VB30lm8lz8epZM6oS9/lphG5hdvSMedT5cf5+hzJM1QWUG0hOo2Elr7bd0Tj?=
 =?us-ascii?Q?AL98c+AiJnRm0BklKd3AoymchE7mwT+PR4Rc+Z5yRFKXtyF7dwXHgS96zjC4?=
 =?us-ascii?Q?KFEUnZ7UrNZTqw7QpQf6E8t9E721s9zLCucngNXrUwkYZDBYz26W2YoSyJuJ?=
 =?us-ascii?Q?yoekKYS4AAPfuIhxELV6etkZGOpRuV39JvxhJMiG5CqCP8C3VxvYvL7o8Fj3?=
 =?us-ascii?Q?v8MnM4n3Y9nYLi1pGF1yyKx0kQA5+7GKN/LJ1UvsxZ5ZNi12yHAp3qDeyGAX?=
 =?us-ascii?Q?lF/DevlYKti4CJ0r4K444epHhlexScw8M13ImK07h/CkfZ1yUw54Nhp3o4tg?=
 =?us-ascii?Q?mGBvSGFkVuGBP2hIOpWL1oYwStuYfbLYW/AXn+6V5Yoswxdf5hq8EY4iUNay?=
 =?us-ascii?Q?+8ZAyYNKB9DozDI8C5Jhm5zDUThXv/d4vQuu27vNcGKCyXIkZpFRFsz4JFin?=
 =?us-ascii?Q?QcSeOm+s+eYOkKZ/ysdfEonHprub?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5252ae57-03ab-4634-6771-08df651c2f5c
X-MS-Exchange-CrossTenant-AuthSource: PSAPR03MB5640.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 19:53:03.9373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI6PR03MB8595

handle_syscall() stores pt_regs fields manually and leaves regs[12..20]
and csr_badvaddr unwritten, while the exit path restores t0-t8 from
those uninitialized stack slots with RESTORE_ALL_AND_RET.

Unprivileged users can read these uninitialized slots through ptrace
on a tracee stopped at a PTRACE_SYSCALL stop. Both NT_PRSTATUS via
gpr_get() and PTRACE_PEEKUSER read all of them, including csr_badvaddr
at index 34, and ELF core dumps use gpr_get() for NT_PRSTATUS as well.
Signal frames built by setup_sigcontext() copy regs[12..20] into
sc_regs[].

t0-t8 are syscall-clobbered per the ABI, listed in the nolibc syscall
clobber list, and handle_syscall() overwrites t0-t2 at entry anyway, so
zeroing them loses no user state. Zero PT_R12..PT_R20 on entry and save
csr_badvaddr from LOONGARCH_CSR_BADV as build_prep_badv() does. This
initializes the previously unwritten slots in syscall frames built by
handle_syscall() without adding extra CSR backup on the syscall fast path.

Cc: stable@vger.kernel.org
Fixes: be769645a2ae ("LoongArch: Add system call support")
Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
---
Tested with loongson64_defconfig on QEMU loongarch64 virt and on a
physical Loongson 3A5000, running the PTRACE_SYSCALL and
PTRACE_GETREGSET reproducer as unprivileged uid=1000. It read leftover
stack data in regs[12..20] before the patch on both and all zero values
after the patch on QEMU.

AI assistance by Kimi was used to help investigate the issue.
The author reviewed all changes and verified the test results.

 arch/loongarch/kernel/entry.S | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/loongarch/kernel/entry.S b/arch/loongarch/kernel/entry.S
index 53bce27f516b..a0e48f470aea 100644
--- a/arch/loongarch/kernel/entry.S
+++ b/arch/loongarch/kernel/entry.S
@@ -53,12 +53,29 @@ SYM_CODE_START(handle_syscall)
 	csrrd		ra, LOONGARCH_CSR_ERA
 	LONG_S		ra, sp, PT_ERA
 	cfi_rel_offset	ra, PT_ERA
+	csrrd		t2, LOONGARCH_CSR_BADV
+	LONG_S		t2, sp, PT_BVADDR
 
 	cfi_st		tp, PT_R2
 	cfi_st		u0, PT_R21
 	cfi_st		fp, PT_R22
 
 	SAVE_STATIC
+
+	/*
+	 * t0-t8 are clobbered by syscalls and not saved above, but their pt_regs
+	 * slots are restored below and also read by ptrace, signal frames and core
+	 * dumps. Zero them so they never hold uninitialized kernel stack data.
+	 */
+	LONG_S		zero, sp, PT_R12
+	LONG_S		zero, sp, PT_R13
+	LONG_S		zero, sp, PT_R14
+	LONG_S		zero, sp, PT_R15
+	LONG_S		zero, sp, PT_R16
+	LONG_S		zero, sp, PT_R17
+	LONG_S		zero, sp, PT_R18
+	LONG_S		zero, sp, PT_R19
+	LONG_S		zero, sp, PT_R20
 	UNWIND_HINT_REGS
 
 #ifdef CONFIG_KGDB
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

