Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392217;
	b=cQYz52KyNEiBFqsI9zSj0ih6SDuNN8JUbEKIadfqSVWVYAhPCKyV22LBhIl5PBchlGbB
	 ZZ+Crg5o475ysZs990ev1lWrI5mTjA0csNRqMs0Srs5iWU9t9ALxeRFcAF79C4odrRAMd
	 tySNoeKO4sKHH6oSP31pcO+npi9mVRuxUepiLP5prT9RV8VP/UGUt2oFVBWIDe5H6YDIj
	 QShjMmTrWGHFFcyLa7fd+vt3MhY1THI12VfWjmEmVzyySpX+ckwCpQZBnNplXT1syWbhY
	 ZYX9XOYsUXLRWuCWGV+Xppms24n3aO1PrK7K4sUgrnEYiMQiMq7k8pswOmK1Q5/ADfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=5G2bt+wLTOWnhijN2kn22UsjS+Fbag+zPGm7r7q1xa4=;
	b=z4WyV6KEH3TB1OELiqOJ9htc7W2jLOGPIi7BtrGFOR4e5EvqmXvuGVqPPCC0ss2kehcG
	 b1IsPcVUQMZNxoPuVpF1xNrQMVYttwOu7kVREh4Q30GkrzS1tWQhuK4+lFd1V22UfoOV6
	 TP/mKirhLG3tlCeWj/BQQDRPtkyOuBcJFH9xvNRWRCv1dQyuLX5x45hJ8SA6SR5aask5g
	 gIygrb+PSDnHSUHCalXt8qQqCMTZth3obQ73YsTGEeuWIjLQizS7eZr7OD+Ek3SbRp4zF
	 NuWn/Af6A16DwLze0SE6E+icA0bylJjYXu4VS4JUYgVlW+HHlEwuyjoMDJqPjuhgymg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSFCXN1H;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499A5606A686
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 13:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 499A5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSFCXN1H
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdb2893531bso456062a12.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392215; x=1796997015; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5G2bt+wLTOWnhijN2kn22UsjS+Fbag+zPGm7r7q1xa4=;
        b=jSFCXN1HGFa+2CUE0lwW0zmPcIqhDn4XDmppegUSqy2+F62DwQhkOWKTFqeuMuLdQZ
         0MACurnZ9of1UryaZbP55Uaq5Y2LBpgXVb/oEwN0xEGBuIZVfNdtoc0og5AxkObGisPJ
         D+W0PHruRCl0KcpsWINIHkINCWedDZfs+J6cvy3zGBTy3Kq9JLqpMkrhcuQdrDRzEO3p
         3SGuFu5Fi9qJVT0FQyd9eP3MNUduiJkIO7DQbG05YaM9OV2xYEMhi6n73XHZ94S/fDsY
         gceAFDrsp9G2+azoNdzujHrncsRdSdPZmia682HopugUkuzGyy9HJMeZOC298oVjj7fm
         2Wfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392215; x=1796997015;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5G2bt+wLTOWnhijN2kn22UsjS+Fbag+zPGm7r7q1xa4=;
        b=GtpOQGjT5jQAdd00bF6XCtTmTVVNQP9VU2LmlTRa8dPF7JsJwY04lnniX9HZ4EO9/t
         o8v7fazGUOv1ATsRw/yZBieT+ftOBJ139JUybFPKit1UpoHfiILirM9p0puMSY3+MPZH
         FsNIz6q/P24Irrp66jSgKkkRaAbM5BN3nyZPkOUbvOpmT3EzVOTXlJzsUblMWP9+fPAG
         LB8o9uTIbn9nfyDh0l3O8lvSOzwSkvcSk7nKZSR1ibdfnME1XAfQbic6Z7NJX9a11h0C
         L2xcjuZdLngQ5tVf0W7t91TguxRhxCUtY+qfO2/83JnNSYMa1DevSL+WOTxU16umdX4o
         p2PA==
X-Forwarded-Encrypted: i=1; AL+hErHnYj2tzx19rWaOwkUi7FpKgfJNh/227/ar1wWPKWzz7Ew7x+d0lEHttT3F3tTIQZILQg9LlG/6nYnC@vger.kernel.org
X-Gm-Message-State: AB4q+uENrBLJ3gjoQ6YxMYFFHFo/XFm9zDJSiOYeJliLz3HEWUbMGVrz
	9FCri2+dc8MOJGOGtbmmZhKsveH/MbuO7gKKcO2oCUPZIJQYNM9PotBuykxPCls0i3w=
X-Gm-Gg: AZFdTZc/TudscFHb0DAYNj/r8h6G3dL0WvQb45WN6XG/xzfzFLDErdCdOQVdSdObnbf
	m7a8TexEBuOqZCZJiOhQnoeT6AISA/wnDzUVKKuaRnd+M5zzU9oV0TB0K4k7+N77Im8QORyIGAW
	Phc6RCCznoAgK2sAeNXsDjBfI9knnlzF90TTn8i4GuuPXR+xXvS4RPjoEwXRwQiE/9h9dJQDYLg
	3V62Y+1dF0U5B6KkruybJ/YJoNC1cwKKwapEzc6UC9QVSCPOM3Qyo+AL2QpvWaQqK5ZH6nmg8Om
	yaWV4qQwFHJuwF7aL8KqcHrN0DJuJO2EDm+kQEdU5g4o9wOg/eZqyW4ZKu4Cp+MWcK1mFrKkdgk
	6l+o2WPQvQeCPyHanwoB4aZ47oSViApMCQtdC3g04XAWaI4LB+lYPUX3BqCAsop4Kc3Ug4o+c9a
	xT1n4SeMLsARns5hF1u38A8aQFp6guNjbgsa2WHO0rOJDsCOW5RUyng+Uuh45NxmyPzIIa7qD9+
	HNMn4Tich8fLmHTTzE50tOvVIwsvZq1FNI6hgTqXoJVKD5V6iqGSXQy55ySe+WYdHLfW6r0dtwX
	URVEqgdXDNagr+JLSLuVYFnsM4DJTq6S5Bk=
X-Received: by 2002:a17:90b:28d0:b0:3ad:aa1a:312e with SMTP id 98e67ed59e1d1-3b5e05493f2mr1854760a91.3.1796392215452;
        Fri, 04 Dec 2026 05:50:15 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:14 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Subject: [PATCH v6 0/3] arm64: dts: qcom: msm8953: enable CAMSS and front
 camera on Xiaomi Mi A1
Date: Fri, 04 Dec 2026 20:49:52 +0700
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAADFEmsC/x3MSwqAMAwA0atI1gZq0Uq9irjQGjX4qTQiBfHuF
 pdvMfOAUGASaLIHAt0s7I8Ek2fglv6YCXlMBq20KbQqMXLvd8aLRfyF27pveBu0erAV2bp2pYP
 UnoEmjv+37d73A76NfrlnAAAA
X-Change-ID: 20261204-xiaomi-tissot-lkml-v6-92b95e977c4c
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

This series enables the Camera Subsystem (CAMSS) on the Qualcomm MSM8953
SoC and wires up the Samsung S5K5E8 front-facing camera sensor on the
Xiaomi Mi A1 (tissot).

Patch 1 fixes the 100 MHz clock source configuration for
csi_phytimer_clk_src in gcc-msm8953 so that gcc_camss_csi0phytimer_clk
can be properly enabled.

Patch 2 adds the CAMSS node and MCLK0/1/2 pinctrl states to the base
MSM8953 SoC Devicetree.

Patch 3 enables CAMSS, CCI, CSIPHY2, and the Samsung S5K5E8 front sensor
on the Xiaomi Mi A1 board Devicetree.

Depends-on: https://lore.kernel.org/all/20261201110235.3327189-1-huynhtuankiet33@gmail.com/

Changes in v6:
- Drop the S5K5E8 sensor binding/driver patches in favor of Tuan Kiet
  Huynh's Samsung S5K5E8 series, and split out the OV12A10 rear camera
  into a separate follow-up series as suggested by Bryan O'Donoghue.
- Refined commit messages for gcc-msm8953 and msm8953-xiaomi-tissot
  based on feedback from Bryan O'Donoghue and Konrad Dybcio.
- Wrapped commit message lines to adhere to the 72-character limit.
- Link to v5: https://lore.kernel.org/r/20261127134507.125513-1-hikmahgumelar@gmail.com/

Changes in v5:
- msm8953-xiaomi-tissot.dts: Move vdd_l23-supply inside the regulators
  child node under &rpm_requests.
- Link to v4: https://lore.kernel.org/r/20261125123146.379057-1-hikmahgumelar@gmail.com/

Changes in v4:
- Wrap commit descriptions at 72 characters (Konrad Dybcio).
- Keep CAMSS CSIPHY0/CSIPHY2 data-lanes 0-based (<0 1 2 3> and <0 1>) to
  match legacy_phy lane_base = 0 in camss_parse_endpoint_node().
- Add vdd_l23-supply = <&pm8953_s3> under &rpm_requests and specify
  assigned-clocks / assigned-clock-rates (<24000000>).
- Link to v3: https://lore.kernel.org/r/20261123152722.168879-1-hikmahgumelar@gmail.com/

Changes in v3:
- Add Fixes trailer to clk: qcom: gcc-msm8953 commit.
- Drop undocumented interconnects from camss@1b00020 and sort nodes/pins.
- Link to v2: https://lore.kernel.org/r/20261123123546.152162-1-hikmahgumelar@gmail.com/

Changes in v2:
- Rebased onto linux-media/media-committers.git next branch.
- Added MSM8953 SoC CAMSS node and MCLK pinctrl states to msm8953.dtsi.
- Link to v1: https://lore.kernel.org/r/20261123110805.119610-1-hikmahgumelar@gmail.com/

Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
Hikmah Gumelar (3):
      clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src 100MHz parent
      arm64: dts: qcom: msm8953: add CAMSS node and MCLK pinctrl states
      arm64: dts: qcom: msm8953-xiaomi-tissot: enable front camera

 arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts |  59 +++++++++
 arch/arm64/boot/dts/qcom/msm8953.dtsi              | 145 +++++++++++++++++++++
 drivers/clk/qcom/gcc-msm8953.c                     |   2 +-
 3 files changed, 205 insertions(+), 1 deletion(-)
---
base-commit: b7ac871daee981f1963f632586ff9b9d898ce5dd
change-id: 20261204-xiaomi-tissot-lkml-v6-92b95e977c4c

Best regards,
-- 
Hikmah Gumelar <hikmahgumelar@gmail.com>

