Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453238;
	b=Q8UAHB9tjZa1jtJNvr1R9hDXGZTMxWOeLM2PUd3kpXtlTRNhmOFH2RgtKt4T3z2bf6qR
	 8GQ8elkfi5yWZ0OK2hAMlF3mOvHVDBpcrH51VJ5fsYeuOqFc+h1h2GUP4xBmFLUdQTmfr
	 Y/0qxaKEA4ie8Xyxd1i4mcowWv/Jaw4OmzEzLKlsbYPgWPjA6W9rRtuaNiRs60HE/w3Nc
	 755x33QIgpmOsLJLl/FB4BtizwvK9Kmi3EUvgjDRSvUkws3mxbIRET2spV5j6WHUbGPk5
	 5BXW+vSvNm8HsuyJlBio5SZQBLRKwWUmT5maw8t4zWmNomT76tUuOAtLoZ4vDd72IqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Ip2D1wU+LOWZenQk8hnNUORj6Y9Q487LVDWqha0FWiE=;
	b=XPnO7I+M/DWkMbyGcT2Rms8fDO6MOkzLQxgxSj/Hosqc2SJsdzLIO+2fM+NZWuRpkO1C
	 a276E6tQY57adXmVlc9UUD/WaIixKxsHjWjx4jTJQvHqZwslibgEaCnGihZf9DSAn4PHS
	 znS/p910MB1a0XiF4ZgcTfxyw14mj9Ud49c5gBHP7Fi1LC4UUCkLQrGy1IeWKpIm1inlX
	 ThXr+jdhuVCHSbY6fPVCv15HkMo+arG+LeS/k3x1+GLyVltJ63kBv9tVV7VC5YaB0TX8j
	 8XcBTnks6NIbE3BV3tJ1pB8C8Qx8A6u3sCJHeC7nrCK7aCjTNb1m6fXvuJnTM36giBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s5PTLnSd;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262FB606A68D
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 262FB606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s5PTLnSd
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso33071035e9.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453235; x=1799058035; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ip2D1wU+LOWZenQk8hnNUORj6Y9Q487LVDWqha0FWiE=;
        b=s5PTLnSdiePD6QfJrxBHGK9wL9yHcSj42PgqIhrIjSOznSAUI0GHpUIhtgLTtY8sTS
         2nF1F1ejHKZzS7mi+xQj3eWgF1RcN8Yxa4hlWtHwctadnWnOMzNC33iif5le7a0Bdlmw
         b9S7fWh61RgzkjSS3fXfKWY9yNHKMn5dtRKPerCO3kS0iX+SQ8JAxjSF9Mf0qwPvqvmq
         vwjkV/6ivT5iEQyLP3sr/TRp9YRR5waoRny4l7hZMNleZrVwsiqYbRxRYJ2bnvrSnn0S
         FhUHLOdfUaIVdzkXjq3SGqkT+JVaomHgw++Nkflql2OQHyL1ijJRUXcU1TgMeVhELO+R
         Legg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453235; x=1799058035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ip2D1wU+LOWZenQk8hnNUORj6Y9Q487LVDWqha0FWiE=;
        b=epgR2RP7obBO/15QezlAT3GPSlPsgOSYLULJeyG9TdYhBhAymkEv2M9XX1Wco6oS77
         OV5Mh9cfetlMSeD5LohhReeiJFqaLTOwAImIArYuePdt05g2iKdh2elc3y1zj/cU/B57
         I9M41WAXEaaf5JrVOm/Yy/TaG+reDoDl0ZQfh0bZQiAkDQQT+uWjKkCwHYDisTCg6X8y
         bdC+OsKMxxnJ6bkXkf+pTGCDIw5SLJz+0N1K6Tk2oVEWRV217KwG3UKM9No73faFkteV
         0BwxDuvGccvCH1EvmpN0d2LDkkAEu0Oz3864SKKaueLyRK6zHBV6qsTlpNYkIu3L6vs6
         8+xA==
X-Forwarded-Encrypted: i=1; AL+hErEeseIov9yiM1c7kPmGJ5wuXF7piiKizcGt3yOTftpNv2ifpttFikuegtGWIqdfYmdWEOiYmGPk85Fm@vger.kernel.org
X-Gm-Message-State: AB4q+uHpT6GRcCYay8neAPM0LVcWsh6Iud7ZrzuYtux+q5/+qAAd5G0j
	LCSdP3f7ghCg5hHyOnx9yubU38N8Qnf+GZo90jpwIj6T3y7xluN2eScPj/i5i4XJ+xc=
X-Gm-Gg: AZFdTZf1sVQaz1oEVnCD9tkRsG5mhkzzQvBP/OMwttEVu+g8JJ9rW0vYwaHg5nEDCuf
	Uraw574538iu3dZUDlDAtkif6RR46c2b/aRe0meBisTauxLt1fgDP4gOItCi7eizLUOaU/RIiTO
	r/cEY1UWP8V3sn5ixLbt+Wm/+kpcPvRqtSW7uhwVV/hNWOeu100bQU/ud4F2BW6C/V8UdiFd9gh
	1bfSKnt+ePZgfOsiixtClgn2Y5v3I37N4mlTXUjuvaON+iagT/7JjNzG9yZwD37xmqbpuzzgxYk
	HZellVtMiKBFs9J7XLOvaf14bA/bJnTPZNoqwsJj3xPBRGhb2qd+0wcDkph7nnx9zzmZ2rbl0Xg
	M9VmIKH0wI1al4v7O6XMKRtZF9Tr1R4QM6Gaa6uu0VICErbruhe3K8D9zwk3UPI/frrXZM+EIHM
	ZZFsZPKw+HXiutGagu3P9FUhQvhltQTLxiZP8+BXJ7OTGWfNtOt/CwificPPMS6gSGcPS+I6Q5c
	H/slqnBeq8go3dDM7dMsD1rUrNWUYCe6c+a2Rlry7XHUoTV+63Tv0ztFaCMK4DYt3SvyFv4h13u
	S5lJt9M7fLgQ99SildekawzgXaPPD2EQpaqtjzYruHhQZr29210e9Rqw6kWz
X-Received: by 2002:a05:600c:474e:b0:4bd:b51c:44e1 with SMTP id 5b1f17b1804b1-4bdcf8d0f7emr307269505e9.22.1798453235464;
        Mon, 28 Dec 2026 02:20:35 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:35 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:46 +0100
Subject: [PATCH 9/9] pinctrl: qcom: spmi-mpp: Don't add the GPIO pin range
 twice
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
Message-Id: <20261228-spmi-mpp-fixes-v1-9-6892b3a73c69@linaro.org>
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

For device trees with "gpio-ranges" (required by the binding nowadays), the
gpio core already adds the pin range while registering the GPIO chip. The
driver adds the same range again, so it shows up twice.

Only call gpiochip_add_pin_range() if the property is missing, to stay
compatible with older device trees. The SPMI GPIO driver does the same
since commit 149a96047237 ("pinctrl: qcom: spmi-gpio: fix gpio-hog
related boot issues").

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 9236026430f7..4611b95bdedf 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -1014,10 +1014,17 @@ static int pmic_mpp_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	ret = gpiochip_add_pin_range(&state->chip, dev_name(dev), 0, 0, npins);
-	if (ret) {
-		dev_err(dev, "failed to add pin range\n");
-		goto err_range;
+	/*
+	 * The gpio core adds the pin ranges described by "gpio-ranges", so only
+	 * add them here for older device trees which lack that property.
+	 */
+	if (!of_property_present(dev->of_node, "gpio-ranges")) {
+		ret = gpiochip_add_pin_range(&state->chip, dev_name(dev), 0, 0,
+					     npins);
+		if (ret) {
+			dev_err(dev, "failed to add pin range\n");
+			goto err_range;
+		}
 	}
 
 	return 0;

-- 
2.56.1

