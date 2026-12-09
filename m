Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830367;
	b=5clqaOgzKaj7Esi67NzCQ6r/y8le8yW9oWL6gIWYitdzTKl+/75FEN9horxguA+YmLzN
	 hERdBxpG68xjSnRh7tuEbiOxq0pVuCIl2jcBgmoq59XGzwsX+oDitLXFzZRTPs9bPT6lu
	 Okfl40ipCvlFTLHQlHEwCjANrMX3Gy24d3zG7ONV34vtGJWEzla6nW+S1njba9Apim3OV
	 MvGi9WYlaiyI7zEN0TQsBRqlmBSg1vvjzRCm8ZAIUFYpJFHrp5nmmtU7+RoexPd6Z6Pvf
	 SYJamIOLUxMQ2Y99VD870FxO535e+5NNl7vMbHarwJ1NMWOrZgIXjQyHkjtN8LRowhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xgHFwSgDf0BJVicirfEGbivLBac3OIc8NTnnTk7zocE=;
	b=nU2Dl8ZTheGHEC1m3M0LfpLnZ2D1zBKDBp9Ef4M19ZTHoBnRqcGE6IwyzMyh+NQ94Vf1
	 IcW6xxe5TIpzp/G44wTVZaZvi89PBgoCzYXFQTxPbbH3JtMkIvgHuMho3v1Ib00OwPXhA
	 qWQSvkopD14T6kGtyUMmkukZCte3EjRwV5Ur0p3lxGtBYhc3t4UNzOSWiS1JhUh43P3nz
	 74twB7FL0rO7dq57tzDcHqyYSkEk8AkGPF1MhNwjyja43+Ew3Nx/jdGr6c7IJP20ygnNj
	 smRJpVkfFC61rSVguekhFPIVR5i3pSeYhfmKPCPiYpYNzWr0g9B5ZYsJ9k4OXtdqeeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="EGU/Zx3r";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDD1606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDD1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EGU/Zx3r
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1151109f8f.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796830365; x=1797435165; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xgHFwSgDf0BJVicirfEGbivLBac3OIc8NTnnTk7zocE=;
        b=EGU/Zx3rq/OFQO1VRKmu/vW8lyihi0CkcmTgSehebl3sNeG3yAZ0XhQj0FI+rNZVFH
         MPX4WZZwfJ3xLvx0XckYp1M1S4vQd0zRE04kvH1N+ojskVcd8Xboe3izKA3ITSjE5MS3
         XPMjcKihJG7rpCywWw4naD73zpHUrErjrsrHUp5/SNZk+MwmCQfXp3ghotwsHLzod4ye
         LtT013cVMEbsKGNVVmMAl3DlTIU2/FxT0wOQbbm/dG27+5jKKzuQ2/N53oyF8FW8cc8K
         YpT2NV6nccrFemQTYpWchlC/xWJDunC0vqkpKOauUHnEF/36nWpEi1A8DK09isM2wsst
         Hmfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830365; x=1797435165;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xgHFwSgDf0BJVicirfEGbivLBac3OIc8NTnnTk7zocE=;
        b=PF8EIKZfvtpCRDG8qy/PJo1cqdqGZa7jZukoUoiwykU/gaehiVyXqWqhmL7xxGNWCk
         F5fSUQO8InBW14zjhdn88Apg6mS10rqEF4YEymnJsiwn/P12jsYCZ12bIJaRlF2sQxbb
         ggsMrKRJrzpMZ+e625S4OF5Ln0av3KmqKkAlIq4YWj7vTlzVcCXPDPZho0Cao8KNRGtZ
         lsdWtnRmK5WUmezDucID7YXzLr1FKfBHZlGGEna1kVsV/fC44oqB3ZvFuy0/ATFzqGU4
         E062xrjXMpHmLNASQ3Al4dw9zfNzrz/UyOX38Fi31VSnota6Y7TSyvZ3fwLgH+1M6o7y
         0gEg==
X-Forwarded-Encrypted: i=1; AL+hErEi/C0d/NIFqjBEwdycYP2l/bZPg9dGKXgw6dQUKBp1mpy3J2G79Parv28fCn1bpGsOM58IbsnqyOLR@vger.kernel.org
X-Gm-Message-State: AB4q+uHY0701slY+UPKIcVoLEeBMrIxZWJKNrOlCAdPGGOLYxdaiVOtQ
	pT7GGTZD5ciWchTqLT01ngJBPqzzatDh7uaZyBdEJdXemhNnO3ieM9ZpgNTc/ySq7dfOyAriiLN
	RPGmy
X-Gm-Gg: AZFdTZe2d1sRBdt1ariTKVzFdFKlW01ba3WdIbD7C8zEOvjIGI/MKxw15mXqfk1C7gJ
	8mwqrauItq5ZXYpfNn2Jq0TkeujNHR+pprmxgkZQoH9DUvl5P8oM1LpU+prr0UqXVruCD63hAQY
	pKF9TbeMjvmcH60HxkhqcWpSJnex7uzuxuhPybqfLYNt4i2SlkAzjmQ7+/9uv8Sne6+o8staMYl
	V6uUJJgFkDlEhwgTcqs2C94zeo5rpBDJeuZhSoq2xzFXu5LsDqI3NBka0w6ahtAMBi4zO3r9565
	Esw5NR5uj0o7dRAicge3IS/14A9fib8RKxctwMI+DtfdpbZrXkuo1vCge9QmL5+ftFXwsRjeWtd
	nZ905pJ0nJiupLs49eQo3tKFeCzcNGYo6c8yHAnYZ0wikzNu+38KiT4wXXXjCZsliqEsd+ild8O
	byHyVAAL0krmn7IIQ+u97HonHsXxKhw6X3xzkekRZeNYTSyY8skfJUkFDaUTgqZEsThkym/gDvb
	ySddSRtcdQAFBDfwGeDpzkN8I7ujbt9FNnn5gZefREcsW1wU3g4BQd+XJVWKIMPKJe8B9j99bOx
	icLl3qKaGyHl4KoNHy0x++8LzAkQ6PROzVwkzWW9NRVqM49A5zA=
X-Received: by 2002:a5d:6f1b:0:b0:4a7:9630:7b57 with SMTP id ffacd0b85a97d-4e04a0801f5mr5851247f8f.44.1796830365166;
        Wed, 09 Dec 2026 07:32:45 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm7294179f8f.2.2026.12.09.07.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:32:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v4 0/2] arm64: qcom: enable SM8650 audio without ADSP
 firmware
Date: Wed, 09 Dec 2026 16:32:41 +0100
Message-Id: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAJl0GWsC/33OQW7DIBAF0KtErEMFA7ZJVr1HlcVkAslUrrHAQ
 Yks3704XbRV1Sy/9Of9mUX2iX0W+80ski+cOQ412O1G0AWHs5d8qlmAglZrbeQURyaZP1zbKOl
 7kCMPNKVeUksYLJiOsBP1fEw+8O1Bvx2+cr4e3z1Nq7c2LpynmO6P7aLX3pOZoqWSjXYmtIjHX
 aDXngdM8SWms1j9Aj8EsP8/WqBK4aQacqZzqNwfyXxLoNwTyVTJW4eAHZKz+EtaluUTYoq/D18
 BAAA=
X-Change-ID: 20261113-topic-sm8650-el2-pinctrl-c6caf4237ca7
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2293;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=685GbcOYYtjgohMlZHWgQxwDOkfxTvOtFALPdflkf6o=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGXSbjNeL7XilBQpygiXN2SKir6qJPuDexdWOajcF
 OzIz4jiJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxl0mwAKCRB33NvayMhJ0auFEA
 Clbb5fZ18zFEZ/ALwjoR7NIHoWsdz56d2NkZl53SXPg3w3Z2vs7nD0ebE2mOjwCSwCtVUNKl7QYv2r
 Vc/L/u/BQv7skOZBogUnJOs6RGOste+GCRqg8OtbmtNxaSPuPC0Pwy+3T9T04SrU3odeZNLdawX5pL
 qEjbIJy3EM/5LufmiAaArw3pg49ZNFdQ5wZFPQQ5atturw8/2vU25sti0DxlsegWXI2AtlSkd/w5AH
 HbxS73O0G2uatHcT7TKnppu7LvAVX6lXE+8LxIqAmzfaCLyD1lZxs1Po+apBbpzr7xa8Baa/AORP1g
 1nnauy/rErN/iz8ORnPhDtKwTfw9FtckfpHpEGTy6AX/cwR6QhJrcKY4r+lLqtf1uQJ3Bdund8qxzv
 Ux8cujBjxbqA4K0+4P2loJYw42dOGfYjSNCqxTy5m0+zSZAP7yiDo+2eqXy80xvgZtYkO1VI/AnmyS
 4/yOeCQ715/dywZ4+rHh6tGDgBbTlfisW5SB5b+ye9BNTC+G4diWjo2tN1I+m82VVAFEhmHH+IVy8B
 AXrcwVZ4bSkQ8lCZQ7j/3+oupyOj2lMBdiBgzmpIJFv27DMfZQqx++28aGuANsIeSNkJxix11n3kX3
 PyC0jinxB0P4pTWqGildFj+MNnNOkVU/J7S5vqfnim1aK+vWo7gE7DKBQQYQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

This patchset is part of a serie adding the necessary plumbing to
drive the SM8650 audio interfaces directly from Linux.
This is required for boards like the Valve Deckard that boot Linux at EL2
without the ADSP audio firmware, meaning the audio interfaces must be driven
directly by the application processor through lpass-cpu.

This patchset is forked from the monoliothic v1 at [1].

Without the ADSP firmware, the resources available to power
the pinctrl differs, and the LPI pinctrl power is controlled
with power domains instead of DSP clocks.

[1] https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v4:
- Drop pd_link from context since it uses devm to unregister
- Fix typo in patch1 subject
- Link to v3: https://patch.msgid.link/20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org

Changes in v3:
- Fix bindings according to review
- Link to v2: https://patch.msgid.link/20261124-topic-sm8650-el2-pinctrl-v2-0-fd05c8378a08@linaro.org

Changes in v2:
- Simplified bindings change
- Driver update to use all power domains
- Link to v1: https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

To: Bjorn Andersson <andersson@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Linus Walleij <linusw@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Neil Armstrong (2):
      dt-bindings: pinctrl: qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domains when ADSP is not used
      pinctrl: qcom: lpass-lpi: attach all the power domains

 .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     | 42 +++++++++++++++++++++-
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           | 10 ++++++
 2 files changed, 51 insertions(+), 1 deletion(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20261113-topic-sm8650-el2-pinctrl-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

