Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627575;
	b=HgbQ0gglIvktFRzJEtq17UsJYLSuKZvypmvFCoD+XLF4km3C+vcJkxi9Gl4mc7DgiCql
	 bwNVXxgshWDlCDawUJXYUuK2/H9HfoV+5wPGb3xc+Mf6MLTjc3GrHlGPeUUBuY30qMmmx
	 ciV6Hb4CJ+dNdJJqYgRmzkQVaQbfd1FodUXvX5zNBnAizErfSLjcvI2/NlNlLjW9oPZ2j
	 Gy3xIf1q8j83CXXS2Dg/gt7oQz8Z582hQvg5YKYTYZsqg5nbLWYttaa43DF7N84OluIGD
	 FcYj6oiBU0SzDWqHoCSn9zlzSgUodZehJyQQAYNQUhIrJcZgxm7Sa2p2a5r7CYXVG3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W2WXHEGmrhyR8GghDMU++Jbi8lxzBlPZJ/KkLmvgooc=;
	b=kmvDQpbQLs3s6sH5C8ARNNRJONYACcJIe1A1CU+qoM8HassrNg2NVFOnf0iCt0OOQugv
	 Z/5oD9k7FIum2jzvCMveNhOeaj+rJuOCv7tPRTSc4V1guRxAzQOyUdzrbE32g/MBumEw7
	 Zouem9WN3CYtYj6uy0z5PpFuMdsXsZ/RucSF7uA4bjgxj5ifLn6WQiISCGfFHgwzMQGtx
	 m1vPl/1gOmLgRIx+Mqe4rcOE0qu63IAV5sXYtZq7zVg06fGhuMWOi3rCh9xaWOwa7vOl1
	 MuF2xKzV+PuPGaOgjbSDX3w89DYDL7VpNGvgMJRBWv84iDRrlJU28wnqkFOCiOKoLKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w8G4nQy8;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32EA606A685
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F32EA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w8G4nQy8
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5a81651150so156268866b.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627573; x=1799232373; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2WXHEGmrhyR8GghDMU++Jbi8lxzBlPZJ/KkLmvgooc=;
        b=w8G4nQy8Wrj6QHNsbqafUreOX/5MpaYt/nFDxVq0lNO+fl2RgBFVn4FdZ4vdr6bO0a
         Jo/5qPdgr2uJInDl5r11CjeJlii18OB9zHs/aGILt2cyvotCm8z7nyRIjUTWNodkqd5B
         w2LmKgu0y0VwsRnqkc1BW5uvuOvmPti2QjYiN0cXLsM9BlqNGpfk/7LOhKFn2dUwg4Pu
         N+HYk8CqK7DpXFbAfUM9vf/9afN+pw7XqMOzg9A+J8UDwRHt105QmfNx6F9iDvA1b6Aq
         5PhMmLlj0E10jp4Tl5mNz2ZOf5Pf7LghR25BXyigDI+79u2H1MiCNQk1kW4FGrUcA11+
         v5rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627573; x=1799232373;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2WXHEGmrhyR8GghDMU++Jbi8lxzBlPZJ/KkLmvgooc=;
        b=AxgQiCXysOWWbqbWt2z7dMQnU2Oecnwf5QtFDGFko9T3XKMXpnt1opEMfjTD3mQz4Z
         3bSE+rCvf8Y6sYoZc4Ijaxxs6Of/o3RiwQQuWzAOyGt7EGPt5JSjUoKhdL0MWvyoj2/y
         KJoK/qcvPwOHeK9LTi/971BkVoF1VnhUCHPOqjoDcwY1rW/e7gtxCxXz6Aovcn4945Sg
         stswfuu9YwjiWmkX94JJ/maoEywPUtZGap4LMocvD8T38U0iVbVHPDbHaltnoSEn3l25
         epYSRcsWqyQh8+1C5d72PO0XU9qxcEtFxTFYY5ZJ2ym162vgCuEi3KdwJxaCSHCLK0Gg
         hzMg==
X-Forwarded-Encrypted: i=1; AL+hErFcS0ddVJOSD1r5rxlW+/OFNgB4HEgP1zEIkY/0v55nWi7nvz/LCXF2YegQBefNpME7McbDGyoROj5t@vger.kernel.org
X-Gm-Message-State: AB4q+uG3bZ3zQjpxYsLSKXpSrm5Nvm3dDreJEOINjICE63CM7+wTDveb
	0iP19c0NC5zqQnAOja1qCq2h3Imwz6gpQK7rT0M/+W5d6dKgqsrd6NepzLJSntbp55A=
X-Gm-Gg: AZFdTZdS4Bd0jw/a1UjSURtDXhR36AkrXL9L67ayiRnw7QBono3mJHN5k68xAcpgmoo
	/AKdtG6N+wuZqkkZmbz0HgKV4rg4VRJ4ehfCOoxjTR+9qJNT5X6YVIRoEndhlYBgQ5eOZ5FLo1x
	G7SrqqhgHdiAIk1R3Q0oOSrNqBDRZf0ghUomF7GkxOFVJWjMU300wemP6JaduTqaeFRaE5nDhZo
	/pH+VZR5AM4TU4SviacPgc1b8ghhLVJBuhpem4PtD0e+NVJoefk1efRY4Nm6QHstgI9NT/V8bU9
	FM0/W1D8riupcTqA1HIN6W670EJRtZ9nHVdU4c/PwiHeweHFmJn3xRe2musqz2FCJkouIR3+atw
	1rRaRniKTWw+A5NbalEm/xgr9Gd93Pzl7mNagtetJaiHO++uTE+cLGgRwnYMOCEfwerkEPfs0F0
	itBDOz363vsPMADbxKmFvqgJ49sFLxCKfneNw3c9HPpvvRtJdRwzXyr3qhCT0OISvNOxkWShaaf
	9XO+IAWgiXqjcS/rLBMzoDBKxWhShlRGrNnIUl436zgI5zGd6RFCKsyCBLcp89N/C1EHgLI86k7
	4+Axo1uF8DTXedbxTBIJfX560OtZFGTF3MwlTmWuVCnYGujcKwjP3YUIQDfL9hKFWd3JlZp9NNc
	d00bPB8NhwugSRLKX5U/Py9LMak9jfbCyz2HCWvWlB1lM0eeuG3Vk31Xnmt+S
X-Received: by 2002:a17:906:478f:b0:c53:6d61:66a4 with SMTP id a640c23a62f3a-c59ea82e66fmr1570665466b.39.1798627573558;
        Wed, 30 Dec 2026 02:46:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:10 +0000
Subject: [PATCH v10 9/9] pmdomain: samsung: add support for google,gs101-pd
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
Message-Id: <20261230-gs101-pd-v10-9-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
In-Reply-To: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Now that parent-PMU regmap lookup, driver removal, DTZPC SMC
save/restore, and optional domain-supply regulator control are in
place, wire up Google GS101 power domains.

On GS101, power domain local power configuration and status use a
single bit (BIT(0)), registers are accessed via the parent PMU's
regmap, and DTZPC SMC calls use offset 0x0204 from the access
controller base address.

Add gs101_cfg and the google,gs101-pd match table entry.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 8fcabced3243..0724f14a9169 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -10,6 +10,7 @@
 // based power domain support is included.
 
 #include <linux/arm-smccc.h>
+#include <linux/bits.h>
 #include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -259,8 +260,17 @@ static const struct exynos_pm_domain_config exynos5433_cfg = {
 	.local_pwr_cfg		= 0xf,
 };
 
+static const struct exynos_pm_domain_config gs101_cfg = {
+	.local_pwr_cfg		= BIT(0),
+	.smc_offset		= 0x0204,
+	.use_parent_regmap	= true,
+};
+
 static const struct of_device_id exynos_pm_domain_of_match[] = {
 	{
+		.compatible = "google,gs101-pd",
+		.data = &gs101_cfg,
+	}, {
 		.compatible = "samsung,exynos4210-pd",
 		.data = &exynos4210_cfg,
 	}, {

-- 
2.98.0.rc2.307.g244b56dba8-goog

