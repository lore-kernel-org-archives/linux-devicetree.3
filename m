Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667972;
	b=mgGCA9b2Fmcn8GDITzKXZcHtnWzmNX0KW1xVm804kPWc6glThRbVfU53FXL4og67RDqu
	 Ozg7fBiIAPQs3iQxQ/5ddb7ohox9g7u19n1tftfOv+VkfX4gevCzf/XLJ5ZfTp/os3R4A
	 wZWB3a/ssJswIBDemloM0j/NquWBxsq2NvhcAS19feoVOdV6g+ltYvNQULokOSXjmcOfW
	 T2mNo1WBK5GgPquRO8/zum685ePh+l8cx3Tzp6zclO0IRM1f55IbW96KOlEpoO/rbuzQf
	 Zl+iQ4tNYQ46VtcDWciyuajFbnZRgWB/d6sAW0S8lw9oHCAZG3ct/KW0GNAwxBP71gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qZKfx/ecasK35BYmXBg09DA0Ip8tK+2OLXhLT51BQGY=;
	b=m71CnpbjmcDUjfu6t9mwCisK4QxAXpPDKbnHdDIt2YwU//x99oczzOYoXwmqT7wyNZo1
	 aAQ5TWgTtxXj/0/PyntIdr8letzR2PyAED7wbGpFBy89ZFXZJ16fQsuzNYuTy+4CkehTT
	 /JeGaeVMfI8lsrPL7KA2a4DMeCPPlbRKBS1plx0tECSaL7PIwgIZ1ywG5jtMFolosibxs
	 B4Zhi9QO7QtFRR9tnbGEXn6HJGAU7sc64F93XV5ikI3qUBfFcrF9lbX9w2aZhYgcelgCH
	 00k60uAKd8yqoQ9mMD8+g5TSP+i88GHJmGPDQE5pUn3MEIz/TBoj9Ojzpncc0XLGUuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9zz3s3N;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7793D606A6A1
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7793D606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9zz3s3N
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso978665e9.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667966; x=1797272766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qZKfx/ecasK35BYmXBg09DA0Ip8tK+2OLXhLT51BQGY=;
        b=U9zz3s3Np1smkxYui3bsyGsLOZ3ZtxYRnSPqYfM4BpekIWNKOKCgjcRaAoDzMVdei5
         Sv50vJLJ2zOiQm11RMGq3mOygCLAj78WrLiSEDS4CL1T1mhB/+HnrP2M4nBEs4q03vSJ
         IaLrjH/eD11dvEYGfB01CIe517iPOQ+6tgYSUNeWhfchJ57JVNiz86WqUdUzG1UxMbZV
         3VSqrpxLmnDiZz+2eunusgmnopNddZvDjMFfO1ghYS9+y4Q4YMtG5nI+vMhcO9XgOGOq
         E7InYt6+Pdy2DoEyFv2OTOd5GdNodYhaKIluMP+aFiFMILqdnlbDXx/IcFe+qn3+wZdI
         U+9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667966; x=1797272766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qZKfx/ecasK35BYmXBg09DA0Ip8tK+2OLXhLT51BQGY=;
        b=HTtyomWCUhbxV7t8Sv+d5WuMwWiBzXFZBKpH18a/N0ErEA3TBMIFMskVd6kmvo6/yh
         IVfQAqkKtq3Mq3DYIjFRgw4b9tYX3JChZrDVFsPTBRTRwBB3i/tkAyjGTEda2XMhynf+
         zfoSvBofqXehaj04KvFh/AHULyU8hFFGLTw3/sAZkdEBlxJe6amwKB5fMV6kHtF0miU1
         izqDhQnoSsPRiWct6Nd0QFz3vg41hndjZK1awvwI+SOmO2084VRd/0wC7d6dUASYqiM1
         e0Rsu66X7ORQcoYSDUEfSQ2zFijxFCbpt6tHR1Z2B1KQ/axiBFo1Cv5r90Qzoskqck6c
         0+Xg==
X-Forwarded-Encrypted: i=1; AL+hErHuA8TemwQkidPyxwbP3QTQYfT5Ux58kNiLZ8nE/CGNRh8Caj1szfSMawgtC94xKw9ZWFs9TFDduUIw@vger.kernel.org
X-Gm-Message-State: APuU4Z+dsmkHGtEiFWBdAsFEnqstbOnVAAoImqn9/57dUl9QCnRx+ser
	s0Hf5ukefzOmcMxo1iOnRAkuC+bjfflfSUH5GOOVmMxQSOmHVCWvODrs
X-Gm-Gg: AZFdTZf50JoFb9pQ5CDqKJnOIM1QqR1hQlfue5me7RpGw4oOXxmVHB8eS8fQ7xZ6/+e
	GBtYSzTMkDdnzl+EWou5VjZ2paIcZZeY4bZO3bYihFGnQbaWxC1C25Ql1PNlHFeseWMz3HXxnRw
	DjMpIGS+i7FXlgxW8cnWQ7lbpYFU3UgEBliMxNEAYuRXGuvQBW16mB7p74iF7Z32DZG9Tk2n9An
	ri/zbKhvJoarUU7ee48PRYsZMRFAF66JVcGAsbky52irlrk76nS2tcfGk7m5utH4qm/Hm0SfUwu
	/ZJzvFnV6JYcI25C6MhJtrzNNKiEaS0z/DyuDIPtomDQ0CK2CLxX0K8knXJ5cCibJkBxTAgTr5u
	TqiBcTuraHM5KwkFoazDY+KquymCfDFTasy0KFZ7uYt+i1KXvNz1oUghKyQqur801LjFrtz4Q7a
	STfo+0wvZcAiMyGejHkf+ziKY/C/wUWxNNKIFeBo62WXSBygeCxcnJt6DFQ3PB0l2llcTfxh5jw
	BnADwYptaAlitlrXhsrZUQcUB7/nW9yiwqRgFBas4qfrpeWXsNjBvKqojjL2JWVDO4lL8AIDUXQ
	PS5ROL9kBObTxyoa+qlLX4pmqqHCJ2ut+t+bxmWVNEulp/q2ShdRdF5c5d7U94+IabsBk9B/4cQ
	dbH0XEnd+eb9L3jqbW+4+A4T0+4pfDGy+W7i/kTnlcfYekZxeVBPncpg=
X-Received: by 2002:a05:600c:a010:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bc06ba0fbcmr7520975e9.4.1796667965796;
        Mon, 07 Dec 2026 10:26:05 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:05 -0800 (PST)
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
Subject: [PATCH v6 03/13] dt-bindings: arm: fsl: Add Variscite i.MX6ULZ board variants
Date: Mon,  7 Dec 2026 19:25:46 +0100
Message-ID: <63ce917fc3744ef3a7c60379d323ac241dea6acc.1796660600.git.stefano.r@variscite.com>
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

Document VAR-SOM-6UL configurations on the Concerto and Symphony
carriers and DART-6UL configurations on VAR-6ULCustomBoard with
i.MX6ULZ.

The compatibles identify the SoM storage, wireless and audio options
followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - Collect Krzysztof Kozlowski's Reviewed-by.

v4->v5:
 - Put fsl,imx6ulz before the fsl,imx6ull fallback in the new Variscite
   entries. Leave the existing EVK and BSH compatible order unchanged.

v3->v4:
 - Split the board binding by SoC and add separate VAR-SOM-6UL and
   DART-6UL entries for i.MX6ULZ.
 - Drop the redundant -board suffix from new Concerto and Symphony
   compatibles and use sorted items/enum lists.

 .../devicetree/bindings/arm/fsl.yaml          | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index 526e45ceaf5f..36ba1e71cd19 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -948,6 +948,50 @@ properties:
           - const: fsl,imx6ull # This seems odd. Should be last?
           - const: fsl,imx6ulz
 
+      - description: i.MX6ULZ Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ulz
+          - const: fsl,imx6ulz
+          - const: fsl,imx6ull
+
+      - description: i.MX6ULZ Variscite VAR-SOM-6UL board variants
+        items:
+          - enum:
+              - variscite,var-som-imx6ulz-emmc-sd-card-concerto
+              - variscite,var-som-imx6ulz-emmc-sd-card-symphony
+              - variscite,var-som-imx6ulz-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ulz-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ulz-nand-sd-card-concerto
+              - variscite,var-som-imx6ulz-nand-sd-card-symphony
+              - variscite,var-som-imx6ulz-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ulz-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-iw61x-symphony
+          - const: variscite,var-som-imx6ulz
+          - const: fsl,imx6ulz
+          - const: fsl,imx6ull
+
       - description: i.MX7S based Boards
         items:
           - enum:
-- 
2.47.3

