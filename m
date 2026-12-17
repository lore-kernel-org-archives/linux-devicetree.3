Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511859;
	b=xHxHmg0MbKkORju9L8hGY/Ae5cMktQd8NG1EBEAe2NP9XmKqKMg+K8V2a6lzqwz0apFM
	 4Jt8T1O5eG2wsYHh47eUiGmsbV8jiUgFIazc+CWWLajZdmLHPFUVWABdzXGa77fqyrmAy
	 w4yhuTl7RoI5nBsYdi1CxqWvBnjwQXIMLsZ8FpQq2MvUwqd8gW3LHUrDDil/n9H07QikN
	 DPJD35cHkWIM4RHajZbmttSWqqSgimj7yymic+QzzQC/hM2C6MYHoOgtY9voPbHY6AOhV
	 ZzXMQBjnUzz2HGtMfY15fuBXlRtH2fUWYcr3Xwmk4NxwZJeaQQpBh5qtO5DnAXT6eBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IABlWUvDQvSpTHJJdJLzTIl9HD82GtgwXvsDiQ6AQvQ=;
	b=0oXRZSwoqvSiD1DWRxaTfssm0FqY4JwXnQZVdWdQl9md+utYahW2y1hAChkya0iK8kwB
	 tVNNPci++jcZxq2SjO6wTSzMIq1SJJwdu+RXlEUSvF2i58jJo59/OUCxWP8QBQNoTZQEt
	 FnufiN0g+6J/Yc/2wwo0GlONcwgEK1OBdG+ifXoOo+Rk4dpxL2A2r9l3sxzzSszVrSFzB
	 uadq2PIlxWjoQipSb15DfGErHaXvR8xQwNitIERMKFb2JGm/bMjnqYnW1c6JgtK6Zbe7o
	 N5BphGsPl/rHczD26qls0D2LguEOOdns2qcwD6vbGFjUIXYidp2WiJGVeXbqrIii1Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDPK0YZ8;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B44606A681
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B44606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDPK0YZ8
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a358881793so464066f8f.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511857; x=1798116657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IABlWUvDQvSpTHJJdJLzTIl9HD82GtgwXvsDiQ6AQvQ=;
        b=CDPK0YZ8H0Tge4GL1mzlAi23axIs08jZ4bzHdOtJUFNU7w0seic2vX7rviLVDIRxa0
         xFYH7iVb8PBYGvUhyZ/IpiZzZxphX8IckGGhLpNj7sqfK6qTeMTsNvppzJ/DHQz3myyy
         22j1QdnCRO85bU8iLaM5YK1WVV7OcAp9YscDDDFrEL/8TWn8DDQ5J8rmi5id7/7y4LvX
         lDvSJ3w7v98HsFRd/neLZSxMzzrZyb9sP4H61osXK+jRZ566VTpBj8cwtSMVQWeoK82H
         pHAL16vCsZJodT4/P2iKeRG2pUelCpk99oFCooAUV4ry94vJ6j8TrLz1ho00mJcanycl
         yBCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511857; x=1798116657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IABlWUvDQvSpTHJJdJLzTIl9HD82GtgwXvsDiQ6AQvQ=;
        b=oMvZRpDkW7GESk8zZRiLxyObbflPk2xBB0tyeLKpcFtB+Y1wYz+1KH/X+yaeCzt9OU
         wojBxGjjP6vFLnXAk+xnr+e3Ud+KgL1HoJhaDKwEjzhmNyu1NUmyLph4PCOc9P5Kq6AM
         YvKlP5udbIJ5Nc5x3kPACL4kogqvBgE9hEOHKb10P/ztPeCq2P5Dw+SFa9UmoiFhNsiA
         zL5zCHX26fVRgFapehuHfpP2bsZdQOM79dZ7gpFIuHITQr1BNO+zCVH5YGd1Fk2swgV4
         BoQGF4uBOqTUj7ABbb6n46fBHtteZm7aPdSQaW3rwSpuOyP3dXG6SX7/TY/TuneqHfT2
         woYQ==
X-Forwarded-Encrypted: i=1; AL+hErGp5I7OBtVfI5Uyqb0WJnp6wefHewlwpnHIwr7SmyOcc0Gxh2KM/hnMwXiqh8BbBYnZFOnmmHJitCKr@vger.kernel.org
X-Gm-Message-State: AB4q+uFclvmMTiQeLFQ+Vma+HLOaPyuSeR6s+qdsh12en9NLoWtjR5c2
	XT5JI69TYjjUbzhLcoO3QzzD06NEkGhBDYpeL37bZ2EkcfFeKY48kGMz
X-Gm-Gg: AZFdTZcHRMpbcHDaX2GRi2HxdRMCmh58h1ITspe8JoZLdxqA4hUDI6umQZY3Rhz1Ng7
	wHNMrAfLeXowblzbFDI8mLeIC4R6TZsEZoUc2WcdpBNGtQDrfkGopVA0jyvgqbyn+pYiHIGaRPp
	+LMqeZAf61BSgg+vJy4zEJerPNqGWT/FKxqW1euzWYISfpWem7iXLiZZu5hYGbD+Dck36rZv7+k
	eSk/2hDRYV8QGLNxPRyGNAnleOCfF886uYQbb/bydGyGlf0/tyc/iRb5UaspG32Q+hquzXVVSwy
	CdoRWwms/gzz7k5R8+HlyysmBBKZqP2VzKbyMtcKsBtccH9lTzAyIyOCJfjFf218JnuM4+8rEGU
	FP7PZ9k+hp5J2BNqxxHv+hc+Aj3/GxVK2m2sWpDsOIHEA8XZGggjn2Vv9XSOUbi6pMYJJP7x99E
	XH0gqN8ZYHz97vAih4+tuDH5bD36gAZ/GRZCjq+pCC8wY9yIXZZ0N4no1/f39kd8iXx7CILRqdQ
	WaMgf6dRPLZrqGLSUhz7YXXOsrUQQ0/bWUoqEhCO4IqcjNc88wKNboLG4jU2blX3XxLvJigOFuW
	Bk3C18AsAUsJZS+MSamNCedGWVtOpcM/MT+mDEvlqxqGmCayPGrgLOVkPchbkUavjSe7OKH3OOA
	jOSMwRWE/Rkz+aT7tSUvJOZUMV0jpS+Mz2nNQX8dNxImduq5Qe/kVrkuQbRIRueX2JoOyxJQOUF
	C4aYpLfCNVx8k=
X-Received: by 2002:a5d:5d12:0:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4ec1da7db53mr3238692f8f.51.1797511857119;
        Thu, 17 Dec 2026 04:50:57 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:56 -0800 (PST)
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
Subject: [PATCH v7 03/19] dt-bindings: arm: fsl: Add Variscite i.MX6ULZ board variants
Date: Thu, 17 Dec 2026 13:49:59 +0100
Message-ID: <3e02fe723c9c88a6122e8c8a4bc95eb2fc2ac02f.1797508448.git.stefano.r@variscite.com>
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

Document VAR-SOM-6UL configurations on the Concerto and Symphony
carriers and DART-6UL configurations on VAR-6ULCustomBoard with
i.MX6ULZ.

The compatibles identify the SoM storage, wireless and audio options
followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - No changes.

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
index 6f3188726c68..f42f040ce584 100644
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

