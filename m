Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901361;
	b=FTbXp1mcd0jcDNLobbPQQ++60Ky3U8ofp8U98woKcSkTBy0HlmX0Pbhnczj+zkKloLQy
	 G/fDp5FP7w5M7NpolPOFBRRRuqf6bccTx7PLO5vDCWUsVifqTB7cNZnNJCqTiwehUUja8
	 G5NYfrMo0UrVP7oR3vepWkEDitELwXSz8UYXONuStZejAi/dgMD1wgrJj9s4Xs0cGFr6a
	 nDLCANWM/3MPoUCzDPkcCRz4spz5+GXO+8bdhZmqccAAbfCaDBDh2HNsmnG5kyi1ot63F
	 Hxv36k8XFVRaaLns0+rcZqfjtLZe137WsB/B+jIbRbn5/x3qz89T8QJL7aDIR7C5g8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
	b=WMIRCrAzV4nbdNIle7kjIUWnB10UrSho78Hj2VQRH5hullx/T5QtLFkFEfJKuugmxbXR
	 xnZkQT/gBWh5TWD3Y1G3eDB2ojR9h+MJdFXq7N86/bJAN9JcYKLE97Gw9lGGcBaeoZ5Ke
	 6rvSLPjSetiOKkWcFu83rubKhpRwrEVqX3OjBU1F6+Aavy0vD+6qchzPQyfRCgIyimyFT
	 2qwDu3IHELR2KbaBGrvMamSnws1m+ohP0gxDY2S1zgfl0iPEVWZDvqKYv+lENRCCjG1KD
	 q8XMhZiqrUvYMkaAFk/juNa8CxnfcVNGEw/a0crHbD71vRvapYyw/ArEV46/ZwCgUdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9pgafwk;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332CA606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332CA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9pgafwk
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3869f03af6aso947785eec.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901360; x=1797506160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
        b=W9pgafwkH2znThGyegGEqa1MV0X9OZEl4o+wAIKMjEJbHfv4Iew8/PYqlZVl2vWsQ+
         S8jQ2htsLMQA0wJECimV/T6t6WdFMHPRRS6Xf7PcwBj9+OruzNE6s6brYdmfAHSqVQRM
         5MP5war7CVFbpED8nJSLiEkiH1seGmCaNKfwvqLh3cHTV6DKqV3P6nNM5kcW3yxQDBX/
         V4hk9ax4cdRTYuzfPWMkhBVDlFRi1/t4QG4qPeVlddrSSa9HCyH5wZ/g5JsZdyOGX+QW
         2n3Fpl5U1nGmx4LKDXKXSCyYUiAttKjkFbxICm+f927zq6vmGchkxDvdv9m9ljm0t0qC
         qinA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901360; x=1797506160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
        b=ihWXCB/hiBUlUVYMiGcyhpSCS2f7uqBXd1Wcf+OJkunVmZhOO93MKz/0GSgPVtSUdz
         uc7TaF24k1AYvp+7gY6vJ2Tl8Oq6MdiRsHPGoH280KBSMN0gCvDlgrWUEUrk4wC5PrjR
         ifAtIJ9Vnp/0ez0eW9Qn3RzqkY5h5MBE0BUv+XMFk12aniqzgNX6DpjsYAFLkOm1B1tw
         tlcWPrtnG/qRIMjmWv/kcODg76ZVDczPKHAjDYLrcOIkiO1vicg0RbCXjJCWahM1hRQx
         UoaafjOF8zCzuG6m3gcojrb2+4UcqN1sw5QtDd253CDkySLxJr6twH9eP31pea3V/SqN
         N48w==
X-Forwarded-Encrypted: i=1; AL+hErF6gXXImoAq5JpplzfhExzI+zn/KttRgBarKwctAPSRHnBxSHVLb9JZxmEkzvOHzM8ug+CLdcaKgu9c@vger.kernel.org
X-Gm-Message-State: AB4q+uHyA4eMqtSfB4Ww3udI9QmaBsBAqC+pZhuM8GETqPOxqWc9yiPf
	oNVuU8MmDSkVzmwW+xHw3b2pRRhkey/qfvAMqVgfYm0Zd5J3uANq1+hMzydwymp0
X-Gm-Gg: AZFdTZdqLYaIqgKHEr9kB6T24VezdUHRzxID8U8paXag4OOkt4ctWMckopEprGxcISc
	fibzMhEs0WCixUEfMh5YnqVR/eXCBmP5UMVxuxRJ5eQ6OsGklE4+9qJBtbzOdFz30TTN+NA71zy
	sjtosA0XvaaqaYG7R5P1BqrJVQNUspN4uRw5KcqZvvOFFs3z92ZRF35oiMZFi/FhKCjiSG8zK2w
	0KPmQJUF7jK25h17hOYIUV4e+gJ0CT9fLlBl5N86RIz8jOeInbX+YAQyS2Cx/Gk4o0iGGBoIK4p
	PE+K8tPHymMrzsC8usA2EVoPyB+Fqc01GvrCprzIDroIRiVXG1GFz+zCrIBKgJ2S45eSezzLwYm
	X0smr25rHVd7wT5X2NpQxHvXGULXZb+ygNmuiUQLH61qupR6qlFWWqVFyZX7An0EoFxMHGYVS+V
	gCas7HfUF5Fkqo0qvUFOQLU6wbzOrhABBKGk9QhTnvsczxeOePZnAd/12TrUIyxtxilI3JHZ2YQ
	ypaEO2m715m1b2vUbpqej0TX6ArVLIAcR6DTXCEklbYnM8raaUW0ffwLcxTs3MvBcacHkHleAXT
	TdPPPo2H/bz+R0Tuz/cTkF+q1B52qUROYj1HUW+T0Pp+/0GE3wmhimN1emaqJTL7MpmmTAqZRYI
	KmkP9nLvljFoRLHB5yKI12ZxCGfjT5wUo8TrTjZ1LozdYSBC6
X-Received: by 2002:a05:7301:2a0d:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389ccb165b0mr3500748eec.11.1796901360005;
        Thu, 10 Dec 2026 03:16:00 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm17449177eec.25.2026.12.10.03.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:15:59 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Thu, 10 Dec 2026 08:15:41 -0300
Message-ID: <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-6-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alastair,

On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> +		usbphy: phy@4100400 {
> +			compatible = "allwinner,sun60i-a733-usb-phy";

As I said in my reply to Krzysztof, I've prepared a v4 of the
binding without the D1 fallback. This compatible is already what it
needs, so please don't add the fallback I asked for earlier. The
three clocks are fine as they are.

I checked the A7Z and A7S DTBs against the revised USB PHY binding,
on top of Enzo's A733 tree and your 5/9, and both pass dtbs_check.
This was a host check only.

The bus clock part of the binding follows your 1/9 and is
unchanged, so I've kept your Co-developed-by and Signed-off-by.

Separately, dtc warns about the four EHCI/OHCI nodes when building
the DTBs:

> +			interrupts = <GIC_SPI 157 IRQ_TYPE_LEVEL_HIGH 0>;

    Warning (interrupts_property): size is (16), expected multiple of 12

They have four interrupt cells, while the GIC has
#interrupt-cells = <3>. Could you check them?

Thanks,
Vinicius
