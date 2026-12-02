Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205141;
	b=RxhjqgV60V/xm47CSVkTkMH6SRmmRwiY29GGBXNuMc18VD/ZDO+CQGFmbde2uq3XJhd/
	 B0Vnvi/8hCOGQBW8e6FGrPSz7ZO9aFuXFt6SMVvKIc4LepU5aeWTY2ZCVFwOWIAErf6Lp
	 pWoNiQtA6t4VmuZudrGgbILSGgBcXTIweogUFsL44hzNP4OzH+E7Y+jq3+jHdUxNRYYqm
	 UauKMdyR/POmDomTnraYRJocHYZLawiGq4lIF7RLYL/NBFTWXgC2OdFUnQavbkosXjUaq
	 AO+eMwSdBnd5D6M5lY/eAxXsMWFY3Ma3uDWh7cvI3bgBh+titi0OEOX67MzIP+cl11Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4QKrJ4JikA7p1VjHSNMrto4qR7v3j0QN+LBcM/hV0BA=;
	b=hf0jJeWzOgHW0/M82RDBgM/nAb7fTdSHH9jW48B3CFk2bIcAMLvg0CZM6aKKv7cBLGoH
	 7C2aqLBaVRpMemi5bY2VfVMvKLJMuAi17h3psumElmQ1rX9E1H7rFxNUs8KTCMGQDhGSz
	 N9BkheQtvt/2gbRXJtZvgfWuZBb1Jv8ox2HoBJuOoOUD7pEdpX5zYB19k1mlbA2+yMNvf
	 VV0ImKDvFUuNDb7SeV6aAkFRdt/lUAc/JSV0Ipr2doZb4AeW+oZWVS8gqyd8veltwHDUz
	 pX7bq8sadGhhQGRPYpm7igR5Y6twTcDUQWmrAzi8jKiFjvLJaQf3GgGKP6BRFJ82fEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oYj9Y3IH;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CD4606A33D
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27CD4606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oYj9Y3IH
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso157009145e9.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796205139; x=1796809939; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4QKrJ4JikA7p1VjHSNMrto4qR7v3j0QN+LBcM/hV0BA=;
        b=oYj9Y3IH9VEvxzS5SNOyBzgeC3YE6Yn0TQd0rr2X0WkW99T64hcAThxocNYW0XWYV4
         XONT3F/tGhoo+WHEqH23GSumJJ8cTLLUI22ujdnJOJUhmagX+gcz2AsL8FNvLnxL24Ar
         5b3VKToR7/xILdlJAFFGMfYLSQfOyk0imgeq22OaGVxp80rZW7PjvXaLT9ZbkCl1ueu/
         INX03Gj7nZrIVaZrNuC94opjKyXzCzyWBmec3u9pHInfiBfI/9/KgbzuVnqFfDH27lRw
         LE/wkm5fKIIA4ZpwzqYciUwJ65sOYr1/Qw/ROSHojwgWuSbYBnaAbEJrunUyfydw0W+q
         afZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205139; x=1796809939;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4QKrJ4JikA7p1VjHSNMrto4qR7v3j0QN+LBcM/hV0BA=;
        b=Mqm5PibUlJYuGKRieNiGH2Ts1eGs3uH0umgCAMtE8q0tIe+3pqn9LNuwH4MVQoCEmu
         XvYiJfymJjdM+kQ98lq6jRB7UHA1FlVIqrf6lMHz9hGfR6pFl5t3pI3oy4g/FKz/x/UM
         x6VUt5yewxHamNitKvvOs3x/8f24tSyBkXaAQe07lAvYOQCvVqt/qKpUwjTtUkQWAX6P
         EaTdcun5ZGrU2AxenKSvMatTU6/Mo8BP1CE95UFLpxFZCksEnuxA0gq4nncruz+xtA4b
         eGIgSf22LMCg2gteN8zLyHZjf7HInT3MGfW2c7OmWOO0V5/F3VmVfbZ4ivURjyfYVl52
         /Aow==
X-Forwarded-Encrypted: i=1; AL+hErHAdCgGJ3OZqWqBEb9yBVNfsU/CCIiE2YJeduw8GYrMvhBuxXP2oziO10vBt1sExa8Juc7OCiDThVys@vger.kernel.org
X-Gm-Message-State: APuU4Z+lMZwmAtbcSYrgnTpE39ErVNTEdWBnu1AN437gch/ZwDdhxZ7Y
	xNM8IHcOhsYxQ2NMBSHUbjhiL5XQQAwKhOJYWCRY4Q1/4cu2xpXCVZSZYvu/HdfEcfY=
X-Gm-Gg: AZFdTZdAY8tRzqhhfuUR3tBHgZllabnCGcFfz327SmJ3gTZOcwJBXo6nZrPYlgVT2I+
	uSGSwmB0c8gty5t3BMTleskew2qDreiDrHBQE7Iq9+dtw9yq7HEHfWnkZJEV0PlVhDr2G0m9oFu
	wGSXjiVC6OhtyCzIj+gEKToXrwA4Xk6veFbK1W9RujSS6T/ofXGRMPRadN9XffZN6Jezmg8p1Ln
	uw0W8ica9Tx87sWtVPSnPRqNmmgTeQy/+qQBQB58roHJqC8oDuzpLFGj6XPRxEYrh8fcA5BIbtz
	ot36n5Qn/ZQrWywdEshL15QhXmngkK7Br/WjcrjHm/PMk1JXXV3ONxCICs4h+ABVzG4OxFhMsuc
	eJXe0WBvy7tFFxS5B8FpMEgS30wro9JCu9xVBHxZ9SafaT/cL2uJEf291NANP/m0VaDcL2upfww
	Wkm/j83EvOPIfgdSW2MstxWqjL/6owmmWvNi/Jio+5sTYkdeTyNl72+j8tnHm7MbUiRdY3Nq2hq
	1a7z19+dCVSL9lHhbjPsI9rWKZXvJoEIW71qChHv9rASJq5mDtf9WiVfroG+iJUnwAAilf/N0h9
	Eo7G4kL1F/ctJSJykcx07BEVgpt86QBHup89ig9/2U5RJ6l/Ig==
X-Received: by 2002:a05:600c:6219:b0:4a1:d087:f6ab with SMTP id 5b1f17b1804b1-4bb8880badfmr770794335e9.18.1796205139407;
        Wed, 02 Dec 2026 01:52:19 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1201505885e9.3.2026.12.02.01.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:52:19 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH 0/2] media: iris: add firmware loading from EL2
Date: Wed, 02 Dec 2026 10:52:14 +0100
Message-Id: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAE/qD2sC/3WQ22rDMBBEf8XouRt0sSXLlNL/KMHI0jrd4lss2
 xRC/r2yE/rUviwM7J6dmRuLOBNGVmU3NuNGkcYhCfGSMf/phgsChaSZ5FKLNGAZJ/IQ+1IXHLC
 TQDNFsJgrVI2TCjlLt9OMLX0f3I/zQ8e1+UK/7LDnxozXNT1cHmuscRHBj31PS5UFocrCarRtK
 SVXKre8kVgYg16i03krnZO59juqxxjd4bTKXg+jySm4EGpKtLWe9xwRthI4BMvzUlujGqPexxh
 P19V1+9NTGm//0IR9pEyFhA5hHRoaAmwq8QoZcm2cUJabv3m/NVbZTuOGC9im9emNxs3VB5eGC
 xRFSqytE63w1WbY+X7/AYgx7CWiAQAA
X-Change-ID: 20261202-topic-sm8650-el2-iris-9e43e3ba23e0
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2616;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=iiYzqwOc5iTq0910kxT2FRcipk8Fm/SLUe+7rbrxBX4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrD+pRhzHYXcLXFXAQUDdZwgtpMp632Dv7n5bF9Y63
 tywVTCmJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw/qUQAKCRB33NvayMhJ0bJxD/
 9HEkNCSTcvcNCLVT6VlX/5MouiCjfBve02ItJgecu5OjlhkPvLnl//Az1rcrNLMQiggYCFJ7bTeV/p
 2hmsV8lnVUyxr/QzhiKJHjr18HEo3nV6OF5Xyxg3lS+tLQysUtqmB2FMwDrxIRM92iuyWYWrq93lql
 lRxLhPHbR7rbV+Sd2pZHclinSZiP6QztSYPrIMc0VPUP/Dd3PXCp4CRTGiuOWa97YhNHMKJO8z2vu+
 wiadX4JzZr6Bo0hcorLn/OIsMeN63S3U8FfijbTgWn6+7mllRjZnJ5gnC7hJHWcCbyOgEQVEYiYvKP
 bRCjbtZlO/YtgQ/Af30OoWjuPa0HVFikzgrW8wFADTcbVEn+13O2fz/baRXD8BJT5y2uX4FtkmeD6s
 RgIzSzCdJe0lHutKtBMiGsLwrOssT6ykZdbKgrXTJEd7MK7cygPb2lj6ZsHJaO5g3oZ+av2R+4X+Un
 wBh/iW7vOTo9exIrpXcBKyWsVjHb7KQmSCcTdPIFyNtUeWnAEvslVSlFBe/lyRVfz2Bvw0UKh4F8td
 p7mp24xy/OwB9lDdulLxIRZykwfx7a//NUiVjwRv6DCV/9NQRYQMvIcACf4lBJxtuiL4/CUM8OQwMK
 5foiEPxiY5fHBPcBVfe2WG8rG/IiR80lQakDIMETPxJNhlYtNA8DMu2rdQrA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Depends on:
- https://lore.kernel.org/all/20261120-vpu_iommu_iova_handling-v7-0-25a771235a7f@oss.qualcomm.com/

Which adds proper context-bank support and allow video-firmware subnode,
so adapt the venus-inspired EL2 firmware loading to use the context-bank
infrastructure.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Neil Armstrong (1):
      arm64: dts: qcom: sm8650-valve-deckard: enable iris

Stephan Gerhold (1):
      media: iris: add firmware loading in EL2

 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts |   8 ++
 drivers/media/platform/qcom/iris/iris_core.h      |   2 +
 drivers/media/platform/qcom/iris/iris_firmware.c  | 126 +++++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_firmware.h  |   8 ++
 drivers/media/platform/qcom/iris/iris_probe.c     |  21 +++-
 5 files changed, 162 insertions(+), 3 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-topic-sm8650-el2-iris-9e43e3ba23e0
prerequisite-message-id: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
prerequisite-patch-id: 99bdcac6ebf8b12961e5288bad65e7cd62888f91
prerequisite-patch-id: 5ea5af6f15d0c88dab1b192d74ef4cd938e69227
prerequisite-patch-id: 792dd9c2022019b38a169cb1e6ab84d87316b833
prerequisite-patch-id: cda71b749bf72bc68adae87d8a34bbbb9aecc5f7
prerequisite-message-id: <20261119-iris-handle-unbind-v3-0-52d467a13907@oss.qualcomm.com>
prerequisite-patch-id: ea985fc3b351931adea7940855e5219be3a2bed0
prerequisite-patch-id: 5b6c27159dcaa5c06b59ed92ad39824e002a9f93
prerequisite-patch-id: d9bd004033c1a7b4f02f5fc1390a5e21ee6b38c7
prerequisite-patch-id: a2ea5644cca938dfb766227030f1200fe9e08cdc
prerequisite-change-id: 20260701-vpu_iommu_iova_handling-556e969a1f1c:v7
prerequisite-patch-id: e1330b5a848460d14cd6574877fcf607d269d9a1
prerequisite-patch-id: 20d099e89443a097b9ec5b297f0129d9874ca54b
prerequisite-patch-id: 2a36ab03d78d8e9c19c900e203b05739a9fd1123
prerequisite-patch-id: dfda0feb821780a590738c201122de76d537e599
prerequisite-patch-id: b8676ee747123905b4a1818b6e6c41df0ab2b103
prerequisite-patch-id: 54d5a2f9c8c8e18e9bdf0e60035324c4966182fc
prerequisite-patch-id: e34741f76b6919db19236ead27c966b789736e66
prerequisite-patch-id: 359d24229ad496633892e70b1cf88c2d88dfad24
prerequisite-patch-id: f6d197d4cffc20ab304ee3c206dd8061d37af192
prerequisite-patch-id: 3e5fe6ef2271be5263a4bf7ffbd77b0996037b27
prerequisite-patch-id: e051524017c9f39f8593fb9d2e982e6a4c39fb35
prerequisite-patch-id: 1b4863f7a7f3a8390c825d76805e8e99de97a2a7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

