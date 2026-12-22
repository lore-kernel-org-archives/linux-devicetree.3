Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969097;
	b=HvncJWbZSDu1JwzQU2SXe370JX0OlntEVAeTvV+uPRnvfIh/AMJHnTjuNlCNqXmYWXYe
	 knqnM1eZYG0oTNfV51n7I0iPTnRzly/J6afjoLxF8SyhXVjEPFd/9T8HRmnbH/iNEJGBV
	 7IDv8WHAgEzy2A69TNa7zwmpIqCOQJULuaulSp+2JtBO6zkrwIqFKoduROm0NyGw9NOt4
	 lLpHgBy/phnhl1O60gDg/tFJsTq5MhphsZA/0XGVJrP9gPIibU0tW72dJ2awpKxCE0TzA
	 Pgy1tZM7aN0Urr5PTxlDUZ1EB79RZk6jbH3DmQWCFQIXmh4Hqfb/0U5ThrtNXQzIOEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969097;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HRYOEHOaYizGMfSvCu3P679WefoiPIA1MdL7d0o6LuQ=;
	b=eDluZM+zZUsFAyDAStMQJWgawSYpMJltcY32med5QA36Cl1H1eWTPJDcJBbBmqOmF8Co
	 FwckuS3Ps61hIgzE6I/s6DSnL3Ea4BXHE9KzjIe+Z7FLGISL9N3sp+UmlyAiINygLK6Cz
	 u9JmiYw6T9FO7Q61ZskrUQD+KevkvUWcpPFmlITEOMz2BiYqxjcB8RxLYeynvIej93MdA
	 5HS+jYSyCfMpQekPPfLBi3OMh7//W5f/OQZksR7Bw1a3fAI2crULrr9aSZjU6b6prs3wa
	 ouQGM8AaF9dQUu566RFbXQQ1bPKBaGenKx3p9BtnQdPu7L5+g9onVVnlYiIxAnkST2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daika.dev;
	spf=pass smtp.mailfrom=daika.dev;
	dkim=pass header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=SVsnfyEd;
	arc=none smtp.remote-ip=95.215.58.37
Received: from mta1.migadu.com (out-37.mta1.migadu.com [95.215.58.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5E8606A338
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 19:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C5E8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=daika.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daika.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=SVsnfyEd
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lNWyqc/obH2+LKKBF877ZlsV0bIl1NnhpZQdKSaFoiE=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797969094; v=1; x=1798573894;
 b=SVsnfyEdmWGnvjvo9RMmIVXaXORX+ewYr0i1Oy9QikvUF4ysuq/sQB203TV5LnMETya4z6pN
 BVZx6PFzR9NewLOZJxUZhm4yGkGn/IAh7SuNLrTvgeoHBZF+8eIkEydhjWjG2s411his1dx62Kf
 JGI2uxys93XbX+c48whTrZ6Tjn9+rLTGRTcsGn4Ff2Vs96JpXmoORUfMGCf+bCAISjkBot/f2tD
 TvoQ6sCbK9iFN88K5wGLn6qdzIJ1wLNVFgbJ/tBV5xxXTS0BuxG/lJWPkhQgu7wsrRwIbVeltGd
 Rb0QfgwJVpuEISBr0Gkxm0wueW5FQUsQDCgys7nRvZ1jA==
X-Envelope-To: devicetree@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 07687ac3ef4bdd47;
	Tue, 22 Dec 2026 19:51:34 +0000
X-Mizu-Trace-ID: 07687ac3ef4bdd47
X-Migadu-Flow: FLOW_OUT
From: David Lishchyshen <david@daika.dev>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: David Lishchyshen <david@daika.dev>,
	Conor Dooley <conor.dooley@microchip.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 1/2] dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
Date: Tue, 22 Dec 2026 21:50:56 +0200
Message-ID: <20261222195107.440675-2-david@daika.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222195107.440675-1-david@daika.dev>
References: <20261222195107.440675-1-david@daika.dev>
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

Add compatible string for the Xiaomi TV Stick 4K (codename soul, model
MDZ-27-AA), based on the Amlogic Meson S4 S905Y4 SoC.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: David Lishchyshen <david@daika.dev>
---
 Documentation/devicetree/bindings/arm/amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic.yaml b/Documentation/devicetree/bindings/arm/amlogic.yaml
index 3c732230bfa13..3a7c488e38441 100644
--- a/Documentation/devicetree/bindings/arm/amlogic.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic.yaml
@@ -260,6 +260,7 @@ properties:
         items:
           - enum:
               - khadas,vim1s
+              - xiaomi,soul
           - const: amlogic,s905y4
           - const: amlogic,s4
 
-- 
2.98.0

