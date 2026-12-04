Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405383;
	b=fFNHiXwilIoUHG5KO/m9ebxzHKzF40FlGAZkQrIqwV1tanebDI5b/YoeYwzxnQRILayt
	 zw50Dlvss58/nHmWHydyQ6Rt3aNGvgDfH5Hbk95oSs4u1mKcmy/EQc742Yt8M+BSPf37L
	 Q6tfIQgF0YGuWVMBvquzyZYMOU65XEcsJUFheKxf+JfIH8fn5wXPiOIAD4e2uiNJvXJId
	 Vs5w53hc3BcSOnecVFfyQMdEnh1J40fB0PgH2WZO7g3LbC9CjJzJp4cDjHeaR6GqyA3Yp
	 6JaFZZ6LtmxZgq1IuTsh4D9k2nSbP7f3wzHaZ5y2ZI4rdRaRlk01Te+1p0PagNb79MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405383;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=rQQBhekEvHDMTq8BI9JRldHTS38QthPWwdIftoRvooE=;
	b=Op11UyOM25oRabhoL1OfuF/M7oj0m6vFgIy6jTMLb2yNy5xfKknHXMR9FR31SaXsi6Ck
	 Z8C/Y3W6rjDVM3SA5h3dEfN9SKvOAXx01d3lMKhwtO/ytkf4xUi6JgS1uSROC5ieNvRE7
	 wP6xcRCPb3bBr371d75O3sjiAa7zSkAvQqN8zcNMsdIJuAs4A/K5VUwfOgB/gEpruKFFZ
	 aRGFI76F1nATGDLNXEHiU/EXvDJM0OOdf1temOXJTL/tcsUdCVxS4VLKMcw99cwVa54lx
	 RUXG/AZUdm86ZzdXzJjHwttlK6Gps369+8LsIfedY5FB1ErO3MxBnsjCyUkwiSv7cXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Z5vd4R4G;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB81606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 17:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB81606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Z5vd4R4G
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so632034a91.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 09:29:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405382; x=1797010182;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rQQBhekEvHDMTq8BI9JRldHTS38QthPWwdIftoRvooE=;
        b=iFMcTIkz2piTcKOVWfB/cNPrDJ1qNbkonJDMnj6aADaL3k8mc3DbrR8OEfWHbqrBKR
         zLLL2o1MAm9dAj5o/V7xuZG+YnKRVZ4FewCmp5oxPPNOGaiMOOBSlWwI0f9sAoCEzcev
         KTJZXVGLygPD2Ddr8pvoO/WRn2sgFpNlvP9M3WAIzcAS9aAE4A2lSSOCAn/Uu0fM+iQn
         3sm+T8misgw4qD+vBK8sy+qSK2LBeaQG5TxSg/2Giu7M+ejSOyaAx6rp28EhWCuT8hzd
         T8jZ0c8bsxCCVzLpzmLqwSYyZPPpthbisa6dgPcgi2ccAOHwLZpZva9ls9RCU+9j2Yvn
         rXYg==
X-Forwarded-Encrypted: i=1; AL+hErFY0ggZFjHpjSoEVMZ4Hmtt2hKAbet+oiv8wepCZdsu3SLeLFsfc8A7NH5cxokiQrc0hkIZi1pUZLNk@vger.kernel.org
X-Gm-Message-State: AB4q+uFMZl829YRrGuCeE5NAgmx7e9EWn0sd1bUzf5FrOBRdizkwLelA
	Zmtr6+svhd3p1qIFXQB3E1gGj/x9XE4/h/LCsERW8JiY3O8fdvdFPyeEcHzlbsm5bVOCacmWWO6
	ATVVJcZyVHylWL2+U1P8LXy2HdsVbnKjasTuGvma3LgEkAfWxOWlBx/XnQNDSNafkvd0sMR9cf4
	H/q//xCDAc12r1okFQHGTd/sAVM4mgrx3Va4kQjQmE/zGtT9su4xWP07jLDpDCd6S2p6vGHrF3K
	XC1DWhr3f3+9X9KKQ==
X-Gm-Gg: AZFdTZeXIBr/+qyYog5W/9BL84U839t4Yp8DiHj0qJ0mupw4xEAQqyGgbRZMl36E8eG
	Q1Kt4JkbUcQY967j/eB2jvDzEF8XKP+kXbySDjO42zWKMdcIrV7iv66DDVda22JJHxqQKqeRUJZ
	pjJjOci25iLYqFYpOr2X0aITQfJI/rYsMyor/1XxqxCkf5aEz1oiPUuIEMOzuqVBsUGNV8XNZik
	QcioVViTryO7WYFkNFjlHtXdrgnAgXXm6Q77xJ1Ks7n2AquEVme1u6xSK6vJ5Fay7ZIBcWPFKxX
	ao0X1y6HpRffD+UQarTTrl3QeW0K4VzJqGux7ZHntW5Tin59m/yeK1e5N8Fc3hZJzo4j8sNO4du
	rHJCOAZ5+28OGkEvtCqRePWMi9kLT7/l2cqTxEDlDJ1JdwRyyOUi9sn/dWiMWUQhhvFrgRn6vhy
	hPTNlxmhj8Z8Y8VKjIZGMDDpvuqj7JqL0wKmCKQNk=
X-Received: by 2002:a17:90b:4a8b:b0:3b3:7759:d2da with SMTP id 98e67ed59e1d1-3b5e055042cmr2341905a91.5.1796405381888;
        Fri, 04 Dec 2026 09:29:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5de2a052fsm1010130a91.1.2026.12.04.09.29.41
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:29:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-86c3a053d9bso19412957b3.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 09:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796405380; x=1797010180; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rQQBhekEvHDMTq8BI9JRldHTS38QthPWwdIftoRvooE=;
        b=Z5vd4R4G1YdmuwzI8TGGAiB8g8ai0Wa+WdlaPrtmsFgPDh5WKtbGa2jq4aLiMGrGR2
         R5DgUnElRfDkC9wNpK5aS7M/aqLnYzR3HQY0R2DU8jM9ogyede18464gHkG39/IqnLnw
         afGnuzphStbjJ0B9Ef0mqzXfTwjmMF4gHFp3w=
X-Forwarded-Encrypted: i=1; AL+hErG8CssKi5ZB/RoVKk5PIL0Q06Mcd7PINo+MkvAreiSoq7GxrMkIZRXX6yDQeKmSLo+k+FOppXD6wSX0@vger.kernel.org
X-Received: by 2002:a05:690c:58d:b0:8ac:46ff:d376 with SMTP id 00721157ae682-8b660d4a8edmr15161427b3.28.1796405380345;
        Fri, 04 Dec 2026 09:29:40 -0800 (PST)
X-Received: by 2002:a05:690c:58d:b0:8ac:46ff:d376 with SMTP id
 00721157ae682-8b660d4a8edmr15161227b3.28.1796405379953; Fri, 04 Dec 2026
 09:29:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com>
In-Reply-To: <20261204151052.393800-3-wafgo01@gmail.com>
From: William Zhang <william.zhang@broadcom.com>
Date: Fri, 4 Dec 2026 09:29:27 -0800
X-Gm-Features: Aa3M54rzjlDeRv1n0FLQSZEkQSUgxhlfIB0FTDqv_WTSsQhso7HANt7jjgGrJD4
Message-ID: <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lee Jones <lee@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Jie Feng Ho <hjf3108@gmail.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000098f3db0661d238e1"

--00000000000098f3db0661d238e1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Wadim,

This smp enable method was already added by Linus recently:
https://lore.kernel.org/all/20261105-genexis-xg6846-smp-v7-3-rc1-v5-2-4103d=
f2588d3@kernel.org/

Thanks,
William

On Fri, Dec 4, 2026 at 7:11=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> wr=
ote:
>
> CFE without secure firmware does not provide PSCI. It keeps the
> secondary cores in WFI and on wakeup they jump to the address in the
> GPIO GeneralPurpose register (0xff800568).
>
> All cores wake up together, so use a holding pen like mach-versatile.
>
> Tested on BCM6755 (ASUS RT-AX56U).
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  arch/arm/mach-bcm/Makefile         |  1 +
>  arch/arm/mach-bcm/headsmp-bcmbca.S | 36 ++++++++++++++
>  arch/arm/mach-bcm/platsmp-bcmbca.c | 79 ++++++++++++++++++++++++++++++
>  3 files changed, 116 insertions(+)
>  create mode 100644 arch/arm/mach-bcm/headsmp-bcmbca.S
>  create mode 100644 arch/arm/mach-bcm/platsmp-bcmbca.c
>
> diff --git a/arch/arm/mach-bcm/Makefile b/arch/arm/mach-bcm/Makefile
> index 6baedf4c6..d13011a8d 100644
> --- a/arch/arm/mach-bcm/Makefile
> +++ b/arch/arm/mach-bcm/Makefile
> @@ -60,4 +60,5 @@ endif
>  ifeq ($(CONFIG_ARCH_BCMBCA),y)
>  obj-$(CONFIG_DEBUG_BCMBCA)     +=3D board_bcmbca.o
>  obj-$(CONFIG_SMP)              +=3D bcm63xx_smp.o bcm63xx_pmb.o
> +obj-$(CONFIG_ARCH_BCMBCA_CORTEXA7)     +=3D platsmp-bcmbca.o headsmp-bcm=
bca.o
>  endif
> diff --git a/arch/arm/mach-bcm/headsmp-bcmbca.S b/arch/arm/mach-bcm/heads=
mp-bcmbca.S
> new file mode 100644
> index 000000000..9e7d462e8
> --- /dev/null
> +++ b/arch/arm/mach-bcm/headsmp-bcmbca.S
> @@ -0,0 +1,36 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + *  Copyright (c) 2003 ARM Limited (holding pen from mach-versatile)
> + *  All Rights Reserved
> + */
> +#include <linux/linkage.h>
> +#include <linux/init.h>
> +#include <asm/assembler.h>
> +
> +/*
> + * Entry point for secondary CPUs on BCMBCA (CFE, no PSCI).
> + * This provides a "holding pen" into which all secondary cores are held
> + * until we're ready for them to initialise.
> + */
> +ENTRY(bca_secondary_startup)
> + ARM_BE8(setend        be)
> +       mrc     p15, 0, r0, c0, c0, 5
> +       bic     r0, #0xff000000
> +       adr     r4, 1f
> +       ldmia   r4, {r5, r6}
> +       sub     r4, r4, r5
> +       add     r6, r6, r4
> +pen:   ldr     r7, [r6]
> +       cmp     r7, r0
> +       bne     pen
> +
> +       /*
> +        * we've been released from the holding pen: secondary_stack
> +        * should now contain the SVC stack for this core
> +        */
> +       b       secondary_startup
> +
> +       .align
> +1:     .long   .
> +       .long   bca_cpu_release
> +ENDPROC(bca_secondary_startup)
> diff --git a/arch/arm/mach-bcm/platsmp-bcmbca.c b/arch/arm/mach-bcm/plats=
mp-bcmbca.c
> new file mode 100644
> index 000000000..e888a2a37
> --- /dev/null
> +++ b/arch/arm/mach-bcm/platsmp-bcmbca.c
> @@ -0,0 +1,79 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * SMP for BCMBCA Cortex-A7 SoCs booted by CFE without PSCI.
> + *
> + * CFE keeps the secondary cores in WFI. On wakeup all of them jump to t=
he
> + * address in GPIO GeneralPurpose register, so we hold them in a pen.
> + */
> +
> +#include <linux/cacheflush.h>
> +#include <linux/delay.h>
> +#include <linux/init.h>
> +#include <linux/io.h>
> +#include <linux/jiffies.h>
> +#include <linux/smp.h>
> +
> +#include <asm/smp_plat.h>
> +
> +#define BCA_SMP_BOOT_ADDR      0xff800568      /* GPIO->GeneralPurpose *=
/
> +
> +asmlinkage void bca_secondary_startup(void);
> +int bca_cpu_release =3D -1;
> +static DEFINE_RAW_SPINLOCK(bca_lock);
> +
> +/* pen runs with caches off */
> +static void bca_write_cpu_release(int val)
> +{
> +       WRITE_ONCE(bca_cpu_release, val);
> +       smp_wmb();      /* before cache clean */
> +       sync_cache_w(&bca_cpu_release);
> +}
> +
> +static void bca_secondary_init(unsigned int cpu)
> +{
> +       bca_write_cpu_release(-1);
> +
> +       raw_spin_lock(&bca_lock);
> +       raw_spin_unlock(&bca_lock);
> +}
> +
> +static int bca_boot_secondary(unsigned int cpu, struct task_struct *idle=
)
> +{
> +       unsigned long timeout;
> +       int released;
> +
> +       raw_spin_lock(&bca_lock);
> +
> +       bca_write_cpu_release(cpu_logical_map(cpu));
> +       arch_send_wakeup_ipi_mask(cpumask_of(cpu));
> +
> +       timeout =3D jiffies + HZ;
> +       do {
> +               smp_rmb();      /* pairs with bca_write_cpu_release() */
> +               released =3D READ_ONCE(bca_cpu_release) =3D=3D -1;
> +               if (released)
> +                       break;
> +               udelay(10);
> +       } while (time_before(jiffies, timeout));
> +
> +       raw_spin_unlock(&bca_lock);
> +
> +       return released ? 0 : -ETIMEDOUT;
> +}
> +
> +static void __init bca_smp_prepare_cpus(unsigned int max_cpus)
> +{
> +       void __iomem *reg =3D ioremap(BCA_SMP_BOOT_ADDR, 4);
> +
> +       if (WARN_ON(!reg))
> +               return;
> +       writel(__pa_symbol(bca_secondary_startup), reg);
> +       iounmap(reg);
> +}
> +
> +static const struct smp_operations bca_smp_ops __initconst =3D {
> +       .smp_prepare_cpus       =3D bca_smp_prepare_cpus,
> +       .smp_secondary_init     =3D bca_secondary_init,
> +       .smp_boot_secondary     =3D bca_boot_secondary,
> +};
> +CPU_METHOD_OF_DECLARE(bca_smp, "brcm,bca-smp", &bca_smp_ops);
> --
> 2.56.1
>

--00000000000098f3db0661d238e1
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
PRi27wH/XHTDMdyL0Org+kxniXue6MSNJvcQwaLO/UQrmgTygBlVGa+Qg9ZFfS00xvuqeYH7tImO
48WiXeu9rgn5KTH0IWP1+R74KIgxJQ+65la+caZvxwC9V3ik5p/LOGA2qS4GEjGuaYF8QKhRTR4h
/QBSktqZLbzVxpjJXrqFTA2BLlYRp9hPhqNxbn46WuLufpMWhFtjUoQi/8fRRWRsMAY0o1J0f+kB
6EI8FoxPTOpvuLRonqHIWMHk5YRnDdqJ3G5Oc8zmV+UCAwEAAaOCAd4wggHaMA4GA1UdDwEB/wQE
AwIFoDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDov
L3NlY3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5Bggr
BgEFBQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUG
A1UdIAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUF
BwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDag
NKAyhjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJQYD
VR0RBB4wHIEad2lsbGlhbS56aGFuZ0Bicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQw
HwYDVR0jBBgwFoAUACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFHjI7pbQZurVKsSRE/a9
7gUEyVCkMA0GCSqGSIb3DQEBCwUAA4ICAQCFA4fU1GnG8sY7kyUXp5tle+VeWveoWb272jPauU5R
w+udkhVXmnR0Kg7RgkCD00PLTKHNRyegXXDMArs3N9NhO3s9eSp9KjDh+h3WuQWCJH3QBHLGW0qE
fyV87wUtBIy/QsHwO4S8OlOZiXECR7V1EGIF6t3s0W+3UzgYeHL+Ttuhda+2wIVY0EbS0eNH9Vob
4YG17VTBBe7hyobXFpd9d1JGENFzIWncPUshOE0Wv7KlkrRc6aBOpL4p5xO1pHi9h9w8utyHkMoV
nefXixkn5YVHnuV/jbSF/IM4Mlqt0E+n/TRp2c0eR+1AauZKENV2syNBo4aMa0BkmikBjLSnDjt/
TYQdwHNWdV495n71idvueWwTFUhUsnudYcnh42eZENopBOYjVu2WhsffyrNz0hsuR85LriqSuBbf
drd9DMo3DgtfJ7hh4sEAhSw/x/Br86rfLBftZMU02htlnkOI9Tp1QuDsr9+MsqY6AjKeXAy67m7H
TVAZ9uyO9N20yU0p7igESOWKR1ccL1TPA1jrSHK18Y75ot5199FNWeE/UKoDKSML39iPZho9XPh/
/RlsfRFiVOPrI5Gwi4YfIfi0jjEWf310/CYEmA5jrp5gUQSdo/+FgfXLKDFiEHCf5b3B1l70r6bR
WkDCNNacYJWZtSp87i6jmw+l5xx7OkEJ9DGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAX
BgNVBAoTEEdsb2JhbFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1F
IENBIDIwMjMCDD2ooFIye/WiO3KgZTANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQg
CwUVGz5DhCdcE/e7wjwgThQ8nR+xMFJVRDVyqfKZ+T0wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjA0MTcyOTQwWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAgJhjb0HI77LnG0mAdn1CvOhEkq2kJBK4c+d8
0iWnsMxhWu0GDddwX1QfCgsacLz6EYHswW7mFJjFobF3+v4V7U7q8ohnoHqy+qJd9FHQ122LHjkp
DA5dJ14VDMyvLscxteoTU/JZY7n7HTPX799vZ5hdTcSAB0qWZnkzh3z7Kf6pMJwqdRnFvqJGQHPT
Jz2USg+3uk5x70Xscvq5aNw1O+o+Y1V1+moFr5Oi2T520GR7Ski458v2e7sYKPAJoe1EBeq4JNHm
3XViu2sb/N5oXKa8vXGrpymNRpXsRiaL5h7fcLU3OCsxosoUbMgwOI+/jEqw73i9wgeVGXoZEIN1
/g==
--00000000000098f3db0661d238e1--
