Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261614;
	b=yT+flbpH7kUBU3y+7gVtbahu2LNG/DRQEb55Yjd0p43OcRn4f2PE0mkjwarau9X2kxXg
	 FnocqgoukHTYzuSFlCt2YGFcU32ahmTW4zlipGCCg5NQvySGW1rk918en5d+u6cyRa7XC
	 8xX3coA2CO4UgOgRnxj3ZzD9eTyCGIhN1YmjL/E7+0DDIJHrocKq9bUsGPtOSQZfAr1kt
	 M8FW01FSL0FR1Sdk3o8atEPow5IzdKmndJqMs0Z1XJphiIZcP1xF7hQ41kAbtMtWWzyFv
	 9I7CXuGn1ToRgalnjtjne8/S7dDtAScqG/QYaENJL+mbyFUz5GAnEcTVufMAUl2oh+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=;
	b=ZFZmp2GYEf8Tl8aSiV5blUxknQr3cCIuxSupf46UIe/T1kBZIqSiAaNtGFIxV6wJv0Wu
	 dsHinkHA5sq9Ir5CFiL7v/5V8dY4XuyXYXX8iOrlt3bPSKzI/lBQXADH1q2a34ZiK/uVZ
	 GsgbH3+QIbB5hhw971zf0qUCcSNjRC3Vrv0ync1BZtWgmPQnCtE+buyZGuDRkBc1BKgPh
	 oTG7bR7VoWTa8n94MMWhZpgpXqEMk9xVUrdlh44GG2QlNT9aoMrUBblgQP3EftlMJIKNX
	 q8PKEeKYs8sTSihRPT9CHh9JZFqiLMKhDTMkvHIOZFj0pI2O1WUmfDoy5qpTzsMmbpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yu6uUsZU;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724E6606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 01:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yu6uUsZU
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso3028647f8f.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 17:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261612; x=1796866412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=;
        b=yu6uUsZUyCCyyDW8o/H5+I4VjG5gpzCko1fDp+8J6UqDW84ZVFqqvbT5T/6xEPiNnP
         TJaXi80eIYPXnKmJeZ+U8g5VESgvTLHSYSn79L4TnRWOZOi+q7MBr7N6CwmUKMuKw92w
         7y1c9eZJ5jSVSA682oNDRVoophbtZugaFPsTd6ZphEEMqUMS1cgqE/tM8eZ3XBC1UqZ+
         jLZebOOQqcJqX7HgHA5CU9vLRbRxgpgN1cozlHtI0tOSil+/GisHtN0lzwUPMwt+yyfK
         D3ZaLbzOXIcOyNDI7jlYpQdnHZvvCPN55s1lfv1alrnezKxfQnpCtcM8eTawuDeaf+Af
         KXlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261612; x=1796866412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=;
        b=kZ93KElzPz7XPb34D6jsaPIhUhcBBHpIwLDE5njorxRegE44AoqZdgX+aN0CU3Yslm
         dm7OX3Y5lZ0DFJzEqcILtIaLx22mtjQ2lDuxQsHfCxBZ8Ji9r6aO1+XLqGkDITkzbYBe
         kwwPt43FuhDzB6Gq1VFCRVZKljuziScVNnp+ksUWFzWW8CQFqBtmea58ugypLg5TQ85x
         p9j28C/Bd2KfWAsrE3gdSics/3AqtfrZU9d36R5cpCMKjxuOit7LuAri3Lb0lzg/0DF6
         7g8MqLTJE+5XdlkBDq4futC31a2WMdgRLbsiPOyHzNCwzAk+sO9rqoc4I1qULtn1r855
         XRjw==
X-Forwarded-Encrypted: i=1; AL+hErEQftB7WouvUiz8Olh/KM1PldataGRbrrg5kyP3Z9Ni4nmCxxLLCr2HUzkGXhC/CWIw2mgcNDsS4nBu@vger.kernel.org
X-Gm-Message-State: APuU4Z/+ybvQQtxBTmi4bC6/1fzB1vVrUxjVCZORL47tcaDYfDI74knF
	MNyGrc0WQ1oauwonrmSrlhoqCZeP364CDrA02PcMO/d9w5NXZYWbG14=
X-Gm-Gg: AZFdTZcCDYvMRmt5xu5e6nejbjbOdCMZJdm9zlCwaOvOkAFP1pEL/yE2aaSaKUWK6KF
	zHHa4H55cXt2tIiww2WHaX9+Qb5kenf2QmiHzRRIGoo//1FPNhtg7I2WNM37dOitPRDcJRe3OMP
	CpXnufqhZcHcqLgWpiZk8NqiHQSoA3+M2SqQlXymt+rsBQmNDqHgRFJx1Vo1BCSlqSnqE3hxa8L
	YvjlPlRW+LQMeTY3QG4YQCtCfHZ2tooEq6J73yyZhgkZQaI7gde3U/ulsXVan9D+vvG2HZS4sbE
	k68li8b53Y5FhsidWttbMk2fY+ieu+s+kIwOT0QWi7YmyyKKk4srvWy1DPvJbDBWSula0RLmlYg
	dYcXo4YyeIRow8x7I3sLIBrvmhxjfo7xYi9whNTSL6rCb4MnZuJbrHl8aDksDQEv4CzmY4uF9Af
	bWrOjP+7MlqnN05Gc73FAa3WH0xabW28eH+i6hX37AyTmEjcPsjulc3WgMvye2E39XELkCzTYB+
	F7zaezbAhMOcnKDXtusMuOCsZP18OEad8eQEsTQi2IIMQFQ4OfG8qPloGYYUj0rMEfIw3PLBQU/
	LBFKSB2E/ukkBftwllSZsJjJ+bHM5EcOuOr006dlXNrbBnuD7DR5793KHvhOEFVFDrXEN1EWyA0
	MFp+i4AnisS7STfMuGTk5uq/fxndSyIzKOWqD6A==
X-Received: by 2002:a05:6000:26c1:b0:48e:5e20:1371 with SMTP id ffacd0b85a97d-4abacfea2c9mr85870834f8f.4.1796261611616;
        Wed, 02 Dec 2026 17:33:31 -0800 (PST)
Received: from localhost.localdomain ([193.207.118.159])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm78226989f8f.38.2026.12.02.17.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:33:31 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Heiko Stuebner <heiko@sntech.de>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/2] drm/bridge: Add Rockchip RK628 video interface bridge support
Date: Thu,  3 Dec 2026 02:33:22 +0100
Message-Id: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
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

This series adds device tree bindings for the Rockchip RK628 (RK628D and
RK628F) multi-interface video bridge IC and an atomic DRM bridge driver
implementing HDMI-to-LVDS mode.

The RK628 integrates an HDMI 1.4/2.0 receiver, a bidirectional parallel
RGB/YUV/BT.1120 interface, an internal clock and reset unit (CRU) with
fractional dividers, a line-buffered post-processor (scaler, timing
generator, and CSC), a dual-channel combo TX PHY (LVDS, MIPI DSI, MIPI
CSI-2 TX, or GVI), and an HDMI 1.4/2.0 transmitter.

Patch 1 documents the complete hardware DT binding (port@0..port@4,
supplies, optional reference clock, interrupt, and reset) for
rockchip,rk628d and rockchip,rk628f so future support for the remaining
input/output interfaces can be added without DT ABI changes.

Patch 2 adds the atomic DRM bridge driver (drivers/gpu/drm/bridge/rockchip-rk628.c)
for the HDMI RX (port@0) to single- or dual-link LVDS TX (port@1,
port@2) pipeline, tested on NXP i.MX8MP hardware driving a 1920x1080
dual-link LVDS panel via RK628D.

Hardware note on HDMI RX vs. DVI framing:
Unlike simpler HDMI 1.4/DVI receivers, the RK628 HDMI receiver requires
true HDMI TMDS framing (preambles and guard bands) to lock symbol
alignment and color depth; raw DVI TMDS signalling is not supported.
When chained directly to an upstream HDMI transmitter bridge with
DRM_BRIDGE_ATTACH_NO_CONNECTOR (where no HDMI sink EDID/VSDB is read),
the upstream transmitter must emit HDMI framing rather than defaulting
to DVI mode.

Gianfranco Mariotti (2):
  dt-bindings: display: bridge: Add Rockchip RK628 video interface
    bridge
  drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver

 .../display/bridge/rockchip,rk628.yaml        |  253 +++
 MAINTAINERS                                   |    9 +
 drivers/gpu/drm/bridge/Kconfig                |   16 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/rockchip-rk628.c       | 1907 +++++++++++++++++
 5 files changed, 2186 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
 create mode 100644 drivers/gpu/drm/bridge/rockchip-rk628.c

-- 
2.25.1

