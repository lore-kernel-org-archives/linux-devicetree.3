Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273223;
	b=fKTxFNFc51ZePNlKAHNRXrw9Hw1z5gztgJHZrE0mCmX5UPZbdh2Lme6MSGJR1s2hkQmP
	 69Nj5CzxMloifxlJFfFQQnSkhSdkOkV8vJuY+zSRzS19Oa5rLu5rQFXeoKbTEu3bQeXMF
	 B8KOBmQD5R75+hNoMTRD/TO7PPY0php+QU4E7qFCCW5diT6aPFQjJ6Wici4S6HVcgdLe1
	 G3NTTAGzHnfxEfXpJwV7zC27w2eZLyCWiiDIOhO6h49BzTz8bFrHmDPfC8EOocKYoSa3z
	 +2NmCcpBr41w8SGB71tdeSsh9KkWcvCC8drZBaIXT2dwthQN+ycf1B6ZSvl8fN/q4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y+/X0Nz7Rn59eWYcsJOT8KJ+v0ft3K3iSJ8vfrg7QBY=;
	b=E2cbT1+VZGxBzV5J79G0zfYNk0waoygAGUYbTe3J5nRELR+MhgqGRPKJu6hCftVVNdf0
	 xTtAQGHcQxjS3mxVgdyORTHq23imb/cZLGSt9YbPLqxl6qsY8H37qGp7NgmfS0SWP3tG4
	 FTXU0n+UhfBDB4brk2j5/GY11g9Atuu6k9I0LLFEiKBJO1zXTYYM1UebzN6A4pnTJ+OlO
	 LJ2cIqm9m/vuuGbhnlF39hSXF5I4iGJEkN33g2EZpSvLcSaTZguFIrpp07dp8c6QjBlLg
	 yCZydpE0b228fdL0OZpx1znqcudY9AVdrOIDZmqfI0745hiQUnqd3cP61WZub+EWweA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpG8GCxF;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67AA606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 18:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B67AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpG8GCxF
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa5103so2232525f8f.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273221; x=1797878021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+/X0Nz7Rn59eWYcsJOT8KJ+v0ft3K3iSJ8vfrg7QBY=;
        b=XpG8GCxFSlePXLgaG/luLvaiqrpvdN92hZKodKmg+ZmtrL+BURnKd3N6ZGSqkZgrzq
         b6ENVK3ArmzSSPk9LavxwHPzFR9jb5by+XRp6Q0oUX5/iMsBU+IBZVuF7D35qpzaVMhB
         WHwZz9jMi2EGAqbIsjbUr/T1a40hG4DRAJThdGpEZX1wlc6TwymabubvibZXiD66wKqc
         FEgEZb5w0jxtb+A6ZfI+xoEoqnKuv4PB+eLm5nYTui6NUsvaUtAYj82HtCotJoB6ch5l
         5Ihs1MQ+CBOephbqBtYxe1bl4tP3gxIiw7ihYHp6Dzhwu15Kp492VPIAfkCBnKDWJwXl
         yBNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273221; x=1797878021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+/X0Nz7Rn59eWYcsJOT8KJ+v0ft3K3iSJ8vfrg7QBY=;
        b=xBZT8e/ipLWgIF5+P2nGd1M5+yloj3D6BC3cjRIKmN9pS35YjG46GNMrgx9zk954Sb
         nouzzL7xLXOVh1rT5JMSpR5Z8OeAy9sDj0+fLUrhHPw12cYZ2ncynWYapweO2oQUyyCc
         raMKni8KGeRATSsB1LXnFGRHUbR3SMgGzSqj1eHB6rGoUDefW77mJOJVLx+AnyRar5QQ
         Ioh3Yr5s1Hk8Y7+3A3kxrtoK4joAYyVlMKl5xxIDUSejad3MbCyjgS0HQu6BQJwtxDGM
         Xj32z+HOqOGL9mPv8MTxvJ+uRh1aWgB+xO4CoMfyJ+5a9/l1GpwXRU7III183hx0FtJw
         ujpw==
X-Forwarded-Encrypted: i=1; AL+hErGyQby4TWTRwGgFjELYTl9pwZIsVOc+JujSUo4ca09Usqwmg8xcUsr05k7FzfWVmFLAXq151S2bgX1M@vger.kernel.org
X-Gm-Message-State: APuU4Z9AEmo5goSWROylZktzzzrEBlfSBH4AG9oOhquNNo6zz6Tc2mzx
	115100Dz0FelSuYueNhcT7nca6zOfudOXjXZ0cy7zptdoK7IsarpyOU=
X-Gm-Gg: AZFdTZdpIbPe1JqEs5ICsHr3D23tjoXWQznHLOfjOzm6TxnPbpmunve+pAsdifQmKkw
	viVE+K+vida4/vOI3msOu9nwHsenxGUrPayOM+iZ2FuggklQcCBcFhYMzJi5HaWSNqtrB0LPVfD
	X4Yt9dipP8tD2rMWbxZB538e34/S3775P9z6MjqqsNrKvQhRIaF+ESwJuCMlkLrBrKlnJZaaiaT
	Liq13jj1xxvLRPQneSLe3+F1I2bzGuLHfRMiPOcwseKNHqxY/SrzEHWXAyNgaX2X5OTxcB5HY3K
	rSApP3H5v3Fhro3VUYZMOa5V9JdcAoPkYO5smHlGicgiRI7aN3kVNYlZGOF/V08yx1X/EPICNPl
	C1mwHBnZXBeL/71a03hlr0o4haLtOHOVul9OsbVB7NpGASNlHW5lHcyK2i4T9uax/POxCn/azhP
	4P50k0d1FTgpHwTaP2NvYju8oAkPihDQHWc8okVE2ebGu8OGlwuag0KPxf4cIvfZuRZvVbnChtG
	pX20wpLkbT/+O9uxIAZJ1qJT0SJ+k2hv8EqOzqEcJTOA+iTRcFDBDZSjN0cGAwqKJ+ut1XARRNO
	aQ8MravasSoCIwFWJH2jJd6rpYVxcuHA62xORqSWFSXRM35fUAkO161T5aMP2lmzWHv4Sl/WO/T
	iY3wk/cs8qt/xkW+KVQ==
X-Received: by 2002:a05:600c:4e54:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bcc059a49bmr101171785e9.7.1797273220934;
        Mon, 14 Dec 2026 10:33:40 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm16172235e9.6.2026.12.14.10.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:33:40 -0800 (PST)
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
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 0/2] drm/bridge: Add Rockchip RK628 video interface bridge support
Date: Mon, 14 Dec 2026 19:33:32 +0100
Message-ID: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Changes in v2:
- Patch 2: Drop redundant <linux/mod_devicetable.h> include (Uwe
  Kleine-Koenig).
- Patch 2: Document the RK628D GPLL/CPLL/pclk_logic bring-up sequence in
  rk628_cru_init() (Chaoyi Chen).
- Patch 2: Check regmap_read_poll_timeout() return value and log an
  error if CPLL fails to lock in rk628_cru_set_cpll_rate() (Chaoyi
  Chen).
- Patch 2: Clarify RK628F 13-bit signed Q3.10 CSC coefficients comment
  in rk628_post_process_csc() (Chaoyi Chen).
- Patch 2: Switch rk628_parse_dt() to scoped __free(device_node) cleanup
  for OF endpoint and port nodes (Chaoyi Chen).
- Patch 2: Add missing 1 ms settle delay after switching CPLL to normal
  mode in rk628_cru_init() and align RK628F y2r_bt709_dc[] rounding with
  rockchip_calc_post_csc(), spotted while cross-checking Rockchip's
  reference driver.
- Patch 2: Add clarifying comments for RK628F CRU_MODE_CON00 reset
  defaults, COMBRXPHY channel alignment, Q2.14 bilinear downscale mode
  0, and unhalved sclk_vop COMBTXPHY PLL reference scaling in dual-link
  LVDS mode.
- Link to v1: https://lore.kernel.org/r/20261203013324.30650-1-gianfranco.mariotti94@gmail.com

Gianfranco Mariotti (2):
  dt-bindings: display: bridge: Add Rockchip RK628 video interface
    bridge
  drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver

 .../display/bridge/rockchip,rk628.yaml        |  253 +++
 MAINTAINERS                                   |    9 +
 drivers/gpu/drm/bridge/Kconfig                |   16 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/rockchip-rk628.c       | 1938 +++++++++++++++++
 5 files changed, 2217 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
 create mode 100644 drivers/gpu/drm/bridge/rockchip-rk628.c

-- 
2.25.1

