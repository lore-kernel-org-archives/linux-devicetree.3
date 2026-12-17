Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546864;
	b=0AAqfKfyPNuy9wz5WEzR4hnqiPh3RBiUQEZYnPzfmYhSjgPR0SLVZjpRbeLmDtqtIDRx
	 83VWBJ5GwMDNaccyO17IgS2d99rI+B598FLYEP3WjLNS6MHKALnuG1abIN4AMGxJR2mFR
	 ekBxmSfCySn/3kt6BD+GBBi3npnuzpPxoMeMawnBMN1pxUUtppnKl9X9EDEKCIUsDMzXP
	 +c/myl1CuIt0ePqDFM14cQpfXO3qs+euQPHLimJqg2DioaPFgqZUR5c10l8DCBMiDLyvF
	 Wtc3xmhXE9x9XheJPLAu0/r9Nkg2sDLprPrhXwpmi/PfhlFR2+BpOj+CvkeQCGVNDRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
	b=hlk9qNQ/3LDAGarYa324DhDxYCFKsgL+huNW3hx5fxZpKejyUryCYXo0QlX8sS3pZLX7
	 tWD49C3dBKYWxL8DG2PwxVoRsIxXtL7QpwspZGAeEsduJmHYmKMVYksclcbTJ9QfMhEyh
	 40USnWxavEtNrS1VeXTkZiqOM3ECSgwYrDZXnvT12hzkF0x60FDOOiy76NBqbLcVO09IM
	 vYUdJ/cHLbO/1jNo7GVu+FcA/eaPKWki8mucJfr486dyVb7U/VBg7yaZbQaTKcEU+buaY
	 5TRDpciJ/WfirysQPglzfBE/0Q3ydfPV+LryZ9IpOftDlhAnKlvOvEBIsUioaMScA6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gNa2BSY+;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66A860A382F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A66A860A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gNa2BSY+
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c560b2eaa55so188934966b.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546862; x=1798151662; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
        b=gNa2BSY+Fr3dQGGAIJ3HRC4ZSsNckKoacjTd93RHrPvUFwUp52JQ+iWRtPLcQW3ecj
         kV5NeJD4ulrSHc71lSU6Fje5UVGh7bcLnbMVTAal43uVA/xY+vvFjq7B4kZPv5ruJcv+
         vKbRflBR1iDQRUDsf5TUTQqvcmg36EgH5nYA1XspPxzz7ubi2UBc2ZxeKlYzhCLsZpMJ
         yNSj1eMrHfuPDWbh0sYP8vHETEEhU8OfaHN9HY0F50yjxmJtgZ6JdBP52RtGoE098a/Z
         wxdOTR9A0es/34BWlgy21FKZjJYDuLqVqEScS1PM79Mqsj+3vNeof12gL/RRQvWxTdZK
         vrIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546862; x=1798151662;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
        b=g5Sa4S0ccUnnxoaMHWX6D3KCaAiDiGCnkmA73KPaDhmJCDUjHsHjnV6RExTY816b75
         r2ARDC7YIeYIs0ZlXjpP7Rr052u2ykNqJhFH5jhz+nN2FHIjE3OaaXRS6k4w8kDfkKF1
         q6rhq1HvkBrM9IlQvv+BFSZoK4hP0xKfoNKgPsJUREwyUo0sxUgZoznMeftWFrQ6eUY1
         Xx0w2Iq622SzFvON1zFDHgTL2jMDyerfb9KQZ+qp3dgXrtbf4KrMWlVLv70nw8tDpU7E
         LwfRRm3IF04e53X6WjIodklTUJ0KQPx5Hx/XMsa2dmbrXQs40Tf6vBD1QEN9TRbvaYwe
         Sbkg==
X-Forwarded-Encrypted: i=1; AL+hErHCfN0Puf+2u4MV/vkJps+jHvgAalYT3QuBqTqS5NeZV1HwRqhM1Gy4ItxbZ3T+dPasCN7MdwK+X4zu@vger.kernel.org
X-Gm-Message-State: AB4q+uGn3J4/I+huDzWRG3KYrkA3h0YvHpV/wuk2fHCcnTNWydUb5nXN
	0J/nJKNGIKIDtFW10mio7GMto+SVnliih69kYBaoV53DbG3G3OcajQ8G5lYKsW4QcDs=
X-Gm-Gg: AZFdTZcZglY9JSzCLngFKaHML8OK2YDdDm00d6ZDhfAKp1NyFMH0UkVhNWiteGh4g52
	rqE/X++f62BhEv413Q3y3MOOygkxZScPJ8el98f159/1kk1tRXMg3VwnPko+tmdzOFesMSg1fkC
	f7YSXHWzvzAFLF89Fm4fKh4RlQlU3Ial6lU5+ytBzUebgmfSxarT458z2hEaHFQdHXtrJ9uOxP2
	ZVAkXkP9Qr0dQ1J4sC4aky18bUTdwvSvBXA4WsD56VBHDMUPlWrE9jk/znW/D8XQBF3PjfOHF9X
	6QiMc4zzoF9NKIDvDH3tfT/vM26SAv+DRf7WTIeWwhC2DEmt3cDKvlknagCOulNYs2QiZJoYL50
	nQrdUFvS0kKHXQCHszRytq+GUlad0tSyuG1ZDnarCrOxO8Sgm/VGm5jkraYGS4HvFhgGJpuHW55
	Iymoy72S6FZwBBTHWpcraaJZfUFenwFgge6RqbTdPW3fmqrQ+7Zhk7BNBeCF22Vnhb/OzbP/Kw+
	vnpSrr+ZIWQWS6ejZvwTaui4sgZbwaTLXfXA70Q4qP8lanT4cehbXBH0+w7IOqZ4am4ZpjYq2qq
	xGoZGEb7OULwii1lX0tOkQyS7RbsZ83qTLToXHHEz0eG/eHPAG45sps4LsToUoDqxjY/N6PEzyt
	tTEY3JlBgYjnzXh3xTgoXwAc3Tx1o+yaqu/Mz38Y=
X-Received: by 2002:a17:907:2d91:b0:c55:8652:d13b with SMTP id a640c23a62f3a-c56a3525c02mr233077766b.16.1797546862113;
        Thu, 17 Dec 2026 14:34:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:18 +0000
Subject: [PATCH v2 17/18] arm64: dts: exynos: gs101-oriole: add power meter
 and hwmon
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-17-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Oriole has two board-specific S2MPG10 LDOs (ldo14m as avdd18_tcxo and
ldo31m as nfc) and an additional shunt resistor connected to external
sense input VSEN5 of its S2MPG11 power meter (unconnected on Raven).

Label the two S2MPG10 LDOs, add the VSEN5 channel node
(vsys_pwr_wlan_bt, 10 mOhm) from the downstream DT, and add Oriole's
iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem, vdd_aoc,
vdd2l_mem, vdd_aoc_ret, vsys_pwr_display, and vsys_pwr_wlan_bt.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-oriole.dts | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
index c5a3958c2320..f3ad7a1f8f49 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
@@ -14,6 +14,36 @@
 / {
 	model = "Oriole";
 	compatible = "google,gs101-oriole", "google,gs101";
+
+	iio-hwmon-s2mpg11 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_g3d */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd2h_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vddq_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_aoc */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK9>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK9>,
+			      /* vdd2l_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vdd_aoc_ret */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_LDO2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_LDO2>,
+			      /* vsys_pwr_display */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>,
+			      /* vsys_pwr_wlan_bt */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>;
+	};
 };
 
 &acpm_ipc {
@@ -51,3 +81,24 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg10_meter {
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "avdd18_tcxo";
+	};
+
+	channel@2f {
+		reg = <S2MPG10_METER_LDO31>;
+		label = "nfc";
+	};
+};
+
+&s2mpg11_meter {
+	/* VSEN_P5 / VSEN_N5 */
+	channel@2 {
+		reg = <S2MPG10_METER_EXT2>;
+		label = "vsys_pwr_wlan_bt";
+		shunt-resistor-micro-ohms = <10000>;
+	};
+};

-- 
2.98.0.rc1.299.g237ac43ce3-goog

