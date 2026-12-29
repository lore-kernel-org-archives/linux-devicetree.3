Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552291;
	b=Svy8kbDMhrIgb1ZTh0J3E9ksogzQYCLLyl3xkgbl1/GUBsXCF3kpQbgEz6w6xnK5nIz/
	 AwphKurI72NQOjajTmKIT9cmkb2t3uFvzULZDy7t8kQhNgC3PS0+C137xC/h7WgcwgBlF
	 z3QpWR8/1iFzT1FP6vmcMMGfr+mmC/jXVWF02THPF2arqWcEZBzours9sebIzfk+VZ3sW
	 nuStno0wDlCKn6+uYAMXQR8l4lGw3FrRa89Ej1/RdCnuVFQtH1TuaN2GZIv4nwPRijW8B
	 kDrMdiLD/wf9ekT17eMKMtYLG3y2js0yX16tu8TACUZ8vr6TOcDe//p/YzT+sTgX4MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
	b=l4vK9QHwhXv/cZj5oyTxplP4ezfMcHQGpS7y9k0Io9kaS+65HhddwBMK1qYyQO3MIV55
	 V+VpfD2ezATTOOIYZ8z1n4kWFIV8ccMJAwXqZ3f9losdzloLqHXv9Qi3iBiPxtTCHUkL9
	 L9yprFmhhyiGKTzSq/azoquZF8mWUpOyxVtKnlWrTxuk+sQ+m6Eds3Z0ZMXuamku+WGDv
	 2yggSdT1kdvl267AFtUGsyXQKDi4YFH56T1Q1Whf5lDbdRUti7Uye+J5g7KxPkV4UEtoi
	 XVip16e4bVRI2WOIR10ZDhZsyNlthTqUZ2URfDEKdn6JmlEhzJn3yur85o06yib2Riw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="T4/o+w57";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCA2606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T4/o+w57
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso11840580eec.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552290; x=1799157090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
        b=T4/o+w57wok+051DkPEvwU2P9/iHw9FD9w+Fc0gns4YRWvcm6vfD8thlTOGh9USRJS
         EiRsdQhQlapkGXhobR8M0Noz6KnviDJkkgOxRL+jmbQYDvD/RcYI/jiK7UX/+jQoKKOL
         1TqnfPpGRs14sNdqfCCxK+rF32YCf0BlEvbaqkqzoYxnaDYUHtFY+HntyAzPalN3K2dW
         9TzpP6lxF3/EC4WRBSaQdQOih7BLWBfnPfxAOdLI5yFSIoamGu9RewIAsqR6nmPVuDNN
         V0vlgNPyUjcOYl9/N2ode2UMNL/w2XWWbo2U9tpD2Fuu7R+hvz30HWM2CbKUCdzqQl2C
         DrEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552290; x=1799157090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
        b=Fk2PsnKWEgqzavq06mLzLllwTXSihf47RTeIIry/20UaPx1+s7LJ4uyJD/be6Kh3Q/
         VEmnasxdMNwGVVI0ONmnqkiMqJn11oNwKNQdpIdAkWDb2KxS/4xInvy4HKMzgk2AddSB
         6LEIS424PI/W82QNZ1pKDTUsjBYgCz19nuZ7Rs+LMgfef8Q/vdaUadr9/xtsBAWd1iEU
         Yb5UVCdESW2nwKKgwkXMvOnSEXpHHqEVywq23934L4xeW67PLkequrjGJvct8+rn5imP
         h1IIUrAQHktLPUHXSpdECItDQJbXCHjqB9fK08SlmjBHQ6oDxzFfDQL9dm6By9F44gdz
         IdeA==
X-Forwarded-Encrypted: i=1; AL+hErHi2vF8asQji9eyAiW3wZTna75V+Et0nlPNFTHQjJQXKMblUriOmwPYmRDc8GLBdUzJVb78C64sX1lq@vger.kernel.org
X-Gm-Message-State: AB4q+uF+pspeHgebPo5aZD+6Itzu0w55Ni1bPVlGGrYD1OIxYS282Xcd
	hcgOlW+LD88+qosY+2TeQNTN410jqT1a5ya0W6VZgucCOuldloOQRqWfPEBn+rjJb2c=
X-Gm-Gg: AZFdTZe886CBg9ox38vPcIZ0BDWgtQVhuqbh4KMKMuh4Th4Od5iKtO8E0UYNpeubkFa
	oFMkewXiJIXIf+z2GYzOl02aYj02ARYCH7DVBkZ9shlRDI9NtLaipEwrBlZwzz0zoF4Hok4jJ5z
	u83FVjJBsJh/sgLv87HjIBqhNgKtmrhQFVqjzRmrBlE7rxuZKYmehqloCx0HZLSeDAksmUud75D
	MWzCI80J2lN33jZKZbm6B0yRpdwzluzksJtGqTs0zhyilVssL5MsO/08z6YILyxSpm+vrBMnojJ
	x804Rkrl6Kt64VkVjKv1XkH9VofTWFQdx7Cwiq1MER+2sxdomDdNpSPujHgDRPF2KJXBvkd+BNJ
	vf+xVXDFU+eNH3iK2nOu8p1PELpGk1WAF2cuOtQIxIE6WpVFAAevEneUwGr3xUylnOuhvVCWiDI
	xyKKvL3/x3jbqB4vJQNdr+8oIyZreToE76XGS2TitUzhqlRWlmHtnFsBwyjB5zDLJciV2UECA2B
	PSSU0bkhK+CDEKZn4DCg5285tQ6mssfztuiL17XQ7bQ6PDH8r4gF/YdA7vCsHQ6YgCbW8R5aomo
	OdZhVSk30phNasYgJYC0bMUP3LdhNUEqU4fFcGBqmco6tsdKD1Le41FSd7pBGMfMrzZBiJzvr6J
	N9u62
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr35145576eec.30.1798552289867;
        Tue, 29 Dec 2026 05:51:29 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:29 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v8 1/6] dt-bindings: vendor-prefixes: Add Tibbo
Date: Tue, 29 Dec 2026 15:51:02 +0200
Message-ID: <20261229135107.209293-2-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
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

Add the vendor prefix for Tibbo Technology, the LTPP3G2 board manufacturer.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..b9796eb2013c 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1778,6 +1778,8 @@ patternProperties:
     description: Texas Instruments
   "^tianma,.*":
     description: Tianma Micro-electronics Co., Ltd.
+  "^tibbo,.*":
+    description: Tibbo Technology Inc.
   "^tlm,.*":
     description: Trusted Logic Mobility
   "^tmt,.*":
-- 
2.53.0

