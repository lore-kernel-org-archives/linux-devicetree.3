Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742115;
	b=e6Bb1p+RuZiQkqnnLjOG2LNQpMuj7oRCJwc++1B7Tk+sWYFcJGAmnIHCGdS/jjv3xvC1
	 4of3dWWaKUSkcd+gtBkMpfkKnl7sOfoufeW377xZx3z/UJDoJtgvBKwDaM3WKFPaNm45S
	 sILigueVqOQKCCLLPBTsk/kQrYfsFZm2b0VnZgPxSY4vr6ppH3zO5wRgt+RV5391C5+8C
	 +x75xG5pGRsPF8wchRFxhjuMlOqkWt+bT4OqYz8WYitTbd0hpMA6SzEbyHlktXuXwuH6M
	 62pVqcvenr900tyDoaZ5VNLoF28Vkorxjk3XPsB3L+YXNl6d6eXe41K/kJAr56upiHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GxOGZKM6H0I9Gn3uT09v9oY2EQZQmG96nKqaTM8yrdI=;
	b=XM/tczxPRyZZM9D8w8nsiS9wECBJ4DPja3USBNlYQK5xocExGw+RJ0xb53Bdh9QaP7N6
	 XNZD7dSrcEYY6M3ZmFgFXeoTCDU4Vf5N1Nse7/KZdjSY/i+BPXNotcPQ9ZeLu+VZIeE7b
	 uoaHC6bwVdNub9g3gNs08zXKK6Yr/QWiDTjZlbcqECqXNRivWs7x9kPyO3CVZ9GTEv5HK
	 jH87yAcW+G0KrSncEPjwOJjXxs2IA1jkGSq7MBzvF2s/7goV7qtd3qyvBI1UNZmaqVplg
	 enzXkAK+vSgdwukCa3Fys1n4sSpVNZmzELBmaq7VSvuhd1gUN0ubs2JhP3FOHy8tRIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZP95jGQ;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5A5606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 15:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZP95jGQ
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2625057b3a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 07:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742115; x=1797346915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxOGZKM6H0I9Gn3uT09v9oY2EQZQmG96nKqaTM8yrdI=;
        b=KZP95jGQCHnD2dRJi2lUXlA6dEc1Fsd8bPTXmwemMrfTqdtHyoy7jns+fe9xCrpFiL
         aOhkb+xWXy1tx849gCFLgCoj+vhn9Idx+oRWaW2vDcGkZjEterY5L6x6gJs303bst+UT
         jOlpUcNIm1UdlXi7WBd9fdk2c7OEgXuiMZM22Yqpb8Y+ghCqY3CLkTDbJmH4fk0GzPIy
         UVY8LIecGqGIkk8NZ9TCL85iHnj8PMQoZIB0wQHVTiOtFC3rFEcas5WbszMSx8698RkG
         v7tqI2y8f17bdP5XX0tF1LnxSwWINXcR3+VnKFFnxMm+Cj7FnF5mQX2+Jh4RiTLfwaRE
         ZR2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742115; x=1797346915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxOGZKM6H0I9Gn3uT09v9oY2EQZQmG96nKqaTM8yrdI=;
        b=m1O93WzUAhsLyPvMH5nrGx09YbPRJ1cowYRDmLmk7mEa4WqkjhKFtqu0JHmwcpjacY
         8+Z//jHWcnJIl0HkMMoF0Lkzu9YO0IHpLgjtWoxPtbHD24dz+xWiw2oWsRgIEBfOXzzM
         rMSsm1u3EJrT/3zMI/Qsk/LlFZVP6bJqSs3G3Hk9pE0GT8uIDxuewdt3wFtsvfnbb+qm
         xDuTPwB2IjzF98Rs69Mk/sviEWULy5Xf9NWh55Y0sLxTU2LeOPhr+b5tQMNTerICerJ/
         Z88QDo4Og1JQ5Sar5ZGgdGvIdZoYuWpaR5ANhVPxm/6eBHtKGdQIQamFS8RqvsEP+i5D
         fuSg==
X-Forwarded-Encrypted: i=1; AL+hErEnCCZk9K3EurOyRBokHum86VEdc/6qhlBsd1KpoVWBjkcuePe2lBdkVHpDqV39K7yKNaAcMQlz6LtW@vger.kernel.org
X-Gm-Message-State: APuU4Z/xywxB2R/FhE1IZHPGs9eSJAirdQF99FeNeBRpcTwpYsV+EfEB
	TZw1QnyAOnJ3qWWfMlJkG/a+IlfGHg0wG+tsZA/V93RF6xoroqKBGVR3
X-Gm-Gg: AZFdTZc5+gv4tPk59IoAsdBIibJ8a6X8u3qgMORR9iB7lByoKmq0sGpirAGlNsH8PHQ
	9+POTFBD623/yoU7GdKvmDKAnL57EFFRtpVyU5uUZ8zqQi9a9NPrgMwFkaym3E0bQb0ezD9Mb7W
	gOMOo1uwrPuEyzknxHBpw49tqyrYqfnOq0wKTl56sZTX1WcNUtteAcs+jq+3Ns8zyL9KzdyN8U+
	U1n/AAcBvq5d7GkUXeCyAu61VKHrSnO27benAR1TqUntlmMSu1N/yMwzmmbLpID2iuXcbdXzSz1
	agtbM1pzqwZquFKikiqsc2j0cFylO5rtkNHCfpfjyMB7LRAkgp5lLfDP3iR8zCCZ5+MTAZKAcDq
	aXQiHLdxyPqx4s+/bAo60XM8Uj0sULq1ypb8HEKVmJJA0PR2J5mQ0WIHt6PzoqOkZ/tZnb2rJZU
	X139mpKLUfcBJrCM6FkT44W4Mn1AH/nr0+zimyN15L0a4EACEEethig8XB+s29FSq4xjwo+bh8N
	LveXBe9lx5MsLwSmQdOPP183cg1uXIz2C0R6Vs90n5XXMqKkr3uLK2xcR7kcX24MRdbSYrvoNPK
	lpDtQ6lkJEvHnIFzspyDn8DVABB7Yvwe5BhIqZWy1nTpbxVXzasIrRaVWSNx8Xq0fcWXdgMfGA3
	iSx7Kp0KcMmdoE2Q6nQ==
X-Received: by 2002:a05:6a00:951c:b0:8e2:d40a:b3a5 with SMTP id d2e1a72fcca58-8e2d40ab45dmr4788195b3a.3.1796742114159;
        Tue, 08 Dec 2026 07:01:54 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:01:53 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/8] mfd: bq257xx: Add support for the Southchip SC8886S
Date: Tue,  8 Dec 2026 23:01:38 +0800
Message-ID: <20261208150146.591931-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The SC8886S is register-compatible with the TI BQ25703A battery charger,
though some registers differ. Its charge voltage DAC is 12 bits at 8 mV
per LSB instead of 11 bits at 16 mV, and its OTG voltage DAC has a wider
range with an extra range-select bit.

The first two patches add the Southchip vendor prefix and the DT binding.
Patch 3 adds the register and type definitions shared by the sub-drivers.
Patches 4 and 5 add the part-specific charger and regulator selectors.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886S can be told apart from the BQ25703A. The last two patches add
platform device ID tables so the sub-devices are auto-loaded.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf

Jun Yan (8):
  dt-bindings: vendor-prefixes: Add Southchip prefix
  dt-bindings: mfd: bq25703a: Add Southchip SC8886S
  mfd: bq257xx: Add SC8886S register and type definitions
  power: supply: bq257xx: Add SC8886S support
  regulator: bq257xx: Add SC8886S OTG voltage range support
  mfd: bq257xx: Add support for Southchip SC8886S
  power: supply: bq257xx: Add platform device ID table
  regulator: bq257xx: Add platform device ID table

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  31 ++++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  42 +++++++
 drivers/power/supply/bq257xx_charger.c        |  74 +++++++++++-
 drivers/regulator/bq257xx-regulator.c         | 114 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  23 ++++
 6 files changed, 282 insertions(+), 4 deletions(-)

