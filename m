Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901976;
	b=U29HY9u6PHWhkfb2hdo33QUyf10+eebfqjXzA8sygVN25DV/M/DSPxRs250cnULpCBE3
	 uBZFP4Ma1HL5sP6SOU+W311KKSgzRoftyb78HTSRuiUzg6l8k+tfAT87fKd4kIEnVz7Q5
	 rHxN2nRxZomU2zYCLVG+jHI8TnVaq8f8+SGNUHvP4lZr2paeQb6DIyjSfKxH9nFunkyRJ
	 PLSfdjxImb7nPV7y55h4gCa6NCKlhbY+ZhojPWNcmWZ2S/02L1AonK8QaIoaljnlPxKBl
	 axlZ0dmWjEqnnr5yX+Ls98iJz3fwOZfd/FhtNtkME+iVDbjbncPLKBmlfEuc33gifCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4dVmgcqePnYXqHpkwSykvTH2t/Zpc5QOvOwOYLUwYgo=;
	b=u5OzGYeVFEySUi+pNEFAwz3gC4ZLeABvQCH0ENxdgxsm2RtkPpAJ7V54SSkzETCIhSi4
	 XTmm0q6zLPPtnwuDphn4GR1zZ96KOS+12GwYTkBmuwQfbn/+uF2hWzchKc//pn0UCqo7i
	 a9+Jg2/dZjfm7+tcmgna3NekYX9812CTzm2Td4MZlyDMOQJbz3mScMHcJG10SzBwJgD0t
	 AF8Lby+3fODOANNECLFZWQN60lBnb3tuTLNMM+OobU3xVZuWjNHrLkymx2ygs0nO3z8O1
	 j+fbEUgIUNkYfcfSKOUlQk6FyA5TlHACNwtXnOMRRySkZb4s7rd1lLII2zytV/ZR20g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zN+FiQbM;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CB0606A330
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4CB0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zN+FiQbM
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so3119425eec.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901974; x=1797506774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4dVmgcqePnYXqHpkwSykvTH2t/Zpc5QOvOwOYLUwYgo=;
        b=zN+FiQbMlr6QOxFrbQG6wHxv39Kaqx3ZkNJpAklS2clpeSzFFBxN3f6jrenN/+bJhf
         zRy7NthCSpRYIsfUY0/8tCcEygEpb3b6f+0/QVJs3Beem+iGxEs2+oQzW3Y1MiowElVA
         nDkUWRCyuw3IETA5Hqg9XlPOogBjHSQN46tkd6ThIEJup3jXk4rwZ7yZZvQIt2zlXLX/
         etgYRzczidm9wQukGY9oIulTRdHvAIuoDbzvo1Q2bG1czMsxYKw8ShGPwI6ZwN3Hz1eB
         m+2Wu4xTkYfmSJ0OEp5cn2Du34TrI0if2+gsJdb2kON+yPCcSYb1SMzPBjUWxMpJttJS
         iFEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901974; x=1797506774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4dVmgcqePnYXqHpkwSykvTH2t/Zpc5QOvOwOYLUwYgo=;
        b=Z4+nw+l49cU4ajxivO/0WJKpk363d8iXJyf+ygY5zX4zeFA0gvWECAZt5jIIOCe9mQ
         8xZ2Dwqzh9lfeRzSL8OXZp0ErE3BvGw7kGaCtAJ0OaTMPvghGWF52QWNWLmDgnj9fvW3
         Wq8c+yWlLk0MSnkHhAMu6+iFDYws03pJnrcvhZ+TSfHdckFbGDBVsxdCrEtMXzHgVxmP
         r/332inErHyi9vHSjSTp3FKdHlaDXI2OiySkQRRUJ9eFGl0pKV4xeg0QqglZw2XAVnds
         tMERzRyvONqMbWrG9gPUk/i0KxGbYw6Y2/Xe6mzv5GOXaRkFvRxPOsv3IGtUAJwhEXmk
         sF/Q==
X-Forwarded-Encrypted: i=1; AL+hErGBGIxMFm6EIDYjPfml+lpBv4+qBRM37AeZvjxEeSbBCH44bBj3tgL68SCZmRsVNMAJnsUj/yPHQr4R@vger.kernel.org
X-Gm-Message-State: AB4q+uEl4uAhLwDT7oS9ukGAbyuOCjEPgMgn/luQWvnjbNEq/aENEYf3
	8jRGfBIj5QixjurlIyC8BZe15di/u+ajzly5fllzIrPe1+ic5IevKa67
X-Gm-Gg: AZFdTZemKHENh22SPLesgJ+s9K4rJQzxg4g5XSogWGvaKK2yHrTjpp0qBWOwqtUNHga
	IDrLiAEcscPfWLy0/HaCGqt9TCbRsyRCOGMXmZhScx82F6/vxw5ewppBnIV923cc2GGkcfnlIeD
	jfEQ/oen6tfDfE5FOx9hAeLrC0oB4MyDXMpUox2+4y1uiDrmJ32WPGoUUOt4aqUG7oLLkizSg8p
	Mg9baHtF7/lUTfq6miKRnSq1qYDaltqURYQltc4LUKHFaZosHT3dzVtwyKnXie6AU8rHEaHK0jg
	ydDNos2F6+pCDhO9MKl0oBLLCFuNGsinZ0Q/nJW3vcDWHkbqHf6rwQF/ogJySIN9BML2JujuKUb
	pCu1rh6IfA8q46txtJjGPUNmJ4haULBE7cBHDlwSGHJ8gy7G1VndJymqb+0gJKJvRNEbQvhNjyy
	q0Z9OACjZk0Adsi5H8dsuraAJFHPUy7qjESC+TEqlCCmEofUx3ewAcUpDyZsvR6VaQwJBVrEPv+
	48PF2Od5AVg+j7cjKs8kWJoqX2rpURiSDXuDXZfxRkNUD4sBJoWNzJhVdpjqOKIq2Qav0mtiF96
	l2aeEtebe2eTQqOFkIJUdsqo89qOIBe3t2zwSUuRxNlOQtOGJOh2Yypr7X57uhkVpq61Ih1q/Tu
	5o3HXZwS6/HmErdqRgRG88Wtp9UO60mymoCjawdoMcwHACpdR
X-Received: by 2002:a05:7301:618b:10b0:386:cef4:1ffc with SMTP id 5a478bee46e88-389bc56039dmr4758346eec.12.1796901973939;
        Thu, 10 Dec 2026 03:26:13 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:13 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/3] phy: sun4i-usb: A733 USB PHY binding and OTG bus clock
Date: Thu, 10 Dec 2026 08:25:54 -0300
Message-ID: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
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

The A733 PHY0 control registers are behind CLK_BUS_OTG. Alastair
confirmed that accesses to those registers require the gate to be
enabled. Following Rob's review [1], patch 1 requires a third "bus"
clock for the A733 compatible. Patch 3 enables that clock for PHY0
from phy_init to phy_exit.

In v3 the A733 compatible kept the D1 fallback. Krzysztof asked [3]
whether the device works correctly when bound by the D1 compatible. It
doesn't reliably: the A733 shares the D1 register layout, but I saw
intermittent USB1 enumeration failures with the D1 reset/SIDDQ order,
and PHY0 needs the OTG bus gate to reach its control registers. v4
drops the fallback. Patches 2 and 3 are unchanged from v3.

I tested USB1 on a Cubie A7Z using two lab kernel configurations,
alternating six warm boots of each. The previous configuration was
the stable lab kernel, which uses the D1 PHY setup with a local SIDDQ
fix and local PHY tuning. It is not the v2 series as posted, so it
isn't evidence about the unmodified D1 code. The new one used the A733
configuration with the v3 driver changes, adapted to the lab kernel.
The onboard AIC8800 enumerated at 480 Mbps in all 12 boots, and
bus-otg remained disabled. No cold boots were performed.

These tests used a lab-only DT, not the exact upstream DTSI. It has
an additional pmu1_clk in the USB PHY node, which isn't in the upstream
binding, local PHY tuning, and it still lists the D1 compatible after
the A733 one. The driver matches the A733 entry either way, but the
A733 compatible alone, as in this series, was not booted. With the
required "bus" clock removed from the test DT, the PHY probe failed
with -ENOENT, as expected. The USB1 EHCI and OHCI controllers stayed
in devices_deferred because their PHY supplier never registered.

PHY0 was not exercised on hardware. The PHY0 clock handling has
been reviewed and compiled, but not tested on the board.

The binding passes dt_binding_check, and the driver builds with
W=1 without warnings. The schema rejects the A733 compatible with the
D1 fallback and the A733 without the "bus" clock, and the D1, A64,
A100 and A523 forms still validate. Alastair's A733 USB DTSI [4]
already uses the A733 compatible alone with the three clocks, and the
A7Z and A7S DTBs built from it pass dtbs_check against the USB PHY
binding.

While reviewing the PHY0 clock lifetime, I found a pre-existing race
between the detect work and phy_exit(). I sent a separate fix for it
[2]. The patches apply in either order, but taking the detect work fix
first avoids late register accesses after the OTG clock is disabled.

Changes in v4:
- Drop the D1 fallback from the A733 compatible, and explain in the
  commit message why sharing the D1 register layout doesn't make the
  two compatible (Krzysztof).
- Patches 2 and 3 are unchanged.

v3: https://lore.kernel.org/r/20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com
v2: https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com
[1] https://lore.kernel.org/r/20261207203810.GA3287559-robh@kernel.org
[2] https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com
[3] https://lore.kernel.org/r/20261210-gleeful-cockatrice-from-sirius-cc326a@quoll
[4] https://lore.kernel.org/r/20261130011623.3475209-6-alastair@d-silva.org

Vinicius Pedrosa (3):
  dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
  phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
  phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733

 .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 ++++++++++
 drivers/phy/allwinner/phy-sun4i-usb.c         | 46 +++++++++++++++++--
 2 files changed, 65 insertions(+), 5 deletions(-)

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
