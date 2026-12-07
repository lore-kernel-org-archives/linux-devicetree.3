Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667969;
	b=YRVMzFWICGpBkkoBK4x4QatnM9UJ4PSuIxchTHhRYkmgWK8pkSp+GP56Bg0aCW3U9paR
	 KezV7Jt50Ekle+Ha4w/G+wN2oWpsX6rSMludPCf4WWkOjkd52g5DmPOa6z4jMOej9oT6P
	 fGc6KsK6PSIzlSfrsxMeOZDQHSYZ/eMFqEfQEnNQyLee1k38X8uAEDVS4eDlgJpnOqBgX
	 w79UAjh3dDgLgkG0b4W2maH7fy0ZSYxCovDUpX8XeWITEUObv0FXwuRvo47vVoBMpHvzr
	 hQFZ2yiwfkOKoQ4vw2Pu+iaUsehp6NtC0zcwX9/of1CW9GhfZTQx8G0BTnmyVjy1AuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PnHqgX8K8uQ/DGbJ97JZEPbR+napb/0nX64A5JOBNeI=;
	b=cQbRbJshNDSURPrz9A+X3M31ttpindIwJERumtQp6m3uoaUEfnKICjeHCALi3R8YZnjT
	 KQUPbiN/ExzpryppdyO1Quh0sWAEWVMR6Zr6NUzYm//v9YTi+D5jgvTdbvvJlc/SOVyPD
	 CqB29fGVHj9C9ptLC9HPSnrNmVJm5Cx1KNhFsyrLHfyhGEvqlV60D0LSeJMP70wclUG/Q
	 XKul1t4tZ1WQGv9mmVmcE6NGgp6EUIiGv70L6lh1b/TQNLF5v87fAdQMuQBBN+JHp84gk
	 8PRaPuE7D4iWo05WgaH9YrfMK+xBZBEl67eZRi9q/DBfp6Wvc8+3Mj5UAORDA3xMpaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x2u/qib9";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1424606A697
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1424606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2u/qib9
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2045274f8f.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667964; x=1797272764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PnHqgX8K8uQ/DGbJ97JZEPbR+napb/0nX64A5JOBNeI=;
        b=x2u/qib9MilSc9NW7t1uY8aytDifHeXet0VffpvnrnhLpcSW4/8VbQkek9ndVeegAB
         GHhUrBk89cdWX39SQHi8Q0lQYjWjUzasF5YNGH7VpAUCA3ZY4IaLKKaSoyGuXZEzmEcW
         NMiqj4rn3IvQudKc5Er1UscnoMGto1SkdKF4QJgYCr+37egJGzM78UoXVhjTa3l5o8iv
         ooQdknt4EexLUtRu8LmqWQJUhBble2iZwk218k01Q+908nADn8DL0B0ulZdh8dFOkEgE
         xDtBbVWM27G/ysZEeRTHip4UiRrTj91TnSPIThFm74cqWZEo/r0vEzHmUb3osLsg5b+T
         Kh0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667964; x=1797272764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PnHqgX8K8uQ/DGbJ97JZEPbR+napb/0nX64A5JOBNeI=;
        b=Qf/rFqRP79x0msVbT0l3KoAk7GvgatTORYsSJ75tTbzy1OzHCaqcJuGp0Vxr7UYDEv
         uc1wVVKxMSZ343dUNDDJOLyi5XYhsuG7PGykqR/XEaIKntqmZb9Kae1E2R+PThkIgAJY
         /E7L2Bi6d94TwDNUsxhg/yp8cZ2pN1jBX4WmDSPVJ5eBRM65FXTItFbi4bmuRojqLCFl
         lcqDrDHlYPXC2PnNWJhS4D+quVC4SvoodyRc4NrQVu1Rz9E8q7EjPrWXE/rg4hVPZAVy
         AHwzaqfTv2sP4vv8EgEVGeudL0MFgtr8ti/FHcO6cHsP+nega7cg7UTfWBr1i2uHPE4R
         h6rA==
X-Forwarded-Encrypted: i=1; AL+hErEacw0guiyWkxAaaByypIVPzfyItJSRGiGYAhzJBTT5GsmNbZYrHX5s+QE/U3D3HEvkn5SoJmiqHC3J@vger.kernel.org
X-Gm-Message-State: AB4q+uFHww5uLT62z2JA/wsFmtnDUF2k/YHAcNA8B0M1+DVAYOJFURbd
	PqQR5hcceLagqoYi+P3Baokvfi2bqxnQ6EQHIZJ7kAciAkxuj64X2CZi
X-Gm-Gg: AZFdTZe5N62rqenNBdmHYjhJC4nqwWEHTo+9d2lIAIIjyjABBc5DXLJSTx9mngg6/po
	gmQHofH2F6Vr+KPf2uQ5ewug1Q3NKXBH96NxHnOzILiSrCwBzmpkvEebnAdjkfs5/daIoLnqE4z
	0Li8Cfu5pmeB2fanTAlcklnkx8G7FYzX+1v2DaafGv2p1xOn8Z2re+a6CjMjNOAepGxJSM+Lkyz
	qdzar7Jhs0SgHPRWWomssBs5PtDBNVBRUADbkvaGoXe2D4hk4mJ20IcgR/R6Fb+WebYXJhODZER
	YNUyG0OqyNl+NLgilcvIjxuDdyMDlq5rEo38TByE3h5rNgxkt2D7b87RgU8IIprSpW5xKsgEhJM
	sPHtc+fvlSacieBWBShTCEL879f3cUkiyXmPdUesgd2vYIvFYe+Kx2Kg2e8mfYeFdIf37i4Bj64
	cCuzSObWGua7YGxRPVGNWIC5uzjaHuMs/a83bO8/7XShC9bucnSRw2uS2yIGSwb9WwZvo3V7eiy
	3GCjBvSSfvnd9qEy8Apqce0M6Pi9KxBCTaqcm3quooSNKoZfZi06Vt244wtYvN7MjQ1+/23/G7J
	xMqUKB9h8NqkBHOazvOqVDOZIS8e7cDn462ROv3pnav2VwMWoio3J4ok7uC2MaZV6r0aqMRFsI7
	lAIMrjFwd/S9vVwmzP1RxnbHDWYoH5Er1V+U8jwaaDSDLGAUI9OdvC8E=
X-Received: by 2002:a05:6000:18a4:b0:498:bc2a:8f31 with SMTP id ffacd0b85a97d-4d1e9b20868mr23059982f8f.19.1796667964177;
        Mon, 07 Dec 2026 10:26:04 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:03 -0800 (PST)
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
Subject: [PATCH v6 02/13] dt-bindings: arm: fsl: Add Variscite i.MX6ULL board variants
Date: Mon,  7 Dec 2026 19:25:45 +0100
Message-ID: <1bd4a9d500af8dd169bfb6258039fcdea66d996c.1796660600.git.stefano.r@variscite.com>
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
index 6683116c9402..526e45ceaf5f 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -837,9 +837,46 @@ properties:
           - const: phytec,imx6ull-pcl063        # PHYTEC phyCORE-i.MX 6ULL
           - const: fsl,imx6ull
 
+      - description: i.MX6ULL Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ull
+          - const: fsl,imx6ull
+
       - description: i.MX6ULL Variscite VAR-SOM-6UL Boards
         items:
-          - const: variscite,mx6ullconcerto  # Variscite VAR-SOM-6UL dev kit board
+          - enum:
+              - variscite,mx6ullconcerto  # Variscite VAR-SOM-6UL dev kit board
+              - variscite,var-som-imx6ull-emmc-sd-card-concerto
+              - variscite,var-som-imx6ull-emmc-sd-card-symphony
+              - variscite,var-som-imx6ull-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ull-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ull-nand-sd-card-concerto
+              - variscite,var-som-imx6ull-nand-sd-card-symphony
+              - variscite,var-som-imx6ull-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ull-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ull-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ull-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ull-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ull-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ull-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ull-nand-wifi-iw61x-symphony
           - const: variscite,var-som-imx6ull # Variscite VAR-SOM-6UL SoM (6ULL variant)
           - const: fsl,imx6ull
 
-- 
2.47.3

