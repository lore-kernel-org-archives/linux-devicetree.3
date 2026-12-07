Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655749;
	b=A4v/4S7sGH+BCqyNgQmhycK1+AibTjJeCl8+nWj8daFboDJelMWUonS0dNYh2ZBx/wMB
	 gWJWdA0nkF2BWaDTVOkZAX/hEp+TFDUadBc8gjtRv0sezvmB/ywwJ+0zWsYQenuCkFi2Q
	 47lxJYfYIB9XuSRPCxcTOiXVyf9SP3dDYdlaWdYs5tkdaJZZdD2Caccn3Wdnb1pozFVO4
	 mLD8sc64jBak5ziUzns6CUE+LcCKlAhskSrFu040DbdNfixbi+nDFfW4mM+k3mg+c0By7
	 8n8WWWtIsUsa0MRbh8Lz0H/z3n6W96jNqbfVUQUHYBFOlK5hcMNJh1n28ddYLITS2Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655749;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=MA3YxFuLL/5bhXZl8LVIIXRhTGWVuR0BIjDycDBOoXs=;
	b=nkFspf1PM3gWy0Q7OeDqyp62yB4tlL4LToWh/JFuRz+WYOOaOB4cQzWJmiZpjv4cWYHI
	 h/HJGypMZBaJFWpu1+WuABq5ePwpzopOXuvKoaodb2ktMm6kNS+O+MIIrzxXsZhEoDKMB
	 4Pt72kjuzz4cBRy19HXNqOtjgZIxjA5lFOHbUekV9XgqoIs/Gi72bA+pSuUmxOQSphFgl
	 BytC/Bz7+AB2I6RpWt8ZFXngihyNsg1Q31Ah7xjEsc1KHfDuHomYc7IJfMm0lu6yd1qGf
	 G25Bcxov1J3TnOBgF7mTDcAiKqVXM1EYwM8jlvfXGlLWwvmHKKGarJL0sgO9pVS2/Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=YmtYf9Em;
	arc=none smtp.remote-ip=185.136.65.227
Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08A0606A332
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A08A0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=YmtYf9Em
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 202612071502199483ca05fa000207b0
        for <devicetree@vger.kernel.org>;
        Mon, 07 Dec 2026 16:02:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=MA3YxFuLL/5bhXZl8LVIIXRhTGWVuR0BIjDycDBOoXs=;
 b=YmtYf9EmMurn+9gRYT6EZtHqLDmvnwdNA3pbXFOVvdv1N39cS8cLRf/Pb4PuCAtHX+QiPz
 Sxmm1iXVuQ+XTtC/RyqN978gRbE6kevHiAf2ayi8Zk8/gWTlU9O8NK0YGjQ0gJGrJ1mCmC+M
 yLTBrY1cGURYgqo6mMLglOXVv2Mn566CzF6oclrCcrjwIYDIpm6MaBTHMGd2MjJ9tKrc5xyd
 /xF53Ou9R3vPyRUGm06/u0runj8BBj8EejpPHRBhoC4JMyOOLVC/b/2toFLWPs4DnrBBGMKV
 PVWTVsITT0kzDbitW2LVBL2e5ne74jFNFsoouWPk8X2Up4vdjjv35+Sg==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	thierry.reding@gmail.com,
	sam@ravnborg.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	Wang Yang <yang.wang-wy@siemens.com>,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add Goworld
Date: Mon,  7 Dec 2026 16:02:04 +0100
Message-ID: <20261207150206.561354-2-alessandro.zini@siemens.com>
In-Reply-To: <20261207150206.561354-1-alessandro.zini@siemens.com>
References: <20261207150206.561354-1-alessandro.zini@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer

Add the vendor prefix for Shantou Goworld Display Technology Co., Ltd.,
the manufacturer of the TFM19048B LVDS panel.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index cb469b8459436..e0de85e8a10fe 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -712,6 +712,8 @@ patternProperties:
     description: Google, Inc.
   "^goramo,.*":
     description: Goramo Gorecki
+  "^goworld,.*":
+    description: Shantou Goworld Display Technology Co., Ltd.
   "^gplus,.*":
     description: GPLUS
   "^graperain,.*":
-- 
2.56.1

