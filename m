Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331959;
	b=ss3mRV94pyvw6yBvc33tOdGXOX6x8x7/6yYEXZYecx0z4eHdeDlRaYGuPP7mOCHL2lhl
	 Deq8HlssL4pz+UbEg6bFOr3v26qsH74hoCcuJWiQKA2uK0rq6CsiMmBTpXCuvw3ahCAu1
	 Vw8lWWxWnHI8rjJOs9C0Sv2hGCK1e/QZAsNEPIXahiLcSazMNfNKSqgTfGtoEsqfyXVAE
	 MdK77AO6q/4jGrGxNTk9tlOu5YrJT09aMT4JLzZN0IDxWxAcDM0ZTUkMc7HbE+EVsDTFH
	 8BEJ7Txjh4EG+UYMq4M9rye7gRHWChpyKNVYOe6iOcfML8XJ02/SR5MpZfcWfewEhWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331959;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=DqLbQzAvVuteMiqVobAEopeWOgZSBJ7spU2cqi4sHNA=;
	b=RD1XIYYlaW74C+J+qHyU5wFCFOfdoMlAP0yVbYDtiAkaBygD+J3CDOQGq9DHpH1P2i0B
	 /i/r1rzU136vkGxUHi8tbx1TfwnKFZ5FdIkP4xi16lHpKbZWu8+ZSx4LCh7ZKkXsnZAE9
	 TGaRFyjvF8xMuEq9gQH4YkOfS+k1hjdmjsxMTgYy/zF/BU0Jw0kbRGS+m7+HU4+dFuf9v
	 5S0tfwTDC694FGsB9DD3Sxaz0fmZZFzOCA7Do7Ty71uWGa7tV5UjGIl1AT3ZMkUa83uef
	 0LSYpYuO60aWK9ef2mOU1sM5A09mA9RdwOiM5ZJo2E7TEFn2wI8Cyxc2/qIchqprbKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=bMDasuj3;
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77389606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 21:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77389606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=bMDasuj3
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261203210554ebeb4df41a000207ed
        for <devicetree@vger.kernel.org>;
        Thu, 03 Dec 2026 22:05:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=DqLbQzAvVuteMiqVobAEopeWOgZSBJ7spU2cqi4sHNA=;
 b=bMDasuj3SyMzJH46z8hUzsHX1dOvuWA8lUQ8qz8cKxhPtTTH17vua4ea51rIBAzrb78MuN
 MwbS8WqOs6jyj73gn1WM1HMAOdZuNUcVR1ujoHymRInoZW+zOm7elYK4KU0VAH8Ek2UpAsEb
 RFxG8IyJH9OcnRhsx31YKDugk2s9QXLEu+15XSs/qb87jA8IjjJNdCODyYFgDjqSo8rXx9+9
 GCK9+0XsEDj8r4UYCZ1t7KLEdpOuHeyDtn1+jsXDktbLT2PonZoMLryz5lWHyPMP5Sc1WT6a
 7YALDZMMtBuUGgbR/CHnhxroqMQQXmVXgrJ+k22u1N3Pq+TUuyKKMFMA==;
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
Subject: [PATCH v2 0/3] drm/panel: simple: Add Goworld ILI6150H6 panel
Date: Thu,  3 Dec 2026 22:05:42 +0100
Message-ID: <20261203210545.668975-1-alessandro.zini@siemens.com>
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

Add Goworld ILI6150H6 panel support into panel-simple driver along with
the required DT bindings documentation, including the vendor prefix.

Changes in v2:
- Set .bus_flags = DRM_BUS_FLAG_DE_HIGH to match the timing flags.
- Limit hsync_len max to 140 clocks, as in the datasheet.
- Link to v1: https://lore.kernel.org/r/20261125102700.126248-1-alessandro.zini@siemens.com

Alessandro Zini (2):
  dt-bindings: vendor-prefixes: Add Goworld
  dt-bindings: display: simple: Add Goworld ILI6150H6 panel

Wang Yang (1):
  drm/panel: simple: Add support for Goworld ILI6150H6 panel

 .../bindings/display/panel/panel-simple.yaml  |  2 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 ++
 drivers/gpu/drm/panel/panel-simple.c          | 33 +++++++++++++++++++
 3 files changed, 37 insertions(+)


base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
-- 
2.56.1

