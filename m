Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397148;
	b=okVKxakKn4O9bGkfXghkc997mx5nhwOyyBHcAZjiyEk0Pem8WM5ghhZmaGR6Rfk74GGe
	 C6V+I3lANMbu5bopJJZqwvn0G/dudkGXD7jXtdlZf7WMv/KtA+nQdRuBsXPYQD/VxzvxL
	 RjRqHexGO+J5KXMYZ60gagq3LjThFcZ020wz6fNXcK9BLZ/BmvPI9Api9NMyEr+Cta7qo
	 3JVesocIN9mRQHhDZqT74xJ5KfmhdFe7IQ0QHGD6p8Ip+l17/soq4fjuLS2oS1pfNV8Iu
	 2YzLRR7P1sOE635g3AxcD/rg//g1A/hZqpPyziZv/wGQMzF7/dAtpf9S3odqciH6XNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397148;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=7ICmPL/J/asr+StpcUtugCLBUCLsEeGUNduGb4EAPYo=;
	b=Mzi/VBR19XFmytZIsMpenyyW1m3IR3hrMnXbVlWlYl3pTs8igSYQ78UqJjjN7/DzuB4T
	 tF5C0/UVLMpnT5s6WOMwY8qnYEGV+ZQG0miZl+y+mv3Sv6X8vhWwTQQOaaiz27aBq4G2i
	 PDa2jL2f8XHD3qW0Z1/rUfUaibmZ4SAcgKQwjuCKZ6kCYTvnBvggGAZ704V6cy6oImhSO
	 Yz7WfwNuB9w22kalRM7oklKD47OyyUPbqDwX/tAXxiKkpACTMe1PLPWnHjkJniNeNR4Ld
	 9NqJJY8iAb5d3aGFH6Exo5AGofDQQ7MnlZHJibepwQJlERzoyXcHykPn9nvEjRUS5ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b="i4w4/jSN";
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6403A606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6403A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=i4w4/jSN
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 2026120415122055af5b0c1e0002076b
        for <devicetree@vger.kernel.org>;
        Fri, 04 Dec 2026 16:12:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=7ICmPL/J/asr+StpcUtugCLBUCLsEeGUNduGb4EAPYo=;
 b=i4w4/jSNNwM6aKOG3Ls/3n2q4ZnOGuXYV87aAgTw0ttSecUfqPsWRuGAF0Eoey3qWceq0Q
 eLO6Cpqw/2oaJC9oPxyq9nY297TFevE70wFisaRZVD0VG8XPtRI/gG9J+MwvOd7X2zKh+y2A
 rUL3qKrpHEYaBwBTiyXSEA/NSF6TrrNAcOYkkGuAORZXIKzjofmFrt50vy4u1jFPowQo72p8
 BLqTB0sAa1nmq4d25uB4EZqANPRlRCCVoyt/WBtIlUkkqv6QBu1Vh0ScK0vnzbzRLSdcr6FH
 wvnGQq+/76rkjXeMNeqh0gMu6LihTFyMSSVx96wJY509WV33UTCT2M3Q==;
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
	Andrej Valek <andrej.v@skyrain.eu>,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Techshine
Date: Fri,  4 Dec 2026 16:11:59 +0100
Message-ID: <20261204151201.515408-2-alessandro.zini@siemens.com>
In-Reply-To: <20261204151201.515408-1-alessandro.zini@siemens.com>
References: <20261204151201.515408-1-alessandro.zini@siemens.com>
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

Add the vendor prefix for Guangxi Techshine Electronics Co., Ltd., the
manufacturer of the TS-P0700031A LVDS panel.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index cb469b8459436..e7197223698d7 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1732,6 +1732,8 @@ patternProperties:
     description: TechNexion
   "^technologic,.*":
     description: Technologic Systems
+  "^techshine,.*":
+    description: Guangxi Techshine Electronics Co., Ltd.
   "^techstar,.*":
     description: Shenzhen Techstar Electronics Co., Ltd.
   "^techvision,.*":
-- 
2.56.1

