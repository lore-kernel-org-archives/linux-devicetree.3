Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467403;
	b=EX3XkqLEj0vLud6Ug1SigFG79Dhqfc6q6nuX2U49kOXVdo+lQrD4rnZMrAZj5Dq0PtrY
	 rfH/ENCMf2c3B0DsJhbHU5ffU/9562Zys5iixl8salgqsG4j+JBcIjq4BVNcA5izVn1vq
	 JkXV/Me1dkuD529WaUcT0VrLUo85mrd+8DpcAh9TiNh+Efvy+D+aJb8ghOn759fo1DAdA
	 IVft7pt6FuQnfMdyWJyrgmIdB5Yt5xmkY47xWo3L/jJPkXdmBjb2iQ889VgvgSbZzr5+K
	 PjFh5Nl3CufVNWovlTP4VYvRiQaeyWBxzaZ/BmdhvX+Kta9Q94TgY38P8uGrQLm04+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
	b=D4omBEWZcn0a/l3f80KeOqGzApSb0Y/UkoGiy6n/pulWNt8lG0txdLzZA5dHUZJWBIEl
	 XDDncZ/gR00cG65j3QbRxXLzuvWlF2OTVh2o/WsZey0ykik+9RS28BBkJPtIasnsF5kHg
	 Ul/RpQr9OBGXSE/KPEph++ltjeirN+/sN5EKTOLJdKhAy/h273G8wnOhqKsYsKIIyahZ7
	 NNXbJ2aJm8/4UVYZUn5m3KGf5t7H4VTzlGahyKWDlGa/NSnDs9MGfYZkc6mPf9sp/Rkr3
	 Gy0ZQFaZ2+c+F37EkjIDu4AiQUobQ3ARPHEken7u6E4m2hhLH4746D+GIqcFSdFrQaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWkDVCC;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F6E606A32A
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F6E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWkDVCC
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd81927addso1680555e9.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797467401; x=1798072201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
        b=RnWkDVCCLkR9Q10KUbB8HwW/SbSHeq5/ev5ZTUTnvwpcQAz+iI9+enCLJHvYzokMKJ
         a57Q8sW/zZ9LucCsNkv/8k+Ur+oD5LeZf1zrpVKOLMR4eCgzZMUdKPaUzRe/y9llIrBO
         kT//4wOlQmcw/nhos7rpS7x+VqkUlBAXQqX582aUiB7WlWpw/0LYp6jZxzfT0b8lzmOQ
         J7ft5TnHLmparfV2LTIZAT6LCWD7u3ncmSaJAT+dofXt4wuTLmO/+IEVryn4eZ0Jlp9l
         kzQiH7viPyr6s+11Z6Hle4sy+cDgYcP/RGfo0+msJJvrOnmKOUXARIeviPCOu7ijNCzb
         YQ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467401; x=1798072201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
        b=Uopz0Z7hxrW/zjzd8sUB1ZI5NchklgnfaZmsgeWgPtFUzSfezzA5I9ro4Pxw2UQixV
         SxJTYXb8ckiDgzadPfF32I7HB6S0sFRGzykmXLs5dpZ0G6nErdINlVm2wLVJR/07GPgR
         Abvhgvyn4VsgsvDaqb6GTSR7Nbmkd8lry72nU816t0yf6F5/spIOoWSForNTDESPepWe
         qXmQkcQmxiC+RbDrZl/3kQBNbgZ9Bn0H4vLiOjZJF+8TBiVrOy0K63cOX8nczEqL+sYg
         Mv0p2U77ZuNV+5kM4mkO/biKP2qUWzaMmwY755P6wxPzHKniRyVMOdwSI9LCrH0MS0iw
         T7hw==
X-Forwarded-Encrypted: i=1; AL+hErHFZVqK+aECC+wtt8dlKVAlPZTk+Nizd78gzUSjYjGXFC+z9n/zvPTgahhiG7ZK+sjvsYDhhhFUUO3D@vger.kernel.org
X-Gm-Message-State: AB4q+uFzDxTcMqPsUrxLNRcKSKTILMPQ5PSr12y/slsSF4eOtPdTVLhD
	jcvGGD8IK7Yx9v0w58x8jCNBiw4o7dQI6mS0vtL7RT2ZNkBnmVKRgkNa
X-Gm-Gg: AZFdTZdR8DR02OcdnhoB1c6khRHn9IEPLcvvsNUB1jdZgqasQZyUbolVeLkXXRNFWri
	LnoC8OZH84zBnHOgmOTnhqwkgPM2OpFzQwEEhim2s86EyD32Fi0/3dIhqIskAofrC4cNbPPEXt2
	1kzyUDFK4By5/RpCL2GVabvKeULweivcejicoJ/XSN13spMOxZUSDx8NDBthHbo0KLgHsytt2r8
	dY9FAbTDpKUWBtCM/c2zvUPuvNKTzoLEGp/96Ewt9xvsBQvztubLBkLYcKHBwFVIgfnkKBOytpL
	QMJZp5dA+tpl5LINuoVMdIiFKDPcxEts0lR2rx++E7cb73/+q9BpIhWkdjYS3xeTdCSZrtDuKzx
	DNkaZFbVPs51FZ16bPaGkiUZUO+vKrKQ6/TZhprRmM7LH1cSqKAwIQ7V89oCFcY8a8ifH/DSzU5
	NpjQrPR0ag68RvbERVJo3PB3/xCuEeqc0UVOQaXchMfRipxmI/9xe1Ppp9CTVbNy89YDQYAFHZv
	6UlCOumnJObmPIpHvT8VkadQSFRhaovSSFM/SHLfctgtGjQcvXaH8RgYD0+o6MF4jMPVTmZUqNU
	1de3ypSI2A+pQghkiL/LySQWKr84sUat9wMI+z7Yjqy/6abxEYLzk5Uk/fdoD9GwyfGWsCqvcFv
	yTvoIHrF+6NGiVK+wwzMQMX3ZdgIXs52znX4zbzDJPhvgoFnI4AlG541O
X-Received: by 2002:a05:600c:4f4d:b0:4bd:9129:6750 with SMTP id 5b1f17b1804b1-4bd9e0dbf05mr2570655e9.23.1797467401494;
        Wed, 16 Dec 2026 16:30:01 -0800 (PST)
Received: from DavidArch.internal (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm234991625e9.4.2026.12.16.16.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:30:01 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Virag <virag.david003@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v5] dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support
Date: Thu, 17 Dec 2026 01:29:41 +0100
Message-ID: <20261217002944.2283070-1-virag.david003@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse the
existing Exynos glue layer. It is also compatible with the Exynos850
variant. Document Exynos7885 compatible.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
This patch is split from a set consisting of DWC3, PHY, and DT patches
to support USB on the Exynos7885 SoC [1].

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

Changes in v2:
 - Use samsung,exynos850-dwusb3 fallback compatible

Changes in v3:
 - Use an enum with the exynos990 entry to keep the exynos850-compatible
   entries together and keep code clean.

Changes in v4:
 - Split DWC3 patch out of the set
 - Add Reviewed-by tag

Changes in v5:
 - Fix the accidental reversion of v3 change

 Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
index 8af0143c3e47..25536859e5dd 100644
--- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
@@ -25,7 +25,9 @@ properties:
           - const: samsung,exynos8890-dwusb3
           - const: samsung,exynos7-dwusb3
       - items:
-          - const: samsung,exynos990-dwusb3
+          - enum:
+              - samsung,exynos7885-dwusb3
+              - samsung,exynos990-dwusb3
           - const: samsung,exynos850-dwusb3
 
   '#address-cells':
-- 
2.56.1

