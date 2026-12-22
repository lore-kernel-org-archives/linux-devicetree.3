Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935462;
	b=C2ogVYztgiI7mSzOeSw2R311+Ak7GPhimNCuAlLRLjujnXOOuHBKmNxUO/bIjJsUr7nI
	 UaBiuUUO9nSXzOj/XEEhSHqhWKzVOKOEiSbsGR/9YCfCpyYf67XyXa9M9iTn1CVx3AELP
	 2Y1wwZmyeBQfF6saAJDJ08775ViARk3fBP8be69MnYWWutZGOe/Xe8W498wnw25lHnk9K
	 2KwG4eXzii090LPdbwUHE5W8pKx4ht0IF9IYvKq7jiTbnZZlWkqKshd3gNyu0XNnLRqGN
	 qqw9qexEpsMdo5qgU6Nm8a/fRNe6+69/B2VUL9e8L3bq7gUKcPStMhHQ6uOxsBDlahA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935462;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=pZZX6BmLi6Dauf64Y3wJVPnB5bVdPUDvzyAyi7x0gjI=;
	b=kWGuZYMaZY1vO/XnpXd9x9VOwbReDLhugthR6vgmUU1TCoQ+HJplVNSRdR5w6X4XBrbc
	 qpUajnAFb1xrmyw8wKAn68J6Lgva+boQdB5P6YvqTpiJX8uqUdv/Vn3PV3iw67bhOc0wL
	 CG5ebgX/vGYeJuYL8C1tk/+WPnMtkfjU0Rn+yRvSrFSpjw+lab7At1Rd7wzAQAYqgu7+q
	 ecYPTjau5YCR7IcIdFIaoQCU878zWGvl6bUSnCtC8qqcLrZiTG0f0XnBa7EkIR28jsQvS
	 LWeZ68YFlDGtFTicU9pi5pKYeq/nMEds4TF+WVra/fzC+LfKvjcGjLHmIj3hK4Jxg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76F1606A6A2
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B76F1606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
	by Atcsqr.andestech.com with ESMTPS id 6BMAUo14009041
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 18:30:50 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Tue, 22 Dec
 2026 18:30:50 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Tue, 22 Dec
 2026 18:30:50 +0800
From: CL Wang <cl634@andestech.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
CC: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <tim609@andestech.com>,
        CL Wang
	<cl634@andestech.com>
Subject: [PATCH v3 3/3] MAINTAINERS: Add entry for Andes ATCGPIO100 GPIO
Date: Tue, 22 Dec 2026 18:30:20 +0800
Message-ID: <20261222103020.557215-4-cl634@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222103020.557215-1-cl634@andestech.com>
References: <20261222103020.557215-1-cl634@andestech.com>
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
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs53.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BMAUo14009041

Add MAINTAINERS entry for the Andes ATCGPIO100 GPIO controller driver.

Signed-off-by: CL Wang <cl634@andestech.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 222b7fc2c3aa..ba1930a37596 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2042,6 +2042,12 @@ S:	Supported
 F:	drivers/clk/analogbits/*
 F:	include/linux/clk/analogbits*
 
+ANDES ATCGPIO100 GPIO DRIVER
+M:	CL Wang <cl634@andestech.com>
+S:	Supported
+F:	Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.yaml
+F:	drivers/gpio/gpio-atcgpio100.c
+
 ANDES ATCSPI200 SPI DRIVER
 M:	CL Wang <cl634@andestech.com>
 S:	Supported
-- 
2.34.1

