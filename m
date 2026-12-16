Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457965;
	b=Z79HQTD1VgZ/iLtSX7U35GQQWzduEwI0GlzmPilus/0maURM0/15oU18qsdG0wLoZwpp
	 e/72hoYaThFZ13Fhqk2tYVqFpnCR7myf3YOuLQE0BVLJybCXhXHRannRx2i/VC3KyTI0j
	 dx5Jl4VSBP1HjjQL6j5afF5s5cF8mRdIDv4oIhye/OXw+5XFKZ+MLbxAIY/2N3qr5ClzV
	 JQDnbCtggfBCBihjIgec0OWsvPdC7jB6b9URGND1HBAyCirVrkj9zNX2b2JCm3M0AEVP6
	 rOW/rGyNl9T8Iosf406X9lA5VtEb3XQoNEF1EA5t4kqbqkPGVSgnG6voqspVqy3BpiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
	b=c1R0oo1bB3Rk7Hc9YtsI2F7D01ooeVRooLn7C3hWGwX7fy4E/lzJMrNEdS55dQqE+wAx
	 lM3JhRcEKswhQ9yqJCzUgPQD1kuIaywKOgpwBl8j3RDhIpkaXjukXPzsEcIrdJMYGfOpc
	 wcURNBbQQAcz4zaHOw4mLyN6Hdf7gy3R1E+LySvrOQyBh7iRTzBBVcatHEYxnsteEu3lQ
	 C7qbNYmT5ObX3NpnodRDWk5Ow+kugaasktXzewlNYdnI7ubEo7E7XgJtA0YT/YwJVDp32
	 xT8blNB8K5zZSfnZaDe65jWG89ay5MxeVlvXPx7P7XYJlDji136glesrD/pO/jSvajQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqV1rtKi;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FCC606A331
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FCC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqV1rtKi
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f4b1592265so414385ad.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457963; x=1798062763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
        b=ZqV1rtKikBt19Gr1qy/65IowjFbdS2uPU0JtqIOBsMI/wqgcou9PIGnXOwwyy2naQk
         st1lXW7U1GKlhhCr6F3g6T3vbzSUWl9sCQa3FVNZcsxwNE10yiPBXrn0y1Y98XgAIoxF
         hvWblBmXWXBIdma+KMNtNVgYB3dPa4MYSYB65gL1zS7wfT1bzOF7TF17tl0f+Fuk2LlX
         Gbd1M+M4DyQ6Rm94GErUUKbwhwB74gGnGU68r+kZ/hOX+EfdEZa6DLaia/hpGYYdZH8q
         ystP1Qs6GvKVFJa33W76cK2gxF12jx6Gli+ghgZ9pDtppcE7MexJus5tV8DHOKMTTHms
         BBUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457963; x=1798062763;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
        b=likdM9IW85Sx48xoKUgR7Or1tBQR851OGeqZifW2PRTI7qCVD7Z1nqmxy0KbPUu8Tp
         AcPcKsOpFT0NnUyrKfCdd/LXIprbPkyurSE7e7kDA7dmxdNNuXqS045JUbsUgSQwhk9H
         QVV+QmzOtYoS0hm6VAqWPfSsAnG80+REHreCXG8qMdxmUAshLtz3SWV22gnRxtpxraKq
         UibTDha1IUxR+adpGHIA0wz8m+3ELOGmjoCpMSujXQRQMwJkCnXhwdSYFXkrMegzbQpl
         PWqcm4u/ZszcqCFooHxhFAdDUeKm7aMUUFFsnpnT/iXhE3dfcVJdy/T9nPjH4ECaFKQT
         W9Rg==
X-Forwarded-Encrypted: i=1; AL+hErEY9TGVmoF+bcfnVsVNp8nt3AISuzSuiVrXumW1qvFfepWRqs0j/hVb+mIpaFsOwy4gcNWp+InkFpEb@vger.kernel.org
X-Gm-Message-State: AB4q+uFjIQcPO9kurmJgW7ANa7+hylYS/8k3673zv8Pse7wqmofziRgZ
	tALhIXErLnnM1A65pRuXp4A71fvN6jbHFWvwkExLLrEn88FP7q/3gdrD
X-Gm-Gg: AZFdTZfWWHchnYyxtpSay37A12+Zka4wkEa/GSex8S+iTfuND2AjF1/giGV4LEtZ702
	0X2nqK40B9qgGZKb7G+MrbNxh/1pdZc2NG9yNvMyDeIcgyJbcl+WTmeyk/sR67HqdPuLp9WUYLJ
	yb9lS1d2kRHCDS7PjBW1Ju+NW6mJmZKEGuEe3Hsqsik9v3p5ZmuaS3v1xNwRLtthU/aarZXuWVI
	1wI4xibXFIYP7Y/qjlSZdsswPrsDVsU2YJqa21AH696IUwTixl0iKGr16dKjKtiA9WCML3vYsZw
	dWNe1gFX/gwEyoKVpvzrCXpR72X+qXCstUNl1bzPovqVhSjfoxLOIwXPRmCwk19s8uXpCypu7JB
	pyva/fLPUEBwsMpz6c1X2EG7d89NA656z6eecu6Z9P+PgYsxTf8+U+OTW2C4841tFkZ1rIX5xUo
	EAXfq4ffN2e+WifRMDhpJnxBSOd4CMgFV+M0EGeGN7iHO8Z5DZQ1F8eggLiJ7iwwO1QNKDeCeLr
	i9axyw3RgWSqQGTynHtqKepyQa3au3Xq1mv8TLGS4oY9+gAs2Y/BtJY1vMEngtCSSbkxV4H/cmo
	s62nJuG2cRVWbEWC8fGpj5pppZzD6IeNBdFvgd/yoFM0C6K2fapFovaryRIRWr14/AeM0CSuQe5
	YaB3XzKN0HtasALvIZULlY4DOJ4T16AIycUlpt3PLbyagnVaQXos/sBUGzGLeEUCYqDHpFJinnd
	B2UPhmHPD4
X-Received: by 2002:a17:903:32c7:b0:2e8:4f3f:60dd with SMTP id d9443c01a7336-2f51f299a64mr33231215ad.37.1797457963372;
        Wed, 16 Dec 2026 13:52:43 -0800 (PST)
Received: from rahuls-x2elite ([14.139.157.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc028sm56060085ad.74.2026.12.16.13.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:52:42 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] platform: arm64: HP OmniBook 5 16 embedded controller
Date: Thu, 17 Dec 2026 03:22:31 +0530
Message-ID: <20261216215233.1962-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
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

This series adds a binding and a driver for the embedded controller of
the HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the Snapdragon X2
Plus/Elite SoC.

The EC sits on I2C at 0x76 and takes commands through a mailbox. Its
protocol and its command and event codes follow HP's ACPI methods on
this laptop. The driver exposes the fan speed and four thermistors
through hwmon (the thermistors can also serve as thermal sensors for
skin temperature zones), the mute and mic mute LEDs, the keyboard
backlight level as a read-only LED and its timeout, the function-key
lock, and the F9 and F11 hotkeys, which only the EC reports. On suspend
and resume it tells the EC what HP's modern standby _DSM tells it.

The hwmon device is registered from the platform driver, as the other
EC drivers in drivers/platform/arm64/ do.

The board device tree that uses this binding will follow in a separate
series to the Qualcomm maintainers.

I would like this to make 7.5 if it is not too late; the ABI entries
say 7.5 and can move to 7.6 if it is.

Testing: the driver has run on the laptop daily since late September,
on Qualcomm's qcom-next, including suspend and resume. The board device
tree with the EC node passes dtbs_check against this binding.

Changes in v2:
- dt-bindings: describe the EC's event interrupt, make it required and
  add it to the example
- Drop the kbd_backlight_level attribute; register the level as a
  read-only platform::kbd_backlight LED with LED_BRIGHT_HW_CHANGED,
  notified on the EC's keyboard backlight events
- Read the LED state through a named mask instead of "& 1"
- Explain in a comment why commands without a reply do not read the
  reply buffer, as HP's ACPI does not
- Add a read-only fn_lock attribute, notified when Left Shift+Fn
  switches the mode inside the EC
- Add suspend and resume: display off and standby entry, then standby
  exit and display on, as HP's modern standby _DSM; retry the standby
  exit, since the first transfer after wake-up can fail
- Retry the event read and clear in the interrupt handler: the EC holds
  its event line until the event is cleared
- Link to v1: https://lore.kernel.org/r/20261109104914.1534-1-theflyingrahul@gmail.com

Rahul Pon (2):
  dt-bindings: embedded-controller: Add HP OmniBook 5 16 EC
  platform: arm64: Add HP OmniBook 5 16 embedded controller driver

 .../ABI/testing/sysfs-driver-hp-omnibook-5-ec |  26 +
 .../hp,omnibook-5-16-bf1xxx-ec.yaml           |  54 ++
 MAINTAINERS                                   |   8 +
 drivers/platform/arm64/Kconfig                |  17 +
 drivers/platform/arm64/Makefile               |   1 +
 drivers/platform/arm64/hp-omnibook-5-ec.c     | 555 ++++++++++++++++++
 6 files changed, 661 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hp-omnibook-5-ec
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
 create mode 100644 drivers/platform/arm64/hp-omnibook-5-ec.c


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

