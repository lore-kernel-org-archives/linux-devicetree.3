Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500273;
	b=sbrXCMxkOBCiBnLPYfKWs514fafXfAHO9RC+hqY5q9eWZMqKyRjuYM/AW9UqRt0T2zIT
	 5wkWh8XNu/DKNOOX0kvBkXuw6zQhd96F33SuMVtG95hooltAfNBFDPuXpy0aJYxW6So3M
	 Eww+ycA040yVGA6ImzoQGtJqAeZTC3KiSqbnJqDyt6rwp6Y8Ob8Zan7mXG0WuToDBTA8R
	 D4tdX7iT91OP1fl5E8PJrRidP1pMV64HU9S+47Jef3bCBtj6d+kAJ7iT9XuJRvxr7ohE8
	 ovV8L/ZmTVs/dPkYcHUuJYq4UBzbry/kbdkjMyNLUOStd1MT5zR4jZy79OexEfE8lug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=jkztJzlZdusVpeFxg8qYdp2931DIWIgIJLVNITfeRCw=;
	b=3zaMPxICCauc58f1pWc6ADj3DMM8TUwq8vzF98iekKGZ0kKzLQMvgSKCXog92aw/RrR0
	 3wbcNXoPWWjpRYrZ3CRoLE0RuwfxLGGBNG9HyF5iCERJqdNFFwgOWbL7Dqevr2jMJeYGY
	 NsNdlCGc4wOo1GizDbRtm3U8u+7PHIHNiBQdCTrtRNEFUa+3bKjExP7YS4cLthEgd6q+m
	 ZXdIWcvovj91JvlRDxjcWEgCD1Wav1IRe6X6IZQjv3wENIeUqCNvZtb2qWheEUo/kRGTi
	 Pq0ltuLd1fdip0FT9IaGUA2AHIiP8wxfAkhjSTYfEyUQGbE125UVTENKkX4LCgr31zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aU7Uk8B9;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DC7606A331
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DC7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aU7Uk8B9
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so4563775e9.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797500271; x=1798105071; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkztJzlZdusVpeFxg8qYdp2931DIWIgIJLVNITfeRCw=;
        b=aU7Uk8B9i68Q/VkyVYi7vDku/WanJGzzY4m88aTiHCXVAHxBVITR8yW799S60j0e00
         CHVEwctUce0UND4L1GMCkfuu9nJCsvH/VNuqRYDaUJd0E9IGuXTd46P156o7HP2RlCa/
         nJcVF28Ku+wy/cR9M8SBHkCinm1ZBgmhubulvT2Nv8y5StW2iP/ev7jSk4imLgbrIA2W
         fz3n3YM6Axegs07X2vSN3Mod+Mi4Qp9bVVLzvb3lnNroJJ26DIPVIsHY/OqHrp+Pm4SE
         ugAhZAB36xjOz9y7G2/0uoWmHwPu1Z9UbL3cTwAb9Vab59cY7dpwB6UijAhjJob3SQq2
         Rmgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500271; x=1798105071;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkztJzlZdusVpeFxg8qYdp2931DIWIgIJLVNITfeRCw=;
        b=z0Q8Za4xEC72gDIqWgSEOzhaqUj+zk+coYuaIo4BGICWlgUFq7u4hzadnj5P7BTBZM
         oDDVuOT08KMM9EsNTJVA67eqw15hX9Kp/HGVW/I6HZpo3sN/+5h6kkd21uQR7fjMN9JW
         7uPBjdHKDjN/GugNq7cGWG9+B6iuDGKlgg2H7bsixC6gkH8pvgqAIyIEJYmEwQYOhT2k
         4wWGxyfl5X/WFzGmlFxtoDjMv/GggpPvRWsIgZaQZh4qIyOnnaeV41bEiwKPS1n/7PwT
         qflOuB6g5t2mAF9KABkGr339h5YdjD1n+bW9zMu4ZnNCpkyxFn9BEcj8Uomxr1i4ZwRZ
         6EqA==
X-Forwarded-Encrypted: i=1; AL+hErH8sGC1pNEUujw8KmbrcZT3BkqUYY9T9CC4Xxc1MDgrHuMnKuUFseIOM1rrlK2iK8wIKSc+id7JFAYc@vger.kernel.org
X-Gm-Message-State: AB4q+uGlMxKOlf1R+jXIrHqvIpg1K70MIu7FYAJZI70IXoXHONeAJY09
	gBXDzBVtg0MaeHJFXM6H7tyOFOixFo4+mKctS5jfZ4T2Ptyt2AvfvB8YDKoF5SQVkUo=
X-Gm-Gg: AZFdTZehCD+DufCMBiXK7Bh/XfvTOu1vdliWFv3bcPcMIk6O+lYTBXsub5/4Yx/Zdki
	QZft91mVGLxiCVY1bNQfwljK2fvE2Pvs2D53ds1vbmeAnLsUNsfcO2qodyK49J/HVMvEklRWMGd
	gSe0dQ0C68pEKxEq3ZtRc3M2i5Xey4L3evv1NyuiAVJPgM+m9XE22Xa6FBYnWJRKTKGRxXPDx9K
	hLatlcu1KfttEDzzem/uzz0SGrkCXriSn1ZsshwcMPTz1HH+cYKFiRUyzTYX3NuMJAntiJE1lLO
	HPxuGLuNaxrGzECbZM52kDlvCP+RkMFptvVS4TRT9iuIw/QymmuVmE+5gXcJ/bW5BDFgsBF0n35
	LtoxBzfWQxFwscEJgMYF8vZuWPf94XnW+R8JVI1DZq9BGwYs4W/o7fqz58OmwytP93tPDf+2puT
	92Z4D6/dlec/kgTFKixmL7fEcUM4dvqDO4L03c+gmOkL+bvFGYL+VSMds+vnfG11Ko+5OzPd8jg
	tCx0/MomPQH1oF64GX4Nkgqx1vPAPyOODlNtI+LWPJpW1miKvAo/Sx4GCu0cgwngaqgdeTh7DY1
	V42mlZ1vI1o0aHuk5FEmJW5ubuxICXt5xLJMKqUIaDmnL2emIpPQBbdDurcJy84MgAUgNUs=
X-Received: by 2002:a05:600c:c4ac:b0:4bd:9cbc:bb6 with SMTP id 5b1f17b1804b1-4bd9e0ba859mr23888825e9.12.1797500271204;
        Thu, 17 Dec 2026 01:37:51 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm92862075e9.4.2026.12.17.01.37.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:37:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:37:47 +0100
Subject: [PATCH v2 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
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
Message-Id: <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
References: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
In-Reply-To: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2459;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=r/goIhY3MJgLe3+N1bqPoR4THKhLZNzONc0y1i252LM=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI61svyZYEJ/pgGM32x0RGecI5NBCpYN49vhnlj7n
 tSO3/0mJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOtbAAKCRB33NvayMhJ0c6ND/
 0d1upttKAhZkBoAJ2c+Hs6FEsCYVh09e7/AYuGGRVFTWaGQQDLGMpQf9K3DeZbRTSSSmHDYYJ8XTjD
 V652L+QnOuxiuAqULX5rVtXDSU+fTeMe6c7SUC+ZrLa3kJIc/nDK8ZUop1IjWmmCdXhhGhT18XFMJ7
 JkP77/4I00XPnu2T27vzHgmWqFc8nTRoJx31Q4cVA9W5pU4TOh7v43AlyaZoI5vgZqRjNXJ/CLEcNe
 XI+8Odwc2VoSXdalcTah4ffTM29Aq1MpsRjMSBLFwlAXszZyij0QTrJ6JCjng7/iCXpXZ2qbGFIKmC
 HNhMti/NFPDQr1WZhtr7kjGCB0fxnLksLY2f8aeBM+W5Wy8Wmf/zqlgvmv4emii2gRr3NbOqcVYpXQ
 cOxhsYXiWIstmXSU4fdOLaOUbfqvvUZLa8QgXPxe7jgxBKlyL6OB1GSTqN6ctQ6U37ucFrcZH+KgDr
 Vl4NX7WvbePEA3KzEsyAOBuH4DTCe6m2gRcnxSY3A6wJYTN1Snb5bkSuS7YTRCX/ml5t78R9yN8GBb
 Q0dpFaiVgYAWDA3PoJfOfLi0oaOXwrXgnaCqKwae5xwQ6Sm8svmj1w0xjNIT51zvaG/KepIqmtxEnc
 0TqeTqP1qcqjT+u869P/4AeiyRm4cDqD2n6Hq5wnjKtp7eKIIIXs3lQTaPDg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the 3 MAX34417 Power Accumulator used to monitor the major
power lanes of the Deckard headset.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 101 ++++++++++++++++++++++
 1 file changed, 101 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index 789da3ad2d6c..a95c609d7bce 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -997,6 +997,107 @@ &i2c5 {
 
 	status = "okay";
 
+	sensor@10 {
+		compatible = "adi,max34417";
+		reg = <0x10>;
+
+		vdd-supply = <&vreg_l2b_3p0>;
+		vio-supply = <&vreg_l15b_1p8>;
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		channel@0 {
+			reg = <0>;
+			label = "vph";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@1 {
+			reg = <1>;
+			label = "s1c";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@2 {
+			reg = <2>;
+			label = "s3c";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@3 {
+			reg = <3>;
+			label = "s6c";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+	};
+
+	sensor@12 {
+		compatible = "adi,max34417";
+		reg = <0x12>;
+
+		vdd-supply = <&vreg_l2b_3p0>;
+		vio-supply = <&vreg_l15b_1p8>;
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		channel@0 {
+			reg = <0>;
+			label = "apc0";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@1 {
+			reg = <1>;
+			label = "apc2";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@2 {
+			reg = <2>;
+			label = "apc1";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@3 {
+			reg = <3>;
+			label = "nsp1";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+	};
+
+	sensor@1a {
+		compatible = "adi,max34417";
+		reg = <0x1a>;
+
+		vdd-supply = <&vreg_l2b_3p0>;
+		vio-supply = <&vreg_l15b_1p8>;
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		channel@0 {
+			reg = <0>;
+			label = "gfx";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@1 {
+			reg = <1>;
+			label = "nsp2";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@2 {
+			reg = <2>;
+			label = "bob";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		/* Unused channel 3 */
+	};
+
 	eeprom@50 {
 		compatible = "atmel,24c64";
 		reg = <0x50>;

-- 
2.34.1

