Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526372;
	b=DudMXbaxeB4ZCA2PyqdBzZpTqMJ5lnCuUaGnasN9+ZNOqW6sKSQlV/PpAzru7JR+w3iS
	 5A6PME6+9XmbOugke2uc121WO4ZwoEjf+gK1V9rTfUFaBCs9s0p+KCYllmkgLKa+HMfhC
	 mNykhP0Gn7jWupa/6zfwAu9N/YMSeK/cwETpXCR1fT3B5cOcx3KDtTMb8oI82rgdICouU
	 /YUBGW8xLQHbRQn5UfMzHu3W4fCooM5YLGfpCsxq0I6ojuPelBiplNcBipXJKVWCipqyj
	 ALXTeXDaZtuX0TQbN8ywH1PgjRNjkmLFJJbo0Zdp6EOL48uyq7kJWsbH/JbbP5tTKLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QBmfnIMnj7dc1G8/tEacb1KnkjBuhdGUK/Xz7sDp298=;
	b=O0W9dvIwbJ4aHAmN5SFdemYy+DYMyF3nwmJX/MYj/LueyxVeZCW4feUo59SLAGF/4j7O
	 iCkYnBN/Yfrkil2IxhJPtCMKQn1PK9oAqwsRaj5Kz10zL/AqgnGx5F+zGaGIigykpPtBd
	 0EQNbepDTE4jQyxw2sV/HlnS+MZ2I4noXxuWB5aWGK0YaqVEjxpCVjrBnEWeLeJ0PkwBL
	 iC8POA83CvuOGL3zFgfHXnvbrwHBEfbdDWSvOYzVCxmY5M7lCKSWHoUF9+HupUqZ+zkHn
	 JFVBgFT7gPxjJQdul3MSbeg2lZeGZLGPoNQsK1o8D7fOX+RJlWWVTyNTMe+fpttge0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRfmaJp4;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC285606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC285606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRfmaJp4
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so2424373eec.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526371; x=1798131171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBmfnIMnj7dc1G8/tEacb1KnkjBuhdGUK/Xz7sDp298=;
        b=IRfmaJp4K3R3xNqnyhwuD8+H62HuLXb/jC1yiQAoOHXI+BNKRDsc7oCwrwvafxeJ9n
         fVZqcWvJYoZlxoL3I873tibbj0UKpfUIK9T79g8wR4AZLnPh4yJzLJkNivVw1gAB0RK7
         /78ZGhxDGohGtnn51xlK83vFO/VFahMsdlinDyebycrA3QfhcBiYR/Mf9PKT08TwQOtv
         cEFxb9uGESWsBy4B1rAg5YGm9C6KvdsvzipFQ+kfFHORJn9ZpEg/hYjiOloZ+KKm4oUl
         bHKElNZtGKhbWyRLf3Iq9BPEuTywuaFzqdhBdKI1kmbpUNh84pve3D7MjDKZoGZ88zE4
         DgsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526371; x=1798131171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBmfnIMnj7dc1G8/tEacb1KnkjBuhdGUK/Xz7sDp298=;
        b=qB63oRkdxniR9uIwgk+xYBBYfRRMvr8aUfgbHnMJQHrLOS1ypbmcEbsMCPy6lFTr6N
         wSsOwTIhexy44KHQRBtb6HfdkmmJxktNOBKL3W6SFn6ZzVJmXrvDvGv6z+MpOLJGg7Di
         7QPLUNg8ToUy/cgD2FLS7J8W6d1UCTPf3Nn1ji8uUAqG1/E8pEnDZ7qzpANHUdF/ayg5
         U+s4unfQi/qcbwRaNFGLF029W6+0i9shA4XgXv+DfueQ7ys+YEVYUIwfWOWvM6GB/sZJ
         +HLjBRqVtQlkFbnKFikWizLoJl5iURZ+ju/A6vwkWXnPOnjOKjvCCs9CQmxOs4MObuJB
         +NUA==
X-Forwarded-Encrypted: i=1; AL+hErG0aKBzQJXLXv+I3Zn6k2hxtXGuCFHoz3XNUdTcnRfaVZd+Krp/i+7e1+uccg9+4jq5bBMfFA2En12r@vger.kernel.org
X-Gm-Message-State: AB4q+uGgu0aCpFYYXss0AoallwVWRekg6Yhj5Ituj+TI3ZCvKwmCTKVZ
	eyTIn/bbyklkws+JGJLTmX3iWum38esT9m9FX6OCZ18QIIQWbVdXlPC1
X-Gm-Gg: AZFdTZdcw3QPg8osgYI7+Fne8RyD1EHJMlph50MIyzznR1tnzp/BORpJXv5FKeFRZJ4
	JOb+FKeikha7hvoeM8RtjdRUBPRLlsC02lKp+C/NH6oBKbDlxupb84VsPYN3FEVvVGPlYXRSLiI
	ZL96ljUYyijgwT9gjezQRoY98D8qxggUrykUH/2g9m5Sr0fR5c329S8XYpq+/WQfoco9l3XWZ8S
	AD9JmpDti5ysIs1KZuUHkFv+2ajETcDkJEk6Pf0gnPdBzG9bEc3X1tY+MnOpV8/5cNOXQ1nuL6r
	A6QH7bXxLIa23FltHZ5I1V4PmOlTRaKWrs6PgTXMdHOxowVamreCfKEnaXSVFBGW8RYK6eUTPTP
	EV32NBEtyy5gDRpNbvP5x/0P4o87SleFtJIzxfji1ZAIY27d+++Fj4uuDIPoGoRqfU011SwrAdP
	mECt175E641vJQLHH6rZyUiqU2/9KX9dM9YghuRG5MBFg31L+zLaqxParS6SVkqx75XVrtJU22S
	kL7LDRFCRAUFPhqEjDx3Ul0a18WkLYN9jAIfyObYm+BfQ1a5jqobLJw76pFUDM/5d+SmRa85+Lj
	SNBTY3wC1qHze8vZY476pWdcBbCjdnU1RVMdQUx89ofsQMrgmffGi1VwT9o179Ex6HzhEs2U2Ji
	gEXsLCXwF+HGseX9sk8o27funGvOLYWvFrrTCvax5Vw==
X-Received: by 2002:a05:7300:7b92:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a725d9be0mr3160309eec.17.1797526370736;
        Thu, 17 Dec 2026 08:52:50 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm22600755eec.27.2026.12.17.08.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:50 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2 0/3] Add the YourLand CodeBook
Date: Thu, 17 Dec 2026 16:52:41 +0000
Message-ID: <20261217165244.2284702-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The YourLand CodeBook is a 14-inch RK3588 laptop made by Gedu
Information Technology (Shanghai) Ltd., whose brand YourLand is. This
series adds the company's vendor prefix, nanocode (after its website,
nanocode.cn), the board's binding and the board's devicetree. The
company agreed to the board going upstream; Zhang Yinkui of Gedu is on
Cc.

The board's Bluetooth node uses the BCM43752 compatible from a separate
binding patch, sent to the Bluetooth maintainers on its own:
https://lore.kernel.org/r/20261217165157.2284544-1-weihong.guan@gmail.com
The devicetree depends on it: until the binding is applied, dtbs_check
flags that compatible, so 3/3 should wait for it.

Tested on the machine: a 7.4-rc6 based kernel booted with this
devicetree, built from for-next (b26739a00150): the eDP panel and backlight, HDMI0 (a
monitor's EDID and ELD, page flips, audio), NVMe, eMMC, microSD, SPI
NOR, Wi-Fi and Bluetooth (on the fallback compatible), the keyboard,
touchpad and both USB-A ports (USB storage, each with its VBUS switch),
USB 3 on the left USB-C port, the USB camera, the GPU (panthor; Mesa
Panfrost GLES 3.1 and PanVK), the NPU (Rocket, Teflon), video decoding
(a conformance vector each for H.264 on Hantro and HEVC on rkvdec), CPU
DVFS, audio playback and recording (built-in microphone), the RTC, the
lid switch and the charge LEDs.

Besides the usual Rockchip options, the board needs
CONFIG_DRM_DISPLAY_CONNECTOR (HDMI0's 5 V supply),
CONFIG_SND_SOC_SIMPLE_AMPLIFIER and CONFIG_SND_SOC_ES8326; arm64
defconfig has the first two as modules, not the codec. brcmfmac looks
for the Wi-Fi NVRAM as brcmfmac43752-sdio.nanocode,codebook.txt.

Left for a later series: the SC8886 battery charger (waiting for its
binding), the CW2017 fuel gauge, the USB-C PD controller and suspend.

The devicetree was written with the help of an AI coding assistant
(Claude); I reviewed every line and ran the tests above on the hardware.

Changes in v2:
- vendor prefix nanocode for Gedu Information Technology (Shanghai)
  Ltd., instead of yourland (Conor); compatible nanocode,codebook, file
  rk3588-nanocode-codebook.dts
- the BCM43752 binding sent on its own (Heiko)
- devicetree: comments that only repeated the node dropped (Heiko); the
  two USB-A ports' VBUS switches added (v1 relied on the bootloader
  leaving them on); microSD at most 150 MHz (SDR104 at 200 MHz fails
  reads); GPU sram-supply, microSD supply no longer always-on, no
  cap-mmc-highspeed, nodes leds and charger (Sashiko); the commit
  message says why the left USB-C port is host-only and why the
  headset microphone isn't used yet
- Link to v1: https://lore.kernel.org/r/20261216135757.2179563-1-weihong.guan@gmail.com

Weihong Guan (3):
  dt-bindings: vendor-prefixes: Add Gedu Information Technology
  dt-bindings: arm: rockchip: Add YourLand CodeBook
  arm64: dts: rockchip: Add YourLand CodeBook

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |    2 +
 arch/arm64/boot/dts/rockchip/Makefile         |    1 +
 .../dts/rockchip/rk3588-nanocode-codebook.dts | 1418 +++++++++++++++++
 4 files changed, 1426 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dts


base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.47.3

