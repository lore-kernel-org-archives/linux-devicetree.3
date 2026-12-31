Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719002;
	b=oebdFifGOPb9iRZ5MU8pCTQk3e47delbkHZG99fvJJzm+bLZ2dDUhdYJWx1FV60bHGJl
	 jKDtMQGOdPoiLauoDdWGCNjXQVs9c9mtIz6Z2xkKZ8YlgX8n59J0i13UGzhMNFC1YBcGx
	 EbQYF63m32Rf0mNrK8oUH7GkR4nYA0vNZwCeVj+JkdfDDkzicpaMlYrESF4vL5zXSYB+f
	 bqLmZQyXk+xI/bRKL6etq7zbvIyJMmyJ6zm5Tgpq5y/oqKNLCoH/EAk/dacQMdeZ35nNl
	 SXO0D4ggMLRR/1Y2JNzmJkMYV4MWk9D5sSRy56XsTOgXcbF+Nt8uAmqgFjamv6SkXrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719002;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wy7tOeH5mVgauZQOuIE1WZi26nf4YuFG+ylTPAbbZ8Q=;
	b=yylZk32NVk8/4IZNlDtqByBsiXx1gl3CImu9L3SxZXmtsK80O+O4K9PQU5FH1dSvXmIQ
	 mQn+xW20tNZtW0YhVLuoQphvAqbe8i80mmg92m1FK9VSBQ5mprJvbBcNvY0Rnd0KoIOra
	 iiDgAMdP5UQgq3xv6wKCs8vjqyb9tDvGrOmZwk0jte44xbJ5SXmd2u4W6xjs8I5RFkmVc
	 QXF+7Sqa5eBcWrmmi56Xtn8y+Z3lhc+fSPZkBvZuX+9rCtnu3O7GPhvW2MgyUpjOgnBpU
	 +XFJZq0bPAMc8TMyEtBMS++jmuCJQK8Nogb+nOiqG5bRbAs/c6OTVBa3HqXJcNJSeEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o7YaKys7;
	arc=none smtp.remote-ip=91.218.175.153
Received: from out-153.mta0.migadu.com (out-153.mta0.migadu.com [91.218.175.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52EA5606A69C
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52EA5606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o7YaKys7
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XtwiWs+ryo96LifsmWEKFDvNIxJxOB6iJulZZ0MIHpQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798718999; v=1; x=1799323799;
 b=o7YaKys76PdVx7ZVwwF+n+bIZnQO5rOuEKJqvZbozEWoQ2hhjkCXF4g9usDwGWNSrlxcIXPk
 yZW5LNADEUX81UMX+zIK6D2FvRYPumFP0Bqov4LJtilSil/wNefhqUYSkaoOdWaeTUEsPRmwJ0m
 ZU0cGgUAguPtmPm7vP5m0e5c=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 48fb902a4737b0e4;
	Thu, 31 Dec 2026 12:09:59 +0000
X-Mizu-Trace-ID: 48fb902a4737b0e4
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Collins <david.collins@oss.qualcomm.com>,
	Trijal Saha <trijalsaha2012@gmail.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 4/4] MAINTAINERS: Add an entry for the SPMI GPIO bus driver
Date: Thu, 31 Dec 2026 13:09:31 +0100
Message-ID: <20261231120937.36072-5-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231120937.36072-1-luka.gejak@linux.dev>
References: <20261231120937.36072-1-luka.gejak@linux.dev>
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

From: Trijal Saha <trijalsaha2012@gmail.com>

Add an entry for the driver of the SPMI bus on GPIOs and its binding.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
Changes in v2:
- No changes to the entry.

 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9e46e382292d..2636dc946e66 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26888,6 +26888,14 @@ F:	include/linux/spi/
 F:	include/uapi/linux/spi/
 F:	tools/spi/
 
+SPMI GPIO BUS DRIVER
+M:	Luka Gejak <luka.gejak@linux.dev>
+M:	Trijal Saha <trijalsaha2012@gmail.com>
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
+F:	drivers/spmi/spmi-gpio.c
+
 SPMI SUBSYSTEM
 M:	Stephen Boyd <sboyd@kernel.org>
 M:	Abel Vesa <abelvesa@kernel.org>
-- 
2.56.1

