Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453230;
	b=BZ+IBrnlfTNHYtvIO3OFsMpUMA2Ia0ckvIKBdgAbSW0Kht9NHi3p3J0aLFL6ejjFs2aL
	 6VsTJ2XVyVR5ogjqVJhzl66B/mOiKVa69JQFJ4rLHFFRdFlCQEo6n6L8U+p6IUJzkpmYm
	 /2nRBVGa9URc/rznNAtnue0I8Wfw9K+je6R19g5MpY17DtaASGzoP7+8KbUg6o3Axb9Ti
	 x5MlClCdJUwm3P47WZB0kjNZ4VrbFj5K3RR35kqOhAhQRnoTw6isLmxgmHkP32I4nsaY+
	 zKMfTL+p7G6+f25ybob+Avg+9Pual2LP8Tv5U38/+TY2y+Flnu48XvtevoFFQ45cAOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Hcsk43+d+5rMdYBgXD2neSrNzkUIbO8qD0HgaxmTCfc=;
	b=Of9SZjXCT5Hnm6GEs2DxWAvTxvPCZQoaku85x7c2Ttdd4UeyTXk2BVXfdrHFv29oTDMC
	 1wO+17tnU4wHJH2sD9nWSL0qT/vQMh9+zSqnCMlEQY6vaUdpwK84zitdNYaC0hXdX1iol
	 k+wPGmb8lk023m26SDbJOeV4YUZYQgtGtMnHRD5ccSmrIu1fIpRHypxBj/YKXqdr01FHD
	 T7mAG1KxpID2H18D/K36jTaAAVc8SXjt4DLOBx1D3BXNC/VuJNaVlNvCdbqCAa96xUJEf
	 ev+Ci/Ih2GRBF08PA1NCnuyUat7rGkA83gB/xDtuys0jdxlLmHoLcL9eHRbTlMEOM4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sIdFgZ43;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159D1606A684
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 159D1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sIdFgZ43
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso3738536f8f.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453228; x=1799058028; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hcsk43+d+5rMdYBgXD2neSrNzkUIbO8qD0HgaxmTCfc=;
        b=sIdFgZ43j/IXoyOD9czL45Dg2H2+X1HzfbsMQ+6O9RywFJE/eWEvuDv1OMwfoGFCmI
         zjkCulXaPera4hz9f6Zpy/geKYgPOd/9TYE7iM3/0o1ULWDkKip6x987s1UYFZwvOE1i
         3wkVeSj4E4XSD3JYJ9p4qIkgdBjFNF/TJeDaw/C5q+spTPyN0OQpq6OugJUKJKL1k+FT
         ME2HYEexMWLlexxjiMI86fMEVadlVbVWASVQckELKW1Id70re7OPkBsbLy7mXUbHsfad
         mPWPna6QHEFZBfeACpfM/h+pllcCJQcrk47ybTaN7LzKbdANoesNkdVVOqYDgigPpwE+
         4oJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453228; x=1799058028;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hcsk43+d+5rMdYBgXD2neSrNzkUIbO8qD0HgaxmTCfc=;
        b=Ypyp/gZXd2cXEqdWKLCXo5oMc3d6Xhy0HEXYnhjQM/zKJ2AwACM+2CbXNbV4jL2Z3B
         K5YEiAf84cbPIHqYmjtwccOP4DtpBsuIsb8ERmlq7dJetUlCrM6q/3j6F/kXtqiYss7Z
         R7tCH1pWBXNMkKdw91B+iYUK4rM8dTl1AXXC5CKy2bS3lCr3f3V/QyimoiGhRxIlOOwl
         eYkYEnc5iI9nPZcccpFeGi0sDfTWYADy5kAEAebN6wGZF0rpiUfP8iSilvkZ/ZJcRG/F
         8MIblC7w3Uv5t31D/pwI70cm51yAP8h0T130/Scb4ktuwIKSpJUIa+rxRoJhWRUebxEA
         cgtA==
X-Forwarded-Encrypted: i=1; AL+hErEXTvNRLe8OlcxwThXKrCsQaHN+TxeK6ICgH1uYBMAWV8lWU+q7cBI2ts+03lRqan6lyQCBkbKMRcLF@vger.kernel.org
X-Gm-Message-State: AB4q+uEsZ+y/o6HsTLCfcXziqpaOG7M7Y10t6ehXo2exeRbaBjpUJRD0
	WgZbLh7OB1VbACS1Ow3iQA5+wwDF5iNWayV2IcOPwuZx2KZ+CiqvpS+sxBF3CdLyxcc=
X-Gm-Gg: AZFdTZfghn1B7W84ANH++H6Wy9ClRxtr1ux1Q1m6iO+uJ/u/i4u2O+J8P+rFjy0Z8b+
	87Qcc95YwAyXUDgaDJhI6uO/JJsDdIv3Dj1wfY3zu/8rDEXj8pR9f71bsvY7lyAqsQ/f4FhFJEy
	QgVNrq5BLwY2iIWqAN2XgCyxr/1vKRDFgJ7Xp1SHQFbZF4Pr/v4bYf2jSsv0Rzp6YV7gVKCkBS6
	W1yeGrRWzVsDfkwwzgcKRym/6TWoMlqLx4Eqv5MRL741X+lQ2Cho5870xd1Gl1WdDMMoWZvlFhm
	X7bWz8WJRaCQZr3Es6lXZhJQlEcWAjjCR++f2Gim8z4YBAv2sWoFxB019Zwr1nIcnnlaEENWAEQ
	BhXhnK2Q1Qg0gO+DTHbuPZKVcsFvxCN+CUAgZm1HXB0RPpGkJUKTe24vSW0jCLX3AQZ7jgLF+lR
	p949ciWJAr1tSKaiLVV7gwTM5OSRQopDiAQ1DoZ2aXmn6Vg3grnQDJk/OznM3blz6P5psmNZSKP
	EguemnteJlJtRwtcNkyuHqk5CYSgEFiwo2zetWgOFjB0ehAW04D373w5Sw+S9dtW0D/5galr9mU
	bVP6xoaxsVBNECeiM8QILssoT55Kzv6Tn19O6Miu2VouSCeVMGjbQsaPgpTd
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr30126468f8f.39.1798453228343;
        Mon, 28 Dec 2026 02:20:28 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:27 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:39 +0100
Subject: [PATCH 2/9] pinctrl: qcom: spmi-mpp: Make direction changes
 exclusive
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
Message-Id: <20261228-spmi-mpp-fixes-v1-2-6892b3a73c69@linaro.org>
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

.direction_input() only enables the input buffer and .direction_output()
only enables the output, so neither of them disables the other one. The
initial state is read from the hardware, so a digital MPP configured as
output by the bootloader ends up in bidirectional mode when requested
as input and keeps driving the line. Requesting a digital input MPP as
output results in bidirectional mode as well.

Disable the opposite direction in both callbacks. pmic_mpp_config_set()
writes the registers once after processing all parameters, so this does
not introduce an intermediate state. Bidirectional mode can still be
configured through pinconf.

This is similar to commit 19fc4240358b ("pinctrl: qcom: spmi-gpio: make
direction changes exclusive").

Add support for PIN_CONFIG_OUTPUT_ENABLE for internal use by the GPIO
direction callbacks. The MPP binding currently allows neither
"output-enable" nor "output-disable". Supporting these properties in
the device tree is left for future work.

Cc: stable@vger.kernel.org
Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index b429957c2ce9..e91fe10db9b3 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -450,6 +450,9 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 		case PIN_CONFIG_INPUT_ENABLE:
 			pad->input_enabled = arg ? true : false;
 			break;
+		case PIN_CONFIG_OUTPUT_ENABLE:
+			pad->output_enabled = arg ? true : false;
+			break;
 		case PIN_CONFIG_LEVEL:
 			pad->output_enabled = true;
 			pad->out_value = arg;
@@ -566,22 +569,26 @@ static const struct pinconf_ops pmic_mpp_pinconf_ops = {
 static int pmic_mpp_direction_input(struct gpio_chip *chip, unsigned pin)
 {
 	struct pmic_mpp_state *state = gpiochip_get_data(chip);
-	unsigned long config;
+	unsigned long configs[2];
 
-	config = pinconf_to_config_packed(PIN_CONFIG_INPUT_ENABLE, 1);
+	configs[0] = pinconf_to_config_packed(PIN_CONFIG_OUTPUT_ENABLE, 0);
+	configs[1] = pinconf_to_config_packed(PIN_CONFIG_INPUT_ENABLE, 1);
 
-	return pmic_mpp_config_set(state->ctrl, pin, &config, 1);
+	return pmic_mpp_config_set(state->ctrl, pin, configs,
+				   ARRAY_SIZE(configs));
 }
 
 static int pmic_mpp_direction_output(struct gpio_chip *chip,
 				     unsigned pin, int val)
 {
 	struct pmic_mpp_state *state = gpiochip_get_data(chip);
-	unsigned long config;
+	unsigned long configs[2];
 
-	config = pinconf_to_config_packed(PIN_CONFIG_LEVEL, val);
+	configs[0] = pinconf_to_config_packed(PIN_CONFIG_INPUT_ENABLE, 0);
+	configs[1] = pinconf_to_config_packed(PIN_CONFIG_LEVEL, val);
 
-	return pmic_mpp_config_set(state->ctrl, pin, &config, 1);
+	return pmic_mpp_config_set(state->ctrl, pin, configs,
+				   ARRAY_SIZE(configs));
 }
 
 static int pmic_mpp_get(struct gpio_chip *chip, unsigned pin)

-- 
2.56.1

