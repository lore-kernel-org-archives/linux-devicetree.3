Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704848;
	b=IaUhJ0x829/0GVWCadzT4Eu45mDb1qxX9qnGoL8siXX0caBh6fDwBt7byBJYHR9EZOVQ
	 BLHHvJxukGJ7PP+YD4WYjixlTB9QkguQqa5uy8DfRxfttSC6XdAla8SYjXiVsXIB6+Sh1
	 6vVnekpfnZW+1ILBLy+bmgZtN5nxD+/XMY5TfrPzXqB0P+VPzHApJU75nAGlBTQICY+lu
	 OBEkK6KsFPv5pP0Jw07imn9OqIqE7H7Jv/Su+vOuPjBDqVUJAxUvmdK5VDgb8NDL+MvYD
	 vwtsgGeVo3Dcw43F6W+1Z5BRr7Bg8p1ADfEoPndGhPI7qUaYQT4lpTBIQTlbUzzkQlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
	b=ATYdzak/k0oNjSrlG/PKNWoy9ymGRpJ9Bcm5RLXhFcQZa1wyTF3ShcMTYgm8WGEulhF5
	 FGLykt/JUJd8mgqDlbCioTqM/8bPnAsavztHDqzqvg5ztRY8sGb93Kj396dEaEdeNorTQ
	 ySpBKTCWqPJ6AUd8RTCnWGlEXsr0PhB/V+7YJt5F0MXqYe8+vck2uQ5ov6KePHJrjVbJi
	 YiwcIAbQJoWUz37Ug4Iw5WVC6bA309iKdBpe1hZ5IPVrw/whQX7lLQCJ0iefZ+qS3egBn
	 B6iMFNaPZBQis6LJmkSUCZJuda0sQnLDMmV9RyHzCvKEOWAYS4u70TY0kg3+tmw8GKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=eacA8utP;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE323606A686
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE323606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=eacA8utP
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so10435848a12.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704846; x=1799309646; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
        b=eacA8utP/zaaxoXetyb0Px5f73x5jhT+uGeHE6bI6wJPOO+RF1PVkJ62C0qfNAK3VA
         ZSdJYS1AeyV1oRnZkRt1Ea2kdql6Y9bHpGnezy2aLBMlvEV7NDf7cBnW+7SyRdfghyty
         ExPQ9nCqAxyvAt/g4hPYLX4J1g3VSaoU4G7F04od2nQ3ZmTaV2oNkns9t4h3smRH+W+4
         R5ZUkA/rCitvUEt5R9l9iGcx6hqmBakysmJB2Y5Ipa/B+nE/+d5MkbEUr9CpbQO5S1OB
         vNeDEOX+I+ZDhiJbU8PKMWGuKz9yHVABTAoECoOD+Q9+Utu6lLuKys4thtWMgYYrO1Sc
         meIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704846; x=1799309646;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
        b=F9wXtxZK9L6sHHfCZg1eaT9AQRWCxZKts9CeZ/THWDfhzPJOxWuMEWhacpDPWFo4tP
         ySs02ZfFh7Tg+ADn7vf029PZHfB4dZzXm/97x5bYQHxth2VGBXqt9r4qOy+t73sAHcSe
         xYYDFeB12C/+3qUc1jgJY3pW+M0ZtUqqSZdlky1MV3+MoeucNglotS/n1SG1zHyNPMbB
         IGV/hfW+eVTRQagxDUsnoDLKkJvwhd2aJu3ZOly6UCWPr2PotnHAkCHeEbcGsubWYpoj
         iSBodggk7ohFX2r81hE2KwwhQjbUcJYM9Ou+nkv0OAiiQT1Q5WXZaEW1Km2q5wcGj3nM
         vq9A==
X-Forwarded-Encrypted: i=1; AL+hErEAQDmoOUwvtHiJANTSoX4SJDGv+Cp420g+izrrTN7/4xrzLRWdolqeW07Pi0P0C7cl6olF7i2A6zZ6@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ+608m+q2OtBk/3DOTlJhScxy6r3Xl+Y7TZ+FziDqaOcKmeZL
	ggHhe1BK9Moq1JJK0J1HttPnOmex+4siBS1Lm6Snoxg6jN7IRvEo1OAKyWUL/AOxudk=
X-Gm-Gg: AZFdTZdAx5hcXY/5bbbb2/kw4IzX1/T22o6p9H+480O6RhkjEpA81GQfBvYQZKZ4/X8
	qTgvP/DU65CMnn8T61G7mjgHujIMN2pHQsqDNq1qTJ7FRpRD8L7F0jFpWa6eBF31tIS7O/xhBtf
	hz2xq071sbCvk5wWwoLmxgmAT3SJbNlzth9MHi6oycLJwoFtA8e/O0c6t1Zt3dawAg3E/9y6As8
	Stacx9eBMRJicG1Ac9ZeAfcV7x9X+bJe4jhMe1tZ4ITSGrAxUw88EUkgsxPDeVL6uCKnq+1SnvX
	eL/QfOpctjk8zEtUpWRL/2+84IKs1Url+7Y7y19tXPeMz2Y0YaposJa9JbjO6Cf6Q07eYInmvZm
	Y6rzfQrSYjdHD0/tLoBCXtcvHt5QtkT8kaDWAfgzuPBB58UD38GVe4RjTO53Ue2M/FZEE8R9S1x
	O7vbdUP6zDmmLPE44gnC+14G6t3F1EFOClt8jvxLR+YUhPq+lvcdbGIWveWihvkIYcHBwgbX3YV
	/Z0KOM/RwsGUjMSWinbkuGlzAbB8Mys2NA53n7ChI6PVMc/8cjq8WlBgtATaCO+6pKANhJORa7I
	Koy3tCYK1P38Z5ediWdhE0xio9nnLUDaRDK0nfKRkVp+b6ZYQ4E050hVXQQ9d5gXHFUwHmcSME9
	ajyr/JS78b1Nmtv9HY3DEdxnGwXENUgxausVApBd16ip+IkeCTgHyHPJTxlfLKiUYi0q6E9l8O/
	VwFA0QXJ1UTOQwZDnP
X-Received: by 2002:a05:6402:2343:b0:6d0:e305:8582 with SMTP id 4fb4d7f45d1cf-6d2ffabc00fmr13821922a12.12.1798704846122;
        Thu, 31 Dec 2026 00:14:06 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:05 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v3 0/8] Pixelworks PX8618 bridge support
Date: Thu, 31 Dec 2026 09:13:58 +0100
Message-Id: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OyQ6CMBRFf4V0bU0HKcPK/zAuaHlITaTYlgZD+
 HfLEGNYvdzknnPfhBxYDQ6VyYQsBO206WLgpwSptuoegHUdM2KECcpojvsxF/EIWQNRoinIJUO
 x3Fto9LiKbvctu0E+QfmF3hsW3kNc8FsNycoBVub10r5MOhg93lcEWhStdt7Yz/paoCtx/CJQT
 DAokYoCKi6pujaVtn1rOjhH8aoJ7A9l7IeyiKYyJymrScZ5cUTnef4C6qE5hR4BAAA=
X-Change-ID: 20261218-px8618-6bde0c6f9047
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=3236;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=TVZYQlRvWqbWgFPXnilZXMQ5RCCcdPM2i9dm1CcB+JU=;
 b=0AV8OOl7Wzu8RXAJw5OUxuEnZNQf5nAKVWapFNnblvYTNkRzm2LbBU0ksWibYrmP7yb/eX9lY
 QhRNecGzh6qCwTbQiFa/TPWuuQtglcgenxcpq8AdZzhGFIZw3rk1m3v
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The Pixelworks PX8618 IC sits between the SoC and the display panel. It
can support lots of functionality for various kinds of 'display
enhancements' and can be controlled via a one-wire protocol (via the
'wakeup' GPIO) and via I2C for different functionality.

The basic version of the driver makes sure the resources are managed and
the chip gets enabled and disabled properly when the display panel is
turned on and off, to make sure the IC doesn't use power unnecessarily
while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
without further configuration.

Worth mentioning, the bindings rightfully define it as a i2c device, but
the current driver doesn't use any of the i2c functionality and is
of type i2c_driver. Comments around this are welcome what I should do!

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Changes in v3:
- Use drm_bridge_add() instead of devm_drm_bridge_add() to avoid double
  drm_bridge_remove() (Sashiko)
- Pick up tags
- Link to v2: https://patch.msgid.link/20261222-px8618-v2-0-5b8052d07339@fairphone.com

Changes in v2:
- Move clkdiv clock-names to dts (caused dtb validation fail for boards
  where clkdiv stayed disabled) (sashiko)
- Remove | from description field in dt-bindings (Krzysztof)
- Track enabled state in driver, handle failures in pre_enable (sashiko)
- Handle readx_poll_timeout errors better (sashiko)
- Add bridge-supply handles to simple-framebuffer so framebuffer stays
  alive (sashiko)
- Plenty drm_bridge_enter/drm_bridge_exit/devm_*_action resource
  handling, following Luca Ceresoli's ti-sn65dsi83 changes (sashiko)
- Also enable SPMI_PMIC_CLKDIV in defconfig (sashiko)
- Pick up tags
- Link to v1: https://patch.msgid.link/20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com

---
Luca Weiss (8):
      dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller to SPMI device types
      arm64: dts: qcom: pmk8350: Add clkdiv node
      dt-bindings: vendor-prefixes: Add Pixelworks
      dt-bindings: display: bridge: Document Pixelworks PX8618
      drm/bridge: Add Pixelworks PX8618 bridge driver
      arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge
      arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelworks PX8618 bridge
      arm64: defconfig: Enable Pixelworks PX8618 DRM bridge and SPMI CLKDIV

 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++
 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/pmk8350.dtsi              |  12 ++
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 104 +++++++++-
 arch/arm64/configs/defconfig                       |   2 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 229 +++++++++++++++++++++
 10 files changed, 577 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

