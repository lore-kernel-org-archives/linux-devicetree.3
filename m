Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544821;
	b=k4OrZEoxKjBMQof9w/cWcm0NtKJoNZPX+YOsZkuDKCCYIUE2GlRmYU7uPnGPJhKnrDhY
	 i6WsMpib+fwIO0XAG4oPCnzUfVqao5iRiWBKyPeTi6fDio8DH4T7IrZwZkG9C3KNpt12C
	 Wwn1R/bwX4e7e8zGie4CHFbgnlhW3vFnQ4/QLqUjGMME6FtFM2eMAyuZ5QwLYKfwyQssB
	 JYEECFWtZSP+gbzUHMgxi6tZ3uuCPfW7OfZr+Y4wo45O/OtLFm5mypHWKeIrpmQ3+Rx/n
	 fz67eoQ82ekKwWlpOECG/XXjcsiaE5kDOX4IFd6ddXc73AXSLIffBZnPDdO3S0cYi7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=YuRIVdCaNUOT1PnPAlHwyWEDn6A83MOnxEhe1UArcLk=;
	b=iA7Zf6esKMHo3MrMWmQyRWstl/lC4r6AJ+9UDT19gV2Ny/kOzE7pvwSUvdnoHaOfE7m7
	 XmdUfZ/SbuPcu1WoPtQrIACF7NQOhecwfhZicwczRAsodpO6uxFdNf7DuXzH9+7qedQ9L
	 nWHRv/Mz7leGQ4rIztQbhvmzqy4+xDX/K8hOkxuM2fZi7wbxxdXyeIJ2drcmoTUpSjC5f
	 Xjv9ROamlr3QZ9SDbLQR0L6rF/u/WLTwRgsTdWhkzdEoLf5p5WpcYvyXT33FS6vEDNprk
	 pbG/RQikJoDMVVXt7XNiez5ZuKR/zXSmL/pZBp+cbLsd1UJl9LPkvDB4AZYk+73HlFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BU3zmhk0;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42328606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42328606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BU3zmhk0
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so2764306f8f.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 03:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544820; x=1799149620; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YuRIVdCaNUOT1PnPAlHwyWEDn6A83MOnxEhe1UArcLk=;
        b=BU3zmhk0xOYnkIeoeO1isjOhKevS9pFyCbKYhsmlugPaCgQP8JpryVgfCTx3Xh3vct
         QcpTFYbBUpxGtSGI3CYBqq+0DsDQOjcuBCw0dEvPDUT7lR0qPfgf0NntWzWvgT7aEO+V
         JRB84qOWvaQMR1SJlvz57mB/4SLilQaqfniL0MpuSmYiTnuyhxztxRbtxnYAPdoIlo89
         Me/IlPyAsvbZY9fUVCuni8YCz2M2t9LTruYr48zu0Puam2IdaTHSb+QLQscMCSMxFJWd
         SkUY4aTTnB9ZI4pB60D3+ASK1Gi1XGfR1p/BQ3xk8CT+dXQ0SpFPG6PSimi7h9LU3DFh
         wxxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544820; x=1799149620;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YuRIVdCaNUOT1PnPAlHwyWEDn6A83MOnxEhe1UArcLk=;
        b=dZarEyBL4w/M8tEcmlS9hF9wF1HhD1gJ8RUi5eAddbiGKgxjvcR7quPKXob8w2Vj/S
         vnu3BkWBfLSCq5O+4vrD/h+6msvSQPHXWOgBt3uuzBnfh8HoOfBXDvEwDPdCBsyH6jwm
         miK5aD84wz+Dxn6SCCgRV04trCvBX1wU+h7ovMMrPNk2MAt/pmLT/aMZCwlprU8Hio2r
         Po/v+xRgMhMcKCfOxV6l4OHPK6NsNrVViRq9XpTXes4Cf2KLFPncq3HCaPiUcSp8Rvp4
         g5eC5sLpmlME7AQHyf1uLvRmmIXyy+JOQHTmLD1X8wNQ6z3/Ay3KefOyn657QbpJmW1j
         MOSw==
X-Forwarded-Encrypted: i=1; AL+hErGYtiZgvLJgSR0Ku/ifFAepSsvaCdxTOSnCf2cMpRL16ii2yVDhwSHQQXUdk9UfcV7Pps5PnEKT1xT/@vger.kernel.org
X-Gm-Message-State: AB4q+uF6bvStc11e5OVD6XUEjr7DbzBjKvEXlC/DjaQ/I8nRCoGvU/ak
	atv97rO4+yZfgAb9RBB2vWqkIEZBzd2gpU9ONIsH96y4Q1dLLLZ1Vt7SCzoUFe1IC0A=
X-Gm-Gg: AZFdTZe1Dm5BfVMqRDuPtjBYnFad3XMvz8rFEXPIh5CFHnZSe30Nl2/ne8EzGyGFZ0v
	DLV5pK8sy6Ugu59aQ7COyF4cz5wRy5EgVYn/Q3XvKYsKA1OVoScVjpWAt4K2x43sIDv1fJnks2q
	+RbL5wWzuonGTEXz8k26YeBphUkPswvzXnEXjbLdKwLFRYCTDhXiOZhzoQiBdtJh11qkEee9/M5
	tjaYv7TrbCdPRf64OSgyITR4CmOXzzd5KwuKqadKyiBhVwEfaeUGKOYR9cwhxm+MQVzpJZMEC6+
	0vz8lQrhbkHrK2TeeN2ke1hCRaIEqXV+f5z/SZ5gnMAYDGi12PqL/RLkK19tDR0vfvlGhDjvw3S
	9n7bZUTAbpNoN11xo1h7JBJBVlhSxaGGO82AFC9Xy4PIofG+UTVufLFFIoSS61sThlGLRSUnRbL
	rnYCAeVaHxwkUMTCulgioXpKSZfX0jeo/FCRgsGYKS/jC03LFbn8vpCxayRQOxJ0gxKMhYoTnbQ
	BtlyUmwMDiWJexIgzBFA0ppN4dhqs0R+FE+iRaYgUYvvowMor+IYjmlCONGLEOmcoHXS/qoGuAR
	M3z3oZRd5udBWZ5C6AdLRidH7wdxzYQWszMNHy1Bq1qjo2v9qWLezesH+8Y9BA2uvDpE9HVfW2e
	x1zNrSg4HH7GteFRZVaqa+X08q4RB12pyS6lu86pQSHhoRJ56xVb18ZeJ+g==
X-Received: by 2002:a5d:59c1:0:b0:4ef:d91d:1d15 with SMTP id ffacd0b85a97d-4f00e1e5a49mr33898765f8f.55.1798544819683;
        Tue, 29 Dec 2026 03:46:59 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:46:59 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH 0/4] Add Amlogic S7 TODDR and SPDIF output support
Date: Tue, 29 Dec 2026 12:46:48 +0100
Message-Id: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBA0avIrB0wUYz2KtJFTKbtFGokY4og3
 t2oy7f4fwOhyCTwKDaI9GfhMGWosgD3sdObkH026Eq3SqsO0yxLJPtDMWiT54BWgkNqnDdt3Zu
 q6yHHc6QXr9d4eN6WNH7JLecN9v0A9KISgXoAAAA=
X-Change-ID: 20261218-upstream-s7-audio-asoc-e4cd76397089
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

This series adds the Amlogic S7 (S905Y5, S805X3) variants of the audio
capture FIFO (TODDR) and of the SPDIF output.

Both blocks moved fields compared to the SM1 and AXG ones: the TODDR
input select, and the SPDIF output channel mask and FRDDR select. With
the existing compatibles, S7 captures only from TDMIN A, its SPDIF
output is silent, and the SPDIF gain switch stalls playback.

---
Carlo Caione (4):
      ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
      ASoC: meson: axg-toddr: Add S7 support
      ASoC: dt-bindings: amlogic,axg-spdifout: Add S7 SPDIF output
      ASoC: meson: axg-spdifout: Add S7 support

 .../bindings/sound/amlogic,axg-fifo.yaml           |  2 +
 .../bindings/sound/amlogic,axg-spdifout.yaml       |  5 +-
 sound/soc/meson/axg-spdifout.c                     | 82 +++++++++++++++++++---
 sound/soc/meson/axg-toddr.c                        | 56 +++++++++++++++
 4 files changed, 135 insertions(+), 10 deletions(-)
---
base-commit: 1d4e200cbed2c6dfd0a2e1359cb5daeff34c9c64
change-id: 20261218-upstream-s7-audio-asoc-e4cd76397089

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>

