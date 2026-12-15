Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349146;
	b=FMAknqHacL6H1dzpluNBGBTqtfEE9Yb1BL/J6IzYvLkBG35Q5ReBG04KQeGEfT8mDGDI
	 pdQEpGrKmj6Fa+tmLZcb2C83REkC2Wj2ikm4r+QkHsVDdWnUR7e+LZ94irVPMyR4uEmuq
	 EpWxLrs15Y2ymyXPz5cVjuteYI+1jj4FRdwRA0iRvrQfmTSzJSUKcRuj3Jp+7F/bSwvso
	 qf3lZwKQjmtU1CBHg5lB76JLHOXzLy0e892EUByfK/2Q/pnHry/t7OqncHq5XKZkKfIHx
	 0/H4T9WBdKbCnWLJ+c7WXLCWf3cFnQLShFaYJMamVu9Li+OAfK01r43KxpVe0qfC0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349146;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=n9SbmRiFrqK4awSCG96WR/h9Wk1i1YCInzHfz5RGD5w=;
	b=cQRQWJazZfi4StPJVzj/bZYlGmfVUHfoGzYalE4dzHfQJnOgbiNYDsIXKMwgaoqyQXyv
	 YCfILnBmeIZVqs2R2K42NoCKugiujLeY7lqnxK4kGORIYbCTlXCqBJmLX9sKxYStHvFf6
	 EX051PehbIks+/e51I5vPT946dhNlhFOfsWr9S7xYG84KBMOb/T4HVn60wyYvB0dZ+5Y2
	 jLVqPC4nyIkCqcbTDWTs5KyFqpixzFMRDuyDd+pxBqtYc8cpV0ZWRia0QdY1LUWjXRlqB
	 jPD77DM/kZjSQwz0pyhKMFnrkg6CA/qwEDM9prAUpYAMXcFgdacQgzfuTAowgzKA+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=Vfp6kXQP;
	arc=none smtp.remote-ip=185.136.65.228
Received: from mta-65-228.siemens.flowmailer.net (mta-65-228.siemens.flowmailer.net [185.136.65.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBD5606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=Vfp6kXQP
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id 202612151538545d3d9b0151000207df
        for <devicetree@vger.kernel.org>;
        Tue, 15 Dec 2026 16:38:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=n9SbmRiFrqK4awSCG96WR/h9Wk1i1YCInzHfz5RGD5w=;
 b=Vfp6kXQPlfU2Omoqx4rR/LzYI6X6kXZ3JMWZsQ1jO8zYUiDmfiDZShanZgcQNxgk31R4/s
 Nee5smgUN7hrvW091rdWrMIixwZX8Y1KUZBV+qUbFxi01/n5LZvHrrRJh660/qGlJKi91PXF
 QXEMgeZZfBfkxWmsfyQDizETb3kqLeeS0lDnHUFTy9amlpQpw+aHtN0OzMmpPWYUA3D0aQgM
 53Os+59buI9xK934CSV5G+bDf61n1IOR0BoqT60NduRCxhqPiVU+E6aNskHwdQpw0IaB3Ted
 t9G6pb9zFXcsxPaaGuc9DZ7iyjAFdRERohpjCBn6Ibis1qnnRs8hPhuA==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	thierry.reding@gmail.com,
	sam@ravnborg.org,
	victor.liu@nxp.com,
	miquel.raynal@bootlin.com,
	maudspierings@gocontroll.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH 0/2] drm/panel: simple: Add optional reset GPIO
Date: Tue, 15 Dec 2026 16:38:38 +0100
Message-ID: <20261215153840.352578-1-alessandro.zini@siemens.com>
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

panel-simple ignores reset-gpios although its bindings accept it. One
in-tree board already describes it (GOcontroll Moduline Display, BOE
AV101HDT-A10); with this series its reset gets driven for the first
time. Two panels we are adding need it as well: the Goworld TFM19048B
[1] and the Techshine TS-P0700031A [2] have a global reset input on the
panel connector (active low), and our boards wire it to a GPIO.

Reset in panel-simple was tried in 2019 [3]. Sam asked which simple
panel needs a reset pin (that one turned out to be on a bridge); Maxime
suggested holding the panel in reset at probe and releasing it on
prepare, like enable-gpios. Patch 2 does that. v2 [4] got no reply.

None of these datasheets gives reset timing, so reset is held a fixed
10 ms after power-up, then released before delay.prepare. I can turn
that into a panel_desc field if preferred. With hardware state readout
[5], the reset GPIO would need the same treatment as the enable GPIO.

[1] https://lore.kernel.org/dri-devel/20261207150206.561354-1-alessandro.zini@siemens.com/
[2] https://lore.kernel.org/dri-devel/20261204151201.515408-1-alessandro.zini@siemens.com/
[3] https://lore.kernel.org/dri-devel/20191213181325.26228-1-miquel.raynal@bootlin.com/
[4] https://lore.kernel.org/dri-devel/20191224142134.22902-1-miquel.raynal@bootlin.com/
[5] https://lore.kernel.org/dri-devel/20261201092651.240295-3-maximpedraza@gmail.com/

Alessandro Zini (2):
  dt-bindings: display: simple: Mention the reset GPIO
  drm/panel: simple: Add optional reset GPIO

 .../bindings/display/panel/panel-simple-dsi.yaml |  2 +-
 .../panel/panel-simple-lvds-dual-ports.yaml      |  2 +-
 .../bindings/display/panel/panel-simple.yaml     |  2 +-
 drivers/gpu/drm/panel/panel-simple.c             | 16 ++++++++++++++++
 4 files changed, 19 insertions(+), 3 deletions(-)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.56.1

