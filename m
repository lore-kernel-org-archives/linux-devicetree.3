Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536515;
	b=mggPDxs/t3nq/LeWx7bi/ultM/1P7iyQCqoDJHGsLRBDRXUhGkaA2z35OHoqSiBqewsa
	 YXKJFrga389NbuII61XmHxDbKz9tyTJma6xbPStqJUfRMks9XO6qyze5QSaQCt9s7RfJ1
	 gJJzzS5qteVZb9H58inuc/BePmJ4FJkBTEnO37uT1Ai92q5z54PGPqup5GZjKeDDrSaIr
	 UtU/aJgIwke+EiJ79YRu/xEbHJFbT2S0zn6zC7KgR7vdo/ObVjZdZei+WkXWcfKru+yLa
	 Ul0JOzlE3n2P4nfUcDnIzf7e3074GbtHA90n6vYVJO3IlB/o/wBYixU/92+SdF+bAtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536515;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=1HOhSkplNd8GUmiSVbU73Uw2Op4jg+J/VuBMZXjSQr4=;
	b=BijhNojbpBXEQ/MfDYTiVdYjOEzAbwVHuTyD4IoKVmOdHXVNKVpL+LphU4SPvS8lTPih
	 9XVGosfCB5w71CfiMCFKx4rUW0QE16UtDB6RY0uewuffi2+n6OmJbuOND2r7inMeJK6yq
	 jvxpt60PVFTrW2gqau1JJPn1Vo6O/OkPCIrSt4U8z2l2EvAki/YfffsgZsDui4fhZmp48
	 aqKe3Ub6AVuHSAOAlGbZ4A6QK/D0omtuaH3Cjr0SKnKRGGYvhNS+zgvHhrTx8Z3/lrhXU
	 Zdp5nFveLgQKJOr+IFiYOrjoNRBwUrSu4ZdbZMioJ7+OLGVzhjBOT9YhgN3jhSQUfrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EUJqchuJ;
	arc=none smtp.remote-ip=160.236.52.150
Received: from mail-m16023652150.xmail.ntesmail.com (mail-m16023652150.xmail.ntesmail.com [160.236.52.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350AC606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 350AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EUJqchuJ
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 729957db5;
	Tue, 29 Dec 2026 17:28:21 +0800 (GMT+08:00)
Message-ID: <fc34b142-7e6d-4f7e-ba43-90f444d8aadf@rock-chips.com>
Date: Tue, 29 Dec 2026 17:28:20 +0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/6] dt-bindings: phy: rockchip,rk3588-hdptx-phy: Add
 supplies
To: Alexey Charkov <alchark@flipper.net>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 dri-devel@lists.freedesktop.org
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-1-de2670cf7eb9@flipper.net>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-1-de2670cf7eb9@flipper.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2c12116f403a8kunm5fd76fef67c2fc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaH0MfVk1JQ09LS01DSk0YHVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=EUJqchuJ+RDIl6f8E8Qr2NXcUvRok30Q8xGroyUupXKJEbyiBh1Algcec2w1lrwYDNvKcvx5w+HfgfNRnm+z6jZa0tvqX55zaSarcEsyTLk8s3TNvXdHo+ludZTvIXye1fgclYPWGTuwuQNjpWvcJwukgkCNrKOst3Zp2abBAos=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=1HOhSkplNd8GUmiSVbU73Uw2Op4jg+J/VuBMZXjSQr4=;
	h=date:mime-version:subject:message-id:from;

Hi Alexey,

On 12/24/2026 9:06 PM, Alexey Charkov wrote:
> The HDMI/eDP TX PHY on RK3588 and RK3576 has two supply domains: a 0.75V
> one feeding its digital and analog parts, and a 1.8V one feeding its
> common and I/O parts. Boards typically power them from switchable PMIC
> regulators, so they can be controlled at runtime.
> 
> Describe both supplies.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
>   .../devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml  | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml b/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
> index 7a307f45cdec..70233e923d1d 100644
> --- a/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
> @@ -46,6 +46,17 @@ properties:
>       minItems: 4
>       maxItems: 7
>   
> +  avdd-0v75-supply:
> +    description:
> +      Supply for the 0.75V digital and analog power pins of the PHY, i.e.
> +      VDD_0V75 and AVDD_0V75 on RK3588, AVDDD0V75 and AVDDC0V75 on RK3576.
> +
> +  vddio-1v8-supply:
> +    description:
> +      Supply for the 1.8V common and I/O power pins of the PHY, i.e.
> +      VDD_CMN_1V8 and VDD_IO_1V8 on RK3588, AVDDCMN1V8 and AVDDIO1V8 on
> +      RK3576.
> +

Could we use avdd-1v8-supply instead? Also please drop the pin name
examples after i.e., as they may vary across schematic implementations.

>     rockchip,grf:
>       $ref: /schemas/types.yaml#/definitions/phandle
>       description: Some PHY related data is accessed through GRF regs.
> @@ -115,6 +126,8 @@ examples:
>                    <&cru SRST_HDPTX0_LANE>, <&cru SRST_HDPTX0_ROPLL>,
>                    <&cru SRST_HDPTX0_LCPLL>;
>           reset-names = "phy", "apb", "init", "cmn", "lane", "ropll", "lcpll";
> +        avdd-0v75-supply = <&avdd_0v75_s0>;
> +        vddio-1v8-supply = <&avcc_1v8_s0>;
>           rockchip,grf = <&hdptxphy_grf>;
>         };
>       };
> 

Best regards,
Damon

