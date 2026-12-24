Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104355;
	b=2c0WodeSHNqicyZizHIWuK2+gnyx0zxbGaO+8ePL5kENbhJOZrcjOhEA9TnFphr+qqLS
	 ZFv8niIbPlM+gZh0fryn1jpnj5u4KC5MA0lisgr28E4AkwAwBBUrXP7ewtofZtq50/1sZ
	 qUNR6NMqqUz9eP7ndt+bpMOSTWjeqXtjm4lkLoFBfkFRW2sNyiigPqVCU3RTZAEdWKF+h
	 zH+Qc/MNo24J45KSlLdB2eYPnzLTwTCoh4lbWD9tBSln3kdDJFNGfD6ej7hTZOXGI4wjp
	 ucv13ieTOHK6F3gBC2T008WavrHEybFlLUyiENC5A12o/efYJJWrqNGdnXwxDe7PYPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wglKX7iRcKspTTbupDZiL3VY7i1F2C/R4NWqrZAyQtY=;
	b=mnK5t9Vgf6GXyKRQvDEH/dey5cTThd/OST9c/zQTDQc6ZFaE14RuU1WfoNft9ylV/4Vt
	 VjpDiWcq8eWU+C5HhARp2XHxUcjdCwx50voQDgAPlgfmNV+A0G3ySSH8zeKDpO17v1MMN
	 Qja36xRhyDJpvbH8Yu5Ayn5hDcVLBKWp2GgpDjToPTQ5IWMSk5dl+KlxIW1gpy7lAbrPw
	 Q5us1WufFNNEzN/8WQLKRUHMe/kl745odZVdkZbbnxUOblM60ecUPAnXSvOYQ5/MT2DXt
	 z9BMaxlY/oOExSKI2ctIFvXz+UeD3d2PQRPBTjXrgvHZ9S0ZOAnQrxDkpmI8sWNtIaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f9/R8r0V";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4D8606A322
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC4D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9/R8r0V
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bc1dff4e12so14529a91.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 01:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104354; x=1798709154; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wglKX7iRcKspTTbupDZiL3VY7i1F2C/R4NWqrZAyQtY=;
        b=f9/R8r0VjHSVYD+LdVgYBlmqWtpElOJpVMh/C0nRH8VvZJtEh+lksUXAFyis/MZMuG
         Z8m9H644USXyLYltAe+XZnV4QzEZF5h8HEox3NKI9lLpHu9HYm3opfMg/n4qHUmj+6u0
         fpckq32Z9q0r2PF8iCqe9U3kXbo9XrzLsynIdMbZJTtBnbWkEzEb2a9s4its7sWo69gK
         QEUjTCuOsmuxGRMk1qn04cnKiwebxjOzTEUdJQZGaafBOIRLIO4ONVIOpZ0ceTfSEnlt
         eWgXrcrAtkGCvoQXavKuiZC5558gY42RT+FRpAaKVlzkD7Nzyo9AzAoFDqPnIF1uNvQb
         4Beg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104354; x=1798709154;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wglKX7iRcKspTTbupDZiL3VY7i1F2C/R4NWqrZAyQtY=;
        b=T0pYDK1DDeEYVSgPM2EdvoCFQ4k+hQw+4gIzHVeuHAoux8KbT4DIAl0NYB0cwAiQTg
         4UyxctP8M/9WbmC4UozWMUQC2v3TL5YMuimmdX7TUT+3mnRM/ZERnIXoLmUBwiu01do+
         IV6+ewtYyyzONnoVcyuwMv4D6uRxK08b+zhtczBUB2v6Evi7IltzThPe9hAIUUpcLq+c
         m5/laFkUCcTpwmhElBLP8I2X43LCPSECDxPSu/HbjjqMHpv+x2M+49kLW9l5c6Zb1/VN
         GVM4rsNBLRi7aY7JFtPmsMYaRiLdzfNAulPC7wAM9+cKxfITV5IitaSb6u0AIPw2gG3R
         2wDQ==
X-Forwarded-Encrypted: i=1; AL+hErFQZyy1m7ywtu5OB/p2VaBEvdz+Ie3Lg3so1kZ/nDTh+JwsM5GB2yukDvFUWbVoWjRgxbPs5I3WcuV0@vger.kernel.org
X-Gm-Message-State: AB4q+uF5ICA9x6qWnxhFWSbQRfT69OFxfONG5jrXrOQQX/83D8GOQLyQ
	I6isTxfo3uZODiUVFVDu0Ih+yS32Gx49qY54TuN8cILd/DqqNpfJ/WHOvIvxNV7m
X-Gm-Gg: AZFdTZdscBaukM+Fc+BI6C3Bi9A5lWUd04Z4q+K54doqgNY+DJJiBkXjKdv0Wj40BFl
	To0KYKRGwv76sNzImL9o+EiewvMYG2i5s8vygsIyhyALn9Zy6S5aSIZKRcKSHDGI3RwZKW6Ut6u
	3Ci8WZmiIa4869NVkIwBRh+zdCYfMOAf/qiqMoKqQJ4gG5ZRYLkGJ+2bWCOy6bkWyzcj8Cvvqvu
	OpzNsggARKhYDZPhODBBLo0hFwf+gtxiB95vdxKJaybU8MKLcEVPe/jl/d32YOD1fATDNhiwz+N
	bCvqoBvS9dPqlaowTCwyR+e8ZTTmbHVmNJUSFQ7pyi90gAQwWM5Tdi1ju4bGqi7JNByZioluQgA
	OkKoE2JsDVFwIbGmhVOKlimjAxnqb9yVhsoEr/KGk/E7r64hZ0mnniskft/+4ibXPmleMzk0uZJ
	R3U+Jcgauz/xKBW8SR58PCpgdXLcWATO25TPPNObvvDirUtXOjNHgrsdZJSMScZiXdi6AzslXjb
	zNf6a9DhIwxLeW2xLuv7vWvuTormo3+gvs6kgWob4HzgTjU+bgx/pJGngxJIk+ADWdu+MnzPI/8
	y9a6P6MqJLx4UvFRj4Gk4w2CS9wTFm/YtwjfCtjZ8ZIqwtLgjPBpdTd3D7Iv+olwnm2LVtCfOaJ
	L4QLIG9j1OG75JAjgXABCkNQHDO58XYqhlh6EYp0V7vhCw5mYfwSWxf02eZ/MVt0=
X-Received: by 2002:a17:90b:3b8e:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3bbbc0e1267mr11133666a91.6.1798104353638;
        Thu, 24 Dec 2026 01:25:53 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:53 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:07 +0800
Subject: [PATCH v10 02/10] dt-bindings: phy: rockchip,rk3588-mipi-dcphy:
 Select TX or RX, add phy-type
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-dcphy-rx-v1-v10-2-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=3039;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=8Mi4P9JJXLUJAEgR7ZTdWEcAR6kbykg8D2v58g98cbo=;
 b=8eJIqyq8LCBxdukxyxFovwmLSjBdmkbfxkv3cmYxpNwz+XAmkPm2Mh3Se/KQbT2oAI5r7TvHR
 9/Yx1CfElLzAdj4fW7tvDoQxpCXeqaudmN1epQA3Fl+2P9VHpbxfyzc
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

The Samsung MIPI D-/C-PHY block on RK3588 and RK3576 has a transmitter
for DSI and a receiver for CSI-2, and the DSI host and the CSI-2 host
can use the transmitter and the receiver at the same time. The single
cell of this binding selects the mode and refers to the transmitter, so
the receiver cannot be described.

Change the cell to select the transmitter or the receiver. The
transmitter and the receiver cannot operate in different modes [1], so
the optional phy-type property of the PHY node sets the mode for the
whole block, D-PHY by default:

	/* the MIPI DSI host, driving the transmitter */
	phys = <&mipidcphy0 PHY_DIRECTION_TX>;

	/* the MIPI CSI-2 host, driving the receiver */
	phys = <&mipidcphy0 PHY_DIRECTION_RX>;

For C-PHY the consumers stay the same and the PHY node gets:

	phy-type = <PHY_TYPE_CPHY>;

Existing DTs on a newer kernel: PHY_TYPE_DPHY and PHY_TYPE_CPHY remain
valid as deprecated values. They select the transmitter and imply
phy-type = <PHY_TYPE_DPHY> or <PHY_TYPE_CPHY> respectively, so nothing
changes for them.

New DTs on an older kernel: an ABI break. The older kernel ignores
phy-type and takes any cell value as the mode of the block. A DSI node
with PHY_DIRECTION_TX therefore gets no display, and a CSI-2 node with
PHY_DIRECTION_RX gets no camera.

[1] RK3588 TRM: section 22.1 (overview): "The TX and RX only support
    operate in the same PHY mode."

Suggested-by: Michael Riesch <michael.riesch@collabora.com>
Link: https://lore.kernel.org/r/94d47cab-10c6-4ec3-84a0-3bddc9d67f5f@collabora.com
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
---
 .../bindings/phy/rockchip,rk3588-mipi-dcphy.yaml       | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml b/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml
index c8ff5ba22a86..1ea21ab203ba 100644
--- a/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml
+++ b/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml
@@ -22,11 +22,23 @@ properties:
   "#phy-cells":
     const: 1
     description: |
-      Argument is mode to operate in. Supported modes are:
-        - PHY_TYPE_DPHY
-        - PHY_TYPE_CPHY
+      Argument defines whether receiver or transmitter PHY is used.
+        - PHY_DIRECTION_TX
+        - PHY_DIRECTION_RX
+
+      PHY_TYPE_DPHY and PHY_TYPE_CPHY are deprecated. They select the
+      transmitter and imply phy-type = <PHY_TYPE_DPHY> or <PHY_TYPE_CPHY>
+      respectively. Use PHY_DIRECTION_TX and phy-type instead.
+
       See include/dt-bindings/phy/phy.h for constants.
 
+  phy-type:
+    description: D-PHY (default) or C-PHY mode
+    enum:
+      - 10 # PHY_TYPE_DPHY
+      - 11 # PHY_TYPE_CPHY
+    default: 10
+
   clocks:
     maxItems: 2
 

-- 
2.56.1

