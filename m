Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635696;
	b=Onr+/LD/WvRpb8G9sdwcDE4B8iIUFByuvC+McyFj5maopr6Q3q8t/TRmwvg1jqJq8Emq
	 up/96XVScKuslzN4EetJRj0P48nyU4WiMddToCqzZyapq4A3sUQPH7mXYyBXTRJoBkl1x
	 7VQDR7DH7enJWgPKy3l6cOUydU3RRbXukbbBsyCL+daWDHs3GQy3D+TYxqzeWqU2yxNLz
	 tZe3ghxSSoq3NxkdpsBOkfsIPCsbP9+8rEVRayTrsl6deVmw6bkxg6OuaWBh+K6XbkIk9
	 zRaleQYJnb0QjsDaG+L9MqLJVmITQbZHLNyZApcGGychWUvdRsgyN8NEu3I9czPXNZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XNR9HVoY4qzcFaE45CIJcnpnMlj13vSafXQNupvMS8c=;
	b=cV5PVcGoy4aFlWBfcO8YuVAje9/D8fu5XeJ37oovYRjRfsV0kqHL5Hs0tOWi87FQeawt
	 K136DnpWdQ8Vwh/0PUKq1mMoSPCCGCq9VGdJeYs+ZJWwp54RpwszLcqLhfwbRGWdla1W/
	 SQkkR72bLXX5sLsnsNBzSDsgdmUCBvub8wi1otpVsLUzW5TF4sOfMF0y20vxkpy3LqpMb
	 p9fuXKmr2H2mlZoqQ240oxuJKqfVuRua9rC0hrElxh8F6z5PkNFDUKhwQN7BeNrfCMaqp
	 qoXDDOPD6/QlN5ZsY8CJ3amzux5HheN+vKsBtJEJKlX8czpnoOtiuOQozk8M0m8EcXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OY4njL1p;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C667F606A326
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C667F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OY4njL1p
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so23707765e9.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796635694; x=1797240494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XNR9HVoY4qzcFaE45CIJcnpnMlj13vSafXQNupvMS8c=;
        b=OY4njL1pTqZ4yLLBKc6hUxUgXUGkRMs5SkOsTju6ApJAYo664EIOSW/51NBEQxWTNJ
         9zjss67JiJzIAQ4Lh9Wk4dDh7V6WW3n6wKEVHFKOp2BYt1zhOJqm7G84eLKyBzRZPj4M
         SE8fQlj0D2TyJudPFdlFEXX/lT3vksKvVIQTspAY0OE6bi0+phpWRCd3wU0sQZYFQu3H
         btXjSs7ck1UBpChhuw1uz+X68A8zMi43BlWMQ1trtEKx5exeuC//+z/HSztOXJtT3Bk0
         OYkoqw7IWuqjKFgJNDciX3aNVXKv0eyfHbKyD4LIEcUEI+qPF7cn5qUtaYZC5I258EdS
         p1BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635694; x=1797240494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XNR9HVoY4qzcFaE45CIJcnpnMlj13vSafXQNupvMS8c=;
        b=dWpRnXKmORP+rKXIL4m9OWVjM6nLsNvnKA0/1OjFaPQK+aef4wJQwAlTS0516v0iyS
         BpRrpcLx+g4pGFtF6wFRw9Uy2jEdl/lKDVhAq3SfcywdapvTnLwH+VtDsZQSwbNspH14
         xBsY2ji8n1AlStIpioWxzNdJllWAlGRP3HLgYG4OzfdEzZ+JezMHfQskzKMCyOGZjg6U
         YjCiVZjk/xM6HZSYKXl6/lAVYDrYVjJ5KuWnTCQCke7+QsarT0vr8kmkBQf1jHdH38O1
         3vc9Pth6kELkX2F50+WqR/4Ah9c33HBhoqLHhoZ3pzCiE3dN7G1+jvSOQ4mUChPjGzZY
         7daA==
X-Forwarded-Encrypted: i=1; AL+hErHBS5YJa88mSU3foJHBRIHlLJLCKEXo2sylU0n+J/rPyjA+1JP6OhkegZyy645A2Msg9KkEd4bg8hUE@vger.kernel.org
X-Gm-Message-State: APuU4Z+ho/CCTeAERDmDT29w5N3enMKmOxAffkybnJZyRSo/9BNr1ljK
	3DZ3ZiceJohsOEZ1KIKlqdh5XMwD9uEou1T0A0G+4ccUMTSicBNMbj+3+U/0ZW40nnk=
X-Gm-Gg: AZFdTZcuQt4hX+uYgm09yagj5LubMDtcR3fAlQgdMgkRcxK+L49P0UuIUx5P62YIBEZ
	9fDppNB1dGSTqRAsHpQIqfpG0Uby9aiQDrsnsx0ibYup23/iW6dWmW+NAX74mjgGXGofibTqGyg
	8SsoGDV5xsT+lkQHzoCG/K7sJLEE67lfn6/0DtHGRBkG7E0HcajKM3wLAykW60fl143U1V8qgmi
	Okhi0MV8zVxMXnbdw2GF5bDVRm/GYIzW0EFf+aMfvzFFR6RY0npsYfaVXo1m5VfiQ0eSiK79gK4
	UhMBuU/2qduo7oCPCVEh5y3JoQ/kAxwIe7AyxqscEBzSOpa+vfhkl94KI+VgBt1j4fPJkJNdM8P
	d+g3RdIUDiW62Ct7oF5blIlDQDxFVJaMagi+DPamrVvNPzFyKG/VG/g5GcpFnecopWYSW5q+w18
	1GVqsH5iFRJf5MOk69Z2fHInomEFfF1fN5gNUwheNYZm/dp+AjynH6vm1LxbHX/jwdNuCCHo53G
	ixlHn1rYZedrTobVJsmOpSpYrVu1NbJnb375XcbV+WiZnjUqrphMj/V2M4FU1Id2MNmc0kJ3jft
	tB8Ae9Y9iGqf+2iwhUe++HbJnunOwN4PKr38k/M6cKZeWpJJ9ljIieiCxqbDXs71tPifJENOu98
	gcCpzDM5yAenbv74909QpycGpqOS0QKU=
X-Received: by 2002:a05:600c:3ba6:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bbeb8997ffmr242823345e9.13.1796635693797;
        Mon, 07 Dec 2026 01:28:13 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e27sm21632310f8f.21.2026.12.07.01.28.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:28:13 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v2 1/2] dt-bindings: display: panel: Add youritech ET050WV05 5" LVDS Panel
Date: Mon,  7 Dec 2026 10:27:55 +0100
Message-ID: <20261207092756.415080-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207092756.415080-1-frank.obergfell@bytesatwork.ch>
References: <Message-ID-deines-v1-0/2-Cover-Letters>
 <20261207092756.415080-1-frank.obergfell@bytesatwork.ch>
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

Add the compatible string for the Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel.

Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
 Documentation/devicetree/bindings/vendor-prefixes.yaml          | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecd..c3ba098486c5 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -389,6 +389,8 @@ properties:
       - winstar,wf35ltiacd
         # Yes Optoelectronics YTC700TLAG-05-201C 7" TFT LCD panel
       - yes-optoelectronics,ytc700tlag-05-201c
+        # Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel
+      - youritech,et050wv05
 
 if:
   not:
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a75a0130c4c7..d241b4d4e3bc 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -2007,6 +2007,8 @@ patternProperties:
     description: YSH & ATIL
   "^yones-toptech,.*":
     description: Yones Toptech Co., Ltd.
+  "^youritech,.*":
+    description: Shenzhen Youritech Co., Ltd.
   "^youyeetoo,.*":
     description: Hong Kong Cybodev Tech Limited (youyeetoo)
   "^ys,.*":
-- 
2.47.3

