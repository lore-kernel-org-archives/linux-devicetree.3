Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172423;
	b=O15KeuhXTVklCglQfHl9CZiItMF+NCZGGQ3pvasqobcqsljOrImq9qs52x4sT9+BD8Y+
	 Q3r9WlZTqst50mVZXdT/kQDWrCqobB2g07BuoNZGrLrTSLsB+P4/gr9xNXqnjyVXH4avn
	 135YWFKhybHrqv4C7Eb8MS7A6JN1+FZRcxE1SJBOzAm8+lRvjd/K7lKqzOcvF3eFHeLlZ
	 M5aARDf7BW/gaZlB/0pAOL/YxHEHu139cXvHWGVwi+EW3KlC9YqNV3m13uGZxe9+GaLUu
	 bGX1VPkzlSucoIH0MDmEoqieqDemmepkBoy+laJcSI6/S9j2tcMh0f0QMQRxrpc5msA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172423;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=4gDPkRyuGR5ocs5txcyHYOB6+KXLTyG3h5/u7x/vCi8=;
	b=NRtjT5/SNRwUec8xD/AstizwHIvt5ITe6rCf8wFCAJWWUVCDWPq2eXS+pjHeL0sAvfdE
	 uVbjmKnBpWU3WPwaYR9lTjnLKNnRYjoNKX1Z2z+VDYQ8YWbvQFtzgF+A+OZQvyGU0L+dT
	 qba3VsYjioiHpF7x0jl4UVI0fyvQ5E/A5AEuHvIEODSp3pBukHCGbcAADqLQMfrRXAoX2
	 JHPZ6AcDZs33/DZQngUDmxifk++DnRWFDzukYgrKytnd617gznz4Qz8NWF8OJi0lUDNOC
	 7RzunUhW3K5iZlfWcM5cD5A9h8/CmngRhvZNmFiQm6xcey2ytvlopUoa107rNBAQQzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE06606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 00:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE06606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
	by Atcsqr.andestech.com with ESMTPS id 6B20kkCZ073967
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 08:46:46 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Wed, 2 Dec
 2026 08:46:46 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Wed, 2 Dec
 2026 08:46:46 +0800
From: CL Wang <cl634@andestech.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
CC: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <tim609@andestech.com>,
        CL Wang
	<cl634@andestech.com>
Subject: [PATCH v2 0/3] gpio: Add support for Andes ATCGPIO100 GPIO controller
Date: Wed, 2 Dec 2026 08:46:33 +0800
Message-ID: <20261202004636.1969718-1-cl634@andestech.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6B20kkCZ073967

This series adds support for the Andes ATCGPIO100 GPIO controller.
The driver integrates with the Linux GPIO framework and supports:
  - Up to 32 GPIOs
  - Input/Output modes
  - Debounce configuration
  - Interrupt generation
  - System suspend and resume

Changes in v2:
  - dt-bindings:
    - Dropped "andestech,qilai-gpio" from compatible property.
    - Dropped property ngpios.
    - Made "pclk, extclk, interrupts, interrupt-controller and
      #interrupt-cells" required.

  - gpio: atcgpio100:
    - Dropped unused <linux/mod_devicetable.h>.
    - Added local variable "struct device *dev" to hold "&priv->pdev->dev"
      for better readability.
    - Used devm_kzalloc_obj() instead of devm_kzalloc().
    - Used devm_kzalloc_objs() instead of devm_kcalloc().
    - Dropped redundant comments.

v1:
  - https://lore.kernel.org/all/20261116040914.368298-1-cl634@andestech.com/

CL Wang (3):
  dt-bindings: gpio: Add support for ATCGPIO100 GPIO controller
  gpio: atcgpio100: Add ATCGPIO100 GPIO driver
  MAINTAINERS: Add entry for Andes ATCGPIO100 GPIO

 .../bindings/gpio/andestech,ae350-gpio.yaml   |  80 +++
 MAINTAINERS                                   |   6 +
 drivers/gpio/Kconfig                          |  16 +
 drivers/gpio/Makefile                         |   1 +
 drivers/gpio/gpio-atcgpio100.c                | 628 ++++++++++++++++++
 5 files changed, 731 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.yaml
 create mode 100644 drivers/gpio/gpio-atcgpio100.c

-- 
2.34.1

