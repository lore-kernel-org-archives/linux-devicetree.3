Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558060;
	b=2xo5FRbp6n8gBTQyc3qs/cJGO+ITRLazcDHQH0GMtvfxm4ytvdPOwiqpO0mzs0WbZiiX
	 dk+7rfe2mf3A8vFYJJ8ZtxbpYFOhvyVvm2SELeGzxf2Q6KscLCMnaoMVylM+Sm3kKVU3Y
	 M9PmUtUXjTyVbzAqtxWUz7gJVbHPo6+lQNEG67v7wnivvoHOH5TsPcwIWX+8No8CXxMT8
	 CuraECrt3nYVK9qHYby+DQ1S3KFTeKffkoMYx9jSs1ZN2feZ7OtTA8Szklb10qrrk30lM
	 U9K8JXPs3vPgO/oo/BzFeakwDpwwaktd2cdsgIB0nQvfQWnaDHkz4u9Uo/FwQmp3qPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1JkFDjLBnOme6cnYukNyECfug2WUgISPm9NQNiHdMrU=;
	b=VgMsLNC48KKoub7p90ZhaTj9aiLtCCuzAwakZQq7lrseoATTZFU0JRw5IarhESqfpbek
	 vkoanUmN7DjCV0EeqkzxjR0mTIyhoqfq3vEAcCWLyecP/9VKgLttEV+J3oYm+9GsZa3b0
	 fL0qXvMRkL9Zfi4joqKtOCnz2xsCyHVyCkGVW8+Qu4/NXs8GOD/AueDRmAGsimZX+mVrC
	 CCONwW0MyGwY2x2piS6eyUWvuePi3IClDqO9w3m4ez1KE8okW3SmJw/2VHR5KcByiImtX
	 TsRtL5pDLUs8U/qEoILKzEkhG9zgP5hR56syE+hPybvV13ymJPkmVvIviL5xG/FPN/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUftPcWk;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E524606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 15:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E524606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUftPcWk
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so12440135e9.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558058; x=1799162858; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1JkFDjLBnOme6cnYukNyECfug2WUgISPm9NQNiHdMrU=;
        b=jUftPcWkmaSO68v9u0Ma4zSQhyyMGMr/4G7xi7+KEbUPiUeq+WHh+ZkmRLaHfWB7zL
         hGKnwMGq/usj/8SaRaIREC32jHD2uN7i1hYsVAlTUSmRVBiY2OijDrR/aTXLBf6zcOtI
         qv30Uth3641bIk0X/mw2hSzbZ9czAZrbCtA6BlmDktQs7uimDrRk7GNenWJ8D+vGmF04
         V27B3F2U+BdrR3tBlr7kkVb7YKJ7KqiJvSO9Xc28F/9iRIy2ZnWpwjc5zSee4pXv3Iol
         kAtX0PwLA84I7a1ER6L2Ldg46uhchUlSmw+KYnIfEckgFSnIprcPHDWub6/VSD44mi2A
         bc0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558058; x=1799162858;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1JkFDjLBnOme6cnYukNyECfug2WUgISPm9NQNiHdMrU=;
        b=hnXtQz3jn0jO2yolptUfbn6+AEIf0GXxDvJQh+fNpXOpTOLNAMgxI2Pij1JpRRQs7U
         RurClUrhIYSKy5Odx6AgK6PZN0+aaiwwlau/k8y2NzPfPCWLQCzneaCDkCraDkXmjFNO
         ea2MietoLOlC9A6vNJ5Sq55LtxnpAxRVotsquFst74UXmEUyjBEXJ38OTiBG+/k2Vm2i
         eXRJaqOpzvdjPgqa2GZEKRYaW8EiXVm7JXwbKNH9Gw30XH2AUsfzKRkKbQl+kIE0XAUB
         DqPEcpCdc41G+jojFLD25DceoqaRmbM47z82GdFUn6Ro98fCvgLYjCHCt27QKQ7FptLT
         z0Cw==
X-Forwarded-Encrypted: i=1; AL+hErGYB+ElOOSM1BQS9hJHegnSQDIzsedTPxFlMzhgcSXScQRYfpOb1FpSF5MEQFG4h0yX0Z0LDQ6oASkL@vger.kernel.org
X-Gm-Message-State: AB4q+uEukm11MgUjiZhZQD95SgTg0bC+PVzxN/rys7mhWDliwyaM1h/2
	IBHJjPRUg7w2tKGVTHz5d9g73VDT6pLuX1CP963bobZMphbB3L8ul8qi
X-Gm-Gg: AZFdTZc2FMnaXwSutyUJAW2JpZoCo7v1iFXQABloozh0bVZiqth3qMnEfUQER9sznSX
	Uc0AUerIyQH0oGbKhs5cOc1nwGEr95VjDTyuWbyIeR8USiCEnUZdTPPxD86yNrz6kJX9UndokGJ
	4LOeXbgIAJsadCdBaHWcarwxeboAyKES/e1sOP8kIDiXhfvrOTVCUKLKV+nPcgUSiGEwIePAEsE
	s93mU61I7gXdQikOVtuBGvy6nzOs1XMNrr29lmDrjNZr1vIKTFeEfUszz9LE63JuCTRkz/vG5nu
	cmiL5sTIEq2a3H+XXRZh/xR/pwcmVnlHW1x4iKpPNC5TerAJwXH8iDnrO+TGZdy39tG2eoqOZZR
	SN9RUATTXUCQP/80cuDlxz1ijC54NEn4csokxqh6lgxA9KOnBQe6dsDtGQbc0SrhcchIkP+7Xiz
	/BlappoB1Qp62svPNuZxmRnsYAAbo6Go0Ihh1h9NwCRxqY9Xaq+azy8kCzAy8Fx50gp9iV3rNWY
	o4s7v2TvcVJIavlSFaKbLrlpUiYQr0d7zJ9YVcaT/LPJRTwHI57mbtYZwQQRQkc+ON0UJpUY37t
	QeKWx9pNKBr1Ye5440Niy2MbfE/NEpmDqxFvMvPG06Gx/0xdo/M3qAs=
X-Received: by 2002:a05:600c:8b32:b0:4bc:549a:d69 with SMTP id 5b1f17b1804b1-4bdcf8958efmr346030115e9.8.1798558058311;
        Tue, 29 Dec 2026 07:27:38 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:37 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Subject: [PATCH 0/4] ASoC: mediatek: Add MT8188+WM8962 support for Tungsten
 devices
Date: Tue, 29 Dec 2026 16:27:20 +0100
Message-Id: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFjRM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNL3dyS7MTSlMx83WRjSzMLi5RU05Q0UyWg8oKi1LTMCrBR0bG1tQA
 pKubCWgAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1339;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=bb6v8uFagz6VxJ7h2uhnUgO/m7+KKYlUcjP4vObykIw=;
 b=KpES0IbaPyvGlzx0UnI+ULKtP5fWLHxNAcyz/yVV040NYN+IDdo/Mz+96KjSlTkae2Fn/UA+H
 b/TIQIZo5ECCb2Q/t4kUCp4/7Q77kgrchhdZ3rzvRxiGuyOcUBnmedY
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

This series adds support for the WM8962 (I2S) codec with the mt8188
soundcard so that it can be used on Tungsten510/700 devices that are
already upstream.

The series includes 4 patches:
1. small fix to allow probing the soundcard when the adsp is not enabled
2. dt-bindings addition
3. wm8962 support to the mt8188-mt6359 soundcard
4. tungsten dts update to enable I2S and HDMI audio support

With this series I was able to verify playback & capture over I2S as
well as playback over HDMI.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
Gary Bisson (4):
      ASoC: mediatek: mt8188-mt6359: drop SOF links when there is no ADSP
      ASoC: dt-bindings: mediatek,mt8188-mt6359: add WM8962 sound card
      ASoC: mediatek: mt8188-mt6359: add WM8962 support
      arm64: dts: mediatek: tungsten-smarc: add audio support

 .../bindings/sound/mediatek,mt8188-mt6359.yaml     |   1 +
 .../boot/dts/mediatek/mt8390-tungsten-smarc.dtsi   |  50 ++++++++++-
 sound/soc/mediatek/Kconfig                         |   3 +-
 sound/soc/mediatek/mt8188/mt8188-mt6359.c          | 100 +++++++++++++++++++++
 4 files changed, 152 insertions(+), 2 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261229-mtkaudio-c39688de5df5

Best regards,
-- 
Gary Bisson <bisson.gary@gmail.com>

