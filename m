Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611157;
	b=lsXmYdJg5wimzX6MYhfP2cE4bP1Jq10uLdTrZsbhkzDBLxmeB6mlAaNFCs1VxAYpQo5p
	 bqx9MSB/X8iJKNTz/efzEyyOTXYegsxo7mkO4nhoTPLd5dEAjvlvJ7XUA2q9rF6ocV/sM
	 X9qlVCNuVmhq1qw+4WAas9isKSQYxFu584sXlJAZfzA4+3v9RZQ4v5HR4omjfpbSI9Fg/
	 i9I7KlGQ0g3/Dd9PYet/bYkam5SXCGovPLvwnbrgqbtojOu6CZJnAUBA1OMO5YAZAubk8
	 FZoo2CVL7PvpXcuuRuSkH+vzntLyobAB5InKtBprSWSjQHsgFVopbvX61y5OM/yMzKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
	b=AdVS8lTt/y086hFP2iKLhea7J2+A1Q4ZCa8O2UetDcEsYr1/DQmCSu/gJl3r9sPBCb5Z
	 8h5L+ycvpBClvRox/EYQIQp7sNK6nHEoALNYzi1KTj8ydI9fyqfz15gF4d8kPYn56/j7L
	 LRcg8nz5sWTvOpkB3WLgIbMee8NDBvOgNj6ZUFk4f5jS59FneJuJIF7zX9bAS8VrpfNMN
	 DlD90h809gEbegSPuGU1hzD5d9PVwfbneh/tfzX46M332IS0A+QwynvWkjTkEpbVYg217
	 LZaEeNYKzr8WdRo8ws7KcPFqrMXrs4k1udFFkfDJagLX37IFEC7asV5bsckraRHFGAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHMeftSI;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7A3606A69A
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7A3606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHMeftSI
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso2096126e87.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611153; x=1798215953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=xHMeftSI2Gs4YGL5L5E15iIKcgkaP8XUUWGSrnKN/yxbtv1RGyqd1TA+K3aIBstWcE
         qr2wvDnhOLufIDzPaJTh7SXIr5Mypyuap9eCCHnnCXGcq5sJlsUjHvlocv1T3UYwomFs
         z2DqG/tPFm02uA0M5p5HIiKi16IDG80rTe7wyxrzjTJpH1kcDfKxKOWmU6HA+eAKiX+O
         ehAByn5bsXEDtGPd2a6vB3OeIpoaCtZ6eTQmhDgE3TXxRIz8OXzPHUlky5IeXBjFh0WV
         rlFO+M+V7NUUcZn5LRta3VkLr2OGLoRCpzUM4Q8m0A4tAO+gdSMsQiYKMCieblPqoJhT
         Bq8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611153; x=1798215953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=kmD6g5bUZHgCQTnx3H0YLsXhmWpdUUNS+HAWAl9ZL7b+Z/u2fcIQPiO0cbExBViRnS
         4jSQcuIBpsu++Bh638AGDSguY4LeITlO2/FiiNfr987LUq2HIlF9nrQO1QbPaqKFaMGs
         k4mtvd04/5g5HZRcrB/NA05Zty81k/9ugoy7ptSw3NAlGzTf6AZQfrE2v0vanXT3FItL
         Q/xhD5TOH0QNzUca+F/hE6pEsgBR6ZZXmK/VMwQ9I1CFKdbkuD0XtRPqD+v/sBX+0TFR
         t35NHHXGxKtO4iGVF/sx2Nl5DVVZdH77ZH9omRiUZchy7ahqtQLCczQt7FH0Um4klXEu
         jchg==
X-Forwarded-Encrypted: i=1; AL+hErElVU6tFVlqY3NxaGCrlGaJTY6WOEamABL2BYujvGc8qW9YgBzjn/aj1TaVnVbVoIJMC/w2sC2DCrhO@vger.kernel.org
X-Gm-Message-State: AB4q+uGf+Z1lneGwMDsRHo2I2ySDoFDEJ/xazm10RNrgLlPDHTVF6RtH
	CvfdOfjxHcAWz9fwMWXAo4Hsg+yoMzwSi6BR2pLSzvKfxe5iAo7kvRHN
X-Gm-Gg: AZFdTZejLlp9zC3wNA4L88zPqSYY5ylwBODLZFkVldQDwfHi9K44vKYUEJWKv8q+bCq
	jdiKeq2RbU8RZoQjZZ+XxXVzag/ABRCsaa+Qkpot3qV3U+BsqWf15HxFLtIgHmxFBjXVVbJITZl
	TSmj4DvZlt0axVePoOgzPh+/3HGQEr48lqQoCs1du4J2gfy8/xhBkh7w6cvl72+cWILu9jGiDlb
	BQV0VU1SX3EbKGI7rm0MrrsWYx+gANdG8fQ/Juo3rLHTUiCssY05BA6YQAWE9jAtwrm0twM9E6K
	AZLoCgcO5qkObyOfnT/QB3AV5t55pujk8jK3Mt83mWx7fNx0qVtuY9JwAJkJGq3eZs4l/H/U5Zv
	sFrw6PswB/YU+2xaktw2mP4maiTFIblXmpYVgBHg+c8xo9jG/ZDy0/nzBmGIf1nJ2615zgwO95J
	GY2zT+OiK3vrd5ari64Kf2Rpt10FXecf5ZANEC3tD94rxiN76iTJTozu9rUXkg1L92OYt1xA4wx
	zTK5AXr/oGzeUPLv0QgJ7aNvakwq1jm0rYS46XNe+5T63ty6c0s4JQ1WnMOjlebEdUrNT2CKle9
	aZk+Bflp/PdyRVJaVToShCozBAYy9y8/G+wq2z8BByZkbrAFKdsdxZ2UnuHLvrmrfCIftQccuYt
	IuHbzTp2nY+MZZRj5EtuQF0rTJETTBO8=
X-Received: by 2002:ac2:4e05:0:b0:5c3:3aba:ef1f with SMTP id 2adb3069b0e04-5c56cdd94acmr735838e87.48.1797611153391;
        Fri, 18 Dec 2026 08:25:53 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:51 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 07/13] dt-bindings: display: tegra: Document Tegra20 DSI port
Date: Fri, 18 Dec 2026 18:25:01 +0200
Message-ID: <20261218162507.144870-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

Document the optional port node, which is required for correctly modeling
a dual-mode panel.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dsi.yaml          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
index 59e1dc0813e73..0f4837648d179 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
@@ -83,6 +83,12 @@ properties:
       gang up with in order to support up to 8 data lanes
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  port:
+    description: specifies the connection port for the dual-mode panel
+      and is required only when the panel is operating in dual-mode
+      configuration.
+    $ref: /schemas/graph.yaml#/properties/port
+
 allOf:
   - $ref: ../dsi-controller.yaml#
   - if:
-- 
2.53.0

