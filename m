Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255723;
	b=chFaZBdyJrOvDlKC7lg9/sHycaSzZUmBKrVJ+FDW717/3/n2S/XmHexipXRSigQeNZJo
	 VakMmHotz8M0ciH/iCH71ENLLU/EAfawZntDk4Q4AMuaVW5q3TmpMpSDlrE8NS89zpBua
	 nZsO1VF8rxLTw6irddPcLcMfVDRIFu3AaR0vXJhKQdUfp1PlY83DMev56X7vxmDDSGlYE
	 Qv93hqEI9EU5PGVwMYVM3hirRf8wH+aEGV28Om+DMyt3g9OVdGc648cwVzU7oceFplJje
	 /lNYF0EDiVC/LHWFGHc+gjmtDTuYLAA2LEprakqguzfJ+7OJV2cYMaUrYYF9LJxQ3rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Ew29+h1nCKlFk75SJso3OuVnks/bjbJxvQlZcKvt9E=;
	b=fjcRpF7NtU2RSBqmxXSz2g8t03p/kKUgZoaKjXrPO8OvmROuILcYqgrKj1X9NUf4Ww2j
	 hzL1uR0MGcv6YK1Plz1IZniVctC+oMpENrb8NUNoOOO9nAG8e0mvXa6CK5u02JzUamWeH
	 kZ7EPYAMU6Xftb4Fl3Ek/Y4IJXkkCgwOA/FSXpFbgAWj3cppH5XEkQgPaDJZwi0VqwHle
	 MAKU1LRjAJj1zDmDB5KQ70GFQDz/7NwmVvcYjxCtCvmBUDLgoNAtN1fDatlBFKOII6Ih0
	 gHPXIPBuiXPksggfGs6/b2TSJXkXaA6/nHSx1Oytvkya4ycVvDiUuyuzdZDHjEjrm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cl1tAK8E;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401E1606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 23:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cl1tAK8E
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so118869235e9.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255722; x=1796860522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Ew29+h1nCKlFk75SJso3OuVnks/bjbJxvQlZcKvt9E=;
        b=Cl1tAK8EiN30nNKBvpsRydWk+EhRkV7OVkvNs7Dy5f5IvPCnbue/ihbXb2Pf8gfCKP
         765S18xa2ava41ijWx7jDArESZ1T/omHZpeVnMgDTjJ5zMDxLIgjFBH/625bTXNkB+vf
         Qu65UwnUcAvvrl+5WytHeHNtRid9Mkuv6PxRbpaEjKjucjRaUwpNlzP2ut9QliYQ4N0I
         Mb9xRCDW4S0VnX8s/MkPOL97n7AtTmkOoZmUs0sierThm082Qvj1Evj/ELS/20uNd3kK
         UmcA17U6q9UrnUvZqRlX3FUOjelSLKh6v71nFYs6fw2LywGpSqbhiC8QcFgQJmTtCZUn
         gaxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255722; x=1796860522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Ew29+h1nCKlFk75SJso3OuVnks/bjbJxvQlZcKvt9E=;
        b=HkXdBvdNZdqVrEuQjSoi2nxCtM0nNXBxHYkQyLBMGnWHnXZvJ3dxEpOB5ZMLwTR8Ey
         cGtYvGpgwGDze90qRKYOgRxhyjxtEv1qE5m+ZuuIdDur00Grw5KCpiI89htHbjp/gS5S
         w87Hdu55ZyrxdFjwhWtzLdFmbiVTqOgJLEkXQBFjcH0DzfVfhkORvj7a9u5wFMThMqjb
         3xLNqm/HMD8yTXei7vJluGol1/jQN/eVnGzWDfath6sE+Gcw/ubojWM3Fmu2vDnRMJDj
         M14xFYzyp5CSCYPnM1Grzxvac4iZdZJx1mx02ocVNIwxCXplxtKHNZD0ASavzFU33mYf
         nLVg==
X-Forwarded-Encrypted: i=1; AL+hErHxbz9RqCXEyad0Je7TKUyqGennFZF7sC61WVkaPZ9NoXsQz0rkW2XnhPsYxvQuXe8jNE6+/gq5WRmq@vger.kernel.org
X-Gm-Message-State: APuU4Z+rhlBp5Ek7tcagQby58UqR6XYSHFdOTlfWOR3sk8KbduQS9JIH
	EfBT1NaBsjSKfZ2Xow9pPd5Fh1i9aPHiyO2nbAk8OzunZvnsgb+8TQo=
X-Gm-Gg: AZFdTZcLWUl6zOfaCAemaPQHEDVwUQbVSIK2FrWDiABIjJ+MOQZ2jTYu8N5rQWmTG8L
	qZcAONncPFRn5vMkLob6BrMvNbPgCI5oD6cFbxfj3qbeNeStc+MA/WLyFNKqkeP4Oui0TS7tfgx
	u6z6StezJ5dfl9FR2qsVVl4kknWEXz3gFrS0qdpYKZ2oIyCCTsA8JLJxQNUA5FhwOPx4YFxzho1
	rjDrg+t4lt+ZPF7U2tvwqBbVKeuxdYGVoxA1h9Z6WjMg6FO972qkndsj7G2NAKTdwSz+99vIoam
	gy7X2UIldePpDV/eof5LBpCoT2OwKF9JP8NZzL4ygvlUtCe80sCDG1sx/BU6GTjtDicaL9cIvD4
	pXHarJILGOZeEtwbX4PU5mD+S7unuNz0QiEazqe7AKcZuCvJKwZC0KaisRwTKKI5Z/29VfKXHFc
	63jWrpgySEQ/eFMBqDUx0t+tYEPKcCpQTD5PJjCwaNxJGX82TBAfYij8qBOwDHtwvWjKBeAO+kj
	3HC0qtkJSrzcmnOhTqDyMqkmdhXNGTOaXdUuj8LGtTTZo7flcQIvN55tKDmkOFd6HXDam8S3Kzf
	9sMq62q6Ee8AV6DjZ+oA+ewgV1m32ek4HrzHIYN5XB7Rp69nJP2cFvfDvWrsl9rL5AvinkZR9Wn
	MrK2PLmQF02aYLDXI2HoDL0Ab8by2uEyYff3X
X-Received: by 2002:a05:600c:6383:b0:4bb:c0b7:6cb4 with SMTP id 5b1f17b1804b1-4bbc0b76d82mr250541835e9.11.1796255721676;
        Wed, 02 Dec 2026 15:55:21 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm25105385e9.13.2026.12.02.15.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:55:21 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 0/2] drm/bridge: Add Lontium LT9721 HDMI to eDP bridge support
Date: Thu,  3 Dec 2026 00:55:14 +0100
Message-Id: <20261202235516.10007-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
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

This series adds Device Tree binding documentation and a DRM bridge driver
for the Lontium LT9721 HDMI 1.4 to 1/2/4-lane eDP 1.4 bridge chip.

The LT9721 accepts an HDMI 1.4 TMDS video stream (up to 3.4 Gbps/lane) and
drives a 1-, 2-, or 4-lane eDP 1.4 output at RBR (1.62 Gbps) or HBR
(2.7 Gbps) per lane, controlled over a paged I2C register interface.

Patch 1 documents the "lontium,lt9721" binding, including power supplies,
reset GPIO, OF graph input/output endpoints with lane/polarity remapping,
and the DisplayPort AUX bus.

Patch 2 implements the atomic DRM bridge driver, registering the DP AUX
channel (supporting both Native AUX for DPCD and I2C-over-AUX for EDID)
and populating downstream eDP panels via devm_of_dp_aux_populate_bus().

Hardware-tested on an NXP i.MX8MP-based platform on a v5.10 kernel
(driving a 2-lane 1080p eDP panel with dynamic EDID mode discovery over
DP AUX), and forward-ported and build-/schema-tested against linux-next.

Changes in v2:
- Use of_drm_get_bridge_by_endpoint() instead of deprecated
  devm_drm_of_get_bridge() so bridge.next_bridge holds an owned reference
- Fix off-by-one byte count on partial I2C-over-AUX writes in
  lt9721_aux_transfer_i2c()
- Set DRM_BRIDGE_OP_DETECT unconditionally so fixed panel detection
  overrides upstream HDMI bridge detect ops
- Use designated initializer in lt9721_i2c_ids[], switch to
  devm_mutex_init(), and drop unused client field and headers
- Link to v1: https://lore.kernel.org/r/20261124191803.283266-1-gianfranco.mariotti94@gmail.com

Gianfranco Mariotti (2):
  dt-bindings: display: bridge: Add Lontium LT9721 HDMI to eDP bridge
  drm/bridge: Add Lontium LT9721 HDMI to eDP bridge driver

 .../display/bridge/lontium,lt9721.yaml        |  169 ++
 MAINTAINERS                                   |    8 +
 drivers/gpu/drm/bridge/Kconfig                |   16 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/lontium-lt9721.c       | 1637 +++++++++++++++++
 5 files changed, 1831 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/lontium,lt9721.yaml
 create mode 100644 drivers/gpu/drm/bridge/lontium-lt9721.c

-- 
2.25.1

