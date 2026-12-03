Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331965;
	b=D2zB2FUW0gEz21RqlY44vhyrxbgE7OWPRdqKQQheOb2qLEX97qWp0wwZDZ4RQDJd/Ne4
	 uvpGxURSunslO7W3FmO9sjvMLJBx1S3eTMhXPCxK1kJkzpEAifBxjMsxLo3zZFrQD+MmZ
	 gVm1xzli8QD+9s0n2YIA4T9G6MFGfecAIe3yQSd026yL0arY5E4RL7qLviDQ/OYkezo45
	 FeOTIi1ur4b9aeiQOL5P/n/L4ZOUROieJKA1TQT15T1QBu6hzivmWc9Uc+g3pfVWZbcjD
	 owY1FRpmJCVwnUfg1iz/9WfIiAFZM2wSfoSNCPNjcMCUjhIkNjjGUGoJaVkIzHuNaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331965;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=+1eDKjoOcrtWwLGX9PBuZf4Wp7y6OLqWwRZOf/G6PLA=;
	b=z56UJHbUjM1b9wZpoh0v+A6eykWGW1GMJ2ERGDcTM0ku92BPhalPvvHsLkd1pHF2SznL
	 GqzEDgBo2MRTKs3m/L4qo8pHDqZAHpn+9vzSuJTMxuPyi3aSL3RshHBqpioyUU5/dIn9p
	 l1sbeuRiR75w8gcDcW41ufzVlW3io/LInzELbjTQWYFokyH+stfJrnvY0No7lHft8TMEa
	 8IWITp3M/hHxsqZtIF9ms0ztdKKW1jKlksma/0yeiwCDsPTOX+GxOn5WRkTRvHev78qfZ
	 V2O9aUL6IFPBdXbquNL7vllSJnreuJCkq4Y0ESL0ukEjQW3mm91G8FM01wmFUgT1Lig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=CJwd2keW;
	arc=none smtp.remote-ip=185.136.64.227
Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7C9606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 21:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC7C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=CJwd2keW
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 20261203210556d17ddf1c350002079c
        for <devicetree@vger.kernel.org>;
        Thu, 03 Dec 2026 22:05:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=+1eDKjoOcrtWwLGX9PBuZf4Wp7y6OLqWwRZOf/G6PLA=;
 b=CJwd2keWea35XqB/jf00Md/Rqv49AKjeB0tXSAdF0TivF6OQ3a1CzWi15T2hgKHO6+e8ws
 TMmn9rVG7trGkZSipZYvn/Ye9AEfNq1V904H9O2YTnBuqci6IcYa4OQ6SKgNP4FyGt8/mkAL
 +oJHKU9/Y8fts0uT3EHkFx+I0wmBQlydk7x0VxJlbvLHCmxhSMVyOo5FT4N7hlI699RJkqzk
 Q4e9M1AashIV+/S2D7OstsaXCxWrFxT6og+XI9SqkPPxszWgPPszDLtpaQQQRkKVv3toIhdA
 nMgyTnIT/F9oE6HGPL+vmeWjNiS/TeyjA7hQbv79txfqh15RPPM1iPAA==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	thierry.reding@gmail.com,
	sam@ravnborg.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	Wang Yang <yang.wang-wy@siemens.com>,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v2 2/3] dt-bindings: display: simple: Add Goworld ILI6150H6 panel
Date: Thu,  3 Dec 2026 22:05:44 +0100
Message-ID: <20261203210545.668975-3-alessandro.zini@siemens.com>
In-Reply-To: <20261203210545.668975-1-alessandro.zini@siemens.com>
References: <20261203210545.668975-1-alessandro.zini@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer

Document the compatible string for the Shantou Goworld Display
Technology Co., Ltd. ILI6150H6 7.0" 1024x600 single-channel 24-bit LVDS
(SPWG) TFT LCD panel, which is driven by the panel-simple driver.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecde..3c664175b528b 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -154,6 +154,8 @@ properties:
       - giantplus,gpg48273qs5
         # GiantPlus GPM940B0 3.0" QVGA TFT LCD panel
       - giantplus,gpm940b0
+        # Shantou Goworld Display Technology Co., Ltd. ILI6150H6 7.0" 1024x600 LVDS TFT LCD panel
+      - goworld,ili6150h6
         # HannStar Display Corp. HSD070PWW1 7.0" WXGA TFT LCD panel
       - hannstar,hsd070pww1
         # HannStar Display Corp. HSD100PXN1 10.1" XGA LVDS panel
-- 
2.56.1

