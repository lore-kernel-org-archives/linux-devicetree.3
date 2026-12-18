Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611993;
	b=SuGOg/qBndVNRUQY3vZm+hpEEfYymOOKSVQotIW5+JlUJdat/hfSfV+mQjoN0XIgFSRd
	 QZaCvAnJknd052N4ZFssrGXBXudWGzMnd4/gH9xMH7oS5fp2PgX/dGygK2b93GXrYKAdK
	 Ig+H6a9Iy5szdC8cr6mSIfGo81RTbHaBPG6gCyaTDfSZ0zBhdBb1gVK8d+r3Eo61vG/R4
	 M+57FZfg6+Jz/dMgUq7sSaT2+rUyE6TE7Pz8ctKlk8zzSVc1dm1j41kzEJoPCDETXauFC
	 vdG8aVPcyl8tZJZ8RZw6nbiVMi3jxFRglQonsuGgMqYuri0rBZrNUPxzHx/ufUTaBfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
	b=1R6E+/j8YKjBT9iMQa+CHyROxNOp8ltdTwZJ07+q9NHAsOBi0YEessywywHb2rSC3mLR
	 FQOZ++xclFSN9bAdFiChtY3iRU9JxnZQHSErRS2EA5NDnstLwD0umVCBcaPJlPxwzcYsk
	 TVmp3cpxa330mqHtwziGa0a87aT8KiaHIfn4nD5oKMinB4HTfBCfZKsNODk6CekB4nl7J
	 adCgz6f6ZfXlrjh/unbswnBG8VE+SSwntgcsVOi/wJKNCVtugkv81QVlPoSDEKevQSPKT
	 w+n/J7JtpEzOUmlAqzKU2AH9c+NjzSI8v64jpZ0C9CqsBfU9h4sRtWfjXDR8AGDH0RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=z6oR4tBO;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14394606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14394606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=z6oR4tBO
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56bf0629c1so143692566b.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611990; x=1798216790; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
        b=z6oR4tBOmflmaojHauj1hI+eOKs3XdsVvwXLBppIxhaeaT722R0A3qnq4Zo26ct6lh
         HKdMwhGww4mDEFPYD10RsWjQKlg/JJYuAQa31lqAKPrG//7CZET630Qox3PpUx+U1XNR
         RFx9iKw1T46TIjQmZiQrfCc7ouE+VAqn7uZ7RSP928vzf6XzFGtDol1EWT2l5R8rKOrf
         xMID6RFiPPcy9nWsNykN2H34S055PV/NnGAWCWOhfL1MN0hGAseXK4wW9P53UzpOlZ7g
         8HuRhf12mfUPrCp12/+Msj3qGhgnVafWQuygMiYWuAR2UTKsdtAgVYBgy3mPRd+yRd5Y
         SxcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611990; x=1798216790;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
        b=R7Iq8oqjtECSlexnwbpRfPgGDx3o6IjFmePkQcD+0mmLwRh7f+b4wig9VmEQgShz3c
         4nVKtmZTJwQqOStO88jCMeV+L0lSYpKGEfIgBd56V7vgQKrfQhKq0CYlRYrURH68rxVf
         +4tJ2kHExAZmWCvxmaZOorwFXG5s0qhzeO+gijzVXKKCjmP7Hx+4BfNjMrJDs26vNGGW
         ndQIKrOUE9fp1SqPxrQjG6R+8o4pZu8nIty0ff0ehgtRw5LAWEhwiJi4vq6mu4QIg8bX
         4E0mF9XyylBCke0UDfjQxrO1QMBa7/d35dh+Cn0o1pdEwEDvjUwe/dCqfBpk9YIzzJuB
         Mopg==
X-Forwarded-Encrypted: i=1; AL+hErGwObwbuLgPHR09DQsZK6hACKhEXQ3gzHnolIA4elIMwZ4myT7vQkrDRvQ9HzEyVSoIJGJp5ZBQTt1k@vger.kernel.org
X-Gm-Message-State: AB4q+uFZa5KoMlXC6+L1UWI5PlQ/EmUH6na7X1vmgc9SEN2pSQqQV7aW
	tFbN8NaDoeu/Vh2GlhYNKNIq1RIWOA58HimFF8xKjVP7JUT5R19saLf6uMdynif84Tc=
X-Gm-Gg: AZFdTZfQFm3HGwROxFOzQwdYg2aJIPse5WsRmA6VGeH20qwtpUBXgcd+wz621iEkmDS
	bMgCPRdbzY+J1TljdJYWxZd6YcWBq5vytIj6VGsxv46C43f+X2iQu6Z4JDUci+4Th1mGbyV6PqJ
	jEQM97JAYCPAXwBW7t428BpGoWyjtJ/WBm4oZKY/fpqP23HzUjCJlKP60YilFxipfmRclotGBxV
	26Ibo26qNpMF7BNUJ4tMQDXj8XKAhebnKAdRn4MV0KwC0XP/knPcAbBgoMLHCWebB80ivNtTXne
	QEqZ0H0x6ECBvOkhbsDVGGeKjkF1zzjEDJTLg1Ddsgs4piZeLNmteFz0yJJN4YbkpkyJYb0VND/
	0xTbP0VG2NuqDZMDQo2WcpKLiYTIENhBpa58ip3l/mcN8ZJnNRZm/zl9s6SP8VNpab53OhPPSqB
	85BeWYcoHuyhTaCUMc81nYD1sM6k2DcM9VhreRc4APh1OdxwDKgW7+7aDXgcXk+FJqoWYUPMl/N
	nVUsgziruDteLgr0HVrKfvtkLcpstIJaTJTgu22b/DXSYwL8XdWTDA3hpcev3isyieqDFsF9vEZ
	5yksjusxm+/IaFY2gMDZQmiuZQLRDVCaVY8Ew3Mup8MdrZuW0GEyW+LKfyM9wXnjf/lLXrSYH0Z
	PFoSnffEFKAwKWMddxK7tSXYdJivjlWBqHMPzq+vhqEFLodlc6Q==
X-Received: by 2002:a17:907:d2a:b0:c51:34ae:dd7 with SMTP id a640c23a62f3a-c599146fe93mr40043066b.17.1797611990483;
        Fri, 18 Dec 2026 08:39:50 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:50 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH 0/8] Pixelworks PX8618 bridge support
Date: Fri, 18 Dec 2026 17:39:38 +0100
Message-Id: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2N2wqDMBBEfyXscwNJKKn1V4oPJq7tFow2GyUg/
 nvj5Wk4cGZmBcZIyFCLFSIuxDSGAvomwH/a8EZJXWEwylhtdCWnXNkS1nWovO2f6v6AIk8Re8r
 H0Ks5mWf3RZ/29mVE/M3lIZ0auJZR+nEYKNUiYE7yerHQbNsf/kFmVpsAAAA=
X-Change-ID: 20261218-px8618-6bde0c6f9047
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=2289;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vqnFWe8rEtYn56oRK2W82PIneWf8jDAbdA7djRA7uEs=;
 b=Cy1u6s3psKEV6R5KssR70PvooPNpuEDNw/Sbgso+7s9J4lOF+zcEUonFO/M86J6tUJvBg/3JY
 Vb0RnLZS+jECLjeltR9tmjCYvriNQBXGdn1ZuKwKcccGwZhptA67WDU
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The Pixelworks PX8618 IC sits between the SoC and the display panel. It
can support lots of functionality for various kinds of 'display
enhancements' and can be controlled via a one-wire protocol (via the
'wakeup' GPIO) and via I2C for different functionality.

The basic version of the driver makes sure the resources are managed and
the chip gets enabled and disabled properly when the display panel is
turned on and off, to make sure the IC doesn't use power unnecessarily
while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
without further configuration.

Worth mentioning, the bindings rightfully define it as a i2c device, but
the current driver doesn't use any of the i2c functionality and is
of type i2c_driver. Comments around this are welcome what I should do!

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Luca Weiss (8):
      dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller to SPMI device types
      arm64: dts: qcom: pmk8350: Add clkdiv node
      dt-bindings: vendor-prefixes: Add Pixelworks
      dt-bindings: display: bridge: Document Pixelworks PX8618
      drm/bridge: Add Pixelworks PX8618 bridge driver
      arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge
      arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelworks PX8618 bridge
      arm64: defconfig: Enable Pixelworks PX8618 DRM bridge

 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++
 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/pmk8350.dtsi              |  10 ++
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 101 ++++++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 102 ++++++++++++-
 arch/arm64/configs/defconfig                       |   1 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 163 +++++++++++++++++++++
 10 files changed, 504 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

