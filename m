Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880591;
	b=n8fOFD2BHed4SPmOxA/RWxM3HuyFzxrjv3IhWTFN9xPlA+k4S+K3wn0Cb7CK8hqszfaT
	 I6P6+2kAUtEVSyt2zeSi/Mwj2ocNxVuJeRHmeVzhTNrg0AWw4LxSLjXTqxS9dwiq1X5q7
	 srsvKmsjIu9mmS/UNjHx01AZaNxLSrEV/rSVcn7ZDJAIrNsn+HGovPYpbFopypUyNE4Re
	 tFDsIr5UrYIf4POQxAurIFk+mjG0/DVbP9dJeUTpnDJLbhe8Vyf0Y0BltGE4iVjaBKupx
	 LohTZjEd7LedX14z6xJ/TqYgGrdZegfJrYINmxMGs2O3Wt9ymWZFr6pG3SEeDpXKdCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=U/cggyZxbvpWpiNQutpnCX7/jpeVGKoVy9Mp3XH8PVc=;
	b=Gz27xVfX34kOUHuITGH/bEMxe4k3RepwI81jW8RZIY90VTEtv+AibcEnke5+43Fz/91Y
	 Z02Ac9qKR2Cxt82efuysFg0vMlaZwmq4I68irYnL7/x9gbOdHgpGmQbykRf+o4yVxUQaH
	 nXor4/dWWJKsOXcF9YBjc5TK1Oghs+SvXIC36HxNvyq03ukW3fw59rgUK2cIcD0eUGN+i
	 GlYHy1dHLIqb+IL1xox6FKPrDFjAkFAwx5vwq4pd2txqmwg1Jo6bc701Dc6ip9/9KpYNW
	 MB9MLZzFc2i5eArd+l0VPNDKdqbDs4St4xdnfLpW2X8t2Upsq6s6W4qUMulJ8448oNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=saCL2Pzj;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD2E606A66F
	for <loongarch@lists.linux.dev>; Mon, 21 Dec 2026 19:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD2E606A66F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=saCL2Pzj
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id AFD073F8B2
	for <loongarch@lists.linux.dev>; Mon, 21 Dec 2026 19:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797880588;
	bh=U/cggyZxbvpWpiNQutpnCX7/jpeVGKoVy9Mp3XH8PVc=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type;
	b=saCL2PzjNJOV00VayXwMcArRVfoDCHmd/Af3TaSQJPv6Kow/Jb7OSFE+jBORjikwX
	 Mg/PDf8vaU8sosKHPq2Jf5UeqfpBfNnwud1dQ28j3FA3awExrOwU/a+9A0f+rMfHVK
	 5IbiZTjAkMMAXUSgn2VfEP02EoQrca8V4zMu2LCKSVSUjE3YzFSXzDDee1AV8jKJxS
	 rMxJwmLfnDbhG6l2T/lkrXN3ucE8GPq18mMnSMgcN3mvDdlLYYYfyxLAZA4jG4H9gl
	 p8Ywr7YeKDtT9IDj259DXQmlGbJHR9cqujsJheSDWtF/P/i9IhFZPZ3KVFYjRwDiN4
	 193ybnOgAXXLARxCCGIiLK2LYQn6131wBDiJf0u1zK6nIZ9AdLDcBvcaEQQAMYot1C
	 /2WMOEiZHhttwlsX90YaNfLdtLq7VV5strrCZ4sqivxtcwpYYqITAnFIVU6mS/ywGW
	 pbMG9kdp0YvOSmObp5aMuHKze1AJIaiGfF4YILKxwWerv0MfsEoS44qvMQsUQvLAG9
	 ar4cQ4op4CosJsQqR/NW/0sKBXLOxQ54B6QoaWHODZnfRLwUqLl+/yaOG1Wilys8dq
	 Wacl6YRLGkG/42XI26Ek+kkfzFUn3aDbxz9C3Exhy+/QjJb3P2jPQeX2G96QTeoFvW
	 0x8qhkezO2QnHJDm/t2+yGFo=
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4eb3f785deaso343938f8f.1
        for <loongarch@lists.linux.dev>; Mon, 21 Dec 2026 11:16:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797880588; x=1798485388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U/cggyZxbvpWpiNQutpnCX7/jpeVGKoVy9Mp3XH8PVc=;
        b=SzuWJ39Cc3gWLfDlbwzT31TZBi45LnOiijlCW7j+OZ5gYpHCAavopKcDjmHpQ9PfcJ
         EVbubBqCTf38dw/m2+6HxXX53oJoGVogG9m54BV5S9YH7j6kosKUscJLnADvPnBWepCF
         uRQ3HaIHcTi163q9b/NJvty6OLYSQcDe2nzGZWYIrt5E/zyiCKNacbJ9p13GDBye/uDW
         s8YMUMblj4T4smKeqSDAcepP0x7m8YZ3yH4aVBnYdMK9VYvNKyIuoMRsBreleXzbVL0d
         R3SDk7QPVzQObdnHlB6Cn178krIx0FNva0C4vvWXBTHLVavILREyCn1IaItpse7YPH3L
         xuew==
X-Forwarded-Encrypted: i=1; AL+hErH6HGgoIMyCLwJaAmkP3MxThiebTL7HkDOY8X6xi1WlgMD4kbUZgZ5g8KwwQUVb/v+zqmp27euERs4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGh/4GUK7IPfC7bsaXVcTbxLMUJnmVIkT1YVEHeTk7F2BzZT9tj
	BAo26i355kTiXdmW0YI75xB4gxKOFVi+DdXRh5XQyYn+rurLcSRFYUK9cPdjTg9SK+zkD4W0Nab
	x5o7Qh2QE6ae/AI8O9xiSiRVoq3G9WubWyFlfY4zpRHKg0g9Tec2kk4a+rklsGPWCCL19HRB+/D
	eYUr+WSieMzA==
X-Gm-Gg: AZFdTZdf5uiSw765sEh4vubJbMUg9463ZzhiiClX99cG/TfqkgM2WpvzD99tUbKL7zp
	+n0SkRoP7P+/je3mmfBa3hfOQFuAk2UNO9o4DbMKqg5Tylsh3DyEX2YbvC4R8xxhCWAyO9jV7Zz
	zlrF9rCrmRn9wNbDk9qcpQ3BLyB2ydP5IJJIDcrafIauoLPG7os4MASntktUZ9iNS4X/JB+Hlm1
	7lZGqBwwrFexU+9ZjWrLlu1jc3G4qRK9kuUpDWiE6xbx6Lxctf/V8lgX4UANQ2xV7P9MeaEVw5d
	bvgKlOW1SpUtzm8IPKLGf0/E8J8doAal8RcRYZe4Txz4BzCEvzWz1qI8VUn/e+Q+8MyV9xSsl//
	9wtvDBFBRWhkIYwai+xEkXoxABJQky6/SCusNHwcRjozzkHRr9auUbZ3TLBrH75rUs+uxK9xPUa
	fsrBzBloFN1dBahiMPcb++eimXm3TaVd2zZcnINf5gaT0aRg9Kdf4D8Oo/uCdmHd/nfEtFP/0sV
	1yXvz0TgrIY
X-Received: by 2002:a05:6000:2f83:b0:4ef:ecf4:f6d4 with SMTP id ffacd0b85a97d-4eff799714dmr2013230f8f.7.1797880588126;
        Mon, 21 Dec 2026 11:16:28 -0800 (PST)
X-Received: by 2002:a05:6000:2f83:b0:4ef:ecf4:f6d4 with SMTP id ffacd0b85a97d-4eff799714dmr2013183f8f.7.1797880587589;
        Mon, 21 Dec 2026 11:16:27 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:994b:2b8b:ccb5:21e6? ([2a02:908:1242:30e0:994b:2b8b:ccb5:21e6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm8366932f8f.6.2026.12.21.11.16.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:16:27 -0800 (PST)
Message-ID: <14d4ca04-3ecc-41f9-bbf3-93a6331f343f@canonical.com>
Date: Mon, 21 Dec 2026 20:16:25 +0100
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
Subject: Re: [PATCH AUTOSEL 7.3-6.1] LoongArch: Set NX compat flag in PE/COFF
 efi header
To: Sasha Levin <sashal@kernel.org>
Cc: Huacai Chen <chenhuacai@loongson.cn>, chenhuacai@kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, patches@lists.linux.dev,
 Ard Biesheuvel <ardb@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-77-sashal@kernel.org>
Content-Language: en-US
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20261221171316.1184659-77-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/21/26 17:49, Sasha Levin wrote:
> From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> 
> [ Upstream commit 21e3af1bc639c4bd2376d155def53fe0e9ea1264 ]
> 
> The flag IMAGE_DLLCHARACTERISTICS_NX_COMPAT informs the firmware that
> the EFI stub binary does not rely on pages that are both executable and
> writable.
> 
> As the Linux kernel neither has RWX sections nor needs RWX pages for
> relocation we should set the flag.
> 
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Hello Sasha,

While the Linux as EFI binary conforms to NX compatible there are two 
places in the 7.4 kernel that do not conform to the NX compatibility:

* zboot alloc_preferred_address()
* efi_relocate_kernel() in drivers/firmware/efi/libstub/loongarch-stub.c

Both move the kernel to EFI_LOADER_DATA which with an enforcing firmware 
will not be executable. This needs to be fixed, probably by calling the 
EFI memory attribute protocol via efi_remap_image().

Until then we should not backport this patch.

Best regards

Heinrich

> ---
> 
> LLM Generated explanations, may be completely bogus:
> 
> I recommend **YES** for 7.3.6. It's a one-line PE/COFF header change
> that applies cleanly and matches the same change already taken into
> stable for arm64, RISC-V and zboot. The main caveat: no user has
> reported a failure on LoongArch.
> 
> ## Phase 1: Commit message
> 
> - **1.1 Subject:** `LoongArch:` with the verb "Set". It sets the NX-
>    compatible flag in the EFI PE/COFF header.
> - **1.2 Tags:** only two Signed-off-by lines (Heinrich Schuchardt of
>    Canonical, the author, and Huacai Chen, the LoongArch maintainer).
>    There is no Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Link: or
>    Cc: stable.
> - **1.3 Body:** `IMAGE_DLLCHARACTERISTICS_NX_COMPAT` tells the firmware
>    or loader that the image never needs memory that is both writable and
>    executable. The kernel has no RWX sections and needs no RWX pages to
>    relocate, so the flag should be set. No crash or reproducer is
>    described. The practical effect comes from the identical RISC-V commit
>    by the same author (d41373a4b9109): "The flag is used by some distro
>    versions of GRUB to decide if the EFI binary may be executed."
> - **1.4 Hidden bug fix?** Partly. Leaving the flag at 0 under-declares
>    the image, so loaders or firmware that require NX compatibility (for
>    example under Secure Boot policies) can refuse to load it or relax
>    protections. Upstream treated the same omission as a stable-worthy bug
>    on RISC-V (Fixes: + Cc: stable) and on arm64 (Cc: stable).
> 
> ## Phase 2: Diff
> 
> - **2.1** One file, `arch/loongarch/kernel/efi-header.S`: one line
>    added, one removed. It changes data in the header macro only; no code.
> - **2.2** Before, the DllCharacteristics field was `0`. After, it is
>    `IMAGE_DLLCHARACTERISTICS_NX_COMPAT` (0x0100). Nothing changes in the
>    kernel at run time; only how the firmware or loader treats the image.
> - **2.3** Category: firmware compatibility metadata, like a quirk. The
>    real question is whether the claim it makes is true. I checked:
>    - The PE `.text` section, from `.Lefi_header_end` to `__inittext_end`,
>      is marked CODE|READ|EXECUTE. It holds head, text and init/exit text.
>    - The PE `.data` section, from `__initdata_begin` to `_end`, is marked
>      DATA|READ|WRITE.
>    - The stub is built with `--prefix-alloc-sections=.init`. Its globals
>      land in `INIT_DATA_SECTION`/`.init.bss`, which sit in the RW region,
>      and `.got` is also in the RW region.
>    - So no section is RWX.
> - **2.4** The change is trivially correct as written. The only possible
>    regression is firmware changing its policy because the flag is set;
>    Phase 8 covers that.
> 
> ## Phase 3: Git history
> 
> - **3.1 Blame:** the `.short 0` line comes from ead384d956345
>    ("efi/loongarch: Add efistub booting support", 2022, the v6.1 cycle).
>    It has never been changed since.
> - **3.2 Fixes:** there is no Fixes: tag. The logical origin is
>    ead384d956345, which is in this tree.
> - **3.3 File history:** 7b2afeafaf9c2, 46550e2b878d6 (which renamed the
>    macro to `IMAGE_DLLCHARACTERISTICS_NX_COMPAT`, v6.16 cycle),
>    414cefc798a30 and ead384d956345. The renamed macro exists in this tree
>    (`include/linux/pe.h:150`). The patch is standalone; it is not part of
>    a series.
> - **3.4 Author:** Heinrich made the RISC-V equivalent and many other
>    RISC-V/EFI commits. The maintainer, Huacai Chen, applied this one.
> - **3.5 Dependencies:** none beyond the macro, which is present.
> 
> ## Phase 4: Mailing list
> 
> - **4.1** `b4 dig` found a single version: "[PATCH 1/1] loongarch: efi:
>    Set NX compat flag in PE/COFF header", 2026-09-20,
>    <20260920091237.136637-1-heinrich.schuchardt@canonical.com>. The
>    thread is two messages. The only reply is Huacai's "Applied, thanks."
>    There were no objections and no stable discussion.
> - **4.2** Huacai's reply was Cc'd to WANG Xuerui, Arnd Bergmann, Jiaxun
>    Yang, Ard Biesheuvel, loongarch@lists.linux.dev and LKML, so the EFI
>    maintainer (Ard) saw it.
> - **4.3** No bug report is linked.
> - **4.4** Siblings on other architectures, all upstream:
>    - x86: 24b72bb12e84c (2022)
>    - zboot: c7d9e628b8ff4, "Cc: stable # v6.2+"
>    - arm64: 3c66bb1918c26, Cc: stable
>    - riscv: d41373a4b9109, Cc: stable + Fixes:, acked by Ard
> - **4.5** A `lei` search for NX_COMPAT + LoongArch found no stable
>    discussion.
> 
> ## Phase 5: Code semantics
> 
> - **5.1–5.3** The changed field is read by UEFI firmware and PE loaders
>    (GRUB, shim) when they load `vmlinux.efi`. The LoongArch stub then
>    copies the kernel into an `EFI_LOADER_DATA` allocation
>    (`efi_relocate_kernel`) and jumps to it after ExitBootServices
>    (`efi_boot_kernel`).
> - **5.4** Both LoongArch defconfigs set `CONFIG_EFI_ZBOOT=y`, so the
>    default image is `vmlinuz.efi`. The zboot header
>    (`drivers/firmware/efi/libstub/zboot-header.S:66`) already sets
>    NX_COMPAT, and zboot reaches the same `efi_stub_common` →
>    `handle_kernel_image` → relocate-and-jump path. That path has been
>    booting with the flag declared since 2023. This patch only affects
>    users who boot the uncompressed `vmlinux.efi` (EFI_ZBOOT=n).
> - **5.5** Every other EFI-stub architecture in this tree already sets
>    the flag: arm64, riscv, x86 and zboot. LoongArch was the only one
>    missing it.
> 
> ## Phase 6: This tree
> 
> - **6.1** The tree is v7.3.6. The buggy line exists here, unchanged
>    since v6.1.
> - **6.2** The file blob here (6df56241cb95a) is identical to the
>    upstream parent's blob, and `git apply --check` passes. It applies
>    cleanly.
> - **6.3** No other fix for this is present.
> 
> ## Phase 7: Subsystem
> 
> - **7.1** This is LoongArch EFI boot, which is architecture-specific:
>    important for LoongArch users, peripheral overall.
> - **7.2** The file rarely changes (five commits since 2022).
> 
> ## Phase 8: Impact and risk
> 
> - **8.1 Who is affected:** LoongArch systems that boot `vmlinux.efi`
>    through UEFI.
> - **8.2 Trigger:** a loader or firmware policy that requires or honours
>    NX_COMPAT. Without the flag, the image can be refused or loaded with
>    weaker protections. I did not verify which LoongArch distro GRUB or
>    shim builds enforce this.
> - **8.3 Severity:** if a loader refuses the image, the kernel does not
>    boot (high, but only under that policy). Otherwise the effect is
>    reduced hardening (low/medium).
> - **8.4 Benefit vs risk:** the benefit is moderate (bootability and
>    consistency with every other architecture). The risk is very low: a
>    one-line metadata change whose claim holds for the section layout, and
>    whose boot path is already exercised by zboot images that set the
>    flag.
> 
> ## Phase 9: Synthesis
> 
> **For backporting:**
> - It's one line, applies cleanly and has no dependencies.
> - The same change was taken as a stable fix on arm64, RISC-V (with
>    Fixes:) and zboot.
> - The section layout shows no RWX.
> - The default zboot images have run the same stub path with the flag
>    declared for years.
> 
> **Against backporting:**
> - No reported failure.
> - No stable tag from the maintainer.
> - It only affects non-zboot images.
> 
> **Stable rules checklist:**
> 
> | # | Criterion | Result |
> |---|---|---|
> | 1 | Obviously correct | PASS (section flags checked) |
> | 2 | Fixes a real problem | PASS, weak (wrong capability declaration;
> enforcement by specific loaders not verified) |
> | 3 | Important | PASS, borderline (bootability under NX-enforcing
> loaders) |
> | 4 | Small | PASS (1 line) |
> | 5 | No new features | PASS (header metadata; the same class as the
> stable-tagged siblings) |
> | 6 | Applies | PASS |
> 
> **Exception category:** firmware compatibility workaround, similar to a
> quirk.
> 
> ## Verification
> 
> - [Phase 1] Read the upstream commit 21e3af1bc639c (`git describe
>    --contains`: v7.4-rc1); its only tags are two SoBs.
> - [Phase 2] `efi-header.S:70-96`: `.text` is CODE|READ|EXECUTE and
>    `.data` is DATA|READ|WRITE. `vmlinux.lds.S:44-112` puts
>    `.init.data`/`.init.bss`/`.got` after `__initdata_begin`. Stub section
>    prefixing is at `drivers/firmware/efi/libstub/Makefile:154`.
> - [Phase 3] `git blame -L54`: the line comes from ead384d956345 (v6.1
>    cycle). The macro is at `include/linux/pe.h:150`.
> - [Phase 3] `git show` of 3c66bb1918c26 (arm64), c7d9e628b8ff4 (zboot)
>    and d41373a4b9109 (riscv): all carry Cc: stable. 24b72bb12e84c (x86)
>    is in this tree.
> - [Phase 4] `b4 dig -a`: v1 only. The mbox has two messages; the only
>    reply is Huacai's "Applied, thanks."
> - [Phase 4] `lei` search: no stable-list discussion found.
> - [Phase 5] `loongarch-stub.c:39-123` and `loongarch.c:60-104`:
>    relocation into `EFI_LOADER_DATA`, then a jump after ExitBootServices.
> - [Phase 5] `zboot-header.S:66` sets NX_COMPAT;
>    `loongson32/64_defconfig` have `CONFIG_EFI_ZBOOT=y`.
> - [Phase 6] `git describe`: v7.3.6. The file blob matches the upstream
>    parent exactly; `git apply --check` passes.
> - UNVERIFIED: which LoongArch GRUB/shim/firmware builds actually refuse
>    images without NX_COMPAT. I also don't know whether LoongArch UEFI
>    firmware enforces NX on `EFI_LOADER_DATA` depending on this flag; that
>    risk is the same one the zboot path already carries.
> 
> **YES**
> 
>   arch/loongarch/kernel/efi-header.S | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/loongarch/kernel/efi-header.S b/arch/loongarch/kernel/efi-header.S
> index 6df56241cb95a..c041dad5bbb6c 100644
> --- a/arch/loongarch/kernel/efi-header.S
> +++ b/arch/loongarch/kernel/efi-header.S
> @@ -51,7 +51,7 @@
>   	.long	.Lefi_header_end - _head		/* SizeOfHeaders */
>   	.long	0					/* CheckSum */
>   	.short	IMAGE_SUBSYSTEM_EFI_APPLICATION		/* Subsystem */
> -	.short	0					/* DllCharacteristics */
> +	.short	IMAGE_DLLCHARACTERISTICS_NX_COMPAT	/* DllCharacteristics */
>   	.quad	0					/* SizeOfStackReserve */
>   	.quad	0					/* SizeOfStackCommit */
>   	.quad	0					/* SizeOfHeapReserve */

