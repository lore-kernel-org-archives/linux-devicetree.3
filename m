Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429505;
	b=36AfttZMTo/PCMZNuKLvJMtKbIo8s1/uNmIFh7LdzkWve+mzc8hgFJd6GCLh4rIlQkqm
	 F1DZJpsIGtrZxrKX4YyiPWPMiBLOyNbDiL8CM9jG6yqA6ldwbxKB7x5Aq80FThU8yXlcZ
	 i+dBRRknbmx4ErMIO/QbrWpnrmm6F9g86bvUxKxtwlgsA33dkzat6uOMlE14LYayxD2Rn
	 CCg7LtFpJwgxSlBZiKFjO5xkQbQx4Ht9vmb1j9GAUnY962tgUBuw00oiC368hD/QZOuoM
	 EIpNUBHPTDyElicd8502gIkuz5/i3N8clHwRjxJWoDFJwvAFn5d7iW8/vFd7k/8ClVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
	b=qZxkoY7akF4E+AlbiJY+O6a8qp/oPktwEV0Imk+zjyl0AFPtu2If3dAV2C397trN1jGY
	 LsguwPnPo/u6jwI4FNH68vH4o/9qNJ//GDWU6jtQcUsunpFGwBhslBB9Ib+APYujNefY8
	 gGWFyNm2Vw+eGb6jz5SuuRHa9s07MEV3So143FF6BIGWZQzjWvT7NP2sl6y1cXZc7MJL8
	 C6h3Ey+p40UBew6SkOabjxg6XIb1hvXszwXypBroqZQjbNN0pm8NOGggj6od7mzZp+wgc
	 oBUR3aK0v99damITuDr6XA0UJO35Vr3ZylSM6KjEZiPivdeI/NdiJHCPbN9wBjR/vJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvZxWaF0;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85172606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85172606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvZxWaF0
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387609bc451so27905eec.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429505; x=1798034305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
        b=qvZxWaF0gqlvnLAMV69lqGBxP2LsUIBaDjAZDeqYoi+GqPE9mW2qWqJsHpLLx6CioK
         awsoEZnTLt40hjp6MkdXPyyQZBODHscDs3YY76y+aJ6pvifrwtv2pJibYBvZBoTcsOH4
         Lr70wRdrx7/6LR49IiOVqOuoxOOwfD++SwfmiRCBLCn43MlkLU0w3dneQJbi6WtVEkrO
         EVuciFB+Y+4mCMcGjzQroLd53qQwi+Q6i4s8sQCcibX6Xnv3+PK3b6ddPD/Xmt+TDOle
         I/RFh6oVo53vEmsQcB9sTO18bCi4zEjrJZEKpRxP1PHj0DDkRsYnMu7VjyfX3+P4t3/w
         Vgkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429505; x=1798034305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
        b=OyrYg2xuBZzJfOkzz13Oo9ZxImSqeSD4H6GQUN+yNDENrVbp9hzUz7RcCgWVm82ORW
         HMpgVdqC+/aWHJNkDV40LQq0hdGU9F/yNGKZgsa5DLeT9UgncLV2ixz2jzOIc5/3ubsV
         pQwlgQhESputul7gZ8fLE0uAzn49mDeM2FqcRBlrMxaPC3Ra8PWBnMmHvFw/QCKjCZEf
         BRlqSi2a6/osjuiPTp9T7Iqit8Gd0PHvYLBI+EQRgi+i+QByKN9oiFBuxq2LtvVggXpe
         +lNWi+zrO1BjYSgSn1GY21z+C4rpBUJlnjbHweXoGI/DamPco4O1VXSR1za61xWGvJ7I
         2zeA==
X-Forwarded-Encrypted: i=1; AL+hErGLooejaF1kYIRdXsuDtA2u1pCiCVcOffZSyNZIzlpg78RBEucOjgqputHCa0GTxc5B+G4pbWZqfzr+@vger.kernel.org
X-Gm-Message-State: AB4q+uFuw4mUBSVzsndPsZZaFLzwRgKHsLZj0Bin6QVJ3dRWCZDs9y24
	q34vK6/ccZm86DC0V5H4nuBiJGh9XTZ4A4Vh963+RwBBeL1OjWr0vlW8
X-Gm-Gg: AZFdTZeNAAxzFi1FKo8dNNw7hAGfdupoEUFnkA/AWFD+q+B2heDBq4inhjXpfajCKZe
	qtGj/ZzxRfRdYzhwRt4As1alHYHRy1w7kdzChI+nuDcpa9dp8RzcsufRAo3lIaYSlOtC/cP97ba
	4EmNsuzsX1ESQRKmN1dEPbqcPgyWo5zV88J9bw2E3IvRRkhN6pujMGzC4hWK7mEY+fs++/2+ie5
	6HhUkHfX2Pg6qRA6KzKUgmsvq5MDkfr4w1LVWt/XQQh5IqaPtxIeamxa3AoJPXEosfIErDjZcwX
	R1MURcVsC9Ghh5Hm/M2ZkGhDWSijJkS9/tCZz6EB5+vxwaLfwuhPxzO33hYQo3KkgX4NAPj+iTS
	AaORHg2XFkxImYUOkIECaPZLtR+sBJtYoDHc3/vYCBYIA0qpcLHj+2cs4+Kc5t8l6FlwSBipKuY
	FsREQheR4m6A9S90YpoPWmUfsZPwSHWI8iZbMXm9xoowllC2zJ3JghyEsfip6k4Mwz0orYAutit
	MqKNGgXUIIl9LzOoMbmD55/M3vkc/+laJycuOM8RKT0Vv2YeWkS03pM4l5rcumOZ9i/LJio77nv
	Vu1DFc02rhAj7DTEw7vTUs7B5JLuqckLXSm4aX9WKIRpW3+RCFwIzSaAKm4fXJO28SI1AOfrOtg
	hJmW7yTrOSwVelIB+3GaL
X-Received: by 2002:a05:693c:2298:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-38a6578d116mr134459eec.3.1797429504483;
        Wed, 16 Dec 2026 05:58:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 0/4] Add the YourLand CodeBook
Date: Wed, 16 Dec 2026 13:57:53 +0000
Message-ID: <20261216135757.2179563-1-weihong.guan@gmail.com>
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

The YourLand CodeBook is a 14-inch RK3588 laptop. This series adds the
YourLand vendor prefix, the board's binding, a compatible for the
Bluetooth part of its BCM43752 (AP6275S module) and the board's
devicetree. GEDU Tech, the company behind YourLand, agreed to the prefix
and to the board going upstream; Zhang Yinkui of GEDU Tech is on Cc.

The BCM43752 compatible takes over Hugo Osvaldo Barrera's posting from
June, which wasn't followed up: per Conor's review there, a binding
entry with a fallback compatible and no driver change. Hugo is on Cc.

Tested on the machine with a 7.4-rc6 based kernel, booted with this
devicetree built on for-next: the eDP panel and backlight, HDMI0 (a
monitor's EDID and ELD, page flips, audio), NVMe, eMMC, SPI NOR, Wi-Fi
and Bluetooth (on the fallback compatible), the keyboard, touchpad and
both USB-A ports (USB storage), the USB camera, the GPU (panthor; Mesa
Panfrost GLES 3.1 and PanVK), the NPU (Rocket, Teflon), video decoding
(a conformance vector each for H.264 on Hantro and HEVC on rkvdec), CPU
DVFS, audio playback and recording, the RTC, the lid switch and the
charge LEDs.

Besides the usual Rockchip options, the board needs
CONFIG_DRM_DISPLAY_CONNECTOR (HDMI0's 5 V supply),
CONFIG_SND_SOC_SIMPLE_AMPLIFIER and CONFIG_SND_SOC_ES8326; arm64
defconfig has the first two as modules, not the codec.

Left for a later series: the SC8886 battery charger (waiting for its
binding), the CW2017 fuel gauge, the USB-C PD controller and suspend.

The devicetree was written with the help of an AI coding assistant
(Claude); I reviewed every line and ran the tests above on the hardware.

Weihong Guan (4):
  dt-bindings: vendor-prefixes: Add YourLand
  dt-bindings: arm: rockchip: Add YourLand CodeBook
  Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
  arm64: dts: rockchip: Add YourLand CodeBook

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../net/bluetooth/brcm,bluetooth.yaml         |    1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |    2 +
 arch/arm64/boot/dts/rockchip/Makefile         |    1 +
 .../dts/rockchip/rk3588-yourland-codebook.dts | 1394 +++++++++++++++++
 5 files changed, 1403 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts


base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.47.3

