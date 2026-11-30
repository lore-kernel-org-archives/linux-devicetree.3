Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001622;
	b=2JrWGYp/FmsIJcMMGuRUo8SMv3Xo+mkuPE7Y3Kz+y/HpmzXsHNO6Zqua93up6/8q7MFk
	 8eUeQPHJA2SNXI6I0hYgcrM/zQg6tWGGFY8qGrQIm8yZjJ7Y/51ikw6/G43pt47XZ/+Ha
	 Ej7Ni3hmC0ASvu9EwrwUki0NNaOpOh6zxS8S/py3ovmA+ieSmA38w8fY+TSIgQ/akJfgn
	 Y8rnTZN1TK7NGl80JGUv9gWD4DEgm6AcS4tdP1JivFJJamfsGFzU/DVkgkcgccCWYeo8c
	 jB6DR6jj8wMJiuPmu1FCOptz9VqfHmsqJUJM1EBWQ69aQ7UJz0d0TntJbJ7+m2yHtPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fMb5zfzpIPEq80+rrMS7/XxW9roEHLTUy6YZUPQzZNk=;
	b=lBDi8e79YSZNy6EEvU6+ILQYRqGXibfFnITJ1Xccx/lszXx6WxIEnnugoeaDLImEjgJb
	 ZSMW3htjnET0afND5pcdR/uqWmPcv98u9d9KoR6IYkopXOlGjXhJB5F9ABu5rcD1emJ2r
	 JU31pBphTsbwAgFWOVrK5wqbA33e/uax0nCAByISjlY+S5EhvnMLZkWnxNraZ7L7Cm3WR
	 QH9y2yZgRdKWFe7ndUncTs84gteE0Ox3C20bIvk5YEbko3e7fPehU2PFsLhvWDzRkSgY6
	 tiav1y/Wg9oOY4biH0YsoYj0exFW38FyFRxXGEHz6RaiHhpe+UAtGamGxDUsU7c+wAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwhdiAYs;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D29606A336
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D29606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwhdiAYs
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so94933405e9.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 17:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001620; x=1796606420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fMb5zfzpIPEq80+rrMS7/XxW9roEHLTUy6YZUPQzZNk=;
        b=CwhdiAYs1eTIMat5X/FjL44/du7HxuxMrnNnX6kiaQ2SH0l3HqBBMR9fy8QFcKM/VX
         wC2fGlK09HCnTGHrQbUTvaO2WGb33FWEJT/IgHO81rzGpIFkBQJQM2tqSJSxDNOLwK0j
         Et8FI0gmvhC83WPkizTinO/5by+Bj1kb6cn4mD9WHX03qDsqa/ZwP92r+6UeQx1kCdca
         451qJf2GAlQeIF1hUm1d33MgmR6OlHz3H59qtndRQyt9lqFaDM4cyGgjsjmhNvJriA5K
         rQZgnJQBYKYiJmbLCTNx1hg/gL4JIjt5FvLjowIbjBqTb+Efr3SMTdSAGy319YbQlMyy
         b3GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001620; x=1796606420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fMb5zfzpIPEq80+rrMS7/XxW9roEHLTUy6YZUPQzZNk=;
        b=Gsl4T1dR65Znu75orAzQQnejFsmQUW9xlUHpuVMMH/JyiM264gfY4xE/rtvfXH58vp
         33CnJhOIV0VoHKTCVP0vsfW4ESwdijZdBecJOllF+wU6XJ9qmqUFeQXFDhhSFrLZWs3p
         fH8CQpgBnk6oyeIoB7zb/omZLVARW9xiJf3POE88B4ABHwQgXOBt7ZS2rycPVoz9Wq8O
         Lgb++CmtXtwq2ZJp9CICvmtMlU322vHgpOZ102dJFq7fKzhGEF/LPw7xiB2qHN3Adx8W
         PX2845Qo1osAFyDFirN7fA6cnwM9nGKmTtQnUO0V7YyC5PFF35AUuIEKB+MbRdyTfi0O
         /Q5Q==
X-Forwarded-Encrypted: i=1; AL+hErEK7UoKhaQwS0lLXythxO5rN24tOpUdrhs8mtk2B+wDORI9Z+xlqunruFBJZKFmQODFg1Gfzvj3mSU9@vger.kernel.org
X-Gm-Message-State: APuU4Z/4O5tvC/2T7B4QgFMqBMgwFnsSbQEuefDX3rGm0rIhvaDVwvcx
	m8kswR/ZbDhDnU5YYmX7FTlgKQXHVpUB8V9lHzEtFzwgKjFB5SFrFFQ=
X-Gm-Gg: AZFdTZcey32LQOUROPx9ex70S97d84KvKJ3nli6AwpB8JjZcuihpeyoo6mexVMpp20Y
	p/7PsRqermlAqA66ELizhKgy19HZl8sfRARpnfrdFvg6z+kkVc4bvJcouC6/Ot1mHcto3NxzH7F
	racvpdt0isEeOHy4LVllN3XbrLySOrQSi4FpWyHsK5XuImta7SEHcCAGHn9ZlWE/lAeZKDFt5n2
	7HR8b9K6sCPu0iFp2Cwpcf7R7DtBP/62fNAbTtNexnSpGJ/nziGcngSriWxSdyHr4QQwBDAeHnM
	fFHDGZNrjTfIq0XEZ9ojSKWjP2Gm2CIFLtAcVQGFDaZScHP8M+1B5Yele/1Pv9HAo6XDcrNWqfn
	LmyzpK88x8a6WLjYNFnX6o+cG2sITO38/sjLK+/ComVMi65Qbw0BKFZSlHU35ifBNgnsHwcDfWQ
	Zzfpw7ATbEAuhWtd/7ytLdzCxx3nZkMrpArDpnaukjtJVLVaURAvGMCQGwaWj0duIc4ggVSesSs
	T8xyA2DFnjygBS8j7vBqMEcyqQ6eSeoRaSfJLZ4rxbp/cRdEy/L/6pcIdI0oHeFlLoKaWVDnmgd
	1ibRnyiXRSyP6aPfVsqMYhvGInIp8AcINVXD+CFgpORWEn6/e4bJluj5MrbjLT4zznoPpsJoqtY
	=
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr690728235e9.7.1796001619675;
        Sun, 29 Nov 2026 17:20:19 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:19 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/3] ASoC: qcom: sc8280xp: decouple Arduino Monza config from qcom,qcs8275-sndcard
Date: Mon, 30 Nov 2026 02:20:11 +0100
Message-Id: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Commit 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for
qcs8275") attached Arduino VENTUNO Q (Monza) MAX98090 widgets, pin
switches, DAI format, and 256*fs codec sysclk setup directly to
qcs8275_priv_data, which backs the generic "qcom,qcs8275-sndcard"
compatible already shared by Monaco EVK, Monaco AC EVK, and other QCS8275
carrier boards.

On non-Monza QCS8275 boards this causes multiple regressions:
- Replaces sc8280xp_dapm_widgets with max98090_dapm_widgets and adds
  max98090_controls, exposing six nonexistent MAX98090 pin switches on
  Monaco EVK / Monaco AC EVK, colliding with max98357a's "Speaker" DAPM
  widget, and dropping the "DP0 Jack".."DP7 Jack" widgets.
- Forces codec_sysclk_set (256 * rate on MI2S, bitclock rate on TDM) and
  codec_dai_fmt (I2S | NB_NF | BC_FC) onto every QCS8275 board's codecs,
  breaking codecs clocked from a different MCLK rate or DAI format.

Fix this by introducing a dedicated "arduino,monza-sndcard" compatible:
- Patch 1 documents "arduino,monza-sndcard" with "qcom,qcs8275-sndcard" as
  fallback in qcom,sm8250.yaml.
- Patch 2 moves the MAX98090 configuration to monza_priv_data, restores
  qcs8275_priv_data to clean generic QCS8275 defaults, and falls back to
  monza_priv_data when matching "qcom,qcs8275-sndcard" on an
  "arduino,monza" machine so existing DTBs continue working.
- Patch 3 updates monaco-arduino-monza.dts to use "arduino,monza-sndcard"
  with "qcom,qcs8275-sndcard" as fallback (merge-order-independent across
  the ASoC and Qualcomm DT trees).

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (3):
  ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
  ASoC: qcom: sc8280xp: move Arduino Monza config out of
    qcs8275_priv_data
  arm64: dts: qcom: monaco-arduino-monza: use arduino,monza-sndcard
    compatible

 .../bindings/sound/qcom,sm8250.yaml           |  3 ++
 .../boot/dts/qcom/monaco-arduino-monza.dts    |  2 +-
 sound/soc/qcom/sc8280xp.c                     | 34 +++++++++++++++----
 3 files changed, 32 insertions(+), 7 deletions(-)

-- 
2.34.1

