Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417171;
	b=KcAuJs/25egwokSuw6mwLYcab7W2Ceg683U9fNUqGgcwiG9w7UcwZ7tVTLrOx9qIrkLL
	 es6ZA/UDzQkWK7qLzDaaATgk0xiNRMqvzaZUMSYjjxrSN+UOX1qoJ5OXxVKKUA7niXt4N
	 UsczBQNvmY70aQIBJGAD+vKM6kHVraIk8TjmUH7wSJYOLB/rqjok2BQre3oClQvT70V/w
	 YoqhoyO5HlJYugH/o5LluAUIOyfqJBXy8Em08fr2coRUcuNTmrAf+4dYkfDKaVQ0mc/nH
	 gy9wK14gbGPj3smnthpdk2tcuP6Q71m8mNslEU7tiKW9R1qdglSkN25nRUEqBr4CAXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/qNWvEM2PeOqUQG/PSBvDf3EJpwUACx9FtG7AKQSsv8=;
	b=fdFwyKBUX9HRkORtE9IXnHWQfuQkLlmd1ZuG18yrUHfC7g2IGCLstDdCvx8i8TOMeZCx
	 4eifRRgY65/l/xIc1HAfhQuRoHWQKTtWJIX5YXSqukSvPyhIg3BEhnrKN2TF1C1YxK+v3
	 CAoHrMJfKuCaTG+QnQ3IpNfIUKXtHUGjUrFIxW99zsSbSwZ+BVOVYAz1hWJNtmwXN7ZkQ
	 AxtT7Zd2uwV63+X1/YB7Z9qpa0/Ozj77vsIbdTeOxd6ovoTmHE9jW7i4vMVujyH7R0QJi
	 +UODZYkCXr441SLsLNkrpVaxRBXuRw8ijDhSy/oj2y+ZyA9N5qGH5c+L0hHSCz0A27A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CfLoQpAA;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F08606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F08606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CfLoQpAA
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2051598a12.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417169; x=1798021969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qNWvEM2PeOqUQG/PSBvDf3EJpwUACx9FtG7AKQSsv8=;
        b=CfLoQpAABnMpquWXnhjjtZrXTqOwSjWS8gIkzUlQ3jXM0l2Ku2mwifpwtR5+mVp7Zj
         /mT2DQ7JR90GNoSpnavzMAraOHPgIj8van/Ld22P2FcQAznRem8tCxvQDU72sygNw8Vq
         b7xZR006a7W9sjQIaotOPuufysBimAdTgARC/IyDO8Tw/I8Orlz5p1ch8czRamK96sUR
         xE0G6yEM6eDamjb413c46qo1d23bQbr8aWN+Wtkubr8UFuBKtCyQnH6nwgbs/qm53ObO
         6uijxrW1Em5WWCUQCEkVYCc4YY+RJ+DzR6XP/PmIm5fbW9og4pvHi5p0abBwUPOX+TTj
         f+jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417169; x=1798021969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qNWvEM2PeOqUQG/PSBvDf3EJpwUACx9FtG7AKQSsv8=;
        b=npXfPN8vZcVZblu5Ly3RZZTx5K//tqGnAJoeaMKG0PuZS0LYS/9Gj13liuJi3caA7j
         nL9/x+PgRDtmXkyTIRcOnVTYz8uoPorfvpANsvSN2LjgwNulkQcKSe/F0eQXe2qcYH91
         X8TeLy2/I2ysIAopAZ0XrjNaapoqu6W7+PnXsex14wWa6OSV7m6T0mopVySalAM2AV6y
         ZHpnbxH4zQHlcC4y38YOUyA9TpY2TPU/s23s2PB44W3mHCLLlXxS0/pf64tza2ERqE32
         tFfCNnJgwMbHTNt5wkgcTg/yogARIkraFPQbCAECeqBV0ZWytb/hzGpPffUVJrxuYE9r
         SqEA==
X-Forwarded-Encrypted: i=1; AL+hErFJIXNx/7uyLDDXEwufmgex0sFCIFjo1ioLL+VhKjRyes5lsyGpFqvxYAabLWISFfXWMkVWgzfWLaAM@vger.kernel.org
X-Gm-Message-State: AB4q+uHU0ET5pS8iwIG4SoMDS4TuB6m1jZwIWPWW3eWDb0TIbqxfAEqE
	sEbNYDSvOrhvLvUocn67fySC3Bur1o+IA32WRDKH7B2xpRM1D8JmOgVDSVM3QlTAFu4=
X-Gm-Gg: AZFdTZeicpLTKHxLkSb19/Pp0BcOTBDDLhSr3DlCw5tkbowr/o2n5lcSw+Hi1pLYqcb
	Dt9Wyykx9oTarlV4COvnAXduakO4qgmdExObBwVQqRl6WcLhxV1FpKLRfl+m/dFMBwTHDF3GWGb
	PABmw7sX0zC89ou6T1wadZV0ETIoYzbbQz4aEVTV3bZnsbb84LCcqidyHXoZ1+4AummKgir3xuj
	kOiQq/EriRRC03KPEfbWYHZo6+Z8+LihhIP2I4uW0IEa5NhQokAD0f+xthL2y0xM6IAwxbLFput
	pY1F+eK/ZL/UX6KAVEZy4mlXBfwnms0uv1+mEqAFnxK22Y0qvVIRmJ6N2KAY+XXekGw4xYaPSjz
	g9B9SXcn7A/IbhbWalrtw7awtU+xRcJGxwcy0JnE1p4vYC21lP8pJEM/icnkbCTG6g09VxVh4dO
	wLE/Kk+QxqnD8lJD9vs2IRVs2Je1ViupZq2rPKt8V+BqWU9aJ5BSvlC/oI3tNAvhwxhJE228PAV
	2UKs9OOrEQ8ZH/OsGq7LjmCnUfbmwT0PT4OkVyi+7hlqLdocaW9nvgABRcHb0fKKokcke3XE2bq
	1YZzF53XYVCMmH2OEjfI3DBN+R1TpgwocH9rCw==
X-Received: by 2002:a05:6402:3646:b0:6c9:11c2:3baa with SMTP id 4fb4d7f45d1cf-6c9616da309mr1148114a12.23.1797417167654;
        Wed, 16 Dec 2026 02:32:47 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:46 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v3 0/3] arm64: dts: qcom: sc8180x: Correct the DSI PHY revision
Date: Wed, 16 Dec 2026 13:32:40 +0300
Message-ID: <20261216103243.345527-1-admin@mswin.me>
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

On the Huawei MateBook E Go LTE (gaokun2), both DSI hosts bound and
the CRTC was active, but the panel showed noise. The downstream
SDMshrike device tree describes both PHYs as v4.0. Switching from the
v4.1 settings to the SM8150 v4.0 settings restored readable output.

I know of no working SC8180X DSI user of the old compatible. The two
in-tree boards, Qualcomm Primus and Lenovo Flex 5G, use eDP and leave
both DSI PHYs disabled. The series does not change driver matching
for old DTBs. A board using DSI needs an updated DTB to get the fix.

Patch 1 documents the SC8180X PHY with an SM8150 fallback. Patch 2
requires the SC8180X compatible in the MDSS binding. Patch 3 updates
both PHYs without enabling them. Can the series go through the
Qualcomm tree after PHY, DT and DRM/MSM review?

On the tablet, the visual comparison used a local board DT on v7.4-rc3
at 1600x2560, 60 Hz. A probe-time PLL warning remained. A separate
boot on linux-qclaptops b46f2b89ca3d confirmed the live DT and active
DRM mode with the board PHY overrides removed. Both runs used
qcom,dsi-phy-7nm-8150 alone for the working case.

In an arm64 QEMU guest running linux-qclaptops b46f2b89ca3d, the MSM
driver selected the same v4.0 configuration for both PHYs with the v3
pair as with the SM8150 compatible alone. This checked matching on
detached device trees, not PHY programming or panel output. The v3
pair has not been booted on the tablet.

An OpenAI coding assistant compared the sources and trial records,
ran the earlier automated follow-up boot, prepared this revision from
the review comments and ran the QEMU test. Host checks covered both
bindings and the Primus, Flex 5G and local gaokun2 DTBs.

Changes in v3:
- Add a PHY binding patch for the SC8180X compatible with an SM8150
  fallback, as suggested by Krzysztof Kozlowski.
- Use that pair in the MDSS examples and DTSI. Drop the deprecated
  alternative and explain the impact on existing DTS users.
- Link to v2 here rather than threading the series under it.

Changes in v2:
- Lead with the PHY revision in the DTS commit message and move the
  tool disclosures below the separators. No diff changes.

v2: https://lore.kernel.org/r/20261215115827.1302369-1-admin@mswin.me
v1: https://lore.kernel.org/r/20261213102549.870390-1-admin@mswin.me

Roman Linev (3):
  dt-bindings: phy: qcom,dsi-phy-7nm: Add SC8180X
  dt-bindings: display/msm: Fix SC8180X DSI PHY selection
  arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs

 .../devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml   | 9 ++++++---
 Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml  | 4 ++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi                        | 6 ++++--
 3 files changed, 14 insertions(+), 5 deletions(-)

base-commit: 457855803966543b2fa0d6407e87df50820ec572
