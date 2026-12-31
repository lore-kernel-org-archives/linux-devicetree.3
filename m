Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761278;
	b=Q/49XnpEILcduDRd+8ZgzaSp5A4gamQKoK9gwoGxGLLp8124sEK5oFbsbDJP2ej8KIZM
	 upCNex0I1O4juyBM4bfs+JNpDn7flxm8RJ1tiQVq2NbYKMWvrtk6+ap2FhdpYbM/xDZdX
	 I5q20JOl5t9di96Qh5/rkdj/aFQXb8XN+dvCUunGyrRNwmouPjrsC6GPvzrqjjOBXRJ2Q
	 R503Kp8AMUHfUN3W+BFB/lbytJ5y/SYWBWZR6E9I95tjRKxHKUIxZCK722GvQHKJGecMW
	 pnMUlBS/zu+cSqip2I9sGt43IkSlqA8DAa9KvxMND7Yvn893aKPWSmJuXXp2FDbYxNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761278;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OVZE9m1ISaRRam4kzTh0qKzTa21rvZCRk0So5XfUAjc=;
	b=GfskSbpL0e/xwti0nTUXCwWfKEaVJBhpDvzdYX37v3AFuEoN9vxeJIXmmlknIgmVl8+d
	 kn0ETwFW4nqIK6cgf2c5SGby+bUyH3OqZtZiXh++dPsSSQpvmw047msDSMiHKZhAdiE9g
	 71WMWKT8Epk0Q/XLePWsO6HxHFqE7v7Jsmb/+6z50U8WSbm608guO8OCzFL3PaOky4muc
	 6fkY/2S9/p9SsQ7nzRmrR3Hh5qhXWJOYuxpe+eLzySgD8W7GNn7LYdIyp9PVDWuTeGS39
	 3XPKWpPldpsZ2dSzSJiDZpdt0q0Ntz2N7omrphb0nujQhJxDqHzaJAGCg4JOuiUOELw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFCB606A6B4
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 23:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFCB606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id A6CFE20226;
	Thu, 31 Dec 2026 23:54:33 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org
Subject: [PATCH 1/7] dt-bindings: vendor-prefixes: Add DARIA
Date: Fri,  1 Jan 2027 01:54:19 +0200
Message-ID: <20261231-mt6877-initial-v1-1-f92ca163cf21@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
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

Register the vendor prefix for DARIA, the smartphone brand of Multi Ways
International L.L.C. The DARIA bond and the Volla Phone Quintus share
the same ODM design.

Link: https://dariamobile.com/
Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 8507e77556f8..2594b383e7ea 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -425,6 +425,8 @@ patternProperties:
     description: CZ.NIC, z.s.p.o.
   "^dallas,.*":
     description: Maxim Integrated Products (formerly Dallas Semiconductor)
+  "^daria,.*":
+    description: DARIA (Multi Ways International L.L.C.)
   "^dataimage,.*":
     description: DataImage, Inc.
   "^davicom,.*":
