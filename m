Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830369;
	b=wCbiZFuNb9rSj4+Lw+vomtjHvZ3BUMa9+t7/epqxdKndVeaGw8A5d44YSUM/RT65MbOC
	 KO/+4s8JGikFKlOEAYnqDs7H7C7asyB6g+nQFDF8BpnwG2WrtG7mbEPO3bRxUyiHo//Cg
	 nYTeT0u57zozOubB70CbvM1nS9ENs+JSRcE9zqDTsKJMkQZir/KVtXoDLgsuRK8B31Xht
	 xXFrIsox6IYkbZPLspDwjjrnAlLwts6zFiOIEKjGBJkQ0mTOZchz+e1KSB8THG79jxW+S
	 8ciHgFQSADqyh9dyhGfzA7Ks69ZI8ziIIlUIYLNhEWmRFNrs+NjwfUMhkkVHE3ER2nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=L13MVKKlwZByvTe8ephP0Zk/RmmH5BXuVvI2SBZInDw=;
	b=KZJ/hs47oHxLqW5k4Ydn1SuYgq4bwFIV/SmsM0m34MG7nB8YqMjnNAHU2gO8x0kpO26+
	 kJynYB2McMWFXizyR6N4uRXD/sohTf1JDCcmQP8NJducmpCffmMcXLGnG7Cww469UI7sv
	 l/5NYHMW5hhSbna11/1MyybNIf+4vPwXURIez6irzLckH2Q4x4gCoy7blZj3IJm8+0gkM
	 9uS6Kl+LEE6BrijddW/T8NcGUeNxTog9xSuuc8sO5GMgwkE7c7a8Z1HvuqXkEQbfusRH3
	 Dj+jOMjaizuFZmcHGOFGwIohEeeq5pgpVm6ojf+6S6IUwiTcOQvNQ/5l5sXnnzKnhDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JJ+uWxvN;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50C0606A33C
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C50C0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JJ+uWxvN
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a357b1c649so703571f8f.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796830367; x=1797435167; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L13MVKKlwZByvTe8ephP0Zk/RmmH5BXuVvI2SBZInDw=;
        b=JJ+uWxvNPydhZR9Gs/2vwBMIB3a/YldVuYJD3DgqqBsPpKcNxvvH4pq0GqyYkWqSrJ
         bTWK1X0Y/fmuZuZN4HpVGjzGZbXaIdLOxJT7m3FmoTIOBG7iPMtbCa5bws5fKdrHSJ2i
         MUyi3/k8GFfS+E6XyoQO+ax+3QWXUGj58R6QJJUhLhX6+XVlt8l2fzL6v6XLTUsEMH3+
         MDTigvKPodf01D/oV04VtJd2bGlnPamrwIwJH3DFREYG9t1z4RfMTFqeYo6yeUCA4PLn
         HgcD+AYOvpZJsVdp2NaHCWl3euYjTNIChUQ/iqqq5OlEBnLJ3IwAr1b/EOuz142nB+PJ
         9L1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830367; x=1797435167;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L13MVKKlwZByvTe8ephP0Zk/RmmH5BXuVvI2SBZInDw=;
        b=U8SiSM/b3g7FzmPDullX7u8zZY5w5RXvlDVzU4W98qjBY3ErAsDeqeAURiPuWB+Cnl
         6YtPDo9bjNU4pEXRm3s7a/gk03GmmnObnNhh1owq2huk8fOyV5gJoVE85MYS3Fl1UwGD
         UBzsfY27ElL/K9s78TW1O3W85LiSZauv4LME3zCBZbEw/ybcoGqAJa4sSZc+h1AcEQQV
         e41OUTHz+AHGHpfVmNCke92C/p9IDvgdIguoEOKdQQps6/gju4kNHUy4tOeFBB2GvsjX
         WyD9A4Zd9rTOGIzatcSmWG9eielwU19Dv9li62aNKBzE7RqfYi9WxDSSZ1EduAk2sYRd
         pVqQ==
X-Forwarded-Encrypted: i=1; AL+hErE5nFunpiJWPxOsQSvi2eAExiYJartosTkU6HYOBYi/+a+gRDC0H/5QfqwySN7TX7Ql1uDJS/lg/IGy@vger.kernel.org
X-Gm-Message-State: AB4q+uGXPMaDVcJEDSK+DNUq9yTX09jzeFW4wIQkmpcYot6Uvzg0yiK+
	2OdPsKM9zm1UDbChenVLmwZ8A7vStCH2W4vHj9xhDJFGO4P0+4K9YKLRgdx+CCCPWzA=
X-Gm-Gg: AZFdTZdskahrYoGD82uFesGwy0GS42Yom1tJhjorIIKr0Bfv3nT4eGiZG77b596Va3Y
	pGbwknkUjUsEtO/NxF4OkDG8UnBSgGhQLvDtwh2LrEW1PKUUz7gXGVCL0o5NAjjdVQSTVjI1yKZ
	KuX3mGlgDxifSV7cVhrz69JOLwhUd31yNAU7KvB2nxX27vI0g7WxLbjMVYTDXt5zGhRf15DJCW8
	NWYn4lmJLAxmXHWLlSibZ1akXoj3d6+b7/muxdViD31oEXVwfpDXrJXAmhz0IcIKvpcyQ8CjoPE
	vaLQz1/2ewaqoi0uQSqdDpDpH5T4HjJ6XekjXacHJzEvF/NJ0IqerhzfnvNiksj0qX0zA/XYQPA
	T9M14KtIJrdUmwl8w6NPTALyq57UxxEn3zoHJ4LWHP9Kpzn2YE5FB/xFqxNqUbn7uorXZpeXuB4
	vHFfYnMGhQ1l553MuuOB+I1Mn17TCsH/VKVFXPDdi6mn6oUtA/mnE2gi+C6WFGW0dZ+YB7QUbPx
	gxyr4rospIaSH8YZNFSBe7EedLFwEYyJjp2W+pMKwn1IvIQ2F6kDj6HK2j5M1bk3rDbHgrrAXmw
	TdtccPUDi/GaeJA0fnEgnUHtI6jBHzr17P22ouWmUE7b8TZbGfe5YZHtGzuUVl2AXZiaxcgY
X-Received: by 2002:a05:6000:1887:b0:4e0:79db:232d with SMTP id ffacd0b85a97d-4e079db2366mr5658005f8f.37.1796830366792;
        Wed, 09 Dec 2026 07:32:46 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm7294179f8f.2.2026.12.09.07.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:32:46 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 09 Dec 2026 16:32:43 +0100
Subject: [PATCH v4 2/2] pinctrl: qcom: lpass-lpi: attach all the power
 domains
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
Message-Id: <20261209-topic-sm8650-el2-pinctrl-v4-2-5b55b500d0ed@linaro.org>
References: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
In-Reply-To: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1448;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=VDxNc3Bf6IJGiAW9L/ZRGX/fR5dFMx0JgmGoy005kLA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGXScjAKE951M+wueS2+QBEKrpG1UBsxZjfAQMo5d
 GFnTxvOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxl0nAAKCRB33NvayMhJ0QDZEA
 DB56WNWVWQpdWRvci3iJHpPhNuAmW+tuTtoBefU8Smsj8fW2Z/aCZaew8cYixadOiXMYc6ZA6C0Qnf
 RPARSDhXgeb/5yM0fuLkfK1f7lq+VleCm/WM6dmj7AYgPs8D+XgnxnDJBw0qIL7QzvJxie7xgvuMLB
 aE0pHUJ9FvuqVQJN/rNoCFmjvv465sD+uIGmdsbwnTgJWUh5NfugWoBZSUjV3S6dZGo7ZpJyZb71qH
 vmdupJITTiH7zi4RFD7Tnnbe5PZYuCAl5L0hRuuAAkUI2GOyaIKwMwo3k1EHi0dpHb/qqeTlhaGOZP
 FEIzbS8OUPVxCaBFsRdvrBk17NjiYaivSsEn/05kbIOW6ux+VwEAx6PwYBNdWPSgh8zRFI5KpHKwBt
 uBz3zaTeQ06MiAeNvSNXnIPJ7y3Uo/79Y1OtQr2G/8KiPrG+AmSIUbpJyZFcPQcMKnKpyOA3hMZCa4
 9uQmAJ01+jDd9lehQTlA7BDFTD6d1CPCDhHfg/qVsOJDZZ5mmk4UPRhVeY8aaCLrfNPCiq07OUI2gD
 hvUClawr4VvC6oFFypV0jpwcgnwgUQIdOTNBw8A3mjj0Dk26VA0TQiEPbOTlNTGuPlaem3aGB7tUBO
 NCoy1uHTqr62zrBV4ibYiKmo2robT9VYLDdWy9boOpHQ8r4VBHpVA0OJUMBQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

When the LPASS is not handled by the ADSP firmware, the LPASS TLMM
block lies in the LPASS core and audio power domains, but the
driver core won't attach a device to multiple power domains.

Attach all the power domains with devm_pm_domain_attach_list() so
they get powered on when the TLMM registers are accessed.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index 02f678fa75b1..589f886c14a5 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -17,6 +17,7 @@
 #include <linux/pinctrl/pinconf.h>
 #include <linux/pinctrl/pinmux.h>
 #include <linux/pm_clock.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 
 #include "../pinctrl-utils.h"
@@ -543,6 +544,15 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 					     "Slew resource not provided\n");
 	}
 
+	/* Attach all the power domains when the LPASS is not handled by the ADSP */
+	if (!dev->pm_domain) {
+		struct dev_pm_domain_list *pd_list;
+
+		ret = devm_pm_domain_attach_list(dev, NULL, &pd_list);
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "failed to attach power domains\n");
+	}
+
 	ret = devm_pm_clk_create(dev);
 	if (ret)
 		return ret;

-- 
2.34.1

