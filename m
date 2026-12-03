Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300445;
	b=I0WEqIXkRmqaMnsgpXs32fqewjInLRNSCA5L3MRn36nWxxTF3hPeeW78+/m4K9jVT9uZ
	 wDUUuKN08wuzpq98Ulszzj1rj+JzHhL8N61WhEr5/wv71Y5ZanieDfn7L5m8xjCkX48sj
	 BBYtLt3mGUnG1zUuxcwCMI5NApWPTsLONskyolctMA4x8R4McCsLvSlQgEnqQtSyWerCh
	 u5WDaQqOM7Le0sFejJNRWnb3eZ0tayA07ymw7imVtpYongpkvS6e/GhltfMfdIpu/+eX0
	 2LAVkl0CMPEqPskDF2VpLfKtlHpDhvzbPF0d7J8o+MDrBEckg6CUoWsjjiVxX5HuXVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300445;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D1KliTchzeXM0DxL+4mCKTecYlOzJvuc/mgXwQPGRh0=;
	b=FOx7T2sGZ1jASXDNnO17zucpwPAKICCHj6cjItkT9vxtCoY4lna8SeoTyrY9JeU8hrpj
	 nJgkXTEuXbIjNuJukoHQEhSZ29GdjWJ5AmeWeqvORfWMqbTY91CZNB/669J2r4S1Mq1HO
	 emL69a2+h9UdWxkVybVkAndmfMNuXwSx9OzOTH1X4hNT8OjjMWNB7Nu5UWGzqWlaJhlRO
	 dCnLHiSPFwLHx0B1/EAhp7F6ye61ZHAghqFqOxNUAmZW/Qjne3ckJS1kcjGNGYmdHGiFw
	 Aq/SuCN5z2RkGUsDyuOkfvE/E9T0V2SQssj2bj1dDIkma04Ixj2YRScKQZyCq2PlyEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MesbGAB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32802606A33E
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 12:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MesbGAB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C255D1F00926
	for <loongarch@lists.linux.dev>; Thu,  3 Dec 2026 12:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300444;
	bh=D1KliTchzeXM0DxL+4mCKTecYlOzJvuc/mgXwQPGRh0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MesbGAB2rcCmmbXqNb3uHtiF/QLCufKGC2xMX9D/WBWLdTpvsWEBLjTeDB0cLuFRG
	 FQvVw78YEF8uLWYP6O2btXPy+Eid125guiWZRxCR/okZg62QxIuB4X4UAYctCMpWy4
	 1l8T18r//A6UJldYgJ8lQFkc8wVXIyeLz/xG23EY9Ihq+/Nvf6qfPeDM5C73qqn7DJ
	 mz/kMvjITaBg+tJNwfgEwAAnra5U1jgrqbRDfBbmZSpJSZtWGikwUHU1M9VaV8RINV
	 xQB5PnhUDLhdG0e3fIMDAA19dWJCJusekv507S5gLSMaEvl5LJqhiONTI2pD9t+NmN
	 iSVIpcVv9HBZQ==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so19150691a12.0
        for <loongarch@lists.linux.dev>; Thu, 03 Dec 2026 04:20:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLEI0z8SiDCQB0NxtCEx5rAvPPaRx8/1xYxiJHFueuFEZ1M0u3A5HbIoETrEbQNOpITHgdM7ICfQs=@lists.linux.dev
X-Gm-Message-State: APuU4Z85MOGOqhmVCQ27sY2oRhnihvjrf2TYaDPgMBX5TZh6c5r8gEYj
	LkcQHA6T9GKgEu60xlxsitMeu/S3x1NA5qYmXlQGg1yhKsVSyVZcKk+g+bgkM0vN7Hc5ZNCIvum
	XoEzev09IalfVcvrvLJ5d8cemBR8DBlo=
X-Received: by 2002:a05:6402:400d:b0:6b5:9849:e328 with SMTP id
 4fb4d7f45d1cf-6ba37ebdda1mr30161094a12.39.1796300443377; Thu, 03 Dec 2026
 04:20:43 -0800 (PST)
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <C95EAA0918240E5D+20261123131944.77149-1-luoqiu@kylinsec.com.cn>
In-Reply-To: <C95EAA0918240E5D+20261123131944.77149-1-luoqiu@kylinsec.com.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 3 Dec 2026 20:20:29 +0800
X-Gmail-Original-Message-ID: <CAAhV-H73=c1++n_XxzAFhdFk0A2XZuQJxFcZoXw8=JtMMfrszQ@mail.gmail.com>
X-Gm-Features: Aa3M54qo3302gUAJyWXPgJJDqX56zPo_fwkKnyTeZy_D54MY5_JSc69raArOaOE
Message-ID: <CAAhV-H73=c1++n_XxzAFhdFk0A2XZuQJxFcZoXw8=JtMMfrszQ@mail.gmail.com>
Subject: Re: [PATCH v3] platform/loongarch: laptop: Fix backlight device
 lifetime on unload
To: Luo Qiu <luoqiu@kylinsec.com.cn>
Cc: Jianmin Lv <lvjianmin@loongson.cn>, Yao Zi <ziyao@disroot.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	"Rafael J . Wysocki" <rafael.j.wysocki@intel.com>, Zixing Liu <liushuyu@aosc.io>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.


Huacai

On Mon, Nov 23, 2026 at 9:20=E2=80=AFPM Luo Qiu <luoqiu@kylinsec.com.cn> wr=
ote:
>
> The driver registers a platform backlight device during module init but
> discards the returned pointer. Consequently, the device is never
> unregistered when the module is removed, leaving its ops callbacks
> pointing into freed module text. After module removal, reading the
> backlight's actual_brightness attribute can call the stale callback and
> crash the kernel. Registration failures are also silently ignored.
>
> Store the returned pointer, use it for resume, and unregister it on
> module exit. Check and report backlight registration failures.
>
> Fixes: 6246ed09111f ("LoongArch: Add ACPI-based generic laptop driver")
> Signed-off-by: Luo Qiu <luoqiu@kylinsec.com.cn>
> ---
> Changes in v3:
> - Fix continuation line indentation and argument alignment.
>
> No functional changes.
>
>  drivers/platform/loongarch/loongson-laptop.c | 25 +++++++++++++-------
>  1 file changed, 17 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/platform/loongarch/loongson-laptop.c b/drivers/platf=
orm/loongarch/loongson-laptop.c
> index 4ec56621db24..c9170330e630 100644
> --- a/drivers/platform/loongarch/loongson-laptop.c
> +++ b/drivers/platform/loongarch/loongson-laptop.c
> @@ -56,6 +56,7 @@ static acpi_handle hotkey_handle;
>  static struct key_entry hotkey_keycode_map[GENERIC_HOTKEY_MAP_MAX];
>
>  static bool bl_powered;
> +static struct backlight_device *backlight_dev;
>  static int loongson_laptop_backlight_update(struct backlight_device *bd)=
;
>
>  /* 2. ACPI Helpers and device model */
> @@ -194,13 +195,12 @@ static int loongson_hotkey_resume(struct device *de=
v)
>  {
>         int status =3D 0;
>         struct key_entry ke;
> -       struct backlight_device *bd;
>
> -       bd =3D backlight_device_get_by_type(BACKLIGHT_PLATFORM);
> -       if (bd) {
> -               loongson_laptop_backlight_update(bd) ?
> -               pr_warn("Loongson_backlight: resume brightness failed") :
> -               pr_info("Loongson_backlight: resume brightness %d\n", bd-=
>props.brightness);
> +       if (backlight_dev) {
> +               loongson_laptop_backlight_update(backlight_dev) ?
> +                       pr_warn("Loongson_backlight: resume brightness fa=
iled") :
> +                       pr_info("Loongson_backlight: resume brightness %d=
\n",
> +                               backlight_dev->props.brightness);
>         }
>
>         /*
> @@ -409,6 +409,7 @@ static int laptop_backlight_register(void)
>  {
>         int status =3D 0, ret;
>         struct backlight_properties props;
> +       struct backlight_device *bd;
>
>         memset(&props, 0, sizeof(props));
>
> @@ -426,9 +427,12 @@ static int laptop_backlight_register(void)
>         props.power =3D BACKLIGHT_POWER_ON;
>         props.type =3D BACKLIGHT_PLATFORM;
>
> -       backlight_device_register("loongson_laptop",
> -                               NULL, NULL, &backlight_laptop_ops, &props=
);
> +       bd =3D backlight_device_register("loongson_laptop", NULL, NULL,
> +                                      &backlight_laptop_ops, &props);
> +       if (IS_ERR(bd))
> +               return PTR_ERR(bd);
>
> +       backlight_dev =3D bd;
>
>         return 0;
>  }
> @@ -622,6 +626,11 @@ static void __exit generic_acpi_laptop_exit(void)
>                                 generic_subdriver_exit(&generic_sub_drive=
rs[i]);
>                 }
>         }
> +
> +       if (backlight_dev) {
> +               backlight_device_unregister(backlight_dev);
> +               backlight_dev =3D NULL;
> +       }
>  }
>
>  module_init(generic_acpi_laptop_init);
> --
> 2.56.1
>
