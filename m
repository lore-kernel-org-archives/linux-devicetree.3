Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453231;
	b=usdi9itBn/NCP0bfjPGHr2ayRILaaBqaGiRc4PMXue8CK0V77mkBxTMXPrhRlpfAihM5
	 rZqZocOYOiiI4lvpu9GNwqu36BQVcyVXd/OXtaQYDhGNXr+78actN/+0vlyraR4t7ZXQo
	 9zScv81Zg0Q8+smNUSOuK8Aa6uexYiSYpcNsMDBgQuv5EbFuoSvHP7Tu8q4bVt1XJEf4W
	 ++a24aNAqm7VUC7lFmG6nVOd3XdGIve9KEwseGNgatRDygxMtqIV4Ca47hi3zA7G8fD2g
	 Ea16BpG/L7hgpGcB4FX5YWkKDH7tIqbyynIus0mY9K0ASyH1MO5v5/SIY3cuNlSgH5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=k26PKOEA3FpuAQg3we+ZF/Yh8uJWzYZiRnl24SXOQjM=;
	b=vYEu2siMcvOjibOiSusxq89P5a2iHKdygPvRo4qo0nVmiDGRVRSX/RKMyTtiRItSdtif
	 a36AY6UwGgZWO+PWD/JAnmbfq/yzgXD6k7x0p/iNbTtkTYpqQZ14Df9nx+iliauJuhnqR
	 RRbSInFXprD+YXKqkPg7OKmMpsJv6Ws+7yjUmr51gI1VonuU/s0YTqKkeDkvnlBVJl107
	 5WNzwv0RJxvVsqBApsvKeKoIfiqffLkBJLnZtpvXNpGN3LnVpBRcOexGMqxigZAr3nHPV
	 mn2kHJLxlJnHozOfkWG8ObW+dppPgK4YXy0P3TL0v7IFbnLsUVxiIu6zZQDT+OhH59A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CRtT7gte;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF744606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF744606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CRtT7gte
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3265820f8f.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453229; x=1799058029; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k26PKOEA3FpuAQg3we+ZF/Yh8uJWzYZiRnl24SXOQjM=;
        b=CRtT7gtePaD+DHVc0w7wW5bSg6qfm+EHYN1X83fsl5u6RaGm4U5s46vjx65rM+tkQU
         bZKPd/3Jv08qshVzZOk5WfklUK7aMDIQDkF4CrIVhFgLdrOkiOIVbk4KdERGwK0xnWGA
         nJhyfLGO/8fGxFfwEWaQ8js5yLJX51UY7/J8Khb0eeEktLgLJSb+Rf8gReCxtkUVd3AL
         b3w3Dbk589VZLeqLaUAH1fkkmEwlZGIpF9ti/lLoQxBoYMbJswPkqfsZCFdBeMXcA/yP
         23rf5cc28dX0Mfbjf4hZw46T8HIWOEVwnMhjW0yDPMTxm4PEHYaAi0ZnLia38EqMZ17y
         Zl+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453229; x=1799058029;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k26PKOEA3FpuAQg3we+ZF/Yh8uJWzYZiRnl24SXOQjM=;
        b=uofAsBlRzz1tQFig22dGnFNIFeCb0IYQKccC3wYZcZ1NRt0I65rG++Z2EEmmJcO7hp
         SKniXnoWTJjcbr/BG3kuyiMMxUQ3BBWlqfm7c4zz5SkgO4IJWR29jehQtFHorjfIcy/m
         2nyXKlUHlPOXFUegmo4xBgSCKwbvlKeKXhHI7lY9jSNsPQ6tdQrKNiy9tljbPyMgteyR
         b8rCip8Ze4CVC47DmhxG2VGg/jNCxoLz5BFU/XJMoMMpwIR3VyWvfcUe+Hjn2xhkhv95
         tvdYhGPbX8plSc0V/AhsYsJDC2jU2Cf8cytiTH+sL19KhGbRscilYde/U5jTmCLMEUsM
         M86Q==
X-Forwarded-Encrypted: i=1; AL+hErFiCKwBrnyXLVREMDRvCu1lZ4bvdx3fYTu8WNw3gbRO7NTL0xPtKRkx08yXr7R/L7DWD2hYsdmdNFVI@vger.kernel.org
X-Gm-Message-State: AB4q+uGT8EWj9eE4/ACj8AUPWJaSUhM5OSMP8Ay4DjvKQ701RgawxZGy
	IIKnqqIn+NlHQghHJJvkK/vhk/B2RcS6UiWLzLfMA+hlmjMtSqpE7x7tOWkGshRSZ10=
X-Gm-Gg: AZFdTZfj9I+JHvtKzLFJPEeu+XNN7EC2dOE6R4jLsCoLcpBwzg3lQstW0OEZFJE5x3s
	BMZyHXrVsYpH5y1nCeddRXm8FGc/V0gtY6ce49QJnSzuyL1cjMhxnEeugt3iS9U80FmJEA+mF+g
	PdoIybUY3ZcWW33Syjdm591s+rYB4A3XXWGpw2SFZ+Rx/VKXrpsnQDfyWhRIyp72FMSUAusQ7nj
	PfYnsTPD06a4Quy7cK1Q+ajX+6ii0cnGPgrHECVQ2o1SD5Yb23YFfnjd7QMxzsvbdtuXlpBkfO2
	H1GRZjqMTkwF/WW1Wr1cWbMzfwaMwzvF69/o6FNbSXOauydFmXVAJ3w1dWLDac4VHy/zD4Mjour
	l43G2Um9/jVXRl6Evn6M6vaGP9sSOayp0L0LYlK4Rg0l3CzkWyPWLVA2CAZ86fBZDz11GNvQXWH
	IbBvH1N/kyqpYGwMpEJx593p6sDKOqqQmwJQ0dqTnWJDooJRbxiER+Otin2007H1MlzqZ6JV/0T
	xMmXd27C/vupEFTzmfz2+axfzdqZyqcDe5Afh5AmlhO6AMUY5hRRfEXpAj3H8JGer9LDyIG8WPI
	WVgrdpAMd7iSyaTMZey7lnF4Yyr4zZRgFC39F25rS8w6cCtaaNe6E+PHGgoe
X-Received: by 2002:a05:6000:1863:b0:4f1:5599:6873 with SMTP id ffacd0b85a97d-4f155996ba2mr16494098f8f.20.1798453229268;
        Mon, 28 Dec 2026 02:20:29 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:28 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:40 +0100
Subject: [PATCH 3/9] pinctrl: qcom: spmi-mpp: Fix pull-up register values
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
Message-Id: <20261228-spmi-mpp-fixes-v1-3-6892b3a73c69@linaro.org>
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

The driver currently programs incorrect register values for
DIG_PULL_CTL[2:0]. On the DragonBoard 820c (PM8996), the following
pull-up resistances can be estimated from the voltage measured at
the MPP5 and MPP6 test points with an external voltage divider:

  +--------------------------+-----+------------+------------+
  | Device tree setting      | SEL | HW setting | Estimated  |
  +--------------------------+-----+------------+------------+
  | bias-pull-up = <600>;    |  0  |  600 Ohm   | ~1 kOhm    |
  | bias-pull-up = <10000>;  |  1  |  Open      | Open       |
  | bias-pull-up = <30000>;  |  2  |  10 kOhm   | ~9.9 kOhm  |
  | bias-disable; /* Open */ |  3  |  30 kOhm   | ~29.6 kOhm |
  +--------------------------+-----+------------+------------+

The hardware applies the pull-up only in mode 3 (bidirectional).

The mapping is correct in the older SSBI MPP driver and was also correct in
the original submission of this driver [1]. The constants were reordered
alphabetically in v2 [2], changing the register values in the process.

Correct the register values and the labels shown in debugfs. The new values
match the downstream qpnp-pin driver and the measurements shown above.

Link: https://lore.kernel.org/r/1404745893-6379-2-git-send-email-iivanov@mm-sol.com/ [1]
Link: https://lore.kernel.org/r/1405610748-7583-3-git-send-email-iivanov@mm-sol.com/ [2]
Cc: stable@vger.kernel.org
Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index e91fe10db9b3..98bc53f472c4 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -32,9 +32,9 @@
  * configuration when operating in other modes.
  */
 #define PMIC_MPP_PULL_UP_0P6KOHM		0
-#define PMIC_MPP_PULL_UP_10KOHM			1
-#define PMIC_MPP_PULL_UP_30KOHM			2
-#define PMIC_MPP_PULL_UP_OPEN			3
+#define PMIC_MPP_PULL_UP_OPEN			1
+#define PMIC_MPP_PULL_UP_10KOHM			2
+#define PMIC_MPP_PULL_UP_30KOHM			3
 
 /* type registers base address bases */
 #define PMIC_MPP_REG_TYPE			0x4
@@ -525,7 +525,7 @@ static void pmic_mpp_config_dbg_show(struct pinctrl_dev *pctldev,
 	int ret;
 
 	static const char *const biases[] = {
-		"0.6kOhm", "10kOhm", "30kOhm", "Disabled"
+		"0.6kOhm", "Disabled", "10kOhm", "30kOhm"
 	};
 
 	pad = pctldev->desc->pins[pin].drv_data;

-- 
2.56.1

