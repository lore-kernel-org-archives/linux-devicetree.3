Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511857;
	b=Npw5evBAlmZZvwpKYRPN12Wmmc+LFmjBL73uqJ5E49zId/7tnFxJ5gtAskApCSfHh0eE
	 vaxZLsKVl5OU0DjdQhSMBPKUDkGhWMR6kYxb1GQ4KQ+Rg3zGDj4PEDATahqMPQg+Prh/A
	 YC4J7Z1yonJNZ4Qr9Creta/bab/Q7CeUhP/OFBdaKYCIH+BlkCEwTj1wyywBgM+EIk0p5
	 BPsxQ4RtYMBveb/N0+zXRiz/y4pUxMAEBHg0DNP6ARtt+Xegm4CdyCpIilOesBvXrPdb8
	 lntmNalOEW3lm7Kx+b9T5Fnv04m7XLclH3zreFTRqbck136V4381C78cPBCpWGxXoOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=67MQNLiWp4KvcyW6bkvAH83JSChJkQDbTW87uolc65Q=;
	b=gHvGA1ZXZ/FYbSw4ZjnS4YYpCye0y1aLQWsKZP5a8AJBJCkAVwkuX7Nv9mCwLD3rsEyo
	 eF9DkBRjYr3ZnyRJBbMwYOIYzGetks2VLeL/9ZIk81RsA6kAyHpiG+zUP2oDNyeiZCQsw
	 l1Ur4zThNrQ1mEkF5qnNAqm6KAjZCsB8xTsGJlbM1RRNmTFZSKPvBwCT90prIahyqBVV0
	 jSMIJaLZlZfdYHEhR7JuPNUOGNfXU93otSC9Pm02neg3K4TSjFpBb2u5O5ZeSy5pbDpIc
	 JKoPhbxW5AZwW7Yo2jSi79AwcfVCwVkHm6lgBXhI/7wxlhmtvN+1OVLqf+3i/U/l5SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saTNNSGT;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C730606A33F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C730606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saTNNSGT
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so6005695e9.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511855; x=1798116655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67MQNLiWp4KvcyW6bkvAH83JSChJkQDbTW87uolc65Q=;
        b=saTNNSGTns9WQJIgXKCAjL1i8gRmH8mQM2IJDg+wEWrBOK9DWO1X3O/z3ESmyMAwIp
         Mk6pe4wmberyQtRE7DDY6L/A3qFCvXJqT351r8erEnzKbGXSmY9h3DVn7dJIGFgJSF3a
         CfL4dmOqGgOGNLPg73HeuWa2W4pww0b39aECX8RQNmHHLGHczyN8LoVR4Kl4U4x8YpzS
         rE6tgQDvF1PDnhTxq7nxYvt37p3QVxB0gzB2xA4XCY7Ob+65Z238CfH9rV2qMc6vfG3q
         6/osAvB13bs8LT/23cpsB8T5HagPYgV2BtS6D7H08K/EkSQTrEH+7hexjh2XpsPxNyae
         tSvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511855; x=1798116655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67MQNLiWp4KvcyW6bkvAH83JSChJkQDbTW87uolc65Q=;
        b=wz1VhTpxeoxOtmCGBjssZ/A539ju2p7+2cYwAIclND5slXNkoV52DLP5mdTNyf7Fj5
         LBZuGcTNWZRsKrHKZi9gwEnyvXuXxpMeZibO+1oI+5uC/sq96Sd+DTE/4io2rkTRDkzH
         mQZMQ++knKoet0hsIj5FlAGXVNQHcC8GDbD/yO8Uh8qM57KCZZMge6vtYY47mHJu0Y3Y
         AaxYGYfNqDrkvu4QLcP/uvt5A8IVnmTk+mjhlKw8LyKS/1A9WyH/Mxu1HLsMSRQRc1Rg
         tIUkICVoh/fyr74HZ4AW4927+/xmnjvbGmNvaHjZWTMK/XcuF+kHz1UAKvPQt/KwDzhJ
         KsCQ==
X-Forwarded-Encrypted: i=1; AL+hErFc5Grf4mGZy4u+n8+VOUkfY+Z2Dnb9Hk74DvS0iMwUpu4HL5WqeBJQjaP+JiX2qN8tSqK8B6jhxmId@vger.kernel.org
X-Gm-Message-State: AB4q+uGrZPu05duDAmazAHIJSWkUA+kprw3P6/MuWZccbPnHJSCl8GWk
	Za09UufOYgAEruTZcKMXjuD4dbzBkW0EsxpoM1KCMS+uupJRvnZ/ZgQ6
X-Gm-Gg: AZFdTZfcw3YPqwFMzOvQsae/KTRXFw29kCIHG+ykYm6GgzBwO3Rii5wN87oJExGPEiy
	A3N1VZT+JEA0SJh7bwkScn0g5YaP3mLo8jCipK6yRhCJ8MEIeDgvk/FLvkAaJJyd2TzzD8ZBzQo
	oTOj7sI8EDHy65UX/AAPNrdhHBI3SbmWsNQLvGXFIcRZgjK+5EHPPzHShVYdS/YYFKUj6E/n4ti
	wq4iAM7HgTJdoATdqvJjGgsV2X8qW5lB+X+7vZwvZxcs4iF9wH70NSGoB7t/k9C7mrKaQ6GBBSh
	ZYz+WNbAEko1CZyWkvdtcG84STisDHNozGnX49244V1zwho+vJ+mnq42HguU5sQv3VOQEsNc/Us
	svBxIiY8OVzySOysiOTdc76iCupiDrvxM+lSlYYfqaxpFPkpgppSlS8pipEO0XLXTgbhFRpfy4r
	/NWKzQ+pTd+2uHt7SUPGfBMB8rTyXFeqPQOIiV6gnPITb70sOh54wQ3o+bJLgF5T6Tyn4yY+nxg
	XFrqTtlQhXK1fdLHz4MRe9bkBy9U5qRS3HJatquBbXW5FxwzkGw/EEiQj/t01RJKhMYScuU1FZ3
	en1QwKY4cW0OXEAoY42PuvlkwjgsEWWggeD1G+6vis2okqrPdadzYdmoA6eunFtl2E2oC7DvZ1F
	tg0NcfUED+Qxz3QVnkGyaDaegg8CI6mOZwMroHFefYtkLiMrbaJ6rWCy6dgAfm99+/vVWAGDGi8
	kESrdYem5Rr/8mY+5Sznw6cveGO8FyS651
X-Received: by 2002:a05:600c:3509:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd9e0cea12mr32785465e9.20.1797511855380;
        Thu, 17 Dec 2026 04:50:55 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:54 -0800 (PST)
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
Subject: [PATCH v7 02/19] dt-bindings: arm: fsl: Add Variscite i.MX6ULL board variants
Date: Thu, 17 Dec 2026 13:49:58 +0100
Message-ID: <4915ef0e2d4ab47ab68563481013fa99e3549d51.1797508448.git.stefano.r@variscite.com>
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
index 5ffda38d7dee..6f3188726c68 100644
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

