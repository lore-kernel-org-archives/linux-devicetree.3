Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510835;
	b=rGXlRyGiCKQBZ1QWepxyP9X8vH1XO9yW50yOVv+q2/BJ1CPjtmcM9x3ysenKhQcT6jE6
	 r1cjxbClmGcZd9uH2S1xqvzO30WWN4MyglAt6HoestX6wviIqkUSDRibcGbOQ/aIyVGHw
	 FKoF+auTRajhhEF7/zHe97ZAGZDZGKnefr9qltGNQVEeQBaGqE5nnf+pgqEkByELjjote
	 TgnI9sHfsFpUv80mEvTQookDyl08nufi2KYtoQ40rTfIDRYfd3K8qEp7b499QXbcrgIvU
	 x4J8UJ5eW9ix4/dAvjns+TbotOzYFTlixPtP+dqIFHFUPZ5dc4fjg4CzmMwMrYw3vOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510835;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A3okMozHNJ6xoNevjqqX2KsOSxUrPW/P3lcsdXfSASQ=;
	b=TVcqgXs3Aay6vMPUNAueD5RTVffriI+ukfPvcNXpv1xfCCadWe65wZX84ke8rtTL/AdL
	 BSycGFnzULBC5wRW4eZIakyuFl+rRfno2LQcI2gr19zTDyIjqMntfwEB+HrGdb6aHPQrk
	 XCYjEetfvK7ndpI1uQBAj6HqO+q5hxTVqA9wtfIC+VH5tW6INONoQ5RRJQb+4MxmTJgBF
	 fLLQEw/lf8/brKIg4lZ09yKzdQkH88BEFLmfJkpVlYpaK3Qk3TvqykSs+41b83G+WyB00
	 9ojd8HeWvQskRApjd2xQtLjBAKwVbbtXsGwHvvkxGvEa09daXQS+rXmz5zzfccUkYXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daika.dev;
	spf=pass smtp.mailfrom=daika.dev;
	dkim=pass header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=kWCnaEvD;
	arc=none smtp.remote-ip=95.215.58.195
Received: from mta1.migadu.com (out-195.mta1.migadu.com [95.215.58.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18B9606A337
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18B9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=daika.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daika.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=kWCnaEvD
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=A3UZCRlNQtj4c/6phQ0YNM/ZiicDS5jzTdjCZb9MnP4=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797510832; v=1; x=1798115632;
 b=kWCnaEvD1Y/uJybMyQZJRfNFyakvpRhgzCObk0kX35/IvsxhtQT6MA2qJVkUbO0At3uHrM0E
 059E3jIYhu7dTk6ZnYg82xqof3QQ4UAq0ku0fWiwPuMvTwpGEIi5jztQcnEPhDyE99WW1/fr97C
 PgGiQEehQo9lRvtX0XGJZOMjxy5O4GuxDRV5Ho8Fg1R2pC+kqxc/Zr5/GclaV3QIMjJrstn9Ur5
 +CiM9gW4maJGVvCziovAhLUKhHDJX8PCdCmfX0mM0MIc6xJ4nFE5lpS51jyvTv48ddCfdq4vxA3
 baaSsZiwosS2nrftcqWkxGKjZOuZ6XEvfbOgfolYqGMgg==
X-Envelope-To: devicetree@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id d56dfca32b7d9850;
	Thu, 17 Dec 2026 12:33:52 +0000
X-Mizu-Trace-ID: d56dfca32b7d9850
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
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 1/2] dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
Date: Thu, 17 Dec 2026 14:33:13 +0200
Message-ID: <20261217123324.454337-2-david@daika.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217123324.454337-1-david@daika.dev>
References: <20261217123324.454337-1-david@daika.dev>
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
2.56.1

