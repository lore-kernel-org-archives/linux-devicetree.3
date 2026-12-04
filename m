Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354351;
	b=Yw5REGPZeSuF1PFvv7hHMMixORgW7q19fYWGCbEwxyLW+PvDc5H7vr7h9q0u0IuwYOHh
	 wQ1s2Ln4eih4J3lFW2HSX5+LLtdrT1gz0RY/hG4XeLdFah8Pm+2EMmhQvV0dpIqI05jP4
	 Qwldlm+ANSG6JCn50I0W9pnhGdzSaHRYP8eEPnrFA21f97H6RzY0hp7ICHD1ImjqvwTQy
	 Ril2bJvNpLUOPu2De8B3DeY0YIETZo2N73iKQ0LCamzQFUNZ/T33Eyvmpey/5y0M2pSDk
	 PAp10avMBSJ2WhvVCjp+UMEWZ7hEYUG+T+8uU7T7WHbNaE1uUkDkBJXuEDllo7g29ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=GdqQ/1stdbLe7LW/q2pTltSdWQOOet/MTXZ5U6MTyic=;
	b=HipwHkUPL+L8PeLooni4EJK0eAK7CpM95NGAgR54+1XNi/lWDa9VFWaYvUhdZA9qL/m4
	 Xv0GbFiBjtNz3k6wckftz/Pi+17lDtAC9N1Fq9/3Lce3Ez4NCYuGaH0wf8MjS48SLEcOS
	 MXEpL/AmCb+w2OtJQwFfMGl3OjUdDhty5aPLcze4AAbK/l3XPY4VRXJhKEPJZjbtGoLEa
	 btDX7oEf8tvSQXdmwpRG7O8zfzpL+DpAn/iKEUgds+MpSZUIoLm1+EL6QSlNSayimsDEp
	 ByoFiwYtMhPQ5sstqMeAKIB7QdSyi5+pGJieZUYZYaRmqaxpGzCudcxCqROtj/Ix/ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7g5QE9K;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E81606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 03:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E81606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7g5QE9K
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdec1c95fa2so60020a12.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 19:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354351; x=1796959151; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GdqQ/1stdbLe7LW/q2pTltSdWQOOet/MTXZ5U6MTyic=;
        b=h7g5QE9KIW2rPjA6HeYID7S+mkmswc0VhikWypVHdJvCm3DgRM/3SeNnU9hLs+KowI
         S1v3uAftCOlnSEycP/SJoVB1DUJdwchy76dg8VWEPhwfb4BCJae9B1O9M+U8KBQK47Bm
         GQtN7Vrt9fJFweJJ2eLQenExbN2yxuyqP9oEz57QwUXj/uWvxCbhwHUJThGtqm1t+cx2
         YRgoqlkL+oWj3AeRghoasJ33/YUCHFWikbV2zQc8OCvMYRSAJxMjPWargkQES7MatpqC
         fmkpR3Cx+tmJ8MPV3vcUrp7GDQLU/qzmeDB/IvIY8MyVpfuB4x8GCDtZD9pn6hRxlio3
         vRGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354351; x=1796959151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GdqQ/1stdbLe7LW/q2pTltSdWQOOet/MTXZ5U6MTyic=;
        b=jbHSVZ6WuXr54lQsuafUrXi+Yly7AyL66LHgedyoCuICmDStrt2yCrVdN+IqbRXChT
         D1UvfllO9lNvyAALUodU4zpUeuwhZyiYq5+HSjnIhSFJKPtwX7lexNMuTXtZ399+S+tg
         85A+4TV4RVSSakfElU37Xq9cIYpNpiNpEfb/7o9X+qP1Yc8qvh/LpaD47tPT/gG7hvMV
         RlO+SrPrWPbxYrVYu4hBqHUD3EBxxHGlcvrpwk2Lcz5nY2FiwL5qDBRrVfy7gF26qx5a
         CcDyOPYISSzKA1RnEq419n2Fz3Ah3uSYLTLn00R+JXq4vEkGnB9m2dgJ4Sgh55P7LmCb
         VPMw==
X-Forwarded-Encrypted: i=1; AL+hErH7tOn7ShYjsmLeVuQYyob7jLR2pcc8dlGF9aeuc2zg5fZhRSwxgVMPtiIYoV/aDg1CD+lz6wPa/HDQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+yEowpCYVoYrX3DKT24frgfaEp9BBo0/gxoO2eTcGkrI5BKh8Y
	PvMzZuJq2D6BfKn3rQ6HRZGQ+l1Vi7Njq2ejW7oMMTGIWlRBFnK3naIY
X-Gm-Gg: AZFdTZdgV79xHnEkvwOuIGcA/ZysRvXe6k31zmVd6GaQzFy3fEH1chehghKT1+WqaAj
	+ZoWUrwcYVqKVdtBHHXsXaeL4jzagWx5lKtMnNJTyjo6Tfk80DKLucBK3yaF1GMahjPy/t65hMn
	zvymRmvZTFHKCqmH8BnE+NWieRzlA/pYmRdhnugFrbof6oUQnnownrU+jCsLYARqtuhYdWqXWBZ
	T0+a1wcB3OwGjyJQ8lSBiQ6toao/EBpVsm3KgNfWiyEKvtEEAfNj0RenRf5FAiVVzH/rYVspD91
	9rxTdyS5erYbcld2m268QJrh06iA91NEpDal/kOEULPsWvMIoVQIMWkNHn6gCDAO4OKd+j8gweA
	8RhlDEkBmV9rrCH1zC/laInX6faX5HEDg+K78JqvMUZSnsk2rbFXJRvzu1fh1VjiJP7+pwxmPDO
	AUdTSgDYvcmKGUq0s2U727nWgYP/EoLMw3UDAGq9pEFzvlIHAGH3m+V4S222lZWFVGB1dnFimga
	SUL1QgxP+yOPHKk69ireMq0ljdropTxqNzmmzCCxslIWL4P6vF5dWoY0KcuEOWtWuZFZnvVafa2
	wAHDG1+2q/cLr69/VDjQzpDcfUa4cqus+0GaiNrR3hfw2Q7NpBnde7/61iQm80G70J1P+1V9Imn
	hEKRChoYPk9nnuhaZdlYt
X-Received: by 2002:a17:903:2a8b:b0:2e9:5c29:9955 with SMTP id d9443c01a7336-2f1ba157394mr9708265ad.4.1796354350051;
        Thu, 03 Dec 2026 19:19:10 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:09 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:52 +0800
Subject: [PATCH v9 02/10] dt-bindings: phy: rockchip,rk3588-mipi-dcphy:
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
Message-Id: <20261204-dcphy-rx-v1-v9-2-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=3039;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=7rrdQlfrdWzd6vh0XG1BVzWjWRFX5AHNt9d46Qfby9k=;
 b=qJMxhU7xjrnEl8ERXl8bmKHYrSDLB2KwDlv+Ad8yh36E2EIv55g3s8nvzjAGwm16IkscriVz8
 0js47H6JzbfDuIJN66n8dgWZreM0bX7kYveiTjXtd2la8DqNe+4igXI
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
2.43.0

