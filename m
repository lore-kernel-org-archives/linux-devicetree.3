Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437583;
	b=xm/2IobnJzyyebt2YrvVSWdBWSyfBt0fJCI5nhROprUu6Rbte/uU8Rx3+OEndCRiryGq
	 ZnykfoPM5JLk6vxpDzehTpH88wqhM1bg3SkuO9MnMphNlozMREm+PxyG03v+uPsSTlYJ+
	 1mdSF6ym84x/51AB9+Vl9PEuEo4y9l7xcneKUDKjSPhoFfgbAzblkEegkKrV/xQX6ok+u
	 5xzb2msXcRdN1+UvxGOoUIpLQudiI6TyVCpdtqBbd6ytsBp8+4gd2eKl+LuOdBYEqswoT
	 A3ZuHA50S7c+GHiF4Yd8KzrQYNfHerTXmEjpIqWEQGurlbSBUDCDn5iWmFZ0yXVTEUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437583;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1ALOKfYbw3aF2ZzJhPAifb6pqliqp6hfULOgQXLUM1w=;
	b=x6e3TLMefXArHHGdh/kQOt33wBQ6fb8V+f3hd26AK04yyYwoZDhRSE59Pmlxyk2MBcTs
	 XqK0XDxA74ruCa8yPIauRUWEbRWeQ5YbX6B0YfMCB6YVrxelmp2m7PZZ5mvVtuZUo78j+
	 0rNzPyPuYvjsdL7B3dN3aR/o9tiGcscFROggB+WySECJUUs9/3Gzwg29PENA1h2WKfov+
	 yZIYVLhvUB/cTGF5JDRrqVa6sn/i9fT2s5H7hvXBDSV91OhLh17AiQiaaxMIsrfN8k/DF
	 RKcPZ9T/zEpB/mCYe1Awzfxhf1oGLiQisxo3/L/5LNVACtGTeaIllh8pO4CQDEjPGJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C85C606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C85C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1800201f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:13:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437581; x=1798042381;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ALOKfYbw3aF2ZzJhPAifb6pqliqp6hfULOgQXLUM1w=;
        b=whq3hhUdB6VK+wzQft0xwFtiDEpdPCkFzEY7wgaweEyHmHXuo2ScAV8risRCznZVEo
         gPDzuQ9bk+bT2rnrgp3fkFuTtOqqSLvQjGpI256p6pIXedmX5IKc4+47QyTG9dMLc7bX
         vw5q/1egMU8rS39URIk7TKIJQvjly/Wu7z/dGcuBtw4BLRifgf3Eh2caaVRQAg3nMYOI
         zLd1vvK8duy/2fCmMMVe5WK2loM/oaCuHhqne317/exyA3fS4w0Lo8XQD6fLie4cil3A
         APXJebQRhjIZ1ObiXOrciIv9t58yzqPMVcDp/V6J5rIs2rJs1a8MO5mgSE9YVSPvsSVm
         bnpA==
X-Forwarded-Encrypted: i=1; AL+hErEq/PafBwHNwOByr3TcXMWlQx0UFMUfj+AJuu/gET5gF6Qyke8gjxETO4oZI1IwRiYNfSab+kolE1Vq@vger.kernel.org
X-Gm-Message-State: AB4q+uHTX/qTxiG0j1qMRHnm4xucgEU124Wveq6RP/PlCu/3/ZZaWSpN
	B4iLWzcZ0GqWh0F46nXr194skNzTSikyg4U7o2JZVLlp3AQKFEqoe4NA
X-Gm-Gg: AZFdTZdQDvVxssT+R4pYUc/GG+dEK9WA7LpTmeAEzm1qfKIxGwnhZOzPz2oCyeK0cVn
	LvYVDqDI3xpkqOLAtW+l5Q1y5hiMYu53rCkUS+ZMA4pbpjEG0dXexJJkbboEvL/Cn1O54FZyjHD
	L7CSHPM27FY6rRadlccZFFKYerwhpMOGSOJ62uYaV+slMQqgKcuQIbUdoa+fFcrzso1k2FNRNLj
	rcVLyJ6227V6dxT75vWAh1j5sgi0Hcoue+8f6SLhuI/TKU0CtD+9xb8uTxxW7FBHz9kMCx6FDN3
	SoExLN77/d5NDt4tqRMS96U1iJaT+jytV/gN1Qc0e2sLPE6xinbLaqI+/hlj7cbv2UERYqfOlt0
	yhp6+VSdNR6aMgpR01M3q4EEZa8+V3qg4ytJtq4ip6IyLeb7U26kCLHFdmzXiFqroM6mFQlmzPh
	aFrRmxzT1ajqJxc9U5BjDweq0rgXNgSB5GYAoXrJdOZ9xoqaB6uC6ZkablRDBFXocM8syz8SPG7
	7YHY3kKc6DxuUDuxCYgTow8CZwnSqnvLgL5IjHyNt/biHYBsVRVj0nW1x9Sw5JdBZ5fF6Sqrvs3
	34h/ihIQZ5Rcpxx1HkJmur2BrejGfW676gpbPsdVHSVCqshv9MXwJi33+YL68J5+UxyVSKViMNL
	tz+pjWzEbBRFrswV3pYdnW0xRtAFddKh+AMtmj9rxibWYzGU=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd95114e9emr35146355e9.9.1797437581432;
        Wed, 16 Dec 2026 08:13:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm146677675e9.0.2026.12.16.08.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:13:00 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 0/3] soc: amlogic: clk-measure: make the T7 measurer work
Date: Wed, 16 Dec 2026 16:12:55 +0000
Message-ID: <20261216161258.1715473-1-tanure@linux.com>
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

On the T7, every clock in /sys/kernel/debug/meson-clk-msr reads 0 Hz.
The clock measurer registers sit behind a bus clock gate (bit 30 of
SYS_CLK_EN0_REG0). No driver claims that gate, so it is switched off
at the end of boot as an unused clock.

This series lets the binding give the T7 measurer its bus clock,
enables the clock in the driver when the device tree gives one, and
adds it to the T7 node. Other SoCs are not affected: only the T7 is
known to have this gate.

Tested on the Khadas VIM4: the measurer reads the system clock at
166.66 MHz and the Mali clock at 799.94 MHz.

Lucas Tanure (3):
  dt-bindings: soc: amlogic: clk-measure: add the T7 bus clock
  soc: amlogic: clk-measure: enable the bus clock
  arm64: dts: amlogic: t7: add the clock measurer bus clock

 .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml | 15 +++++++++++++++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi       |  1 +
 drivers/soc/amlogic/meson-clk-measure.c           |  7 +++++++
 3 files changed, 23 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

