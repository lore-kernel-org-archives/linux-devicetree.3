Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471111;
	b=g8Fbl9qF/DYLRehxGUq+sbtCRFdsUV7jrz+eRb6auNWxZPPcpha6N1nE26KPggOLIJtc
	 E/YvfQ2fbEf5loEDib3dgCF3v1UORZhVtvtGUI3Azpu0H6GJLr7CrjlNpcdCV9KtkH2V8
	 Vy6JzMOlhJcfY9BYeYMW1EVnl6t9sTqbqPJcyqaVOGBrn8qvg78201YwW0N7IvwTHnojB
	 b56rghObjKc6XP5WqgdsdfEx0BzRchA93HeHA7hZEbLyL8qqKz+fxeTT44VpZGDNzFKNs
	 M8OzWrLVATBvBzOeS6CM2llPai5Qil+cz1H8HkqGsVzzEytQCCjuhyOGWawQtuUq+oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
	b=TDzJKUG3czGeLj5mpNupSfnssdw/cWdB8SnQWutX2R6x+mez8shvRioz2iQuGjb7m339
	 hBU8mivnxjz7jjdzNLPY3/1mZiuhWX2mgwJUao/KwvE/tZ3EvKnLfho0GtmBSHHLvvM5N
	 EX9J5zWzt3QQEr2SR7zWClT4OHk5WqWxdJMBwQO/rO5KtI+PfvdW1cK6H6vsAaj8hnRyS
	 bLzuPos6EkvDja+8KRV374gBGp4L7bKswZYv5MLEkc3LdTZNyWKa07KDf8T8PJSbHeqIw
	 opIX1YqurRQIJoAkWzWAvHoSghRwv2aSsXaqN9KEfiXxJTANC4e5xmXrp+TN/qU68Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7+W7vkV;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858C9606A322
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7+W7vkV
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa5103so78816f8f.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471109; x=1798075909; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
        b=C7+W7vkVas52KGD+y6StIawbal4O3xW43g7wZyBqFFL+2hV+Dac1s5zsVa28wcv0FS
         HRSJBA72R4FK4bHhwN/jsOd19G8BuPxaDBlll3oEGd9c0j3ey7rW4FEyFxz3IEhSfFpv
         6iuuoSo0gd6/JnXWEBNW4l75bkIzHv8HMJXG7Hq4kyjvsswN3D0U0UXe0Y0hlN2nQMhe
         E0xmqXQRygzrf19Tk9NE//SCLMeu8E/+4wNTeMZOmKP4IVfbNpuYcVJodg1OpVbEijQh
         BXWsq3eUphjpPhqYOIZ9UyRaDPlN0DI6O7mVXA0Af7YtdnmJKKrPM2kkBkpdG03XT7u+
         YE5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471109; x=1798075909;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
        b=eC0eIifTlXWFyPZ/DfhfOmsi3B3zGWZVckDxOSK0Yovi00iHQboMQtmUMylnycj8mF
         SrPfvid0BRNJxDWG0F3F5qLPxMn/4vcj3b/MKsOvZWc4P23F0O23uYh//KWfii+5qOoQ
         dUt0F8d+yqkgFXTbj5ev36qrd779pQ2xlJPLLO2YVtUQVHwhfaCY4vs2BlBzeJ3EqbXl
         Ki0Acjne4Y94MsOOCrh5Rkh1ME2gh9xeMgYE1g3sISBtdHb0qQj42KgwzBC8C/YowBe2
         K7GCKKxRSg+PbWXeJyiHZFbzo0dkzyUTxjqAF3ZrqTj3hJHcNt0pyRMCMbif0YD+Ad8K
         Atnw==
X-Forwarded-Encrypted: i=1; AL+hErE8X/71Stf0XxFS4ebxdKGZCiiaASg2SrCasjmKSqBuW9na1KNCNfYAxH6LmxGZBLQVpSEJ2UdfxqaU@vger.kernel.org
X-Gm-Message-State: AB4q+uFLpt85+Fp/7y6o94cYPhIFjxiAGTjKyuWEJ3tp5DyUuwPImWxB
	Y5D3lE30JRxBFb2YxMQJFQUGNoZF1o5GTg1ExKHc1So3OkCUC5mYNRzt
X-Gm-Gg: AZFdTZcZEXT5eTh/A6oJMwvKa/Q/LvJrIue6fB5kPJD3eyT69lHXH8hMoTM7JYnOw7M
	SUyaUxFtstxEWmKv/3xMW0EQ19E4X9hVSUSTBUgoOwTEWbxPU+QDkEwxiJ0XtUV8C2seyr6nDes
	Aw15HdnHreNANQM06KjKAOnhKoBOoNQhF2WTIBZQM1O0FRNxVeUrfnyiPSjBx/LzXXvnKB096i3
	d+J+9tcO7TJmL14V87OOSpKaFM7ouf0aQJUp19KsRUM8PYBkcy6zTK54c3hCV8UHbaogG1lJQAv
	Xp8owVBLaCzzUDDZ4uSi97NejrB5ZZYlE9BejhjfAxnJbzJccR9ZF7IMF/mLwJCHv3rauNm2FWv
	EwtyemRQuxSYNbBxaheezXlUWTO2rODsrVD84fSoROW+Q3ESY5BLjkKw8hHkA7lSUsjoRs3w6U2
	4zX7BKZsMkMAxudkPJZCGzdsepJ/JXgl1XTNu4oLM8T6T0kDMVSN7+zVjrhoDiqXyFnUmGwgb6e
	7iYr+KaTXw9tEURu0gtJqeXitvoneQ/D03u8P63Sng7HqwQR8q4j03SaH4/WJ2dDLDaCKAkpcen
	6PyVGPNIBYLr7bI+N3mf5K/Xxjw8V5oNZGmGSM8QgTD946hqV7GFdZc739Vph7cD4hGC+wA/YOX
	8uBP2cmEY5iDclpP02Z7Vn9HXQhCulxED0ZpooHTUsl4/1rCepg==
X-Received: by 2002:a05:600c:6308:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bd9e0df38dmr4416655e9.31.1797471108750;
        Wed, 16 Dec 2026 17:31:48 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:48 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Subject: [PATCH v4 0/2] Add USB PHY support to Exynos7885
Date: Thu, 17 Dec 2026 02:30:31 +0100
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDsQ05+EXqWIGJ3UKSWVjCkp4
 t0bdfm9xVtAKDIJ3KsFIn1Z+BMKLqcK+rELT0IeikErfat1bfDNIWWcxh8GyjMaa69tEtdu5ez
 8YDujPCmCcpgiec77/dEcluRe1M/bEtb1D++HH6h/AAAA
X-Change-ID: 20261217-linux-phy-next-7885_usb_phy-3bfd8a70fe0e
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

This set of patches adds support for the USB PHY on the Exynos7885 SoC.

It was split from a set consisting of DWC3, PHY, and DT patches to
support USB on the Exynos7885 SoC [1].

The Exynos7885 has a DWC3 compatible USB controller and an Exynos USB
PHY that theoretically supports USB3 SuperSpeed, but is not implemented
in any known device. The vendor kernel also stubs out USB3 functions, so
we do not support it.

Changelog is filtered to the changes relevant to the split out changes.

Changes in v2:
- Use unsigned long for set_ref_clk_rate
- (from Umer Uddin:) Error-check clk_set_rate, and fail if returns an
  error.

Changes in v3:
- Add Tested-by and Acked-by tags to phy driver support patch.

Changes in v4:
- Split out PHY changes to separate patchset
- Rebase on, and fix compatibility with current linux-phy next tree,
  and fix typo in commit message as suggested by Paul Menzel
- Add Tested-by tag

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

---
David Virag (2):
      dt-bindings: phy: samsung,usb3-drd-phy: Add Exynos7885 support
      phy: exynos5-usbdrd: support Exynos7885 USB PHY

 .../bindings/phy/samsung,usb3-drd-phy.yaml         |  2 ++
 drivers/phy/samsung/phy-exynos5-usbdrd.c           | 27 ++++++++++++++++++++++
 include/linux/soc/samsung/exynos-regs-pmu.h        |  3 +++
 3 files changed, 32 insertions(+)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261217-linux-phy-next-7885_usb_phy-3bfd8a70fe0e

Best regards,
--  
David Virag <virag.david003@gmail.com>

