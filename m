Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453236;
	b=x8JeF2femvtWJmtGg7Wn1C6/JjCtaIOAhfIh8d7SVXCKzZ14czPJxFB0tV+5KsNNJLVq
	 ErlfOfKYcZC0BapApeY7A2faJRP+Dvbl2b8SZhQyRBU1/QkxHg8WXw77fcdg79bHcIBUA
	 6Zy7g5AKQtrpFCDUx1HY2zaJN5Ulux5OzbPPcozojvCvMdCIftVnF7qcbIthP6tDy/ygL
	 VvPF2RV03w8dK0p8sB6v0SXLh4yxqCBbudIlEjhZfU4lJfMkIbeAEXYhrnhF/xuuEzsJy
	 sZO0l6g0KmfOdSR7FRZMVyGhVUWg/nResGy2XsvrZ4J+b8OUi5VoV5FlyTkVrkmVE3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4ieSdwSjUNSHsWdW1Yy68bf6BSKHQSJkyQfhu2TEMUc=;
	b=QlxYu8V/wMSn6JuAnhnaAb6M9olJaWPSqwR0k3FZhcIKmSKCRLV0UWmRuSMLQYQxN4tl
	 L29hOsI9ieYyzfIC18b5T713b+FfxNc70XbUv4dWt63+iQF3E0siuo71x5bPwcOlu5OE4
	 IG0O49sput6PDr51iM6mwTxjgqcGTRPlkMpaH0cRIhI96uwsYsT2Gsrbsu8yX/ZTkRUyX
	 9WhYk4wu1b14eCzBR1COOUaUVZEc7amqbfXXAfEzgeGKbeRf/8w1F/KLWXdMBkZjpIwJZ
	 3bl1mvGynjiy8sdnQu6frtq5+mO8SD7kSuLu/KB3q4E/v8U6aHck/YLXaeiG9wjp0Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HrH+EniR;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F83606A684
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F83606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HrH+EniR
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so35986615e9.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453234; x=1799058034; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ieSdwSjUNSHsWdW1Yy68bf6BSKHQSJkyQfhu2TEMUc=;
        b=HrH+EniRYp8To4+y72RNBdob7kIHh1WIqEa8GVa2YlifYPF+rs+W9oU/t/T694UgDI
         E1LQf6rWtg5V2NVWAv7HonwEn8jdMWAljddpkqYpw0pmSzeUOmzKBHyVUPk/ktZRGvHe
         MMJ4hB8gSD3U/yNNAdH/lPNFb5XyMQrehJO8X0KCUV4PLE05Kcn2ehi/jguA9Lg3IBBH
         Aw0Qr00mBz9cWVvfMVFi79OTfG1WN0QbEV5L1G8q14g14tWJOdD5h34PbC+ojkISH73k
         mV1X6/bSafBBwyJc7Dg3pbenEcwxO+E+35Hw5O4nXhrIFnw8o5EjGCJg9t6h2979F4x8
         vVeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453234; x=1799058034;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ieSdwSjUNSHsWdW1Yy68bf6BSKHQSJkyQfhu2TEMUc=;
        b=suBr67v8IAqavh4Vzj0E260qJu/m6L+CuZt42VxgHAeNoAiKKDFB8cgQDAq7I6IQaD
         thCG0KmaOJLjXq/lERvcna020WOrusHHrrT6LTgKqUKY1m01GO70B40YFlBOuBEzwGJL
         iJJxuC9+s9ZHJTF8jNfMHNV5hDTDSKVzLY56LHMWm0liYoohKYNpdyq8O0hUNNrJ1OQr
         lJth/3w8yfkD5g30SX29vZ/+hQocc6ljsHrJ2M5+PhGWvo8D8KNnmx37n8/dxqeptqOT
         se0/lh2XJffG4lw4qX/lInrmlirH91vzINV/Cv1hNv9sZRNacVpcJQFK/6wJqK2A/6cI
         +PBQ==
X-Forwarded-Encrypted: i=1; AL+hErGFUwKJB+mv/SvUIRLx/NkVhzbYgM65VjjGswyYSJgsDyDSJGlIvDpV65IBuJhvDS3+aZJUYZ4/hJgu@vger.kernel.org
X-Gm-Message-State: AB4q+uEH2p4QvrVq+c9H6Zd9IFdf6IziBxXvO6BZZY/vBFWFgJThAPcQ
	WtiiHK+Ww20tcweDyrHS3MEIL/xoovY7JbNtreAm6qkTkRS2KZrCwy24T23i1EHi8uk=
X-Gm-Gg: AZFdTZdpH6kFEF1a5KQWcfFjFI/4A8+kugzDqdR2N8RjXdUdywb8VlWTWY4CuLvAznk
	rU4jdD/9zFfZoSaBimt2lZZxRThDDUK3uo2mDmvZERRMlA2U/h0YwQIVyiDx4tcenkF6KkoPSYr
	ipLBZfQkYBIkIhji6j6/Ev+k5bncfqDOPNxHdhg7HRZvxGHdW/f6PGXlS5EPFEOlcgPtcoHGeox
	eL2+tl5keR/CRoTfd32gqaQiUNbRxBScl/vL3Na7eWIhXK5gIpLEWZQLlnOVgLJ8q50nDMcWjDc
	J+kFe9yTbsNcMSt9a20sZJLRa/6loKJK7xxUjEfZO/DeK/sD2+D5nYsjKqDGQNGSoXmBL0psTCg
	HReB1g9fWPcXsea8cpa6DTBoKBmJabUELmXS67XnZElQPa6eR4rguyDNniz09xh5yhMYr/YqpFi
	ZWG0/x4+NROcvj3LkLqip2tubZiyqx3pyQ565kll+lObCuOosYweuaadVyG97bOvdD1qHhjjLrs
	HK5EpBPEL5jpaFQs5zGuukwI49Qwm01kjcSHQz6mB8STtf+V/fauqjL7lbDUU8jcto35G98eZJY
	hATDyfLIkIGGOn4L7ckszaeYPWrdu4c8aP+egkJmQ8vzH+IvMRIEknX5eKJ0
X-Received: by 2002:a05:600c:e41a:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bdcf85bdcdmr247831105e9.1.1798453234552;
        Mon, 28 Dec 2026 02:20:34 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:34 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:45 +0100
Subject: [PATCH 8/9] dt-bindings: pinctrl: qcom,pmic-mpp: Add
 drive-strength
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
Message-Id: <20261228-spmi-mpp-fixes-v1-8-6892b3a73c69@linaro.org>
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

Both the SPMI and SSBI MPP drivers use "drive-strength" to set the current
limit of the "sink" function, but the binding rejects the property.

Add it with supported hardware values: 5 mA to 40 mA in steps of 5 mA.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 Documentation/devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml
index daf4c1c03712..c9fad3459557 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml
@@ -112,6 +112,9 @@ $defs:
       bias-disable: true
       bias-pull-up: true
       bias-high-impedance: true
+      drive-strength:
+        description: Current limit in mA of the "sink" function
+        enum: [5, 10, 15, 20, 25, 30, 35, 40]
       input-enable: true
       output-high: true
       output-low: true

-- 
2.56.1

