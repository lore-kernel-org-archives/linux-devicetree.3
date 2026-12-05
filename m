Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431888;
	b=oMWlvZQVFVT57BmZG5HNhEUzOeGgG4aNfNL1j8cmjT2yP9qiPxnSDq5JGux4viSV0J8V
	 90y7gYbq55tc/m4ETXoL9KET+6t67doynjeRElZ5nfvvDm9OfBUtRaoJp2VSaDyjhCEVG
	 /5M/Gt7lHqydNLh5CR2+LleFFhebv2Czfw7JSjyH4zS1nti5TwO+AaBfKqIM6sSy2cIcQ
	 I5J1K/fKvL6lbPPzh057ZVjZb9pDlpmuLm8W/WvWkhoxVy2dMMbW0uYPx/7800DXaKa5o
	 AE9vayd5ibDzuhR9/CZWiZSFC2XD17Fm2LvC1bdGpOGoGOJfgSQ7Qcww0JApgGBaEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
	b=3T/isHKkqKc15zoAdlykn+H6Q+gmq3RK+OwMupEFiuEgXeHJowd/Q4+cpC7knRuMZ5TR
	 jFetaO3fgdryFyLGeyZn/lmwLDITANtHMiaB3ZHJb5g/B95OVG/pLUX88l/Gs4IvkMupM
	 Joo4+z7ov4WrBYSmwHNBr8Ts9hFI4imLGjEUlNQt8eqlSb/SXizLm/fS2LO8iE6LGTfPI
	 Xm/NEU5ECeFHE/n2k53mBrSptQ4dMFKgYTfTRfDiPHHV62F3YtHXYLGziLQU4uIWfrNhM
	 wdeTYSWQgHOvz5DP98xZ10lTGAm3F4LX4OVLcK2UuXVyQ5jVSQu9g4SxHRZPHTrb9bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7XqH0iv;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10759606A32C
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 00:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10759606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7XqH0iv
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1040838f8f.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 16:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431886; x=1797036686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
        b=W7XqH0ivE0BWFJ8cFBcEFD9ttJVyY6eI/Vq7nLOXCtVqr8i15OM3ojrWxzidD99AXG
         QeZl4nbQAhx8auIspangzPhvfMwaQd4auTD9yqseVU9lzIko5jqU+TUtxPUI61kabaIi
         22Qor1ZxMoxhoFgz+CL0Lb+cRcJT5hlUo6e+ghpql7bWVs77QdyP+HcCu0K+4a3naHka
         T47iPNMdWqWit4fUAZTv/qMwhOqmqwoqL9ckuSD8Y5sTd/ACRD+O2fwJQQkiZ9tCFETE
         fOxG2WHaKZd95hy9NoWxAJlVJ6UXS1DfMaVXHi2hA6HlnoeAZ8QMyNjroZrIgc8W7zaL
         w2FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431886; x=1797036686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
        b=IE6dLpRVOzQUOmqnCq1qWMPQFOGZELVhFtwjft/5b79GbpMqQdyIY+mhQXFqL9LLqV
         rSYYpRNnQYYPpoegnMCVov2PK2xZzpzOFl6IRI82RRFzgZfIFCUFGHqV6ou98DtIpFSc
         gKo1Ad0r/v0s96n0nOtZOLVCR2TRp0yFueZIkWpZVB7D637jqbWJcUuZ3/jxtYkJzmAe
         WEd3aM8HXvdp3YuFczp5xAzdLwM7iyZeIt/n+l9iUGvx5KL626YduFz0H25jm8/otVHB
         YFldpbefH1YVDnGJBNL648zwCRHXQERhx/dGCYCOWJpRRDTSN6exClFxRDU+fkUzsFJk
         THQw==
X-Forwarded-Encrypted: i=1; AL+hErEfR9FhOwLc2z/9kJhxaEsb5EumMQ365rWp+BEBTf/jOMQBwpx//dxT43GLtlHv0KjiK1ETJwKFbEio@vger.kernel.org
X-Gm-Message-State: AB4q+uFPpRMwTAWyfkHvcJd2jz57V3FEAKeIy6BmdyuMSKgG2uW0VFOF
	bV3y+R6SIB0Spc5umnNAktfs2988V3pXpzqC+avnMmDwSqsmr7eozul0
X-Gm-Gg: AZFdTZeLKnrMARDzXWIaRpg96esYTVxdVMAaX0yanJhajqNIpyCnzHA8XTDiiQMQ7JQ
	Hb/iRShvZw1p4iAkg7Xmf3ByE3Bj8b3gGXTQru7ySH6Btx84Jj9dougtaz6Uk+ZbfSoLB6It1fC
	xDj9uQ5dMmkjQviKcbqzwXkFMl2mITmn5y/bV+jRbajJis/LXMNJgOqm3BHdJNmoC33Rj3UYtKQ
	xCEDGqdBPfF/mohPbreu7Qbflyig+Y4HLTe/xYQf4hD5yvVZ/cUjLH2fzAlXWvAodKWsoUCmf+c
	twrMYrULdXdD+epnkOPTTD6PKvNkfPHgxfw7awrjmMFJSU2NNtSXOQKv1lgS8JDfosPNvbE7ZcG
	6tGowU5g7pW/p8vWj4paBuKHWYmJPu1Kcy0VIJ4w8fXyni6mosfj7qY+vVAOW3RrZVOv+ccxHXH
	XySF4l/BbLhlHHED24z22psfmSDRCe5ecFGfpujqFJ8agSud6t1/4YL37VeL3VOBMoHdlylrMhz
	dGO9/KUnr+Ftn9tHAa22P2XWRWUxaEWunz4KxFDOLT0gGKGUx5vudjtPtHqkcZJl9kNuyw6CDai
	KZ0p3MwOFC1TsMEbwqbFHDHqe8ZlrV8Ga6ogNVwMd3xbcIoYRm7SmyxHc+CI+kXgFpDVidIdt3/
	meKSECGvNgE6QFVm/mGxLxnaQB8m6feS6mZPiY21UPPVZe5HaIMq2mT/JNGuT047kw5G4zBzjk1
	v63lCyZiRE4BfJTL1zFo7ASg1A
X-Received: by 2002:a05:6000:1886:b0:4bb:5041:67f5 with SMTP id ffacd0b85a97d-4d1dd3af7cbmr8518558f8f.0.1796431886256;
        Fri, 04 Dec 2026 16:51:26 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:25 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Date: Sat,  5 Dec 2026 01:51:12 +0100
Message-ID: <20261205005118.884885-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
converter and 11-bit brightness control over I2C, used for the panel
backlight of the Nexphone (QCM6490).

As suggested on v1, this version adds the AW99703 to the existing aw99706
driver instead of adding a new one. The two chips share the programming
model but have different register maps, so the driver is first converted
to per-chip data. Following the binding review, the AW99703 binding uses
the standard led-sources and led-max-microamp properties, and the
AW99706 binding gains led-max-microamp as well, with the vendor
awinic,iled-max-microamp property deprecated but still read.

Patch 3 is a fix for the existing driver: the chip ID was read before
HWEN was asserted.

Andreas, your Kobo Clara 2e series [1] adds a separate aw99703 driver
and binding for the same chip. Hopefully we can settle  on 1 driver,
please test this driver and let me know if it works for you, or you
have any other ideas.

[1] https://lore.kernel.org/all/20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info/

Changes in v2:
- Add AW99703 support to the aw99706 driver instead of a new driver
- Drop the ramp, transition and mapping properties; use led-sources and
  led-max-microamp
- Add led-max-microamp to the AW99706 binding, deprecate
  awinic,iled-max-microamp and keep reading it as a fallback
- Read the brightness properties into u32 variables
- Assert HWEN before reading the chip ID and drop it again on probe failure
- Add optional vin-supply and label

Luka Panio (6):
  dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
  dt-bindings: leds: backlight: Add Awinic AW99703 backlight
  backlight: aw99706: Enable the chip before reading its ID
  backlight: aw99706: Introduce per-chip data
  backlight: aw99706: Support the led-max-microamp property
  backlight: aw99706: Add AW99703 support

 .../leds/backlight/awinic,aw99703.yaml        | 118 +++++
 .../leds/backlight/awinic,aw99706.yaml        |  10 +-
 MAINTAINERS                                   |   2 +
 drivers/video/backlight/Kconfig               |   6 +-
 drivers/video/backlight/aw99706.c             | 434 ++++++++++++++----
 5 files changed, 488 insertions(+), 82 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.55.0

