Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914729;
	b=vnC9cBOT4paVOqTdKF3XJh8AXcaymgeDhnOPNMwBSPyBibqzGS9ogOSygKTwOyIzqn6d
	 XwX4N4PDEnsMbCcVlcgYRxoZpPt1Ad2CyWDfFngAlkYUQJbEVhJ65TMM66LZAJTpYkbhk
	 RlhKvydpkZF1acGudmzldcagEVlILNK0qk4aN7xVtcxUcdnQIjPuPskUILrSiDI63G+AL
	 uUu0ZfEr3prHor28XPgQf+R05pGcwMI6JWeGuqM9XPYgk3EVYJgebt8k3zRQxOLdBcHBe
	 0sgAwFLErTWMhljogAc10pps6wwpMguMZDE0xB0m8atGHPXjAsbjGybiyIMOmZMlTyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=m2npIKI9dH8JvKqvycEOO4s1fZbb7xCgM7G6hn6Bdeg=;
	b=du9gcPy6XScDJRumRMprEs53/MkLQHROnuwRY0v/hC6YKUkp2dIKLX/Y1JnZuCiv2T2o
	 fffH1daqyTLWkGEOO/ileTRPlT07LRuefupoCmxIlX3D/5vjyBTrBThkM8niWV/3vYmxj
	 fK1senT1s8Zio+wslUZM6IUsImtbyYk9lxm5nNRFlsVEMrz8Mxxevu+dTMvHOWWAYMObj
	 fuvWkairAru0Asr2s67NsJJz1w+Z2eCoWi0bFrV4dQgZtZgqzILzId+keO6gfgv2s+IYT
	 PTfQxaTscqDkvjBKrzPjDEbpvc8vIfUVFihgv7CoptYL7m3jBubiTrLVQ67Xoy0arcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=W08ZLFOg;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEB5606A338
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FEB5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=W08ZLFOg
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1289636f8f.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914727; x=1797519527; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m2npIKI9dH8JvKqvycEOO4s1fZbb7xCgM7G6hn6Bdeg=;
        b=W08ZLFOg1vqU7aHq/41utTB6O97GRFeXwpJ/nKcM5+BZ9D3pp+L1yJLZ4EwNTr7Xtz
         TzNMI+orU7EdnFYDc5Q9hY6Q7zYyZL1HAHQbOnQpv9JoNqsFPkdF05kExQexhXPy3/Yw
         HDBmRt0+LUCOxOdydNPelLn0g3f3F0hYIYY39pQpEqV6XXnjZi1ygQQd1IcT8KDPjm3O
         sBrUDHY+lRzCFw/BAemc4dRbqPXl+JyOVHsZaPUT4slrZ5eVuft3NCKBzRIGaDQRj74y
         3a7xDt35+FEIjoCzfsvsKnvvGL+5PAm0vV2jT6eCM1/F+Pc9R9uLf/x/qBFW6GkpWpjN
         Lfww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914727; x=1797519527;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m2npIKI9dH8JvKqvycEOO4s1fZbb7xCgM7G6hn6Bdeg=;
        b=1jCVqrhfAsvqoUuW49ZusWFgJgGGCF0OQR7N82Z44oi044CGu0ETvDoPbAMKIFQMVb
         EvM0Sgqnd2ZU98okpCDa/ce+V/QtaSV5fa7ew0SjHEEV/uGT65jP6qjVA9W8wTLBx6Br
         HIxhQhlTB0aT2vmdVo2BX13e5nwfwHfqEUztmW/CtihGn2cu8QngqUe3SAhfBOdhARqy
         v10A3E6yCzZveqV/6YGkQZsG8G8At5N58C81QeL2v5Kuu+e48eotT+vSweWCmBkfnDW6
         JRRI++lH79/Eormskey91yfDVze+kyZnf+prA7DFGSWbLV+FxLu3ldPzs6/jdNcjnZtY
         DfnQ==
X-Forwarded-Encrypted: i=1; AL+hErEBi3mfF67XsuF16I3pqxfES2Hh8uJzNZuoBvmfLT8JBOTnByHJ80+3DnvUe4YQUynIRH/lvDkve4bM@vger.kernel.org
X-Gm-Message-State: AB4q+uF+CDA5svWYUS1+x1oebHqQazB2VhwtjQDsstaTWNp8oRSMdxRz
	CIrbfaj5PpGU67qEiYi4+ee0Z8zmNL1Yo32Hz2ErE6kxvaFITbIYjbjr7PhJAkQu1GQ=
X-Gm-Gg: AZFdTZftd7xILt2N8KJLhzrjptWv4fdxeqnT4FSgPOuvA1vR/qrBdSlODNoUH2ZkrBz
	Otj7pE+nAZMaxM4eyiYX+xJo/eppxJgJ0P+LSCQvwikA3YxiX9J+SBWe27z5pzAsgYHgnU4KUpX
	oTj2ucvi10NW0HiSoPS/nnMpHhPHV+P4eYJzJCo4nHvk+OfrhtWGz9HUyJDFjV5WoXSogoBtiwM
	ykLDsdbkqqYScoWoR/jh9XvkkbW+Bf2O/UV4u48ZFEScHbaXPdOW3IzJkDfiG71HIbATl3rykLT
	eKzoCdKjzdm6P+3UT10713ouWQZf8ugpwunhlBUle9yvjCVKcdoD/KnPU6rwHV/XXH3yLL4H77O
	Qmn/Y1I9uqXvRAwodvb4zy1oCnsgyzbCsqC4jNY0jvOFUetH5m1ak5kiEdnV9KGVm36KNFrILvQ
	03DAV8m9hvDEO667Ro3uupP8hno/ltU1RxOVVaJvfXwKwPA9QS+8w6GHBLmDP8EhBVqXSaNlsA3
	KrBnAWRAreVCYUleDtClfW16Kozn6OtCeD+ut4+IZP33TNGnJdQFS76SVWMjxWQInb2LhMoKSBv
	x4UataXKQxII1w0KuyjjsC2UkTbGeH5jjssf5XCeCiyWg8nzQVks13P+bBfIr7DghcnVu2v1uHy
	pG7P/1Ue/UP+Ro6/dIOytdTRXwTXbBX7dpNB/
X-Received: by 2002:a5d:5f51:0:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4e04bf2c0b1mr11477011f8f.27.1796914726921;
        Thu, 10 Dec 2026 06:58:46 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:46 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH v2 0/3] Describe the Amlogic S7 clock controllers
Date: Thu, 10 Dec 2026 15:58:36 +0100
Message-Id: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22Py07DMBREfyXyGiO/81jxH6gLX/uaGpqm2E5EV
 eXfcRIkFrAcaWbOzINkTBEzGZoHSbjEHKdrFeKpIe5sr29Io6+aCCYMZ6Kj8y2XhHakuaXu8kF
 9oUGD0Mpo7NGRGrwlDPFrL309HTrP8I6ubE0/joSfc6WVw/YLq+wDZf6gZAA0QUqjhR8WsRWBz
 UjdNI6xDI3qPXTWi461lvXOaqmdMGit46B8QC6h89AHso06x1ymdN+PL3zfsIO5kP99XDhltNd
 BGW9a34F6AXu/REj4XPHktK7rN+f3eCNMAQAA
X-Change-ID: 20261028-upstream-s7-clk-dt-f5b25465e9ec
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The S7 clocks come from the firmware, over SCMI, and from the PLL and
peripherals clock controllers. Add the SCMI node and the two clock
controllers to the S7 device tree.

This series depends on the S7 clock controllers series [1], which adds
the bindings and clock IDs used here. Jerome applied it to clk-amlogic.

[1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/

---
Changes in v2:
- Prefix all the SCMI clock IDs with CLKID_SCMI_, so that they can't
  clash with the clock controller IDs of the same name (e.g. PWM_G to
  PWM_J are peripherals clock IDs on other Amlogic SoCs). The values
  don't change, and neither does the DTB.
- Link to v1: https://patch.msgid.link/20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com

---
Carlo Caione (3):
      arm64: dts: amlogic: s7: add the SCMI firmware node
      arm64: dts: amlogic: s7: add the PLL clock controller
      arm64: dts: amlogic: s7: add the peripherals clock controller

 arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 ++++++++
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 80 +++++++++++++++++++++++
 2 files changed, 107 insertions(+)
---
base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
change-id: 20261028-upstream-s7-clk-dt-f5b25465e9ec
prerequisite-change-id: 20261026-upstream-s7-clk-3fbe6f33652d:v2
prerequisite-patch-id: 9ce04eba818962dbb245b10f1709937eb8054600
prerequisite-patch-id: a02fe1ec065748194293c458aae0bd6f6e7f152d
prerequisite-patch-id: c04475f82637c268ace81e969b67c159a1b0ff4a
prerequisite-patch-id: 8b60ed5e40d0bda09cc368292cdd7cffc621fd8d
prerequisite-patch-id: 7e4acbe8258ab4bf7b5bfcaa0c7b764b011d8105
prerequisite-patch-id: b9efe5d77d21ce83acca108e1050c5ae1dfe9701

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>

