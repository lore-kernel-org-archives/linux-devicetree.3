Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397147;
	b=eJhNoL28fAATRLWs1kE9qrOeZ7fyj9TdlATAKiE7GUWUBuln1txLkJgFoNS38BZvqHcn
	 AeZRJejV6PC5eSgn5wSrLPWVyv7jc9rZK0sjd1l+w/G8OK5MnsCjTGUAzWMPOyXg2kh/V
	 2BbfptIDio4E3wLOyNXbx8ovXcBR+qNAYwtxZk3XI8ssFcqiqCqFEg/uIv4ot+yoaQyVE
	 n9mnbc/ODNsyqfsmEDy1ASb9P/TG16Sa+VK+0f/61Sh/OCBDnLYZ19gYgk/k7eArsAtWN
	 AcGeKYqTm3FWGfHjWvy7mei4ygySgkT0+vsenPNBosThCdz4+W5lA2csz2UidoR60Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397147;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=1NUjIDjL33b9e2iO8xn8c5XpD1qvIGRvkjFr7Aqf/qs=;
	b=opwfYK/GTy6pfC/qCiiNIf7oukX9xfdES4xDXnmBs+kqd4WRCr7/NEt8lMIMVMlYkyTJ
	 3TLx/RThShSCUTpa4tiNB+xJRNWwOplgnMhGTR6d7m5UaX+Bxoot0OGIeewZGo/0Il5r1
	 iUA0FMyb5ctmECL+o11tPZGFd7t8gESj1UIzjbCU13J6aQCcNKQz0+ZoqvXNkfckDzeqI
	 hWgMF9O9fzrnR6K9BJqiVYAccEzKCsfEllKoEM2IFrGOAYEToZRNKGeK66X/gyqNTc48v
	 PR03iNVpSqNC7jLiklT03WTvSjqUQ8gHyKFgmno4FcTM5BthI7ePYcvX8FsnbH8DL5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=cKAVeKJv;
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9734606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9734606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=cKAVeKJv
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261204151219a5ff5e3f3500020784
        for <devicetree@vger.kernel.org>;
        Fri, 04 Dec 2026 16:12:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=1NUjIDjL33b9e2iO8xn8c5XpD1qvIGRvkjFr7Aqf/qs=;
 b=cKAVeKJvP8wk/ghBXQYkV12kjcbApXM6KHglas6AfGEvvmepMQK5Wbeeest/r825fdkkVN
 xwlb+sMh1UzJO1BwaqtptF1IwLblKYGUbHcA/LLq/5oPPC5uaJprTE4mmG7uMPbdxhRWurV0
 HRjACqM8GL82ga1petE8SrZJvLevGRS/4kC392scfe1oJ4GDnW3L4h1fBUlSGATgEUC7uUsO
 dhzzT08ERTM8JqD7WA16gs6U5t5J6g/ccHA60q8YLmAYuUzM8135Xf38vqSRPOU3ZrFIAlcu
 9PKl1lJJxT7Pal04p2ay508+iIBPqna5oRLxpqMSMxWUK01RC5OHTjCg==;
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
	Andrej Valek <andrej.v@skyrain.eu>,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v2 0/3] drm/panel: simple: Add Techshine TS-P0700031A panel
Date: Fri,  4 Dec 2026 16:11:58 +0100
Message-ID: <20261204151201.515408-1-alessandro.zini@siemens.com>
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

Add Techshine TS-P0700031A panel support into panel-simple driver
along with the required DT bindings documentation, including the
vendor prefix.

Changes in v2:
- Set .size to the active area from the datasheet instead of the module
  outline.
- Set .bus_flags = DRM_BUS_FLAG_DE_HIGH to match the timing flags.
- Subtract the sync pulse from the back porches and keep the pulse
  widths inside the HX8282-A range: the default mode becomes
  1344 x 635 instead of 1345 x 636.
- Link to v1: https://lore.kernel.org/r/20261125101936.103094-1-alessandro.zini@siemens.com

Alessandro Zini (2):
  dt-bindings: vendor-prefixes: Add Techshine
  dt-bindings: display: simple: Add Techshine TS-P0700031A panel

Andrej Valek (1):
  drm/panel: simple: Add support for Techshine TS-P0700031A panel

 .../bindings/display/panel/panel-simple.yaml  |  2 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 ++
 drivers/gpu/drm/panel/panel-simple.c          | 33 +++++++++++++++++++
 3 files changed, 37 insertions(+)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.56.1

