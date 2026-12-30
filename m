Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624424;
	b=wcO8IbUxpeTOi/0HYPsc1xTZcU+XfslTm/FfdLhN62AmOcoNvCX4noHk3e6C2/LNleV9
	 sLgMtUW7/b4Iz0HJPLFF3p/XKXxsIbC2u11jaSRCuX3GYoNIVBeKVQVzG2AB5I4dOAnsI
	 lDy2yKIzMOWdayyGptDfg6cfKSl0VcsyJjVEc7QiBlXvA1GaWa4rqIXqHaA2X/a2BI/98
	 /BbeHIxu83d5AnQ6iHyfhNUURtMo3wMNgAg/wpXuMCKGOMVmpaogS7fYP0IQ3Y170ywUo
	 S3RLUbQyyY2bThvAiJq5OWhY2k+bO4EcMV0MuZ/HQDPhhxJViO9STvrE02u5QpPTJ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=890oPvrSIEHqtOABa9mgwgb0S0Euzj8IAo6n9TA34T4=;
	b=TcQoTnNTf+vVbhq0vAKdMmwXbYD7Dh0QXLXDppkao3oylVYO8YXrCY3ClK+QUdBL2p6Z
	 HqbQgVPMzaNSj/p3I8xNB4AZTbCCzDlEhhawfLvTaZ0SVNwwyQ/QPT3FzAnVeqNxJvaaR
	 L3yfIiPu/EwfUUNcRYyyO+7KWC/nGkyJ5B01NTgKm41lQ9Tir9IpAYuzxRLGJXU8QSUNH
	 akTdZMBy9IoIgyFUcJNwJiUi4aPTdIOOT8c2NNJo5YMfOJIMCToCW2+QkORzXiNcuKm5q
	 EKLssDlwL2kd3H6/VsKgVvwMy8xNoT8P8q79J0ba70P6HklCVbQH1Eilb3vxE8g3lNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDMVDOHX;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF03E606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF03E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDMVDOHX
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2382bf051so3643001b3a.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624422; x=1799229222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=890oPvrSIEHqtOABa9mgwgb0S0Euzj8IAo6n9TA34T4=;
        b=qDMVDOHXey7Wcv9epLr3vrDEoW/GQyFjI5F4HPULIUguaolW/kPK6E14Q4rDUEqv8H
         HeYa0LYa+s/Q1aD1eMZOyjhKiR5b9Htmlbw7FhRf3wUmDwzk8chF6cY2N4JarvAIOqJC
         JOOp/DTpJKJpfGgUeN0h8YVt4BZh6ysm11xx6a4afMQdPGuAF5bC5QaWU+0KbIBpqgsz
         bf/nQKrTQr0SuhiPSj1EJW2dXsFQmt5o84N9M3WiiVjtF/9xrHY+3iBmcqfk6Mh2iD31
         RGdbAykhcybmufAVB9rCzZlA1JNNprKeMkb05y85VDZ5ejqPzMRf1Te1v6wigv9zRK6t
         Cz1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624422; x=1799229222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=890oPvrSIEHqtOABa9mgwgb0S0Euzj8IAo6n9TA34T4=;
        b=sR1OOem78UOLakqA41+kSfOket4qoV2pnny6B2I+qNOXviYqmP+nWJsZ0Da1F8xz4t
         9WfUZULp5jU8oyCCoqFJY8sI4HYOjEKBrLCjkXjVMkMXLHYWKUFjwmxt7tpctZcjXsLn
         Ov2PQF+NGAqsZOqsP7bJNJJBnTgPYz+rzFZipiQ5lzi4otRhnEZ0lD3hAHixqwrJGmqq
         aGQ2RheMkZpBeHTmgoZl8E9Hhp3BgKuNMoo8me2rL+Rur0rjPJETkZMPhbVbqH+TNX6O
         Fq97N3BIl0UYrfNXZffVgAQavbVc1oGXIHJXBrdJv3a5LF2n5WzjA8oRbJJF+CJto2V9
         ZGLw==
X-Forwarded-Encrypted: i=1; AL+hErFtodfPQRpchEq8Aht1jbtpqRjC6wWj01GE1f4cVZvcBLuuvO7Na4Hfgy5psZY+k89IWKOlvoo6yS9T@vger.kernel.org
X-Gm-Message-State: AB4q+uEJKBLRCZRWOByaG/f0h3GUUOdV4hzp/JfzsrOm8nz7TqKTzKq7
	lS/hsklQltiP618h0uJjMKzQyZiEkP574uXGXLV7N7h7QQV7sb3SICuC
X-Gm-Gg: AZFdTZcwpMqDqAUOHNvQmqgwkUIlLkc7dB7SYfXyeIYfaPvb3yPqpw2TcJ5C0n3kWEl
	U1Ki1B//GZGJ7u4XXCqthGpsnZsn/QqurZ/X0bFnPhPHV6L0o9WmNDq77c433xMnCLj0aRqGUV8
	6L7oKboS834sl6fsM1k6X1phywMOQ7o4kPykfB2RZJTlfiMnk86nqkpcc04FqyRapYyD9mw669F
	O/g9a1oP9eLlzQ/C8VJktf6lce8ebdXVQD+bvatMha7nkoppTVDCv1HCkzrua6+SfIY32Il8fTu
	kqA7d+fODF0WNiVWVlbwlAAqQwt28uexpgHc3yvcM4nko7NlN3v9eE5HC+0CCIURB0wnJVsQ6Q7
	w1pv98gXtRGQdWS6ooG+lVIU/c47waBMAhGNuNq1au0U+UtznAytou+QidcuHMjr1G6FyBOHza7
	etAPKnEJzDAZTtiCwZW39vCJEK3gZFQIOEcyTVaBqSzbZySVhQtAN0eolVNQDLCi27qvZYnByZc
	txD2eJH9Zk3x3uaFDZn1YiAdtg4rxXk/zIUipGZgfxH37X86Nb5G+O/Ls7TFc4M5wKK2tO6w3e9
	e3dxkDvZXZC7azkY1NqRLXRvZrGrER/qo5dxn/Sv7roCHZIHaUnqmk7d3buSGX9Gxmpxz6DznRo
	/3bBwwS+11THdpuBRYsItUwWl2UIjb1rTTyA6IhGIdQu+TrMB1xZ31okJHl8p9xH0kA==
X-Received: by 2002:a05:6a00:2e19:b0:8f2:3ad8:43dc with SMTP id d2e1a72fcca58-8f274d70797mr21438629b3a.24.1798624422114;
        Wed, 30 Dec 2026 01:53:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm24167047b3a.20.2026.12.30.01.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:53:41 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] Fix audio sample rate support on ArmSoM Sige5
Date: Wed, 30 Dec 2026 16:53:10 +0700
Message-ID: <20261230095312.164558-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

The ES8388 audio codec on the ArmSoM Sige5 board currently supports
only 48 kHz for direct playback and capture through the ALSA hardware
PCM device.

This happens because the device tree specifies a fixed MCLK frequency,
which, combined with mclk-fs, adds a PCM constraint limiting the sample
rate to 48 kHz. In addition, the ES8328 codec driver rejects SYSCLK
frequencies outside its predefined MCLK ratio tables even in consumer
mode.

This series fixes both issues by removing the fixed MCLK frequency from
the Sige5 device tree and allowing arbitrary SYSCLK frequencies in
ES8328 consumer mode.

Tested on the ArmSoM Sige5 board with aplay and arecord using the ALSA
hardware PCM device (S16_LE, S24_LE, and S32_LE, 8 kHz - 192 kHz). Most
rates matched the requested values. As expected, 24 kHz, 64 kHz, and
176.4 kHz were configured as 22.05 kHz, 48 kHz, and 192 kHz,
respectively, due to the intersection of the SAI and codec
SNDRV_PCM_RATE_* masks.

Best regards, 
Phuc

bui duc phuc (2):
  arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5
  ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode

 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 sound/soc/codecs/es8328.c                            | 6 +++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

-- 
2.43.0

