Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383461;
	b=DrcWX2yV+bZ+hTZTESXoL6nlR0/OLIrK/XIfpMrnE0u0DosvGFMz/GkJEOdHFjEEFWax
	 NWepApMclEYNTLT32TbzhxnCu8diAZVVij5dTiM7B1JluRu2daqOY3EX6b10PPHWrlC37
	 nhyeFZQPTignLhL8hO7ubKo6AmsFs9RX1LYFtxQ6otLjdotd5LxeFXFWW5CySdJxsD9eQ
	 UonvCpjyKTeOgssRQusjhDJJy71etaAF2R4mIyk23OwJ1jT12J6igHn8Bwdu99NC51ZIS
	 0uyRag5Ky358dxrOKXYNLecZTWkCFv/fyE952auMtcZtQo41YmMSZmwjJzAfN6/RQ5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
	b=hdBea05SmZvBYUyb8ycp9P0hH6X5dOyVwCc7CNT6G6QrzIklMbW9p8c4tuEvx8kvWVP4
	 VU5RpBdLvNPWejqbsj0uDiRkU0KvxydWg2uJ6kKVZ3OPSBxIKb8mlJ7ZvtuPIZMNEBCeU
	 ccNNnbJnxdMGpo0kdtEdZMK00ghsF5QTWmR0o3MBba53iYacXpWJmlI90dsX2oLlmugja
	 Hy7OspilOSeJ9ArheLhjKm/+5ah1H8TvqftoXZhfMGaPs9ydSEUWZ3TRgU90C+lZ+DNMc
	 3Ul5bgYrKYDBUnJ89K/fZ9KhebclRvpxHBsPwbU3vEUYIzp2q7hdbbTSe5f/bPUfjCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FWd7D8la;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E494606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E494606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FWd7D8la
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdece95eca4so422021a12.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:24:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383460; cv=none;
        d=google.com; s=arc-20260327;
        b=nm6ynQvIDU2XvCUEyYlblezNXmPXT1h4odUAPIxGk40a1vGRj3T93GRof8fpFGfE6p
         F7XQcwnx/dNhI7zfZBSX+d11h9Dtd+O1ff0FE+9LhV8mMKJVtSpLmQti32/Pq9icnNW6
         Wb/e4f9c0aOHD5KYw0dZ3GL5vrrAHkZb4LHkCVGK8ZzaKhs8ejbIe+MX2d5VvdH3qsDy
         LU/YOnytxuK6UhWwKfPKXz9snq6pCv8GikPK2gQF2T+BxAwMAoUMD79ug/Eoyyt4QRar
         q/O7V66zDz1GBauUJu7+2bEdAzkRnF79k+kHXIO7kcvCv4Akyw+mQg+Co/qXptO0Juqf
         Wh1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
        fh=GgusdzCOQeLxIlCzw073WKw1kBRntIeIirFSzqu8XGI=;
        b=TXrH37hm8EsEF9Sa9TGD/zpJiDXUEfJtLV2VbUfM0JDbZVbfyY2MfBDTCue2ssZ7kf
         b+XTJWeE1AqGCFxCtxvsBEbxiG/NzedAxIPx452hU7EIux5r+9lUJhgLwXe9nNbQWPwu
         z/h3BGASnKVXLmIMb1BtmbWDk8ZwozgjBm1p4/qxnr5hx9kc178+Vj3OabxlbiFF9YRX
         YxBVLZlSMmxj89Esk6MZ7Ii8/TD9gUcr+m1MaPN2J4U3ZcY/SvQ3hQ+XFj50awmG7fnb
         q8Lp1egiEXU3/tbPiCqDD6Ros1nD+CefYJcepLPDFykhQsjjx8MDzXfsfM7OaDh+88Cy
         mcTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796383460; x=1796988260; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
        b=FWd7D8la0j3aVfVei4owRC/eU+M9AjxnRTG0u2/LIYomVvEqmPEphNL3BQp5snrTMf
         Lwv/D0/ci1LNbgEDyx7tFnpleWePDLW45opa4IoCeHFLOIXQa5rB8v2Emp4WlkgBc17q
         DxFNLHpERnhJqOZdhPPZXdO2abOHYBedrFxro12O581kS0tLs3YaaVpaD/6kRRW/StJY
         9Rvl91LQj94AXt/TD+ssqkCoSN34GilXhGcVpXaAQHUkzwFOXEEvelKE57QHfI6Jqulz
         pUDh/ybF2XEmdC3PJIaegUL8Q+rLBEv2UVHYCnOICdwVsCZRe4W1H9vz8oPqsKbigtlK
         Cc0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383460; x=1796988260;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
        b=RjIFxEsv3f/1RvaMKlq73ZqJbT+sZBQ9vhRBVNcMm9KXHDmLTBeUFlTbTTrWv4pmyu
         Osp2vQjpHbNd7k2UMqoQd7Sm+ZPIZXz36p90rqygEO7HE4Bo46rai1X15AKrJ1o+uld9
         SaqD2sVjQouKVxoC51GLtz87jt44h+wBI3XZrUink2LvqrGBfErh+p2yrJ9s7aDfL6u+
         vu7I00LAwL9LYmYPcTkIvk+lwO5P2xoQEMD0yUzMU6d9jZuoLOfLG7YFrs0XU3CL4Zfk
         AlW3f7A722FRKZwBn6vObb0D6auckSraVJrhzHpCYB+3CC6SB1uCxRQM9NkMh05heYbp
         LnKQ==
X-Forwarded-Encrypted: i=1; AL+hErFpGGJvywDK1Ei+iTB20ll/t7fe7BUmzvequ3jjnJakZgElsHnqRH4qaBKkdYcQoV2Bdb7kNr7DDDYp@vger.kernel.org
X-Gm-Message-State: APuU4Z/coBhqJj57b5AO2qcGhfPuj+RmCFOr/P1T9zHWAuXiw2VBmkc8
	rtI2OS5zs3ezvz3bLwgJWxZjIOio55SRNv/zK7ZBg6i+Sy+jj55Z+QIFMQghsrGW3mHbzXbXBh6
	AfGeC7hvCkSHtU7ynt8Wo5LIqWNHzimg2TmJ2YG9yng==
X-Gm-Gg: AZFdTZepy/LWQPgF0n6sC5cH5PkO3I+0PxoYtBcf29GsbT1oBPUskCnOqCwNS3kZRSA
	Of15Zq6utych205rzoE74H2G7JBCKlCBDqfO9KeSLlL6czCvA4zc5IgSHzJFfRbIbknYp50sh08
	5/tJaBr4YZ3A+q+hAyHsmt8k0JNyUNw7ozG9R6hmHUyvNBrtCzhKaYKELgSQIamjhGfybTQRXcC
	8t+DU6J4owKCSZ3X2/FwmdNYEcFdAp7giN2Rm2vrSkM1oFhyD+SF8sgBFQoHI2R70SADKaT3Y8W
	ZAL0dTtUI0SJooTZ42veqmJgpbiNRknqTs4wEtgckmvhyN1tbhUQFfwuZwO5L9JRKuQ1RkhwhgD
	LtdrRktFFE1i3o0noUcxqAKSnXTFrwYPJbug=
X-Received: by 2002:a05:6a21:6450:b0:3e2:7c10:d465 with SMTP id
 adf61e73a8af0-41562d15437mr1343002637.83.1796383460293; Fri, 04 Dec 2026
 03:24:20 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com> <Vrdt09nZT2iMW5lPBHQhyQ@collabora.com>
In-Reply-To: <Vrdt09nZT2iMW5lPBHQhyQ@collabora.com>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Fri, 4 Dec 2026 12:24:00 +0100
X-Gm-Features: Aa3M54plhO-uOHiiH5ok6LFHjCH7U9rZNsdaluBcJR5c-cHU6kcX79Mdpe-ri4w
Message-ID: <CAFGrd9qc_oQzbhr+FeUABx4x=rK=9EZ7HFk=yrenH-WujUePsw@mail.gmail.com>
Subject: Re: [PATCH 0/3] Add the MT8196 GPU temperature sensor
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ulf Hansson <ulfh@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Moudy Ho <moudy.ho@mediatek.com>, Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tuesday, 1 December 2026 14:10:25 CET, Nicolas Frattaroli wrote:
[...]
> > On the test board, the value that the firmware
> > reported stayed within one degree of the average of these sensors.
>
> Is any sensor compensation already done as part of the GPUEB firmware?
> Usually hardware has some factory calibration fused into OTP registers,
> though I don't know whether that's the case specifically for MT8196.

The efuse holds calibration data for the GPU sensors: lvts_thermal.c
documents the GPU bytes, and the ChromeOS LVTS driver reads them. On
the test board, the calibration registers of the GPU LVTS controller
are already set with no Linux LVTS driver loaded, and the value that
the GPUEB reports stays within one degree of the average of the two
GPU sensors, converted with the efuse reference temperature. Which
firmware programs that calibration, and whether the GPUEB applies more
on top, is not documented in what I have.

[...]

> ACK from me for the general approach, as for implementation I haven't
> looked too closely at it but am wondering whether this also means I messed
> up when making the mtk-mfg-pmdomain.c driver a clock provider, instead of
> having a clock provider driver suckling on an auxiliary bus there. Any
> thoughts on whether that should be refactored, i.e. if there's a benefit?

A split would not change the DT: an auxiliary device created with
devm_auxiliary_device_create() shares the node of the gpufreq device,
so the clock provider would stay on that node. The two clocks only
report the rate that the GPUEB gives, and the DVFS goes through the
performance states of the power domain, so the clock driver would only
hold that read. The benefit would be mostly organisational: the clock
code would live in drivers/clk and reach the clk maintainers, the same
way the thermal sensor reaches the thermal ones in this series. If you
and the maintainers find it worth the churn, I can look at it in a
separate series after this one.
