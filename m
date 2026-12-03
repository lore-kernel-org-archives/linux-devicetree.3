Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331959;
	b=y/mfB3hpLv8eiebA8Q+li0n3Xip+dbgVdk5G9h3XIUapf2NPA8LPLM+bu5BO8htPNZvS
	 ZpABbmxmTTpOtOOcDvyxVcZ93AeKUmCcBEIEmGTqkBwvK4cLXkqjGPhUTq9H8She/Ih0p
	 nktGkhp6LquiP6SvpND6jELOS3VTOg6/HEz2at3Z4qqT0NtAzZWAaSgFqRzSW5B17I6oj
	 gQvNknzfqBSeUVl0TkQAF+5GwdF+aagxZJqzyI5jgEFueSWAqt4eBajl/yNzxRMR3NQDx
	 5PvEverXRBau5EekKQ9j6HFveow9ZmIojcff/T+NmswJhgucIazZb3jrVl/TFPwnL9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331959;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=Y6uWceI6gpLxBxKPLgaAqLdMT3DH76IqAUvB8Og7sDw=;
	b=ciYzYDQKRqcsHLcZiUsRbK7Wav2O0fj/HEQ5yh9t1WlnBS+BTsdHwckpNZPPETXGjs1H
	 TfBfQB3X1cvrpyAKp8r9Swxo89mh8P9xFGG/MfOPvqWhl05liM317NmsmtRk/NzaxOuAs
	 jirqzcA2LmBx8U/zU0p5gM/hm14kcNBUXULN9KZfUKPHlt+kMmxu55PWKVQjJI2MYJL+T
	 DKV/IYLHyIsfE3Dm05JqnYjsi8g0cVVxGFmKnZ0xQYrng2+VFp7CWxYwl3Ankyp7BHUYV
	 pofsKdLALo5kk4qaRPD7TQ6vOZAXSEMyfADuAlZ5sVg09WXDwRLkxvAzOCXVK1XqB+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=N5Ecv5a4;
	arc=none smtp.remote-ip=185.136.64.226
Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA437606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 21:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA437606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=N5Ecv5a4
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 202612032105551931b1c0a200020785
        for <devicetree@vger.kernel.org>;
        Thu, 03 Dec 2026 22:05:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Y6uWceI6gpLxBxKPLgaAqLdMT3DH76IqAUvB8Og7sDw=;
 b=N5Ecv5a4qMmerTe4QC5d6xL9q8z/8K7mWKEbvdmJx03NSyj8T5dxy01WyLWIdXEuKLE+an
 lxAOISyyH8+y1x7qdBtwz3Zr56DmEHQ3AQ2bmuvqw8LsPRG7fJRBiuidbn0Q8t6DoE8zDNje
 cS7MJy2I4eZYD/oYCvdT9lu8lht+p5xHNjvJUKui35vtLRx3w1hnXcraMlSUUAte6yiBKfo4
 0snLqDW117b8yXT5FRvdnB9A5rculoNpecE4G6ZfvobmfIZBU0uXyPs3zmjtAh/WdzxOi5Ue
 mH5n2PcwzDVjLc0sc0UvTxbDSr/M1IeYvBTM6Z8/uo3Khe3d8VrM8d6Q==;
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
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Goworld
Date: Thu,  3 Dec 2026 22:05:43 +0100
Message-ID: <20261203210545.668975-2-alessandro.zini@siemens.com>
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

Add the vendor prefix for Shantou Goworld Display Technology Co., Ltd.,
the manufacturer of the ILI6150H6 LVDS panel.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a846ae023584e..c3515feddad22 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -708,6 +708,8 @@ patternProperties:
     description: Google, Inc.
   "^goramo,.*":
     description: Goramo Gorecki
+  "^goworld,.*":
+    description: Shantou Goworld Display Technology Co., Ltd.
   "^gplus,.*":
     description: GPLUS
   "^graperain,.*":
-- 
2.56.1

