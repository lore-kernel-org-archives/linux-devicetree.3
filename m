Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538175;
	b=GRRyan+JoCLPbCu5julmS5T/mpYfJeawo6ZZS3C6GCkioyY7rr+FNp7DIViEwbbiYkRj
	 55kWIWY0sbyrpkC3NnI7g78yewUZI/jyjHWgoRmTgs/JyQy51c2pFsFY19bGjNXaf3pyP
	 3lnzytFwlArQNOvlp2MQDaacwhP6YKM8tB7Q3ofAuINLiUqi/RAKCfhf9VsuRkiQ7jrzb
	 dK8jIC8xMwimgiEX8O+I7lNWw6FFhW1K5Z4K6kxhm2rc6keiWarSE5W3uPmoEC4Dml9aL
	 g+ucZ/zv87o1whAgtcGV2oiAPmBhk/7sRiA0Vuz4CRNUskK/mAt5Uu88ufKIQRPDxvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538175;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=Ouv3CV920edhIkB1OuJ9Oks6vbqk9ayaB0O3LB/Pkic=;
	b=qAS1ESGDe+3QjP7p7nPwA3qmk0ke8+1JLgNj5oWzyeuygeL6K9PiaXQMTqkmkwxZ+Lm8
	 1CKA62TyG220ZP+JoJg0r36p8+54OpeCRZno0+RqAsiIZMM9RAb8BFfMdPiY9wqU6EhEY
	 JEf7dIwdqTsGnpXQrakJYTnMdN/xcLwiLtiFH+iqENgMG1/HBS4nC1XXC9k06YuanU4Ak
	 JkwVGerXHxzegMTC9aBE5FHz5pwUsqa2PmUPaTaXzc/FmjUm5ty8DqZELP2IPI0sxqI/4
	 3nIAzVRcmt3kSb6IeSmqPF/5XWkBTzC0J1my3IuTFxpIFShTqxbTyu+FL6A4vsDYWkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=xi7r25cF;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8045606A333
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8045606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=xi7r25cF
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id eEbsx3MMAVK9UeHnCxIZBj; Thu, 17 Dec 2026 20:09:34 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eHnBxWayOPGlCeHnBxSeyj; Thu, 17 Dec 2026 20:09:33 +0000
X-Authority-Analysis: v=2.4 cv=Re2QC0tv c=1 sm=1 tr=0 ts=6b24417e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=gEfo2CItAAAA:8 a=BxgfbMJPAAAA:8
 a=_jlGtV7tAAAA:8 a=pGLkceISAAAA:8 a=fYSEuVNq33Sapz3hUfUA:9
 a=sptkURWiP4Gy88Gu7hUp:22 a=-j4ASRGczZqhCHD74e4j:22 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=Ouv3CV920edhIkB1OuJ9Oks6vbqk9ayaB0O3LB/Pkic=; b=xi7r25cFuXmz
	nbDBFbi2YGqwmK0dr9dCaW2v8L5+fXkoMYY0PdPEwkKRBDpeEond3Rl05T7HW6YYQpGhiIsZio+qT
	Y1nM7KdEIsdaSo1Nw7aTQFphaicQBYGES3AwcLbrEJY0Ah90JkwVMMM6Bf4OGqXHGD3guyi6q5Vdy
	4xMBkrAcC+8nps/qjOLth5bpRGGwI7p3+/B1VI8UwAwMl7fPChVCAMhPmeyGKk0sabzQfyAyv9+sN
	iR1bzc+FbQ/4e+QzD9u1GRJiAE5eUNKITo+4RmE66zzEF3u+WCysPf6KhCKLNNucYi3GFeTEOfxLF
	EQ8U9paH3vSnW0xCVEAbFA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57116 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeHnB-00000004AAt-12lw;
	Fri, 18 Dec 2026 01:39:33 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	devicetree@vger.kernel.org,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 4/6] dt-bindings: hwmon: smsc,emc1403: Add Nuvoton NCT7719W
Date: Thu, 17 Dec 2026 12:09:22 -0800
Message-ID: <20261217200924.989903-5-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261217200924.989903-1-linux@roeck-us.net>
References: <20261217200924.989903-1-linux@roeck-us.net>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeHnB-00000004AAt-12lw
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57116
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 30
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGou3gkObDVyOhwk+vNUq6GxLJVVtUIHJfzvHfxgOf8ijcuWKTGk5DwzpQx2ZV93al/JY/JXDUmQu5PPrsmIn6IU1Hbcabxver9d9BiT/3XFs5+bl9b+
 UhBNkLBjICjEoQ0KXzusHs5BvGB6GwysgmlvSXlI1pMkDMgqQoLEIAghYsFsu7sUgcAVyIv3MmozOvhzfVxqX7A0wirk5euNin88kyruY8jbq5Tq8de5Tb3s

Add compatible string nuvoton,nct7719 for the Nuvoton NCT7719W 3-channel
(1 local, 2 remote) thermal sensor, which shares the EMC1403 register
layout for temperature monitoring, limits, status, and fault reporting.

Cc: Sheng-Yuan Huang <syhuang3@nuvoton.com>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml b/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml
index d7873a37c329..124df07ec3b0 100644
--- a/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml
+++ b/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/hwmon/smsc,emc1403.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: SMSC EMC1402/1403/1404/1428 thermal sensors
+title: SMSC EMC1402/1403/1404/1428 and compatible thermal sensors
 
 maintainers:
   - Svyatoslav Ryhel <clamor95@gmail.com>
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - nuvoton,nct7719
           - smsc,emc1402
           - smsc,emc1403
           - smsc,emc1404
@@ -104,6 +105,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - nuvoton,nct7719
               - smsc,emc1403
     then:
       patternProperties:
-- 
2.45.2

