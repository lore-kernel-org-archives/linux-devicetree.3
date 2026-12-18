Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630677;
	b=a+yw+0mVsmxCNGARplUwQuSEP8lpi5CH0aySQsOrbf7c91RVkGIo8pB73wAw3Rx8LBxV
	 4WBi9+4mFBb5Xi1FzHN5PSrRkwkYBkgkNDviLNSchzTwQi8FTMP3Ibw9ED6pMxaVcMdxo
	 J25IILTS/m+5KH/erhGpMXGvtY69N+M0xHfkoF2gMOMaYv3WdV/GKPAC5z7DCMQeQ3jTE
	 pXW6WEy1kUvbb9ccBEQOKm/uXkBBrTmpluJcWCSUR4UpxbQU/tjAQmv57Nv5BtX44rUK9
	 Bopu3vnCaTAcj+MkokzdH3igPMYruqHhAovEiMfM8qZVBOcW8e4ohYchbj1ScloaL8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
	b=Wytpk4ez2Kroex85p7lswaNWyi9GxH4nb2G7UeAITYbwjruMpaBYWn9C6eAA5owB3Rab
	 lDvzcHcxwbHjzT1h66/58BKjqp7w+5WyHLdHDb1sHS4f/gk+9FEDxZhl2Y84jAlRxnYkJ
	 GzKFUuTHcc7pGFoY6tdJAvLkuketcB7Dd/l58wvz4u1vr5WDjtT297DK42+bgZo+0c4ng
	 m9O/JPhpj9vwNUwT7DP1SQNcVBJFz6VqyMEeai6hLgG5OkrvQ3FCI8bup5MKElEPB14xf
	 zWBKbvxr5A/AfiLclaGg7AVvIZ+SKs8ppXIGSZWf26VetDH8pZTOjggPAs/RowxQ2eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nnrHzi4n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F71606A32F
	for <Devicetree@vger.kernel.org>; Fri, 18 Dec 2026 21:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F71606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nnrHzi4n
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c598e3634b5so91462266b.1
        for <Devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630675; cv=none;
        d=google.com; s=arc-20260327;
        b=nCvFurcoTPXVUkvICop2/CNUowV/V7IBSHu7nxyqi4acYuaF08QD0ymvr4KWM4CTed
         mD2mm7wW2qoY1d2wNHbMTS2pMCLV9FBEoOWw+VYLP4dh9pPRW6UYFxhoa6YTh+BefIRM
         /qmEcrhfT0Pc/3S3eI4iW0koTcKIK8UttvjyVXGCWsJK5DQe5hFoqFAlSh81fTAvmza2
         Jh2nTCzzTqzvIigMwb/IPvNlb3x66Jh8k/J8jUTqpKyDoXtgo/NXWOP/Eki6eZOSIG33
         8jwFHqwwHlir6D96RFJAddXu4j1xoQS0+aS0cICoWxQ2FuiAJcBycRPlPiwiUByoqjlK
         xwAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        fh=7Cg3KbF5NbUTnlUmOxPqEkMaRBQtob4478evq9aITtQ=;
        b=oSFEp+IbdhWkslbfGh8/o4ozv6JbRME63xlmSffevU3Zs9uqWi3WqtQupT0329F5Nq
         Fet2n9FB3VXaCK3JjkGyPVXbX9nIkEP9fja3WNRr2AWozpZuGTKcnBYniKGXkd9uhBsS
         UJt43gPq+VK6Sa1ridq74BvUbm7jXXZXYnU0B9byZRGOrceVHtGwxVqEOAnVm+jUOSV5
         CR5dbhgVVRZQThVE7sXAu5uWbV+VV1fWKe7kV56VqWKWn9BhhFX+esaO6kgHLu1oFz8F
         A7qUvAOkXuXH8B152EIS2bINXC2GV2FbgyIAnq00fwBLw5mTTObKfPaZsGGJcNKtzn67
         SfhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630675; x=1798235475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=nnrHzi4nHXYAAfym903CrtHUQIzofmEJpkMCCIPxGre7kzE5oEXP0c4xKot1ivmci+
         Ogu2rF9SLf8J2tyCU4o2DtKI2cYmeftYMcLdLEt3crlwYFR4lUtHFIXI3XEy+7Fw8S/x
         ON3N/Waa8el8dfl1Y6Nz1BJJdM0z3slmabSk4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630675; x=1798235475;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=jXSD8tMTI4SkhSsHEB6SXxOgxJFDhbQw3E0UbDcCIqbCksE4CTIJi7CUlMyNyp/Mit
         uKlP0Qsyk5k0IZZ4kgaf6zo/sMFPuB7bcCyhUOiOyG57q8BM/7hvF+GHHZmcKEga01xa
         hDa1wvqjxniXUgVnMVRVtb3GT0hlYNaIHbhXDZB2D4F53b0Arn0qZcRpGoyykiI9biO2
         mXqLzJJxlZJRtl+cniDHz/8eOZH7BifoUMJQQCx3JEETXlmqkHH8vjtpx9oYFoSl8EbM
         lQdNNVWfjmzVq07swZyNllDZ3aSl5L8ox0nGnEGWstJ+xqnHdJg4wpVCfCqBcYo74oFp
         Xu6w==
X-Forwarded-Encrypted: i=1; AL+hErFW46AUJ4dXCZSoos/Nm3VwHED0Cnx8W0grjat+wjK5AX10rAUSxh1V9WCgXNekQ6OGX9uW+E1hclcQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGrD87z//w7EZT5IbakMGyYfs/akJfQ8aYFMasp8BMEWzDp3InV
	lddcoGPqDJ/z1DHvpCwlm/nAyEW5u0ewql30Kw3fDiTJDCiimro5f7W9gwsl8SxiZCDiJ+bE4Ff
	0AeDhU+NYmTqj6plMaDxBu4Ed5V6KyJUDjwqKqUO9
X-Gm-Gg: AZFdTZeT6YMT+Thl9LqaahLEP+HfIn/nMD4THsVJGwBxHecDCCg79pX0piZXISYPEw7
	Hbx/ygkmopnkYiJyxDF3y8d3YTHQsCC84FQaJgaf4Zi+y9q0QY8radu3AH1SMzezw5ROfZ0CR6d
	XpKLy1czl+WaRlG12IkPL2rI78a02/ZFRSZnsxozTj5Bi5BsoWqJ2ASOX+ciX4Cihz93ENFIy4E
	sVAXIoyO7Nw1OuIySewPXNnSo6k6HX0vsaKgH8Z9glbR7/xPa/WfK7Crr+zEnPkPBa3Pv+A6oxc
	RetbwJHhISnIugvgk36ljMjQvMK1NF8f7LYdSpTY8PKvfUVJbDa9HE6VBq3GVGMV+PJzOwoJY4m
	/jaefC9y0pEPdB4tEgVhkYyO5pIebB+ONhHwV20MF3fEcUt+FqwDRgHPJFdaAElYoPmyBHQUZwW
	Bn9lmqAnt1aW7UVw5dfgDi3zBULQ7OVITVC4RXRA==
X-Received: by 2002:a17:906:c106:b0:c55:a19e:e2b9 with SMTP id
 a640c23a62f3a-c56a35bce69mr456937066b.24.1797630675454; Fri, 18 Dec 2026
 13:51:15 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 21:51:13 +0000
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:38:25 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 21:51:13 +0000
X-Gm-Features: Aa3M54pYs2Wo9Lb8fBpi97R8VyOcL_yGBc5ydsXWpqojevc9Sc1ZEVamfxGo-Ps
Message-ID: <CAFLszTgqXhQwCWbj9pqtPJG6nm+fa8CVPH2-p-6UhBMS_cn1TQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 4/5] arm64: dts: google: lga: Add lga.fitconfig FIT
 configuration file
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Douglas,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: google: lga: Add lga.fitconfig FIT configuration file
>
> Add a FIT configuration file (`lga.fitconfig`) listing the Google Tensor
> G5 (LGA) Pixel 10 family boards (`lga-blazer.dtb`, `lga-frankel.dtb`,
> and `lga-mustang.dtb`) along with board and SoC ID/revision metadata in
> each configuration's `match-1` subnode [1], allowing the LGA FIT image
> to be built with:
>
>   make \
>     FIT_CONFIG=google/lga.fitconfig \
>     FIT_COMPRESSION=none \
>     FIT_FACTOR_DTBS=1 \
>     FDTFACTOR_ARGS="--strip-local-fixups --single-base-dtb" \
>     image.fit
>
> NOTE: At the moment, Pixel 10 doesn't directly boot from a FIT
> image. However, packaging scripts will be able to take an image as
> built above and convert it into a format that the bootloader can
> handle.
>
> [...]
>
>  arch/arm64/boot/dts/google/lga.fitconfig | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)

>     make \
>       FIT_CONFIG=google/lga.fitconfig \
>       FIT_COMPRESSION=none \

Patch 3 says that fdtfactor handles compressed FDT nodes, so why is
FIT_COMPRESSION=none needed here? If the Pixel packaging scripts can't
cope with compressed images (the kernel or the overlays), please can
you say so in the commit message?

> diff --git a/arch/arm64/boot/dts/google/lga.fitconfig b/arch/arm64/boot/dts/google/lga.fitconfig
> @@ -0,0 +1,22 @@
> +[lga-blazer.dtb]
> +match-1/compatible = google,board-id
> +match-1/board-id = 0x070406
> +match-1/board-rev = 0x010000
> +match-1/soc-id = 0x0005
> +match-1/soc-rev = 0x010000

The match-node text in [1] leaves each scheme for the vendor that owns
the prefix to define and document. That covers the properties and
their encoding, how the bootloader compares them (exact match, mask,
minimum revision) and how the scheme combines with the configuration's
compatible string. As far as I can tell, 'google,board-id' is not
documented anywhere in this series, so the numbers are magic. It isn't
clear how 0x070406 breaks down, or whether board-rev = 0x010000
matches only that revision or that revision and later. That matters
when someone adds a new board or a second revision of one. Please can
you document the scheme, even if only as a comment block at the top of
this file? A short document elsewhere, linked from here, would also
work and would let other packaging tools rely on it.

Regards,
Simon
