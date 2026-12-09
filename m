Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847838;
	b=oOHVpIrfQdaav7lJQkzSYlp+H0BFdLMHQyPsxeJI/zHqqYzVx5zyJohhMGMzykpG6Rb8
	 tlg8CrDTp3vygVnDFCqTzT+vvQdgKvspdlNulQMZK27zSEn2orQgl0E/SfKT5RlX1tiBn
	 bSXJgz5bbCMnyhVnq+EkupkEgOY5W1irUAbHvJfKEkIg2as46AxRqt3nOBHp9jRQQNHon
	 5TB6O/JyOYGOkHCXPKw33J3rbXIM7InppIlRFjttN2nBf63NL7TbHPY923izaFH/5rmZz
	 r8PAtQyhvajGNI/fhWK0GCP8X1l+hUrVsEcd3e6+mz7maKbNNJNjuNJuiuOQBWFAgzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fCVdKtyS4MbsTaYWHbqYUv3zLSLV1n7U8OgZHqiTnpU=;
	b=jyP4Ip9DZowZdjZ47+4QU85KnSjULtNlFSqijOdvrUURCkMUTnFwr3Sz6KbMOahK8U5e
	 Or5mxzGXRprSemGSHB4qGiJ4omAQAeweKryY38+NzAqmCN5utU2HYlZvRnh+uyxQcn9dw
	 8RfO0UmKzvHUCET49IAtVfUf/njpQYVs3pJX+9yQq5U/hyyqNO69R6tJvexvRjmDT2a0u
	 KDWneXuWv5bUtSMiDfhN0S0JFMxWVDEzb3/V8nTOFmt5UqBL6tfjtQFZYjTORjo8tNfwL
	 oChR39LaWPST9qKwKpHM3aD0Rn2bybEiyBzMvEQ/gcnYG14x2F0yFXdWnBPR9EkXhPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=0PfBfef3;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B23A606A32E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B23A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=0PfBfef3
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4a77761ff8aso892173fac.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796847837; x=1797452637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fCVdKtyS4MbsTaYWHbqYUv3zLSLV1n7U8OgZHqiTnpU=;
        b=0PfBfef3aHveePOn4yrejAbZhTo2yTbm3NRx9wOkTvXzCOieW8mmJ+lpYSNPQoThA+
         8HNx/LGpO9bA1yumfdh6gzOTqlsuotfWDMFz1p/1qkcYHGvJ5naXKYedF2bMAYlVEec6
         CUBu1u3TFitxxUic6k1UivjtbEy+LrppSJR4eYwOHdNIARmJqUoSKDtpe/d5dXxRoide
         P6TUloqtdFShS9MArtFJWDFWe83RxojQoFB4dlqHfCq3c+Boz1TEyxbves/iVdxFQl3y
         03FYYiCuXvU8Jqa0jBh3RtTEgt8mU3bieRBdVkTx5Hg8ZNNjGme71iDfdu4JL7FOLDVH
         MXWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847837; x=1797452637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fCVdKtyS4MbsTaYWHbqYUv3zLSLV1n7U8OgZHqiTnpU=;
        b=W6hauALhUdR/qSxpy1R1uz6zieBCpedjRLdIN/vewn+lkKHNAHb6j1BHZKvXxZw5Zc
         VyO6qKECPRJbEph0+rv8BdOTlcsw6h1RgOfI6TRG/j1EzIwYxx53giN6nsDanyG9ZegP
         bM9FFoqHad9SnNfuY85SQm7I5VRKM1e/UPjNbVDruhJ5g7cFDwlGcPmCizMozyT4UCsB
         aYXn5gSA35MeGQIcFmTEGSvnelgVx2+45RfwnnfzzF6eI6k+oF+pph8P1wew3fiHU5GS
         6TRb64AF1l/ZaRBDN39hDDg89IzLUCyLvBTg7y1KF5gMg+Voe2spdpdzL2BN3nJ4su2y
         AY0A==
X-Forwarded-Encrypted: i=1; AL+hErHWR/0LLjfCXY87IoklcdXS00wCd6Tmdnv0sS8qxfMoEr1t71I8uWQH1nvD/xVuhVQrA4A4aQdIdAYe@vger.kernel.org
X-Gm-Message-State: AB4q+uGQwySnvclvfIVlWJMCLyFpMrFZi+qrLJwxBsZburndYlVcSOTs
	heBd7DD+iUoDxwdt/mq5+xDuPKwd0B0p7nQDZjLevcl6KrDDD4bg5na5EQ3cjHUP4N8=
X-Gm-Gg: AZFdTZd8HeoHnDDpnNpDjbs8HZ1Ho6s4fUKqUP5lCMN6ZBClFG/YNn2XJm1A4b9CHcD
	0gEVn11o20bSNRdG3JxhmiztAVSN738MkrmlCIvkbGkZeVPq3J/pliM6IHIiUyxonli23Wuh+fT
	mDFx5RpTTRL7aY6uMFjQFKJL4fpCTaYnswywBj5oA7JuQih4xHI4AP1UPRXanfKSs4johQYt1iG
	dASktJsad8bWq0KK02VSp/vUFWHLZ1q76uAUYvoc+F0UewYFMp463oFSYKEhqHE1SJD0M2bQ/8t
	lh1Nh/bI7RkLV0iODMUkzl3tf9UnzBwQjfcQbIhstyLEH3p+/J5FaGip/pZsTgGXXKsaUt+nJ2u
	PWJgJiomjv8fUOaqXEirFeeRPCV9Ruxm6adZM+LqhYAp0VA+dFhjVCZHbYbkH+t7Mm/VQkwVI/e
	Uo4x8R0wv69Zj7MvGwE0cFctn1zwzmxXx7fZJCbbIFbFxisJGCJq9R6zf9mVlg/Atik/3LX1Oza
	HX9+PlAuJ3rvCNvSelNYGB3ST7JqqGNI7QRKhtrLW+r/rLwAjsoSeQS48UuZumljOZoxHtYG+aD
	8d/atBkG7s/X3ClFEKBRiTs8HD/aRX+pCUNU
X-Received: by 2002:a05:6870:56a5:b0:4b9:307f:e4f6 with SMTP id 586e51a60fabf-4f50694ebdfmr3046881fac.0.1796847837333;
        Wed, 09 Dec 2026 12:23:57 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0647f2bsm2743147fac.8.2026.12.09.12.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:23:56 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: tglx@kernel.org,
	radu@rendec.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: p.zabel@pengutronix.de,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	danielt@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] irqchip: add TC9564 MSIGEN support
Date: Wed,  9 Dec 2026 14:23:51 -0600
Message-ID: <20261209202354.2239914-1-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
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

This series adds support for the "MSIGEN" (MSI generator) interrupt
controller present within the Toshiba TC9564 SoC.  This device
collects interrupts generated within the TC9564 and forwards them
to the host as MSIs.

The TC9564 attaches to a host system via PCIe.  It includes a PCIe
switch with three downstream ports.  An embedded PCIe endpoint is
attached to one of these ports, and it implements two PCI functions.
Each PCI function implements an MSIGEN unit.  Access to the registers
used by an MSIGEN is provided by a PCI endpoint bus, which exposes
BAR4 of the PCI function it is associated with.  

					-Alex

Note:  This series is built upon a clock/reset series that is currently
out for upstream review:
  https://lore.kernel.org/all/20261209141839.1235590-1-elder@riscstar.com/
These patches, along with the ones in that series, are available here:
  https://github.com/riscstar/linux/tree/outgoing/msigen-v2

Version 1 is available here:
  https://lore.kernel.org/all/20261012190245.3988619-1-elder@riscstar.com/

Between version 1 and version 2:
  Devicetree binding
  - Added clocks and resets as required properties
  - Reworded the description a bit
  - No longer use symbolic values for clock and reset IDs in the example
  - Added Lorenzo as maintainer

  Kconfig
  - Added a missing dependency on PCI_MSI
  - No longer depend on TC9564_PCI; instead that Kconfig option
    *implies* TC9564_MSIGEN
  - Added a comment explaning why the GENERIC_IRQ_CHIP dependency
    is depended on rather than selected in the Kconfig.

  Driver
  - Now use generic_handle_demux_domain_irq() to handle interrupts
    rather than generic_handle_domain_irq()
  - Now define a irq_pre_redirect callback, masking interrupts
    before they are dispatched to a (possibly remote) handler
  - Now use guard_chained_irq(chip, desc) in the handler
  - Added explanations in the code about the device being accessed
    via PCI, through a PCI endpoint bus.
  - Initialize two struct variables in the probe function statically
  - Added a MSIGEN prefix to the names of some register offset symbols
  - Aligned struct field names and static initializers as requested
  - Re-wrapped the whole file to use 100 columns rather than 80 as the
    approximate line width limit
  - Added Lorenzo as maintainer


Alex Elder (1):
  dt-bindings: interrupt-controller: introduce
    toshiba,tc9564-msigen.yaml

Daniel Thompson (1):
  irqchip: introduce TC9564 SoC MSIGEN support

 .../toshiba,tc9564-msigen.yaml                |  71 ++++++
 MAINTAINERS                                   |   8 +
 drivers/irqchip/Kconfig                       |  11 +
 drivers/irqchip/Makefile                      |   1 +
 drivers/irqchip/irq-tc9564-msigen.c           | 234 ++++++++++++++++++
 drivers/misc/Kconfig                          |   1 +
 6 files changed, 326 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
 create mode 100644 drivers/irqchip/irq-tc9564-msigen.c


base-commit: df69aadb2d0ce8e7d73e903d75cb4cf5c2f758b3
-- 
2.53.0

