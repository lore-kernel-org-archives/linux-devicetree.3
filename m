Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528759;
	b=gFQZ5NGYGB877+5GGHrUgP+nTpnc51Ao801vQPQYOO3Lu2Q5pxbvMiujZqXyMDyrU8EB
	 BRO8Bh5qa5P6SiuL3HJh+sn65vRV9KqE3OnhhFIdVLHRD/6efKXI29HW07l+eAMZGvAiM
	 AwE9PY6z+EtM6Vi6/f2YrKhq+kO36dd+ikNhoyuftR1e8wRX6CptG5xmYjNuz7/eoCBZe
	 92t0ZDp3yQBl8GWamSaZ0mjaTWd56c7juc8VMlZDk5273gxh1MHHwOSWDTn2pz9E+6BiM
	 uGMhxeIpQ6mm1ipdjWcXaO55QMq5WQc9cP9k9QBGPZWqXFCW0WYRXLd5wzJL3ehLwmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
	b=l5YHMdTj3RlI1owSvHf7sh5o3qQYgNw0SMAX3JZTVSjgl5VWCeqIUa2anLNPvtPB4gD0
	 9OjeeLn+uUBLoC2xYm0hZ+wxJihrmN50Ymdh5qn2f6DpTtcR6dNrQbGX8gOQ4y7VfWpld
	 jfjj4Z61sPLNZwsRGvVn9I5jsLVLYFmmTlL3Onjfr8a21qmn3iSFnHkS+oVzFuCgS50yu
	 jmMkl4yDPAe5Wz1woRZzbiifBpoCnBj3d+Y0NJtgA6xOURMPAZ9v4aL4c38Ctsx6Zl+wU
	 cyvKuYX/Li+DGrOtBCOw9+KGdc19SQNZBxJfVVkoZVyNjQfYY126suYgaAUkAi3R6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI1TsuhA;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB275606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 03:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB275606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI1TsuhA
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1462038c88.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 19:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528758; x=1797133558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=ZI1TsuhAcN80TNJENnDcuKKgskmVy5URHiCbj4KqM79Z1Opocfg4pZUutQVt6NWDxD
         VaNH4BSJWQbsfulYT6CZw1Kq8IDCO9Kfw996ZAr5C5B4YqNApMn1XnuJ82aAmUko8zUa
         fmwBQA984qs4FGIy4t2VUWqZIYoV3pkc38i7qF2r1gev+6czTJ+SZJTD36FQvauPURgZ
         ZeYXgfGcYXSCZENervAsYOZ0i5bIN2ecai+9NSGkLNBd2QKKZi3NGj9BiyzKRUaHUgLQ
         bIp3HDOvLSWzBQEKQwQICw4VWTKsN5ly6q0p/motsEA97kLO6QmLz+bd+7lof07TPdvB
         IG1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528758; x=1797133558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=Ngwl1JcJef+l1zQw9R1LbChKCyjLpcBefHCdZwhXb5zkTOQaiieDX8WBm5ns2yEWVD
         e4TwfsApUf3zLnj1PPYOicHXDLSgPS7qDxRIr0ikyCXpnGkM6AH64fcMlOOWkyMfRLhI
         Tz8LMhayIRN0PXj4nteaPRaaCCS42WFyLrFw0PSh3GOa4BMR3OpSTxg0UC777nCwgPHt
         Tou4AZmGi00HsyWyLuTQPuuEk/m8CSz1kp48yAV2SuejQDjF5YF0nS/VNnjHNkYUXRT/
         ia7uiq2yEqPlRtrJa/vHQe0k1JLCBX+nXIa79xH3Ko28fjwGEhJ42Un2w3A5NCWQLu2j
         pK8w==
X-Gm-Message-State: APuU4Z9o2Yqe0QwdTM23yP4+uLO8BgGlMdIzIaeMXjgYIttkxFRq0Eo/
	uFOPYcfUsmgwvjFTG8KvuDHAeWVLTtyYAoG15xEZDaOV3tworO0/LCOv
X-Gm-Gg: AZFdTZcn+jdW2P14E1uea5qxSYUk5LOqvtAdXsHtv6yc8/v9LqM6szB57YjoZVCPWd7
	5YqLJRzINRqvxOWUFDXLZHDrmhnqCDPM9zOWeUifMpiW29yh/FvXNeN8fDIt7J7eaMhp/WXkRZE
	2bkiYz7rNy/VZT95gDp9D7/lA0DYT7X66GrNuC8JcpfTv5NeAV0+T3Y/oupAqDYilfddc2XYhE9
	m/63XDmMjpcmU/7yiwwXE7ZLPl66ShPCdgScKAictLoSLZVSmXDxiOZ6g/KBXOYmV9zerc2oyWP
	+/k3hlA9wUJIpj/XxvX0fN8OzBDNJ+mnikfMhfj3KR/YkbuJcHcctKGjzHemRO9xtxbw5uDf1XI
	qk/R2kikYzygAeAFSzmxln9BnYLuDZdQnK3zlzB4g6u+o6rfFRPn+VuA2bhV3xRBaqGNr3vuwpg
	92zpKrz9HcMb4jl+HbB1L+uUC/9dOReriKyPelFUL6cGmXdIpmmr6kSxYeaLisI8cAqynIlnCT1
	2KlANjGVYB5wK43v+bydRXd0Z9Oqgc7c/zLetFHv+/eYvoYqVA12DjXk0D1lYPJ6a+/RXB7FigV
	gTrz526ns7qZV0XrKFU5MutAOoTFm41Yog9zWrg=
X-Received: by 2002:a05:701b:420b:20b0:1b2:5ecf:9bd1 with SMTP id a92af1059eb24-1b5ced721e3mr8730954c88.7.1796528757849;
        Sat, 05 Dec 2026 19:45:57 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:45:57 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Sun,  6 Dec 2026 11:45:43 +0800
Message-ID: <20261206034545.183825-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206034545.183825-1-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":
