Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918414;
	b=CVSRQFiqpF8Lxt3Fy6utdFUznZCr/+LUarUApkk6BQimDj/bpbaZK14B7/mTr2+gOpAt
	 lSRqzkpi6TcVL5lJlCZqWNqNXzMpLXE5pax7GEZw9mXghZRcBTwk67PMrLqUcDs0v3fhG
	 Kk8o8zNSULS5OKZrtf5FW+yZmBD/CVaE/mKzZVAenOI+eD4kSi7EDWgXDeUhit5N3CdJA
	 NHFE09x2Y2VMTSHAPE7WGm4Yyga4+44Z3Co2/3XSXsJD2NxBxOtUln5Let/8lHDqc0ZUd
	 AuAyV3Nji8d4l+YJ4/cIYwpfaH9x3lybqjJjwh5IJ93LNo4laCerIi5On9mPTT2BRew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vPPNlh9U0UmAsCCH2zaL35gtcuICUSn7DkxipE3bGtY=;
	b=F4B7kyLpTvcPz8bcHIHKDEqK0fO8xilD0yXHi5efPcw3jYc1EPjpij8uDCZevPhjzhY2
	 ljfr2ij9+GPvE4cxX8mj9FJxzsjXSqOZkiDMs3mER1cbeUG0oCiejzmHllCHz3kPB6kpU
	 kNGGMMoABtpU092bfPULDVWR+H+IfxbaH2Pp75o6EV/FYkGZsHfsUK0V0F4Lj3yp+QWAP
	 7njPbBw50dnxx7hlnLhzF3aQaenisI1bURTBbxYiFjPRa08Y8T7PDPdTZDF1vFtU9hYD0
	 GEx4BPYFjIcLlasEKhcNxi7RR4UiwfLUTfySahNtafi0zCOUk/ghDOdpKqQH3ivpSLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIdr8nRG;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7749D606A6A3
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7749D606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIdr8nRG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso10133365e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918411; x=1797523211; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vPPNlh9U0UmAsCCH2zaL35gtcuICUSn7DkxipE3bGtY=;
        b=MIdr8nRGr8wzBBh6zLpAPjsXM/JfQPuvDbrsM5sfVUCH/sdq5/kAZrcHCtafs1KtIU
         OVSou11CbG+a8hO/5KKEJ0KWmF8vyB5IDioQP9Sw9cyliwMa6+5dru1kjVt8NGeugNc2
         H0x+xiILyF2++Z8iZND9D+fHLhOFvAG3+aZsN+vZ2VO11+cT9Gq7Eu4UdG2H7G2PKic4
         p31WxCzf5ZNQRyHRZu6jVN6J5ZI1Ps8gSdO0VuUZ7q3mMAEcfTHYuQ3EX2UOp4ynlkyK
         WxXLl7+eVNe/mWXD+Mei2F9x8BoeMSDDTmE/+yZ6b9EKZRfDL+LltH/PU9MZLy07CFFC
         JQ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918411; x=1797523211;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vPPNlh9U0UmAsCCH2zaL35gtcuICUSn7DkxipE3bGtY=;
        b=mpfDqDUV3Mm9hKHtbmTG2z3kyl49Z30WhtSfM47Q7WWYhhE4rQWGmwrKuo0D80CRFz
         L/f/XosCZKBQGkOY4mMDoCdFfqKNfLRtdPATobzsqePedfX6GXRf9NyCJ/1aX3qjUsRz
         fKxQbmVf+O0j+SEDm8VJ2kGn+d9b3aStoHcfEvexzY/+J0nrz6lE4eaVQnMn4ULNg+s6
         rKZ3wlx/ogB2KgPYSjLPYR1lXFA/eqwrc9j4fBVz/vyLI9wBJVTrP/rsVvE9aMhA4lwt
         M1modQ6av37OWOc0S0gL9u+UdpEGlBje5eP8hgVcGHOhctYj2GmKPaIjRIs96DEHEYVo
         ULfg==
X-Forwarded-Encrypted: i=1; AL+hErFdDLj63m+jWwAiLtuwIk4UJF7jjRhdDq8nVqKugAAwi7azIhZ01MWjuaIw48+Hvg7CIJPijkugB47s@vger.kernel.org
X-Gm-Message-State: APuU4Z/5nS6tcZXWr8uvPwxTtHJyEaS8Ijb2lqz1JQ9yXUwUGaPJ5BgM
	SZUb3cSiYvSp8x+pTi/w+kAm4qum+2UwJgJ4Us1WEx2bBOIuuCw/GBab
X-Gm-Gg: AZFdTZe/P8p7FfAdlzCKah+rNyxKXwTZqNxdLlNuX8oE8bm8oSxDWtd2OTX6TIpj1UL
	Kz6ctZRRGkIL/xXw0KCYOBYbSf2GPzc1E0NwlR+nZRKZYxMXz/OMZPYIGX/FDR9yLczqhWbT/YK
	QDgXdGlRDTWlj0gkAYMNW0Y316ZxNcVogzm1uFo7+XhXZpBy5efV0VdJ8ZmgOd+opAx5ZoA0MQq
	PpeyAxsKxlLfIsfv8aO0akA7a6kWg3tr+3A29TQ7/FYFbrfpTpU1Ic9k+7el9jbjo8BCJYuvZZW
	tlU/iRJEQTT6gCzfWdoz2vcAKJmli9wWVJLkaZhAer8zrQT3JN9u4M7HOACxJE86t5Rr6HZ/KdX
	cTtFl6xfsUbRXVb5Qz1lKavBAfDPDXpjjoxT9sfztkI5NfejKglUiG/oKENHwz7SooU2rO2jIiz
	irgUn4mimioV2lCChP7VgTzJMtjN8A8BdOjaLF6JDhv4uUWJamvqMI1pokgQGobH7adLYc/bXol
	zBcXeqwpm3+cPvlUlwl6euL6CR40N0XghsL2rgMEv0BlMCyNdfVniNSrRAmi8++h51wRmT5Wcwg
	8F3F7nM5d734n3GAlvr/x9DfRGnUYEbGRSoArVpkREE/bXbL+fzv5MNZ9R6WfmhksvchphgC3mv
	G3FQaCXLii1Up93HqcRcve+nadMX7
X-Received: by 2002:a05:600c:6c8f:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bc1cf65cc4mr38457825e9.15.1796918410452;
        Thu, 10 Dec 2026 08:00:10 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13936067f8f.43.2026.12.10.08.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:00:09 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Subject: [PATCH v4 0/4] arm64: dts: Add Verdin iMX8M OV5640 camera overlays
Date: Thu, 10 Dec 2026 16:59:59 +0100
Message-Id: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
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
X-B4-Tracking: v=1; b=H4sIAH/MGmsC/4XNTQrCMBAF4KtI1kYmk7Y2rryHuIjJ1GbRHxIJF
 endHYuI4qIMb/Fm8b2HSBQDJXHYPESkHFIYei7FdiNca/sryeC5CwSswEAtM0Ufehm6qe5G2XK
 c7ShaGcn6u6zAV7XFBrBAwcgYqQnTMnA6c29Dug3xvuxl9fq+aQVrdFYSpHZGF4acv5jmyJL1N
 O3c0IkXnvEDKgC1CiKDe690oRnk/IP6C0RcBTWDBqyGC58vy19wnucnIj3L6nABAAA=
X-Change-ID: 20260908-verdin-imx8mp-hmp-camera-ready-60d68a2f0242
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0

Add shared OV5640 camera overlays for Verdin iMX8M Mini and Verdin
iMX8M Plus, and overlays for a second camera on the Verdin iMX8M Plus
Mezzanine. This is the follow-up announced in v2 of the Verdin iMX8M
Mini overlay series [1].

The Verdin Development Board, Dahlia, Mallow and Yavia have the same
24-pin Toradex camera connector [2]. Verdin iMX8M Mini and Verdin iMX8M
Plus route its sideband GPIOs to different GPIO controllers and use
different capture pipelines. A binding for the connector's GPIO nexus,
connector nodes in the carrier device trees and stable labels for the
CSI_1 media nodes let one pair of overlays serve both modules on all four
carriers. MIPI CSI-2, I2C, clocks and supplies keep their existing
bindings.

The unsuffixed overlay is for the current camera with a 27 MHz
oscillator, and the -24mhz overlay is for the legacy camera.

The Mezzanine brings the second MIPI CSI-2 receiver to its own camera
connector. Its overlays use the same nexus for both GPIO jumper
configurations. The default positions share the native CSI_1 GPIOs, so
only one camera can be used. The alternate positions allow both cameras
but conflict with the touch reset and backlight enable GPIOs of the
Mezzanine LVDS display.

The 27 MHz overlay was run-tested on Verdin iMX8M Mini and Verdin iMX8M
Plus, and all Mezzanine overlays standalone and with two cameras on
Verdin iMX8M Plus. The shared overlays were built, applied and
schema-checked on the WiFi and non-WiFi variants of all four carriers
with both modules.

At runtime, the camera needs the fw_devlink GPIO nexus support from
[3], which Rob has applied to the devicetree tree. Without it,
fw_devlink waits for the connector node instead of the GPIO controller
behind it:

  i2c 2-003c: deferred probe pending: i2c: supplier regulator-camera not ready

[1] https://lore.kernel.org/r/20260724-v1-verdin-imx8mm-dtbos-v2-0-9d7988bd76f6@toradex.com
[2] https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
[3] https://lore.kernel.org/r/20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com/

Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
Changes in v4:
- Label the CSI_1 receiver input port in the SoM dtsi and attach the
  camera endpoint to it (Frank)
- Name the SoM and carrier labels after the Verdin interfaces
- Overlays only include .dtsi files (Frank)
- Mezzanine: name the overlays imx8mp-verdin-dev-mezzanine-*, like the
  applied Mezzanine LVDS overlays, drop the root compatible and keep the
  SoC labels, see https://lore.kernel.org/r/ww6nhvo5agqub65eunynauzwkpi7lr2ntbnqhn7xm4nq4hirtf@yceeas6ulqy3
- dt-bindings: Link the camera connector documentation (Francesco)
- Add the connector to Yavia, which has the same wiring
- Mezzanine: map pin 23 and mention the backlight GPIO conflict
- Collect Conor's Acked-by on the binding
- Note that the fw_devlink nexus series [3] is now applied
- Rebase onto imx/dt64
- Link to v3: https://lore.kernel.org/r/20261022-verdin-imx8mp-hmp-camera-ready-v3-0-90a30b0b0d55@toradex.com

Changes in v3:
- Drop the Cortex-M7 remoteproc and UART_4 overlay patches, which are
  now sent separately (Frank)
- Collect Frank's R-b on the dt-bindings patch
- dt-bindings: Keep the all-ones gpio-map-mask and gpio-map-pass-thru,
  as discussed on v2:
  https://lore.kernel.org/r/20261021-huddling-fabulous-75f0298c2fad@spud
- Point to v3 of the fw_devlink nexus series
- Rebase onto imx/dt64; drop the dependency on the Verdin iMX8M Plus
  display overlay series, which is deferred
- Link to v2: https://lore.kernel.org/r/20261001-verdin-imx8mp-hmp-camera-ready-v2-0-7d1343ecd3ec@toradex.com

Changes in v2:
- dt-bindings: Drop the unrelated GPIO controller node from the example
- dt-bindings: Describe the physical connector (24-pin, 0.5 mm pitch
  FFC/FPC) shared by Toradex carrier boards, following the discussion
  on the compatible name
- Keep the toradex,camera-connector compatible, the all-ones
  gpio-map-mask and the absence of gpio-controller
- Rebase
- Link to v1: https://lore.kernel.org/r/20260910-verdin-imx8mp-hmp-camera-ready-v1-0-3c9349ecdb9f@toradex.com

---
Ernest Van Hoecke (4):
      dt-bindings: connector: Add Toradex camera connector
      arm64: dts: imx8m{m,p}-verdin: Add camera connector nexus
      arm64: dts: imx8m{m,p}-verdin: Add shared OV5640 overlays
      arm64: dts: imx8mp-verdin: Add Mezzanine OV5640 overlays

 .../connector/toradex,camera-connector.yaml        | 81 ++++++++++++++++++++++
 arch/arm64/boot/dts/freescale/Makefile             | 29 ++++++++
 .../dts/freescale/imx8m-verdin-ov5640-24mhz.dtso   | 17 +++++
 .../boot/dts/freescale/imx8m-verdin-ov5640.dtsi    | 71 +++++++++++++++++++
 .../boot/dts/freescale/imx8m-verdin-ov5640.dtso    | 18 +++++
 .../boot/dts/freescale/imx8mm-verdin-dahlia.dtsi   | 17 +++++
 .../boot/dts/freescale/imx8mm-verdin-dev.dtsi      | 17 +++++
 .../boot/dts/freescale/imx8mm-verdin-mallow.dtsi   | 17 +++++
 .../boot/dts/freescale/imx8mm-verdin-yavia.dtsi    | 17 +++++
 arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi   | 12 +++-
 .../boot/dts/freescale/imx8mp-verdin-dahlia.dtsi   | 17 +++++
 ...din-dev-mezzanine-ov5640-24mhz-alt-jumpers.dtso | 21 ++++++
 ...dev-mezzanine-ov5640-24mhz-default-jumpers.dtso | 19 +++++
 ...mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtsi | 28 ++++++++
 ...mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtso | 21 ++++++
 ...erdin-dev-mezzanine-ov5640-default-jumpers.dtsi | 33 +++++++++
 ...erdin-dev-mezzanine-ov5640-default-jumpers.dtso | 20 ++++++
 .../imx8mp-verdin-dev-mezzanine-ov5640.dtsi        | 77 ++++++++++++++++++++
 .../boot/dts/freescale/imx8mp-verdin-dev.dtsi      | 17 +++++
 .../boot/dts/freescale/imx8mp-verdin-mallow.dtsi   | 17 +++++
 .../boot/dts/freescale/imx8mp-verdin-yavia.dtsi    | 17 +++++
 arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi   | 11 ++-
 22 files changed, 592 insertions(+), 2 deletions(-)
---
base-commit: ee632742ae09863a6c0f2d6b12c3d20fd93fa255
change-id: 20260908-verdin-imx8mp-hmp-camera-ready-60d68a2f0242

Best regards,
--  
Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

