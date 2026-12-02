Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170829;
	b=3O0pIsvQCRJfBXf1Dr4mOlvG8O+M+VG+dnJCbzbjgijpYBxSCH1LuPwG8Y7YplWuXF7K
	 +nFJ/UZasBPpEio6vXG/yrRUzezBHSBEUjuWzXPs8csSqP+dFBwnUfssFZUjZZ7dpaF4s
	 ot6F5uLg+0VfdtrywUx+bOOHk3telqQOK/RZXbf511IlQ/TPRdGlcm7P+bXU2jzX5Bcsn
	 obH4JQHvXvFi/c1VukbWr1BA5glMZBGzGKMJqMqVUpIT4eqhyR2rzhFRJNWfbKAhA6Yjy
	 FSBYr0BOFKgdT6cLEMGBMFa62OxsrbeOtilvvvF1804MHAycO21SW+4zeQftYBkCwhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6diwxPt/WpiIAVXK9jyHzKkWOK5hCDcregGoPkKQwio=;
	b=fYrNso5vn42fhbQqsSDxSvBpjlcGjy9zwXNaBEMwISlO/y4/g1pXlbMKOU0Chhmu9k9C
	 DtCnNc/PTc1ikNiKyDs5ZWDJD17uWnpWXI/sQY+ZWQkmYqR2Q2MC4/p6Prl6MHD62Tacr
	 NQc4pRYURaYhuHt9J3S/GFILAf7iFmVHIit+YsB88rAg5DOCQq2wWYOP3jIDKcftiWaBI
	 7foQujO4ZDIoGECEH9TjizAweBI7/MnxfKQUm4OSO0muIzV3yfMc3mpHy7M3fspPBbX1x
	 W/LUwiO3qfeGW1+6MHTOhfbwihrvgE7+kE5DnnwGlXkg+RQSsPw8HFZ3+vUvytt0aCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiM94Um8;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB46060A262E
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 00:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB46060A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiM94Um8
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49412eb1474so8345065f8f.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 16:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170827; x=1796775627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6diwxPt/WpiIAVXK9jyHzKkWOK5hCDcregGoPkKQwio=;
        b=XiM94Um8F1NgL4RCX8eA073skpJnpHs916c2a6YQftmRYNWrHVuZT+MX0EM0aA3VZC
         4DUs1xzBmGUMLq80S3l6NNuT9PBuvREqnkSxquwmNGF+8DOqsOIZipGjEE/l1IyGjQMW
         /ibfe//s1ITVRk8fkhX6TPZK1MmiLQrKnESNkmVPkSZ4Ja1XkoQw+pvmNSLnYUZFRJLC
         aCTWTTzrYKAtsaTo1WCFVz9sTQQ9eWJtntdHo1S+RV2SWCAIka2tcfGqZREB85Vy1LJQ
         gOOKz+WyTxt4eyaU97lK5KuLD58GEo101yDUgdhJHlRvCA8XLGdxzXVvCpFsGr2bdeKA
         5ksw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170827; x=1796775627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6diwxPt/WpiIAVXK9jyHzKkWOK5hCDcregGoPkKQwio=;
        b=MrIN/vO09mFWzqvGWGJaOE/cRJkHbSh1Zy9zdVXfYoaN0arivTOx2Z5TP/Z3rP7jzk
         zCxMskG4b7w87Dap9B4G3KV6cS0HERCNwK60e5l7m2o283eNNA8bBvgUt9bLXpj69vvG
         jsn4QRRlpdVa5N5XhOuDYpmgCaIEqwz32q4F+rBm5FL3T/0jj7yrOQJpwiVv6OvVbuef
         3OBoqVdGKYqA9T3x193fIakCnPyGMrGLKpqUklMTVduCGgqsXSi0x9m8P0+vfXDaBqDf
         Q1KWohm+wQXoXEnkxEPsJIcS860XPGuy5+tnqwqQ1ccFX0xYXLuEUnFIfjL4XNChdAGq
         DI2Q==
X-Forwarded-Encrypted: i=1; AL+hErHIuCBjd/G3kDHZ5BY7r8KgDS/rC93+6MI6QOghFNSCzDDdizFH5oDqVwRnVSpxl1/VP3xGq2gfVYOp@vger.kernel.org
X-Gm-Message-State: APuU4Z/TfRVi7sggW4mzksFIjBYds8Gx5d2mEvbBZHZoV0lMkj0Zf5/2
	cQPkW/PRf+vCFO1LmQwiRtCpsTZpPqq/FcKHSAAnq0cvmotmkTPcHcFK
X-Gm-Gg: AZFdTZfr0zte9vdi+v7DHniA/kCMUi22zJ6nrkYTnWHTV0nUZ1OrYAuuw2sC4T+DWLJ
	2Eo8gcGpK+6KM7ejFpvmbsNIuiEJu0oVFFgbMR6j/YeAiU3/O88EYh6lLRDZdb5Ncyl34zO9Sd3
	TMXlKBYX7CFkIpcHUCnw2UhgSCBhkztltiDUUu1hHYWSWaznxumeLSm6IkiJzLBfRlAUxMdgUv6
	quQnYDN3d+hcYYbcovJBjt3BP8jFpFpjLQzUl1jwX85g6lGDeOR6z6ABiKO2n3HU17A3TMtNcEH
	AgrlBf5RHcFzxQcgCcDk0udEO40plbuG0JsZ3fHWpDiSLzl9EmSy4fJPrIVqpHx2yjcCe+L05qV
	j2Cj1AMyEYrzL8xLO2r7P5y5s9pXtA1GmcNoj8JXWH+jnpE46RpEENSO6pFtV+qo5THdZGZuQ51
	KaoO+rwXa5ksUjPJBvWG9THl5CNoYxPoHIMGwt+sieX7M2Hfz1K+OQuzYH1id4DA+SDJ+5wKSd9
	Qul4130tM3C6sBOOJyBVdy1Vn+4k8jdeRZDq/OponHEdCzpUCkFufxDStBAz935ktt7u1AtREyQ
	toVVl3znljAguR6UbRC+b1uf9DwIfIhJTtSbILxM1DHAvahwukNeGcCMWiQNYQo0879QouN9n0w
	=
X-Received: by 2002:a5d:64c4:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4abb5fa17f2mr79774278f8f.40.1796170827142;
        Tue, 01 Dec 2026 16:20:27 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm73933670f8f.44.2026.12.01.16.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:20:25 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Nikita Travkin <nikita@trvn.ru>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for MICBIAS1
Date: Wed,  2 Dec 2026 03:20:23 +0300
Message-ID: <20261202002023.441356-1-vlwwwwww@gmail.com>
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

The Samsung Galaxy A3 (2015) uses an external bypass capacitor on
MICBIAS1 (matching the downstream vendor devicetree). Without
qcom,micbias1-ext-cap, MICBIAS1 noise drowns out AMIC1/AMIC3 capture
(noise floor ~1850 vs ~55 with the property enabled, tested on
SM-A300F).

Enable qcom,micbias1-ext-cap on &pm8916_codec.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Changes in v2:
- Drop patches 2/3 and 3/3 (SM-A300F binding and separate DTB) per
  Nikita Travkin's review -- SM-A300F is hardware-identical to SM-A300FU
  for DT purposes and should reuse msm8916-samsung-a3u-eur.dts.
- Collect Reviewed-by from Konrad Dybcio.

v1: https://lore.kernel.org/linux-arm-msm/20261129001334.988276-1-vlwwwwww@gmail.com/

 arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
index 906d31f1ea..7c889ab7b1 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
@@ -109,6 +109,10 @@ &mdss_dsi0_out {
 	remote-endpoint = <&panel_in>;
 };
 
+&pm8916_codec {
+	qcom,micbias1-ext-cap;
+};
+
 &touchkey {
 	vcc-supply = <&reg_touch_key>;
 	vdd-supply = <&reg_key_led>;

base-commit: dde0308a2f8867806a444df1fdd7e685b1c56d5b
-- 
2.43.0
