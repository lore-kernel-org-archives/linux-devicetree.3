Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469528;
	b=FuJUidWhyMI52y7UpbksgBUrPaUEBT7tY8g44mLFbiGy5nA6B8ogC25ep4nLM+Bbc+PF
	 EIermjRnlqb8HU74RD/DZYIHvCg91tvhbtIX9jPTQu4YD0cxdU+OhwpowxVCVTT/Kcllm
	 09fcwIeX6L+uWxVOKQ6Vzb59R/FI8lT4TmQvcmDDaD27jub1wuZzIzVlB1uNfc7Y8gjCx
	 t45n2wHkBMQN4kI270yr9i3LNXjPMecjg85AyKmz4lIUBNjiWb9YgLoTfgh67yfDCkCBm
	 Xx0Rn5aOpP76IAwxmK8JkhiCjd7ineXWfntcjsTr/fUcnLA/ucZ/b9wFoz7+i4Ix0cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=xf8j8zKI/NqHMT5rBzW3oobmjOrUMeJrCTOw3TywpKM=;
	b=X5EQkVqcdJS9uCe3dC0mtdFfyloq9z6q+VI83gPGRj38zhusFRfabL8smqawZj/HxDJN
	 vy57F6OPCMFI+VXMhNpyh2QiGS5umqGo1lT67IbeeKB2jIEFMJaqgjeOqFS1LgEE0fEKR
	 FSCJsu5Ohk2Xqg38X6OCv0+z/+UY0ARbNJ0CZ2xwl86T9kHSfAc8/ufINnwJ0TBtlDV/n
	 wkQ+gkxJMGwN39pV2JGL6Afwh/+k7iQcWDe/Tx5gc/uoUaCPZBFS3u8XV+5JWitlQ0uZB
	 +/Pi0lvdhqcCXPgmkI8Vu/X65zZ8C0ZdQ204eq2cZw7/7JrnTGsWwyHGQI1HqkQM2/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pD3Ggw00;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49280606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49280606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pD3Ggw00
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso38266855e9.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469527; x=1799074327; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xf8j8zKI/NqHMT5rBzW3oobmjOrUMeJrCTOw3TywpKM=;
        b=pD3Ggw00zVW+j7rHEkYcOb3rPSnZXOy6tgf/xMR+I3d0wnqV8eegpf5xlD2XK4emRd
         sN5Qhfkgowd6vCEZS0rW/+tVM/yaPfK0jt/kaWf3pbkahXYgPK6f/99z5m048exaSBHr
         5ZjiWJ4L38rJSGyF8ymZq7B9Ix4QWCroxwsg95iLCOJAmFzEMX127t6Qc+geEJM+pRhE
         9PBIDiq2/JXO/KAbv8oq++sAr8TWeXpUBklNIHdYz97n1ySemN3pv35M8AGiLST5X0yL
         ZnlstkI9YbqzDGQujx4pQKOA7409o4z1hItAqJrIEZraSdcDkwZ8AlMZnZF9cWsdthRn
         eU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469527; x=1799074327;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xf8j8zKI/NqHMT5rBzW3oobmjOrUMeJrCTOw3TywpKM=;
        b=i6M/Npz+xjFNAUQVS3Xdh7WZYFCFs8YogCkO8NESMSpqpT1yyvQnpG8ug7ZRuBfn5i
         zhIPkgOVvP7Xn5ShrkaQK5PzvxB7mEQI0lar349nAQqRrbj+j2V+d99NKsfKKz4p0SwD
         7AY5NDOQE9UM/xihVmFgaTDKoJUKmSK5YHSvWalvOE5b7rB3MZGs03h3NfkYPtwxHORV
         rToZDuH3a5QPbWbI1VLxnj8iQluiwoDaeccyw+qAZWfArvySgAMS5N9SkQ8F5XWsT/zd
         IFR7MmjxhNyzVtQ9JPbXlyWgMqvw2iPNFRWK3nZ5Dro6KmcyvGMxuJAK4v6e6MHj+o67
         ab9w==
X-Forwarded-Encrypted: i=1; AL+hErFC+L/c+r0qYgHSMvSNd6NBfuTKMFNy9gR0tFKw6eUJMHWmam49iqI8tBoCAoZrBd1IpLKu9yqsutV7@vger.kernel.org
X-Gm-Message-State: AB4q+uHcnzKWNxCwNYM525ArR2wuv4Hu0W/qTQTHlYX0if4Ydqg02GL9
	NCx70gPchp4zPiOHKjbI7L54APjW46P6ZzxDp7jPifMf3S/hRheLducrakm7LOpZGOo=
X-Gm-Gg: AZFdTZdDcI+Z+PAlynPk52P8YefPtYGn85TuTz+rCqoA6IKzkMVTmBNNWBpxpcQF1fv
	qMHspi56+YR7ozaMyQZI9GR7Z6U3rCKirMjQ2DZMe6v3EvJJHsSUHwOXOwOR0tKqkSbWaF9RRX7
	cSxEN9RXSVQxIvxalXs8A66xkBjQYuYx8JWwv/nGVU/UoF4k2EAWdKxBjdnMv04fmZO2RpAl7tv
	DmgMZMqg7WhLNrLQoo5+nkeO1VwK71N4ZCIhsdVGa1nkgN7Q0CWa3szh2hR8T+ocnbYLqcXgeZX
	4QwYAR3GRSHNQSYDlk8mgk7tXQP7LJxPJvG82PsRJpPRfUrl1TMoiePAh3aQlp/xburewTs4Mix
	rZxCOLQ+muvOLnD80mjgxOvRNeQiAgLpckdME16TTComl/8FgAKxqy+gZabp8NSJ2SncEvU+Ylz
	1rbwhEsMVbAz5Hx00hdYOqt0rbD+CINZo1qIwPhtLmk9jrI2BgMr6uvXmEVwxmq6SMeLbDUoMk9
	YFWz7vjx1sarIBi6iPCTbDoAfcaUaRCxfLPe2HRuz9lLoxC27/xFQjpCu8GRQ7r7boFxvtyV3B3
	HvBbGVeAOD8OTnMLwYmwCpWOaqImBsgPw/xai7UWANBSC9y+RzknEmCJ+Gmj
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr280780945e9.3.1798469526694;
        Mon, 28 Dec 2026 06:52:06 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:06 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Subject: [PATCH 0/7] ASoC: qcom: qdsp6: Add PCM port support and MDM9607
 machine driver
Date: Mon, 28 Dec 2026 15:51:48 +0100
Message-Id: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3cKU4gIz3YLkXF0Ts5RE86TEZAsLQzMloPqCotS0zAqwWdGxEH5
 xaVJWanIJyACl2loA+rvIrW0AAAA=
X-Change-ID: 20261218-qdsp6-pcm-46da7bac8816
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

This series adds QDSP6 support for PCM interfaces and an ASoC machine
driver for MDM9607. This enables audio playback and capture with an
external codec on the primary PCM interface.

The QDSP6 PCM ports are similar and related to TDM ports, with slightly
different configuration options. TDM is also functional on the board
I have with some workarounds, but PCM is the more reliable choice:

 - PCM is the proven configuration on MDM9607. The vendor kernel uses
   the PCM ports and has no TDM support for this SoC. It is unclear if
   all ADSP firmware versions have support for TDM.

 - Both modes use the same DSP bit clock IDs. On MDM9607 the bit clock
   fails to start with the inverted clock attribute that q6afe uses for
   TDM. The new PCM DAIs request normal polarity, which allows leaving
   the existing TDM clock setup unchanged.

 - PCM is simpler to configure for this codec: The DSP's short-sync
   PCM mode already provides the required timing. With TDM, the device
   tree would also have to specify details such as the sync pulse
   polarity, data delay and alignment.

Patches 1-5 add the port IDs, AFE configuration, DAIs and mixer routes
for the six PCM interfaces. They also expose the senary PCM bit clocks
through the Q6AFE clock provider. Machine drivers use set_fmt() to select
the clock provider and set_tdm_slot() to configure the frame and slots.

Patches 6-7 add DT bindings and a machine driver for MDM9607 boards.
Currently, it supports PRI_PCM_RX/TX with the slot configuration taken from
the DT. The Waveshare SIM7600G-H 4G HAT board I tested with uses the
reference circuit for the SIMCom SIM7600 module with a NAU8810 codec. The
codec uses the PCM bit clock as its master clock, so the device tree
specifies 16 slots of 16 bits each (PCM clock = 256 x sample rate).

Only PRI_PCM_RX/TX have been tested on hardware. The remaining port IDs
and the senary PCM bit clock IDs come from the downstream msm-5.4 kernel.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
Stephan Gerhold (7):
      ASoC: dt-bindings: qcom,q6dsp-lpass-ports: Add PCM port and clock IDs
      ASoC: qcom: qdsp6: q6afe: Add support for PCM ports
      ASoC: qcom: qdsp6: q6afe-clocks: Add senary PCM bit clocks
      ASoC: qcom: qdsp6: q6afe-dai: Add PCM port DAIs
      ASoC: qcom: qdsp6: q6routing: Add PCM port mixers
      ASoC: dt-bindings: qcom,apq8016-sbc-sndcard: Add MDM9607
      ASoC: qcom: Add MDM9607 machine driver

 .../bindings/sound/qcom,apq8016-sbc-sndcard.yaml   |  95 ++++++++-
 include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h |  15 ++
 sound/soc/qcom/Kconfig                             |  13 ++
 sound/soc/qcom/Makefile                            |   2 +
 sound/soc/qcom/common.h                            |   2 +-
 sound/soc/qcom/mdm9607.c                           | 215 +++++++++++++++++++++
 sound/soc/qcom/qdsp6/q6afe-clocks.c                |   2 +
 sound/soc/qcom/qdsp6/q6afe-dai.c                   | 161 +++++++++++++++
 sound/soc/qcom/qdsp6/q6afe.c                       | 149 ++++++++++++++
 sound/soc/qcom/qdsp6/q6afe.h                       |  15 ++
 sound/soc/qcom/qdsp6/q6dsp-lpass-ports.c           |  47 +++++
 sound/soc/qcom/qdsp6/q6dsp-lpass-ports.h           |   1 +
 sound/soc/qcom/qdsp6/q6routing.c                   |  66 +++++++
 13 files changed, 776 insertions(+), 7 deletions(-)
---
base-commit: 15f4f7a83fc9080678d04991e00865fcc5fc3535
change-id: 20261218-qdsp6-pcm-46da7bac8816

Best regards,
--  
Stephan Gerhold <stephan.gerhold@linaro.org>

