Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797406484;
	b=ZI40Eo2KxEOGPYe1+3geco2Ty1mTQXyBFc7v+Ul1ZHcD5RfmDBR7L23jWQP0fJR1hxVe
	 8f5JM+jCVuEQ8wXA3tRtuTero3BmoVsIludBcxvbeRN67SDWcIMNVq2LJkkUHyeymyOh2
	 7kLN1tdfumJNNmyHy80lUv0TSRhMbesDWPKqNragfOQIB1taHTaG/XuFwZguxhwnvnqq6
	 w7577YWbCyGjdq+2qM49bmv4ORYvvUA/FVM/2zzS4MeAxiuFNPwa7eFTlQs1H+xn8vqIO
	 lpUFJT+KGG25L5PhPH8TxuY4S7SyI+pDzEtJh3COgd1+UvI1VmwIPJgjuVbpQlx2RFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GCKiJJv/+B5uCgK8YCpbNVD9GRB0zjwmx+A6JePSvTo=;
	b=OZazleBiMxpghFytuHTuO/E+NcRjAlrJ7lPWQY/khHe+3fyqO+HybInJBReU1jUc5rkq
	 1QsP4qzx+SHmZI/lzXC0yZknNMR8SNrvOpXRPbRFmGQ6WisHccFujvY6CLfZeGUedZtck
	 SWIhxPPAP8QMm8AYbGorSXgTkgYF2x7w86VJYd7smb0zaLWzT5LNybJHXf4kRq4TJ4Izc
	 47Vo3ypWwDNvN9OImPe1Bm4mTPT+ww9iQ0mtD8VvuHc7oqk5cJP90tDZse1xH8xZ/nTsU
	 K1aX4W9+7kFqa5UlRiNX+FugE2imyLhx0Karx8mCemfU/9cui9Qp+rqvthr119fSYjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNJrn+2M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49561606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49561606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNJrn+2M
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4932b13c4ccso1081663fac.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:34:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797406483; cv=none;
        d=google.com; s=arc-20260327;
        b=T6mdEohlFSob/yeBB5K1KfzLYoyRqH4NUKWDdTK4cLtNjbjv0OjaH811rPC2c18TkO
         ZNAlKjED996SreFtWJniMBVUbiFA5qH3Z+Iq8KoTsdyargxKI1fllvQo/v2g2AI4aJQN
         yKZg6XbwqdshRrs7olGp21XRjVXlXpDDY6nfg2hnQscQHcfdDdCgdN/zn6fGN6gqxXWq
         pfnil5KQXUEHYmVA9C+Fj44sntn2mKCaMPaGOrIOzdS8PClGDwu8e8F6rTWtb9ogfr1j
         B9ET9tJxC4WZsU54TKV9Z/ztLkznqgDpENdPK95jCp67iLhVVju953RsqbSOhJx1pRDK
         a1SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GCKiJJv/+B5uCgK8YCpbNVD9GRB0zjwmx+A6JePSvTo=;
        fh=6qFIyqruCi17h3kJ5rmtKQ3cIqLZRcIfFaoHGPThPuw=;
        b=bRS4m/hQ3jI5Yr3BET4ZM73k4Tr7XN++4HWh9DI+ujsZjpi9YwhyYpFpfkYvXLN5le
         lhi4tzSFAq3W7I0CZXeHw9nCGg4H/zWMAFD3YLY0UQgvJld0S57iMJhzU6zugDTlbKH7
         iFRjVIv5vnR5XjVHZ9JAOWJpy3x4/IvRAKM+pk6lKY5AC/rjU7DTZjo0HdsJ9FJEyVcj
         4/ZOfzZ5dFc59fE8g9I4lt2Y1P+TZ3VRCFvpTSG1UaxVlOFaADLXy/jdjrRsRE2tdOkg
         F7rwrW7FzT5B6AuVOfe6YRxu3TJpn6m40t/CNkv2xnMJtyR1QQRkWWmuJEz/I2ZA/OZ6
         3pJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406483; x=1798011283; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCKiJJv/+B5uCgK8YCpbNVD9GRB0zjwmx+A6JePSvTo=;
        b=gNJrn+2MvEigSSx1XJC0dJ5Mx993JGrLSdC28omM3FaMtWfzxVF5syfz85/5MAh1ON
         mIxbTEyfINAgNzMg40Rd31slgm4m9g8BJ9jQTGObgmJbJ/iF38rz5TYfA9LDMqqSrZ4m
         aUP37HGrwcZxs2ODPqoqPJ9LGDTOPCpyyZSIcatKKb2dJ7I3hWcwFjGjERjRzNNoA5IX
         vuX+568vVSr8jzqYPOBVmUxpfTIUaFZGDI4dIuryuY7MWRHaywWZ3AQiK5tnLyE4CX7B
         VCPesU0LqYBv95x24qzaO1aWarTy16yrIWB/k2fgMeDDwKg3aIQSgxp5xxbuvknUDmH3
         Y95A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406483; x=1798011283;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GCKiJJv/+B5uCgK8YCpbNVD9GRB0zjwmx+A6JePSvTo=;
        b=X8iJIbOEGLq/KJhvEa7bZSQL8Bbx4cwwfHq/1eo8rMiskpzkHzjYjLeBd0Uywjah20
         CqV3FS9F7H5TGXvoWivzmsKHDo6bAURVtPEzYzCrA3dFQxXtMOVc2nAUv6vxSEefLIhf
         xUPED//mVh2+xYicHElsUKtmuHOepJwbjvg2wZKKLey04+7RIL4UHW4vzZEGKMdZ33m7
         Y5bWenkCGFrUF3IfOfvTAQT2qhgvEfZftYKUQAQ0NLg7HuN5indI4OkQ8NU7TzzaE+WB
         Rx3Hbkakc5xGDKm1oEsXLOcwW7cuZLKF/K5L4stDplCurheP3qnJqpmoys6bX2kQInhg
         Jesg==
X-Forwarded-Encrypted: i=1; AL+hErEnxDoyIzKfExGYxk4uXWCNK5e0lGKqAatQVU2UTetFBB1V0WNw122vSrdNavRq06n395UVK5YgnGFU@vger.kernel.org
X-Gm-Message-State: AB4q+uGp7KUMKQWUyDdj5tEons3MuH9hTFzxTptkRp9lTu4+WUKIt8KQ
	dxtCGO/WWwjOZFzfGPsi2AQytq1jbW16KPR5oWLhrMo+dpVrJLdQ/YmoD07VnTKih8fcWeBriHo
	4egx+g1lYou7K5wG5OgE4plGBBHG9GoM=
X-Gm-Gg: AZFdTZcpWcDyPtIbpaYhMnjOD7vxv6FGAEhow8LT2mU+ojZunhHgG/lzJ33PmGrxHpj
	5sEgsXfefe6acrSVuMqLjkP1MarGbPCz0/lpuvHEKfVYIf7E9mBhIZnH80HH+gos2k6SL6jj1n0
	NuU79ivjAaKg9Wm99fneMs3aan1vq/hopwCvEihwraypGBXEVorUgYUI0ztIlIFuYduA50Ka/vO
	SkFTrtyN8VD0REkWvHzWwKqRMknLJwcqz9LhHsEcPyGAs6iYBWcyDRAiqyWTZn9Uer95K8bPzDW
	8gtHY5TzdUmrCb2BIpnxDikb604kk9dOFMT5DJR88Od86y3ZcrCAo2qon//EyJ2oI3UujnyiqJr
	LxPjLMziR1qHXzGFEUCaa0O3seOROxK3mcDU01mP02EoYl5NTyxqBubVUsv6ZhwRhvRL85e2sbS
	mZxd1CqLeAnmKaIxr9D9RefTavYAbpeZR8FQVfEWXZ1uX3/BY=
X-Received: by 2002:a05:6871:5d02:b0:4a7:2473:8688 with SMTP id
 586e51a60fabf-5091d552299mr1356256fac.5.1797406482947; Tue, 15 Dec 2026
 23:34:42 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223908.177979-1-wafgo01@gmail.com> <20261215223908.177979-4-wafgo01@gmail.com>
In-Reply-To: <20261215223908.177979-4-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 15 Dec 2026 23:34:06 -0800
X-Gm-Features: Aa3M54pVS9bFDjlthOPU19wFMExY2MV3dnSAxscg4twlRohqB5rCPEAq1W6o1IY
Message-ID: <CABOQOSVEtSNQQ-F_yh+XT-2P9oEr5cGtoYo_xmqhgxhFLZVkoA@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 03/10] bcma: host_soc: Add support for an
 embedded WLAN bus
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Arend van Spriel <arend.vanspriel@broadcom.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 14:39, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> The BCM47622 has two WLAN slices, each one a bcma bus with its own
> ChipCommon. These ChipCommon cores have no flash, GPIO, watchdog or
> SPROM that we can use. Add an embedded_wlan flag to the bus and skip
> these parts when it is set. The flag comes from the match data of the
> platform driver. The compatible itself is added later, when the bus
> can be scanned.
>
> Also update the help text of BCMA_HOST_SOC, it is not only for BCM47XX.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  drivers/bcma/Kconfig             |  4 ++--
>  drivers/bcma/driver_chipcommon.c |  7 ++++---
>  drivers/bcma/host_soc.c          | 10 ++++++++++
>  drivers/bcma/main.c              | 28 ++++++++++++++++++----------
>  include/linux/bcma/bcma.h        |  5 +++++
>  5 files changed, 39 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/bcma/Kconfig b/drivers/bcma/Kconfig
> index b9558ff20830..3c0334b463f5 100644
> --- a/drivers/bcma/Kconfig
> +++ b/drivers/bcma/Kconfig
> @@ -33,8 +33,8 @@ config BCMA_HOST_SOC
>         depends on HAS_IOMEM
>         help
>           Host interface for a Broadcom AIX bus directly mapped into
> -         the memory. This only works with the Broadcom SoCs from the
> -         BCM47XX line.
> +         the memory. This works with the Broadcom BCM47XX and BCM5301X
> +         SoCs and with the WLAN subsystem of the BCM47622.
This should probably be more generic, since the AX core exists in more
than just bcm47622. Try to figure out what would be the best way to
name it. Maybe BCMBCA or BCM67XX?
>
>           If unsure, say N
>
> diff --git a/drivers/bcma/driver_chipcommon.c b/drivers/bcma/driver_chipcommon.c
> index ca268dfcb1e4..781334982c78 100644
> --- a/drivers/bcma/driver_chipcommon.c
> +++ b/drivers/bcma/driver_chipcommon.c
> @@ -184,7 +184,7 @@ void bcma_core_chipcommon_early_init(struct bcma_drv_cc *cc)
>         if (cc->capabilities & BCMA_CC_CAP_PMU)
>                 bcma_pmu_early_init(cc);
>
> -       if (bus->hosttype == BCMA_HOSTTYPE_SOC)
> +       if (bus->hosttype == BCMA_HOSTTYPE_SOC && !bus->embedded_wlan)
>                 bcma_core_chipcommon_flash_detect(cc);
>
>         cc->early_setup_done = true;
> @@ -192,6 +192,7 @@ void bcma_core_chipcommon_early_init(struct bcma_drv_cc *cc)
>
>  void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
>  {
> +       struct bcma_bus *bus = cc->core->bus;
>         u32 leddc_on = 10;
>         u32 leddc_off = 90;
>
> @@ -200,7 +201,7 @@ void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
>
>         bcma_core_chipcommon_early_init(cc);
>
> -       if (cc->core->id.rev >= 20) {
> +       if (cc->core->id.rev >= 20 && !bus->embedded_wlan) {
>                 u32 pullup = 0, pulldown = 0;
>
>                 if (cc->core->bus->chipinfo.id == BCMA_CHIP_ID_BCM43142) {
> @@ -217,7 +218,7 @@ void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
>         if (cc->capabilities & BCMA_CC_CAP_PCTL)
>                 bcma_err(cc->core->bus, "Power control not implemented!\n");
>
> -       if (cc->core->id.rev >= 16) {
> +       if (cc->core->id.rev >= 16 && !bus->embedded_wlan) {
>                 if (cc->core->bus->sprom.leddc_on_time &&
>                     cc->core->bus->sprom.leddc_off_time) {
>                         leddc_on = cc->core->bus->sprom.leddc_on_time;
> diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
> index 50816d7bda2a..c2562f177331 100644
> --- a/drivers/bcma/host_soc.c
> +++ b/drivers/bcma/host_soc.c
> @@ -9,6 +9,7 @@
>  #include "scan.h"
>  #include <linux/slab.h>
>  #include <linux/module.h>
> +#include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <linux/bcma/bcma.h>
>  #include <linux/bcma/bcma_soc.h>
> @@ -165,6 +166,10 @@ static const struct bcma_host_ops bcma_host_soc_ops = {
>         .awrite32       = bcma_host_soc_awrite32,
>  };
>
> +struct bcma_host_soc_data {
> +       bool embedded_wlan;
> +};
> +
>  int __init bcma_host_soc_register(struct bcma_soc *soc)
>  {
>         struct bcma_bus *bus = &soc->bus;
> @@ -205,6 +210,7 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
>         struct device *dev = &pdev->dev;
>         struct device_node *np = dev->of_node;
>         struct bcma_bus *bus;
> +       const struct bcma_host_soc_data *data;
>         int err;
>
>         /* Alloc */
> @@ -223,6 +229,10 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
>         bus->hosttype = BCMA_HOSTTYPE_SOC;
>         bus->ops = &bcma_host_soc_ops;
>
> +       data = of_device_get_match_data(dev);
> +       if (data)
> +               bus->embedded_wlan = data->embedded_wlan;
> +
>         /* Initialize struct, detect chip */
>         bcma_init_bus(bus);
>
> diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
> index 72f045e6ed51..4b35604260b7 100644
> --- a/drivers/bcma/main.c
> +++ b/drivers/bcma/main.c
> @@ -348,6 +348,10 @@ static int bcma_register_devices(struct bcma_bus *bus)
>                         bcma_err(bus, "Error registering NAND flash\n");
>         }
>  #endif
> +
> +       if (bus->embedded_wlan)
> +               return 0;
> +
>         err = bcma_gpio_init(&bus->drv_cc);
>         if (err == -ENOTSUPP)
>                 bcma_debug(bus, "GPIO driver not activated\n");
> @@ -421,11 +425,13 @@ int bcma_bus_register(struct bcma_bus *bus)
>         }
>
>         /* Try to get SPROM */
> -       err = bcma_sprom_get(bus);
> -       if (err == -ENOENT) {
> -               bcma_err(bus, "No SPROM available\n");
> -       } else if (err)
> -               bcma_err(bus, "Failed to get SPROM: %d\n", err);
> +       if (!bus->embedded_wlan) {
> +               err = bcma_sprom_get(bus);
> +               if (err == -ENOENT)
> +                       bcma_err(bus, "No SPROM available\n");
> +               else if (err)
> +                       bcma_err(bus, "Failed to get SPROM: %d\n", err);
> +       }
>
>         /* Init CC core */
>         core = bcma_find_core(bus, bcma_cc_core_id(bus));
> @@ -488,11 +494,13 @@ void bcma_bus_unregister(struct bcma_bus *bus)
>  {
>         int err;
>
> -       err = bcma_gpio_unregister(&bus->drv_cc);
> -       if (err == -EBUSY)
> -               bcma_err(bus, "Some GPIOs are still in use.\n");
> -       else if (err)
> -               bcma_err(bus, "Can not unregister GPIO driver: %i\n", err);
> +       if (!bus->embedded_wlan) {
> +               err = bcma_gpio_unregister(&bus->drv_cc);
> +               if (err == -EBUSY)
> +                       bcma_err(bus, "Some GPIOs are still in use.\n");
> +               else if (err)
> +                       bcma_err(bus, "Can not unregister GPIO driver: %i\n", err);
> +       }
>
>         bcma_core_chipcommon_b_free(&bus->drv_cc_b);
>
> diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
> index 17fc50190014..f71e96b53121 100644
> --- a/include/linux/bcma/bcma.h
> +++ b/include/linux/bcma/bcma.h
> @@ -343,6 +343,11 @@ struct bcma_bus {
>         bool host_is_pcie2; /* Used for BCMA_HOSTTYPE_PCI only */
>         struct pci_dev *host_pci; /* PCI bus pointer (BCMA_HOSTTYPE_PCI only) */
>
> +       /* BCMA_HOSTTYPE_SOC only: WLAN subsystem inside a bigger SoC. Its
> +        * ChipCommon has no flash, GPIO, watchdog or SPROM for us.
> +        */
> +       bool embedded_wlan;
Can you explain the comment? Other SoCs bcma could support might also
have embedded wlan.
> +
>         struct bcma_chipinfo chipinfo;
>
>         struct bcma_boardinfo boardinfo;
> --
> 2.56.1
>
