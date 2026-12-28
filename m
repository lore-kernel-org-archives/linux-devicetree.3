Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453228;
	b=4Ls6mpG7G1AQmi8ZURwMKd5NDvHYH4YTKVlxeEF2sDH0LOU4Sutw1h2Bg58APo0+xmd8
	 quEr/soFIUKGp7C8s0NNK3NeHgAhJA3N/UPYoEWdD1DuvoCY++EaMusf3iNFxGBWyuDVg
	 1TZfpQ0IKne4BlRJbgVi3b9zxU8sV2/V65I26D/Xo4A/D/ZMauWXdNopP52Nf//kO1sLD
	 hjChKeO+Jmq9gZqbx87pU3kAdAInUQ0NDC2FatnUvkLQLuNbYOMH5FhliNEow4yIH9hjC
	 Ang7eAYttW/TjeGh2PMKRqQPtpyPi7kcJmXDmBJE/hGvg3vRU5UC2iNPFva199XGwrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=UUnmCasigp6H5jQV0WbNANtainx9GBqfwmyxOzdgcDU=;
	b=3hESeubu7IL2Mul/XbIyIVJsISRglv1iR1aKBNmlKCwGkC0QopiabEGxOD8+1HI5Tx16
	 RIS1yGbcf9M/6xmkyDADda5tTSJceik+sHi0zqoV+6RNyJQ7pY/rI/z522NZdxYn/rZZs
	 25HCfRyP2fQma/I9InX0oj3Ih7pexDiPclGh+M2aIHOwnVUGjvu4/KIflRA759ouBjzFC
	 xMz3ZBHd89jEf3sIKIPHC4Rf/GpDV/ZsJHaupvryRsFJddXDqvM04eQmZ4e48pYf4hNQ3
	 aTIlUEivKM5qbq/DEEBWbvPs3zNug1gtflfoedK0q+HYBKdPsthxKdYOiTcp9J79Lnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EbmCUfED;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47489606A684
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47489606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EbmCUfED
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so37653325e9.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453227; x=1799058027; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UUnmCasigp6H5jQV0WbNANtainx9GBqfwmyxOzdgcDU=;
        b=EbmCUfEDTN2NkperfM4ORfzjHxV82YhfvXfBz794fC2+2MvYp/mubk7sUzSLkZvZpQ
         NX9deXUdBYoEIUYCsVKWyt7yDcF316/t9jcVb1KGqwU6r8uHjZYcHWu9a0gfQf/kMOr3
         qG5noptWZXDG700AB+SkgVFTNY9gOXna0kD6TF42kD7RYf1pYv1+VqeN3dp+6vjewbLG
         +FZ6djbYvP4KAxhM0XaJW9FRfnowFY1mnrUg7g+lp0o++GcaLr269rm8TSYRMav14pOF
         NwQXWwMkSHxjn00aytXM7dwk1vAbI6NQhtbiNI3xmHK5c0IGVP7yT28ezrFSSjlZN4Vi
         01yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453227; x=1799058027;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UUnmCasigp6H5jQV0WbNANtainx9GBqfwmyxOzdgcDU=;
        b=R+jrdvuNP25xiJgfGbJLYLSSr/RcMXHk8immIV4mkm064VK73imb/8uOmtk//tjtff
         F9NlH9JAYXURLCFJzY5JfvGR9jlwSEavj4yIYLhtBQYB97hVTtlpwDtffre/EHjZPEQb
         i58/TrCPIwI3or6vMAkZE8ohu+hfOmocniThqaoLYOwKFFEuzRkEOkeli25/pHFpbbM1
         iseAeqM0OVmnWMd90Rk8TvEYfYA4evhPEaIKLmMDiDWcP/NOlDvdtuplos/v4q/oxj5F
         1HGw6bd/vQ30ydNCoB9DNpWMu+7UMWASo28+/DcpXXyi6rhaj0sSuVzYFZEZAvNUTzs1
         Au9w==
X-Forwarded-Encrypted: i=1; AL+hErEpGLJ//C2kev4C8zgKQPE8Wxq0f9sULr7BjJ2mXCdAtK9SXVOoN7o7Y5mRRV40zUGl5NccsPLJ5A6P@vger.kernel.org
X-Gm-Message-State: AB4q+uFaFwqNw/ozo2iRD5stfq4HVHlnsVmFoc4aiHDw75X6UHqBLOPn
	MYq+JkKeFcNmC2mjZ7SKXX8bOVpoNStE1NUp7GkXO90JQSDlYjC4cK+MTiQlbhoVgRo=
X-Gm-Gg: AZFdTZesFzTTxZQgkS29hlpFs/ENV99UcHF2Xo7Uy9Rw6aqjANSDicutWmbP+dVXbMa
	nxu1MCrEk7FOy5wQLBrV+FfWZowo6vTK7cQupgvkY6djvoTuvAF8Hb3X1+k/4MorHzrezDM8eta
	oxfMHIyz9LgLlXEmG30gJ5JiPuhGbUZlpyTdgyzbJOT8706rtvC8UnrDREdDdX9rgRQ2blRmp+Y
	TgujsvavTOikZtwuG7/KInRPl5YoFaBuMUfee9G9fELLeiu16okapL/v/PJMN5zknHAFh8Ul5rv
	KIymp1zQhAQPry35d5DAB3M/jaJBVrj/SlHWL5O05h6oRJd/Q+yFgz91k5rXwRJSJ+feqaVGD0C
	dHUpgoFf7dlUEGhfm05JqzGMvPopJ6+SZsa6gv1UktEU/iNgMjoOX20pVRGdZkbXF4kj/CbSsp0
	6M+DCtMfx+NjSuYmXzpuNuPiz+B9F749xGNv4YSowaXq4CgfMq/psWBnNpdNfHj1xsnek0f2xsU
	z8gfOcytH8uMvk/cHP8jlAw4iLckU5BNnL95nry4dDS1nDVDOc6kEHpDzlQAEXF57ACve9mD3Ek
	cBYoxxSoBZzqMS7xpUG88uikSegHvwxJXiT1wPVkbqWTttopSOgeK5HOPBVl
X-Received: by 2002:a05:600c:46cd:b0:4bd:d4b0:c688 with SMTP id 5b1f17b1804b1-4bdd4b0c6e3mr344304055e9.8.1798453226604;
        Mon, 28 Dec 2026 02:20:26 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:26 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Subject: [PATCH 0/9] pinctrl: qcom: spmi-mpp: Fix IRQ mapping, GPIO
 direction and register values
Date: Mon, 28 Dec 2026 11:19:37 +0100
Message-Id: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM3QpAQBCG4VvRHJti5Ce3IgeLwShsO0jJvVscP
 n293wXKTlihDC5wfIjKunjEYQDtaJaBUTpvoIiymChFtbPgbC32crJikxS56UzGRAn4yDr+Bt9
 U9W/dm4nb7X2B+34ArJYUUXIAAAA=
X-Change-ID: 20261225-spmi-mpp-fixes-b387ada6e223
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: "Ivan T. Ivanov" <iivanov@mm-sol.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

This series fixes a number of problems in the SPMI PMIC MPP driver. The
most visible ones are:

 - MPP interrupts are mapped to the GPIO peripherals of the PMIC.
 - A digital MPP left as output by the bootloader keeps driving the line
   when it is requested as GPIO input.
 - The pull-up register values are wrong, so "bias-disable" actually
   selects the 30 kOhm pull-up in bidirectional mode.

Several of these problems were fixed in the SPMI GPIO driver before and
apply to the MPP driver as well. The remaining fixes correct register
encodings and range checks. The binding patch documents the sink current
property (drive-strength) that both MPP drivers already accept today.

Tested on a Waveshare SIM7600 4G HAT (MDM9607 + PM8019). MPP interrupts now
arrive, digital GPIO inputs no longer drive the line and the ADC input on
MPP6 still works.

I verified the pull-up register values separately on a DragonBoard 820c
(PM8996) using a multimeter.

Not tested: failing register writes, DTEST2-4, the actual sink current,
ABUS4 routing or PMICs with a slave ID other than 0.

An LLM assisted with the driver review and the preparation of this series.
I reviewed and reworked all the patches separately.

---
Stephan Gerhold (9):
      pinctrl: qcom: spmi-mpp: Correct parent irqspec translation
      pinctrl: qcom: spmi-mpp: Make direction changes exclusive
      pinctrl: qcom: spmi-mpp: Fix pull-up register values
      pinctrl: qcom: spmi-mpp: Don't cache new config until it is applied
      pinctrl: qcom: spmi-mpp: Fix current sink drive strength encoding
      pinctrl: qcom: spmi-mpp: Fix DTEST selector decoding and validation
      pinctrl: qcom: spmi-mpp: Allow ABUS4 as AMUX route
      dt-bindings: pinctrl: qcom,pmic-mpp: Add drive-strength
      pinctrl: qcom: spmi-mpp: Don't add the GPIO pin range twice

 .../devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml |   3 +
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c            | 110 ++++++++++++++++-----
 2 files changed, 89 insertions(+), 24 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261225-spmi-mpp-fixes-b387ada6e223

Best regards,
--  
Stephan Gerhold <stephan.gerhold@linaro.org>

