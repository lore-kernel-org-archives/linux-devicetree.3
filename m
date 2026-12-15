Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339665;
	b=151+jeXPcOwY7qnTLqEmGF/zlLHWGm3gdM2sSgfK+EbH9XFqHhtv4xIFcDL7FTf25byI
	 X7zV2oVs8Rd5JDGUTfol6FF1N44b/dED3AfgoAianpIvlmo3sReAq7BHIh8CpZLOFXTNU
	 NU0l9o6nUyEuiwRBE2sDTZQ4BmNSDyuT+RtQcShCRqxtiQ68ARcXM3YouCMz02EFHJ/do
	 Wnkj04Xzjawa1i0mVnBO+YT61YwhguWEuKG2XSdSRatsLXUqrR7yOilgko8NGOapkpX78
	 M2y+C5TROoB3xEilfY6+AniQePBnILVl6XtDvQ0IH+JEZVNbxxjZ4sq9HwODwTkAVpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=oGOAAIcxBPVEyzn3VMzo7BzNzgs6h+l7BsR+Zh11FU8=;
	b=FhKN+TsNzKQKPp6yrJI1EKChGtwRSAe+sEW0pHJfipbg5Hdm5m9WGU0dZNGDF159f5f5
	 523cjQdh9f+fGeFQb0L1mJ6L9mII5MxPEoxlLog5mUdk/67y/98KXlhfszL0Kp4PUupDP
	 nM+AWUoYdGDKqw9JYHmsBILFqbcfVntXvTbMu1bBaADm1KA/LjWuYwpcjxaVCj128gb9O
	 aD+jEk8ifsQynZugJeVvbb4XOBSFMrFgND0TsKoitRkEFgMYdJ3IkA0Puqy6N9RF/gN7v
	 0rPPgsaw/EqjG013/z7R9a8V+1D1zQmDB0vBYNelfqwwgdnjEHThIxmHZj0GS26GvVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=OCQYtkJs;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E840606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E840606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=OCQYtkJs
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso4634505e9.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797339662; x=1797944462; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oGOAAIcxBPVEyzn3VMzo7BzNzgs6h+l7BsR+Zh11FU8=;
        b=OCQYtkJsKBXWZT2NcXTE+Mm41TYNVL6iOb146sbLCdiwOC9uysB4zgP1zkttFEdXJH
         P8sttrmEECimLf3PeP1kifnFX2uz+B5fo+lQaxZF9AlD02PvZ+vzAmErWnBAZLVon2CP
         XtJoNyEcIUrRqAfu3dZ3pO7YC44m95HpcGYGWJhAE0K1HKIzClfxJ0gGFjkZyCsYib8t
         nYv20Fqhkf8f37iZcbVkFBIF+rcN9IS8niI1zQluhyu6mgEtD08eK53Q6ubNeUmHPJmb
         ZEkJ/pix2jx+CkFIKCzvIjf/LAfW6rzKiBzQkP2NKK4Awfdskm3FX29phuWBEZBsOPHK
         vcCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339662; x=1797944462;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGOAAIcxBPVEyzn3VMzo7BzNzgs6h+l7BsR+Zh11FU8=;
        b=N8dkXLB8WRKNp6wJytnq15OUxjTH4UKnnKBUcBXshEj/c/8LBCvHHEcm/O5/QYQjtp
         0f2ax3TqlXlOCmM+H3bSq1Qi/4UZud+iuMsJU0JdiaSgzpQUM8+7xMO2cvzsLd5tGYnh
         As/THh0ntArjWhaGRaonC7ZVEv7z8v3Cx1by3zwroHG6N1yVlBtU0GFpruS5UlA7UFLH
         iQiTwgeka7qSVC7PzQ/n5aHQK3YWtxFXUmcymQt4AJzvePiAFVGvoEzIrGOOOwN80TcR
         Cu0hG3CnWmRFirkz2l9F/5+KAGyrZHZmf/hgnnqo+XTMfjxyw3EsVb7q51afeorHi3Ei
         IpNQ==
X-Forwarded-Encrypted: i=1; AL+hErHdAP+Powl1x2ENSBPI4RVR3iSAsyUzGCS72QPOl0x2pxU/3ajwidULfKnkw7mKWyT6cEIB9aO9Iodo@vger.kernel.org
X-Gm-Message-State: AB4q+uFe8zjEe72soA7PzGuuLuBLdt0dh6/JNQr1hVAOuY4uVpY+akEK
	VE/XZYgkVQUF9qFC+cXIEcDUvmMw/moLOJhssDhD31GQZ83+X3Hf/xhLuqH73l23EA==
X-Gm-Gg: AZFdTZf4oFJubb77COU/t+JIZPfuEM90/eIWm/5Jp9rMSkR5DT2rWRYm/OioivUqnGo
	L2PpJIZ4TtcMhSaWyKAzSxboyAXkTBmR1gIMHL0TkFr0BS3vkvOlgko06XHDxrxrzL8U8ykwr4X
	bn5gCP841UL1Q5r6r2jZH/ExPmRBLN8OXbrVOyzZ16VXde1TFB2HvuYL90ZdQUVRPTO9lQmHPsh
	qPhLfljwAnk481xQ9N8HmHggqrJfiHC+oi9ZGwu+QyNTtCL34sPYyWKIx6pV+zq90wdznOYZk4y
	KxiqiOpLdPQMEA5c1EVbigDIozevPLv4F8tLPwhIWyQwAzKpRtEoE3bPEOpK8w4eaCR5qMBLKm2
	XtWX7ImYY4s3IQvB2fpXlhugXinoAYHxRZKdfnLXPw8cpGXsvDfEkfBdapyP2vAVnFaK63EpEC+
	FHF2kOSCg3vqpfF7/o11fQc9a9dQggCQa1xApRzxRj1V7uCyiGS9cInW6WWToG04A4httmZXsKR
	g2j36phfPddQRc7L/6yyOVEFjFjFnnOAA7CuH7npkb8+TIaAW2+zCeJhgOaQUoxe8omEcJCoVHi
	YoajnotnxUyOgI59M22fQAs2hWngsi40pSw=
X-Received: by 2002:a05:600c:638d:b0:4bd:7f96:5f0d with SMTP id 5b1f17b1804b1-4bd8c1bfa5emr36986915e9.24.1797339662243;
        Tue, 15 Dec 2026 05:01:02 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm51276425e9.1.2026.12.15.05.01.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:01:01 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 14:00:59 +0100
Message-Id: <DNLBQGVS6LZT.2LRN8A8RRKJE7@9elements.com>
Subject: Re: [PATCH net-next v2 2/5] reset: simple: add HPE GXP support
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261210-umac-v2-2-a046cb62323c@9elements.com>
 <179729471845.3136.9703786091899524899@kernel.org>
In-Reply-To: <179729471845.3136.9703786091899524899@kernel.org>

On Tue Dec 15, 2026 at 1:31 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The patch adds `ARCH_HPE_GXP` to the `default` line of
>   `RESET_SIMPLE` in drivers/reset/Kconfig (line 300).
>
> --
>
> reset: simple: add HPE GXP support
>
> This commit reuses the reset-simple driver for the HPE GXP reset
> controller, which the GXP SoCs use to reset the UMAC controller. It adds
> the hpe,gxp-reset compatible to reset_simple_dt_ids[] and adds
> ARCH_HPE_GXP to the RESET_SIMPLE default line.
>
>> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
>> index eda9c698a95f3..fb20f52451fec 100644
>> --- a/drivers/reset/Kconfig
>> +++ b/drivers/reset/Kconfig
>> @@ -297,7 +297,7 @@ config RESET_SCMI
>> =20
>>  config RESET_SIMPLE
>>  	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
>> -	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || =
ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI ||=
 ARC
>> +	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_HPE_GXP || =
ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) =
|| ARCH_SUNXI || ARC
>
> [Severity: Low]
> If ARCH_HPE_GXP is the only platform in the config, does this new default
> have any effect with only this patch applied?
>
> RESET_SIMPLE is inside the "if RESET_CONTROLLER" block, and
> RESET_CONTROLLER only defaults on when the architecture selects
> ARCH_HAS_RESET_CONTROLLER:
>
> drivers/reset/Kconfig:
>     menuconfig RESET_CONTROLLER
>     	bool "Reset Controller Support"
>     	default y if ARCH_HAS_RESET_CONTROLLER
>     ...
>     if RESET_CONTROLLER
>
> ARCH_HPE_GXP does not select ARCH_HAS_RESET_CONTROLLER or
> RESET_CONTROLLER:
>
> arch/arm/Kconfig.platforms:
>     config ARCH_HPE_GXP
>     	bool "HPE GXP SoC"
>     	depends on ARCH_MULTI_V7
>     	select ARM_VIC
>     	select GENERIC_IRQ_CHIP
>     	select CLKSRC_MMIO
>
> So on a GXP-only config, the RESET_SIMPLE default is never evaluated, and
> reset-simple is not built.
>
> The later patch in this series, "net: ethernet: add HPE GXP UMAC driver",
> appears to fix this. It adds GXP_UMAC with "select RESET_CONTROLLER".
> Once UMAC is enabled, the "if RESET_CONTROLLER" block becomes visible and
> this default turns on. The case that is still not covered is a GXP config
> without UMAC, and nothing in that config uses the reset controller.
> ARCH_ASPEED on the same default line already works the same way.

The above paragraph already answers the concern.

>
> Would it make sense to have ARCH_HPE_GXP select ARCH_HAS_RESET_CONTROLLER=
,
> so this default works with this patch alone?
>
> [ ... ]
