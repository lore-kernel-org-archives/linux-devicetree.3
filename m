Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156273;
	b=wcCS85Xxs7TVBLgbYCsu8qknvFKsNiJyTgl+AROmtLe4u9iUF9slGCD93qn/bzaeVRAj
	 sYpwAqFpHisLAJgZNhaUW6GMjZyp9OlYw9eut9G+/MhVgmDn/lzjhQhgXctlBwgJrHXTP
	 M0CQV+xky8kNKEacWaQksr5WEo5DZvK8lDQaiLpjGjUZYJHlZbP91PbDAqPThBw8T7wvn
	 lexoek/kCzKPLtpIRYFfq7GNKFbhFJe5JEPVIJO2ovHFEMNoheSRA/NnMW04kcrdwPaxZ
	 kMkqVryCRdIaT4URBDV+ZrakYcd6+pOOK4S3H8gh9a4f7tdoIz2uogqqQf9E0gbDNbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156273;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
	b=TaBRFSDOGhffdykvQkquV7ELDOP53DQMrvzsn+ZZPwFTRURiSmZgniucQWQi9L5iiuTg
	 sI8Hj3S0vBwv/zg/ESyIw+Jv/RuZCysSmHkI0DPD1pFDxSjTWGfuFQh0XmX4IP84BZ7Q9
	 MfqeZ5NYXb2svKuSvS6MlOsiJbPdG5JCkCCQ/wmQZP1iMnlrUPEGbv0rSL/CNJhNc5DQE
	 nSwiIt+oaqZegIaLsC4rMh+WaQydywzn0TPSkVa/mXX4Rp5yzuz4QohO+vQdYioC/2DMN
	 NT3cvkdzYQn5n7KD7EjNcq6rGXEFTga6Sul+F0GZ3f2R9RPziXJOo/g1ZaB+g2ldmTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BC7606A698
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BC7606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so8354305e9.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156271; x=1797761071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
        b=VMT+BmfRh3b6+kTrKDlv5jnNrnjC8CYPLHL8S9iRu/38CGDkXfrD+sXubloTpGz486
         wy4J/oU8TuS9BRKnRhxLDQVQhuqOy4mH6kwtAa78EoPMXvJQV+rpoCv1YLuKIwVkriak
         V7NRBjKVfI2s9cTPo/VsjeHMp9Gi2Yp2u3r/9wJuZwZFbqSGXXxTPPloZR25sEjXG+3V
         1IbZ8gJXxGqW2smaKiu9jhSpKCS+bu7Hi1V2Odd3Ofk5c3AR1ma0je5s3HoMZQ4uK9zG
         Rz7clFJmNQUHnVmeDbwR02DwKkdaB9JiK9v6qddPKJ+c5g2wXKiiMCuenuMbViExn6XN
         mD1w==
X-Forwarded-Encrypted: i=1; AL+hErEyaoZRmRmWGDbyLNendVKTwNPabBMQ7ylHQ2OcmmMuRuV/1VGDTHlY7oCQqbxtXEok0gGc35P2Equ9@vger.kernel.org
X-Gm-Message-State: APuU4Z+GywzyXRfAzRStPFtMv71SRIUvGcHxujo2G5ITp0tTAiJmRPCF
	Fl1TZmWN0sLIDoC1eNRZMuCKg6z19HQxBmVWW5+Q/38d8coeGe0hoIIT
X-Gm-Gg: AZFdTZdMSpqT73ykbD6DbFSp8OlTrwrhZACh3i876ERhVu8zI92uh+VlJR5gO+7AsRY
	T0fZymTC+rOu2q/zFrXbyITSXSvnNvAGsSOiAZITYqwmIvm6Ip5e6o2DysSC5v3dzLOtXkocSa4
	En0590iWe1YSeaR8cCmHVpwsxz+us/WhubihpVNR9Tk0qDlxUnkekFTJfRIF9kkOYdvIplZUjBI
	DyLkEQ7upCAO8LMiwr/fkla3IUmbRkwlJ2o9Tf1SYNTQAbqcJmKYzD0H9lqnordpU8Wcb8X3m37
	+++ya3y/LqQf3JltJ0mcVApDBg9v+E18yIHtu8+6CzNvJBSO++cC8svtnyk20+OFZvs3PiyzF1m
	RvMDuPVmMzJ+yZdJunlw3ByTW5dNU6KX/+wOkC4SJ2ibvWvBa9qC8VhGhn2Mf5pRCylITh+UBGT
	CFlMrHPZ4CuwYmO/iLyScYqccr8zRStGK72oioN4SiYoKnbyxewZx4kRzgmPhzrT2Eb21l1+dbX
	jsk5sx0SL4qti4PmbfINPWKCn7/KvwBDGPqsjkEaIIUftz0KMf+m0PFUT63eT2o755yDdinhu+C
	zLCDRdoejcWQmG53g1VvwzjH5/InYqkf/CcJRevJJc50caEpwUl6DVk8THUN9xXEM2QXrykpB32
	4Rll6Nt1TKIO6ILJ1kJOZR7nH
X-Received: by 2002:a05:600c:8b85:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bc34d1a582mr61042955e9.9.1797156270714;
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 05/22] dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
Date: Sun, 13 Dec 2026 10:04:04 +0000
Message-ID: <20261213100421.907799-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The analog transmitter of the T7 HDMI output has no binding. Its
registers are in the analog control block, next to the HDMI PLL, which
has its own clock driver. Without a node of its own, the display driver
has to map that block and write registers that the clock driver also
owns.

Describe the PHY as a separate device.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,t7-hdmi-tx-phy.yaml  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml

diff --git a/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
new file mode 100644
index 000000000000..8fe27b1b31d9
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
@@ -0,0 +1,39 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/amlogic,t7-hdmi-tx-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 HDMI TX PHY
+
+maintainers:
+  - Lucas Tanure <tanure@linux.com>
+
+description:
+  The analog transmitter of the T7 HDMI output. Its registers are in the
+  analog control block, next to the HDMI PLL.
+
+properties:
+  compatible:
+    const: amlogic,t7-hdmi-tx-phy
+
+  reg:
+    maxItems: 1
+
+  "#phy-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    phy@fe008200 {
+        compatible = "amlogic,t7-hdmi-tx-phy";
+        reg = <0xfe008200 0x18>;
+        #phy-cells = <0>;
+    };
-- 
2.56.1

