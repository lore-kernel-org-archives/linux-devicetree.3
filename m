Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911219;
	b=Wt3P6BvQjWKJbPpXgu4fgm8FG4nP13XsouKxTeU2ni8U8u3WOS0/Dx6dUz+7/AsDCgpu
	 OckDqauAPA87qhg1tpkK96MB9vKMIwUQJ0a6lTxW54c7GWjNz62ai0FXky1ZPxLa6JMgM
	 OSXlGtiv5PXdkdoFxssn5V4WBqi8n8uFpq3gMvawa/9nNyADk4/WS8JR1IXbyd3RCpcrP
	 AMr7RCP41xOEf/XZwEE3KcntRsxBGof4PPM4+ImDsUaXHfpt5Oep1+gKAbPuToReKyA2r
	 10Otp6Bj+nlJEw9jVtsTZJIFsw2WdU7EN/Afbe3f56LPoMpQl0MsYA4+p+pycZEAl/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=seoPJrdmjSMc+CfNF8AsQEV1gbbSb49v1jbvt6ZOiUc=;
	b=gJYSgd89zoEuoiHmnbkMW3dZSy8d55Nc4/yPh+wWsBAj79FbtZZ6Zk4CMK84n7kIjH4R
	 HnEMeHzwmdLXuN1aNgXgZYaFUjCGwOr6vF4zUHQP+NyyqYJES5/hPfe1BwWeN0NbSE0oa
	 2i+fSQ2SZJ/Xy0x/fy4r5e0Kqo8INUXXY98d463nlmtvR9m6SrSYrBsNl8yYIxiG3BsM8
	 Jk5qp4Qby9pVV2DfPqd/AaterVccW/YG1N+7zfBaZ8L8t0pI17KWvQwk1kanc2Zov115s
	 9xzu7VGgGLFUhQfxoJH4R4tA5V19O+UUbcSm94RnPtBmGMVUrLub/xsnWKMJ6WXHuBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTJB6XFO;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A35E606A323
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 00:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A35E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTJB6XFO
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo116371f8f.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 16:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911218; x=1796516018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=seoPJrdmjSMc+CfNF8AsQEV1gbbSb49v1jbvt6ZOiUc=;
        b=dTJB6XFO9/jNnalfurJWfbtKeJaOZ6/4S1VfrWys9E0vHKCu7sIeYhulff7q8zaGOx
         W9Wmm3MPA/7YtPyLDpBuw5jCT8oYdFEILlP6w2zDfVpOJ4n5gcp641OZ8c4x4lXuONVh
         IIWE+KKxAXr3wMrb2eb1NfhIsRsBxgngVMr6gLLCi8T2uicdpY0KZq1lmZdgVPnoWUFy
         AMjbdvRAvhlpUV88PnFI9yZgQu8REHHppswZNBV5crv4R5+DAVY+855XWhtzXMCM8Mzw
         oGwut4QKo5oMHIgEl5Rm2Uo/+wFwd3ZnsGHaXUZw0VuTCgYGcMsdcfqynddUZICNUeyD
         nMMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911218; x=1796516018;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seoPJrdmjSMc+CfNF8AsQEV1gbbSb49v1jbvt6ZOiUc=;
        b=vCMhqcFdFnREMXQi4Z066if+eKvODekO0rbRPj9+IrTtfu0Bf7koojAu9ybKI/yTBY
         bllZ0LBqDFt3t93ItJE22Kvjlp6UDJf3TNHoT0cKx0h3rQ2TiNURhDbBTlW9jplJPPCz
         RNBKYKXPog43JfHPYeSIJQuh2kaUVzETYFGYnRcxyE5LdC/3s5DjMjYCzwUpE941qj9k
         WYHMICnHpw3xIIpmkLW90hFsnaoCH23C2zsJ2S/Xq2/baEBnTEy4yCCi7zl7GNn1WCpW
         aWaQ1bYG3xnNF7Q9haZN6CccjEBgGpfmTJKX8TDNi20yivW4Ft0xlJ7x4nVQznBa+QeR
         KP/w==
X-Forwarded-Encrypted: i=1; AL+hErHwvdsNx/sSqwRn/tYrd+yM+TVJpndtKssRZXrk0h4ZcVqVJzccNBEVQwyqBVQHbM8kaRGui+TE+LNh@vger.kernel.org
X-Gm-Message-State: APuU4Z+F639s/48LSU3YyNcTKqG0M7TPfm4Vpm4FbEO5VYh0olAdGT75
	cYh9zLoS2GvZx4EuodcinBSIcWvo3g6c6UP4MPQckkRqVcH6wDW1ip2f
X-Gm-Gg: AZFdTZfKW5zlmIkJ3PEB/yL3EzMK0JYn4IL3jHPd+JsVNSdMCRO+OI1polIDB0MOprl
	atJayOeh/ex63I732PwVjnH2oLbFUO4/7hjqwCj4fiCFk73ooBAUTWe2jGmn2Chmf2TmG50nG7T
	CJz29KYvyBqMdkUjiaVUnpElfKqSvRrVjzc2OcAHkY671ehQ4qkucQgrpZ71BbK/us2lqSzmSxD
	CYS15DLvQ4gCyJmWeJJ3pYPCli79U+pcTx46ONAskh5fWXQXuY3M8LpweYF+SOgBCK+MRdN6lm0
	ZkkBq+hF8IaF81k2smAC6ydxJXNi4Zv4xB4ULzeGhYB5H7jQtH9VmvfeHyLBUuCkRtvagl+zJZI
	B+tefEysDduRN1pCXKNjq9wCnO4/yfwZ9I8Y6w1EBo8WGPk7XM7mGLnV4yt1cINMSp58bS5Ufeu
	4LkMfWj5RAyEbi+voL9VRZ+V15GrStjOTebcGxo4eQIlZcTZB5s8KIB61wNe1yRnlObDK5J4jO7
	h96zIY2ivD+tqloCHFbY0daef+4TbQEsTMKgJUsQZ7pLY+qh74LwKaTpTrfn/H5CM7F9aOVNuXF
	6hIhSC7qgEt50FVQTjdzLF6Gvdz/FKuHjY3KIeNLpZaE3Ev6lwFSeqzAPRN36pIr6pPRtI6TifQ
	=
X-Received: by 2002:a05:6000:40ce:b0:488:8347:a110 with SMTP id ffacd0b85a97d-4abafd02fa0mr61109352f8f.7.1795911217641;
        Sat, 28 Nov 2026 16:13:37 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm57854451f8f.8.2026.11.28.16.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:13:37 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 0/3] arm64: dts: qcom: Samsung Galaxy A3 (2015) fixes and SM-A300F support
Date: Sun, 29 Nov 2026 03:13:31 +0300
Message-ID: <20261129001334.988276-1-vlwwwwww@gmail.com>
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

This series enables MICBIAS1 external bypass-capacitor mode on the
Samsung Galaxy A3 (2015) devicetree and adds dedicated DT support for
the SM-A300F (a3lte) variant:

- Patch 1 enables qcom,micbias1-ext-cap on &pm8916_codec in
  msm8916-samsung-a3u-eur.dts to eliminate microphone noise on
  AMIC1/AMIC3.
- Patch 2 documents the "samsung,a3lte" compatible (with
  "samsung,a3u-eur" fallback) in Documentation/devicetree/bindings/arm/qcom.yaml.
- Patch 3 adds msm8916-samsung-a3lte.dts for SM-A300F with its smaller
  mpss_mem reservation (0x5100000 vs 0x5400000 on SM-A300FU).

Validated with dt-doc-validate and dt-validate (0 warnings) and tested
on Samsung Galaxy A3 (SM-A300F).

Vladimir Bely (3):
  arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for
    MICBIAS1
  dt-bindings: arm: qcom: Document Samsung Galaxy A3 (SM-A300F)
  arm64: dts: qcom: Add Samsung Galaxy A3 (SM-A300F)

 Documentation/devicetree/bindings/arm/qcom.yaml   |  5 +++++
 arch/arm64/boot/dts/qcom/Makefile                 |  1 +
 .../arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts | 15 +++++++++++++++
 .../boot/dts/qcom/msm8916-samsung-a3u-eur.dts     |  4 ++++
 4 files changed, 25 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts


base-commit: dde0308a2f8867806a444df1fdd7e685b1c56d5b
-- 
2.43.0

