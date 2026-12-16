Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458744;
	b=LGnkENLKvcEHvSDSdjLfjPCrZfajMUz67yMY8uxAVzbml+2i3sFCge20y/x586XTx10I
	 h/0f7AAoP/ZkMyr9CMwLWnx7wLBhIR4VfuP8v2NWsmjsUPZj59yDJ7BCkqpY+7AF+Vo4u
	 58ytX0nowQwXA10f/JxQ731sAegHphscUKDQg3pvYcqrgVNV4LozANiRgv6u/kiHhgiV3
	 4+JltRjfYXxY7RnT6GIgsbpCdBj1sXP/Z61yPV+QUbCdsC7W9p7B1QdjvJL5/E4Sg5k/a
	 O9XcfFDCttEI3FrmJExov5FfnDsJViclTHUrCyNPuYfaoBKh974x+IRrUyvsfV8027A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4bYdZc2m44gUs+SHL1nDCwT6MFrysFssCX5wA16n6AY=;
	b=LzJBmIbo7tNDtBuiPfaeVKS8vX2bDmfOKX4XPeBbbUhAMZ2WVzl9iIQM//SfAlvJKqin
	 i523gPovNDVRvE4y2b+K0MFdg9pYNhsjAXFO2L0GEkZO9hmvqa223QEmfZFkupb55Tr1H
	 iAaBMIPAxLOuaBXlfecs3hrvnlNn9izBaX1Pv5DlCtROsY+CqkO2Qe1Z/Q32ifJhhajxI
	 sYWU4LGtIkSo5h+02SrLZi17Cm/RgzjSxEGouK5lmqQDawXo5X5bpKNplZ8hUtwnrD6V2
	 6UUZLtwnvteexZKXVlbtwjw+fM9iLTXRlEGBT7MdKvl0Vd/XBAvfNvzuyF7pXn5z79g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0iRdQimO;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291CC606A334
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 22:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291CC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0iRdQimO
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c527383d51eso25054266b.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458742; x=1798063542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bYdZc2m44gUs+SHL1nDCwT6MFrysFssCX5wA16n6AY=;
        b=0iRdQimO1qGXIJXbPXR7ZMnD+N9MN2GvxvE4DEOrL+dc29NOzO1ABCLXQXSYSxcofT
         WxsmWUZbSRm7cLMYnM9xX1eMgxTE5DrQLzbsJvGtsSqonAh8p+pu25H+lC0n0ZTER3Qw
         AewFgxyCVS3mN8Bo4bXbyEsqVKPTz/+zV5sH8hfYmJ3WTAxnqkQRk/9Rnz90Avqz9TuV
         3nYozVlQyouQHmE0cBx4TTuQJrsw7a8YOrAdzR3EjYSMzzMSxu8pEYxBY4abKbJB5Lgq
         /uXoT2XImqfmdIQw/2VTVDiuImO8UTsRqvysis0wxbJgmNWC7AJc3qs68ItXHd+dKJq+
         lYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458742; x=1798063542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4bYdZc2m44gUs+SHL1nDCwT6MFrysFssCX5wA16n6AY=;
        b=fm0uTGXAKdLr5nqV78lXSG4AGl47+/jwpPF/SDID6oBlTCQ30eCM/0evURs5mytg3U
         zyaCR67Wa45bxArPHUT6BomLmeQcFjniNp6sXBIUV/8ZgmEvxjh3ozUQzYkzOC3eShnD
         +9MWIFHwRt/ifa3aNdWKKLrfwrekc6e7wPwRRMTY4+rOib05mWlFJSQHI7O59ADeVlG8
         pH0fFOSNUqFw8gbqzMpSMuxr7OUK18LanVRJt81gC/2vi8eNZem74JYredzuShatfS+v
         ORCPD6eONmFLNyT2XQlFIkJ+py2gf+focujfQ/8KkGQALh+ZQ3aNG/goN0ypZJU0fRVD
         KFJA==
X-Forwarded-Encrypted: i=1; AL+hErH8Q890TK0+0uR8gwuEJw1+y4g7GZLB0WTOfBS4IMVrCF7IDCjMCbPFymhZthbEduG9jIAvmMKuGtX2@vger.kernel.org
X-Gm-Message-State: AB4q+uHDH9a9JuQxJd95OukVlfXH7+2HVRWxAetXlfmanWVwfDZuFe9y
	kD4zDwI7t5m0POMloG5l8UConG0hhCDzwJRdveb/xm4pmecAjvwZ4nNq
X-Gm-Gg: AZFdTZfHJgk1bOqiGh6/f5hkYo95T7nbkMZ3fkRFVsKmCOD5ZHGTyExBD+kg6h8iLnX
	gPW70DCyY4FBrT7jkOdg1J941jpqYgjLNhcsJ8Z9V3IbWDYECH4wff1kfRmk0nh9u3Rljo6FK0c
	MVDpVfBjYI20mb4Bl3e6hEeBk46rwrgTDxe9VEt16MrmIK2ubqZOxLgO+sFyludPKjAInGdLivD
	iHyOS4GUstqsWIVU1J3qpYIoxstyTj01mo2HNBuzwTqj1Y6M8DMFgb3ZxoiVLO39N0aue4khMtt
	jtvtgwfNLWYrFSHqzgPpRSwGtACoaJH/OYq4NFlVisHI7OWxF/RNVQs3ikyMI9QdRnNH2hmNz7z
	MIM4EO/cTsnZYQFrRUIS4zn4WIIG8QTvnTprjV0Ci2VQH5ZcUvpa/8QF9uqmCbUlM+djFG99hgB
	dV2X+RUyR65jL6v57L5DpJ16ZwK+YZXlF/UNpbO2gsR5tnt47WUqLUiwyWbtdSdy6tZ/QTiGv2f
	NPqy2GU1qr50sKTNvnswLhW8R8MtXGYfSM4clUJJjj0go8Z6ODhUnV+8AsrUAzzNTxq15USjOwn
	VnSvxg8UDVdBiJ+Ky22pzwXM2GBP1YWUerAxcaQq2XquBr0=
X-Received: by 2002:a17:907:e4ce:b0:c55:5ed1:4583 with SMTP id a640c23a62f3a-c56915cdd45mr81754066b.7.1797458742471;
        Wed, 16 Dec 2026 14:05:42 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm2161545a12.17.2026.12.16.14.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:42 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v3 1/4] dt-bindings: net: dsa: brcm,b53: Add reset-gpios
Date: Wed, 16 Dec 2026 23:05:33 +0100
Message-ID: <20261216220536.320251-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220536.320251-1-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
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

Some boards wire the switch reset to a SoC GPIO, for example the
BCM53134 on ASUS RT-AX56U. Allow to describe it.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
index fbab3a1a8d3e..4526c7e5bdca 100644
--- a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
@@ -72,6 +72,10 @@ properties:
       which contains phy control registers
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  reset-gpios:
+    description: GPIO to reset the switch
+    maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.56.1

