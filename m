Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245957;
	b=WkZKG51uJRKnNIJEggMv0COlBEsE0h7+AkLoLWEsXLhzmBeppKOZMaJEUS7QoyGW8+RL
	 vs4K3+8UmW19f2jUTlb0wYtZE0o4vqW8erB7QnPOZqxKQd+509m19D52W69yPEoB/zvUr
	 2NlIw8OC3XNnRp4QTGGIb0wgMiqsUYikvtAUCNF1tHAxgs1xTV+z3dQH/RJdNfnRWZ9gw
	 KqxijU8Z9RL8uHmLn0KjxhwdTMhfzMJRJWFAFi3TsuuCACUwZgK6gh6BGdci+fR8FHQ+E
	 OC4U/gLZvyF2I8AHDmfI6gTEJxgqLZ6BHFlFeQCxdeFb3Kj1tEwEH+871ke9Gg7CXOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Xkk/Z06SQfDk2kbPhj/FxVgq9+r3h9DwCadZe6/zRs=;
	b=S0+JMbgCk2IU3SLgr8c/iv05eMpskjE8e5bLthovqYcY/0BAFXvluVD4FCA+ajobR8Px
	 yCm5+pyqSFG3ofFST+egbNtZkKIiYMNM7x+mOS2f/oUlaG882WirFjXj+D9qVRMkI2aHm
	 yJnWXjer4ADtT9heHRRYI04GT51J3j32ZFhrCYyKUj17XwJPD82RFIU8ZORxa4er0nDfc
	 C+ok1HMfIAnEsoEsGQijYwkunl7ybvbaARIic01wo/5h8w80MaIT0D6Y1bM1H1/lBOCiB
	 a3aH3hggj85yBpAvtwQ9kIT2GD+FQUzaDudcWOdzbJ6J3VZksCCdi9ItKtf9FZWHePQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTSJz31f;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20FC606A32D
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 21:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F20FC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTSJz31f
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so142240805e9.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 13:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245955; x=1796850755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Xkk/Z06SQfDk2kbPhj/FxVgq9+r3h9DwCadZe6/zRs=;
        b=lTSJz31fe1FzY4u2HyySlKkTqtaFp1zvUIoZPfALLtYzVHCF/hZWej0zU6pjCytxK4
         7vOtcZYqMQmR60tj2Mkb2sE5ZP2sGpGEILFVji1UBm0B1b/x85VLFFni4qmYCFLjyz/+
         leeLMXWOnDIEShE95tdO/XelAoWm9AGZ4cs1PbiiMuelr6ZhzaDpgI+MpwcLDWQw1ZBB
         4li3V8SP4OvQpSikNQ1hF+Uj0yu2D0DpY4FhHmCjfhjPhpLXHEiWHEfrmfAmeGarAFer
         wW9NAPZ5WpEqtaoA9sWK5jwPzTO0P7T6aSBciMPWyuEfYFMw1Y2NtEHjxV8SU0HtbQB1
         pKng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245955; x=1796850755;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Xkk/Z06SQfDk2kbPhj/FxVgq9+r3h9DwCadZe6/zRs=;
        b=cw5agBG1lYmxjFRcvoGth0li923sPuwM7mLUPyoH8rk7KA+HzfVvstYHoGjQz5vyfj
         u8GmUpcKNNbkvJpMJXZX/UDlvyiwTYhnKaCbB2QugXWe8yAIlI5MfF8xuZGyuzXQZBHG
         cmBR3yyjNqT2rH3N1UfObO4q0BikOmQblCD1krJtkM+HqlOAOw8/kRjLISJQ42uaRQYK
         yscCgEta4sFyXHYN8xO11hEtajQmaX1/m2Qq49FizHNVbFL5OUzMuSFVR0mQGLjVCh1y
         RIS7NGVMl1ZspJS2pWcM46egesjK1qL6KL4+ClLRKz5jPG/8Td26ADjIkC2DVEdsz63c
         QTVQ==
X-Forwarded-Encrypted: i=1; AL+hErFj84fgsUNDMsU6VoY1stW3ivK2itfOcVVhpGb/I1hetLxof1aci0eubKN5nExFW02hF0IBNBYi5u+p@vger.kernel.org
X-Gm-Message-State: APuU4Z/DssPF2z2FCIdrvDleUEfmUSS/X6Ya3NvfG/0R/lp61l64xw6O
	po7+HHyx18ySeXXgUUHOxPb2Vd4L02d/F6FjAdj0Q3c++5sgGDFuO2sQ
X-Gm-Gg: AZFdTZd3/9Q3VcKFa5bHzV95E4/8XQQl1/uK2ay/svy7SRwVL+zptEozI3h99dE3d5I
	BpxlZ+A3Xu9bloMSXOgslcPE+aRbGAmjmVgzmPjlxIG4s1EM/tPro/TwG9VCw9ArBZa3mH5JDxY
	7z+98zp3vnkNgLWH3wU62cYggfG88BG5AKLU9BI6WBKH1tSeRaTU7c+F5pLHIn+BJbMQZpBjBCD
	pjx1pFZFC2CxMVHOtAX8XfH84HOzo+cku/DkfK6p6Nr07LHz6xQPMlJkYfrI6djZGPFH+p64iaU
	qKu7X7li20gBjhlRwr7K2Smg80SiCzveLla31vE7GHYPIvPQ54JuVD+XI6SieRhKRPqVgY7BCD4
	BRM9r9xB0JIcYqioyZVzXdKK1rhWWH7J6m3qTo88l8G7mCAGe1BoBmm2jDyDHsQPJZ6Wa8AKscr
	fiq4tRzz+JyQLcAX5Py+4o8GiLHZ5v68sPG7Ob5mEgsIQxa1HYQHzQKtrEEi+xWE+QA0FLHQLbz
	HjqJu0xUI2Lpwzsq25IrdsOYLcARLcWjhVp1Nyz/6Pd5eZ7xFYRM+PcLC81kGk8Qr7DJj83CjU7
	6F/gl6ImiLkxNWXR9O2ssqv+TJMtVz1msxDRVzTddahcwbYvLh8f+Q5/6qT9rYFisRDGbDmfpNn
	p/WJAaNsiZSKesCgFkh+kmkQ0tBbIp12irU6ZLzW0VyLVpVWy0A4Iqks+0Se54skx7nADDrdUQM
	TUjvJTDGqWGqoJ
X-Received: by 2002:a05:600c:638f:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bb8881a2bbmr766483795e9.17.1796245955200;
        Wed, 02 Dec 2026 13:12:35 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:12:34 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pierre-Hugues Husson <phh@phh.me>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: [PATCH 0/3] drm/panel: ilitek-ili9881c: Add the GPD XD panel
Date: Wed,  2 Dec 2026 22:12:30 +0100
Message-ID: <20261202211233.3024959-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The GPD XD is an RK3288 handheld from 2015 with a 5.0" 720x1280 MIPI
DSI panel driven by an ILI9881C. This series adds the gpd vendor
prefix, the panel compatible to the ilitek,ili9881c binding, and the
panel entry to the driver.

The initialization sequence and the timings are the ones of the stock
Android firmware's device tree. Pierre-Hugues Husson first used this
sequence in his RK3288 tree; he is co-author of patch 3.

The board device tree is not upstream yet; it will follow in its own
series. On RK3288 the panel needs "drm/bridge: dw-mipi-dsi: let the
glue compute the hcomponent lbcc" (v2, under review):
https://lore.kernel.org/all/20261101143031.880389-1-romain.tisserand@gmail.com/
Without it the DSI line timing is too short in non-burst mode and the
picture breaks up. That is not a build dependency.

Testing: dt_binding_check for both bindings; W=1 builds for arm
(multi_v7, =y and =m) and arm64 (defconfig, =m), no warnings. Tested
live on the GPD XD on 6.18.60 with the same entry backported and the
lbcc v2 patch above: the panel initializes, runs at the 448 Mbps lane
rate the Rockchip glue picks, shows a clean and stable picture in the
UI, and comes back after suspend to RAM. Burst mode was tried again on
the same kernel and gives a striped picture, so the entry stays
non-burst.

Tool disclosure: this series was prepared with Claude Opus 5.5
(Anthropic) as a coding assistant, in an interactive session where I
asked it to prepare the panel for upstream. It regenerated the
initialization table from the stock device tree with a script and
checked it against the table running on the device, and drafted the
patches and the messages. I reviewed and understand them, and tested
them on the GPD XD as described above.

Romain TISSERAND (3):
  dt-bindings: vendor-prefixes: Add Shenzhen GPD Technology
  dt-bindings: display: panel: ilitek,ili9881c: Add GPD XD panel
  drm/panel: ilitek-ili9881c: Add GPD XD panel

 .../display/panel/ilitek,ili9881c.yaml        |   1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c | 216 ++++++++++++++++++
 3 files changed, 219 insertions(+)


base-commit: d7248c50b2b09f2680071b0b6d02ce9c2a569f5f
-- 
2.43.0

