Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343777;
	b=mBlRHItSk5x9Mjr4sV6San/yKlNVIK/pMey2dKXnQIC46/Zkq6dDI/YqNqfTQ9EM3sjJ
	 gCxKzXnjEGPtmLwGnPaneGUKmFTnJ1DHRLK/CpHeG2+V8sWtBx4/m/DeGaI7JWDqyqskU
	 DMpr3nFL755FHow5vXJdSFjlKJ+2wL16qGP3nqolh5zmYCsolo9u9GX8ARIU/Po6iLQ6T
	 6C5QzkSN0DNRXtB7hkVQPhYiBkIS8A6MXWQuA52FEaR7/2V/111TA3qDCVpaiaj5vNUDf
	 lDtbU9umTolAddQUUrPLW+76GISeWXU2iOGQmm0ztwWifSLYf/eQq8T+TjCzfnBf98A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343777;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P5O8il5RF9qRyioUorca2DJUIlZFQ58oEszHt6/+vDM=;
	b=eKrPhJ7mpWxOop15naN2rniy7B2n2jrNC+FBZSksgWIumLJD/Oo2Vecg4s4XphwEOlaw
	 q9EgA1ApyXDKSdvdb6uiCfUmG08Rd4D9yP1zd294nDqXzhQ36QdK7E8GYR+Q6cwEpkb2Q
	 zfIXesPwkbto/ItRTo5SFO0S46oRzNIci00opC0l5aaAoZMjr0135nlyUAud7HQr5baFa
	 tL0oRfezumDdy2QRXoBLuGvaC0m1VUBYubKI5/daqwQiK+HgwJrveaNVe6gplBQJ36q4h
	 y069afIAItu5a3K/H1zFWgdtfzRPLtarXYc8V7ZXJJjwicw/hvsZt47RSiN+BQsHozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=ZM5a5EEd;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB83F606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB83F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=ZM5a5EEd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=P5O8il5RF9qRyi
	oUorca2DJUIlZFQ58oEszHt6/+vDM=; b=ZM5a5EEdH/Ks7ZHJbg0iMgWZZOr/EI
	M/pEulXtQXETlpNeHK4Mpf/kHjSt71BFnSb6dGSMCc46OVQdA3ts0eBElzyJl2So
	44ole61VO+BnFIqVqYb6eOTqwB1sDoqERMCh/v7YVRrlZgYmJvjF59WQ2zWqtEZs
	z84rFmlmWuh9ehcrIOp/zRQ88A1tTb38JcOFsLnm48wDLkeKfnQrQvo+SXnkCMiy
	qsAK3Uwr5Y/cK1h0NQF8Y8vavWgqq5N+lgNmljkrOVHv+eD1SrMkFkFqNqI0NY6E
	5cODPe4T7grlNwB39kjVRf+M04YaPm0DV4g3HQ9k0CJuOGn+BafQ4gCA==
Received: (qmail 658151 invoked from network); 15 Dec 2026 15:09:26 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 15:09:26 +0100
X-UD-Smtp-Session: l3s3148p1@2HC2tKxihtcujnuH
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-i2c@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH] dt-bindings: i2c: use inclusive language in macro name
Date: Tue, 15 Dec 2026 15:08:56 +0100
Message-ID: <20261215140855.7567-2-wsa+renesas@sang-engineering.com>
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

The official I2C terminology is "target", so switch to it while staying
backwards compatible.

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
 include/dt-bindings/i2c/i2c.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/dt-bindings/i2c/i2c.h b/include/dt-bindings/i2c/i2c.h
index 0c12c38dfa2e..bbf5b40ee39f 100644
--- a/include/dt-bindings/i2c/i2c.h
+++ b/include/dt-bindings/i2c/i2c.h
@@ -12,6 +12,8 @@
 #define _DT_BINDINGS_I2C_I2C_H
 
 #define I2C_TEN_BIT_ADDRESS	(1 << 31)
-#define I2C_OWN_SLAVE_ADDRESS	(1 << 30)
+#define I2C_OWN_TARGET_ADDRESS	(1 << 30)
+/* Old and deprecated, please do not use */
+#define I2C_OWN_SLAVE_ADDRESS	I2C_OWN_TARGET_ADDRESS
 
 #endif
-- 
2.53.0

