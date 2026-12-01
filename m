Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114392;
	b=CXGqf/Ahq8iLCPwZBTgQWu83r8YiU59GJP1IfLW0zpL6+4u9ONKlRncmzEyLGLEkx+95
	 ny7fgx2HWr1b3wUqI+EGTndhvVLkpJ5DYy/gQ6VQ1BnBcaDmT5ZUvSyBrHJ/xlMFswrfu
	 qC0IPMUYcDl9iUHTo5iM8Pt1tm7txOd7yguqG0CJIkCZWzM3q6DQqJekozQNDVlOi2rev
	 o3mlF5xmiFR1C3W2bdgX/2ocxepqJ53yjKVap4IhW6wy/33pQ6uyoCcB+hNwPRNdujn47
	 ++d48AVMooKrNuW58USBIWluUTrAshvLfTdwSgRC0Ntl4Ugqgtx1PwhGViHKj19nOXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R0dmS7+kDCYSPKGfEET8boHnP7mC/soGxlU2rr3yJj0=;
	b=1by7kx6kun0QZI2Swol1XPzc+mQ2MsmJzI1d5xhH3Twi+PLdogYOIah9H07QS8Gkp14O
	 0WXrrDi6EqsG9Q0nJLtTiRTXae03+ZKObjzoDgXEGgKKF3gcTK3he2CqaPpqGH4MCupsa
	 iyuLWgkxsvsDQGqFwW4rsyk2N0OCL8dvvKVFCkFHYZh7mE/CfyredJPnmPMoz1NDtp1KB
	 Xuu0syRYa+etzmWPHBAF/zkkchDE1aRiBDer9y74oFayyU8wM/tjjC5z1unEBOIHVyj6J
	 lq19w7qZXf4wKjSauDXLNEGU+w9pKjsAyVNNYlSN6sxQL8qOHBBIGWWRJQJI/Kzllxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NTB5YS1d;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A70F606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A70F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NTB5YS1d
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so107726965e9.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114390; x=1796719190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R0dmS7+kDCYSPKGfEET8boHnP7mC/soGxlU2rr3yJj0=;
        b=NTB5YS1dgiinnFmrFLs/Pi0buUoKK1as+UejBUuyF8UgpdlGtsHUjEF07RiiQQLAFI
         7opQ1upEsks6a4gXf0Yio1Z8+nx7TSfc6YE19QoHinbdPiZFXDK8AgwretyNT5FYciVu
         SmhwUMhHXvcnakKEuLorGz0eSTSp15hS9O+KKQjCZEHHynMhu/L40SqsqzC/rCsBcpk7
         /xUPrDMkx8G3Rv38g0mF0GGshufKOuH0ymPca2iRL1FvUQq6Oq9QLgCnj3uf2bSxGXtD
         EYVozyy/t760tiVclkQ+vwhs7VRW8TjW80Y4ScjMhUskwciJtfb1pG1kBwmQvyM8dLde
         CLJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114390; x=1796719190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R0dmS7+kDCYSPKGfEET8boHnP7mC/soGxlU2rr3yJj0=;
        b=Ud/n+M1f5Wky8Bs85l9ApeN6X0fz3TzhC6Gl2kEiE+zcNFSCPSzXMtM9w+9cjNJiW3
         wVVVm9FjhW+HyWnIPPbgN+4DWDQBp+s2sP9FNjaEUPrI+UKf/OaLRYKaru6t9KgyNv5X
         JGBugn8uULf0Hx6a96u3MW0MViev5+7d5ZTah0X83O8PXzWuHVxKP1k2pI+TsYHH2Y9n
         kTzQ2RPTOJynZLlXfpSlU8rFmM8h56B7Ij5R5lTxVXuf4VOvFHIs/sDaEjEcwS7OuNvN
         Du+XttfR4fMnM6CgxUBYkUVBnO8FwALwRL8f7CgKsQvK8wuoEpJtowvuxSil6VgQVLeV
         vUEw==
X-Forwarded-Encrypted: i=1; AL+hErFrFUe9EOiIIiqKiOWga3aaw/oMuHv/MWna8OQK+dFNWdokjmMsk50nHU6lJhf+S/efzr6esIRO2iIO@vger.kernel.org
X-Gm-Message-State: APuU4Z/VST2TiXvfRTih0cXqa3YnC+E5Y84D82sZULBdtxFJNQCBmD9I
	qDsd24PEnOwC9OQRQwzTNn5kZpghumJSzAbOuAkJmddlb8aE/3c6f1vQkYjyPvkmLLI=
X-Gm-Gg: AZFdTZdneZNk7sZCjf8de4EceDpTf+R9R+ncNvpMMlQ6f4vDcS1uuBeaRNE2kTsXhAT
	WPhbvQSHdnr/k6he+bOD+ZjrS+JaGLtlajVHZVfZL4QcDHt1Tg15PcH+wl4UxLCtLXeOWac/TuW
	7ce3uw68EuUNfCpJQExvtAoAhLId3oqSU7WKJaUEilsxjJnjiVIAclxFH+LouVGm+CZc4yex6od
	uCvN1i3SN8Tmnf1+trr5aoM44sJ6H/UBRgJn+dSox5z6rJN+r887RrvSOa0E8L1VuATiF0TRZ3g
	h0eONSMd45NoLxkDt8HPEa8hgTz/Yn9tcCRU9qir1+WLBNsb/ops4PihbQ3a/stK15rfdE4vPbG
	cymtaVaff+r86+Aug5kL1OGWxACZbS03CsVZsbc4lULEr9lbIgTlZOFciJBIYVdgWZERtWpvSf8
	1dTQ2Yte7oPxRu0I0gSWKcjCyAIWuYUts20hkXN3RTk6FH8nVXIFDQNXxcAaeTZcHMQj21bsj0d
	HMHLCmyRdRrRGtzr56VXEn/K36CVmkEIsRCrHskiPyBdN1pCN0/sRY4hPkfcKiro7KwanleSwI/
	DejaYHMiKFV4Guf0oCRJd94EAnzqQP0Pj2Psf7r6pDvDshO4krJw98kBDRLZFz7OEeCbSdml92l
	GCKRvGh70q3Wfjdn/YCxDiHB633dsI7rAxKSe1Ak8cflaFtaRw6VKZeT0wp9MGqwuMacmHj/3Fo
	392ZZRl5IWR6KFWvkIN0Tg/B3/M+53PTT+I8nTOn/qPouZQGh7V9fE1LOujy4MZqvKQQ==
X-Received: by 2002:a05:600c:a08e:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bb887e0682mr741332045e9.4.1796114389446;
        Tue, 01 Dec 2026 00:39:49 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm638402105e9.2.2026.12.01.00.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:49 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 00/12] wifi: cw1200: add XRadio XR819 support
Date: Tue,  1 Dec 2026 09:39:36 +0100
Message-ID: <20261201083948.2283803-1-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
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

The XRadio XR819 is a 2.4 GHz 802.11b/g/n SDIO chip found on Allwinner
boards such as the Orange Pi Zero. XRadio likely bought the IP from
ST-Ericsson: the XR819's host interface is based on the WSM interface
of the CW1x60, and it reports the CW1x60 hardware revision. This series
therefore adds it to cw1200 rather than adding a new driver.

Patches 1-5 fix existing cw1200 bugs. They do not depend on the XR819
changes and carry Fixes: tags:

  1  a double debugfs removal on unbind
  2  SDD elements read without length checks or unaligned access
  3  SDIO transfers from stack buffers
  4  GPIO interrupt setup not unwound on error
  5  mac80211 unregistered after the interrupt is freed, so every
     unbind of an associated device ends with "stuck in firmware,
     killing BH"

Patches 6-7 add the vendor prefix and a binding for the SDIO function,
with an optional GPIO interrupt and MAC address. Patches 8-11 add the
XR819: a first-stage loader written to SRAM before the usual firmware
download, two preparatory SDIO probe cleanups (per-device platform data
storage and checking sdio_enable_func()/IRQ subscribe errors), and the
XR819 SDIO support (ID 0020:2281 and card reset on probe so that the
device can be bound again after an unbind). Patch 12 takes over the
orphaned driver as Odd Fixes, as I presume someone needs to do it?

Changes since v1:
- Remove "Prepared with ..." lines from individual commit messages
  (keep AI tool disclosure here in the cover letter).
- dt-bindings: vendor-prefixes: use "Guangzhou Xradio Technology Co.,
  Ltd." (Conor Dooley).
- dt-bindings: xradio,xr819: reference wireless-controller.yaml# with
  unevaluatedProperties: false, and note in the description that power
  supplies, active-low reset, and any optional host-provided 32.768 kHz
  clock are described on the parent MMC controller via vmmc-supply /
  vqmmc-supply and mmc-pwrseq-simple.
- Split per-device platform data storage and sdio_enable_func() / IRQ
  subscription error checks out of the XR819 SDIO patch into two
  preceding patches (Ulf Hansson).

v1: https://lore.kernel.org/r/20261119175002.458988-1-arthur@aheymans.xyz

Firmware
--------
The vendor firmware is not redistributable, and it speaks a dialect of
WSM that cw1200 does not: it reads bits 6-7 of the message ID as an
interface number where cw1200 puts a link ID, and its TX confirmations
carry per-rate retry counts in place of the media and queue delays.
The firmware these patches are tested with therefore comes from a
reverse-engineering project and speaks the WSM that cw1200 expects.
The firmware is written in rust and runs on a ARM966E-S core. It
is licensed MIT OR Apache-2.0 and builds the three files the driver
requests, xr819/boot_xr819.bin, xr819/fw_xr819.bin and
xr819/sdd_xr819.bin (this one is pure calibration data).
Code repo:

  https://github.com/ArthurHeymans/xradio-open-firmware

Documentation on the hardware obtained through reverse engineering and
black box testing.

  https://arthurheymans.github.io/xradio-open-firmware/

I plan to submit them to linux-firmware once the driver side is
settled.

Testing
-------
Tested on an Orange Pi Zero against an Intel peer with WPA2: station,
access point, a 10-minute traffic soak, and repeated unbind and bind
with both the SDIO and a GPIO interrupt. SPI is build-tested only, and
without CW1200 hardware, patches 1-5 and 9-10 are tested on the XR819
only. Details:
https://arthurheymans.github.io/xradio-open-firmware/orange-pi-zero-smoke.html

Tools
-----
The patches were written with AI coding assistants from my instructions:
OpenAI Codex for patches 1-4 and 6-11, Anthropic Claude for patches 5
and 12, and Gemini for the v2 split and binding adjustments. The
assistants also ran the board tests above on my hardware. I have
reviewed every patch and take responsibility for them.

Arthur Heymans (12):
  wifi: cw1200: avoid removing the debugfs directory twice
  wifi: cw1200: check SDD element lengths before reading them
  wifi: cw1200: bounce SDIO transfers that use stack buffers
  wifi: cw1200: unwind GPIO interrupt setup on error
  wifi: cw1200: unregister from mac80211 before freeing the interrupt
  dt-bindings: vendor-prefixes: add XRadio
  dt-bindings: net: wireless: add XRadio XR819
  wifi: cw1200: load the XR819 bootloader into SRAM
  wifi: cw1200: copy platform data into per-device storage
  wifi: cw1200: check sdio_enable_func() and IRQ subscribe errors
  wifi: cw1200: add XR819 SDIO support
  MAINTAINERS: add myself for the cw1200 driver

 .../bindings/net/wireless/xradio,xr819.yaml   |  55 +++++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   4 +-
 drivers/net/wireless/st/cw1200/Kconfig        |   6 +-
 drivers/net/wireless/st/cw1200/cw1200.h       |   9 +
 drivers/net/wireless/st/cw1200/cw1200_sdio.c  | 200 ++++++++++++++----
 drivers/net/wireless/st/cw1200/cw1200_spi.c   |   2 +
 drivers/net/wireless/st/cw1200/debug.c        |  19 +-
 drivers/net/wireless/st/cw1200/debug.h        |   1 -
 drivers/net/wireless/st/cw1200/fwio.c         |  67 +++++-
 drivers/net/wireless/st/cw1200/fwio.h         |   3 +
 drivers/net/wireless/st/cw1200/hwio.h         |   1 +
 drivers/net/wireless/st/cw1200/main.c         |  50 ++++-
 drivers/net/wireless/st/cw1200/sta.c          |  26 ++-
 include/linux/mmc/sdio_ids.h                  |   1 +
 15 files changed, 367 insertions(+), 79 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml


base-commit: e1dd8486807c1acf9551250b7f81e116a21e6ad6
-- 
2.56.0

