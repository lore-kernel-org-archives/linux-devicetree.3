Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552298;
	b=Go0Xf6f3uUxIvLwbcqlB0+KPenKbhOfu+qlUV6FOLfbxUqMTwslwSwukI2ukBgHDAAdB
	 2IY0BTrX+fTymAv4hXRnE6fUS8wDIK51NFabRJSBIWLsaHdgo6o/K1A5fo0eiO2AcsYTl
	 Ms4iYN3tAK7XaMN5d0IPL45d5J0JobIElkx7TnDfus/qZICWpH5IgVa0bhDVZRvgOfn8U
	 KUNOMDT0wfe/g6F5lqeSRB2cDD8fEsIdTj6r2Qx8UW2TJPOn9ZI0mQifjO5GvLRj6JbNc
	 XbGBc4/djp8c3IRDEllNJlICdxsix09D/D5DBXjgkMDCCi7X4OB4znq0Ks3n8MIGB0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
	b=jmyAspgCpxbIXO9iHUz6uxYjyvya9gdMGzsPZMkxxRE0QQ0WspMD0p7mLhRBvtzlFft6
	 61vvFrZ6pwiQvQKP1g1Djqjj7MLiaML+QCvPZTkIh0mPtB2uxg2UaLmiIA4wE0EH35C4u
	 UxNDu6o7/UN72cdygjxI83eTLac+wV0jC85qF9McvWPKaasVrepZbOS6V03uiQYtJiPZG
	 G+Hhv+M6n9iSZo7hSglSIHBobNyRYYVWRW2ux1DskCF1C+47luLIc6h7Tkic4H7uuNMZN
	 IbbX91OWq+LRoH0jNkrli0XDHkGhqJMOBotwwf4mWgx0ryffkuFnCVWVZ488ba3mYBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GYd1JE0W;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEC8606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GYd1JE0W
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38abd922fc3so9804488eec.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552297; x=1799157097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
        b=GYd1JE0W/rWIqreEQdeUsstWQIWV3z9usPzZOiS8LwzrR6ql2I4C2KDuAknjfjzM95
         NID9qol/oLr+Iqk4d0sV9R3u9v6UGzE+VXmE0bPAPzpViWJFLuO/vVcUjtb7TSg81LDh
         cWlltvO4kvyni0U+1/YCAb1XJjj+1EzJPiKdeH2UCBDyHtfjCkcH9RxiBZKdZvDlAJqT
         e0Nh8Dol9vsj2EZaxOpp9xjixZDoHHHtIRHwmAaUQoKO0PZYrudt/ZN0do56nD5Ss920
         BbvSGtQn/B9spEb0/RZYypy0RpQf54B6FGBgOoHgjMZpRH5jokyhojKdjgN/vpFKOId9
         JpVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552297; x=1799157097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
        b=Fp43ErgKfm9woHuseS91A8IZ5OohB5WgEmW6sRouZd6xkW8XHqz7c491mHnEcnyNch
         lGKz8flcKLm6tbm8Xaa4Ec3rLq44bL+c3fxQGABVMJarerI/ljgNjZL6MD5O4RJhTs1u
         z5wxaD8RKDg0m3Z2ftv3uWSi1eLyjPb4ujGuL5pTuIm/PYpnX23DxRGu7cuOIi2+gwQL
         SpFILkk+krQuwZnD/gBv5f0YO4UTK3G51C+c4a1Z0lJ0AbP56ZhBK29X5pFJ7ybYKO5o
         /r2rR4OB/3dgdsa0yCdaKliM8Fki8VTThBzlgaHV54qRb5Cw5X/ribURhsHYslkDr1iC
         dpMA==
X-Forwarded-Encrypted: i=1; AL+hErE3aXHX7sjTAFvbdQqOe1RBHXmJy9nSmEcLdhJKQPaemy6YqpZ5uZOek0hoGmIp633q7HJ81OsGoZkM@vger.kernel.org
X-Gm-Message-State: AB4q+uEHD54nhhcO3zBSIK+nN8SJZ9vMoYGD2tyEThjGE2bRDnFZh68T
	/kIf0UH+94VToS8Kt9SC6cShglGNsuh1yhKBzg6D+j/fl4q2QCTN+WoCLUec9cMPPRc=
X-Gm-Gg: AZFdTZeGiUgbtgH9aOD3Fp/KuvQOdL9qh+fvtWmmg0eVxfZMq7uAn8/lop9k2MxX45K
	/dhmk0yG6JkzwfbvswnERun9AS26NQFchgz28fjh/8fupLAmKkDibCxLC0a80V2B1OE6ItlYihE
	vG+WkaGur9QM9rjVrDpNGBYPRrk4rFErBGZ7+NIL5L+fPNVy9rdD5OUMzzY+k0jSXcGzhHjPgvA
	4yeepHy3VoVRnCgPuJ0riuZPizPTEwarle978Fjmhua1uxMY7ONRt/x28N/Hb15fw3vLtawtkRi
	HLr7XaLc6bvntbXC7El2ld3wh7clkOAVw2NhYoiZH4HHZ4tn/Tpps3UFGctsSQ2Oah4Qvjm/mEb
	1pO2phY8oQ6/5dOg3+Rdzi9Uwc5FT2FFEKMKiTxiyhmVnHVb6ZRoq+eA83gs5i+9+mSjNjoBfVL
	UHV0ktXWLVMrXPXQ8PP9kvucHcJR1npwprfrEEqQHsD38QA6GBBnX+MoVp9nbI+gyW7D6ptlsnW
	lu2lz54pua6A7Us4/67OBLabU6TvRmQIovSSZ0fZC3MmZb/ntaz4gz9GNobxE//Sg4sQtjJPlSZ
	6CVCsL0ymCbtxeKCXapL9uCPnoPpGsJg+mC82KKXMfjaNPTkJVfa0cVnWsUNV/cM98sKYrwdRer
	suRrf
X-Received: by 2002:a05:7300:4349:b0:389:9662:df38 with SMTP id 5a478bee46e88-38b27839c6bmr34816761eec.5.1798552297254;
        Tue, 29 Dec 2026 05:51:37 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:36 -0800 (PST)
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
Subject: [PATCH v8 2/6] dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string
Date: Tue, 29 Dec 2026 15:51:03 +0200
Message-ID: <20261229135107.209293-3-ag@ffroot.co.za>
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

Add tibbo,ltpp3g2 to the list of compatible boards for the Sunplus
SP7021 SoC binding.

Also add myself as a maintainer of this binding, as I maintain the
LTPP3G2 board and its DTS.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
index def7d0cfeb31..8ec006576f74 100644
--- a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
+++ b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
@@ -9,6 +9,7 @@ title: Sunplus SP7021 Boards
 
 maintainers:
   - qinjian <qinjian@cqplus1.com>
+  - Andrew Gaylard <ag@ffroot.co.za>
 
 description: |
   ARM platforms using Sunplus SP7021, an ARM Cortex A7 (4-cores) based SoC.
@@ -22,6 +23,7 @@ properties:
       - enum:
           - sunplus,sp7021-achip
           - sunplus,sp7021-demo-v3
+          - tibbo,ltpp3g2
       - const: sunplus,sp7021
 
 additionalProperties: true
-- 
2.53.0

