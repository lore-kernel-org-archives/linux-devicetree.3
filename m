Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739170;
	b=nd39k2cBwhtKx5qv41Y87eyhz0TW4aDFCqA7k6/dsub/kKMyIXfQEGCzxSgKqCNlGS/+
	 09eQ924hd5U1lOt/nqOWFpxFZwyp88w2lT6CF5VojmoXF85FWIDJtiSRYJxx688Ch0ut2
	 CYAJ5/3n9NGgzMj5YxDpDVbBX6b4Mdw7emThf3AfdLfXGXkPiJSQSu9ifLdmJ3nXMKSGQ
	 7ouXhvQaG+wUuGFi5PVgkoPC95MN9oNLiyk7JQSfgeA5CJoM5o7pIJ6LXbpB//is4B2ru
	 yX/0eaHzDCQb/w120DgOq93sMy92sIMFr1pzLY59SKbopYpEyG7Ntpp+7JhsU37VqsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lXUcU2EVNvWUDmoWek0ggT9XHrx9UUiPgZ94f9Y3GN0=;
	b=2t00XjTkvNxqg2s3erpKv91RB7V0PTJVC+f/GMCRMlDQ8wy46RFhYfqPxTeeLyWmqxKY
	 gBqbdsACMc08v5ie6pEl8J0rP5lov1mrgKOBr8LWh+HVNXaSAQPygT3QVqmzuk3Hr2tIq
	 KY69KBItZXUbt933u0IUM3op5vTfhX27wnNJX7J88cKXWfDKPq2bATXbYzn8uYSPIZxIG
	 w/NZ+XUeLcL39PjFz358SAFeQBIKE0u+lLzLMzh3PRYOiGhJ+NNNKdwVZlRcWemrmTDs7
	 pVPEzheCLZb2arzt/xEeAtiwbKWReUSL96URB6gpz9SAW/V4PQuP7uMDte+AEd4FKYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b="TIV2/r2f";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FA7606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 17:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79FA7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=TIV2/r2f
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so53440755e9.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739169; x=1799343969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lXUcU2EVNvWUDmoWek0ggT9XHrx9UUiPgZ94f9Y3GN0=;
        b=TIV2/r2f0t3PHmgFVTPoeBYRKYTpxB284Wpvm8FCIhK5Ldkh3qpmHZV8qIJGC0Rbdz
         w35ho3pXrSA1EUNEPc4bodPdXr2WXVxFz4SaG2sbZxwBNuZ5qQNrW5q+55Agq/4TSobH
         dtmPLd7VphfUJU/G/Ort+Ky2TQovDVVKbJ33FFk9R0g9jbgsXGh1DGon/dgOskLJ0QuL
         K69sa7QtfY9G48jPDYO3CLV+91rxryHVB2Mfyk8FrilWfHXxL184bN1dRT/VxPN5cjKs
         CQyMMF3o67x5QF82dJ7TUEaCh1CCi9+RmivUJSm8pDP7ApAlqimu64IPnVHgEEsEzNae
         Wcaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739169; x=1799343969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lXUcU2EVNvWUDmoWek0ggT9XHrx9UUiPgZ94f9Y3GN0=;
        b=X7kFN6M3XohWXEJF7u0ws5tQVsznUzGg+xj3CPY12Za9Oor/R6VJcbDoq1elVor8LV
         87lRjzZ5LMsTUQPzb6Hye5zqBLEKze5VpRppFQ6175ShWu//NT44Ue1xL1HufwXNJZXg
         AVLWWxhYFXuFx4dAb0XlZ33tTldNSiQ/aeRKQWSw5FCX/HaTeNq66DUjntKJKA4QImXj
         QMILxnNZKzosd9FFEbabnC6HRdZdVeDCWVkN4x4IeAUUx1pQMVNQJF1ChLWtvrJjSmM5
         jlUzpkvaPFzWNQavZZ/yx7NuZr17laGHfgHJ/lOu/kHYg1diO7intXrkqDojCkbF+HgV
         d4TQ==
X-Forwarded-Encrypted: i=1; AL+hErEzhpUP8OgbXV0bcwSfIEU7OKVnvs0kbcRU7GoSeEHsTNFhWly6V6VvMQP++SaMDusXBDxvv+NeZbce@vger.kernel.org
X-Gm-Message-State: AB4q+uF+jwFEbyXyLtgwDU5aHYTccv30veiKafHjN4OTQQQIP5lz/uhf
	stKdLKLLa3deCSKl7YGl2zXtgzSPSQpOa2jtLTCJ1tviewPgG5VUnSyg0OyN7cIufT8=
X-Gm-Gg: AZFdTZca7+Fqyd697lLkMiZieUM+pvGLbtsZEB3PJhySIg+iOr2AaTRNSOWmnNTVyEs
	CL4g4es4zi/+7HajJ3yjEkgbVWcIh8uV1aDcT1VGH5ueWay0x/6iX08OCrNHI+bMCYKuVHpmS0H
	jcxvm3mLNPCTFqbQcXmMybzWUZi8X6oJaQ7cwO6hMiXwizUyvT0xCxDfxDrxhLTbAMOoKI73TNs
	UeDvCE6vDkuS6gKkZvPisidaS/swjKjLE1q4ut53moKRv5rn/yHZoxgtF5uz+pO3XdadPIvZyMg
	OWI7UCWeTe6OHvQPnv0siAV9Y/sLZF7fYbGKJIwfiN8FVp0bHQtpohh/eJndFCSl0DU7IEy0ZRH
	jTvgA7JXs0NE8W6LC0lMM8skDMJnBf00sQ41wN9QDGzjbtiEdcWdmIGrwgmibjz5lOItQabwF58
	T+Kp86bUrVZvhOuIHfJ8wit0eyfe8G1YUBaHiFLAgaQG6lfl8OuVSHJzhlM99LWPtU1bQ+d6Z3+
	8Avn/mWVKUH9csUCsBZ6SXXVOoJpiZEN7BVXxwCc99GvDAyypIyBuS1lmoMZlMpM44MEVZGpI0a
	xxPVbXUoSjvifhup9NsKZpdNZq+WxvdagLjfL87Y+uet8cPuX51kjLCnDd9+hFabo+kgNlXIf5J
	PIF3Nu7o2buNldBrhpUYuHwSZLcpd7Oa0g5Gb4kyRlklE5Gxawa807mmzG23N79f5VcrPvJHGrQ
	WXo1a4NL2RgZDBQSqRU1ZStw23VbuMukjP80pzKRVnZSSt
X-Received: by 2002:a05:600c:6a90:b0:4bd:b9c9:550 with SMTP id 5b1f17b1804b1-4bdcf8bfdbfmr340754005e9.33.1798739168827;
        Thu, 31 Dec 2026 09:46:08 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:08 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 0/5] mmc: sdhci-of-at91: add LAN969x support
Date: Thu, 31 Dec 2026 18:45:05 +0100
Message-ID: <20261231174601.1011498-1-robert.marko@sartura.hr>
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

This series adds support for the two SDMMC controllers in the Microchip
LAN969x family. It also enables the onboard eMMC storage on the EV23X71A
evaluation board.

The LAN969x SDMMC controller uses the same internally generated base clock
layout as SAM9X60. However, gating its clocks during runtime suspend leaves
the controller unable to complete software resets or stabilise its internal
clock. This behaviour is similar to the "GCLK cannot be stopped" erratum
documented for SAMA7G5 in Microchip DS80001016.

Use Claudiu Beznea's clock management changes to keep the LAN969x SDMMC
clocks enabled across runtime suspend, while preserving the existing
behaviour on SAMA5D2 and SAM9X60.

Describe both controllers using the fabric clock for the bus interface and
their respective generated clocks for the controller core. Use clock rates
suitable for the supported SD and eMMC modes, including 8-bit eMMC DDR on
the EV23X71A.

Tested on LAN969x hardware with an 8-bit eMMC operating in DDR mode.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>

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

Claudiu Beznea (1):
  mmc: sdhci-of-at91: disable selectively clocks on pm runtime

Robert Marko (4):
  dt-bindings: mmc: atmel,sama5d2-sdhci: add LAN969x compatible
  mmc: sdhci-of-at91: add LAN969x support
  arm64: dts: microchip: lan969x: add SDMMC nodes
  arm64: dts: microchip: ev23x71a: enable eMMC

 .../bindings/mmc/atmel,sama5d2-sdhci.yaml     |  1 +
 arch/arm64/boot/dts/microchip/lan9691.dtsi    | 22 +++++++
 .../boot/dts/microchip/lan9696-ev23x71a.dts   | 12 ++++
 drivers/mmc/host/sdhci-of-at91.c              | 61 +++++++++++++-----
 4 files changed, 81 insertions(+), 15 deletions(-)

-- 
2.98.0

