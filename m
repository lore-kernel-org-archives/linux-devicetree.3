Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048383;
	b=QOn9VasWOVHAgRXPd4K6O8d8/FrK0YCoAuPNo8tB0x++H78W0H9yw9ZV9T3LSL8nay9g
	 sMhv1XdITtFgOXpfXyL2wOXumLHvHmAufOSBFpmvRQUWllq+VjSCb1VK45NhUOmtg7SMW
	 NcVAHxq7wf2t7SI9Gq5+xX08T/X6nD+vQMl6E0nnjYZPWYDvUnwDJ/ggaNBh4jyWPQa/A
	 tfPX1eM/wno2VboV7uPf76burDRK+sCEjnebazw3LI9CXrWuHx2EMO8zJoNli55pDc27H
	 zMBjtltyv++BYYq0zVsN+3FsaOkcdCgUCT4Z6KbCN6g4nU+UF1Kn9V2v2fxOPezASew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=If16dFkWs4SCc2HeigqHU5n3Yr/lJou/ylqgH330dfQ=;
	b=PCD2CtFvChB932I+xm3GtxLe/W8zzuc5CqoiWVUG+4b6dAA3r0oD6bZ8myXv+zskd/6P
	 ELkVYG2smOiMNLaKb5+yI7FhRLpnfkyBhKjffNdTZMKPIgqiNOHqXHaSqE7NpBo8V2ntH
	 RN36AD3qCo9jfv/kR3BmAKlpeb+8PhpFP51I7FxpGcrF4ZvG7qYrsmkSp1mRTTQjb9BZ0
	 ng5OJEzrWEuGWneRdLk8gEZjR7fsl/0YKKWUZvnBkPgoOUbwv6VzGVaTgoVIhtEU7MXhJ
	 uALzUf1MjcqU9BTZ3ULPiI2lWtco2PEtOz65Cz3HjzHO47PvFj2BkbNeowXqdWFIRfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mj0lUJ2Y;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C91F606A688
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C91F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mj0lUJ2Y
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso55720395e9.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048381; x=1796653181; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=If16dFkWs4SCc2HeigqHU5n3Yr/lJou/ylqgH330dfQ=;
        b=mj0lUJ2Y5VMUl/YQoiJXV2gJ465v5rF1bAQiRLWziM1JQdPrMeoOoc8qFHE3n0eKeu
         7YmmlwychYxniAy5/aFM5lj8Uc9G9/JD0IpXtHEtleTkrCFgfRdE/PPs7HqXB3hD3Z+F
         sHBfONa1SYEOjuBCcXTZiDbbqRLWCBWimhnzsVHc4Wlebro57veqb1g5Soe7xk4yw3Oy
         6tUMhTdY4hVAmR/8dpN/sNAoCjeBuD/ueFoDm8H/McghrnTi84dCE9dx8FzBpfgYQjcU
         lsqoAxINgq8LoEbpICVWh3j6kOsytKm///P5Ce7FkkZyGKtjaXtR2dcsmA7q95RTevAb
         2X0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048381; x=1796653181;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=If16dFkWs4SCc2HeigqHU5n3Yr/lJou/ylqgH330dfQ=;
        b=oDnu+V73KAsAK67MAMe10nhnEB2ynHVeM2Hucqikgk9BKCqzmilKf+4vUCmY22LIZ3
         7QgU7vBt+C1B302HJrm/AUkzAIlTT1R10a8/kJBKEL4JjfJLTOijueZoK/ksjwYzbkhO
         k2eSg7dtzFil9uUC+zxhk9nKNnALjFFA8PnLiiEv4bwpSKnrgVz7YpskZryjR/FoCNus
         1XgQErNgIgCZiahxOu+X+ZzW8Y2E+ikUYiGNz26GkT1zNdL9dhw1op2dzHl74bEa0uIS
         scl7NebkSSSCJ8smhCUAuHOlrceWli42GhavXyEVQksXzY+wx7qVujLbG40RkSUKfIla
         iLxA==
X-Gm-Message-State: APuU4Z+xKA+SBQxWzreEVYFOFiYYMj0r/tlgEVjBsGEgVb1ukRwqYf0h
	AnvHqayIG6NKXIaF03No/J3eizpsc/w8mklkd0OrXhtIq5aufWvfWIkki7/6OEIJLC4=
X-Gm-Gg: AZFdTZfZ6Omb/BbPZT67oL5RyKygjCnJ5HWU3/04XzMrfkIAWnj0vKIF8CVTHZpOZda
	IBJj8rZISZTzZnC2czMobfPbUIbN4jBd/rIzTIM7737wa5yvc4WX0QevSN30jEyQqe+uk+Z33Ow
	V8T25x0mY7t7kfxYU7kRHhEzgDjPJS6MRWQtEgYJ9dZdCCe+q5sxNNsebe8yrO2zxCjSHVPHmSE
	hXXMcZuoMpkQrsqyNc8FRvxp8ep7r+RDtSs0rNCT3TF9qvm2RsISb6qxjLv8t/M9ZrpLbauhpkE
	R46JWiz1ziHA7ddGPBVWVBDSOzJaYtrw3IqKTKhEUw/dwXZie2XrJc2EO/eZunvD76aOROzd9mF
	f9eC1zyyiKfyLFREhB9SkIvOKQdi7yH6cmMZ0KcbTC707fpq6QyEBx0kf4jYuqjU/oqI8EKObrf
	RdLCc/g9nJlTFYuYhNsSb9LLtKO/3m1olR1kCgK6Zw/O+7LmAN3aA5+t7FDdhMeEfHRPPVPgpoe
	i1kTXVT4H7eSbvKDRMysnc2nZvQ22koarQZWaUb9lMmRJUdIjD5gxiDvMaXquNx2yuoty9w9opW
	NBBZcdQvi5G4A7yzaftngw+84EKKSDKTjYIAdML7FFIFUYVbgJBr2sGM
X-Received: by 2002:a05:600c:5303:b0:4a2:1655:87db with SMTP id 5b1f17b1804b1-4bb88785d2fmr652202725e9.0.1796048380687;
        Mon, 30 Nov 2026 06:19:40 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:40 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH 0/3] Add the MT8196 GPU temperature sensor
Date: Mon, 30 Nov 2026 14:19:30 +0000
Message-Id: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAPKFDWsC/y2Nyw7CIBQFf6VhLQkgD/FXTBc8Li0qrQI1Jk3/X
 bQuJ5kzZ0UFcoSCzt2KMrxiifPUgB465EYzDYCjb4wYYZJSKnCqN5zCgOsIOZk71oEb5Zw6SQO
 orR4ZQnz/ipd+57LYK7j6zfyNDM+lXdVdQ9YUwG5OKdZzF6TkUnutibBH7ZljkhgqvPLSWy5I4
 N5K5Sjqt+0DautZvb8AAAA=
X-Change-ID: 20261115-mtk-mfg-thermal-9f4a7cc786ae
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>, 
 Moudy Ho <moudy.ho@mediatek.com>
X-Mailer: b4 0.16.0

No mainline driver reports the temperature of the MT8196 GPU, so a
thermal zone cannot throttle the GPU when it heats up. This series
takes the temperature that the GPUEB, the microcontroller managing
the GPU power and frequency, reports to the kernel, and makes it a
thermal sensor that a device tree thermal zone can use.

The usual way to get this temperature would be to extend the driver of
the SoC thermal controller (LVTS) to its GPU sensors. This series uses
the value that the GPU firmware reports instead, because the firmware
already reads these sensors. Any read clears the flag that marks a new
measurement, so this flag cannot be shared by two readers: a read by
one makes the other miss that a new measurement is there. A prototype
Linux reader of these sensors often found the flag already cleared
without having read it. On the test board, the value that the firmware
reported stayed within one degree of the average of these sensors.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
Alexandre Mergnat (2):
      pmdomain: mediatek: mfg: Expose GPU temperature
      thermal/drivers/mediatek: Add GPUEB thermal driver

Moudy Ho (1):
      dt-bindings: power: mt8196-gpufreq: Add #thermal-sensor-cells

 .../bindings/power/mediatek,mt8196-gpufreq.yaml    |  4 ++
 drivers/pmdomain/mediatek/Kconfig                  |  1 +
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       | 29 ++++++++++++
 drivers/thermal/mediatek/Kconfig                   |  9 ++++
 drivers/thermal/mediatek/Makefile                  |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c           | 52 ++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h               | 13 ++++++
 7 files changed, 109 insertions(+)
---
base-commit: f66469d9905b39d2c260a15d7d6db450f4db67c1
change-id: 20261115-mtk-mfg-thermal-9f4a7cc786ae

Best regards,
--  
Alexandre Mergnat <amergnat@baylibre.com>

