Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760775;
	b=ydvYoLAB+6GoyKv6bis0BxVcYFKo2Dd2H3vv6nivsn1T7iWSjNrFBZ3t5ZdidUk+cJMk
	 arPCzhm5yQxJmHGPxr8dPwwrwwpKqLy3FiOCbY5DZ6tMaMwjwL96EPGO+j1ylBBRyxE3r
	 pdFfZ6zez3KQHifpJK2rbLSWtOAkVPcanky+tB3M9rLL3Jz5vYNZe+txNnpH56TCtcVeZ
	 J98GDhIUjne2/RiMc2H+qYjqTTqq591MWHoUiusicT6ulCFAWZMWMVFrxIHYOoJWk9Gb8
	 oNB9z41o02WdNd9fSw7ukdyVOm5FBDRZVF6Mg+WPoJzGy6noo1t1eRFUoGKEqTIO0Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760775;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RHPL4cwgen9xigxECMt5LTWGbOfsX9pe+vQZ+TDfaHg=;
	b=lWMQakZQmlxreHKK+JBNOq08asS8Kgp3UUR1SwX8lwZ/5294PhSjKsRdtP5GPQ+RvIlJ
	 sJ+MMv3u9JV2afht/ZSsXvK2WdyRw9EFfsHPbCoiPhsZPaK2uWQwqnxU3PeclXquFNbKc
	 xQjA3hliN8JiClcXIlwwX4O5LLXwMuz5zXw6r+R+YJk1vfUWCgiY5p8sZkmqP2PcBbY9/
	 BUnkpRwdMPmuKU3w2lInTlF4CkjBStpZsmmaj0E1IknIuu0H6tcdec0FXHB1qzMv97mM/
	 8KsU12JmE93OzC20FkQ+pR+S5iojyH02GdoPkt8YhGIp+CJs79GMhtYsWJGsoN3skQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1763606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 23:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1763606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 12F0A20221;
	Thu, 31 Dec 2026 23:46:12 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org
Subject: [PATCH 02/10] dt-bindings: vendor-prefixes: Add Gigaset
Date: Fri,  1 Jan 2027 01:45:54 +0200
Message-ID: <20261231-mt6763-initial-v1-2-5511d03af302@erikinkinen.fi>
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

Register the prefix for Gigaset smartphones, including the GS290 and
GX290.

Link: https://www.gigaset.com/pro/hq_en/imprint/
Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 8507e77556f8..9507b6f7eaf9 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -696,6 +696,8 @@ patternProperties:
     description: Giantec Semiconductor, Inc.
   "^giantplus,.*":
     description: Giantplus Technology Co., Ltd.
+  "^gigaset,.*":
+    description: Gigaset Technologies GmbH
   "^gira,.*":
     description: Gira Giersiepen GmbH & Co. KG
   "^glinet,.*":
