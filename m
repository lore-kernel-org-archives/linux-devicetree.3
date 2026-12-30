Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640111;
	b=wpM/1nzYMBTA2z50fqa7KNrGnhuYS+KFFu6UgjvIOAMgEobobS6Zm4FSNzBNCzyYVwH7
	 IftpAOUMQKhLWECeoirTXWjTPXuL7REi7+RN5R9PhGXKMCIzWuHVKaCejA1d80+xkPk5w
	 6at28U3gsOqzS1Gv2mA19IFh2nrbhg29hvlnfBrZWxz6QtRfZLQVgisfr5QohZaPKNfiT
	 4Qj70ly1mg85IkdzFmUhzTBUP7K7GClI+phyQ96hpj3qio9lJpSDebFV9djhj4rPrJjid
	 YU20N9wIQmX7u0RhRbN1jR4F5Q6K/dMZ+U1fvgjGl+TFoBkGqLzGs+THFUrDx0Or8cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QJs4UxsTeIlKyYA5sM2V2SS9O88YTbwtWvzAVoCq5lA=;
	b=U1vLFx8wn31wqcGQqV/WmdJgkOI61ZiEIuLgq9BjSXeIw8NvRZ9Tr4yGZ6eQ4eN+1vHO
	 3I6cOuxUX1owtFFQEnBoW/qQ4jY4eMxjoQnglNUPrfc4N0TeLeBi42qchV9iw0585JM/C
	 Q5oIbHU5O1WyPcJtSWpDuVNpA1UfVYIoE4yS+o/SpbuFn/BZ5guMtJrbFfbfkrYoCI0vh
	 ToRP4QT+47sg7ChCGPtyzoz0XYX1P15rguFgCrADynJ1B1Cqq+J/apuhmJpNWAHRz+4Ob
	 7jizyi429xItDwapDpVow5pUZ9HPIbUZqTvXbqn+f4kGYIXha3xMbtktmil3XbixFvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiXbAije;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1158C606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 14:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1158C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiXbAije
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38adaf3b69aso7813592eec.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640110; x=1799244910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QJs4UxsTeIlKyYA5sM2V2SS9O88YTbwtWvzAVoCq5lA=;
        b=TiXbAije/2dbt9wYO2ZaFW50mA98+YSUL/5FmkzUUD3L/FB0X/8PeYZG1eF07pVxzz
         QkyAcr8Tw+2Kv2rkCp3wTq1qZ5keSZkY4pOlWQA1WiPmGDu6BBE+m1Wv6k3oIYMyIyDs
         n5gfbExl/cbTK6Gww+kqSV5EJvNX8DCQSzHd8jA7x68IzgZ2uliI6pbMdt9UVg+2oxTC
         S8iBbUSlDrzluEILDSiSgQsgYDs3aWlcojsqwQmu8M6S8u0yEckxmG2nibejtk8+qilP
         GBx/PJAA/iCUcd9PIq36svDPEpp5U+lnRz6BkGMNDULX55LYKgWGdmeqN/9+A7LgF0AY
         5OXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640110; x=1799244910;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QJs4UxsTeIlKyYA5sM2V2SS9O88YTbwtWvzAVoCq5lA=;
        b=xLo3DIvnw/zTSLl+MDqCl/SPfEl2gDJBAPkeKU8KYltX1op7NKTgsMnMg5o1QC79PH
         IZFHvy6hhrbo+G8oFBZcukyFWwVBEj6Hw7zXtw+KuiYjOXU0k9fp+gPfLo7D0M6JG425
         WgJzkx0qcdWVq3RzlAd580+53EqLKdXNk4CF7nrNKLwVOFGe9mbghJz99eJSzm5uCmT2
         S/OHewZpqZxpbqEWO3xqHlOdG9oHl2Pwp2hyHA8qhpP3rgxBvrVNudtquBeFO5c071+W
         CYisc9Hh6GeN/VC4vZmUV4CDyFdtX6QKlTY3LALaYFBjK40RsEecEWjVxYhvF9y/mwx0
         NHjw==
X-Forwarded-Encrypted: i=1; AL+hErFDfBMGCayiWN+kpdGkmCkTI/pmb3nPQJHSVG1E7x7pbD3JVCxfqvjiVt2zDAdweqU4ucDMemCAMVe5@vger.kernel.org
X-Gm-Message-State: AB4q+uH9Kx55Ylp/B6jraM2plL+U6aGI18Ysqlm+YW85YfHn4wUnNSTx
	Ai+0BwJBwnYagJBEwAsApZuqjDCsRLzXpKBFjFPnHRoaUw0ioNBUZVik
X-Gm-Gg: AZFdTZcZ1D0cOedHHipwg0l1XdqS3QoE9o+sirGSX1NS9yx82ldzFumvUh6bTOhkWhW
	W2oINtswqyfPuTlrakukGNnBGNnwW1LUNsKq5Gfb9YZsI8j6mVIQ8f4tcZBVD7OeQxl+uZF1pqy
	2TwM9xuFrPTdtfKwK81FVfbmheX7PoWr3eJH7vP9KB2gp63y8pkYqE97/c5ChKYQD2/DnQmXvz5
	nJnIEQuQND2RYbccucgl4/IWa+PTkH38URp4/JVIh6lCqBXtyx5KUtuPhppM4XfhquOC1k0HZ/C
	Uwf+en5hhYKTT9cN0lgAd32doEHsIbGCVQj+ol0sz2FJJfTa0j6Oh1vQmJYrKkLQpFyvz+b8TSQ
	sORLJxHSjdoHBk/L+1qsS311Ffmw0bJwyEFo3QaSsD2oBX+LuugX8dQyIFDibknrMKInaHT8soD
	EeW775AomdPmVZAASz+cRhLSp7sKweLFvO8aQUCbPduiylj5zn1oCegpg27qXnPyfDHnfxOZ25Z
	k2ogcyT07Q2CIhLmD/UURjvP1C868fjDxtvjV7bsv2qRdf5Q5WnUrIIwlN7Gf28YdHh4z+MC2qD
	0OvhygC1bYLPBi+284sjhK0eZ/daBUifZ1gWVqvip6K783//M6UFVgeQHWKJ0d8dW/K2quKB7De
	gooei
X-Received: by 2002:a05:7300:6d23:b0:38d:290a:a201 with SMTP id 5a478bee46e88-38d290ab644mr27085956eec.5.1798640109910;
        Wed, 30 Dec 2026 06:15:09 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:09 -0800 (PST)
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
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v3 2/5] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Date: Wed, 30 Dec 2026 19:44:00 +0530
Message-ID: <20261230141404.155589-3-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230141404.155589-1-123v.mathesh@gmail.com>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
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
VCM switching frequency. Include it in the existing DW9800K
dongwoon,sac-mode constraint.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/dongwoon,dw9719.yaml       | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index c87eae9ae22c..27c2ff4e545f 100644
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
@@ -72,7 +75,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: dongwoon,dw9800k
+            enum:
+              - dongwoon,dw9800k
+              - dongwoon,dw9800w
     then:
       properties:
         dongwoon,sac-mode:
-- 
2.56.1

