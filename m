Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760774;
	b=ciAXrYAbWP6hbV4GvuXk2gBqT6gdIQtcMs2/Iw2IE3MyPzt9/3A1Y1gBp7YwzokJ9dEK
	 kSU3m/4w3s557RpAFnioBipeZQnMJsfMlulp6TJoXCsVTOI5PLcKWHSdjX54g7r+qJtO7
	 bsVy/g3ZOGhvH/Wca2fBViqnsITPVgHZmEBBkFxMZ2+EDcoWKApMb4BLYEUmbJiX4q81t
	 7aYr6MclRKTu3PjHSHH4Knz/li8087gyh/Fr5q9oYSQ1Yo0RLIsTRnCdp1rDJjPacoE65
	 Ss1xS4dOGxGMXT37SHrMWjLaaU4mHdHMxV9Yt9kV4vkxkIAYRQ5NiLF7+7+rkpGOg1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760774;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rSnd4e1bIQwnP5GqwFKh6CBRC4vJFx7EaW2O/nyfshg=;
	b=KyttaFBbOjlEMTTM2dX45Mn6xdrv17CUjeO8Vi1nCoDugSBPqqS13XAXapLo2xul3YD7
	 XLbi5NcWaZ3R34GNTZRagQ4JkLpG7VSWZgS44yT+ZMWdogI4F4tGLQCrVRW+ivMuPFlfS
	 0m9LQxtedefOBg15KgwWh+JklpQezY28Pv9HCsEG28F9u/OpB3AaswTqtR4jAhv6mB+HU
	 SbIZYoVwDOJb/KxtrQyGxF1y8ulZencdetO3yguhy9vNbTQpMoLLv1ZViEMT8yfJJoLlY
	 k1r4XczAX8Fczt27UEM1txDDWPwesA37LoRk742tMA7j/4sKmd0nhQ2+8TyGTgGj8Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1923606A685
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 23:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1923606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id EBC35200C6;
	Thu, 31 Dec 2026 23:46:11 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org
Subject: [PATCH 01/10] dt-bindings: vendor-prefixes: Add Volla Systeme GmbH
Date: Fri,  1 Jan 2027 01:45:53 +0200
Message-ID: <20261231-mt6763-initial-v1-1-5511d03af302@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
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

Register the vendor prefix for phones and tablets from Volla Systeme
GmbH.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..8507e77556f8 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1909,6 +1909,8 @@ patternProperties:
     description: VoCore Studio
   "^voipac,.*":
     description: Voipac Technologies s.r.o.
+  "^volla,.*":
+    description: Volla Systeme GmbH
   "^voltafield,.*":
     description: Voltafield Technology Corp.
   "^vot,.*":
