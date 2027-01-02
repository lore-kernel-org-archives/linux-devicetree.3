Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900441;
	b=HMXrosZkQEXOvdW+/kdZ8YmschHFLIQggq55h2h435gULHiYb7C37BJTQz9Z6qFYa3BO
	 3Od5T+gjn+rz2w+ZVEWDUvMjNhBDMv82PBQtqMHKMiMzp/IOUuKvFm3larRuf2XqVpHDd
	 i+LN+iDKrwcqFyfX51PYqtJnUe7liNowpK2YzIth3tO5HhXuGLr1WuOePHt/k+HZigxAb
	 n4ednzpLufXSsxa7V5uY2qCRJe47NpFMoL1GjuINi05g1eowhMy2fsWXFehmMfvQePU/S
	 cjZKN1cptXE6JBBYVadpgKsrCSZnZL7kSpnK+mEFSmDsLaW9OQcOkVbcbVaqe2GZggg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Z6q0hs5mpkCw1OMCHuhn30StZPUPGDPw1oDooQR7yRs=;
	b=qC1qftbhHgqBi6cGl1QU+1xnM6+T5sAoQxeRxCM5RMdKWgoeQihnH+VYiNdnUjxe9PZU
	 cYlwk2Tq5pHKSGmADdaCNygVCXgu1yAnHTtVPTN59V2dA38GeSE/+9NqwrFTQk0cn3iXd
	 01PW4c751CuZJsOAcgN4bdzGwdIKAeECV4ywmzAc+PvoQr61LjcykecIA7vEOGE7TlEYS
	 7mrm+OpB1TD0chfU+YtrWyOhZMK3OiDEHxh9eJ5mv3ev4JxEvDP206tEKaJw5Ac3F1Yg0
	 kFOezCGSogTEwJ4Ycip9HazN23erPAPIpbwvElAbRGxMut8SE8xNgpLdt7vmfSrEW1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX+UHC+d;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C72D606A68F
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C72D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX+UHC+d
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so79774105e9.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900439; x=1799505239; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6q0hs5mpkCw1OMCHuhn30StZPUPGDPw1oDooQR7yRs=;
        b=oX+UHC+dDo+u4/jZ4dq4k2IOUdfHhnRK7QP98wix3y7wbpclbIbm9rKalFhrx58eDJ
         jX1hUlyirwajl+BwxVlvIIJ1gxaCRW4IaQ3UZMvNpdoxVa88c+RD+fCfptQXFGO4//aD
         drgksuQy3FBHCGa0Px/1SvckSK3P9dLzDtwwHf1pBtNAcaZ5ni44RyvVdhlGX4hKOvFd
         DisAHQsYqM5JShnG+dAHLav1uJcGLI3fFB6W2QvDNahgg0eVuFQHrFB6bJo+B+oDajZZ
         iBjwEfaG1GOGl9xqPrYBNme7dX2bg5K2QgrfVSBP8A4mPyo9kEiFLnnjxga33o+m+6Bp
         JjzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900439; x=1799505239;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z6q0hs5mpkCw1OMCHuhn30StZPUPGDPw1oDooQR7yRs=;
        b=XWjbkja/WsbtwrtePcufhWnTFNRqd9en79nEhldJiwSawypKgkwg20uDOOXo5cbJ/P
         coSntmNZqNY//8UTXxcIDliVgaKW0st1wOgwVmGokKSN7mXl+X0IF0Ai+hWmdtE8tf2p
         OOfMYv6g7iwCDzzynE0oOQRYj7CCFvdKWP1ooJRvR6V7OJ21x1MA6lCiTN6Vj6c78CGw
         w/lzgfALDvqKU++A0BY//Id6ubzsU7LOVKdzocd+j34Tj3be6B6qos3BKkyZ+rGAhF+M
         ENNYDnTtCzNBrX8T2dEzMplnThcGQmEtxG8PPrRxKYhNwpGDt1wml3yZUjEIqdF5KCYB
         x0gw==
X-Gm-Message-State: AB4q+uGEj+GW9kidSCeqNxK2iURTZsdsxzqTAGiSTD2v3RKizwC3QBWv
	qdgh+yvPa6z8E6aZGImt3f5tWjlVITm6Eyjz9ufYwn7qUVPDEK7YcLRA
X-Gm-Gg: AZFdTZeLM113PxFO+uPeuehxRbSfIo/Kudyi8gJt+Cua5jxyg/qnGMhvCuPYyVumcSt
	rb00rk6xnE3efRn+5MoPrXA+++Gzum4x9sI3k0wiAHvz10gLnCwapcJdUD4TygsQiUKSELbXugK
	GR5OOYqHgONLuqBMJyCQbPrEy0JlLwVTFIPBlSqS56GdFmWdpQbcWyB6Os25ZBCuTEfAvrlcJ0m
	fYI6/NSmRJtH22yDluLHzlQZv9W94vly6NESY/Avom02qaR6U2UmYLrAOBmp8PvZUu5vz3faYgK
	38xtG4p9h8IQGT+wIgqHxARnJO8uRfI++Xlkoz1GWC50FoJ63QYpLKZl4dlMy0t859Os8HaZFaq
	CfkHkT7EPi1ZS/bC5Th8j5eWW633fNjEdhUflE97iX3zFqTwDo/o1oCCBHv+/Bo35AN3+H0Z31A
	xWVt829o6amnIPLutUYWFaIiHzGlcRT88C3vMGZTOZI/1O+RyKrZHL+9gvwjazgLX1JdnngIm+r
	anRhASKcrJJ6FeVmDGze1HBkYRKnSl7b8mPcwSePULmvyEpOEPi6lNWiJzMBypzw6HEfpidmJ0A
	QxJe3jb4G/IpPr5F0Dx5pYqJBqwf+PPf8kJH1E50tGVQ6sr6nA==
X-Received: by 2002:a05:600c:8b6e:b0:4bf:47a0:a121 with SMTP id 5b1f17b1804b1-4bf47a0a3e0mr129750915e9.26.1798900439558;
        Sat, 02 Jan 2027 06:33:59 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm916980685e9.7.2027.01.02.06.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:33:58 -0800 (PST)
From: Jose Manuel Delgado <jomadeto@gmail.com>
Date: Sat, 02 Jan 2027 15:33:45 +0100
Subject: [PATCH v6 1/3] dt-bindings: vendor-prefixes: add Magicsee
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-magicsee-c400-plus-v6-1-e090d6a74d53@gmail.com>
References: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
In-Reply-To: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Jose Manuel Delgado <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798900436; l=859;
 i=jomadeto@gmail.com; s=20270102; h=from:subject:message-id;
 bh=Nym1vbb7cFzgfgqwTvm8CqMmej9Hi6w66EPti4Ja0y0=;
 b=96gqZRqeDKxGXWVHV3qiray2p5wUY+zmleiSHXg/8pk24ayAEgMLRau5crSuG2Wfy7A91ELNG
 mGiQWI6aFgoDpohajwBy+ph/ntYN6vwGIU60xLBgbn/HFCXCqvuv3KE
X-Developer-Key: i=jomadeto@gmail.com; a=ed25519;
 pk=6rbeOYZ5L5xTv+UcgGvzqAev1CQDmqqEb+7hwO9nPJ4=

Add vendor prefix for Magicsee Technology Co., Ltd., manufacturer of
the Magicsee C400 Plus TV box.

Signed-off-by: Jose Manuel Delgado <jomadeto@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..d50862e7e9bf 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1035,6 +1035,8 @@ patternProperties:
     description: M5Stack
   "^macnica,.*":
     description: Macnica Americas
+  "^magicsee,.*":
+    description: Magicsee Technology Co., Ltd.
   "^mantix,.*":
     description: Mantix Display Technology Co.,Ltd.
   "^mapleboard,.*":

-- 
2.98.0

