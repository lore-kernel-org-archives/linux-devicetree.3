Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575812;
	b=CDmgfPpua1gKCV+wPTvRmNkUmBenHnTSq6I6a7mP2BQMMLEgf2rzV+D2syfJ83oBTNix
	 HOZ+uXUdgqJd4qvyNFYKm1I5rJP+fluWVaFEVGQZwj72M3RwIsziVdbZv9YlRR2Pzs0Q4
	 e80tIpzrv/+Y8ssLijaW8K2rRfwGxgGhlAAtZo81zgeAR/HGN/0tk0ig6f8tCyqSMIuvz
	 a0AicsEKU6dePHOA+sT59yCY+RsVesDnZb6d898qqgGz/QLiRQYZ+Zg2vYfdpGL8k3P31
	 OcNnB9edBXMuiTGVZtmM2/w2JpgFVOMEd+j26pOkxPBtEuTH2PV6p/QhA2iZSmPNsaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
	b=RDUjfoxGBkgw4YftznG+cLQewyOSJ6ypS6JQsZ6DPA3WCwi4CQeVEsvQtcWsNXLqzTeF
	 kPERh0OmyTZuuyWsPhaN2EF+yqLms4qSs77qeoESrht2ckZnJWfdCik4nmhkmesQo0NzC
	 fa9L/nrt19PbuhKAkZObpMRveoBH7NH1j1HGWvlwXo6o64WaO1/RrQ79l0pSCjjecbQf1
	 lWUf3TnDgaQ5Ow6AvBO40j0xeSKajd2Gmt0OBtnZ9rIK8LP4fz44IFcs7WBnGBYvGbkR2
	 94FlQQgE4BtgfBJzmh5Hai7fgpysUg05Vn8I+Pvvu1jTzS/ND6qQy8xjSy6jRy+6NXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1iUlu74;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD09B606A692
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD09B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1iUlu74
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5624511ebc5so22124001cf.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575811; x=1799180611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
        b=m1iUlu74DqXY+ReA0cXYXqbh4urJUeIhdCA7rkiYjFvBKkQuS9oleXMcBFFl710wrS
         yIEzHP9/Jqb4Up5MxObSX0Cxa1JosNgiSb9otTXDoxu4NtaiRzDh5FathLXCCsqv67B/
         Th8PROhCLqRSasbcI0KVxJW37U1ctsg5+My/DZjfOU+YzO4CHu12xjGuc7v/1UMZm/zN
         0hrAjdiutoxiBinzQo+Skkuhzl+jQ+w2Df6ffawQ3MOIHWmqbwQR/bLtsPb5Dx2aTHpD
         SOLgkzLs8XAGVh5oiWSMLIZkvHw1Byqiaw+KWH/SaGN1qcQ91IHn349vJW0Cl7Ne8D3W
         Stfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575811; x=1799180611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
        b=IMVnc4YkKj0gaS36IbZGzqxYQQWd0T/DGG5BDzLlBrb8Tyzh7y4ZiJ3fcRlV0jYXcq
         w0XLLXHN8MpqjCj1KM5npv5EjUkyQo436AZ9+8MDHFWx2lZMkjRXojfvHHAsm6aPzfvr
         bHUhC+2F450WivRt0oMQpGqwX4e3/01X6OdloC0eksh9bRL7Zp+sFHQOeryuCXGVNI0p
         N0DTACroxXGXE0aGpQYt3/sYQu8K5SM4Dh3aeRigdadNHlIzk7Rle7Y6fYkwp/szXR3P
         M2833HQZiS0L/Ll+fnUh4TRKz7viwSft/Pz/+/JNZR9RldGdSjTYndYNt9Ce55jJB4Xl
         iY2w==
X-Forwarded-Encrypted: i=1; AL+hErGWg+K1cNphDHvBqGPRkmZg9zcYAVfgGzKTdMZ7iYq48l2Wv5xvX9/IrTYRJi3orb9DTzGmHRowFKNt@vger.kernel.org
X-Gm-Message-State: AB4q+uGPDWi7C4bC1K2aMdn5LDEIgDpUfNvJX9ohZV8vWn2hy2hUOiSI
	ZebWsvxV8dSaHXao08Mk+wuchSJz5F7J0odzHHDnkzZM9eZUjak+K+Ib
X-Gm-Gg: AZFdTZfa59a4ybKQ8kC10+Jlbzc1vKwElARJ4zPCqXTSnrv9gUfh9kBKcYVMwFQhHuE
	P43ZBoBjg3KBFCCO5/g5MFT0rQ7iR8dfWueb5lB4X/lYOi48VKJ0KZV/XS/8ffVdKdUzNaGJf0m
	XuCRlUeq/fndyYqZTwaNeyR+BkpTQ1C7Ta5zZLeR/IWi3jTIaSUD3W4BXHTQpw1/Lmh8TU9f93E
	lLDVDZcbqTgHVvB+eX+vQXVAsoQRFl+6Kr62XJlbIy0cxHNau2kEyX5mFJvLRGEtDPtLKxQ1giB
	QtGbd21C3xWlzJ9u0jepNVTCDiLZXh9xRa+Or4mOsv/JTv7l6UfR/hl5oowtmdiueiaBlFla+7u
	PUhfvSlqJ8pU3jEpALJDIiLfwDPYVpvE46pI699Xzd86F2XNDKWCcEtuh2oIca63aoAZ+0OyFP5
	naLHiaR10MsJF0Fp6heaLvEHm73m1yYjwrLL1BOxUgvhQXCZkI8GBGitDkfzLCSIzFfZBDqO/by
	3uG2ArG20TJ8e1MqfvWpdRHg8ey0k8J+88OGZKqGcJhsxr29/ZFrZg/nwiCoCs7viV8PpNKBuyE
	MJV7J/TnAQNU5DHiwztwG/K91dWFhixAD7YgXQ2okTFn+4Q2IDokd3+dFjYtQdJ2UZdOisE11NU
	mT3x3CQeC/JuJdqpDxxE0qXpB0wEdQTgMYlYLW3X0csrSC3wEgxgL0kCNOUP8
X-Received: by 2002:a05:622a:1654:b0:55d:3721:872c with SMTP id d75a77b69052e-5608f50605fmr445885341cf.72.1798575810726;
        Tue, 29 Dec 2026 12:23:30 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:30 -0800 (PST)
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
Subject: [PATCH 01/12] dt-bindings: soc: samsung: exynos-pmu: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:44 -0500
Message-ID: <20261229201955.731569-2-trijalsaha2012@gmail.com>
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

Google Tensor G3 (GS301) and Google Tensor G4 (GS401) share the PMU
interface and the register layout, so gs401 uses gs301 as the fallback.
Firmware handles the writes, as on gs101, but some register offsets differ
from gs101.

Allow the same reboot modes as on gs101. The new PMUs do not have the
google,pmu-intr-gen-syscon phandle, which is only required on gs101.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/soc/samsung/exynos-pmu.yaml   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b3..3e51812d123a 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -14,6 +14,10 @@ properties:
     oneOf:
       - enum:
           - google,gs101-pmu
+          - google,gs301-pmu
+      - items:
+          - const: google,gs401-pmu
+          - const: google,gs301-pmu
       - items:
           - enum:
               - samsung,exynos3250-pmu
@@ -196,6 +200,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pmu
+              - google,gs301-pmu
     then:
       properties:
         reboot-mode:
@@ -204,6 +209,12 @@ allOf:
             # part of lookahead group to work, instead of trailing outside of ().
             "^mode-(?!(bootloader$|charge$|dm-verity-device-corrupted$|fastboot$|reboot-ab-update$|recovery$)|rescue$|shutdown-thermal$|shutdown-thermal-battery$)": false
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: google,gs101-pmu
+    then:
       required:
         - google,pmu-intr-gen-syscon
     else:
-- 
2.98.0

