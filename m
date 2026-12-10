Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922826;
	b=oQrM4PPQpMVRnBNArSej1WWFURVEB0BKs5XsaOHXQZmbNJbaqV/AI7fuh/A8E4DdP0u2
	 VHngayiZjO4WXyyhSVlB23xCg+877plEqoS7AF0+/SaetY8gm27khKJd0O3d0sGHTajL2
	 ZZuePtpCPTSDdmiyXP0kU7PPPoNAenpC9rsu0EmKBdhbmLBqQOELiM95OX2qj8n/lsP20
	 YqQCcEluE28TkNys+Mw3taigYwZMD3Jpri2qfT/81iqzW+RlvsBW/thuK6bC+oswZsLOG
	 cCg3CejluIGbQ38mfk51HUHQei1vG5LiYgsfw7/ADykNgk3o5/oSpr7ulcE/+t0ryog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mGNKp41dLoQarYRFAgBYgP2W3X2bmSV52t4s/K3ryPI=;
	b=ilq8Ufl2gZsK3TL/weeq01X7hMEnxkmmg1DZQ9ujjPha1I55Zp3d1N5tBFGeXX+psNis
	 oAI+Qd7Q4V+IzTWjICo6HubEPGzdnUUGP9uO5BHKouPhnK5nAnO0cCY9EOifwbY4aBalY
	 WbUmnmydOe4KPP9faeSPA1lrTi+o7VdHHziCYjENsxvnbGW8kOm5M2H5bCODzAIRwLgRK
	 RqGF0RHBUhsbL03ujl2XGPMUaFYy8bYzudATK3MdHnxTECOcSgMkmBtHyjhsKEL27pyvO
	 yoCjWUumMaqg3pRxci5FStuPlwQ8Pige+KoO+JFQh6MHVYv9WosV9FL6uSwa1U816pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HFyFehjD;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C36C606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C36C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HFyFehjD
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so231125e9.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922824; x=1797527624; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mGNKp41dLoQarYRFAgBYgP2W3X2bmSV52t4s/K3ryPI=;
        b=HFyFehjDT0nfUCxUOBkzTkmWkkpUqgAS1+FheY5yUwdlH58olLfTQ7dsQOWeOsmKSW
         z2Uoi57YFE7Sup0FvS1/UUcFz/GQNdFL2b/4yJXNF15lDp2Qp5uTn95JGNJeTK+LRXfq
         mybB9TY3GHCpwvd64vS4cIub3gGqG48aIzDfeMCepc3aA6phvObJgi4fQzTu0JhwW0Em
         hiAqYdpwHi0B3mguZXZTvQLUtMxEeWp55ymYKATHvTQbe44EaEQ+jvtcdHMZzEGtxURX
         2ptpguo3ucQaPcZJPemt3lX+kEpBcxG1mk2KebVKYBgPu3cPwWWV4X918xeC/Z5OMc5+
         hLjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922824; x=1797527624;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mGNKp41dLoQarYRFAgBYgP2W3X2bmSV52t4s/K3ryPI=;
        b=SG7JjVyM4ZOIVHUCS4sT/9eiGt97/fmnt2iIcCRV1btLNgidYA4ubfitkt00ckVBcr
         1lBvEHUxLfyDd6UMTAVFVU3K2XCnIMSKVgk5xKK1vGhfzP14KC4AD2prIBGHun7SEWN5
         5m3jZwHZqnM3IuZPM/4lHiGTB7lg1MPNNLGvLgfkhR7ZSI+YWVbBhNoUiRCvuMP6IVmu
         2EkgWR+zwlQZtMNQbF/ane2lLjvmjkFIC9Uf18b0QbuY53nHdbuHaGjqtdU3LSb5XYNK
         SoUZHs1GzJQvHy6k6WtX6OigPFqSqz9+uefLfwGNjyMm4U96W1mj4irhgoQJKH/RUP/+
         zSBA==
X-Forwarded-Encrypted: i=1; AL+hErEd6Raq17cbJ677cNlGjuQJdqKTZ49sIuxzdbT5H8tjpz1TjTQ43UxwAcMo5K4OBwfsIfQVBQE28CNK@vger.kernel.org
X-Gm-Message-State: APuU4Z8OJcuMFGcOvTwUZHuJDAaiJ3RYM6VRMEBpMX0DH3bJ2VpFrCDs
	bIxw/IyGHKeRzqbIA97IR5pibLBo4VMWPLdf6ZhPtC47CjavQdsy1FcYQxnSMq3s9Rg=
X-Gm-Gg: AZFdTZeviO90ehUonq0HBwMDRDf8ZEMyzOgZ3wD7pRMTdiDbXrNDCIh0TcyX2bcTDww
	kvaDfqTq5ALdqfFbD3I936Y6wGnQBnzG7aMT105b3+Gc3QahzVBBA0+gAmfB0xBlB8Tumyumulq
	R5oRdIIcW1Papiou+WX/SpSsBvF+bHYbqFFzJKdKzlPBNRdQLhzvo5ljTKRVfkcCLGnwFfwqV86
	HRBcK9O/Lnjc3gg4hHpz16od5ny2V1OHrJhJkMnHPI0kgJHL96WX541tJPdwlGTa5W/giBXauJZ
	cx6TqHfVdGsIA8s3CETY6TkiStd3K5YQCRqr7HB0lHauueJQo9ftE4lizlz8K9Uv/M/gUTgOryK
	hSWHWNuDQoujC6tuE0OV8kjVlUIW/zA2RZBi37wfZFh4dV+sqq5rky35VIWPbTl35RgNgmrzNo3
	l0VhtXRZyW1l1QBAxsAbZsbVqjYDIEPo/v+D5ATiOrbze6HsD6ABGAtUjJILu3crlZh8Le9A205
	73h7rqb9HymSR9EWOjvaurxVW/czeyrxcH5mRRqv/BWBrC2iCG+L9WDBhNYldradrnSdyPs/DW/
	KMD3T7AbA5qADOXRXGJWX6cE4Htj
X-Received: by 2002:a05:600c:8901:b0:4bc:25bd:de36 with SMTP id 5b1f17b1804b1-4bc25bddff7mr8802565e9.23.1796922824007;
        Thu, 10 Dec 2026 09:13:44 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm3345728f8f.38.2026.12.10.09.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:13:43 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:17:47 +0100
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
Subject: Re: [PATCH v4 27/28] ARM: dts: broadcom: Set the DMA flags of the
 HDMI audio channel on BCM283x
Message-ID: <axreuxCV17YU4GcL@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-28-andrea.porta@suse.com>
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
In-Reply-To: <20261127122236.4976-28-andrea.porta@suse.com>

Hi,

On 13:22 Fri 27 Nov     , Andrea della Porta wrote:
> The upper bits of the DMA specifier of the BCM2835 DMA controller carry
> per-channel flags, which nothing uses in the upstream device trees so
> far.
> 
> Request wide (128-bit) source reads and skip waiting for the AXI write
> responses on the HDMI audio channel of BCM283x, as done for years by the
> downstream Raspberry Pi device trees. This reduces the bus traffic
> needed to feed the MAI FIFO.
> 
> BCM2711 is left alone: the downstream device trees route its HDMI audio
> through the 40-bit channels, so there is no established set of flags for
> its legacy channels.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  arch/arm/boot/dts/broadcom/bcm2835-common.dtsi | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> index 39eea8ce1058..77c7c13014d2 100644
> --- a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> @@ -4,6 +4,8 @@
>   * bcm2835, bcm2836 and bcm2837 implementations.
>   */
>  
> +#include <dt-bindings/dma/brcm,bcm2835-dma.h>
> +
>  / {
>  	interrupt-parent = <&intc>;
>  
> @@ -130,7 +132,8 @@ hdmi: hdmi@7e902000 {
>  			clocks = <&clocks BCM2835_PLLH_PIX>,
>  				 <&clocks BCM2835_CLOCK_HSM>;
>  			clock-names = "pixel", "hdmi";
> -			dmas = <&dma 17>;
> +			dmas = <&dma (17 | BCM2835_DMA_FLAG_NO_WAIT_RESP |
> +				      BCM2835_DMA_FLAG_WIDE_SOURCE)>;

Please wait to accept this patch, ongoing discussion here:
https://lore.kernel.org/linux-arm-kernel/axqVdCya06yQCp6s@apocalypse/

Thanks,
Andrea

>  			dma-names = "audio-rx";
>  			status = "disabled";
>  		};
> -- 
> 2.51.0
> 
