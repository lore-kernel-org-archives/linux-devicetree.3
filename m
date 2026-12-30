Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647035;
	b=v2wTHDRtKKpLzE5aewDxEcW2F9HZA+NmuOlFruJ7pcjNJOSVS2mIDWe9PcZSVGuPYzJV
	 rNfi5KfM+bdqmuOwPwD4p+3U3K0c0cUC3k7wWAFZZbOuhTjFsJs3/upwhV/zcqAH3xlTv
	 3lhLXR1j9vm5J7Be8n7XYqD6vVMs+CMkGjzpMVpjO3NuGyJLz8+0G9Hws0GAyZCR4ueTk
	 4qmvUuLe9vRUAB8cSbF3rlJcPRNZqo8UMI3bMjc3dRvpvMM2SFNGmsw4qAQrRLYXK0zQn
	 rTGDl447kOOBuNTdnucCtYS7lEdSAzf40SzqO+NyfWIyHuSPpqOv/tWM3uRBRNXMHfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TXSljpWDsXREyUEcC+M7plGTtWoXb2jLZMTBnIWdFkI=;
	b=qxg8FYl1TYhWpFH0c/MU2ECU7lRSAtAiHZYHvqgCTRBTwq8xoskQ+wudIrEzLg3ESR3r
	 NAeM6zes8Oj9nlEgOGkvjYWFHemxwMO3xHVD0DRwCg65EYBFLT5E5hrVh61FukiwNjjEG
	 J4aPiiEwwcoi7TW7yg2HBqqJJZDEHUzeCZjP6Qtqk/Sf+fZw2gbjNjDqFlsWZNg46YclS
	 5o5rO7FUSKygN20t0EQPUhv7q2FALTUnMd8FnyDWjb+M1yPzXmwtaOuicAxgYhHPChCWh
	 csCvdOgUebykRuTFRCAtsQQu+hyFxRy1BWh0uAKyo8ldK3DDlLnNJJNcyK0rbSd2KCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXY3MSW2;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBAB606A686
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBAB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXY3MSW2
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1aefd1bf74aso7049600c88.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647034; x=1799251834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TXSljpWDsXREyUEcC+M7plGTtWoXb2jLZMTBnIWdFkI=;
        b=rXY3MSW2kuEro0iPu1mhBS3Ys8ikGk70LEw1RMW6QLoCYFoUzF+1329FFN4Xv11Kcc
         aYTvs3c9QQC1zUO3HvS616xN6UaTRZbStJFglIdNNasYg1TizK/zMJx/qUBE+1k0/0QM
         yBpsJwRjmvn3WcwgpCs+gEvbBCWSbCESrT1/W0Ke6J4/MaeuBGgyxS+rtFE6rIVxPrI/
         gLvupQYtaEfMRj8jfN7g7zgqVqo9parDBCcdYQmcNHhV8vguVB427hjZmPDN8dYDSd/b
         wTdxMZEQ/L8PVVVKOlluT37psShJSqkw9Y5anhttHYrglJUoBHp+pzNffJE+cw5AVGpt
         YIFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647034; x=1799251834;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TXSljpWDsXREyUEcC+M7plGTtWoXb2jLZMTBnIWdFkI=;
        b=2GQUNwiNp3UNEqGew50Td42e9chZ7698fvgnpuQ+HRSA1ZwjgBJRso5sbYFz9ZMgEV
         zlFi4Iggy5eOqqL65T/0zgVan7nKkBOJo7CODi2EX9gqg8B0HinuLaR3DjrtPDN8tLht
         q1JH3UpcwWjZkQJ8v+O4ImzvfE9ve61zr5dvxDA7zDyciloaqCmh5dhGVCZffN3ayDmY
         L1Y5M7r/su44VjOS8blgIGJFyukhPoBFBdOaS7+1JdYIPEeKED4tw8b/elPoqWgSuBJS
         /Xf2BidDHh0/xIVUsL7I5YezCBxNdtelDr2GlL5nONjuZr1vX3dO1EsyVA+u5cEG22KI
         Am4A==
X-Forwarded-Encrypted: i=1; AL+hErFD2v+UnNehwmgQVdGYF1b4uFjcudnPrnMibwWGQ3DU6bawVa905e62mVLr2C9+0H5cY2pjc6YRx7cx@vger.kernel.org
X-Gm-Message-State: AB4q+uESLtEtQnn20z2y+WPjJJ8fRXzo0Vf87R8W65pA8qQyLb2ZSpz8
	/6x8sSHc8/898BTGopWX40R9bXy1rbjKNrM2Aezvmzx890WQz+qAtLgO
X-Gm-Gg: AZFdTZcbPNoYkuqdOBm6ZGNOXfYmn7vZ0URuGHXaU+7nss+JZELwWnkevo5DtqEi05h
	Nto9qa7RIwYauLBBMl6biimULteth97zuleHSVX+m00Re95xzrjteZzmIJV2AiW3MaX0UamDoyE
	8QABUcEugJOpxrc7EV880AVjwsPL1a7dfcTknmhFMnGaURT6ql2kqzNpT70l7isX1hbuHyHQq14
	3SYcUPk25bvJ/aCNSGtE0oG6TfhXqWQFDltjk7A+Dcbz7LFejGazYG+RqXH7M1nuNmmhNyBjftA
	orrjsH5WyzDdqybdlKt8Tn7Dc4Ema9c7zRNYLaZRIfvywRTUETUDffgD/x4B0WXh9P/BC3Kin+L
	XBDwPCqiw7HGe1l4323VZglTCrPRRPZ4o82JVDlvoGUBiVjhLuAdzNYDbuxq3Iy7z+IcTQQ5BFG
	OLvsys1EW61BoFkz8WCu9w0di2ER1sQq4k2U7vA02UCWa0mtrzljXBO7nHLrrleKMPMomSUE0fY
	jeePg4XHInYpurgat19sIIP6kK3YCtIawKDx3xDcG+UAhn81e+ZW+AyE8EBM58dCjeUdXwoeN+a
	YNnj5fifZxf8DbtzKdlSXDkuzxELR3ONdTxukqC8m1f8oSBQdFC/OtwWikJaVpzNcijhNcWyZ6K
	jJyRaS8fzvT0MgMcpfqrAEn6gsa8WgVFXZg==
X-Received: by 2002:a05:701a:cc19:10b0:1c5:d0d1:4e0b with SMTP id a92af1059eb24-1c9bbc5ba08mr26348335c88.14.1798647034185;
        Wed, 30 Dec 2026 08:10:34 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:2322:11a5:6153:a2f8])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm90079854c88.4.2026.12.30.08.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:10:33 -0800 (PST)
From: Franco Biasin <franconbiasin@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Hikmah Gumelar <hikmahgumelar@gmail.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Franco Biasin <franconbiasin@gmail.com>
Subject: [PATCH v2 0/2] media: i2c: Add OmniVision OV12A10 sensor driver
Date: Wed, 30 Dec 2026 13:09:57 -0300
Message-ID: <20261230160959.4030891-1-franconbiasin@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi! this is my first contribution attempt. I'm trying to add support
for the rear camera of a Mi A2 Lite running postmarketOS. The bulk of
the work was done by Claude Opus 5.5. I read all the code and ran as
many checks as I could.

These patches add a devicetree binding and a V4L2 driver for the
OmniVision OV12A10, a 12 megapixel 1/2.8" image sensor with a 4-lane
MIPI CSI-2 interface. It is the rear camera of the Xiaomi Mi A2 Lite
(daisy, MSM8953).

The driver supports five modes in SBGGR10: 4096x3072 and 4096x2304 at
30 fps, and 2x2 binned 2048x1536 (30 to 60 fps), 1920x1080 at 90 fps and
1280x720 at 120 fps. It has exposure, analogue gain, vertical blanking
and test pattern controls.

Hikmah Gumelar has posted another driver for this sensor, as part of a
series enabling the cameras of the Xiaomi Mi A1 [1]. I'm Cc'ing them so
we can agree on one driver. This one already uses the CCI helpers, the
subdev active state and the streams ops. I'm happy to test on the
Mi A2 Lite or to merge the work in whichever way the maintainers prefer.

Testing: on a Mi A2 Lite with qcom-camss and libcamera's simple
pipeline handler, on a v7.1-based kernel. The sensor probes, every mode
streams at its nominal frame rate, and repeated capture sessions power
the sensor up and down cleanly. Raw captures of a red and a blue screen
and of the sensor's colour bars confirm the BGGR order. The Mi A2 Lite
ties PWDNB high, so the powerdown GPIO path is untested, and the
rollback in set_fmt() can only be reached with CONFIG_PM=n, which I
haven't tested. On media/next the series is build-tested only (W=1,
clang), and the binding passes dt_binding_check.

The board devicetree for the Mi A2 Lite is not part of this series: it
needs the MSM8953 CAMSS node, which is not upstream yet.

Changes in v2:
- Use my franconbiasin@gmail.com address
- Binding: make reset-gpios optional, add the optional powerdown-gpios
  for the PWDNB pad, use MEDIA_ORIENTATION_BACK and a 1.2 V dvdd in the
  example
- Add 4096x2304@30, 1920x1080@90 and 1280x720@120 modes, allow
  2048x1536 up to 60 fps
- Report the 4112x3088 pixel array and the crop of each mode
- Read the 24-bit chip ID (0x561241 at 0x300a)
- Add the test pattern control (register 0x4503)
- Handle the optional powerdown GPIO
- Update the exposure range on every mode switch (Sashiko)
- Hold a runtime PM reference during probe, so the error path cannot
  power the sensor off twice (Sashiko)
- Restore the previous format and control limits if set_fmt() fails
  (Sashiko)

Link to v1: https://lore.kernel.org/r/20261223173139.3673586-1-franconbiasin+kernel@gmail.com

[1] https://lore.kernel.org/r/20261127134507.125513-1-hikmahgumelar@gmail.com

Franco Biasin (2):
  dt-bindings: media: i2c: Add OmniVision OV12A10
  media: i2c: Add OmniVision OV12A10 image sensor driver

 .../bindings/media/i2c/ovti,ov12a10.yaml      | 114 +++
 MAINTAINERS                                   |   7 +
 drivers/media/i2c/Kconfig                     |  10 +
 drivers/media/i2c/Makefile                    |   1 +
 drivers/media/i2c/ov12a10.c                   | 763 ++++++++++++++++++
 5 files changed, 895 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
 create mode 100644 drivers/media/i2c/ov12a10.c


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

