Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354279;
	b=Q+lmsPpjeRHd+vGD3mu6feMAOwnVtlhFWPsvwz+REfN7B8pmVtVqHjJC856XHUxeRgTe
	 VQxK0e3VyMoGktLJEvuomO6405uByMphg46Glop3bYJ6jXFF2iVsITrjw12fRFdaNNVxu
	 Gl6O6DiD/7Vsj8lBtOnDfLWY/2f8WCXIn1dePYYhsDHWC7RbkhuLPwro5Da8NP2cfoHuN
	 I/v9+6USUTZcxc72pDkJYtlTEX9chHaorfNWVyu21xVf5vnyWPkrUTugG7mf6Ghi4vkhZ
	 e4P3+fo2ZVL0v+v8uc8WXpNszRtk3FRa0Xtk2qPRBQSiIUIDc8L6z0AsQ6jmPCApLhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
	b=VrIlTqa4g4pD5IMS/EcvLluwj5u9Ke7fL4D6ZAyMZAx1+KjdiO4s/hruvhLrvzOM8H8S
	 +U+9itthjYcDogzYJfBOerr7Pz/s8yFto8Iztn63wMRpn7v3621GTfZkuVtw4ClBS7czK
	 haMwsUA18dn4UdjUbTNvflN4/RvRg+xcR00DY7BXOJgciDdgFyqT3V75Su3XFqT+ASq8l
	 RkmvIcr7ZbIsHKLowsQU0mI2zrRqzdHX/u5YlrYQZYCtgG9cyylUeteHFWxQYGUmb8gAs
	 21Bqbot+j+U+AJU5XZ2gw9vjN+N29+P3N3vV8hebrQlFxzha45CfACGH6MxPmSmAZZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sclNsfLT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA6B606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA6B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sclNsfLT
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5f67966adso10213957b3.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:04:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797354278; cv=none;
        d=google.com; s=arc-20260327;
        b=dxDPyJNRGiSBNZHgyBpfzqIPiLoqCLD8XHOi6m4nv4psHMAYYV+Dxkj6aIn9StDJmS
         DW6xVDjQN3n43sVUcD9Iy5GPNpl3Ire2RTCeqt+6pqRO1M76Cl1138voGr0DLLeXiny7
         wGq4KGn+cbw3IuAT0l8ZNfkBZVEz+ELZ0YxJT38oVKM+ZmSPhtskpdkLOKSRk1lVHW8s
         6cqwF/Ee2hST49kfLF7dvOeMMoo43ilG+HDnf0IXp07lmq4CJlrOaJBws1mIcq+gM6aG
         RerzFOeBUeAG2SEJCUiUF36fCZqEajW/J41p/Que/iYvK15XVZ2jAOmrcDZsxhADIg+/
         NXFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        fh=/6q4kcLQnNi/5Pv4I/zWL0i/nPanTiunrIsQfThX03Q=;
        b=d8jz+DJSiPIN8uN3L+g67d5oyZS4t45FE9B4Sp8ndtiKvQSpsP09Q6qzakHP7H10xe
         eUv87BnURGtu4BqTwGLjjLq9RJHaON0GVgJnOjwUJo6+4BrBoEeTCyQ6QkxgALWU/aht
         OgiJfbPErH7Et3a2M6vH5Lqico58E+Koyr0HLiolkoZwTscwIIiTscjqRWwiu3vGJbTJ
         A3RLCMHNl10AUWH2w3wID23YYsG/y3KDLUs49ElO8UlNlBuvIV5o+aw8xagKQc1xQaFO
         Jq8KLseEN7VYUSxFzMooYpYve7pyDwiXPCtZXiEEDzNbthsaB1RwV2SPvs/LKKiLFfAV
         Oacw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354278; x=1797959078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        b=sclNsfLTGWcWAzy5On1oUZhSucUaSrd7DEoE/TFXSZTwPqE2dwhz9bvjjKuLeVGAL1
         TPPrl3d1w5B8o0xVxcg90qzE3iDGeH5YtNAFzNO1xv5vQd9WxWTqYipVfzygz48TGE+u
         adY0jfRXf4f+0ZVtAdjIky9j83opudRLJSzquUzh3m/NNjTfcDCHF5Ch9S4PMFq9JTYF
         CEqrV2nOMv81FC5/DLnzt9/6TPo/AZVeojLG58aczOm871j89eltY5ABddt5pF8RVt26
         +JMLdI3QXtxid0+PfO+jzDJkJkcASmAtWVnbQAKC2vn/NyTtjnYMCO/I5RqPynjMrm4u
         Rtvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354278; x=1797959078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        b=NV0LmiTOYZOQPa1Vwfjz2FDOfBUgZMv5vLGlKzoe4vwdR1KFdqEzYRJv1p1LOw1iRt
         aXdb+mOo/083ak9HWwqGUnYz/U86sAWQSWKRUErYDqFjJg63T3ZtsjFh2yf9SVGfCMem
         /H1OFwUiHxHecJNL9OjyRULUVUtLm5TFt0Ozm7h5V5VjxPEGjJ9O8tW7TpXUJi9qZaj+
         oI1D6syiqh8s5ZNNUiPnx36GXbTLQfBqs2pgBJRNqIySLG7tMI9eCe1f7j5htBV383od
         Pr5zw1K/rE3Ivtd4ktXZdnm8Ca83uJ51Nr8GkFX0sCYy4yXZBQMGHLS8h/L8whUdv8Kx
         fpWg==
X-Forwarded-Encrypted: i=1; AL+hErFBtvnsyG+EmWU3682NxpEfHMzCHqLVJeGEYotlnCNPO7fl3ylnNchEYjZAsrTTUsARyQlVXPejTYaq@vger.kernel.org
X-Gm-Message-State: AB4q+uEXbCCAJ0lsfQVX8gENXEpEU0TSFLu8oubbFPeV3Awm92ZG8vC4
	0oI5ImXfTNn9tQbO1GPHml/pe11tUYCg4g7vxgKzzKWCMy/pCZP/48LhWaaHyRxK2IEAgT2cm6r
	PlTevpk7Agb+G7dh2xv/AZ7dS1kcrQ0s=
X-Gm-Gg: AZFdTZdhf6z8A97CqWEwKyqEFQE82TTUiBsi28pi6stuWlXffMlW2/T+CjFADYx/agC
	jQ1jyzA/CbtRElJ+H/jVK5vwFfYy3k+HnKkP2jBJT8wRjdUU2xba/ncnBPCKPNVq2T714fU5/jc
	02SbRKsMn5mBHf2zjmOhN7aN41R6Fw7RMtX9GihO5QRk5rHohE7qzCWOnWgUMZKYzqAzSeOgSq5
	VsHP5Y0zwa3l0qm217BEey7NvEcMhxBwfp2L4B0nmHUsjPRonk1WJa1MxNHDLiI8j3CUpBeU+tO
	qh5Uv7jWt6iSo5JUOJefYxQlz0EK93ANjcOeCeNERUbZKuZvu/cVsbnovix2gGXhZRR3tcGvyH2
	jDgivN8U7lpPA8ZHW3dzOMJgmW5qqJ0iKB6FNGonB65y+7ye/O/KwoW19k+Qxu1bmODQP4s40wS
	v3
X-Received: by 2002:a05:690c:c511:b0:8b0:aba3:a3e2 with SMTP id
 00721157ae682-8b7778546e7mr48112107b3.37.1797354277871; Tue, 15 Dec 2026
 09:04:37 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
In-Reply-To: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 16 Dec 2026 02:04:28 +0900
X-Gm-Features: Aa3M54rk5l6nMOUW4CJ6mig4X6vRR1xDCKpM_QUr0cxnu95fanPyG0kI2o5r1WQ
Message-ID: <CAKr_iV4fwV_4o3d1B6RKjAY8VKZ2TukDk26uFsVfpp=E_Mdkog@mail.gmail.com>
Subject: Re: [PATCH 0/6] Add raw camera capture for the MediaTek MT6983
To: venkat.yadlapati@yahoo.com
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-leds@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Venkat,

On Sun, Dec 13, 2026 at 5:39=E2=80=AFPM Venkat Yadlapati via B4 Relay
<devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
>
> Raw capture through the SENINF CSI-2 receivers and CAMSV DMA engines of
> the MT6983 (Dimensity 9000), the HI1336 rear sensor and the AW36515
> flash of the OnePlus Pad. The image signal processor isn't used.
>
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> Venkat Yadlapati (6):
>       dt-bindings: leds: Add Awinic AW36515
>       leds: flash: Add Awinic AW36515
>       dt-bindings: media: i2c: Add SK Hynix HI1336
>       media: i2c: Add SK Hynix HI1336
>       dt-bindings: media: Add the MediaTek MT6983 SENINF and CAMSV
>       media: mediatek: Add MT6983 raw camera capture
>
>  .../devicetree/bindings/leds/awinic,aw36515.yaml   |   72 ++
>  .../bindings/media/i2c/hynix,hi1336.yaml           |   73 ++
>  .../bindings/media/mediatek,mt6983-camsv.yaml      |   68 ++
>  .../bindings/media/mediatek,mt6983-seninf.yaml     |   85 ++
>  MAINTAINERS                                        |   22 +
>  drivers/leds/flash/Kconfig                         |   14 +
>  drivers/leds/flash/Makefile                        |    1 +
>  drivers/leds/flash/leds-aw36515.c                  |  392 ++++++++
>  drivers/media/i2c/Kconfig                          |   11 +
>  drivers/media/i2c/Makefile                         |    1 +
>  drivers/media/i2c/hi1336-regs.h                    | 1026 ++++++++++++++=
+++++
>  drivers/media/i2c/hi1336.c                         |  470 +++++++++
>  drivers/media/platform/mediatek/Kconfig            |    1 +
>  drivers/media/platform/mediatek/Makefile           |    1 +
>  drivers/media/platform/mediatek/isp7/Kconfig       |   14 +
>  drivers/media/platform/mediatek/isp7/Makefile      |    3 +
>  .../media/platform/mediatek/isp7/mtk-isp7-camsv.c  | 1036 ++++++++++++++=
++++++
>  .../media/platform/mediatek/isp7/mtk-isp7-seninf.c |  395 ++++++++
>  drivers/media/platform/mediatek/isp7/mtk-isp7.h    |   21 +
>  19 files changed, 3706 insertions(+)

There is already ongoing work for MediaTek SENINF and CAMSV support
(targeting ISP 3.0 / MT8365) [1].
Although MT6983 has newer ISP hardware, many parts of that series seem
useful.
Have you had a chance to look at it?

Also, AW36515 and HI1336 patches are not related to MediaTek camsys
so they should be sent in different series.

As someone working on MT6589 mainline, I am happy to see MediaTek
support in mainline kernel being expanded. However, the recent volume
of patch submissions (not only yours) is exceeding the capacity of our
busy maintainers.

[1] https://lore.kernel.org/linux-mediatek/20250122-add-mtk-isp-3-0-support=
-v8-0-a3d3731eef45@baylibre.com/

Best regards,
Akari
