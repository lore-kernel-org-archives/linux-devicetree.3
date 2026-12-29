Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554352;
	b=fuP9vqsoelubIu9i3xNlG9nLIdtQqZ76sCE+K4Nxdoh6apduy17nwvk9yYoOH+/Ijk2H
	 A/Jhhxohbd1Y7b88rKZJA63NrLzw+maFJ7jtoyw8+OKGVaoySHYsVZMzheCYZ7PVt7Fl0
	 uz+7/50FG0k61fLW/0AsVhwFt5fVODowq7SwgEIVJgH6Pde83WQrfU9zd7tr0g65nPlji
	 Vqy+f7ujB1ucA3EtCkom+S8SoFr51weVf2ACv7qOyqpNtU6sqnRDzN2xBrrU2aaadLC2T
	 WzuKqCteXIJQBjTcmRm2cMzZsf6378woK9B2euhNNIHAKalsYCBL4n3KCDaAYScQZRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6UcFd38FgsNArBthueP2v3+iRcaMZzNzEvGWtfahe7o=;
	b=hivXPGfiGetyI37nl0DaNNndGdJ3bMRJiK7hkLMZ8oxmgrbQVUKOQ4TgAwVqHKL5db9b
	 THUZxKrd0VU1cImP8ezr4iQiuC4stBNb6OREumUYVIkSeXpXdiJJ/txZTs+Ftxb9gsrBt
	 XwALyDNu/iG8hWUezV5J2sYwtn2zkZa2S4DEb/V2s9qsM2jZ08g54mwU37vpK0wGQ/0Hk
	 A7aESqf1dMnkh6YC4YM2Cmw1QdJWEmNOM48lQFMmp3ueyzIcSx0xaLWCz0zSOQ4WCiFIA
	 x4WNeXF7y76uk2EbUchpXLU9XuHKNc9Xf1INjBQR1/DUGx0aYoUIBfVSwqyxl41HprQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ec7Y9Ebm;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E406B606A682
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 14:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E406B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ec7Y9Ebm
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a456f1491so598170eec.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 06:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554351; x=1799159151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6UcFd38FgsNArBthueP2v3+iRcaMZzNzEvGWtfahe7o=;
        b=Ec7Y9EbmLamh5HfXzIxG40sGEJyfZ3FYB1FtQCRg9EcIPP79CDCJxC2kD8Sr/47/EM
         czdr4d9k8Fh7rObjiRZb+t4Y4Cf26jAVG0zrZogC9iLgOLT6a7zXKhKe4517S5gH1hIM
         5thFKyjToH7Hv/CLazBTzsTP+ahVD2rz+ySBkGbn2DfodI9fONw66LulDmwciWPzA932
         Y62/WlKaJeavojpIVacDZm9B8o+F5gWrhpqrYEbxLKjDojNTahAJZZ8ybpyX7pgBwm7f
         psTU1/dULiHWYmdamyIP7CydXYYiOvqAzlkuEv7g7Q2wgfX/pza6fwlWvrLmb6bO8laT
         hK1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554351; x=1799159151;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6UcFd38FgsNArBthueP2v3+iRcaMZzNzEvGWtfahe7o=;
        b=uC4soZsQIdN+5jLWLJxgl23hwljinKLEEAa6IWIEHd+c5pn9JIOwEbFCbQBSsk9XmO
         b4WAbqwUH4fUppPe0xipXEJ2xs7NHTfpIb/bop3xk37CQ4XwufXHsT8qK4XTV5ktsWZN
         Y0yiPkYZK3Ee5IAYiXT0fRfogtuqpuN9WUYrZqK+pWd9ncKd5yYEeMnWUq0OL8V1WCAb
         gy6pw7jX8z6srpQ13DrOVUop5Qr1jo9+Q4aFP8u7lrxevz8WBKAPk13EHYGse5rkhD9X
         ft1uwqzS0yqrmGje1bXfzl7eUSqbzevfKedX5MgQsjhYChClT0ipJGNEzcB3jhiGOKPH
         LayQ==
X-Forwarded-Encrypted: i=1; AL+hErFbcfjElxRCPdJBEbwTSgYHU2k25uJeNEt4PgbBvvOgw+00VH0dawrbYo3XNLtN3dKGkMrhs3DdM8RJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFIHMG3mzPnpr+damVYGJu2QsywuSbikisk3SdWzc2Rmi7Yrzkq
	nFePJ1L6+1lMHlu0w002cRUtfVvFPakHS36CmTsEHRmf0xxjsZGS1sCL
X-Gm-Gg: AZFdTZfTfwTLhLkBxRrjThWPGeNFiWi6pIxhpLOTyrbKeZEBYVuKgcsqLqkQYoqR4Lc
	3Dr6HCw/X3W2X+xcIz4/YJUQxNte7bkdcRGGwXAPeVD2RKncByjNIXcKwRaJCP9Se4n1nYFySLG
	S2tqzKBCUrRVe0uCD9HL/DCJvGewcLtoj3rBTvy5FNJwQPxV07x+7Br2H79HxMAVo2Ri6S+3prb
	5mTN/hfDChyMMGOOm3Lftyh84SyZRFexA071K8jrOtwqjEJ2k5sEzY74rzhFDpmMz1dJIoE4cVl
	BgYFkmcMO77Hep9r0/TUXkygGbXvmyF5W2gnAYdTp2yI6Sm5CBAe2piunY/P2RFIZpGiT1Gecv3
	PBAjbkEfpqqQv1/Mkj+kXnOkITVmBVp6d2YWbKvgXdptEObUHZ4ncA3a+SS8KpFvT4KTs8F3WOa
	KXXUFSNza6y9U9bxOCc64+EmFfQZl94OAIkkA0rPx/y6GYKEPzoHvx84ekQIWw41Ga9HzDK28HI
	3x/hLuFLPI1kjQXIvlAnBWiPcApJxMsZ2CtoCH3dHJK8/ga1pn84pUkbm+rKwsfLuw4Y6CorXuw
	3XasUSeKxT5su3euqoCm3v4SlMQ8vCNf51SxPFsnYGE8CSdm3UCvGVB4E1Y=
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr34051601eec.30.1798554350840;
        Tue, 29 Dec 2026 06:25:50 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm74172698eec.0.2026.12.29.06.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:25:50 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v2 1/4] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Date: Tue, 29 Dec 2026 19:55:25 +0530
Message-ID: <20261229142530.553993-1-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091725.345469-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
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

Add the dongwoon,dw9800w compatible string for the DW9800W VCM driver,
which is register-compatible with the DW9800K and differs in its default
VCM switching frequency.

Constrain dongwoon,sac-mode to values 0..3 with default 1 for both
dongwoon,dw9800k and dongwoon,dw9800w, matching the 2-bit SAC field at
bit 6 of the MODE register.

Also avoid breaking digital-to-analog across lines in the description.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/dongwoon,dw9719.yaml   | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index 8e8d62436e0d..0b1f51e5603b 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
@@ -10,10 +10,12 @@ maintainers:
   - André Apitzsch <git@apitzsch.eu>
 
 description:
-  The Dongwoon DW9718S/9719/9761 is a single 10-bit digital-to-analog converter
-  with 100 mA output current sink capability, designed for linear control of
-  voice coil motors (VCM) in camera lenses. This chip provides a Smart Actuator
-  Control (SAC) mode intended for driving voice coil lenses in camera modules.
+  The Dongwoon DW9718S/9719/9761/9800K/9800W is a single 10-bit
+  digital-to-analog converter with output current sink capability, designed for
+  linear control of voice coil motors (VCM) in camera lenses. These chips
+  provide a Smart Actuator Control (SAC) mode intended for driving voice coil
+  lenses in camera modules. The DW9800W is register-compatible with the DW9800K
+  and differs in its default VCM switching frequency.
 
 properties:
   compatible:
@@ -22,6 +24,7 @@ properties:
       - dongwoon,dw9719
       - dongwoon,dw9761
       - dongwoon,dw9800k
+      - dongwoon,dw9800w
 
   reg:
     maxItems: 1
@@ -69,6 +72,23 @@ allOf:
           maximum: 15
           default: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - dongwoon,dw9800k
+              - dongwoon,dw9800w
+    then:
+      properties:
+        dongwoon,sac-mode:
+          enum:
+            - 0   # Direct mode
+            - 1   # LSC mode
+            - 2   # SAC1 mode
+            - 3   # SAC2 mode
+          default: 1
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

