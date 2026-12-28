Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453233;
	b=oiJxMtq75mRpBi/AHozdzFmcSIPRUSiZs0EQ06I7bDsiLar4IfH6u/w3kxzuQPdB6Q4l
	 Ih8RapPPngmWGMYgEfOGZgHtQCwhkmAsb4Xi0to4NGip1+XFBwyfWy04fFBBp4NqSytDj
	 nANLxCdP9nb1XrC0F5R4zaGe759/L3NXhiLAU/Jd7FvTOM0P+zahAXkBAUqoFxNughdQ6
	 eKX41uaSa+F/S/CEvqf2+dpUCHymanGqu8hNCZ8JtRbtu2vVvIPOiMO1PTlzhfsjLcEk+
	 KRUXWXXO8TU3w96cLIBBn5rp3jph45AMpN05FubVPPDnaZx8M15RVq51Q6dklyStPPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=X+hYyOtlFQgZq7qk46RZRTLI+jyMV8GbF5zDHyb2o80=;
	b=o+LdsFVfV+5FoYrcPwi9UDwG5vmX9rz2+1jYkvzlaZwx+RhC0vhJryYhOZ9VC9TmlHC1
	 2ZsQ/YAsjGJmVX52NFQ0K3npAgZSq3KEo2Pv5t4dJUHyYm7/nnkhRvwpzR8N1AYLLwQ8d
	 NvZXoepaY4FIL2/KzYzEAEuY2tZCytjHIaTAbj1/GTxBEj+npz9G7bID+vxppo9TWVgeS
	 +Nv5EibHkQ5bbAIOU9HtVEFFE5jKDT7FaTpeCuWllkVdhpgekRkWHH+y9dlQBdcbWRwMd
	 mltyhKhTQQFpBsrg8GbS/ecCWV0euUSN3veGi2/8sdPEpFbojnR9uwaeKcddUOJ3CGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c8aANWmr;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F427606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F427606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c8aANWmr
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so35932455e9.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453232; x=1799058032; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X+hYyOtlFQgZq7qk46RZRTLI+jyMV8GbF5zDHyb2o80=;
        b=c8aANWmrw8ptNFhWMG9ptir5pIHawyDPcqZdWafhVvcGPJXqfqURiMnFAOHyXaJoxj
         ZVy/+GEC92Fp7q7eNgO9TAnhhww46/zhOJqcUyaGqXoqCsJcmioYM4tXTTpOvglT3kLD
         CRlPdz1nv4mhlfT97BtXjudvv3AcMSi/L3DfbV9WWb2Q5fKwb50+H3iOZb2I8YNV0kFh
         tEBcW6f1CAk8NFogMmIX8U4q6yDp90iz9C9NpAkVj6YMgG+2sgDVhQtGux0ouNfQp4lA
         o7JrNj17JK8QhOQUgeiwM6FH+4x6bt8aNmug5J1AYc0oqMCPFvDRHpp/Zfm18bLnzTbw
         LL5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453232; x=1799058032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+hYyOtlFQgZq7qk46RZRTLI+jyMV8GbF5zDHyb2o80=;
        b=HIUkHvnVKMrDw95qWDPK2W40HCTDE30AVzU/q/lN49ZBAC1AldSemek+4Q7PE8xIUs
         bYlv5wfS9jJG5ANj1+jYooK2jP3mE0La2Y/u6eDp2Qse3M9PDZsrWY31KG2WBivMqtFi
         auGoXmGq6fxinM3vJvrvi+WvpisqUBkreUpIoA2Qe4o4nYX6vvfKoMF1IK0+AnxVDEnZ
         v10u4v2aFNnrLuIpPmuXzo+a2Dr+Ay65DSwAhBaxn1uqQcGkx9A0QUYoVRMYCp2tntCt
         L8pv6ynbWvLSUQZf/pe/vHG8kpWrAJh+uF4b1eE9oXO2TSPp9xB1+RhWGP/Kze/rTY+n
         NyFw==
X-Forwarded-Encrypted: i=1; AL+hErHsx8a4C29knunhADmOIJZcKxCr43zywx9yLJz/R6n90GJXhammXY5O7wbXLiFRZfr9qkqNrKtSQ9GM@vger.kernel.org
X-Gm-Message-State: AB4q+uEf0YnG8UDkPSqnGqaaAZMIEoddcjWmAKMHb9i8dwZ+IN3lEH+p
	HTxw9Rr7m+HxbtT2PtbRJnPfTbHiLoY8gQst9nlTnwbA/Rh0neDZECbCt6AK4NTj2jE=
X-Gm-Gg: AZFdTZfSCF6aMSHCioMuCddBUIifrvTUmmUc4TT58GmMTxqVD6Dw7o+Rf9yse+yIkZI
	7iGOcxo6TjhnxJT1dSUSrJ7ZrOYbLxXfEJB9gYwK109AQR+nIQ61GXMly0O9pdFLgfrBPHLhRi0
	GuQpjUUpI8Sf4meEi5pCFkXkkAAZXCFUTf7i3b5WkFBs+NRGCnGne1o0oP1q8BP/3dL5MUR/GiG
	eOaM5l19sDfU9RKfaiTdim8Efduwy5SqwQiZP6Yoi6SxchE6QRrGJofVgCI1++2vDyPpOI8vUGp
	xuo7sfFAPR0njOsAwl8mnXV0gsnAzMyGLNmebs+pcxEDYVQl+D3vEIUdKWYAP8h5GY30mCOCDPm
	QKk8mqFqXuwj30XqZECjDnV1AtB/kSzL3G2r6Ur5NAWzE/YIeiEtV0j3ucDm9JvIpMFJTvollKI
	9CZ7vMdTBYPy1QoZYygfzemJMoMVeGzcz96f2LBtkX8MZp0O2PjiZv7ABqeF1W2WcYWwmdyhmVk
	XDmzaWpkQlxkgx6wqIimFYoq8EqUHARGIgD1uVptmIS18a/roFg6SJzgMqQmcLffS7bl40SLZ3b
	NvDg7b9ovzmaZviDbThQufqjg2GaOxQUUFESeYR3avYsmx6+fETswPIejhnX
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr283706995e9.18.1798453231785;
        Mon, 28 Dec 2026 02:20:31 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:30 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:42 +0100
Subject: [PATCH 5/9] pinctrl: qcom: spmi-mpp: Fix current sink drive
 strength encoding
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
Message-Id: <20261228-spmi-mpp-fixes-v1-5-6892b3a73c69@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
In-Reply-To: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: "Ivan T. Ivanov" <iivanov@mm-sol.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

The "drive-strength" property in the DT is specified in mA, but the driver
writes the value to SINK_CTL as is. The register holds values 0-7 for 5-40
mA in steps of 5 mA, so e.g. "drive-strength = <5>" currently selects 30 mA
instead of the expected 5 mA.

Convert between mA and register values and reject currents that the
hardware cannot provide. This matches the conversion in the SSBI MPP driver
and the register encoding documented by the downstream qpnp-pin driver.

No upstream device tree currently sets "drive-strength" on MPPs.

Cc: stable@vger.kernel.org
Fixes: 89c68b102f13 ("pinctrl: qcom: spmi-mpp: Fix drive strength setting")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index bf13689ce77f..d36bdbf9728b 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -80,6 +80,11 @@
 /* PMIC_MPP_REG_EN_CTL */
 #define PMIC_MPP_REG_MASTER_EN_SHIFT		7
 
+/* PMIC_MPP_REG_SINK_CTL, 5 mA to 40 mA in steps of 5 mA */
+#define PMIC_MPP_REG_SINK_MASK			0x7
+#define PMIC_MPP_SINK_STEP_MA			5
+#define PMIC_MPP_SINK_MAX_MA			40
+
 /* PMIC_MPP_REG_AIN_CTL */
 #define PMIC_MPP_REG_AIN_ROUTE_SHIFT		0
 #define PMIC_MPP_REG_AIN_ROUTE_MASK		0x7
@@ -119,7 +124,7 @@
  * @aout_level: Analog output level
  * @pullup: Pullup resistor value. Valid in Bidirectional mode only.
  * @function: See pmic_mpp_functions[].
- * @drive_strength: Amount of current in sink mode
+ * @drive_strength: SINK_CTL register value selecting the sink mode current
  * @dtest: DTEST route selector
  */
 struct pmic_mpp_pad {
@@ -388,7 +393,8 @@ static int pmic_mpp_config_get(struct pinctrl_dev *pctldev,
 		arg = 1;
 		break;
 	case PIN_CONFIG_DRIVE_STRENGTH:
-		arg = pad->drive_strength;
+		arg = pad->drive_strength & PMIC_MPP_REG_SINK_MASK;
+		arg = (arg + 1) * PMIC_MPP_SINK_STEP_MA;
 		break;
 	case PMIC_MPP_CONF_ANALOG_LEVEL:
 		arg = pad->aout_level;
@@ -463,7 +469,11 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 			pad->dtest = arg;
 			break;
 		case PIN_CONFIG_DRIVE_STRENGTH:
-			pad->drive_strength = arg;
+			if (arg < PMIC_MPP_SINK_STEP_MA ||
+			    arg > PMIC_MPP_SINK_MAX_MA ||
+			    arg % PMIC_MPP_SINK_STEP_MA)
+				return -EINVAL;
+			pad->drive_strength = arg / PMIC_MPP_SINK_STEP_MA - 1;
 			break;
 		case PMIC_MPP_CONF_AMUX_ROUTE:
 			if (arg >= PMIC_MPP_AMUX_ROUTE_ABUS4)

-- 
2.56.1

