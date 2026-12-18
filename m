Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601215;
	b=mlLu8bs3bnKqVb6SNTnto6HcRWA+yvp0dvO0pHqBWnKwWcNPg8UCmbtuy4BfaJZLSu37
	 OXf9S8l7BqwgV6bZsb7iECKweTPwje+lijQejXQT/1PNQ69WvbrOgVmH8Lyh/wMOKDDix
	 k+V8JcYu4mNL7HBtYF22PJ8eUJN/tlqkK4j5JbgemWHshwJ1QaWP8rKhdZdjZ/X2Inxj8
	 sWXMcvJMhO4P0X68KB/Z94mgXHlMd/R3rlZAHSz0FT6897xZnjvVWwEV74dmKsccBjbzR
	 bqlNPkRAZADNQF7atBt0wGwte9V0xueY++2t11CYY5iGc4W0MBnfoPQ9hPHWXP+7lXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=smHVh7/md0rJAttbgPwzrdttOBwY9x7keP9JFvpIPsE=;
	b=H+x+GW7qxG0l/0ZoPqCnsQK7WyliLnW6k2Hqg1kogxP7k1zqsigGj+KZ+X50yAQ/jvJx
	 9KyFa+w/rYj+qSJf9/zIqpi2nPgsgykDqBNqkgGz+tWbo3T7g4pSBA9imia1NGwjH84sm
	 nraWpVJRbe07WeVUwT5KD/YR8kzAc+lEoXu4/q3Ns6HJUT3ywowv+eS/djacEw8lmCXfx
	 F0LTlY8+t8TMHM5qjPHrQaglnUNLi/b6p/zsA6oZOkLoLtl2bM9umD6jtsfNcf//zWApA
	 vmZ904HX52pIPx+WkQN0PVyeYFhgc6+g5wHnpZdnpEJOlIoPEdHN+kh6BepOXZAA5Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKeLsNxK;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465D2606A681
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 465D2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKeLsNxK
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566cf8359cso313151366b.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601213; x=1798206013; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=smHVh7/md0rJAttbgPwzrdttOBwY9x7keP9JFvpIPsE=;
        b=PKeLsNxK609lOkc+K1rRqHtwxbgTuVhxLAPPPj8FgPCp/Xo4Y+mMNSGIZFb9P3xw9s
         8HX3MUHFcKkQlXDiZXWz0XukkX5tyZA9bkzqn/6IUUHuQl9q/do3OkofkNu6lrxsc+3i
         JU1YbvrQZGkg4/v6xCMHWRwGfthjjjuHux8G6mGshy8hGyi0lyApeFkIZa1qzw7ZfSWc
         rsrVHMk9/+/Pm9ynJhmTVOnK49DBR5uu/nu2nBotlf4EcTUQx0VGQt9GGtGxg9Hh2Zzp
         YaoQVU3Qi4vCw584OlbEW9qBvSBwtXdYTB1tYRCu8/MZ0wRX+veHdBeljwtK0z6CeQZ/
         A76g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601213; x=1798206013;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=smHVh7/md0rJAttbgPwzrdttOBwY9x7keP9JFvpIPsE=;
        b=s2prtluF9gjVX/1htKAJJI47PO827esbvXM/FLiQvB0Gu5i/BTdpXJXlcguldcxal2
         HnvbMqchgawXY9M7Nih7MPGZKWTpmlUVRXj/hxxm7ryu0AkgIDaOHjuWPoVPR3o8vY6j
         3KzOUM1zR8D5aUMN8vj70stwp6qt/KdTyJLfVOKZuK6gTuBuq3QakcsHPUCm/u9e758l
         uW1fWkiC6VAVlW18kmecCkpS+zOCWdwVBL436YnmPH4Z5z18/johHK6HR3OTXTba6+UR
         4BslV8Xvrsofqon9UtGYo3fmRVMA+kotJdnLE8IPhQ6LEklBwFm7J/tqyLIcCtgFtpdj
         /Jiw==
X-Forwarded-Encrypted: i=1; AL+hErHz+etVVKgVdQ/5OsdOuMs6y+zFRv1bM5Fd7OInf8D9/cl+pZWbrLWo/0iE3vslSNhtFzl1OdkT+N9s@vger.kernel.org
X-Gm-Message-State: AB4q+uGmG6+Q3X0yz/iyxSvsITMHPB0gRMRgDosl+tl8iTt0ytmnxY03
	pRLHnYXhsTsaZ8b0HNyNHS/3zxA3hAfM4Tg5AtEHomw03NXVAZyUzw5Z
X-Gm-Gg: AZFdTZdWG3fXXwp6ORZQyHrxRf+De+0+dZo0c8xVVb6U/qFJ7yx+Iz5LcP+DLYCRjhw
	8RSr82p5g3qcND6+KEiPAwOhDWIGXJWuEzr3HAdlf/uTuHWjQUiKRdtbGFfX0goTb0QB8vDDVU7
	AkBFSIPcXKUuoy/HtBkAO+nrKjOPJShCkxuixgI3R4S/BMUCZmho9J8IwUFgNmn4p62daI9Utea
	PnBF1x3s9oAeVBl6j7WL1TAmtJAqcbL2tYc2lzhHdOTgmrWREpMzLNe2ItKuCDMZcZFyzTlCUCL
	JptZbRrEr6IIT3GbW/njhviwvPr1ezZB/q65oUvG3/5j1ZxkD7COe2/+XgDXVb8rSA2pcHeylOT
	3+pv44oy8VTC5KOzeXz12y1HW/5pRXTUYukazZmXpEXtm67c8ne4A6scYUIZUJzsz8XBYY4+MgF
	VSVI9tMDMAqwSowwqHVF359wy2w77ncXk5nCCYd+qUeVGQOYazSQKrb0nMjONskZKAY4WRFz1RI
	BC4ZPdhC6mfXYSF+1nM/MuFKqkgmFxGIR23W5NSfuYcld8fA7onXmeoodv7XmUR0y3l4RtbmHa/
	oIvKtUJCFrrsR4AqxSxvU5xK+du51F2InuNUVahk0LUHTqbsUzXNcoAMHc6pnxci
X-Received: by 2002:a17:907:d9f:b0:c55:47e4:6869 with SMTP id a640c23a62f3a-c56bfbc519bmr176968566b.16.1797601212621;
        Fri, 18 Dec 2026 05:40:12 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm262451866b.57.2026.12.18.05.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:40:12 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: sc7180: enable GPI DMA
Date: Fri, 18 Dec 2026 15:40:05 +0200
Message-Id: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NzQ6CMBCEX4Xs2TW0KH8n38NwKMsKa4SSFomG8
 O4WjBfn9iUz3yzg2Ql7KKMFHM/ixQ4B9CEC6szQMkoTGHSsUxWCnjKVx9iOgk1v0GRZkSZNwYo
 Iwmh0fJPXLrxWX/bP+s40bZat0YmfrHvvj7Paej+5/pfPCmPUJmfi+lSc0+TS9kYeR7I9VOu6f
 gBklUn3vgAAAA==
X-Change-ID: 20261111-sc7180-gpi-dma-a77963d9e1cc
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erikas Bitovtas <xerikasxx@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

Enable GPI DMA controller for SC7180 SoC. This can be used to
make access to I2C, SPI and UART peripherals faster.

Tested on Samsung Galaxy A72 on an I2C peripheral, in particular the
Samsung S3NRN4V NFC module located in i2c0 0x27. The peripheral driver
is not upstream yet, submission can be found here:
https://lore.kernel.org/all/20260811220135.472380-1-jorijnvdgraaf@catcrafts.net/

Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
---
Changes in v2:
- Aligned interrupts by the property.
- Left GPI DMA enabled on SC7180 by default.
- Updated the author's email.
- Link to v1: https://patch.msgid.link/20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com

To: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: cros-qcom-dts-watchers@chromium.org
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: dmaengine@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Erikas Bitovtas (1):
      dt-bindings: dma: qcom-gpi: add SC7180 GPI DMA

Vitalii Skorkin (1):
      arm64: dts: qcom: sc7180: Add GPI DMA

 .../devicetree/bindings/dma/qcom,gpi.yaml          |  1 +
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 99 ++++++++++++++++++++++
 2 files changed, 100 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261111-sc7180-gpi-dma-a77963d9e1cc

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

