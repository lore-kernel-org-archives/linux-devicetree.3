Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938356;
	b=PJrpxUIbH9Qc1iFxkoa+cjS07MABf3drmLZCNk5hbZa7btRaxVSbNDRa1sk8slJjfS9y
	 PiDrEG0qZ5n6JdgrjoPIx5tHJ5bdqHJs5MZmheDV3ekGE+JdB3vafltfsPxcf8a90tpgV
	 B1O9YRHC1TAqIYGhcpL0WiZb50/CpExVeyUEv2RU54iCTwudzAQISP66Efrxukzx1G+AR
	 XXpvJyXQh2Qwzso/zl6rKfijNiEUW4/UIP9jjfewpfGjloNsd1tzKBGk+EEeJAcbXPhcF
	 nRnd7/xsob8jLxFU/uzJMUedcjp5cfqWYxXTorH8YroUG+fwjDJOVu7mMro+NBx3O1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O1klCBhjYuN0+3EZoSmyma5zhn00Xgm65QyubMV2eb0=;
	b=QfqyeuRm//GqM6+UjOUa1bDBof0Xsrt/xALBPDiCoLig9z8Fv53doeROYbTU0ZZyVmXW
	 XgewemO5UGlseMdLLDSHQNDjT1Oa7RgB1C8uby9TeBK+MWiM3Y/2dHKGE314rv5V7Q9kS
	 H2gZGT1q7/4TXFdhYIJJq7wt4xQzNsWyU4OexLh57kJNpPiwvE514GFiG2AaWXcGnAA9x
	 BmbT+Ztsy0nEIb8NUaOveoOtaejl+CNRlBDA61mppOV0NRADWO5memjDnwA63wo88MWDW
	 4UPMocJyn5Ii4c4wwm9NFsW7D2OJX2rRQJ/DzW8jvUA1OSIwJCzCI2Ul/jQo2cJpLjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t67r6p31;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7584606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7584606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t67r6p31
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so317757a12.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:32:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796938354; cv=none;
        d=google.com; s=arc-20260327;
        b=rM+zXpnIqaUGid/vMOI6imvDI2Xq2Sb+mrlRDM6OMz3QsMV/C50DynrRgKIPvMPEof
         gKOs72ytARTmq7Quq354yvCcIn93uxSoaCe0ISZDOPoW0hdA1nU17EqjzBk4pbeZDIQ9
         z8UrPWMfM6NiFVAe3KpPPih0RWS/vyajJ9k3wOILe44Xks2+YFW5yI56/c//+D4xRJUi
         LoHXleElXTWBLKXpuaHSxdCI4/xjJWKXl2u91ghnxf5QVEueq0R8E1SdHO2p+/cb3nsx
         l4hgUZaZlFKEg0jW2/VbSnYfOahwjpOm2WrWWBzIoPyghGz7USgBk420z/noRQNWoPgv
         6xUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O1klCBhjYuN0+3EZoSmyma5zhn00Xgm65QyubMV2eb0=;
        fh=DgB1MYMylA2WKS5c3rCXa8VfEXmgQFl+5qclpoUeUr8=;
        b=kyeoxELaMORvwYXYtdXgJjj+b9ypufD9u5u+95MUdE+Ugia+xkbmOLmmMf0dzKkVJG
         afZtBQUIG//Dr+Fzl8BJLeIZjnYmOC5jlwFsw+1mGbOD599VnIJnS35+xamo4+8SPvLR
         4ZYoSWr1HJHnGvJcQNrvsdn+ZwWjAIfShcvDe+pUkqKRpmN+DecpQy6PWG7G8Kpu4Lsw
         6/plcHWyWpONCA3J2W2xvK7ybTe0gvl8arYNDka4b55By5K2fAl1x5iowQTKTkzL3ziY
         PMUYTuM6BxfL1NJr+n08GpoGP7Q0yFSp1bcWeAzTZrUWbf3RGM8Efnwd6Ha1PHl/NLgh
         /Ecw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938354; x=1797543154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1klCBhjYuN0+3EZoSmyma5zhn00Xgm65QyubMV2eb0=;
        b=t67r6p31jVHgsFsg6cII6QATXXfG+AI21d5diBoc7J5Fu3bt/KPDZEKyWkG4QnCyny
         xyj4BYcZWuajKINkcbLItaIUWCcKE9zxxWUy33GOhbHtYE52oDzWfn2B9CYG/tjRtIrc
         feaYwIwn9GujHVDrMyG9lQHYScFh3m/iIgCqWQn+bu17sxnMJIoDapkwzP/KGckeqJmU
         4qM7jMh13a/9OYfgpdsLB/Qpox91nVvNCgypYoQej3IuQJ8Vm2vsQt4zgqXrS3jr5pGK
         V75ljit7UY4F75+nMp5hjgazJFmDvCozYAtF8pbATTcOk3+Cn7z0ohP2Vv09UVm/0qpR
         tQgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938354; x=1797543154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1klCBhjYuN0+3EZoSmyma5zhn00Xgm65QyubMV2eb0=;
        b=E7qD77k5ivKQF81Za+V0hawCmSsC+zd8nY4kXOnCi7JdMqqeZkJ3v6QwE4XO5txUWY
         sP9+qUZtOIKh8SLVNHbkDSkuOMPY9k6lbGBkI1iU+vSo1WL/9L/CPvOIui1Y58gnUnMK
         9yAzoQrqQyhPq1NWYiqY0VnYZ3rtEi/MmEW5Mzf1mcDCalvkqQ2twkcyEV7oB1TQo8qU
         jzisE3MQegMuDjemUYtMbzzRzfhqCzhmayMK6heLji42SpF4UCAyWJ5ATg980bycbaRY
         ueeTCWhUf06nnczS4/m95WiCYc4D1dP9bCt/7sALwRHdO+PkLdY0fYEsisX/MIBT8vMo
         kwBQ==
X-Forwarded-Encrypted: i=1; AL+hErGRz1qTfN3lFBjN7z0Rs7Jwcw9WM1vRxfaVUqYoqljB6vjtAbXxflpLHO5y0oRlf8BRPcary+6xXli8@vger.kernel.org
X-Gm-Message-State: AB4q+uGNcxRmv105OERWthLYKgf/z3Hcy/VDXpzKNPpsOXUSW8+xS4oz
	2z1m6M0LcA+dOqegwu/Dfemwh9uw1O6N1G+n73FMiQ2PqLxa71TZtt6leDd00yBj4t4CKm4TKoJ
	HFtX69cgNFaVgs+oO9jI/n7akUe8lqVM=
X-Gm-Gg: AZFdTZdDM2nkFdyZkxua+9XLcVWTP3G/Vyoq+H7VoKov2azU88j23VewZqaCzstsVcA
	+ihG2Cz1MuwTh4pogElp6XnHEeecA9zjSf9tmLsTED9Osw0hMWUghEhwbgoRA1LeWnGaUia4rGf
	wt9ZCtuO+et4p8sjBkx8peVTxGkCezqa83U32un/R0NzNFevCnIg/oeLJz+LE8TbdMW4TFnyDAS
	PRbNnCoD92D6RsywD9G9L7KOmZi4DkLU0sa/Ea4E+3b8pi1yp8UYII2O5+3PV0BCshejlX28CGs
	e65W4v14lGQRKInAUwNYbuk31IO36y+82ZIHMzHaV2xi2xaFYNdCKOvvh1XBbKYTHRhQ+AjnLo/
	xwwGfdzI68i0XmJu/r7ieo9kidUl1iw3KQeAFEcQrTIomV93zpXbGNxsmepXESo2WBGMpKsPz2v
	sF5i074P1WcPGerYGRnpA/jbUj28VX474S2TdfX0nUr0fLAYknLUHdU0eQ/BjYkdx/F3V/CX/uS
	wAjPmRs6POhZgm7UiNKlj3pRx6Vlmm6yl8p/XlkIdtksUU0hLpak2eJYebb5Bv+KIMU10JTL4Nx
	NMU8UohKTg==
X-Received: by 2002:a05:6402:4283:b0:6bb:aaf:5d94 with SMTP id
 4fb4d7f45d1cf-6c16c2e5970mr420212a12.25.1796938354050; Thu, 10 Dec 2026
 13:32:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210201648.76083-1-rosenp@gmail.com> <20261210201648.76083-7-rosenp@gmail.com>
 <sashiko-outbox-262039@kernel.org>
In-Reply-To: <sashiko-outbox-262039@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Thu, 10 Dec 2026 13:32:22 -0800
X-Gm-Features: Aa3M54rWSKcCVx0L5KT-XaZbG5I1fjIJlJ_odM4tNRMzie9N8-0RAmLYezaQvgE
Message-ID: <CAKxU2N8Re1oTz45zBo5jzeaBATN65_gN5wf46pg5Hdn1pbQgDg@mail.gmail.com>
Subject: Re: [PATCH v7 6/7] clk: add a driver for the Atheros/Qualcomm ath79
 PLL controller
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: ath79: async probe can cause permanent -EBUSY in
>   ath79_wdt_probe()
yep, and as stated in the commit message, this is already fixed in linux-ne=
xt.
> --
>
> commit 7696ddbdba503334dc3c8d17e7f24d916e900d0a
> Author: Rosen Penev <rosenp@gmail.com>
>
> clk: add a driver for the Atheros/Qualcomm ath79 PLL controller
>
> This commit adds a clock driver in drivers/clk to replace
> arch/mips/ath79/clock.c.  It registers the reference and CPU clocks early
> via CLK_OF_DECLARE_DRIVER(), and registers the remaining clocks from a
> platform driver at arch_initcall.
>
> > diff --git a/drivers/clk/clk-ath79.c b/drivers/clk/clk-ath79.c
> > new file mode 100644
> > index 0000000000000..95a2c4302832a
> > --- /dev/null
> > +++ b/drivers/clk/clk-ath79.c
>
> [ ... ]
>
> > +static struct platform_driver ath79_clk_driver =3D {
> > +     .probe =3D ath79_clk_probe,
> > +     .driver =3D {
> > +             .name =3D "ath79-clk",
> > +             .of_match_table =3D ath79_clk_of_match,
> > +             .suppress_bind_attrs =3D true,
> > +     },
> > +};
> > +
> > +/*
> > + * Register early, so that the DDR and AHB clocks are there before the
> > + * device_initcall drivers that use them probe.
> > + */
> > +static int __init ath79_clk_driver_init(void)
> > +{
> > +     return platform_driver_register(&ath79_clk_driver);
> > +}
> > +arch_initcall(ath79_clk_driver_init);
>
> [Severity: Medium]
> Should ath79_clk_driver set .probe_type =3D PROBE_FORCE_SYNCHRONOUS to av=
oid
> a regression in ath79_wdt_probe() when asynchronous probing is enabled?
>
> ath79_clk_early_init() calls of_clk_add_hw_provider(), which marks the PL=
L
> fwnode initialized (FWNODE_FLAG_INITIALIZED) while no driver is bound yet=
.
> fw_devlink_create_devlink() then skips creating a supplier device link fr=
om
> the watchdog node to the PLL.
>
> With driver_async_probe=3D*, ath79_clk_probe() runs asynchronously and
> ath79_wdt_probe() can execute before ATH79_CLK_AHB is registered:
>
> drivers/watchdog/ath79_wdt.c:ath79_wdt_probe() {
>         if (wdt_base)
>                 return -EBUSY;
>
>         wdt_base =3D devm_platform_ioremap_resource(pdev, 0);
>         if (IS_ERR(wdt_base))
>                 return PTR_ERR(wdt_base);
>
>         wdt_clk =3D devm_clk_get_enabled(&pdev->dev, "wdt");
>         if (IS_ERR(wdt_clk))
>                 return PTR_ERR(wdt_clk);
> }
>
> Previously arch/mips/ath79/clock.c registered ATH79_CLK_AHB early, so
> devm_clk_get_enabled() never returned -EPROBE_DEFER.  When it does, devre=
s
> unmaps the region while leaving the static wdt_base non-NULL, so every
> deferred-probe retry fails permanently with -EBUSY.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210201648.76=
083-1-rosenp@gmail.com?part=3D6
