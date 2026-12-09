Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850971;
	b=P+aTmG6LMwhEwfkkVRKB9czsgE10A7i6WTDU2VgCu0Xy2KMx/GjDfjhxHn3fAF/tT5dF
	 7G+6X88gibNGYJXyO4i/aiNv8kdDo8v2znl4oQ8mgVMNGnRgoVk4Xy7gXjXXlzV0v3lAF
	 HdmkgybiuQ4gJ0uOcXqcr5u94S649npgS8F09NjWX2y8tRecaRQv8rAPLigz8YCqd95h6
	 LOo7qd6G3QnWCrVK6KPegF4/CP7E7ppNfVjGfs+dmiOQKGiWNlSyi4bEDt3hMkJD19yFb
	 RZ8xUI0Us+QGZ6uecFAQeWUKosnAbpkytcdD4nJXYMX+eYnbMkSXE1WaC3bNZJZyBaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tXnyWU/Li88RLL0V7Go7+vTBLxDwJfp+3gw538Lfo7M=;
	b=jGJlvApw6LhVAtglp1Xr+taWe7dx5Qm7InHNMjlXB9gZoRGX5K+sabmchV6DEZYY/YcB
	 XWtf5Cq09+65ke8Z8WqNtbNxTbB4nx/gEzWI5IfrBdisiERFpmkg7rI5vDNi1mfZYUc0c
	 r1jrswu6AHyHsaSl3ef4fbA8W0/GzdfXUaR35OMAQMCvqr5ldtZ/b5j+Py4WtQohfpe5H
	 HtPpMe0ACDB5n+rQxJzmiHvI/I2UggAd9vNE/MqtYGxwPfzRYrn/KsdcfzEnVehyaoMkX
	 6BqzEZlcG5w4+iGk0Z+TgPqrnz7GLrjwB5mlqiHRHjjoAm707UJTpcgRBVdyt8F2t1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nn4D5Vrj;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071E2606A329
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071E2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nn4D5Vrj
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3873d290514so231269eec.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850970; x=1797455770; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tXnyWU/Li88RLL0V7Go7+vTBLxDwJfp+3gw538Lfo7M=;
        b=Nn4D5VrjUgG3QmB6nkdDtKkTqYjICtVA5n8DSruyXHu3uVA6m2Dvl+b75xB7AM/4Np
         qv7qpA7t2tdemIFzEw1RYSV03yXrbXfcU+AktOAzMSxUjTdOGXOGpdcbk5wCM+20ULTG
         EnVdf29ueZGMpOK29waoXFKAvutoR/WY+uIE1BSG/rWA5Z2QcurLYtIarKFlKvEoH/5/
         8wiIXD/AZ34tfzvOjYw1PYxfbPDXwoJ6tHY2Qo6qECXdw557bZPbjNBKB3sGqG0bCa8e
         g91jvfWMK+L4pm3Gk6ObHKIwEIOkpS1uVCqqxEj1CxPe+iHj3La+yRpskQ0feFjiih7/
         qUEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850970; x=1797455770;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tXnyWU/Li88RLL0V7Go7+vTBLxDwJfp+3gw538Lfo7M=;
        b=ZXlkF5NRl0Vj8zlawTsefXf882ZRdJVBqA4CqSqalmg1w04iBzI1qNIq+XL5WYCCXy
         TNuanYG5vDSdP7zDEcCcuC7pBUB3t8uQGA6HzRr9v+YvNfxOxnVUHaBwKTadBMLCcN5K
         Z/Spn07Faxm3AYO+PHtdbcxSEiB+AB9cIWdM6o5JO7axNiYn+rzYe6vbKcUUmX4GvT9h
         +kLK9XGlemLt1JLQ0Nhud+M2tuvHwQndBMs5kO14zOXIFIUGc/VrJ94iMpG4qx6HQNcH
         RQoKmojfGg1ARpNQqE/sOE+8xYlXeIM2uslt1BBWEa+iTxrWdOkzxWBCbb9kENyNG23I
         TVUg==
X-Gm-Message-State: AB4q+uHBkrC8mZer2LZPzaNdX+E3YHZ8nZQQ8r/4hTHH4dg+zBj1Cbd8
	5t8fGU0RcRKPdfN+uwpUHTkkHbPIyc39XHQseahhAmXSeWT8I1wA5hMT
X-Gm-Gg: AZFdTZeT44cNkPN0FPxC10wsPv4NWngKCiZJr9UMez9L4fs98rSGgPopbYgi1pwnog9
	/OQJxmnMV22q27uU13hCeMdWLfuwp0ghSH+vodHgq6KPrx5CRY3ndJ78tLMyLMTfKclk9CAKAFO
	L9t1xEVxYA/Ay8UFdiAueqD4VpahludbLxx3aZ5LkIysFcyegIBjRpzy4dpPbOw/xc3fnhPlF4m
	RHEfBOdh/HAuLVWV9eIJ8r39eVC+H/xB+ADdItlCvlNsU9e7sGvTPsM203CvITLIhgVpse5reLh
	MwuWE5qcU93Ai0yRusJfMOJkfvBgky+07vXxfUt4t19JAX0N2uewmKK+iDqlaHA3z6xP/YxLh8Z
	BI4hX+13cVNntbrwNUDO+y4J4v58Gv+Q8Ye9zrL7tVPnpC/P2X/xzvd1bC1rw1bV0Tr1tYpp3LU
	vzQSzIr27jq+jB3sawDatATD0qPEIqT8tkeKF6/zg3q4VWsEjJYD9mgSjb0mbPdMu4UIDKdBZYe
	HlfIlzC71NeQlfmiXpLHi1G1HoIucMt1FOY9L7SArdHZJEmmTytVB1W4J7eOxGFhNK4mA7np4lK
	ZZCOosrWFStVeoG/qsQGO+EbySrp28GoENV73x/++w==
X-Received: by 2002:a05:7301:c00f:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-389c3b9d136mr3724977eec.2.1796850969948;
        Wed, 09 Dec 2026 13:16:09 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:09 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Subject: [PATCH v2 0/8] ARM: dts: ti: omap: fix dtbs_check warnings for
 omap binding
Date: Thu, 10 Dec 2026 02:45:07 +0530
Message-Id: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQrCMBBFr1Jm7UgmLcW48h7SRWySdsA2JQlBK
 bm7sbhz+R7893eINrCNcG12CDZzZL9WkKcGxlmvk0U2lUEK2RMJhYnRL3pDkyI6fqHuW23Imla
 qC9TVFmzVR/E+VJ45Jh/ex0Gmr/21iP5amVAgKSGlIee6R3ebFs3P8+gXGEopH5aVBDeuAAAA
X-Change-ID: 20261109-ti-omap-dts-fix-a63ad1ed3298
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=2837;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=tlisH8xlVTtaUYFs7UiFRlFeR6/0Tn0tQNLmbdEbQGE=;
 b=czIqa7dTgz39mP1VadPGbfEW/R4gvCm5AY80V3gviPHn4/KU1QRhOc0VzNu7qhgE4NJyPPkO6
 YuNXvhdDKcGDC5Ebi1Zwlq4+iH+yRXMvcaZ8nUCHsw2iGoJpH7+GWIC
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several existing in-tree boards and SoM variants were never added to
omap.yaml.

Patches 3-5 document the missing compatibles to omap.yaml.
Patches 7-8 remove redundant fallback compatibles from
omap4-panda-es.dts and OMAP3430 devicetrees.

am335x-nano.dts and am335x-pdu001.dts only specify the SoC compatible
"ti,am33xx", causing dtbs_check warnings. Add board specific
"newflow,am335x-nanobone" for the Newflow NanoBone and "eets,pdu001" for
the EETS PDU001.
Patch 1 adds vendor prefixes "eets" and "newflow".
Patch 2 add new compatible "eets,pdu001" and "newflow,am335x-nanobone"
in omap binding.
Patches 6 add board-specific compatibles to am335x-nano.dts and am335x-pdu001.dts.

---
Changes in v2:
- Add "eets,pdu001" and "newflow,am335x-nanobone" compatibles in
  separate patch with corrected commit msg.
- Link to v1: https://lore.kernel.org/r/20261111-ti-omap-dts-fix-v1-0-19022d1ff4b4@gmail.com

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Aaro Koskinen <aaro.koskinen@iki.fi>
To: Andreas Kemnade <andreas@kemnade.info>
To: Kevin Hilman <khilman@baylibre.com>
To: Roger Quadros <rogerq@kernel.org>
To: Tony Lindgren <tony@atomide.com>
To: Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-omap@vger.kernel.org

---
Bhargav Joshi (8):
      dt-bindings: vendor-prefixes: add eets and newflow
      dt-bindings: arm: ti: omap: add EETS PDU001 and Newflow NanoBone
      dt-bindings: arm: omap: document missing AM33xx boards and SoMs
      dt-bindings: arm: omap: document BeagleBone family board compatibles
      dt-bindings: arm: omap: document missing OMAP3, AM35, and OMAP5 boards
      ARM: dts: ti: omap: am335x: add board compatibles for nano and pdu001
      ARM: dts: ti: omap: omap4-panda-es: drop redundant fallback compatibles
      ARM: dts: ti: omap: omap3: drop redundant ti,omap34xx compatible

 Documentation/devicetree/bindings/arm/ti/omap.yaml | 107 ++++++++++++++++++++-
 .../devicetree/bindings/vendor-prefixes.yaml       |   4 +
 arch/arm/boot/dts/ti/omap/am335x-nano.dts          |   2 +-
 arch/arm/boot/dts/ti/omap/am335x-pdu001.dts        |   2 +-
 arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts       |   2 +-
 arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts         |   3 +-
 arch/arm/boot/dts/ti/omap/omap3-ha.dts             |   3 +-
 arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts      |   3 +-
 arch/arm/boot/dts/ti/omap/omap3-thunder.dts        |   3 +-
 arch/arm/boot/dts/ti/omap/omap4-panda-es.dts       |   2 +-
 10 files changed, 122 insertions(+), 9 deletions(-)
---
base-commit: 65f4ccf74634be22d5e57d7159d667845e354c42
change-id: 20261109-ti-omap-dts-fix-a63ad1ed3298

Best regards,
--  
Bhargav

