Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667965;
	b=Iqsvf0HC8+dn6NcdO0YU3eh/ZiCPwTfjKNyGakLNrsocfd8VKyZDLEE50+YG3ZfA0/dT
	 YY0a4Nr8+5srH35H4Hso2isQpu3v7Vv33uRb5ypYWnN3kPORPKi6s/LXTFEcU11OOWQ9E
	 O6Z0O7hu+CPpP5zRHkVAtT8NpUF0fhyHdlX6C7TlxIlFfba9xzHTTSSFA6yf3pGeOnQs7
	 H1tGimHKubuUrFf3NdD/U4y9T8XOoN8JaOq8nsv96Bn03OxUh+90SjbHkYOErBkKsRSsH
	 BPaoHTufgDq60nWfwUyWeZDRVpL8XEdJQWnzh6zdQ1A+ZOets0FNfnC6cZiWxD+XZyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kG9UU2qJzV39ggM409zr40OuIDU7fgxO8sjfxbrE4Lk=;
	b=GH25zWIKGT+HNnh7xiseWPnHjPMIFwcvTW0bMkKFInCN4HUhJVsJwP2waTPwA+AfKzdh
	 oTzspZSNbxNXBMTCzWoC6w1dMxzh91IevdgjljavVDFQrGzhjTrcHORwpDxCBd+yk+BKQ
	 QZihUtS2QI4u/0qzsxYQvWd1NLkiCNqM0nvbWqxzdLopJG9Ckh5ED0GTPzemMAdQAKZeV
	 M1gRZ0i08EUAhBjn+TpPuPbEapt5Z7kEXKmAE7r5kkEnusjJe5dpTyFpXLX7Ahf4TH25C
	 Llc86pmDR0fV2PMe+yzhxrT7HpLC0Ek7KcrnDb1uUxIL211ujBqVkMY6zcy1Oq5huAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Juc4jdVX;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25ECD606A686
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25ECD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Juc4jdVX
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c84abcb549so3084111f8f.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667963; x=1797272763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kG9UU2qJzV39ggM409zr40OuIDU7fgxO8sjfxbrE4Lk=;
        b=Juc4jdVX9Q6iTZMrzVkmVO/qw3PNPly1L5vO+U9qJ0b3Zmp8XXrT3mgOSXnmyetaQV
         ORyNPGmHHs+TP1xEuo4Tats3JOW39lRZme/G/zRskNvNOpk+p9M++FQNEEF9aAn9Epnp
         r/BHHkM3KtVVuTtV2MsTx09TIUmJjg9m62BoI/daB88gcLpEdpd4Rmjs0k0YSUwSksCe
         2uLmUKtj7E4SrpUlBoIpWEcPXsiMR6xoybJ3uGBks5DzW3kYjvEXlbIpI/k4o/xT74OS
         CetfkUuEXeRe+dovivUjy47cTjfEv9iYsePUejwb/eXFZw/Hw3epdmE7HR5rid70WriO
         636w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667963; x=1797272763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kG9UU2qJzV39ggM409zr40OuIDU7fgxO8sjfxbrE4Lk=;
        b=f40s09qvpBO2yCB+X0DwrZKvx+C1/ghxXoLHtdSF5ukDR0chEtfKeWjHC+s2IiwpuU
         vzPHmmhXTglLiJXjZ9rc2a4TbX+zOHF6sF7VywA59BVrqHHfmUH3BmeyYdFvhgG/TQcT
         +LgEruUmwvj11CiAaKAMFuBNU30QNglbvW/xDpZM16HBIAxx5viJxOUgYAlAW45h/yLA
         i8PBmYl6Voy0vT+zft9B3KGW17PX22t/mJ1EYEAmEf1aZQGD3oEI3Ulg+Yy85DLQe+B4
         X92URsLMvl0vY7o7AOZy0PPXfoF/eCMr7DTj+oMd4bmirVOGc3ooaVR8IQkd9Rm9KvFQ
         4cYw==
X-Forwarded-Encrypted: i=1; AL+hErHD1oLXfy0WtgxG47SOVaCJDMVn6UBZ9QqzWk34tg1UPUcA7i9oXU5MearlPegXKR8Imq9xHIuFukYX@vger.kernel.org
X-Gm-Message-State: AB4q+uEpQfODUFpkezU4GNmh++mZlklcQNsJE4j6iGHfSQ80lvFk4isH
	xbUrY/Mi9p0uDaRRl+cbFI4JP+gSkq6gfYcROQHvRsQlL6FqOw0xn9H9
X-Gm-Gg: AZFdTZf5CHRgZb5AySRNDciJAEUhASyoztIoLIUyQOPM5R2LTUF5huKSQuWZ1b3PMfy
	MEuoEeu+A5hNcDPwf3D/ZlT9yKcf7Xd79/gML6dcdsKUDXH0ic4FuVjpsJT0ZUjDd5ksM+MFxLi
	boFPLEjECgH+OuorsMGGiZEaZ1hhEeEeVKT67yzylqIt5VsOP/qbEUE0sH45udf8IFzdFCuP/CX
	f4seYJj6cRxFN0riUdsgA26tZKvDYm2sFlo6mmDEHuZ0rGqrNYWMR/BsiwcAT3CWVlS+tM7Vvgl
	kYWBHc+IbJsOBNwJaEH093sTbFneT6/znYA36fjEWMcBZMu1VWdAnCo/LsbWn79RYj85/jK9z+r
	7iiZP7cLCMnET4XkDqqmHnUAb35q1BpieBXHer15jjCL5x0WkOoL8Xd14pFzFZ1KbFxrtz+EBsi
	XeTqu6DwvGxKt+axnj2YUq/1/2XU0qKZGx51g+SHqaRaZczekEgPEyJjxwZDdZtZOrjexlcPabs
	w+/b7h+ZBhdOSBy4Uk4VjOKARRSZ4UvgvHdSFlM7uuaK6nrdfjhLkX6rIeVyBrSYlCHWqypQdri
	md08Ua3oIL3qxfWEjPMoRSsUKUD9/fTuhwBveUNfjsmqOP6rimsYxZpCMrhNtlfwhaEKiZaMqfy
	giy0ntxnh36ImC+mulP+6cfJSPo8lnN2v02iediKjonLZyRtjJ8bm/hg=
X-Received: by 2002:a5d:5f93:0:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4d1e9562c24mr24193431f8f.27.1796667962529;
        Mon, 07 Dec 2026 10:26:02 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:02 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 01/13] dt-bindings: arm: fsl: Add Variscite i.MX6UL board variants
Date: Mon,  7 Dec 2026 19:25:44 +0100
Message-ID: <44d5042ddbb7fe51697c76aa21406d5a4af67309.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

Document new VAR-SOM-6UL configurations on the already supported
Concerto carrier while retaining its legacy compatible. Add
VAR-SOM-6UL variants on Symphony and DART-6UL variants on
VAR-6ULCustomBoard.

The new compatibles identify the SoM storage, wireless and audio
options followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - 

v4->v5:
 - Collect Krzysztof Kozlowski's Reviewed-by; no binding changes.

v3->v4:
 - Split the board binding by SoC, extend the existing VAR-SOM-6UL
   entry with new Concerto and Symphony variants, and add DART-6UL.
 - Drop the redundant -board suffix from the new carrier compatibles
   and use sorted items/enum lists.

 .../devicetree/bindings/arm/fsl.yaml          | 39 ++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index 041067c6a0bb..6683116c9402 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -691,9 +691,46 @@ properties:
           - const: phytec,imx6ul-pcl063   # PHYTEC phyCORE-i.MX 6UL
           - const: fsl,imx6ul
 
+      - description: i.MX6UL Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ul-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ul
+          - const: fsl,imx6ul
+
       - description: i.MX6UL Variscite VAR-SOM-6UL Boards
         items:
-          - const: variscite,mx6ulconcerto
+          - enum:
+              - variscite,mx6ulconcerto
+              - variscite,var-som-imx6ul-emmc-sd-card-concerto
+              - variscite,var-som-imx6ul-emmc-sd-card-symphony
+              - variscite,var-som-imx6ul-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ul-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ul-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ul-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ul-nand-sd-card-concerto
+              - variscite,var-som-imx6ul-nand-sd-card-symphony
+              - variscite,var-som-imx6ul-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ul-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ul-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ul-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ul-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ul-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ul-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ul-nand-wifi-iw61x-symphony
           - const: variscite,var-som-imx6ul
           - const: fsl,imx6ul
 
-- 
2.47.3

