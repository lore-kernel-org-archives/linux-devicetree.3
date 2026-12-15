Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330977;
	b=e/F98LW2QEQSj91/jgZLWMAgXnQRomXWOIR4DweY1GdCv50cP0q2TX4DHJOvTm0iacLq
	 ARSF+MZjDTZhVoHOu+gvMPDji2X4HWfF3j3wSaN+ip9Wh0Z/iHh5vOTFdTFq1Y/bYgwbS
	 b8KHp7xolED5VaZ8LKuOQsdeAwTLhZPGLT5j2ITQBhjq29acjb6PNJyWUKroF+fKotOHf
	 xO3lXW6LjI5gWK/tU75ZC4dWw0l+cc9bh6DD7+jYiWS+NCidn/ul/kSD9Mnw6oPaJfr3e
	 lAUbSEnrldcergy8cEJDyMk2bUZjnOyL5zY51ue2JUtMySXAO5BvyrvU6PkNWrPa6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330977;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gO1UMmwalhe0d5H8BFHnZnSCrJBS3E4B8UACK1iFO+I=;
	b=c6YdDmqHKJaIkSDPJl+Ij12VjiZ1fsJQW8Sm+C18x8ml7X9JIV/eOxjn0JSMUGbBqk5a
	 L50n0I3Ip/3JRycuzy7IgbkVr2M7YGzGkmYOkwzzRbssO+YiOkgPjDjVScqkopsIz06YZ
	 CTomkiLDXWVNz2x+sNAxCPHJBLKgLh8Mg6nimUtWyPtp/83hyAfV4jg/JnSyt2ogzXsU0
	 vkBOodAJQ5zYLp2RruacVcqW8ZrjjRWWAokOmsDS3cFwivEtwggUy/GP4Um9P3x4+dzhx
	 UKxndfWyxOeP+WUJzW5b8sahMhbYyt9ueE4I1dZoYTMlSBOh5NuBqux9P4ULXMnsrwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845CC606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 845CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4e8cea62795so288440f8f.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:36:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330975; x=1797935775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gO1UMmwalhe0d5H8BFHnZnSCrJBS3E4B8UACK1iFO+I=;
        b=OJO5olpJ6bV0XzyLOvngH3Q0m+Yg8+cKhrJa0jiWm3AiztlZC22OJZPhA0yPbnAMXL
         Pfd+IXLcPQ31F+zkfghzqPi7dJgHfpZJgGFLi1WZSWr4Tdxgssdp6RiSodIRYr1Y/AY1
         690owQ9jZj3Jq+7RRpna+vcvJhQ4UGlSX6L089t8GzrznjeLm7mWih9y7pZH7QH3XbIW
         ySn5KCYBHzODZDe86CZCj6PazswVyUbgjOiDesKANWu67zCr6Pvkv2vW26gExOuQCDyz
         MLmWYpDpi5Agyb8iaTh/WIELW/E5qF8Gt+FXkHPpY4Q8TeOYzQqrEpaonTYOoxG5IQMR
         2ikg==
X-Forwarded-Encrypted: i=1; AL+hErGIt433NXMy5RpOtNbmcqtUIQC6X3M2eu5WO6ZfImOaUXq8vwqvfCCsmqBX+FMvZMZJYJhkpy+4xCua@vger.kernel.org
X-Gm-Message-State: AB4q+uEBgxOtSrCdEgZrcvQEJfDTiyEeWJ5HgVbzI7Abmr6nGaXMBeub
	psWHAIcjq7v3sDugN2S7sOWI4gtdmi3CE1T54DyvjBnV5J3wCA3sXiWW
X-Gm-Gg: AZFdTZfnlz4YReLmOdzYTtXzz0js5m2XhIQxt1Fc+0zhL10e4zDyU9OtRNSBn7LW8jd
	Td8OuIeo9hc4UcnShUXEWnjRkaclYGDabSHRcHO8j+VaNMizXBLyyFtcUwcuiiJpspKpuF7JnhZ
	hOqMtrc/rqs4CdtTgfDCBB7x+j+iB2L1fYedc/1JrAc/K+ojlmH0Nsf0CxswUihdSrVo/hGThwx
	GoYeI8mRKYtDxYguwUT8rVd6HVU93Ap1+blxNqlybnP2MkYmNpoZFckkNXNEKZ6RWsjhOyBqd+r
	f04OINdkqx2qrdTGXa5GTXIDnzo7DjjZLmOiqxLOWzetLHZQrVhAWSo7pPkBUWxykeV9YRLRDQL
	v4a3a4PTud7i7EWZF6Dl22Yo0IMbezyO1Nhxg+9WPxs0v0q4bCjY58Oe86dkR2TVSyFvOcE2EWJ
	MOXLxV0WTCHdSwUAICa5lMUisKpr34/6TaWdL5loxMDzWMe9j660yDDJ2rx+ON3qYES7U/B+i22
	wCc6tSjtWw/8Pm6P/eUB9mj+FI/EHbYRmcT0HNJdzpuaVZLkec+f9HGTcaPCUbawUpBORiHZ/kc
	2JLKmpwaekCuTn/6mZF2xarGtp0gbzWE8gbqdoHdQXfwk6TGdeuhj1+E4814eTxeclBxAPWYxgp
	3CqructMrmrewOnq76OwfgpL3
X-Received: by 2002:a5d:6f11:0:b0:4e4:634a:d33e with SMTP id ffacd0b85a97d-4e90bad0f1fmr3476226f8f.19.1797330974612;
        Tue, 15 Dec 2026 02:36:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:14 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 0/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Tue, 15 Dec 2026 10:36:08 +0000
Message-ID: <20261215103611.49320-1-tanure@linux.com>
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

The Amlogic T7 has a Mali-G52 GPU, like the G12A. Panfrost runs it
with the G12A power-up sequence, so the T7 compatible falls back to
the G12A one, and no driver change is needed.

These patches were also part of the T7 display RFC [1]. They do not
depend on the display patches, so they are sent alone. Since the RFC,
the &mali node of the VIM4 is in alphabetical order.

Tested on a Khadas VIM4 on next-20261211, with the display RFC on top
and the PWM clock fix [2], as the GPU supply is a PWM regulator. A
Plasma desktop runs on Panfrost: no GPU fault over six display
manager restarts, and devfreq switches between 250 and 800 MHz.

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/
[2] https://lore.kernel.org/all/20261202115324.269132-1-tanure@linux.com/

Lucas Tanure (3):
  dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
  arm64: dts: amlogic: t7: add the Mali GPU
  arm64: dts: amlogic: t7: khadas-vim4: enable the GPU

 .../bindings/gpu/arm,mali-bifrost.yaml        |  4 ++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  5 ++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   | 64 +++++++++++++++++++
 3 files changed, 73 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

