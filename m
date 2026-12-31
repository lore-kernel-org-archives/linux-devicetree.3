Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750336;
	b=RT+GsJrS2PvshZkWmIIhSQcds7doMU6uFquVU/2m5bGf4LhCt5wIQWq4UBR96nTQKdOF
	 4IdANUHgL6wCTW9DCOnPkM7c0P6W1aIZHKO8rOqHDx0amz3N1xdsDDPvDY2qmajCFPYGC
	 TIl5Lqxvdf1vSpQyYy+bzT+wfua52eQ/YY+Gd/U4EJ4OGHRpIwuV7ygqEzEt0bp+FLhLb
	 Xa6t/gc596IUwYto+EZrHCWISULdYONMbve29WElxjMGRLlgjx9Vxlelz484WrKXNEQLZ
	 89TkUEfkmEsgVAN9ZvwZh7/pW8Tl39O5VtOK9tQk/3/F3dRRw6ZZHCaJBwvdcAHi1yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9BXiz4GbpdOEKFAvj6XF5YK4CvaYRQ73v9S3cxslMj8=;
	b=RODVgdVGytYa1uE6IZO5lH3yl7OLpaHAwXM9DCis3N1M1APnn15W3iHlMHJ6tBkcTRVi
	 xoY/sZQ8mwawxKg4ko45A9JQfjeauOCP9iwlC0iaUBDr2J15vZoPQmaTzxs3Jn2ArBpAe
	 1FWDxqp2/OAdOJeziouvcxfedWnssL07eTPapDwaQ17/c1UwWUHDRjIEuWC9Ylv12L2V/
	 yiENsJCqnYoTRD1Az+fXauWD9vVyDzx5giaKZVLyjmBM8KXuvsy7qy8c9fXnIepY92ln4
	 iSELm35apd4Y4jN0Lz7jk7Pf+DcgL2ulSTYpbgkI4JDGl5NqFuXqUgWpCFyrxq74mnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=S7LViLhI;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4425606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 20:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4425606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=S7LViLhI
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efce145bdbso4960008f8f.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750334; x=1799355134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9BXiz4GbpdOEKFAvj6XF5YK4CvaYRQ73v9S3cxslMj8=;
        b=S7LViLhI9OIDcqlv82y4KOKqLg+mu50BHXXj12JOdoprIn0q4ABAtz2lA2+nCbcas2
         bP0YrjDbFdvXfCVCZdk3aX3KmCm27+YNtFBeHvzRIVqJWK2AZWLBxPmR7zIGzIPiv9KI
         du4BmhA+FvYpAdvnnWkmQkwDq0rgRE6WMGBAPl3ZMFGUf43B55bniKBIH5RGniw8ns5f
         VaXPkBlIiecj8fNOiSubOXzBYdQ15XJyNtcTSWUfjlyxtWXXI7QauF7u29Zi4UkUwKFi
         SMizPbe+JCZmLEx1zX+KDK20cvl/5BG0nBeFd9dJY6NFHeUerC9B2vIJGyt+IhbTSBq+
         VmuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750334; x=1799355134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9BXiz4GbpdOEKFAvj6XF5YK4CvaYRQ73v9S3cxslMj8=;
        b=CuNSImhQN/ar8VR42qk2W6nrXUklLjoorIU0ELheSXzNtw+x/ZzvMkvPHUgzAKRc0A
         zZfqpphUvKM7oTJ47gh42cPwyB2db43pDQ8mMHjQk07NcVDhN1oMvc8nKom3Cc53I3x0
         4J80WbUyuvf147rGkPsdWhZ6p7b68rX6RxgU7sVsy867wvMijQc34xAr6T2co2F/Spwu
         pQr4WNC8IaCV1Da6WjsVZEZ6xIeNyosjz2S8adeu298MbehWCWvy1o8gudfirk9mPg5/
         478yiyoqEOC3tarOHV0W0OK9XH0eeyKiR1wN6gvtIykLgWM30zoFrzpG0TPgA0chrsvP
         b52w==
X-Forwarded-Encrypted: i=1; AL+hErG0xFYaqbmDi9VnasNA0+IxELxgJN7tW0ETe2TJQ6kO8u9nscbF7mkZUQvACvO2Y2iWDwf6DZPQpRWu@vger.kernel.org
X-Gm-Message-State: AB4q+uEb3zrZ+YCJwU+2ZHBqqboyYTi02YgTUu9ps3CqxT3KjzxynIxX
	C2f97N16efOcYqxU2egHccHHke34IG7rhuMnt1wWWVVRCVrnsBfDE80RZFeRzqGQtWA=
X-Gm-Gg: AZFdTZeo8mCHZsTJvmFSukLFZz885l82qH2JZlP9B1gLKukaua8Qe4VFRfvBbNkaH4m
	dd512lynE8p+xnnIgaNzRfypd57oIq0RhYezsSQpT1hpwfck3CboYGwp3lYlK5bRNhvAg8DG97p
	34Z1jXp8QS6QCNX5CrH6SNbJSxdKMGTcDZTKxJ7loaFc0dAGwXUpuwkqghjccBJL0LxJRc8FQU3
	CrIObQQIeNV2gVGsgBbEqbK8G4wuFFzrtAYFiOXUJ7Yc8d34Hn5sUuATsn77aLr4jxLLSyTEOqX
	+4lLIu0m44tOliKCuQ6O72F80KFFJM9ad4jnXujSL8FjYKcBFq8+beAgEOf+XztWZq2y+/14Z6O
	IH2bBhCMpM8PhhiiTyou1hBNfYrecDPmJxt0CIuT1Yvim9CDWia5e5WxyuNznaq3gzJWTiHriWL
	uJZID7+yG3uPdECbAf4XTYStWbQ4foyOqOrlB3agMW7IjQkJZrgHQxCFIVOrM9NYMsAlNyl4OiS
	C18vDKIKgGOTWMFWQnlue9IaWZH2Ak02elAFShBfwxX6cTKrmBbi8le/YgQtMlZZpzkMdC6XJxh
	vXimdD7C775MsvQ6gPzyvLqpyTZ86yvj/sjFrp4EScYgOlS6RtCd2VifGht4H5ZjdvyRb4Z51Tc
	z+oaCb5MwfqEDxfHo14If4lPQjQ+xGRaMPAww8mbCz/RrrZy2GjvFht9IkxaMAtLNHmMevrtLym
	7mfElb9YZbSq/kAPAiT5kUlcrebUsHxApXZzRTErZI
X-Received: by 2002:a05:6000:184a:b0:4ef:df65:eddd with SMTP id ffacd0b85a97d-4f005ffb968mr50230269f8f.28.1798750333716;
        Thu, 31 Dec 2026 12:52:13 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:13 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 0/4] mmc: sdhci-of-at91: add LAN969x support
Date: Thu, 31 Dec 2026 21:51:14 +0100
Message-ID: <20261231205203.1472700-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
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

From: Robert Marko <robert.marko@sartura.hr>

This series adds support for both SDMMC controllers on Microchip LAN969x
SoCs and enables the onboard eMMC on the EV23X71A evaluation board.

In v3 the driver kept GCLK running during runtime suspend. Sashiko
pointed out that probe error handling could still gate GCLK. Forcing
a deferred probe after enabling the clocks reproduced the reset timeout
on the next probe. Unbinding and rebinding the driver worked. In that
case the SDHCI core already resets the controller on removal.

Stop SDCLK before a full reset and reset the controller before gating
GCLK on runtime suspend or probe failure. This follows the workarounds
for similar SAMA7G5 issues in DS80001016K, sections 21.1 and 21.3.
LAN969x can then use the existing runtime clock management.

Describe both controllers using the fabric clock for the bus interface and
their respective generated clocks for the controller core. Use clock rates
suitable for the supported SD and eMMC modes, including 8-bit eMMC DDR on
the EV23X71A.

Tested on LAN969x hardware with an 8-bit eMMC operating in DDR mode.

Changes in v4:
* Drop the preparatory patch for conditional runtime clock gating.
* Stop SDCLK before full resets on LAN969x.
* Reset the host before gating GCLK on runtime suspend and probe failure.
* Drop disable-wp from the EV23X71A eMMC node.

Link to v3:
https://lore.kernel.org/all/20261231174601.1011498-1-robert.marko@sartura.hr/

Changes in v3:
* Replace the preparatory clock management patch with Claudiu Beznea's
  implementation.
* Adapt LAN969x support to the new clock management implementation.
* Drop the SAM9X60 fallback from the binding and both SDMMC nodes.
  Sashiko flagged that older kernels would gate the LAN969x clocks.
* Drop the EV23X71A QSPI patch, which has already been merged.
* Add no-sd and no-sdio properties to the eMMC node.
* Drop leading zeros from the SDMMC register sizes.
* Collect Reviewed-by tags.
* Rebase onto next-20261229.

Link to v2:
https://lore.kernel.org/all/20260907132617.1198548-1-robert.marko@sartura.hr/

Changes in v2:
* Add driver support for the LAN969x SDMMC controller.
* Add a preparatory option for controllers that must keep clocks enabled.
* Restore capabilities and presets without unbalancing clock enable counts.
* Use the fabric clock for the SDMMC bus interface clock.
* Configure SDMMC1 with an exact 50 MHz generated clock.
* Keep the SDMMC nodes ordered by unit address.
* Remove the unnecessary maximum-frequency property.
* Retain Conor Dooley's Acked-by on the binding patch.
* Rebase onto next-20260904.

Robert Marko (4):
  dt-bindings: mmc: atmel,sama5d2-sdhci: add LAN969x compatible
  mmc: sdhci-of-at91: add LAN969x support
  arm64: dts: microchip: lan969x: add SDMMC nodes
  arm64: dts: microchip: ev23x71a: enable eMMC

 .../bindings/mmc/atmel,sama5d2-sdhci.yaml     |  1 +
 arch/arm64/boot/dts/microchip/lan9691.dtsi    | 22 ++++++++++++++
 .../boot/dts/microchip/lan9696-ev23x71a.dts   | 11 +++++++
 drivers/mmc/host/sdhci-of-at91.c              | 29 +++++++++++++++++++
 4 files changed, 63 insertions(+)

-- 
2.98.0

