Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575816;
	b=uj5LBQOQXX/TTNiwon0z7zye0+xCfxj7Wo2xjpDLUiz+oewF3+ox0DpwjwEdVCjcTRd9
	 t479mthybdPLEcAwrqzpStJeDp4DLj6gaPLNSGRgYx8mfD8SUFbF2k5sRrh/Ch14iDt9E
	 lVBD+igE9BK2L2Iy9R3UN2R+BEduolQVC7po0kZBIzM5XEPdtg182qTRthFoFIM+e6rgk
	 TqPmMUL1B0iPIfyoTAJUzInvt19SbJKK3RvyLBij9RjH6kgS6dlPm+WrhJ+e25rspgAg6
	 CVxl+aYU71vBkoQtQLFRlKyTOVVYglgcJYpboHiCMOb6bd9g9Nah6M7KrLxH1opMyTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
	b=Vc2R43LTVP2gt3PbVYcFF3idm9uaFpZljzP7VFw1F2g4pwsQuDlIc9IoIWFTQ2rL6gRD
	 +v7tQQzi1YYFmY4YzEFBqLR2dtu+IiD5USGgPzqtHs34/4v7Kq1DWvEJW26CeeUf7Lzjv
	 C9ftf9oM/vxLd2ATF2UIhzZimsEJdgCqaQHDox/uhrs4ro38q+7ZSqxbxc3wWKyuGPIqD
	 jRcxvRcc+lEgAgMyd5DeSLWPOQM9WJ/LqNAQyy+zZu37hSjuOq85eGQsaN1YfvCij2ll3
	 lRPhHb46lUJ5F01PnTghoh+ny+Msk3yWzeWnIP1im+xXFkFygpyxV3qLelqxCO/Kglw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFYIEiHq;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17048606A6B3
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17048606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFYIEiHq
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5624511ebc5so22124901cf.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575815; x=1799180615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
        b=VFYIEiHqtQq53znwgU3hL3EzUV5D5u/RnOOI2p7KEEWFJ2fMzbVXjDuvQ3qweBSPdw
         8uUlUvvXWuJvTxag9AAWWAjBDQuf/EoRhMae0YxL6/fkRfzBZr0egLo1g8JCRW4w+RGk
         s3Uo/byJX10IWRC4s+1if8960Mo6PYKl3YZPeNKjmUZm3Gij20PPQ8Z0aZsTEU/Ui7j8
         uSGXaRwWzNRALMuULm55cX20gX6XZqTtpnKIE5/Pkd2XdyOJO/iBLW9/18P3rI7HdguD
         WAPQdFKRZ/5DON00vOZcOz9wED1QjZKthNlw5rqFKB1XjBcj5VAzElqhxFL+ITXXtYPk
         xPhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575815; x=1799180615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
        b=g0bQmw7FAKgbYXNQveyasqpikUACzjQGlT/xFcwlCDghN9E8adHueu985r3tJrRUjP
         f6s7DdDE8PLO7AWDM5yVWyfgVC6QAIxr8uCaMzRz2a3H3mW42GLLbmdNagBFY09VZU4u
         eQX3NgopdCVjHc/Xyz9sqrr1ntFwl1fnPMZSWzQXdrEqZhvBtbv1mQR5fL4VEkVw8DNm
         tlbA9/qSlJnOUId/c9m0u86zrHbSD2ApXBpaPrxF/uxdxh6XE0D/8WvbofvWQ34rIVef
         wq+K4Is/bpdEGWDL59w/u87Cbumo4hZig+6OCocjK71I1cjumljyvMdRrIjVsNw35o5F
         11XQ==
X-Forwarded-Encrypted: i=1; AL+hErEst6nbxXL7UcvMbZTjW5ITg3T6VLHqC2VoDmhjF87L0Hcz2kUhcn1MRfqdLHnXfE41ubrHfJhO9CYy@vger.kernel.org
X-Gm-Message-State: AB4q+uHD7kNKD1Ir0Wlu//uArX9ML2xTTlnvULsDsF+iJF4RjSn8JB3k
	bnU09RsHv/xhdEsM66vKnARIWNkmDYEOotBFrP6XXa3gJpIQiY0QkOxP
X-Gm-Gg: AZFdTZcQMbv57J9qMs7yNU16m3+w52DXhTvsz/AsggjXi+H9Y3FW5j7DoM3UExe1c3P
	90Ki+FmNsWt1sHqvf0t+AwFGCSysoOU3SGnlFVo0r8ngmd7x7hlGdJx9ZhlCV6UksO3umOLtg8+
	6O7jKiocnC3Yfa/gyexHrNlm3XRLBJkhneJfPZTUklI46yNGK49PHR17hmrxqo8ush/rvEjRoeW
	tPdHzFTJ8J0jrIW5/6JbHqXfVoRv3SYFWKXI0G4KRT+Rb9ue0vhASI+8iPTjMoJHcVFtTu1I+2l
	BRAVjA67MfbvuST8nBZRxPgaBC/2/2o750lHDxoSgygcTK5KIkrVopDVUvkidipAUM7TciqICge
	oBUcP/1DMetgIF+CnwjP6p9MdeVY2PDL6BQnsnVw5sliYC3sABN4fl0JHemaOsxJYUyvAaMrBaO
	hRCDp9Nfc7M75TaQgaFaJZTj11vNM1Pmhd8XeKwe+8oYLSTgYENIEMppA0GHVXHgAiO2FwbTyuC
	C2FOWgj+9BIr5DB9TT59fDpQPlFaavaYjz5OeQPGA8+nAMESHPQilGFv/2YL2hZK5PDhc5quSdP
	82k/wEHxpnxMMRqrjW4xEmcCEtG2Vx8WI95ZXuJ25gn1Cg2FXqLpSA5PXq0mWYpwzUAlEoOp+p1
	JZjK5ZQLk0vBcsI2BnIb83xgtunDm9ACRQKPj6+IzUeGniI0Vh4zUC5ms4EPr
X-Received: by 2002:a05:622b:289:10b0:560:7575:5385 with SMTP id d75a77b69052e-5608f504ae2mr321551941cf.71.1798575815120;
        Tue, 29 Dec 2026 12:23:35 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:34 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 03/12] dt-bindings: soc: samsung: exynos-sysreg: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:46 -0500
Message-ID: <20261229201955.731569-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

Document the system registers of the APM and MISC blocks of Google Tensor
G3 (GS301) and Google Tensor G4 (GS401). MISC needs a bus clock.

The registers of these two blocks are the same on both SoCs, so gs401 uses
gs301 as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/soc/samsung/samsung,exynos-sysreg.yaml   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
index 845e0caba15a..deddc38e719a 100644
--- a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
@@ -21,6 +21,8 @@ properties:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - google,gs301-apm-sysreg
+              - google,gs301-misc-sysreg
               - samsung,exynos2200-cmgp-sysreg
               - samsung,exynos2200-peric0-sysreg
               - samsung,exynos2200-peric1-sysreg
@@ -50,6 +52,14 @@ properties:
               - tesla,fsd-fsys1-sysreg
               - tesla,fsd-peric-sysreg
           - const: syscon
+      - items:
+          - const: google,gs401-apm-sysreg
+          - const: google,gs301-apm-sysreg
+          - const: syscon
+      - items:
+          - const: google,gs401-misc-sysreg
+          - const: google,gs301-misc-sysreg
+          - const: syscon
       - items:
           - enum:
               - samsung,exynos5433-cam0-sysreg
@@ -104,6 +114,7 @@ allOf:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - google,gs301-misc-sysreg
               - samsung,exynos850-cmgp-sysreg
               - samsung,exynos850-peri-sysreg
               - samsung,exynos850-sysreg
-- 
2.98.0

