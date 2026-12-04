Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380979;
	b=ph4+AhP+sh7J0whQ+G1y7tTA6JWz4QxPjngXF+MQNkK+f12aytIVQr7y7RRhC7W6BVJ1
	 a6OjYPx73ffOXwqQetx+WtVo7FDMvUrNKwkgRnvaprW+qYo5prYSJsI4W8BMZRfNl4+P/
	 GHRtOKmLKX78pO8yH3ba6wu8LkeLOe7PYvDQJQyRe7dsN+lUns38mq5MtNGHRs0D5gJ0b
	 iI3eEHdZ1TWukUySioH16+5fb1kOPgHH95DZqPB54k1EvwJyXLC3ZTa0+dp45vzM6Cd9E
	 k7MzodvCPiGaubQ2Csc2OFwWePbnsNq83P4FpwcyYO7ZLSmpfekIKWr8O84MkVrhDDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380979;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=7r8ATRLIZZ6bSt96Xj+Fzj+7/1dVZil/X3WpdxG8mXA=;
	b=lNjQv8c57Yyaw3qYS9TvQiM1Ok6GnkWmrjNVsV9c3IZoYCBOqMj29NU994qqESVTl2cb
	 TTIueV32hFd85Ze1lPmCEGc9DQkFHFfS08gKwizaJHGLggapJFZN7W0Ee1ZUvwwurfk+R
	 DTNnS9Nk1ZbZMCMlASwQLY1BvoOr5ofPXUluhCvnDATPvb9IJcnOACixjCH+/PQa53Xp5
	 GdVRrhHGxzbwFWsEERI1gdyRG4XJEUnEkOvkCO7iupZitP7mbZuFsq1b7ZukxLarK54JT
	 5HMQ/XjeOdLn8Lsy3yk5uo5ZIZI1PWgfiyZN2hwkNrVvrqqWfRgR2tR0pY0Roh6iUfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=n4BPIhob;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5756E606A335
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5756E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=n4BPIhob
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1A80FC026D7;
	Fri,  4 Dec 2026 10:43:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 49022603C4;
	Fri,  4 Dec 2026 10:42:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4929411EA0951;
	Fri, 04 Dec 2026 11:42:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796380971; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=7r8ATRLIZZ6bSt96Xj+Fzj+7/1dVZil/X3WpdxG8mXA=;
	b=n4BPIhobC1NJ1sDf6ix+jpTQwTzpZaMOKLLj4JtwHiwuzv9eP5iJJXM3A048xOY8eUgq1h
	GkXl95kRWeM2Iwv854I67q3hOgV7Qf6GCDzigjLGrdaPha85domhXnIGPXIuW/WooU1KGK
	DxH+3Nxh3p/Zh3wD8GyPU6IQF2AENp9lMXrfe2VSzo5ZHBWfbd4xSXmsg9nnfbHVcq9lqV
	Er7ujZxB4xhVbDe0QL6ZaGBdl1NA6tXR4+eS8GnePkCYK6TyDbk0JQ4Mqgh3BbInMQRE3G
	tbP/qnoWlPioqKmleuiEy7eaAk21gw7GEI0GKMESFDTNwsPE4wfj5Z67RVweog==
From: "Richard Genoud (Synaptics)" <richard.genoud@bootlin.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jisheng Zhang <jszhang@kernel.org>
Cc: Terry Zhou <terryzhou05@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	"Richard Genoud (Synaptics)" <richard.genoud@bootlin.com>
Subject: [PATCH] dt-bindings: mmc: snps,dwcmshc-sdhci: add snps,no-phy property
Date: Fri,  4 Dec 2026 11:42:45 +0100
Message-ID: <20261204104245.1188981-1-richard.genoud@bootlin.com>
X-Mailer: git-send-email 2.56.1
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
X-Last-TLS-Session-Version: TLSv1.3

Some SoC integrations do not connect the Synopsys DesignWare PHY to the
SDHCI controller. Document the snps,no-phy property to describe such
configurations.

Signed-off-by: Richard Genoud (Synaptics) <richard.genoud@bootlin.com>
---
 .../devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml         | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
index 9e663e24defd..9cbe4da6f757 100644
--- a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
+++ b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
@@ -87,6 +87,12 @@ properties:
     description: Specifies the drive impedance in Ohm.
     enum: [33, 40, 50, 66, 100]
 
+  snps,no-phy:
+    type: boolean
+    description:
+      Indicates that the Synopsys DesignWare PHY is not connected to this
+      controller instance.
+
   hpe,gxp-sysreg:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     items:
-- 
2.56.1

