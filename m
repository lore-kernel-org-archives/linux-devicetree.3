Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911062;
	b=UoeH/l8iMrgRGCWyMKZS0aPwlTEQu7Crz1eQeklZRD1c6xsR4gBYjYBEaJXPITJU54tc
	 ihupO4Fkg3qkn85/OgZoFG+RV2JKk+Jyr44MsebX5jmHuTzH7JypIrGRQtim0rGILkftv
	 8pLlKqOVJYis62cipWcBIugAe4CtwADNPvJK2nrbZ8DmG41z52Wkr5RNakK8E27jQngq+
	 0lQ8tU0TXH+uKjoC2YCws0ReaQf8IUfhsGY9ZMUruz7gaEldof5jFnnKQQ5zW9bgAggyg
	 zmDNXXu5qoSdc+/iIRQoVGDX+f4YfuJVm//NqbSvrh/tX7sIVaUbb/kFeqiIW7HAQVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
	b=hjzy4By4xJVyE4NRbsVf04x9jM4Lzk4S4ID5pdbtEIidizBrrmvi2D7xZ49bLNgDNpZ6
	 SA3hireuyb3/U+gLhH57808Y0GthNoVc2mBYJ5AgpOBmlB5raUFmRguUDQaAlytbibc2W
	 KXmr9dzzUxyRCSA4wETosTT0QPRDBDZNBJ1JTafaY00q8kjeniDJ19jZcms3zqCh9PUm1
	 d2BRuOz2hqv68YWnQxn1efUuOiTg8I05rEUgBpUB9YEHAerrX7WCbyXB/DXi79yGXhMgL
	 jstTrPJkNWZxhSm5Q2csrCQD2LVWbBJlnxtgLU122GXQQ+TNdRMjSqLSbv2MbBsQYtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3RfQrDB;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF191606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 00:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF191606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3RfQrDB
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492690dd5daso7125579f8f.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 16:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911060; x=1796515860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=E3RfQrDBQ1XYAB+SKRhKSU4j5V2EdLmi1Ppht4X1/1UJOT4hARCMd7zXJEThR3Z0rP
         SR0DjYskOPiAUdcNIwXiZtgBwzduECITOw+HzhAJALvTUFx476Mfr/C/2oKDOrTCjIQk
         I0c/P7stAV4As7KBzi1dNCCO3Lo9QT5gE0Q+K9WfCiUtMKIl/zFBAvtNbLAk8HRr3Ifg
         eDUjxvOByahv3YcLm5dleRmurAP6rxFEYysLJUPaXdfxej5DkFnyQJJRsimYWYckjHQQ
         TRqJmCtIn6Gyzp5PH7H1nx4MGrVQNOH7nSd4ENO/eowgrO8liByGS1PUqG5KQs6Q+si4
         2FlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911060; x=1796515860;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=G0/wFMeV5bNkE5Tw8FqTRy36/3umHI9zP+suOj74kfnYfd75f9qR/f+Gxv+zcpsF4I
         TQwl96zIZXbvS2vkMzJ8HzfDRIZeIMy/O1fwkx2OZX78MVHB6gxDIIRFI8hduXez1WwW
         j69vSFKUFfGXsZSQBksBmjA1hdf62s6g/wNAOLGiBYjtppVP+r2a7b+P70AeQrYXm/sf
         0HFH733Q+ychc8h/zuZewxCj4jDMMplG5NdIglCz6ACpKlllaCzyGH7Sdf/pxjJy38P6
         45+Vis0QQxI3kqYVTvaGfKMSFHQVIcZFqbCejgfcSwhGg6a2f0Xj/b8IUbcU/kAPHT+j
         UY/g==
X-Forwarded-Encrypted: i=1; AL+hErEN0CpSy8da2dIaYsj+aQb0gDJXxDKaEUY4xfo9A3eU88j5qK8xZJXZw52erMmFaWwEONqfi37nmnc4@vger.kernel.org
X-Gm-Message-State: APuU4Z83WqLogyl+vBH8yqYmZ60oJ7MXRu+TpY3aAUNl+BNRG3PoXwFX
	1I02Dab3BbPNcvSw5PA0i3gq+RnHvYGmxNOrNjOyWS5UYjagBuur4Dgy
X-Gm-Gg: AZFdTZd0IG81E1AZtsgjZje30xCKOOoHK3BmMpe+gIp2EiT/ISZgLRA5ltRfpz1fW0d
	Qv/LavHs/A69h6Lktbi28fgzTJqDelGYoou1Yddpm8MJm5asumYZf1xi0qE18y12Xybvqeqzvlv
	mFvHgR8hA5GY0ycmUA0ZGwWgBuV9dAcjeIDi0hwvhgaaUWjousbc5uulV/tP9YCgDoCc7sYI5dD
	lNclo1JSoxczTHLN1N2qFlezHKHvBuvSobZ8iBRpRQIBmgPVzOQkosnfKq1pUV4zreI13w4Gf6G
	snELTAbpMNBnFRLrDP8jSijiHZyjF6aQxxRVj9suyFUWTp4XfP+VwC/9Hc/pSqaUMrp+TdI8ZW+
	qU6kHhEcX4M742LUha66mV4lRVe3TBov03zWlG0TxelrpgPugL8kd/G7PdhWMZqeDpREfO+h2lT
	bm3iF0RUWWUzRuXR3EdqzLgbf7EiMK/fs4IKS9femgSwd2Yq0BtCEgFbS+e5p/Cr3TgtC3mbA+d
	pD/vtyZcCjBMifYERxn1dPCMWtywu6Jy0sF4Xlv0gtQWnINzH+D6jkg6+tNEo6wuZza1w/FSsRg
	7Yb03tD8yntr4HreqgfSrxNZaz7TxaCcRNnu/ffdfHLelTMP5RG8CNW38L4O87ANmYYICqtHOQN
	EW6uVS8MWlr3xt49jAtPEJDU1qq/3jQfpVc/nj1Thfz/cmMZENBuuJM9WYBjKgMCU8xf1W2RKSY
	nhY57S
X-Received: by 2002:a05:600c:3511:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bb88828304mr610231205e9.34.1795911060047;
        Sat, 28 Nov 2026 16:11:00 -0800 (PST)
Received: from kali (adsl-94.46.190.7.tellas.gr. [46.190.7.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm874384555e9.12.2026.11.28.16.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:10:59 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: linuxppc-dev@lists.ozlabs.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk@kernel.org,
	conor+dt@kernel.org,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	maddy@linux.ibm.com,
	sashiko-bot@kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v10 1/2] dt-bindings: vendor-prefixes: Add WatchGuard Technologies, Inc.
Date: Sat, 28 Nov 2026 19:10:53 -0500
Message-ID: <20261129001054.1546828-1-lefteris.koutrakis@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the vendor prefix for WatchGuard Technologies, Inc.

Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..898bb9396454 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1891,6 +1891,8 @@ patternProperties:
     description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
   "^wand,.*":
     description: Wandbord (Technexion)
+  "^watchguard,.*":
+    description: WatchGuard Technologies, Inc.
   "^waveshare,.*":
     description: Waveshare Electronics
   "^wd,.*":
-- 
2.53.0

