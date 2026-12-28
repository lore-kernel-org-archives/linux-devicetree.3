Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453234;
	b=o7IFD13FR9wgBTGBaQ0shZXsgh+nFavdcD5/ewZh+mtDkWPxuChdcwXt11a9K2ojKAPI
	 scKa7XR5Bi30Kq37yUlsGSbSbpjENwEV5Wxc3XqtE6WHjsldAlrVtzANzat/Vy+C/21ox
	 KhO2Q4T66Y5Fz2LtAH7s6SgbU4u0QuVYMXb3oekHun30nTlfjdmVwIUvnbeAephU08srq
	 6IIpefpm7W6ra5Hayb3rb3BNh8D04g2fVyKA93xt6oF42SEltWaj/RQO+20l+7LeouBls
	 /25afcKWOIb9Yq5pLkhPTsJlv5l5Wj2tojj6Oaf6l48+PeaNy/lSUAbbsJRQs8STk/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=riY423gdCeBadZdcEMcMa7ZpQtdPebwAlyGzxh6HCOE=;
	b=C7kph/gh2eTzfE5KAhfWxecdli7Jsps2ZD3F7BYmB8x6/mERBWn+amJbLlwebuu88E5y
	 mDh1hApeVTyAbh6ORrzssj0l6MbYkNiSAsDWuvN2T5l5Kvy9sMTTEFQD8Wh7TUg3OfpMe
	 cBPZCfAPGi4vvy0df9B+47krqm2jtIJZvvzVrkIOQlQVQOMYhgt6U2MhN/COsurJ1V6e/
	 Bi5v8kVgWYkZWVwVRwfHZmAl8gk2sfTxLcmdXSar6aDgYMV13cIiQCjDRitB1vOML2DrT
	 /4917Kovnh/lmlvtenB2e6vv9669iSS6u8t2+t3hwepfty9uOHsHNRrH2JYEbpdyUMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=v4uZRS9P;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545C3606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=v4uZRS9P
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f15e363f36so1649106f8f.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453233; x=1799058033; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=riY423gdCeBadZdcEMcMa7ZpQtdPebwAlyGzxh6HCOE=;
        b=v4uZRS9POqE2fxJFniFR/vA8Bm7KZwcTuO8BM6iHc75l8FK+GzOMPDc6YSBhDzoVqG
         Nq9nve78Sj0fDdk5U72HyhrJzpWcG41yT3X606FfCU2Yh/vmBHGtBIZLlIdQByTcqvDr
         J5dm8Emhq/Woho+ptOQJyy89OH1KBOtGWwXQFR7ySTN1N1DLd6f09fDPcOmlMJTDY/Dw
         kS5had36aqEi9muCkd1hxv15zX2YeVQ/ZSwferSNhJwZmXId7CCj7T934YMrq9MTXIID
         1gup3WzuDOXKBjB/fAEhRfwlQvuggfkO75m2fLwECW4k7lu0HQgVTh/Z/jFxbq2gCDjV
         AfLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453233; x=1799058033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=riY423gdCeBadZdcEMcMa7ZpQtdPebwAlyGzxh6HCOE=;
        b=fuPR57V9arlBX71D65V1LO3eYY1WmzAnQI4hD/rkQrUbeCwZr2Y7mnRHVj5TnZMTQK
         ONKi+fs/7Fwogj6wP9rMTFlP+8SYCDdqy+COPsGYzMd7RYABAKQsI4BiJwqGuqHeJZ/6
         EF+pwqa62M88YHeUfzKUsBQ/9BNvlroRGdns3CVxNnFBLIP8EhYkMGZTdZGbiN9ygc5T
         e9nQ6aabeKs9DZM7BsHUDyL7X+z8aQLA0ccAT3ipPCODhkj5ngJiB+CPbR6kSK4ci7JI
         5inHV/bsZMo8BhadK1OpjippHe6V1ySZRG9Pvpk0rNCUFKr8pdt4JenQqLuOLBjYpyDz
         FQQQ==
X-Forwarded-Encrypted: i=1; AL+hErGT/sFVtccvpiJYfp6zctbKR7QvQecNavFiBWAlYxMUdWnx6LBPVST9Lr9vxXDfi1w7+meT7bB3GCx/@vger.kernel.org
X-Gm-Message-State: AB4q+uH2Q6cavDc01C3fu8OenjtIBEbJ5pdI1Nr5hfkYEfXN7aTC5apk
	aZ5ilNsmpBVi5OwIsfUuPZ9oK8ODVlY5Ovquqt956A4ZakQj2soK7PhfuReSENL56Aw=
X-Gm-Gg: AZFdTZfrJi+I2HAOnZAg7imVqIXn4S6/eUTwwriGvMOAS7bt9b8tx1UsR/zHWB/wa90
	je92Ec+qiOggQnecdZvte1CJsXYjgKPklbXvmc168UHBQ73jZR62rud2DrMOQgQnIgh29BmeRYZ
	0qYZJPmrKwwSnEeAf6zGncPjPNCyYSWbKcThiw2lLrTPHvobC0K883SNGwfU9SVFZdxms6G2f40
	ZLEF/CJDDDstHT9nbGnVENVBReixMXSx5oYmrOyv8yFuZVN3rpNZF3F4VLz/TBl+LORP8x076MU
	Xf5/tusU2c95da6zJRFPzGsGavJKUtatPcRt0wBtrI9k65ftDqarUutq7bdnDRZPLO/FehEvSuQ
	GdMa8VB7sg9qVbZM6/qRt2k84/AKCnnqk80Ugl85AvMjSh49dHSJjxnFgFda1DItDcROyz3RbYc
	LTu6U2LV8cMCsv0hd1JeTvOGOHQQZlDoELavRGMpadXDh+Hz5+KMyyg3hv/nQBdWWNSMzo1lB8C
	HHufgnV6K/veQJdofFJCShDe8Vs0Np45c2VpCSnnTYy61quEAOPPK1uBga70KiSu1rem9ZWsSrq
	UI2sJsOrOkpqNZXIbeTL5vys7PGVvhTkJT+ceYupSQEZNjV/ATrllQlQJMR33A==
X-Received: by 2002:adf:f384:0:b0:4ef:8dee:8ae5 with SMTP id ffacd0b85a97d-4f00deeded2mr23807235f8f.40.1798453232661;
        Mon, 28 Dec 2026 02:20:32 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:32 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:43 +0100
Subject: [PATCH 6/9] pinctrl: qcom: spmi-mpp: Fix DTEST selector decoding
 and validation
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
Message-Id: <20261228-spmi-mpp-fixes-v1-6-6892b3a73c69@linaro.org>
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

DTEST1-4 are encoded as values 4-7 of the selector field in MODE_CTL.
pmic_mpp_write_mode_ctl() encodes them correctly, but pmic_mpp_populate()
decodes selector n as DTEST(n + 1). An MPP left on DTEST1-4 by the
bootloader is incorrectly read back as DTEST5-8. The next write of MODE_CTL
will then use selector 8-11, which does not fit into the field. The
overflow sets the lowest bit of the mode, which turns digital input into
digital output (0 to 1), analog input into analog output (4 to 5), etc.

No pin configuration is needed for this: requesting such an input MPP as
GPIO input turns it into a driving output.

"qcom,dtest" is not validated either, so values above 4 can overflow the
field in the same way.

Invert the encoding correctly and reject DTEST numbers above 4.

Cc: stable@vger.kernel.org
Fixes: eb5c144cbbc0 ("pinctrl: qcom: spmi-mpp: Transpose pinmux function")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index d36bdbf9728b..7cb83dc79742 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -100,6 +100,7 @@
 #define PMIC_MPP_SELECTOR_NORMAL		0
 #define PMIC_MPP_SELECTOR_PAIRED		1
 #define PMIC_MPP_SELECTOR_DTEST_FIRST		4
+#define PMIC_MPP_DTEST_MAX			4
 
 #define PMIC_MPP_PHYSICAL_OFFSET		1
 
@@ -466,6 +467,8 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 			pad->out_value = arg;
 			break;
 		case PMIC_MPP_CONF_DTEST_SELECTOR:
+			if (arg > PMIC_MPP_DTEST_MAX)
+				return -EINVAL;
 			pad->dtest = arg;
 			break;
 		case PIN_CONFIG_DRIVE_STRENGTH:
@@ -763,7 +766,7 @@ static int pmic_mpp_populate(struct pmic_mpp_state *state,
 	sel &= PMIC_MPP_REG_MODE_FUNCTION_MASK;
 
 	if (sel >= PMIC_MPP_SELECTOR_DTEST_FIRST)
-		pad->dtest = sel + 1;
+		pad->dtest = sel - PMIC_MPP_SELECTOR_DTEST_FIRST + 1;
 	else if (sel == PMIC_MPP_SELECTOR_PAIRED)
 		pad->paired = true;
 

-- 
2.56.1

