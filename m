Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811507;
	b=q6bEfYANMA+Zng4UiYCohxQ2IudGmloK2fHdXrQXwFftS95P8XNeeraCzPCbcOagtVwm
	 2YzDYPeyd614qjKxR0gLn45GVUY8p26edb0jk94f/Q3oliaiX4bAz3cEAA9iNyMRGv1TI
	 3pi4Rt/I4X4NLKrZZAysDVO8MZq7CHZ3OPvmTLVMBhhatxxoc7tj4hwTlGhk04aJQ1FcB
	 29VVnRX7ocXu9Rqkw9SsFfY6FTjtxv/SCKOCAYoNd14LvotL8ogkkT4VreaHcQEWj7CC6
	 HasyBXdNddPe2/Q23AVCjwZWCPkvI9n+qsZoSIqh8c3oRg8YtuVKPm5lQPJgBlxLagA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4lewQhGSDPDdU4g+mJ5Nl/zRGijkmlPTN0e4EKoYpw8=;
	b=hka6uel9BbwBBPx6WNRAGE2aGc4WrNSHVQZV03AaxLBdquAmrVRkmWckVHNoUbCp4P6v
	 enmN89CUa7ESgWnyxeLUVr89tC093mYyibXL6YLMos9Qc2bOIgJkuwisVhKhq3G0qX0SY
	 Tj5c3GWfm65ADpdAYgRrrPFuqSQDTekhGJGRzWT8Iavcd90cMv+jl80iQS+lFSFl6ew/w
	 0NWa+CsCeHZ4rSJt99fZnsSkCG/KZsX3IiAJ5F6rHou2YF/agdJs8WuGbYluraqNOawIx
	 LAAtFKLacgAJClxlWwQ4e+8ivxHTlbOm6wvkfq2Ej2VZd8kioyWjAyzg3i037hnywVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCfEPvX+;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E916606A33E
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E916606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCfEPvX+
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so32896195e9.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797811506; x=1798416306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lewQhGSDPDdU4g+mJ5Nl/zRGijkmlPTN0e4EKoYpw8=;
        b=uCfEPvX+NaouQKUJrqdLdyVJCBYdXkTm8GvXuyHauNUGLE0uDSVBLrotEYLs1W0Iev
         0nWgdIM77xUcuMNbbuErszbd30ixL+LJPkohv2wVWLhcZzhgQmFAmqw1sHD9ZtBzi6hR
         k/B5INhr7+nzFk3XXAaWSl3jjDfmgKYtA30DH+suzRmFNEsrEHpOxLI5QCd9fNayHqDz
         ZarUFuih5vwJNZfyvglLK8wgL1IkGEJCUkT3cv6M95CpVkMJD5eflyFWkvO7Jl65cDjN
         A18XDovs2y9W9eso83CANKeM79PPShXnmmwYwB0qZ3j86jpdOJh5ghC8COizAxHol0sj
         AEiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811506; x=1798416306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lewQhGSDPDdU4g+mJ5Nl/zRGijkmlPTN0e4EKoYpw8=;
        b=Fos0gCwoZhXzgQ7z2vKwtOvEDCsGBsLirg5mAuXM5htuA6JniJjnwWqD2DThZH2OSV
         kPPVHlxBWpxxji0yumo2M+9x52VLkio6U/1o0aBInp+6FdPeCDWPJTqKtrWl4TyMYE7p
         6RBJ5kOyaoZnZS8oj+A0MGVFLD+tZk6PlrFDPR7R6mWwdDtHYj/eCK1BmQ8mwJdNKV0L
         Q+K+RXXz6ddgdGtF2xRmCqhyjXno0f2ArNZHDJPzpZEB79VPalNLnBUlVqdH/7fspAso
         c3g2UgdpRfo7GBFzaIRnl2tJLFq7ptn2Wne24m1vrPsbBc3asUf6HLyZonxqhur6/BsI
         lR6w==
X-Forwarded-Encrypted: i=1; AL+hErFNFhPYsE8hD9dV8DsEOFJ9HOvpjmhEt5l58v7WiGAMd+9HOxlo1SMylQQ0GVOFbmwKSG53FbTOEPXw@vger.kernel.org
X-Gm-Message-State: AB4q+uEjg9ZuwjuKSDJSFEHIJkw3c4AGnG2ZI5oQSPvfUbzA0hmJ6XCq
	AKZ+YxrWi1xzhtpP1Hu4MfVCTXauRY9W48lZi6qfH+zbPZMM6iIqzNJb
X-Gm-Gg: AZFdTZcQNtkBaYhmcKcwbDIfEIhSB1oeDa7l6OfJI5wECJRzMRHIAHDSSAsZu3edMTr
	QpqqSlPPYijbUuJE7CzPwBl2RQrJb9ZxxUCBXynTWOkQeYxBbhRsxsP+OjpApSAquOyqYfCwI4G
	kRYw+PxiT78K5gIm4fV2UNAzlAa3RFwXwI80dCvvEQcKk3qk0nPX9MNuSfL5U03XMX1elOWiby/
	dcPIWAUdK8v7QN/zXGDUZ2F+qNYiJD9jki0Ca0UBOfGeK58roKRF24MnMnI8ga2rObNs6oy2hLY
	GfZ7SYZACoSqz3Ea8nNxmd/TYhd6gYeu9cmx4gBcwfMc29o9V4t42fO3d3jRDXSvZzIrY94mpbR
	CjcQoG/Ys4Ur8rPWjSNRypM97fBnOYhXP0P4DO1yHI1uOZ9qhI7VjKt63rti6jBbAlPDs/mAg5M
	LiW/yBxu2NheXoPp1PZ+x0o4CSJhLQyFK94UEGBON18XkjHOGtWUwUNO1CWTad0OXzUxdROO76O
	coXAHkPWcCHcJ8DPg6oTQHXMHTkjWRk3gBuyLFd+MTfRtmKwfmk1Ncl5S1k9AzE2K8kZLCIM5uk
	r3typm1DohWzIpoSEuc4bro6QSebzpoFpJjaLeOAid90uITPow17VdkmYTwlkcEulkx8WfQ0spb
	MuEeFuQT0teQ=
X-Received: by 2002:a05:600c:4ecc:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bdb2540389mr98060185e9.9.1797811505639;
        Sun, 20 Dec 2026 16:05:05 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm173369355e9.13.2026.12.20.16.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:05:05 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: rtc: trivial-rtc: add rohm,bu9873
Date: Mon, 21 Dec 2026 02:04:57 +0200
Message-ID: <20261221000500.765193-2-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221000500.765193-1-michail.tatas@gmail.com>
References: <20261221000500.765193-1-michail.tatas@gmail.com>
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

Add the ROHM BU9873, an I2C RTC, to trivial-rtc.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
 Documentation/devicetree/bindings/rtc/trivial-rtc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/rtc/trivial-rtc.yaml b/Documentation/devicetree/bindings/rtc/trivial-rtc.yaml
index 0bdf0ab4ff97..ea1883a22278 100644
--- a/Documentation/devicetree/bindings/rtc/trivial-rtc.yaml
+++ b/Documentation/devicetree/bindings/rtc/trivial-rtc.yaml
@@ -81,6 +81,8 @@ properties:
       - ricoh,rv5c386
       # I2C bus SERIAL INTERFACE REAL-TIME CLOCK IC
       - ricoh,rv5c387a
+      # ROHM BU9873 I2C real-time clock
+      - rohm,bu9873
       # ST SPEAr Real-time Clock
       - st,spear600-rtc
       # VIA/Wondermedia VT8500 Real-time Clock
-- 
2.43.0

