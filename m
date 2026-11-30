Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068809;
	b=MdS2S7s4LsHipBD2FW/MZaNFQ8wn7lxswzM+EGUoCF+BfLw7oyZk/zXMu+Jm7OXrLIDt
	 EwMiWcYhkeY78nNAe6AKcLBr7AgdVDsfXF33opGGiTsFXm5zU2wcr+iL2RzfSVO/CRjX5
	 8MpZ7m/JTirKkjhyqK15E7wL30RIB0knUUrKotMAKGqycqDWnTZgYhsZ5TaJknkFoig9E
	 DcxYNx7CYQjm7dhlKSAgqRR0odgGDrlog9kbGjtbIsHlV54UNyteDXgsZ2n5RzyNJS0fN
	 CIWScLfn8uY7FcCA/gST2kezJtGrJB5zLWT38TL/iRhoQ4FKGxRuJ3tF/HnU+3r9oLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
	b=EJDTp9OD71uTayk0nZXZIGO11fov8uXH1Si+VPGbJJZrGJ4oyzcOkFg/B/7lmwzienYP
	 cPWvvV4Q+1VO9ugC6GTifeM4oHAABe7QxknN3z6+SPoqFHMy/uZBsjwBZ9NMWGBGGT+t0
	 kGvNpN/QIrV0AuIF1NluoYZ98itrq0mUcz1Sg+Uv8BRtPlou1RXqnptpwfmewqYh77mIB
	 kwHFunF2gBICjziqfoIi2JUq42jNxLUz5PmT8J0fZQrp7I5m7Wkfx68k+h7orSXXMA1wf
	 QDC+RMSyM8NoGqENmZI6YzutR1WlcX/G2dzMHfADNgQfTeoOaP/unjbEuku3vLei1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqszEv56;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF22606A681
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 20:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF22606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqszEv56
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so8486042f8f.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068807; x=1796673607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=WqszEv566C638XE1zA/MQcLv2Fbf4JFxjWLKx7zXJtjLBZioMjr8SsJqQoZZRzoDRX
         2ZhkNwHPCZecStVdgo2gFmUEU0zgmIOdAmNWGKNwcX/yxvRXZTRRhhjwGtw8N0ydziIx
         Yv9o6fgjKbJbOxdBh245B6ovah5aLe22ThbxlCieCvcxSZkHoVP/RVPyFAOEwmujcR4q
         X4Ojk1rbNuYzRN3hxMJ5cDD3YPLA7/u6VCJ8yPyhkHHniBySN5eK750oQQgm+1yRdIs8
         n21RCQIhaHeFUTA7/YWnZmsw9jkXmgN/n0avZma2qQiXtJPdJ88IjDNdqkfbc6+riV3f
         0HuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068807; x=1796673607;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=Z0TbQCYE4+N8hAs5g8M2VLqu2tXKr0Dwm7hIBjPtO+V98wT3ujQLoZWfTveEiMugTV
         fO77RbqdXAjnz2DHIS0tdI/Ma7u7yFqXNFZNi0IGzrnZk+gTDQHopWKwKmH/+bdk9jOD
         ItDJpL2Om/khtTwJOsjNYxv/P3/r8cQJwhp+cZ3rZT4xbXIy10soi5SzOJyf8sdk9C6o
         suTBopkRSGBi1QyhVHYdCtlLhURS7+W4r89lpGgjqdW0MHHlSWtzQyZMDmnNWzMrp1dK
         cYDSi8/giXYA9ANDtWqFjbp55QCJqg8daJOS8CAZwD6I5MrU/slRghsr+/9P9IMtIuF3
         qTlA==
X-Forwarded-Encrypted: i=1; AL+hErFJXQ7qdLyxJxnne5KWQidsQrotU7PeL8QmUmbSxFG3d4KJH7zA81AoHP374rBgqJ53gc9VtaHOLOJz@vger.kernel.org
X-Gm-Message-State: APuU4Z/jp2EyvKQV/m5tfzUnKdmvy5haNoKq5YBub3+B3nrn7FQSbZQc
	iWQDqIiwZ94mLnILYngfnMSG3U8Ht069xQmtaEw5t7Ko10bca+mvbKeV
X-Gm-Gg: AZFdTZe42LxWAkmVSzfGXuNPyvSbsz0ALofuldh4aYDf6GQTfzzV9bDP8lrg7AFwyVZ
	lyOuV/I6QKVIVmkdWLJEFAVBcHHUq6HKlFQyqi8aHrCjbN3f8RpFFtMWvv9jiqgSa0k9MPLgnPd
	uUiEj6Pyy1MGZCdPSTlZ63tGzVqEAECs4IHWyjvZc54RwH1sYWd5Z1edsUUNRA+rgaTPGISlCpI
	r6npo8wzGbFMh9UIu+BGbdnjfOYSVGfkHVV+BoH4A9dqLNJWk8L4FEemaWz3+AyceeDZvpUgYQE
	ABnfadqxBz2L80bl64UaJL12yvJnmJw9F3mu4JaT8/KJ9qSgKsdyBQK+7euaZcDFwng38hM4F7z
	evp9isNRh3oVs1Zeios/B44or4+PdLDbl4qEJ71ao8h5+mEjM9I1pS5aTWfcVSNQk336c+CcJgr
	VTYpbe0MK7GlDGngHoPkyYcr0grekmsVcobM4m3ZeRa03ozghKCgGJPbjPcaV0PcC0sdxSSZU4+
	Z01wfx58fqvpxlL5XWO0wTseqyqgyzVcBlUJ3XFMYZGXAsQShvrpo+4+h8ZudLr7xuDJ5mQGtNk
	5LN+WUopHMQxWlMDoG+DFwKNR1teBQlyz9p23rA2+NAUpzfAIghTdfiFglJbrZkon1qVtsVifjS
	Pw085B6Cjj1Y8xWHn5FQpHZPoO+1pGKiyiU0GiJ8iv2+6B4lbFpJNaGTX7BoRdIQH2NAjnDZuxO
	y09JWl
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr68620413f8f.28.1796068806381;
        Mon, 30 Nov 2026 12:00:06 -0800 (PST)
Received: from kali (adsl-94.46.190.7.tellas.gr. [46.190.7.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm66626491f8f.51.2026.11.30.12.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:00:06 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: linuxppc-dev@lists.ozlabs.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	sashiko-bot@kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v12 1/2] dt-bindings: vendor-prefixes: Add WatchGuard Technologies, Inc.
Date: Mon, 30 Nov 2026 14:59:56 -0500
Message-ID: <20261130195959.3425224-1-lefteris.koutrakis@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the vendor prefix for WatchGuard Technologies, Inc.

Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..898bb9396454 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1891,6 +1891,8 @@ patternProperties:
     description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
   "^wand,.*":
     description: Wandbord (Technexion)
+  "^watchguard,.*":
+    description: WatchGuard Technologies, Inc.
   "^waveshare,.*":
     description: Waveshare Electronics
   "^wd,.*":
-- 
2.53.0

