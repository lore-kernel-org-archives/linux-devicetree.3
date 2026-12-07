Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633950;
	b=YsLSaMVvpvrREu3BUIPmDwwdpwRGdQwlCjqHfAKWQVUoddKcVAGgr36QQHtpONePReo0
	 ntWLGed1/tx2YtKrz6pzv7v3YuDYIK0SPIai4DoEWx3EdS/J0LMYCe6SXeDFfMKx/JPYY
	 T79iZel83ND2uqvYnQUvfSOewc8T6582+u8D0XZZfY2IXCMoNpGHVRKH8eH7tQpD5MWHH
	 Csz7H2V00blujJjFxRD9bL+r9calzPkNVYmNWuciyxthjQRl3A+4fWAUf7sqC3PTobP2B
	 ooM6hJoUt16HLm0Ehbcp/tD0YGyKZtHxU18naWmbwCOtRnO44HpVlZ+clpZecrtqCAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cuhpVQeuiUzHm8sIS9eZYiL0zQ2v7tUcxa7iCGkM7pA=;
	b=SGVEK0Jae5iKFinAK1feKdVFPgBLeMp1ak9iN1bbYcgmHkRN6RiHOJnYs4PTfzieCsdJ
	 03LXqkSjSHVwavUxEaC4fKNLJhvWCs+0T0dMcQrahDxBZD2cIdHz/bmQlVGAsgSTn9SDB
	 v64K6EWW7aCQ+DXQmW9IB7QulGt1aeJdBIi3Zsd5L87SMhIpr1N3R/eON2cLY2jjcZmOz
	 qyHDdJbmMQRvxHv9DDci4nV+GaIC6UBVLCB5hCeW8+YhBy9y8NAkDy5p54uY7ctoTrYL9
	 wVNHomscPeg+Lfu7EcNksbH4lpxRlTJiYQ/vU7hwCrCCA1TIVa3R4q4mxWHgL2I2W4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="YstP/in/";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D4C606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YstP/in/
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2591102f8f.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633948; x=1797238748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cuhpVQeuiUzHm8sIS9eZYiL0zQ2v7tUcxa7iCGkM7pA=;
        b=YstP/in/pa1pOFDDVJLcq8RyTGjT7AgE6nl1XsG90ORsnBSITkeVV1JGhUfyk9LdGf
         sCmc2nNK0/Bg52eQsc4G0aqXrxndvtiStQIdXZS/WpmftQzJFApw4rCuBvdZXnTfVVI3
         f5lISLVdKDZ7kXERxOCQ6WUP818AXCCNjUvyjFapYba93ijn03YGUNkESPi81OHl3asd
         PDpGxH5KHdfHFW6Bhb/l0w4cYdUCvSTz5pXD+Esc8rgbXPY1Wiwb+ojRVuCsAmLiFwIH
         NvnKb7ajZYYAkN0+uRVc1uSE2q+nrI6WIZCsz4QVuvXNxOuymb31YKegWvWP5WLfif/U
         BhdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633948; x=1797238748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cuhpVQeuiUzHm8sIS9eZYiL0zQ2v7tUcxa7iCGkM7pA=;
        b=la6V6NtSv3BYQouj+RoyKFG+dCflxDOUwVmAPcSCBfnQl3NcknNPTPqUEStpMZcVAi
         dE6Gz22PlJZui6DZLW+307wQ5eRsBoh24TVERSYQIiOic3492v3iEZB05z8KescTMrnk
         ZvNapEs31upQMXllVi2WWSC6CsLNtLJmOK+jSS70FPIi+S1f3lUrMOzF6KDeDjmjDAfY
         Seiu6G4sSfHoIauZJZP9nP9xlLsnTyytLoOskDoP/So05M0pkjmGknauFnWnjQftm6JA
         eO1gnrzfNpuT/cvG+SdhCNLKMiv6kN62xFT6efHwa5Q6moA/SzlFzz5yox4tjwdjEU29
         iGHQ==
X-Forwarded-Encrypted: i=1; AL+hErFS7+LaYqOp89p1aSEyq5chs1le22I31t4xhDDkOPh3t3C3UF/BrxmTucUxJ+1pJkFfQ4+AEDbu9EqQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+m1kHfrrENo01osy3sN7gWlGL/dCO5uNtUPhXMOVXMOf14QpIX
	7jha54sBgEOVjytVp9oufXwW2j0qMlcEyi7FJolKFpRWmriwxMOUspyxl9e/gnSOZ1s=
X-Gm-Gg: AZFdTZfNu5OOMLADIno3CPh7S2eVe1BnPPe8blI8FfmyqexsHt3PhbVI+8eXK2pAhiv
	l4sRwIhECUBSVOqkXrk+Z6vSxX/jXmp+2mBF45mPnE762aWQ76HpZgCR00602V0XnV84Mnx2YNS
	Nbu7O40V6PUiX73gsNnj/m45stK3u3NxwI31N0Rt5hbzeQqlrjnXaL2VUrrH1u+9whp9Qgds17M
	vVRnghvuo+g4tJ+pugDfEa+JTBapsvj3ozPgSrR7IwJdQDbb09H7YWrdPs5B3q245KRw5lth+vD
	HL1bTXAOrySspFf8ULYdtWGuvWwS/5CFAnBg1jNVfIjIU08fJypSFmsJmTG8ZGbiPtbRvWoZvf0
	Kb8hmUlab6xH7HekQr7Ibps+t0+qI5hLXEEhDf+EXBaSBTQ0vqeQvRe4tksAzFtwbzaDjWIio2j
	l/aR/3xKp4jDRrny13sz5N7f8Xyh1REGEo8u72QQa/Y8poHatBOPnNwgogqftENb8nwK00vbjPq
	uwkQBheRughNwR4sn7l54IE/M1tQZrZWu1WwTvjEgeZwApg+NX2+h/egz7jSvQJLGu5qjl6pmp7
	U6ELsxT6f86pgXHgmFGBnWGm73CM6XzmemVTQIb5ZUPRw/IUB5yLW2Ah9h2R
X-Received: by 2002:a05:600c:3e17:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bbeb8ecbf2mr186850935e9.29.1796633948359;
        Mon, 07 Dec 2026 00:59:08 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:07 -0800 (PST)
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
Subject: [PATCH v6 1/6] dt-bindings: vendor-prefixes: Add Tibbo
Date: Mon,  7 Dec 2026 10:58:43 +0200
Message-ID: <20261207085848.397481-2-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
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
index a75a0130c4c7..26bad6a49701 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1774,6 +1774,8 @@ patternProperties:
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

