Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648978;
	b=IqIhodhXCO13SGRqy1Q7jDgrEmsnjsV6kr1XmWpvYbf7dlGlq8E+YNzsiyBHmmzFNY+t
	 0mIv/mxRTEfC9hV53ZMGyprSRI2v2yiqPywR1rE8gPLdczFzcI+FlsXQ42yc4oVzsDn7e
	 2dYcATMBrunC1mKFVwEexmB3jpJeUcJ2nRng2aKacB3MOuqBxdgMCzC6cl7GpkywFCSv7
	 JjQw2FpUgI10kUfAD0VqLOlK94478NGJ/6bORPh/rVJC6z1756uP7Yngs1jzhew0Jzeuo
	 tQbsAblqhWSoOfwju4/4HzGCMt/Som/vIi6Q/r7M44hmgObP988EjeH23rKJ0cKi2FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648978;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=yzkrGkKs/uCkMlQBzrLzS64A/rKPJqeF38pbxgq21Hc=;
	b=sdNB3Tep4IaVr1gQD/p+071apjmr/MEXyqJUmbEYSViqfLUhGxnnPlpAduSpiVjZG+4X
	 v1B3odK2LWMwXetb/Esdm2zE5MY2W1zyDLRF24vhG68jaB3oVapJydCeD+Wv3VZ5q4Bw/
	 5ZDcoRVknpwBFD1bFDGWSBaejszzI9oD/4F9aivG9TI0SJfQoMUPTfQGVNfIEFKZtOnM5
	 9m3+oXFtpEk/jdcRPC2xvT3X0uH0S7SpHKp9of4iPPx6jWetUGeOh9etBuhstGARNSA6p
	 nf1UHRLWVfOnRecvwW/E+nO7w0nppHxBww3FbAcG60OCKYwBES24hfK2l5/pjV3fD+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CMAb1o+V;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B86C606A33A
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B86C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CMAb1o+V
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 838B81A19BB;
	Mon,  7 Dec 2026 13:09:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 54CDC602E2;
	Mon,  7 Dec 2026 13:09:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ECF8B11EA15D4;
	Mon, 07 Dec 2026 14:09:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796648969; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=yzkrGkKs/uCkMlQBzrLzS64A/rKPJqeF38pbxgq21Hc=;
	b=CMAb1o+Vs0ua7uiRt5njFrMArZoj//3FEMxR7Hfq25ALdQWctthESTBVS56Tqc5qYf9Drs
	4hSu9oAme67A7KiBQb3aIOBoFs8rHyQE1eC7UNnvh9wFkbn8wrdYduw62cOx/LmpdkrHZN
	bF1TA9QQ9KUeBFenu36ZoN8WYbH+rG1RxgOUhFyv7eiDU11rzrldvCLHWadxM0moWAehoG
	MGSsZto6DtNJxMNNvFYYFcnWB1vgrxOK88G99RzXtm8VE6wv3DTT/v1AoIES7cTwNEo8P+
	xdXziITHu3EEi+/fmX6Zn7l2jdAi/vHWFCc/ZyrLt+bR1CtWx1AS0XdLqirCxg==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Subject: [PATCH net-next v2 0/8] net: pse-pd: Preparation series for
 supporting the TPS23861 controller
Date: Mon, 07 Dec 2026 14:08:42 +0100
Message-Id: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIANqvFmsC/2WNyw6CMBBFf4XM2prONPJw5X8YYnhMpUZb0laCI
 fy7UJcub+499ywQ2BsOcM4W8DyZYJzdAh0y6IbG3lmYfstAknJESUJzE29xDKTKHAXrpioUaok
 nhI0ZPWszp78rWI7C8hyh/jXh3T64i/vdvh1MiM5/knrCRCQL/VkmFFIUfalIqrwqsbi0zsWns
 cfOvaBe1/ULDatmVMgAAAA=
X-Change-ID: 20261102-feat_tps23861-efa9731f0151
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: roman@damex.org, maxime.chevallier@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com, 
 devicetree@vger.kernel.org, 
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

Support for the TPS23861 controller spans more than 15 patches, so this
work is first sent as a preparation series.

This series introduces new helpers for conversions between uA, uV and
mW, adds VDD and VPWR power supply and performs some cleanups and a few
changes in the TPS23881 driver.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---
Changes in v2:
- Update the vpwr supply description in the binding.
- Rename the helpers
- Move the sleep out of the reset
- Link to v1: https://patch.msgid.link/20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com

---
Kory Maincent (AddSecure) (8):
      dt-bindings: pse-pd: ti,tps23881: Add VDD and VPWR regulator supply
      net: pse-pd: Add helpers to convert between mW and uA
      net: pse-pd: si3474: Use new mW/uA conversion helpers
      net: pse-pd: tps23881: Use new mW/uA conversion helpers
      net: pse-pd: tps23881: Clean up register defines and comments
      net: pse-pd: tps23881: Factor out power policy configuration
      net: pse-pd: tps23881: Use fsleep instead of mdelay
      net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

 .../bindings/net/pse-pd/ti,tps23881.yaml           | 17 ++++-
 drivers/net/pse-pd/pse_core.c                      | 28 ++-----
 drivers/net/pse-pd/si3474.c                        |  6 +-
 drivers/net/pse-pd/tps23881.c                      | 87 +++++++++++-----------
 include/linux/pse-pd/pse.h                         | 34 +++++++++
 5 files changed, 98 insertions(+), 74 deletions(-)
---
base-commit: a7814419a0d14b744e01cdb6f3b5ca79fff15c77
change-id: 20261102-feat_tps23861-efa9731f0151

Best regards,
--  
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

