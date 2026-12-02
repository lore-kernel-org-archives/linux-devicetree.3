Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245958;
	b=m3sRg93cSV7tZ3dhJww4sMj/rhgnDlfQkswkvFP1j/D0cFmynQPlD5p+0lo9dC+COULk
	 i7YmH7RKvpC0Osf6aCMFS+AJcKNrYTvmL+w+dntUYg3ogefYNt0GTaZTMQut0HIzKwVtM
	 oufnk7VTpnbEHhmrJmRJapZjBvpl1J1U7Gt41s8NKDvzyMBWFwouNCLOU3tN/Fi1YcjHL
	 OKcfWYJWe8iRh3azvLDFEbBX1TLDFoONEQAreLiglgiYtr2o9Qd+iGzgZlM6CKSPE43JW
	 2at9unGjI4sZ14QdsQMDaA3PPn7No5U3amFwQITn9GDgKCZpy/fCI9QGmpPXmUL7hKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t58WP09Tlz4mBXGlvClXA/QZyULDSbmUuJipiAF876w=;
	b=qyGKEjxTHzT8GGMmZTwxBvvNOm8D2mZtbeNAB2Rk1qY9925PsSyYUsZ4nL7nhrrgoTF4
	 whUBwbtw8zIbu9lsaUneSkSvNuNm2PxjglN01zJPCc4Zh8k/1mcMVHeieVxXvVIYR23OA
	 7mbdVwwqYWV/oyktHFrrspRJ5VBrZIG+65jrOkURxTo2b2TXpt7NhisxOSr9QdKQE63+u
	 G92mDuuOK+NVnuFC6ZwHlLxXzhpY9V2FGqcQ3PVdtMurbumhmW1tqayo9uoVwEf0yX/JE
	 J1c8bZ7Pj5kxjfWBz1TzjYhP9D8wMzMOPIlqrJH7nmlrYJoxF4ieWfB39uFbkAl6bQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v3a5q/dT";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24A9606A336
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 21:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B24A9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3a5q/dT
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb606491faso69808175e9.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 13:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245956; x=1796850756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t58WP09Tlz4mBXGlvClXA/QZyULDSbmUuJipiAF876w=;
        b=v3a5q/dTK8EHH/XQY06K5GMh3/zXP31G2RSGDGhszsm1KLHZHRc3fy1WfedUT8/yva
         Omdn/kPFWdvDLZ9jsLWXsBevoAPy+tVBgXFsysa5EEL8UOHsduu4m+oJFnby2Qcy7+7w
         o2LRDmpDHc/Knc2bQBHSefKPD+/bHbTOublJK85Z7EfUqm6e9ouYs0b4U6OVnlNHkED9
         UZge514Z9ADopEMJRwcqJx6lOqZetawLoPdH/Og87wx+wYSaYR4jCfFBMBJJnJkpVbV8
         cPpwjSoXbM1kkmqL6p3EvmLWPdLkywZa/iugRLmfrdlENSZt1NGZpr+Fun3O5Kl5uQCD
         WD1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245956; x=1796850756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t58WP09Tlz4mBXGlvClXA/QZyULDSbmUuJipiAF876w=;
        b=Bvd9bAwyjMjmDXlz3ZpQGNDMSJxD9JxJc1Tf26/MWsZFWRi8X5aQQSL/uQoheiQBf2
         j6JUZqjVa2XX0H+3CpOlBHVZppvuOBv0eMaRMLGXI/s2Kd9niMnyD1qtpcpBIM5Ugfwz
         +xnZLBuGd/KGiMNYC/aPalTIBtVuhYlDWbPwWPrIxog7JwigDIh7ipjSLCqoZV6rdrW0
         3NBBHu+7GpDxQvFx65UXkFmM+uX7OqebG3nArzKK8fFvH7ZNcDJsHDJ71JojGMgWj8T1
         vgTlGLRK6KmE5mE3QtwIoyRTuf4kzewCkpp9QiA1EB7M55P5U390uwCMo2Ig/AobS70q
         ouBg==
X-Forwarded-Encrypted: i=1; AL+hErEJRIQXgKl0YCLTSW89gg2BMvYLQWbHF7ebS+hktcXs2cUE2ylxgq2XbhOP6XMEi+FDc6c/D/0rarTJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/8f3OssNWGZXs0Sr9SxZDc8koimaXYTFiidS+mx4xV6/w1szqn
	9961LsmiUK3kFpnHFhgaRDKDXVJUer6s8atyo1eM/jY1UPEJzYH96syJ
X-Gm-Gg: AZFdTZfi7dLwtoSJ6DZbyqmVO/xzyvjg8UzpDrNufqSaG04uZLp2iaSsNIOFzBHkmUj
	bBBQRzIgPqxtOj7IHsBQmFbNeVDxalHsDXNMVF4Z09Pf+BVUHH1wrvN2RYeEV99zfOPIZT/aGgm
	2Ks2sVo0nSDGuNiYQEAPLw2Bg7klAzr62rW+JaEmDpu7a+QyxuPGz3H4kmlWm/OSPaI1/HVK7D6
	A3x1E/3ZGEdxH4fPj0dmW4R5fw+hI/W3Mjwb7v33pj72RD6mgK/LGsIMUFQm4xvwTmHC3s5+MHd
	INSuboIegr0kfYCDP5+XsN5dr/Bxq4d9+pUgy5RTYKExG70HTkujc4bxwpL7kg+vOg1k+sjAWSp
	mpaB2adDttVHAFiWORD9RtUX66sKm01Ioq1bILk5rmPdWAnb9GWcgdP0Y06ZkodDf7QroGN/AaP
	5UkYd47SqYLSPUFvnYMgMd2roQ3yJTpebbgI997BfcGCrxjY/+nuIzheLEZRCFDLmhMONlvqOnz
	hrDDUlOHBUznJHOQlUpoq92IXDfjHNr1B0GzxEfa73BGVEgiKbAf2Bg2NMNgPgQ44laTA1HvoEY
	qfRnhAkBBVTHlzeeO+2L2DuvzEQ2/TlkTtPHyjmtj0OffrEvBJGx0P6LQP33I77UiX82LEqQVCt
	8GrILr5hsaN9Vlpjb+VXrNPkAwf8Upl7BbUH0FWO/YLR6IQlNndRTTYl22BJ/26vdmF0r52jxlw
	uM0rnxJ27fSy1g
X-Received: by 2002:a05:600c:8709:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bbd24b94dbmr107202405e9.33.1796245956145;
        Wed, 02 Dec 2026 13:12:36 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:12:35 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pierre-Hugues Husson <phh@phh.me>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Shenzhen GPD Technology
Date: Wed,  2 Dec 2026 22:12:31 +0100
Message-ID: <20261202211233.3024959-2-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202211233.3024959-1-romain.tisserand@gmail.com>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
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

GPD (Shenzhen GPD Technology Co., Ltd.) makes handheld game consoles and
small laptops, such as the RK3288-based GPD XD.

Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 0c94832f4f47..821071c54fd0 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -702,6 +702,8 @@ patternProperties:
     description: Google, Inc.
   "^goramo,.*":
     description: Goramo Gorecki
+  "^gpd,.*":
+    description: Shenzhen GPD Technology Co., Ltd.
   "^gplus,.*":
     description: GPLUS
   "^graperain,.*":
-- 
2.43.0

