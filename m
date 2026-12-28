Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453232;
	b=3wc8i0oQU9r5ivXxOpF7vvTAb4aUXKc8NC6XqQ+pDmR6II5Zuva0uMEjy/ecJyUgvlv9
	 g1FDqDTaETCRyxOEbUu3LY+Nkm5W1XgoCCDCbXd/N1pfCw6ibi/19OcBWFEHWjL88xusC
	 339MTDP4Ay8iehio1BWOIpBd9T5AGE9iyw5zPoQN+GSaP0j+FKN/uQlVSRCED6lwy/vmE
	 6FwNZBe0uBaI9AC31i7hsBkINs+shAzOHC/G3yUMlnXC7v71WGey+djsc7S0pRY1oi03v
	 UzYzYbpKfoYK8ePdrQgP5OGDVFy96+x+0EliH8Cj4pTCEevQ1pM4DxiqoBdrT9tpNQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nGGYjH2eJJT9FHX+QP2S7k+k+oGxSDWSA2KpWcQGzts=;
	b=rFspejZgzAx6d2tLqpyqaby+PXmHTCe1BrTAi+kHyn+9d6/W/ORUVnVecVrLVDxAuLA9
	 jHFx9m5mFCJJVW5l0u99sYOOHOQY8O9luw9yk7UHvKa4q2JIiTVhLZXQC3uGxsIzLsyRI
	 Us19obkkgOZvr/8wBPaiJQYtJpNXLtDt8GpiAQ6RZ4dsvTVc9ntOOE/pVQsGqMs1gB511
	 hhcOjbAnJTOTqpTx2qUXBzHAGUFK9ohG8WRqlzUPaxYpseUTHy5jZlAY6bmH1ZkLN5ARe
	 +U00fWgZqA+a3nwK1gAoVg7KBQNVfhtd2Zv6z/0JHNegaQSri1DzbIQ1vE7poxCRvyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="NooFZS/K";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0527606A693
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0527606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NooFZS/K
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3040812f8f.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453230; x=1799058030; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGGYjH2eJJT9FHX+QP2S7k+k+oGxSDWSA2KpWcQGzts=;
        b=NooFZS/K8L5kBfUB7eYKqB0QAgxzBzuQ1yeiFAtQa1jMJVZzr5PDYqIqlIILoU748n
         an0y03+uQPQXFwxXoeaTtXq040F5k6jeCmbMydyEqOVnYwnOnmO9D72ZG9cz9ZzW3S/6
         vTbVbSMWKilwZZXo1Ki4JlOh1KINqJdsSurIoI/Sz/sf3Lp404ezlWJOyAF66spIn1wJ
         0+fa2sI93xkSpYvTZBTZ8lkM5Di0/nJjCk2o9Kh5S9SiJf7yafupHyeF2vNSJ5j81duI
         1q0JuaV8RR0x+2l503vm1ZBSaU71J6WNRVc42jUcGWu/RtuoB48OwC6jUhS2G0puRxbm
         jYVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453230; x=1799058030;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nGGYjH2eJJT9FHX+QP2S7k+k+oGxSDWSA2KpWcQGzts=;
        b=Hoj2NFFg0AGRyg5fxLrbkAS2WHxd4RqiPHCvsGc23zXU43vY2aOYeIHnh/dFH9vFix
         8jfmYhhVvamZvNgFmjbrdmMZTWyeR/BHKV1XXCrcOQT2rMuPZD8Lu2/kaAFYybCKSjmK
         Sjb+gWMdeItaOMYTFt+zrob0pDXooX+HO7zhuWFinE1hmzoBAV7lwDzWnAK/3yF4xiN1
         f9mMP8BY2jNL1n6q1GM3D57Z9t6ucEYMTQvtiXHNfftYIcFVZrGp6TVKyuT/JtO5ygOm
         81W7vVPPCNnW4A1v8kIeHIc0jo+5QdcRc7qND/z7DGJZpDY+0KyJkhVxpNHqhIRx5UpK
         tbag==
X-Forwarded-Encrypted: i=1; AL+hErFXVdFJ+wDHbkPJg8EvWYFw6FtcjqWnBKt54NKClHaRITL0vWJd4LVfyh3RerELS4rUSj4gxuzrb8NR@vger.kernel.org
X-Gm-Message-State: AB4q+uEByBv5azh08BIANGv315ScKDhaUUgkbzeRlPEiDs+0iN+wUKxV
	MH6gaWO/QM7yT7YlrHfCY27XVp095eJjA1TLhzZoR/vvrXocLa5WYmgoOHia1TC+Vv4=
X-Gm-Gg: AZFdTZcHMg3Y1Z/3QHCeom8jvjl4eaZ+EPIq1ZJMbTfl0sNcH0arHJBgwIffOKuPE7P
	nLEud44BI4AipBVUEFf5UqdsTgcTkBCV7c0jbXMZioWTTtktY4zfDou1Lhsi+9P45Iwv4zSdNqy
	N3ElBf7Ac40dm0KBdGQ2yrItBAUlNKa6igdQtV5G200luD6BXB6PSMC7OOwE4iTtJWAdu3stBdc
	kdWUM6I+2xW7DDXxeSqwN9JlKJtfQGn6yNU4WTbGkmdT72DxcvSFNhqIbF47t3ZB099u0vgpbyt
	jiGCVA2JguHKroFZq/E2N0nfm8o3sovuIkoKlJdCYwYmsDpuLQy8ZQINIQ/Q2KI+br7idX6DdWo
	L8RenriyQIF8oOKLYOyGu5dQKNCcBe+DZ5B64RPYe2wur4G4li/PKv8PZmqlS0QvC5+g5jgacvX
	IoOHNGImLkdCNlTHPPgopGfMVCKIrqpPfiINqUt6Nn3/nCOlWQBWciDK71CIko5Rpgjaa6Rz+Lr
	hsmynKPgzfP4bQJCUs9TZQcpPJ6bdLxa5ZLgy3e2wNeZOC+MR9G5rb6qwdQzltXoIPnEWXfj3bq
	OaMlLFKSyzj/9dU5prxoNPieE8ZuYsLcTsx6jOD0W3bHO1t8VpqgqOqUoVoA
X-Received: by 2002:a05:6000:188e:b0:4f1:5768:1422 with SMTP id ffacd0b85a97d-4f157681706mr15349300f8f.39.1798453230263;
        Mon, 28 Dec 2026 02:20:30 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:29 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:41 +0100
Subject: [PATCH 4/9] pinctrl: qcom: spmi-mpp: Don't cache new config until
 it is applied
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
Message-Id: <20261228-spmi-mpp-fixes-v1-4-6892b3a73c69@linaro.org>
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

pmic_mpp_config_set() modifies the cached pad settings while it parses
the new configuration, before writing any register. If a later parameter
is rejected or one of the register writes fails, the cache keeps values
that were never applied. A subsequent configuration change can then
silently apply those values to the hardware.

Work on a local copy of the pad and only update the cache after all
writes have succeeded.

This is similar to commit 21d7ff7d6531 ("pinctrl: qcom: spmi-gpio: don't
cache new config until we know it's applied").

Cc: stable@vger.kernel.org
Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 98bc53f472c4..bf13689ce77f 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -406,12 +406,14 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 			       unsigned long *configs, unsigned nconfs)
 {
 	struct pmic_mpp_state *state = pinctrl_dev_get_drvdata(pctldev);
-	struct pmic_mpp_pad *pad;
+	struct pmic_mpp_pad *old, *pad, cpy;
 	unsigned param, arg;
 	unsigned int val;
 	int i, ret;
 
-	pad = pctldev->desc->pins[pin].drv_data;
+	old = pctldev->desc->pins[pin].drv_data;
+	cpy = *old;
+	pad = &cpy;
 
 	/* Make it possible to enable the pin, by not setting high impedance */
 	pad->is_enabled = true;
@@ -514,7 +516,12 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 
 	val = pad->is_enabled << PMIC_MPP_REG_MASTER_EN_SHIFT;
 
-	return pmic_mpp_write(state, pad, PMIC_MPP_REG_EN_CTL, val);
+	ret = pmic_mpp_write(state, pad, PMIC_MPP_REG_EN_CTL, val);
+	if (ret < 0)
+		return ret;
+
+	*old = cpy;
+	return 0;
 }
 
 static void pmic_mpp_config_dbg_show(struct pinctrl_dev *pctldev,

-- 
2.56.1

