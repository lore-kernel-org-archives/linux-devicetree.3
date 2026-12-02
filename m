Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207683;
	b=LbD+XOaAYGxA2wY/WcgjP6cowHC1AbSfniQ8vlAmYqDJSxaVSFs3idxFGnwpJ49jM4GV
	 2M5VErh30ki7gZPkt7QVTMFBNJntWDQcMZVm/WUTu4SOlsV/qqz84wJ/MGhQ+xbIImw91
	 zxxMxxqRwbwK/dSZpR+74MA3xPh0xI4BbRYJnQ/HNoUlHFHMdBFoVXyXNe3Tf5cWZoml+
	 86342tIqTFIk19lmOXzR2as2+nXGcj9G2ul7dFysk9WBMEDPQq1+EdK1Q1kNubc96Ai8f
	 jen5+G+4QsYGgv1VWh8Xr5eYqQRzFGJRdYWcEiUY4fLz+pb6MrWQX4t8nfQGhlS0pVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mbURze32XbvHz6UmsEQnBURhgBJzNW7JBFXuBcQARQs=;
	b=ptdsvFgqyebWqBGb9TnE9oinB0/a7QrJWg1MyNwE1qXo+g8tQJnVz6AAbZlHxG/B6UL3
	 1YctVPv0dwCCRZnogAxenh1yZX0ti22efmK2YrAM49svuDWB5BC21ZQ1w4rqtOG/pTwjE
	 /vkN51jplmFo4XRX/ow7nVgt3DvlQpdbSSULJYHxFXyjmC1vHu5p3Pp1Gkf6lbIXPOmKr
	 iSesiXn7ILZlw6O5LphbpNIZL7d0Zg8Pm9/02m8/EWb74WxQ9f0WCWQggabdEVsUu79k/
	 lzX3OfJt22SECkoUdpjgAf/jb+i/ojwVmlovlkwBvdMsroagyy8HMSDoFPFy0Zytd6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XRmXTyuD;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F4D606A6A8
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F4D606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XRmXTyuD
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so10891944f8f.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207681; x=1796812481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbURze32XbvHz6UmsEQnBURhgBJzNW7JBFXuBcQARQs=;
        b=XRmXTyuDpoDK86V6QeKNjFcBdcWEU+/+Ve3LKNgjrtLSQWOqhhrkwYrFZSnv6vHZEJ
         ql66r65jDreNKIjyNrAxAUUfMF5grLtO2q1VRhAMkPfPjbzlNYdzkZVdUZEaxjCmZzTw
         T35nld5ywxJZDr5sVVfGfKXCc2Gzu2ZJQ0dVBIswvgyqXQAPA1DaOCDaND0ShfQyY9mz
         AP+cqJAh33Lw8hQRFqM4LCEVr9rVvx0y4VQNS6somiku92Cr9v+dU3yKNwi3+7R4EnHp
         iZaHXMYcDJsIk1reGuX5MHqgvxRXpdWPtH3NHLVbkW0pc7gjFBfl7KSAlldiOQqk6Uv7
         /5pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207681; x=1796812481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mbURze32XbvHz6UmsEQnBURhgBJzNW7JBFXuBcQARQs=;
        b=tIIeUJ/NinRp0sal3zUNuGUhdZ/3SbKgsMG+H0IK+N/hhjBNLiKWmLQS4aeONFK+VF
         nL1lijmlJEmnFeDU749EHeiGHPzTU51tbPheIKDbvq9PeJV4ne0D0sDUQyef6Kmc6J7M
         DtcYCe/om0xs46wGrnH4VusyoYVMsGruPYY/6G2WT8FTlWLUErleaIl32kybUeksjofz
         +DhRUk+50MgPT8V4mwUD4DpD56dsrmHcsfk1lO8u7HX3ZVIKuz39/YiAPpes/+KeXnEB
         dVH/uLarZtgXs225fUPG6D4v0WqyO+dvFlB5rZWYxwwV8ZKKno1+fV1sdFqPVHxJyvHR
         zTKg==
X-Forwarded-Encrypted: i=1; AL+hErH1AgF/qbr6S2gWC4NOHXqKde5jzbG6iI6tMvR1Egn5upoe0nA/ziKYUwMTdUoADB5aSVh64mVs9Gxc@vger.kernel.org
X-Gm-Message-State: APuU4Z9f8NX0FPrGXgDLfQqZNNNAmff9L1oO8tPyb1+RacS1GeO8qvwn
	o4ppIW6q3InkO1fs4xSgd9lNNSkSAvi4swl1xdgB9czjY1bGDo0f60n+s+cb8tcw6yY=
X-Gm-Gg: AZFdTZevyuyqNfBdXMF6qNNPUxffadmml3cyUQFfGvHml60gKows0frKbLK9LoEdORI
	CVdsvAOehqy3ZCIBP9rCKpzcFRAyaY5+QQ6H+NrkZhKLZp8MokcJnKzoAQFlAy8063U7KOAGEkH
	zKo5h/Lu/CKqwXicz6AQWKR/gz5umnM1iH898ureuePoI+D9GX6cyXE2gmzgzNI76PkjcgtEzPc
	oLY0BejGxhlEXuqB4XPK4f9p5SjELadwjQ87s57ShhF2x68g5UuISmX8BxaBF5ttGxGkelg1uIH
	vOdwFvJhP5N5tDyrz2MR7oiyytkJqrC0WZ//Psdo8uDU6tdouT1LDjTdZogyzKWfwo4C1glI0FE
	Awpgt5VQouUFypLIwsj9lz66oropVJ9v1hkEvoOFseVg3Za4HJwzPBgWxWTAq6QceIwTuH7wuTq
	nUKyaLFTwJKyUisiIlRCz1fM7Wco6E3ASS+NB3nNztxNMHb/nXwSsqP+G3PmsNqUFXAqEn6vofe
	y+DQY+QsVTbLwysYfrugX1jlt93SMem45XPUwEw/nrrhdnZpCROmrIMVGhOT1wa5oPYECZORGr+
	7nWBBqjTRM4cjxW39h9fwxzexQTPiXEOXGcXn7KmuHTy3oEsOZizJ2PNnWyViQs1l1Y+Ai8WPB9
	qZNU8crjVOJ4c4Zmv9y1+c698U3YSt+pVstqAbBATQuF/oaIFkv00ZHRTHFfHhe6o3MtDLq4lA/
	GPvSEpXSSeI0dCT6jzDfFT/z4Kf0wpeCzkqpnihYOqcPxaPSuZtpW/o/iRRy5wS3pH3g==
X-Received: by 2002:a05:6000:2507:b0:4b7:66fb:b092 with SMTP id ffacd0b85a97d-4b766fbb479mr57631304f8f.48.1796207681042;
        Wed, 02 Dec 2026 02:34:41 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm63682947f8f.19.2026.12.02.02.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:40 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 12/12] MAINTAINERS: add myself for the cw1200 driver
Date: Wed,  2 Dec 2026 11:34:31 +0100
Message-ID: <20261202103431.3727508-13-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

The driver has been orphaned. I am adding XR819 support to it and can
look after fixes, so take it over as Odd Fixes.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 MAINTAINERS | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6e7b5f6beba4..3ee6e717bfc2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7209,8 +7209,9 @@ S:	Maintained
 F:	Documentation/process/cve.rst
 
 CW1200 WLAN driver
-S:	Orphan
+M:	Arthur Heymans <arthur@aheymans.xyz>
 L:	linux-wireless@vger.kernel.org
+S:	Odd Fixes
 F:	Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
 F:	drivers/net/wireless/st/
 F:	include/linux/platform_data/net-cw1200.h
-- 
2.56.1

