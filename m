Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957937;
	b=k93+KqvA31zBggclMfUpuxYSrLDTkajsm5ft5FvYzmLrKeBouApDzGTFHByGZb8bJcso
	 hhzvlNhyYUmSMRKPyrtjvlojGe4HbrBuZb+BfLgap6vkcy3ImhzekyIXlsi/sCmvnF5T7
	 WSJNgqO9wqeoHEcRGaTZ0Gjhyj0fsonOnyjkWCxM61r7DuCdvvHiOqRPnsmwMyT1j5UNF
	 lq1mkBeAQLqQ0Oq33IvoTPRxzUCO7j6fBPP/+fB6DxEQNfeSnY7nljKIrFv0oL6nRqXuR
	 VeYCBDz5nfGvSsKBUQ+GBlZ6I7c8wZsijOCZoULiER7NjS6a9cqMGnidjqL758VTwNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957937;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=zBWfmfHVFqSx5plcR5gkyoRw1s3SMHFb5xKeMtQ+1Pk=;
	b=SHrHbqn536sVjSvlA5J9Gih+5b1vp8lxPryfN7eLGujnSbjoeQErKZ5D79/eUbg43E+q
	 83T59ob6AD2BRtDfFk2HZ3GeotRLKhfqGaIK/+KV9RmKpkJhyN8ti+9xqNL3B+gQ2RP5E
	 0G4/VP5mRdRcDKxc/IqyRUeSKuw9xE3k6hIZA2hd8AOLgg7FRkeWpWQGbY4LscWYVmacX
	 PesIxGsR4d+kXhH8o/yKiUixtrwn3YwTe9WasllZJkjuQtNqR0riURuaMVrOVcexMb4bK
	 MSkpxFAO2orl3O4RSDN9gPHVVaN8PmjA0nOdfAN/J3vhPsjsD7KWiRm2Osi8gfrahTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="C3bdqM0/";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D9F606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=C3bdqM0/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 29CD71A1B87;
	Tue, 22 Dec 2026 16:45:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F1A09602E5;
	Tue, 22 Dec 2026 16:45:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 69A04103C1016;
	Tue, 22 Dec 2026 17:45:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797957928; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zBWfmfHVFqSx5plcR5gkyoRw1s3SMHFb5xKeMtQ+1Pk=;
	b=C3bdqM0/KCMOpLePwUcSqushK6VptwM4j0ATFe/7x8rahbln6Bfa9TW4ZstSUJjRgTtXT0
	ouH+k2/Mb/JAD7OUjwizjVw+fvqxVnv8gMcJwz9COvj/4f4xZDxmI/1klmQRacqTYYeci5
	6tDDt83uoojWFByeQNtenyNDnX7aFACgRMfx2c3fEk3lVcZySl2ZEU6jPLIAqtqgmb/XF/
	np+it0NBr431l8CDQfJaoLnNJpGCfF98I9zhHMWPVziGL7z//9rmYBKmxEJhuEvOzVZpTJ
	6w+xdLDM5oijsEKUDNLJP/h49hvkp37RfnW1p+tpisogBhcNfs3R8IuD1oGPxw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:36 +0100
Subject: [PATCH v4 03/22] dt-bindings: phy: cadence-torrent: make
 cdns,num-lanes optional again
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
Message-Id: <20261222-phy-cadence-torrent-ng-v4-3-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>, 
 stable@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

The binding originally allowed cdns,num-lanes to be omitted and specified
a default of four lanes. A later change, as specified by the "Fixes" tag,
made the property required (while leaving the default in place) causing
probe to fail for device trees lacking this property.

Remove cdns,num-lanes from the required properties to restore the
previous binding for PHY child nodes that omit it. The default remains
four lanes; a corresponding driver change restores that behavior.

Fixes: 074e99153594 ("dt-bindings: phy: cadence-torrent: Update Torrent PHY bindings for generic use")
Cc: stable@vger.kernel.org
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
index 9af39b33646a..827f76e5edba 100644
--- a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
+++ b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
@@ -129,7 +129,6 @@ patternProperties:
       - resets
       - "#phy-cells"
       - cdns,phy-type
-      - cdns,num-lanes
 
     additionalProperties: false
 

-- 
2.56.1

