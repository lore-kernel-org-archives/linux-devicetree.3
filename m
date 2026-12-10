Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922913;
	b=WOjniRWDfxnTDExGVbazdqzXN9P+34h3acdt0o5gO2rIZsixtyTtBElnA3/cbuBqEQje
	 o/nKkwOdONRQmjLIkng16074GyJxRP4BlIlJc62/dFHqx9QtAizoj+t/3qFKWVmueUuwm
	 JCvS16kGlBSSUu0P3BzW/xrP9XRIIQ/FGxTVxFKonmjrLddOf6lYQwnkt8UoPzt5qr5Bf
	 twn0QgHy3Oi4yNLsvLRxzOC4oeuDEcBoBbCtksO1U0u2Gr2jK8+H8lMq08zOjn+C3aSCN
	 z+ED0mR2EWmvqZYcr24nFBTQClpsuzcfroEjAHlYU/Pyhzr0QkRI2zvJydY0Rv8emoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m6h4chllMwUN8beKwtF44tn2jptuE83RJMo11bA8yMg=;
	b=22YIoQiJ+lVXPSVCLGDvgLAD3QzqOeOmfQ6MTzm0iXOfCpW+dPf/VxsAIXQhCN3mNEBX
	 64IR6eH3iM02DyNxWvcFsm8lHOeLYuehuWuBT8G+OA6MRy6SJK9aGB/hpy970YUzPE7it
	 J47lllCFRMiClM5cDT4Xxz9GUBbrdHVpBIrU6O1Fcp7EoI+1MPykDb0UWhV+qIbUN2Vlr
	 Lo/1JbOF0eT1Tq7VqpbBcOt8sP95fHJfr2WMz2TOK1WD1V8m8wT6Yk9lJbkiVcsCoeuHK
	 x3b/CGUYAYZhk2ZAYbxauRDeDmnhq0dipR5uhKdBvTNao1HyxuOP9sRPiVyTauM+K6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VfSgsAiZ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58E0606A695
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58E0606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VfSgsAiZ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3edaso816759f8f.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922911; x=1797527711; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m6h4chllMwUN8beKwtF44tn2jptuE83RJMo11bA8yMg=;
        b=VfSgsAiZcW4b0hlA7qOWHb3CHcgWmkA+YneELNmKtZvLsFouKPr8yRmAA0zY5myo39
         0tKy/DWiH91E2DSLij2tdnJF7lWHotcbmhatt47nqATfrN2OUdnkpvisfHaC4G+Wm1Aa
         rxir7tEo0jgiBlqt5J7A1cnwDYvpUD7+5ux7mHOAfxmW4b8QzeNm/1c+eNOAMQH3RTmu
         sRuLt7s0PhSKpJqsxG+35BRGhJc3+mMEcsLqOxUyGA7jkcn1S0PPROrt+UE4EZoSRSpu
         rw9Qz0/q0zvpAFPBCmIIqHMfL7ioxcIzILP6ZA2voO3fa9UDrHt6tpzOxZPNRr/SaUCG
         U5Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922911; x=1797527711;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m6h4chllMwUN8beKwtF44tn2jptuE83RJMo11bA8yMg=;
        b=KzsiYipb+NKY9cSZqGzVKQF1PYkNG3pX797kaSYAv5or50phT4mAN0GjBwa4qOlSBx
         H3mV/MEMA/Uq07PtpbHKOk7Ei2Fd9IKHVhR/MCUhTAw2cF4IKyCOQCoLssB/DoRe65v7
         HdBUpd5g+FRU1sdJj1lFR5ZLwfAC98YL51h7/OO5ZQmmOSdIF1GJLhGWGKgt+rAwUCTo
         FxIpGEuYxM8Te5b46VvlSs3LTg3E6F1CHuWAohTkw3bT7/PsK9ZjMFnpMCY7ZuqIu0OR
         jmmDxgfzU3by0lCKjsfFaEjSqBiXN9Vi7tKlNy6AJxJLZnkUVpfhMB5Qxe/6UAgzR4x+
         tC5Q==
X-Forwarded-Encrypted: i=1; AL+hErE60Qg7oNjYnO++KQRy0GztvSafD7EGi/NfoBKWTDCraem5umV+2xhVF6Vh7C+hR7o9dDvv7dHb+2Vl@vger.kernel.org
X-Gm-Message-State: AB4q+uG9XWMJlioX1KHXTxv/zhmDiLnEmTAdUY404GiZcVXx3x8Piwnx
	tg8Ir0JWsvgDohONGrTmBdj+AR0cxnOnGY4l6l5s+DpSoXeDzWWml6u9Lj55XrzqtOc=
X-Gm-Gg: AZFdTZePo2WH/5EIjVeOSf1Iexakalqr7lFRRiCj3RSC5qTp9bRRcV7YHesK+U2Tfxr
	3uzaoGzyBdJSJT2W4LjslasWj08PMAC0mXs0CPyHosjS7pkWZmiQBjWdeA2SLCd6P30kMPSUKTN
	4Epl8kbRIUk0U8KJrdbLrkSTZ0bhs/FdKUi+4glYo6T97MuWVpgYCf2q7TxnkDl7nyqSv6Bzr5r
	djVpe/FviITbY/TZZpPVGaOvxZvk66MLT18z/ZzFO3keSoHl49xSzCuCqxTefS7ayBGfj9Ufpsg
	tL/HBpYyC/FzE2Hwo1Qwe+JXicSPxobTTbZipliviJJ9vhn9kWTO1M0A/vp6lzgE5gcloUGz57I
	pvfKYjNZBK5S+3XpD9jzMLhQlD41NxnEcC1/Zlts22MTn39GOT7ytd388qJe/LNHyCVC87MAMYE
	jTPYz22g3TpMki7kzBA+aWgKfDcEDqkLO0DjNsvDrAHJXiZY3gQCD2T/ei2Qh0tpxNAlc0n0+kW
	UfeH7hyaekrqFMjsnTfMYfCWxZ3oA3P+NVHG46pmXiMZfUwVPc9xl90GFBCxfAK7xyELIjMBzW1
	iSPeiPX945OOuUai5Sx2fwq6KNYvSA==
X-Received: by 2002:a05:6000:4285:b0:4e3:842:23a7 with SMTP id ffacd0b85a97d-4e3084223demr1039313f8f.12.1796922910827;
        Thu, 10 Dec 2026 09:15:10 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm13554810f8f.25.2026.12.10.09.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:15:10 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:19:13 +0100
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 02/28] dt-bindings: dma: brcm,bcm2835-dma: Document
 the flags of the DREQ cell
Message-ID: <axrfESaJUwTs5e-W@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-3-andrea.porta@suse.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-3-andrea.porta@suse.com>

Hi,

On 13:21 Fri 27 Nov     , Andrea della Porta wrote:
> The single specifier cell is not limited to the DREQ number: the upper
> bits carry per-channel flags (AXI priorities, wide accesses, burst and
> write-response handling), which the downstream Raspberry Pi device trees
> have been using for years and which the driver is going to support.
> 
> Document the meaning of those bits and add a header defining them, so
> that device trees do not need to open code them.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  .../bindings/dma/brcm,bcm2835-dma.yaml        | 13 ++++++++-
>  include/dt-bindings/dma/brcm,bcm2835-dma.h    | 27 +++++++++++++++++++
>  2 files changed, 39 insertions(+), 1 deletion(-)
>  create mode 100644 include/dt-bindings/dma/brcm,bcm2835-dma.h
> 
> diff --git a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> index c9b9a5490826..f81740e49301 100644
> --- a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> +++ b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> @@ -37,7 +37,18 @@ properties:
>      maxItems: 16
>  
>    '#dma-cells':
> -    description: The single cell represents the DREQ number.
> +    description: |
> +      The single cell contains the DREQ number in bits 0-4, optionally
> +      combined with the following per-channel flags, which are defined in
> +      include/dt-bindings/dma/brcm,bcm2835-dma.h:
> +        bits 16-19: AXI priority
> +        bits 20-23: AXI panic priority
> +        bit 24: use wide (128-bit) source reads
> +        bit 25: use wide (128-bit) destination writes
> +        bit 27: do not wait for AXI write responses
> +        bit 28: wait for outstanding writes before signalling completion
> +        bit 29: do not pause the channel when the debug signal is asserted
> +        bit 30: use multi-beat bursts

Please wait to accept this patch, ongoing discussion here:
https://lore.kernel.org/linux-arm-kernel/axqVdCya06yQCp6s@apocalypse/

Thanks,
Andrea

>      const: 1
>  
>    brcm,dma-channel-mask:
> diff --git a/include/dt-bindings/dma/brcm,bcm2835-dma.h b/include/dt-bindings/dma/brcm,bcm2835-dma.h
> new file mode 100644
> index 000000000000..ace34c32a860
> --- /dev/null
> +++ b/include/dt-bindings/dma/brcm,bcm2835-dma.h
> @@ -0,0 +1,27 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +/*
> + * Flags of the DMA specifier of the BCM2835 DMA controller. They are ORed
> + * with the DREQ number in the single cell of the specifier.
> + */
> +
> +#ifndef _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H
> +#define _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H
> +
> +/* AXI priority (0-15) of the channel */
> +#define BCM2835_DMA_FLAG_PRIORITY(x)		(((x) & 0xf) << 16)
> +/* AXI panic priority (0-15) of the channel */
> +#define BCM2835_DMA_FLAG_PANIC_PRIORITY(x)	(((x) & 0xf) << 20)
> +/* Use wide (128-bit) source reads */
> +#define BCM2835_DMA_FLAG_WIDE_SOURCE		(1 << 24)
> +/* Use wide (128-bit) destination writes */
> +#define BCM2835_DMA_FLAG_WIDE_DEST		(1 << 25)
> +/* Do not wait for the AXI write responses */
> +#define BCM2835_DMA_FLAG_NO_WAIT_RESP		(1 << 27)
> +/* Wait for the outstanding writes before signalling completion */
> +#define BCM2835_DMA_FLAG_WAIT_FOR_WRITES	(1 << 28)
> +/* Do not pause the channel when the debug signal is asserted */
> +#define BCM2835_DMA_FLAG_DIS_DEBUG		(1 << 29)
> +/* Use multi-beat bursts */
> +#define BCM2835_DMA_FLAG_BURST			(1 << 30)
> +
> +#endif /* _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H */
> -- 
> 2.51.0
> 
