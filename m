Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117618;
	b=eubFv2vR0H3a9rXqqJgGNn5YYQl3wKqFIH2kjf5uwSbWXMnzzjK0EZNJFTmMO3DvqQlM
	 iLJ6TqPfOL8SwrClblPuULkzXmwcDZ66yRO1T05f0eJzDBs5wq+Yre/r+5nYXhPVz7kar
	 OUcp/eSEglHjjHNbJRyFV1YqAD/6EBorxhVjsrjLBoPC/ujw0TvrEyZkuyhovceGtg3WQ
	 oITH2BOhavXGh++LFVOXnY+ekk0ihGbObO0GqguMvK7ckmZ816IC9URkr+hoHFGVezjxi
	 /4zL6q5k3V+Y9EadatypZivDuBW7azdYnqSEdEyNIuZVQCRPPo0SQBK/oNg9L/AkLcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9DA/IWCO/qlshMsJuv55GQGkuOukPTXTzJcA+6uyTgY=;
	b=n44JMXXTbfUv7xSjmgc/QVDOmVb5yBXxMW4o+xk6p0GTclSJrkd9cm6wLTwdFeYwBiTX
	 ctWFlxFJUqPjw/e8TUdFXgOy1mhc40lMlWSUESm+dqUKT+U0b/ditQmRjWvbDPeuStHbD
	 Q8Dkvtexx59/YGv059BYFOv8AmGRVg/cB1/LiXV7DuJL48kRF+vJPyHCBhte+s6itYwST
	 XGl2Sf3cvXVg8hn0uJ1Uc49RCgv3ACO+S57Z3P9AjQS6Jg2YgE11ebZRc3RMySBnsZITL
	 GJYLLFLihIxIv/25du1RU9vn1wa545umA924D+i72g1Zh8ZzuaJGRlHNWEPQbb7Kl3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=2hBRHcKY;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E31606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=2hBRHcKY
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so1093825f8f.2
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117616; x=1798722416; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9DA/IWCO/qlshMsJuv55GQGkuOukPTXTzJcA+6uyTgY=;
        b=2hBRHcKYmBJHq2K9IIVXPnHSxYOX+rfroLMyE/B20Na4aTg3jaGQhj1okPuHTm1Ydm
         IKAItv0D+NXyzkikQgFX2kJOOG3mfSIxW4pqObAHWNzJ9F545IDRU9C6SfhdFEfCR+Mt
         N34BppUnfBYeOvttpDAypQ7wguH+VAzIsvh2ryRnrWmGVe0GsynRdpgPdEguloCMY2sI
         gJ3f4iNMhadcYsra/hQF2EAcDVNMxNegdXsm0DWVvt3L5NExsod4+VMI5ZJUSsnJClqO
         FUFEhrfbfOoSEdnC0XsuyicmOsInCxBTxm1+23bysEr8k0e9ztxL0E6/K1tLNi+g69XV
         xBIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117616; x=1798722416;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9DA/IWCO/qlshMsJuv55GQGkuOukPTXTzJcA+6uyTgY=;
        b=K7meus3q6rPvaIqomZi/RCZuoRy0FVfhNgxPPrOUmC4gOyrxV4hcpknR4M/xpcyXcl
         +HnmRr1Al3CgDi3ednqDRW3butIt3J1BgmoKUdeXzLKFQ4AjglLd276CUoRyP0pYA30B
         2Yepoj+X/v1nbJtac1H9zlknTDzHjDpR70/EGQzjFP9FwXDWDvtuuABEkDVOTxhWZNHb
         m7bdc8CIPTQCxsGnx9Ov7Xc3STGKEt1l3Q8td1raJH/JqI3tkB+uGD1fLo95JImAM9Xt
         EzqVTELDmBOdDuhapDisw/1MoPsgUZO7A1gPvvWkud1tx4pbH3NJ2LvfLm/XJGPafv85
         jdAA==
X-Forwarded-Encrypted: i=1; AL+hErHZwRc+flWUzEk+Z4nSOn/7PlMaXM+MzMb7d9xhECAletnnEj+i15qNUc1+dTDsQpn8Y0OxKlx4/Ps4@vger.kernel.org
X-Gm-Message-State: AB4q+uHuL8gjZ8CswiyqrlsQJ8ZnLfWks9auee1W7xlJ5pl+O4P1wPIQ
	XI8OwHYs8xvRIDKUtITlUTQAUYt0UOiVhNZAB8qNcgQgmF/SnAdh5NwuM6Vub22SA9U=
X-Gm-Gg: AZFdTZeEzIKqJjdDVjR5pwgUUWhclx010sMBYxlCojurcjVRTrIeDYP1US3ytqGFFpJ
	dSdJMCI+Xvd4zCdOMHLs5YS1Jg+EDm3U9TswnYC2XFeGOOEwxNxsgNb0dXjE1ShN9876Kox6zhQ
	JxDeCjyht0lzfRz6lCa26xuYwh9Ymbeb/2VLHbHk3jMv1rv5A+ev8yPz0ci93JY7qoqsELjO5XY
	5WCubTh6KUbGGTXdpz0v9IWCCsQ70Rx2HxLbPrYClwA94V5XRveIWsDt594GmvxxMobI0jzg1S2
	MBHOL3aPGEQSsgH53QIBSJBDrW7pioqHKaHLlllsfDXQ55MGas/R0lueFNsoX0bOTuipCW9TfEY
	7LqhIeZ3DNUhI6K+ilOHmGNztAhTmp8mmkPOZfWsJFjFNwmOgLgl0lpUsyQeoHZUBqCKFQNOb25
	YmBw7t1WKQ/LI360JBZtJINzrOLDu5u81gV3V/PEfA+3j5DGmLaSd82v1CLlsZsfxfaqca70G26
	I4wcPVwS1LA0zfJjWclXn05Uyf7sQfYvsVGmLQJrAJNcbc7NNxSye244PO9YEH1RTBcAfmoQrv/
	s2nTBkJ57AK6G4HU9kSP3U+OUExaON1yJqBlUEtDoa3OF/iPoD52EtYuxERzrLDBRHE=
X-Received: by 2002:a05:6000:4283:b0:4f1:5210:8d0a with SMTP id ffacd0b85a97d-4f152108ea2mr2161513f8f.2.1798117616304;
        Thu, 24 Dec 2026 05:06:56 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.06.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:06:56 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 0/6] phy: rockchip: samsung-hdptx: Describe and manage the
 PHY supplies
Date: Thu, 24 Dec 2026 17:06:45 +0400
Message-Id: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTNJO9gavQphAWWUUcCmY40J4
 e5WXb7F/xsoJ2GFc7VB4peoPNYCW1cQpn69MspYDGTIW6IDpnvjjh6ncRHUHONcamzMifzALvT
 WQElj4ou8f9u2+1vzcOPw/L5g3z9rRNTCeAAAAA==
X-Change-ID: 20261224-rk3576-hdmi-supplies-30926be5ca10
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2915; i=alchark@flipper.net;
 h=from:subject:message-id; bh=G8iBAw8wb4LFGWgBymDzVhW5ZOAcn+oYV64XduN+hww=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSryWTC/4YW6UGLo7+oyJ7f2oLVl2ay79FpOcFdL+7
 Kv5HcuGjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY6l5GR4dlTHQmFyRsbH0/6a//Mc55v4A+mNRvuegm98n3z0y8yQI+Rocvtxbz
 Tix2/xSxcd8vypV7Twpe1G6P1uL13TtydNaf4CgsA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The HDMI/eDP TX PHY on RK3588 and RK3576 is powered from a 0.75V and a
1.8V rail, which neither the binding nor the driver know about. The rails
have only stayed on because most boards mark them as always-on, or, on the
remaining ones, because the RK806 regulator driver always reports its LDOs
as disabled, so they escape the cleanup of unused regulators.

Three boards depend on the latter: RK3576 EVB1, RK3576 EVB2 and Khadas
Edge 2L. Their 0.75V rail is not marked as always-on and has no consumer.
Once the regulator driver reads the LDO state correctly, the cleanup
switches the rail off under an active HDMI link. On RK3576 EVB1 the
display then loses its signal for good, and the system locks up once the
display gets switched off.

Describe the supplies, make the PHY driver request them, keep them enabled
for as long as the HDMI controller is bound, as its registers and DDC
depend on them too, and add them to the three affected boards.

All other RK3576 and RK3588 boards with an RK806 PMIC mark these rails as
always-on, so they are not affected.

The patches do not depend on each other at build time, and nothing changes
for boards without the new properties. The RK806 regulator fix will be
sent separately once these changes have landed.

Tested on RK3576 EVB1 on top of next-20261221 with the regulator fix
applied: the 0.75V rail stays on through the cleanup of unused regulators
and while the display is off, the EDID remains readable with the PHY
suspended, and the picture returns after hotplug and after switching the
display off and on. Unbinding and rebinding the display and PHY drivers
works too. With the supplies removed from the device tree, the same kernel
fails as described above. The RK3576 EVB2 and Khadas Edge 2L changes are
only build-tested.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Alexey Charkov (6):
      dt-bindings: phy: rockchip,rk3588-hdptx-phy: Add supplies
      phy: rockchip: samsung-hdptx: Manage the PHY supplies
      drm/rockchip: dw_hdmi_qp: Keep the PHY initialized while bound
      arm64: dts: rockchip: Add HDMI PHY supplies to RK3576 EVB1
      arm64: dts: rockchip: Add HDMI PHY supplies to RK3576 EVB2
      arm64: dts: rockchip: Add HDMI PHY supplies to Khadas Edge 2L

 .../bindings/phy/rockchip,rk3588-hdptx-phy.yaml    | 13 ++++++
 arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts   |  2 +
 arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts   |  2 +
 .../boot/dts/rockchip/rk3576-khadas-edge-2l.dts    |  2 +
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c     | 21 ++++++++++
 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c  | 47 +++++++++++++++++++++-
 6 files changed, 86 insertions(+), 1 deletion(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-rk3576-hdmi-supplies-30926be5ca10

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

