Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909003;
	b=YMpIdtUfZvOfWWbmLKEhYrvgcveGpOQKZPU1rRyl8wCBlq6dhznxodqpn+1O58YOD79E
	 rhEHYSmgwu0GyC6qFl1O+/8x+hMsMvVZVpgVX3P5YDzFWif0Ebe45NbZGWplssF4Q8SBE
	 KQzcKgWjlMxx7va/T6LTQ07z4I3ILNQvmxATYBqQXEhGRxcGZbVpryVtkMKTqhD1QJlJq
	 B8rlU8XF893AHBxcTTS5YbC7B+oBXk7FDsUJBp7PMhK6FFaJgh7AZr8ePKkZLL2m33q8A
	 GIje5W9U3Ez9tWbcgtIWGwqjr7bZGN5724x77OGHp0Gw29aFUuYaE3vts1nnRPR+eeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ioy9XAGBfsmUHk/Zq52ngdOJhPlsOTnSGtAIIzTQsK4=;
	b=GzkWCc8lW9QM7RbKhorbR5FEr0OmzqkFDAs9ITpitS19iXvSu/E/pYhYIlaxDUG+ja06
	 ZCK4H7883AFPn/kzSi4Xl0zYIObU7ZV5CdWtm72z6SUDvbaox8o0pmzPrPmWRhEb+3k9c
	 3VW6ck/rj45VJPeIkzlAMoCzqm1IlCwMJCT5szIcAf5qqIwR0zQzADYyNEFgpXBl265ug
	 ObLh5NAh8lwwjQsPtP+/4Fn6fOZj4nxYOEFfYr56Aw9g/tc+aFgtJc5XLDjuoJFRgqkG5
	 5qDZ5XEM9Hf3stIDMCGMuz8uF7RasyzWsgV+AFIm6DTj429WVcnKwNaQeZEuNDUbPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iufOQQZw;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FD3606A33C
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FD3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iufOQQZw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so15587595e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909002; x=1797513802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ioy9XAGBfsmUHk/Zq52ngdOJhPlsOTnSGtAIIzTQsK4=;
        b=iufOQQZwXBeGEJxoFRJidW7QYdZJcBybUBp4BCtMMd+W4L0OBm1yzVFd2I9wI3rHTl
         T4h/7xODMulJ6mYbZAZkMDcGVOjixXiRXpwEO55sCNuPu9LVZBFbDchUXauazUXwsJEH
         Leq30LF8gs8P1m6SJloyugO6OqXG3PTgc2vl1AKEHabNL7IGMlQUGS7lydyNDKdOoZFg
         gaV00k08P6H9p+RMrqriIhsk/lYeVicevqPh3th/3WQct92rcCLQCPyD31X+iQqVpDd6
         sbCiPqdHLwRV1n6rffTnFvOCUN/8NE4KCmu4m5l168EBNe+NE/Agkcy7GSO+d/WXZuRN
         3FGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909002; x=1797513802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ioy9XAGBfsmUHk/Zq52ngdOJhPlsOTnSGtAIIzTQsK4=;
        b=O6A2WBPkJehxLkfn1cmHo30KH3iHadb4C4PYFoaio+w4iMojV5LUllAEVHHwARWmfj
         mfkJ5yzbq177XsF2I66zanNcc8SCZYqr89m/gLKw3yWYCisRDY3x85HEJU1mdujrE7Kg
         BDe18S9QYiBXo4uMSe53uSPyte1qHDEjmh+G+3oQ61OKEYjT1eJGGUVx23sOfFiLcTju
         D3PzNZ8vId/E79len3Y687anvspAW4uFq01EKT5PgJHgOkL2Vcazo1d/FaWkQ0hsys/x
         mEdNdk8tSNb/RzSR+PLflIaT/ueVhc9e87qcgzDBlY36dayaW5VSjH7GRVOY2DpuXLWz
         PvTQ==
X-Forwarded-Encrypted: i=1; AL+hErH3Epr9u9KZPC20+LFz7SuOmqNUG0KE77YfwM50wyBXH3r1WqE9QXaY8lUT4CknDbi/C+dzylPElFr1@vger.kernel.org
X-Gm-Message-State: APuU4Z/YHvK/eP0a7q5U7qpQ6hDG/WLyEvzDeY6cXpd5Oz5+BywDDVEf
	+HSJVoHyQdozdysO2CGotIXbdR48qu5sVc2zVT+3OfI/D1R/dm9r0Yf/
X-Gm-Gg: AZFdTZcnxIHnhIxaX0/NDZY6nq/hfzwmL17AujzpLYVkrsMO2MxeDgAulfv3wmRaTH3
	p0OZ1sykIOT+oHEJ5F4OxC2sTXw0P5XGP6jJaY/amcHHK2wC5Ql5QeNTD74TGxuc9ohd6gcOTIb
	Kg0kDv7mCTd7AcuyVJIGGjf+bMe/l7666a3e8VfGeUKydvhSOYKVVvvPq2VbF4bIZ6qMNQWHcPt
	1xv72SdmI0F+uRrCIaraqvjUnvBtfM9nLBnsqrTldKlANmXiFi9niwwmPwD+e5kdba3KJsaaUmP
	mnxujWHElH3RhQFbXxZm/EK2O0o5FM0iJpfiqTFGl4smYQ1ed47Rrx1s7l9f18MkSdMLE/nKnwL
	arv435c0dBTw6WrIPkzNxcgP5u+PlWreWNujF3mCKbV8biyszzU2202AqfUCMxMhUJb52+Rm2FW
	3v8+vdedTBdMSDvwW4lpCoehG4S2cahJeY98Nx9Nj83R0whUXvcLDfGQHxHsgbmFp2L60DAVzxQ
	NHYjnvVuUX6lc8y4HyPZUWR5hXemHFzEA4ElpofW4YqBEfoZ4ic5TShHz9tXeu8bs7ajI63TUQd
	w8EoOEIdDlapJClHU+cpaA+WVT0JLvEhomo=
X-Received: by 2002:a05:600c:83c3:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc22df928bmr22069605e9.20.1796909001760;
        Thu, 10 Dec 2026 05:23:21 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551bbsm58157695e9.2.2026.12.10.05.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:21 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 3/3] ASoC: dt-bindings: nau8810: List compatible and reg first in the example
Date: Thu, 10 Dec 2026 14:23:17 +0100
Message-ID: <20261210132317.3605139-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210132317.3605139-1-mehmet.fide@gmail.com>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Use the usual property order in the example, as Sashiko pointed out.

Fixes: 39fc148050c7 ("ASoC: dt-bindings: nau8810: Add MCLK clock")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
index 285dc08ab289..570fb4f496cf 100644
--- a/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
+++ b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
@@ -44,8 +44,8 @@ examples:
         #size-cells = <0>;
 
         codec@1a {
-            #sound-dai-cells = <0>;
             compatible = "nuvoton,nau8810";
             reg = <0x1a>;
+            #sound-dai-cells = <0>;
         };
     };
-- 
2.56.0

