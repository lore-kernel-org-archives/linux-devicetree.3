Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620252;
	b=L9kfNP44ekQouEL70bQbL7rUQN32Rgb4sxJ23A4r3rVXsmSd6aayfQ+H3g0WEpIITs5y
	 G8ZM5FfNYf5Sjp5W63vaR+5EAUfXXrUhwISb8+EXWcHXRPAXlhrbdGJLcJiCuHYJrMaT+
	 mZwe/TQiIfjQt4udxdqKR5+fnnu+5YfbYnu7aaV0MCq2MxaU4M4yrI6Xn8w0BizYpE+lI
	 8tMiyP6R3C/UVVpdWN+TZi4/Mgr73Ee0NuO5ZcZirUvSIyMuIbdl90u6pqOzxyB62rbvU
	 VtTA2ie6iO7E0yaY3aXMuWeTYzPG00yD2Wg+58Y3c3mlN+ZEYOnMzeaKywXCrXH4OSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=BbsYpLn9grd+8dlomIMNcV2mam5r5BwlIeOb2eWOBQA=;
	b=bPTbLYFm6vvhoNKA8ERe/KK7M5Z/I4DDeQUSP2DI2GQlUb+uGYPPLF3hoQxoVc3VWRyH
	 bV1jgQDPItUkrXmPgrkOncj9MwuqsOihFxZXbNY++MkncUfswmQZCMKh6yeFHMW5eQgqO
	 lFDJOnjKwWAORZbRk7eC2DdwHl/Z8ybuNCffhETItomMnp6XhQdrHoiC5P4szeUAXV5mU
	 TjFwg0gkZagerTrd95G2cbohlDAL5Z85cVz71PRqPgQjKMWzpF0AxX29shR58B7ztb6fV
	 vy/xRuSWqgd3tIKygXTlPCZPXZnoUzbu+NW0gmIHqrjnamSb9csbuHyyzQrLw53gXJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cqm1QO7E;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDF4606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCDF4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cqm1QO7E
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso19576555e9.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620250; x=1799225050; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BbsYpLn9grd+8dlomIMNcV2mam5r5BwlIeOb2eWOBQA=;
        b=Cqm1QO7EWzp6VROeF8SRyGE2T/TqY5lrlj9A+Q9RraxsOuA2ObNT/AcWprZ4lTI2UI
         DCnKSBa4NjuVioy8ydutu8h5xLDG5Kbskoqv7Q8L8hCy1cgCwbm7BThFdRrucUto3yn8
         vu4VvIAFdUZuxS4/mpkujXjF+djSBpEBu4m1ovZ9NBQ94yf8nAvAVwfF8w5uoMX7yczr
         CCvuCAFXWgT6qRdlBKFmY4p1DclOx+GaW0zAGVB4CVU9lNkbEIG3BL1YVNSj7/yowyV8
         H8dW95lIvpDelh6vz8MsFqaIMJOKqiX9izvVAUOHxypkuIffNrGUZQK/eCFyAZnc+mzZ
         CwDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620250; x=1799225050;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BbsYpLn9grd+8dlomIMNcV2mam5r5BwlIeOb2eWOBQA=;
        b=u08NifbPnAPVCsCZKXw/V5VXni3yk07eV5PE9zntxMzpN2yVAvtfTT8YCKBg7S5Xoe
         EllAbRSNx2oRLGOEw09IGvkV0gDDNL+/SHD/PLkX6PF8FWuFeELLPneJfK/XJzFMBVI5
         YXuRjwXxY66VzGRJ0oKvXq+TttkpfKDLpbVezcE7s4TUWTIvyLt+143zNs5gGhPUVKdf
         PgjUq7BbyYp9Q8jHap/DEvDOK6PO2wfz5nx+RGjjlKBljDMvtvotUKVAG4j2cQtvlAaY
         6fFydp01VjYAqqpidq2IF6EfuxtBFkf6Xregr3iOmk46pfydtx46yxQQhrCHeMsLZSE+
         zRVg==
X-Forwarded-Encrypted: i=1; AL+hErGuE1ysHYNHj+2YH2JbenYJBs3zSQP0aPjXkz2cTqaXr3MUfOXip6Wmj6Nb7w/L9Lf+bT/hBX6D3A/G@vger.kernel.org
X-Gm-Message-State: AB4q+uGweutdeuGSWR6cRLSwYuMloz1Lr58p/lAqymjJUyWCtwmbPvfH
	uAHarO22rkfEhU+26tRnqNZbF6Ev1I+CijaBq7y1tzfoRWdHg6qN3ZSfWV/DayAJZx4=
X-Gm-Gg: AZFdTZeVubpt5JGTleLDWzKqJnX/+LyMTFeoxy5Ke/sZM7yY/2fGnzDTY9StaK8n79x
	7x7g8Mr747yDZK7HMODydL2BEZ9L0gy/2V3SVZJoJYMq2J+UBMDXjUIgpqqAAOlO4ckIG8kdTq/
	pSQUZ7XG3lJczTS9ZnUi2gIA3dk6RruA0v2ey2Wg3hKI9TnwEMniU5csar6dZ8eBVxHAMfeA0TB
	V4TDzS6stE7tqWmVQ73nLeWPxTPdCxA2TMzZ5pR6R+IcDiz5AcA82Dq3TMm9zzUnCtrXrLx9nl2
	EjrPUO3kuCxbCLHjYHkhAPrFbQiIeQQgYpEGyOMFe+IwhznsQRFaXpMkUqk0iuE97LuxaF+/uyi
	FLxnAhJ8ONTrr3Qj0oGJ8EDHIQrYHHY6I0lxHwWzMBljMAdikuN4pNfYcoMWASdAG3F/jLmRpcL
	btsyrqsMTHJdDPbvUff75135WbyV/7y6Jj3iotDpKj5IB5CoHjiyYIbnPrEOdiVX4InpwD2kTyo
	e4hWK9d7OFv50O/Y5zSgfRJOrNpjHZe+LccSaT63PBfAMRW6puVt7eQWAdj0OetoJ/hnka8Q1YP
	tYSxc8lRIo6bPicA684FDQYzSZfpEw1rRDGNLleS49WlZp7eGqdKpHmvphyfAEPAWKGNcgmt4c0
	=
X-Received: by 2002:a05:600c:3ba8:b0:4bd:d10f:ff01 with SMTP id 5b1f17b1804b1-4bdd110009emr417473735e9.31.1798620250125;
        Wed, 30 Dec 2026 00:44:10 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:5f3f:9d9e:f00:5c36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm693728185e9.7.2026.12.30.00.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:44:09 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Subject: [PATCH v2 0/3] ASoC: mediatek: Add MT8188+WM8962 support for
 Tungsten devices
Date: Wed, 30 Dec 2026 09:44:03 +0100
Message-Id: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFPENGsC/23MQQ7CIBCF4as0sxZDMdDWlfcwXSAM7UQpBirRN
 Nxd7Nrl//LybZAwEiY4NxtEzJQoLDXEoQEz62VCRrY2CC5UK8TA/HrXL0uBmdOg+t6itE5CvT8
 jOnrv1HWsPVNaQ/zscm5/6x8kt4wz3t04SqFU5/hl8poeRxM8jKWUL9IHoCWgAAAA
X-Change-ID: 20261229-mtkaudio-c39688de5df5
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620249; l=1687;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=uwcH6y+WQ2Z9igr29G0npveYChfSX0AjksiEa/ze5EI=;
 b=V3x6AjtriD2WLLybVrR0HZqhyGB2jSHimDKmECbrUQpcrjKlmKB0Wmrvt+RZdGl95hiz/bi3W
 uk0X761xX9aBQS8xSSj3miId3QsUVxbIqCFeZZkJOGaj181bAyLaq5Q
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

This series adds support for the WM8962 (I2S) codec with the mt8188
soundcard so that it can be used on Tungsten510/700 devices that are
already upstream.

The series includes 3 patches:
1. dt-bindings addition
2. wm8962 support to the mt8188-mt6359 soundcard
3. tungsten dts update to enable I2S and HDMI audio support

With this series I was able to verify playback & capture over I2S as
well as playback over HDMI.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
Changes in v2:
- remove 1st patch to fix soundcard when adsp is disabled
- add adsp support in the dts sound node
- add fixup_controls in soundcard driver to avoid orphaned widgets
- add ignore_pmdown_time to ensure mclk always gets updated
- add check in mt8188_dumb_amp_init to avoid probing issues in case of
  dual amp configuration
- use imply instead of select to avoid the INPUT dependency
- Link to v1: https://lore.kernel.org/r/20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com

---
Gary Bisson (3):
      ASoC: dt-bindings: mediatek,mt8188-mt6359: add WM8962 sound card
      ASoC: mediatek: mt8188-mt6359: add WM8962 support
      arm64: dts: mediatek: tungsten-smarc: add audio support

 .../bindings/sound/mediatek,mt8188-mt6359.yaml     |   1 +
 .../boot/dts/mediatek/mt8390-tungsten-smarc.dtsi   |  51 +++++++++-
 sound/soc/mediatek/Kconfig                         |   1 +
 sound/soc/mediatek/mt8188/mt8188-mt6359.c          | 108 ++++++++++++++++++++-
 4 files changed, 159 insertions(+), 2 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261229-mtkaudio-c39688de5df5

Best regards,
-- 
Gary Bisson <bisson.gary@gmail.com>

