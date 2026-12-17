Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511855;
	b=ro0eFMf5LDZi227MLNx5vQzrHeipuy3rIjoBrnVdyWGDGF754yJLA+9n1diigcY85JaF
	 1tMtXxnabuQnCd5cJ1gsUXBfD2/KOSS6XBLh2YGFedXzfsmHhC/wjgJlSPPsjCY8NWQGN
	 CWUSU6NRfKaOafOTRS9A46kZyy2Vhsrk1APvrMH0csBz1TwCqkGMV7RFEYaHqUNpx6cC3
	 oA/ikdsJ3cKlUHMNMIQ900EYCFyP0jRC7J+8JJlYFtWLo98FOc+sXC3ACUH5VLoejhfKD
	 j3VjX/puZouUp5+DOyGjECbHEh3jXyWLmbfXZw1UyF1EaKXATUcPNL1XxUaKhSqlhXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FmOWWoEPPebde2oiE81/4cABrxFvUjwQe/fCqsy0t2k=;
	b=UTtsqR2Y2a/0rgzgIYVcs13p3EF+HQmtPm2Gq27ZeU2usoP6N6cy8WJ7wx5ZNP6BoBZL
	 0TP4GLkj7RZ5SBz0eZGvLoX/UzUkPsFFfpR6VvwS7Y3LZ+4PGH2Vxa5IVaA3ub12Pox/7
	 6nyZKWth8DqoVBge9vVY+S347LXqKQ0nGpcp8nu5GAY8Le7qWw7ovrN96N4gUW9loTSdB
	 OG4widm628eiTYq1PnwZJ3Xt2jrSEjBw5RRC5G3XYqcVNtItmjIVQOqBVQaLEt74JomFz
	 qyXS1K8qrpacXXDDl8LD9sWn2xl2Ced1sgBSY2rXcgSb/3UhC2MrGOSMGySd4Xg3UqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHNrN09g;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C266606A332
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C266606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHNrN09g
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec11376809so372241f8f.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511854; x=1798116654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FmOWWoEPPebde2oiE81/4cABrxFvUjwQe/fCqsy0t2k=;
        b=jHNrN09ghyZlQUfJ3z7uROM5FAZWzVUM+dNjWChJHSpRqlIgUcBH6eY0kkny+U/EPL
         RFFBpdCGd9KHrl4W1qebcU9p9Dg/6JJb6SYDK56TQy7UN3qadiwxkw+wNVRjRaCeiCnw
         pjwNGxcXU+WfmvRrJ3X11iVq95gZKxb6leVyY91zLIHtWH5jKmh6QqDsSwsTjdtPu9XE
         n+9c9cQdclLMp5ogGTFNJXd44aWMT7O57MM68S0fnrrpoKpN3KK5/ynfK/RcMBWTzYlv
         yiVbQcJ8rF1xXcy4x/N+ir69U1ytaf3dfX2lNqsAAbICHbo8i3caQ15SK1oL2nQLBzFE
         fTfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511854; x=1798116654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FmOWWoEPPebde2oiE81/4cABrxFvUjwQe/fCqsy0t2k=;
        b=M6FB59O6GthVEz84nOG+gFpLDdh8+i2jVMP4eliqkTqdi2LiW/gI6eeGkFnZldxQwj
         j/zAfEX27QGxBukCPCAGZNdabi7Oxu8ASD/dc8OmTC8PW40x4ZCOQBM6UeNn8RnYZ621
         BFbW3ZWBYlzXCTRZ8MdVcw68bBT3X/d172UBNolbDPW94nSvW0auKkE2VB6fUQ56hpZ7
         4kkw/a1RfC0dkRCoEVrITZgyvAD9f98BJJZ6GkqLHlNCGRQ+8WAntvEv+wWIG/YxujDg
         6m+kyL+C9+tbD5oinnXv3qqlczZPkTS6gi7lF5v1sJnagKkOGqwC/D+KplLFk+hBGG/m
         ytTw==
X-Forwarded-Encrypted: i=1; AL+hErFCjrc8cXFKEpW3WcxGgslpKlT5iEOTgP0t5LF3o/dSVkid7VkI5RJydu3q1ggYgtEwomEZ5C+ZD5z+@vger.kernel.org
X-Gm-Message-State: AB4q+uE9YSsPfmHOEsH8tpnoR/b+jTVGgWjkRpKbzLfYKSVAahYTp8QI
	4zlRm3BVolTXFtaXGzBwRGAinP0cwBwQwvGioA2CuTQua/Yb1b1x2E6X
X-Gm-Gg: AZFdTZdth/WnRof5qxWw2/RAUPqX2G0Gj7Jf/RiIeek5Z3kSGh1D4sZw0OqsA6Kqvjj
	cRKa5kJbFzM30orKAyRqLwZFTl0y65JMiodiq3IGrAuzPtbCBAsq2VN7SbxxoqaTQgGmWobEmam
	dVhaCQJftP6Jc7nNCbwRM2/lUutp+QLRW31qT5SWJDHB3Uz3MSaZsAgYwdGbnhITb3hl/Sjf5i8
	EBQB1cS16G5ZjXEeKLblHYdHUIwOVb8ksJHh5k/Z7D0nYAP+SNkLTYGj1gXRwUMtZu2/ZuyxSzv
	jX06BHQy7F84P0hAyJAtPo1mzhQPzxxFU59KQUIfnSBPrHtA92vpfmJiloyvt47/EE7nNU5wS8y
	6Zf7hLIuc3w5BuC0v1EsGkzzjykTC5vJuCilL2HU7vX6T4MvTWeDXvW9t1PyPlcV5bUmU+JcKmF
	HRcbQYuxh4mNyMvNNxwZJcDW7ZED/KAZapXk1JvlPmSQXRl5UcbGpL/ffpO1Dno7oWzIgOqgHSo
	00rxAE06IuHtSOCoVxUq+zA/Tvw0eAArvPoKQ8wy1+1B+kdqiccgU36R2dEeFPixVO+Qrd6kPC1
	iFLN/KTRQs2fraoKiBHh7PZuvt8Iaf/AtHDU0qnLaTQzV8ibyN+++M06N3P6nJAjOxGjwoJIPhp
	wD7FgUP7PLAbytySeTHoZjHQco0FKaKvxfZs3BYfdJdZBcpj+Xw9FN5S/fV4dlwlFzTvhY/T6tn
	tVxvNhh6yaJnH2
X-Received: by 2002:a05:6000:220f:b0:48a:f404:695e with SMTP id ffacd0b85a97d-4ec1f76f553mr4002240f8f.50.1797511853726;
        Thu, 17 Dec 2026 04:50:53 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:53 -0800 (PST)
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
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v7 01/19] dt-bindings: arm: fsl: Add Variscite i.MX6UL board variants
Date: Thu, 17 Dec 2026 13:49:57 +0100
Message-ID: <41209b032eb52fed57718c4817e96baafaf709af.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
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
v6->v7:
 - No changes.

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
index ec0ef6d1f772..5ffda38d7dee 100644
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

