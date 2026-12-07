Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645184;
	b=Zd0pHEQErwRqhI9RpfNBumPUE2qCN36A7mUPuDKGrluhcVFGh1Vh1Bn1+vR1gZLgqOMN
	 1F8I4Mm+Dv7ypq5Z401UqTbDoL/rWnsxCzAvZ4RaP+XjL7DqGQVmm6NZizr8B41PGD5Fb
	 m4pG+OrEmX+AV7KXJdHz9s+djNnDrY9V4L3c58wyUWKJcgabXgPANdjnADZB2g3C4WhD3
	 4MB40AoNXn04rRiFTyBrSItgdWepxVib+zjZ6ignvvaaZGAI2iVs+S5oi2qXJfPNAG3NT
	 q+sC5Pk4PoMUaNL/cH/oY5qDx1e7hIFvG0VYgpugYHNqRNIOhNPMfb/HdJ5PrQmhXAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=lNdowUjq5OzhLZU4n1yL5cb0Vv0Dtm7LMIdnTaD8frM=;
	b=B+zWODt5ZlP2zb2RHB0R6y3MiDljm/V1wI9xmkLae49PuBqj1kT+kh1o4MqV/7xz4CZK
	 jd9kSDuTKb8GMQkUopUqPT+C4Yop3uOuWyAygdIsxQCr98HF2r691wODqA5cyViBcZtzI
	 +hmfczSRaCZ7J/Gobsincio46hbalMWpcGLhrkASBrC5WLZa5SIzvH22uE5W+GwukyrA5
	 RhZtIjxiO4rK7J1fbjNnAXb/qmiGrlnfU04gpmp6tRQw57YuGpxh2ZBZ1gltb+H2BOIYg
	 3B9C3n8sN5Eh4jUu8r3PwRKDmTd3up39IQ/fS8Wa7ZDju7jXPKDg01inxCV7UtVlJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xc+dTBK8;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4931606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4931606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xc+dTBK8
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so31067205e9.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645182; x=1797249982; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lNdowUjq5OzhLZU4n1yL5cb0Vv0Dtm7LMIdnTaD8frM=;
        b=Xc+dTBK8zd3NuJ7Wo/XQwNBckIwDQRIGRAWiagdbFR02C0wruIdFJEYebnXFqx1JPl
         AW0K6ad9XGa7XfRL4X3ef52iAP0Ey4zDW5YKUDoHUpl7j2q6s6nqip3ixCHZ6mQ0v1lM
         GwsytNI66Sr93VnfRPDd0QhXzC4z99ZDKgbz0ErXLplHPtqbZq4SF3fvVnbBglHyinRd
         15vb6T9riRpVWZ73uRp4gKza/I2B0mqCyQ70mx3r9i3GKt0L2qQ8AFpSAHCQYA+TBDZj
         RhVX9v+hyjFVwG5TswY3Rpf25v0y0GkaO7GW6NWTfjLBupNci/jjfa1ItP/f99a+07nB
         T5Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645182; x=1797249982;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lNdowUjq5OzhLZU4n1yL5cb0Vv0Dtm7LMIdnTaD8frM=;
        b=jXYf2VIHbim4Ea6bRydjV2z5f6vS/ELivePYeOJk9TXpDAA4oZPSnObOmu9AtFizOX
         FbndGqF2ra4l/jA8Y9ivhwvE4l429nPFvW0F0d92w80q7hJlQadBfOLK2TbPlqHvlUbG
         ets7EpluPwjHxusI7qV0O+nN+IV3GQ6kgl5AuV2WTcBpicYNqUUup+ULWGfPkib8R+RN
         PANMvxNRLLTBykodlBHxmIgLAbDQ3v7XI1fZKYdTmiYB3Vt3rMPxSxNPhOZ6D3R2t8DU
         W/2cpUt418cXGO0mWV3ur4OkHKRWYt/46pNvQA2AZl4LwTWnfhCAGFy69TL7cYaZvrVJ
         i9kQ==
X-Forwarded-Encrypted: i=1; AL+hErFfjZBgzeGqicHSqYgYhqMoCdMoO6zH9m2XFDmWZCuu/ywMXnpaR6s/jj++gxc1B987kAQI/JaHFYKd@vger.kernel.org
X-Gm-Message-State: APuU4Z9y3n6bgG9S18CJyuP67eq9IypxsrLz7KquZA5bEyAkNlw5WEgt
	tubM8yQFl+tF35+tsgaLLcO8KoDiHP59zmlhE3arp6/GIQs55ASnhYZ1
X-Gm-Gg: AZFdTZdFvJ4WLyUba6dq5GPsiIkdPEenggO/ZtDhpAjwIBQtqD1xNYSFKVP3AcPnFCU
	jmPm0NfrTzaBkQ3bYztOsUaFdkbWaTqrXiq2i/yL1TNQSpSOjzs8ebigKaZF3q9rOKtEbw7ZQwk
	MTR/Lf4Ue7vMBZAd38MbGX0WCHZYLsfOmafBmZmrAbp1CPrpUoDzUhRvfvnGVmrMgGHh9nJyScZ
	jKJiS5dJdJKR43mXXbZTOOFSTCnsJrVgmkwYpurNcbihOYyqevClxF9SgSpGH8YXUpZtCa8vXfe
	TJHgFWRw9554GSXXEyOC8PyylHOFz9WVvhlxi0quvAg1Y9TgZhnbxzKPhMUwP+EC/wgLyclhIh2
	73CQXwxsMUyQbBBi6QZOZ5lC0l+cLUjidV1nzEwnnpwMnJjTmp+ku/4KBpzOBKcbBluYEGeDfJB
	K1OVP8Rrl0ZvWytSxWc/Z1LzXVHuyOWQYiLzUpU3/x9/M45MbeJlKzdyGRrSJENQSh+MuMK7zQN
	JoeRvZmsFqwdFg/AwKpAYOQIeCDKXO7CmWtj4ZeASPZspEg1tthK46N+EMTQK4jo0rxipJziVJl
	xd4zCaS46NMTefrSLW70qBhjkvatrhbvl5s7eSwifFXGiRovHScRrk7NbPet4qkyovbsiKveC6D
	EKcQffUysaueoz2MUxGzmryk+OwmG
X-Received: by 2002:a05:600c:4e52:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bbeb8512bemr220204205e9.3.1796645182066;
        Mon, 07 Dec 2026 04:06:22 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm413161715e9.3.2026.12.07.04.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:06:21 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Subject: [PATCH v2 0/3] arm64: dts: Add Verdin iMX8M Plus display overlays
Date: Mon, 07 Dec 2026 13:06:16 +0100
Message-Id: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com>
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
X-B4-Tracking: v=1; b=H4sIADihFmsC/42NQQqDMBBFryJZd0qMYk1X3qO4CMlYB5pEkhIU8
 e6dCt13+f6H93aRMRFmca92kbBQphgY1KUSdjbhiUCOWSipOqllAwWTowDk194vEGIAazwmA5G
 fl9kyJDRuA6u7Vk7OqrpvBNuWhBOtZ+kxMs+U3zFtZ7jU3/XXuP3dKDVIvqTtGqu0bqeBlcbhe
 rXRi/E4jg+mvetz4AAAAA==
X-Change-ID: 20260903-verdin-imx8mp-non-camera-overlays-ready-c9640fdc2183
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0

This series adds device tree overlays for display accessories on the
Toradex Verdin iMX8M Plus SoM, matching the overlays merged for the
Verdin iMX8M Mini:
- DSI-to-HDMI adapter based on the Lontium LT8912B bridge
- Toradex Capacitive Touch Display 7" and 10.1" DSI

The Makefile entries build the standalone overlays as DTBOs and add
ready-to-use composed DTBs for selected carrier board and accessory
combinations.

The 10.1" DSI display shows an unstable image since commit
4af021a97773 ("drm: bridge: ti-sn65dsi83: Remove NO_HFP and NO_HBP
mode flags for LVDS stability"). With that commit reverted, the overlay
works as is. The revert is posted at:
https://lore.kernel.org/r/20261204-sn65dsi83-revert-v1-1-8c20f86fa254@toradex.com

Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
Changes in v2:
- Rename the overlays to the same tdx-panel-cap-touch-* scheme as
  applied for the Verdin iMX8M Mini and SMARC iMX8M Plus
- Drop the NAU8822 BTL patch, replaced by the shared imx-tdx-nau8822-btl
  overlay:
  https://lore.kernel.org/r/20261022-imx-nau8822-btl-v2-0-b4221ed43650@toradex.com
- 10.1" DSI: correct the timing comment, the timing is unchanged
- Describe the 7" and 10.1" DSI display backlights in the overlays,
  without the module-level backlight node and its enable GPIO on
  SODIMM 46, which the Verdin DSI Display Adapter does not connect
- Rebase onto imx/dt64
- Link to v1: https://lore.kernel.org/r/20260907-verdin-imx8mp-non-camera-overlays-ready-v1-0-ca0c63c2994f@toradex.com

---
Ernest Van Hoecke (3):
      arm64: dts: imx8mp-verdin: Add DSI to HDMI adapter overlay
      arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 10.1" DSI
      arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 7" DSI

 arch/arm64/boot/dts/freescale/Makefile             |  24 ++++
 .../dts/freescale/imx8mp-verdin-dsi-to-hdmi.dtso   | 102 ++++++++++++++++
 ...x8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso | 133 ++++++++++++++++++++
 ...mx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtso | 134 +++++++++++++++++++++
 4 files changed, 393 insertions(+)
---
base-commit: f6962059b46e1d39e868407306a18b44170c2267
change-id: 20260903-verdin-imx8mp-non-camera-overlays-ready-c9640fdc2183

Best regards,
--  
Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

