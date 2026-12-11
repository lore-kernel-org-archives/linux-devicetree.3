Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997426;
	b=j4AGPEpSU0mvzYitm4F7154E0tqFJIRO7h9dB+lWv7LGjNQxbZPuqWKJCcJFCatDrn5a
	 /wyIKzlcXlZarxQ0NfisqGHoC4uzfLD9iO2VBfOxinmSasszUpXPg8+w8a2RDiRfRxt7K
	 tde9JgdGNnksN0cICT2Fi0/nA0cNPU+XDFf7O9sMsQuHjMWeil1EL0hcymBcwRmcHFG46
	 J0MAbEJ4EqaX/OuIzibxxiQGU4vEcPw7UzatN9Gszx6sWCN3BOenmt1S0WUuDgJYC1JsS
	 5z2KaoLLFdlMY+IAVhtcvgpWWYM12auKdItbDTCyirjFw30UnX6mqY5W1FXk0Ua6c2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
	b=D0lPYTKJ3qnypCc/6d2CftyN6tYlHB/7T2pxFS2HbwMSWE/eUSUO3slgnfeNuI5zI3us
	 Ca7kZr1/JgkPVD7a0bFZmiofhPcxo0krU6G4aRImITrNlLNt5TC/I7v4qF1S1lwJvLRa+
	 wRNeORMKvuTs4J4Retv3f7eNz5HUHEYYqBXAKHeuY7dDsXja2keTSRAFjKtqEd5McH9ZZ
	 6cG0zXRjgA+eJKuOtESWs31gs4fnOUYA8Js3sMPjTyNbdtt5HXX+OZhW7iBhv6j4urcfU
	 dlQJTr4oRcxoS+Rq9o0nR3JKPAydddNtyT7yn5ZQhdivl0GXK3stMhdWA0JgnYIO2ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TtvvijrH;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC40606A32F
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC40606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TtvvijrH
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55b2b09e44so155859366b.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796997424; x=1797602224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
        b=TtvvijrHkqfvOt8VI6972cqQC0q4kIY3xHbQD3OW0uF3X3Hs2gNubTNZRNII0gctU2
         +/a2hEm3IB2BcBywhU4+1hrztyqBJrE26c3NXRjpbxt1KeEVsAf3IhsJPbh6Lv3qlRTS
         zt1q7pl3VKlyMLp8bmKrvSapCqbfcIwtcmgwI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997424; x=1797602224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
        b=HXYZUPMxlynL8iDB5sx1zOerY/2TBcgowyPJi8FsLDMKEmC6In+v8gdB4LGrlqzlvx
         RoFu+FyZcei3fb8ClPDFzd7l8LqwMHsmiMj1CpboF7cTBRfUbwzpC80B9z5HOxXGKP2H
         Ozq1ZsFzHhnXpvBmDOmjN3zQt1anYFfpnVYHjMCCI0kbVg95hwPayLsDpNXdCVi50JmI
         XetZah8sMbPHGBbzNBwIlaxNznv9tWuFe3KueYXSlmTqq3jEKyadQmH0A5n3cP87vkM3
         omxFnKTayFrV50NjkwsL7c35BCxa827QdWVAR1bqpcxmRq/CNwXKz7nsOzaFk15oRAW5
         mLzQ==
X-Forwarded-Encrypted: i=1; AL+hErH7tYZunfjpnmU8Tgv5Ub9ymo6cslPYuWCWgUrZiTQgyj4gBBxiV7SVdf4cIPLwlVqcft8oIv9eLhuJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFZBH6/S1ZQmgfxaYFzErAGTdVPVbtYRL4JhMIVOLOI4AiYv7EZ
	VsQZeg4dToPSNaXdo783d2ZESvJbH2QfgR677ioIHYrnWHVA1AMpa3C5jXTTQdL+QsU=
X-Gm-Gg: AZFdTZdPFSDRWFAmDzbdXdcQQSB5nk2CpHmIQSbTNSBEkbUpQv4p1BDxIhHmiMAKT9Q
	Zbpcsk/XYB3Im7VMIzNx8O1n/9lDcJ/E0y4sMbD4EnbdBaGkUbW/EUvPywZS4SK3ZXScgIgvFcu
	RgvV/cYLMzF7sGy8TNjk5NHZDMHq+JC+Cy/9HXI8hf2x3PobTpF4mwu+7lWlZgPRRSR/bGfV1VK
	zcmqFXGyrKbWK3lCcFf4lihU4p0qC3/zlJc579tPOXR4vUWJALO5tRNwAe2cnEvhLr0fFHfln7z
	InXaY3qk14BSeG0hX8S8DfEa8t35Stlt4IduuS6D4YApx1lPmRv0IsF/pY+uOOxH5ePkZ2vTLPi
	C7mF99JVo2yx+TF3Yp4V2NFZSMVfzMS6PXk4FWKuQxF7nWpJEiqIYkwDcLzXRQAQP3gJ8+8ntOi
	PuhaDa9o8F8hi9ZVEMpR8omsRYdhNt+Y1iLSX+qQqAbAJBscDu5dWy3fUdKa509/ofZrBLqgL/8
	aqhWAiIO9Z7JUvIUPDMIvfQO5gDxDhzc+ZY6MUTbnAiTob5OZT/P/ZYabgTHkYizEvKcYzD8+iK
	XZZP4xC1GtW/6KD01oxVDJ8asdyd2tBBEQ/IgryygtnkPN62X2XDThKXWRJEpOtjl41owE3AG3F
	s9BYxjfmFjsaYHbrBeM76wxKunKsaVU/ezo0qyvzkJUlIRoH5nD/TIuETOMbY468HoqnL1CsBzx
	rTw1NSGQ09BMEjbdoKiY43UNdwQ+lRNGMGft/aGUbrj201IrM=
X-Received: by 2002:a17:907:3d44:b0:c55:9359:ee5a with SMTP id a640c23a62f3a-c55d0cc1ec5mr201824666b.4.1796997424055;
        Fri, 11 Dec 2026 05:57:04 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:03 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] drm/panel: synaptics-r63353: Fix the reset polarity
Date: Fri, 11 Dec 2026 14:56:52 +0100
Message-ID: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

The reset line of the Synaptics R63353 panel is active low, as in the
example of the binding, but the driver drives it with inverted values
and the only board using it declares the line as active high.

Fix both. The driver patch adds a polarity quirk, so that it keeps
working with the existing device trees. The DT patch must be applied
after it.

The issue was pointed out by Maxime Ripard while reviewing the hw
state readout RFC [1].

Tested on the BSH SMM S2 PRO board, with the old and the new device
tree.

[1] https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/

Changes in v2:
- Add the polarity quirk for the existing device trees
- Drop the Fixes tag. The patch must not be applied without the
  driver fix
- Add the polarity quirk for the existing device trees

Dario Binacchi (2):
  drm/panel: synaptics-r63353: Fix the reset GPIO polarity
  arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity

 .../boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi     | 2 +-
 drivers/gpio/gpiolib-of.c                                 | 8 ++++++++
 drivers/gpu/drm/panel/panel-synaptics-r63353.c            | 8 ++++----
 3 files changed, 13 insertions(+), 5 deletions(-)

---
base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
branch: r63353-reset-polarity

-- 
2.43.0

