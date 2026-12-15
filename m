Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328227;
	b=4UG6rHH5BBw3/mahOF30kMQbLtx505g5a82yuU7D7ywJSrK+Zovisq19JzWUUQZf390l
	 EB3RSXq2AuTxtWmVFVBFz6SYQ6mjgTeix3m9mbOHmSCdDaHud+5h51ThzElAmWjf43Wn7
	 bwx5VrXehTBPGDNLjeO1Zd8es4vwDNyRMqM66nXaKgZ1cX1XLWvJ+R9SKtyC12Hj5Q3tD
	 2W7GgmEYFlduymcdLGsy51BfY11pmnYDjiILjeyi/+KMssSOgI+pyI2ZSX7hZc95+buR7
	 CYdURQsxzRpXUS+4QeCm+nIiN8UfSX/RTfX04qRRTz61VkM6/Y5NMRZZU50VKzj+rmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328227;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=szVUStsqF1MCjfPl775nX0TCrP83N8bXIwOjQ8V+Dwo=;
	b=L5RuBUatFXRLbzcEQ0bPVME//5BBHmsOoXubjHjKyRjJgCg49Fg3fn27fZ2J9eAGcbym
	 W2hXGTsGGTv+xW2tyKB2jVpuRazq6bXBf0aZwpeo4LxHtzw7C2UHpATmNH4vhays2va40
	 2GSVm3xBF2E6MGz8joSYYObVfR0PzdAGsGUXd1SIdvoJBM13kZ6xciL31C1yFycnhtLua
	 gB0s2SdvNVMyZuZuX4i/xb5lObDeY5LKdJW7P1LRVayIgmgFt13CkUyCjpE5ikezGGe4l
	 oLA1xzjoOSW2IFBFGycEfp/RAoG7q/Pmb23dh7/Ij/Uwy2VqeTHqQHoVJnzpKdJn1YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HrSOdIrV;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64087606A331
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64087606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HrSOdIrV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D8BEFC08CA6;
	Tue, 15 Dec 2026 09:50:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 40D2960080;
	Tue, 15 Dec 2026 09:50:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5B594103C1CB0;
	Tue, 15 Dec 2026 10:50:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328223; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=szVUStsqF1MCjfPl775nX0TCrP83N8bXIwOjQ8V+Dwo=;
	b=HrSOdIrVTlqSHxREEzeD9eS7/EzI6FDZiFH488uuk6dZPYBkIuwomLtEEuUdrkgUFiAygp
	4fcMUSUUYi26vahCDaJpar7HqsFG+KTbZ1qbEZuxkNlsIxhAoldkmM9/smX0Smk1M9XoDJ
	HF5JRxcFgxTUOhSNbRg8licJ5501mJiasSFk5waCRbOLZDAlph4XHS8hqeHy1X0BxuyaaD
	+aeOB/Dz78lom/9HfX7l/Psq7z2/n6yI4eKzdfzTL/YGvPdyeSnsn5U2wFUB0oTUkGJi1K
	jrYttMa1avwOAUTSRVSHSwRV0GNrQsiiiYk+otgkpVLmJ4rwPcUC/ChHXgNRuA==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:49:57 +0100
Subject: [PATCH net-next v3 02/10] net: pse-pd: Add a voltage check to
 avoid integer overflow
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
Message-Id: <20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
References: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
In-Reply-To: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: roman@damex.org, maxime.chevallier@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com, 
 devicetree@vger.kernel.org, 
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>, 
 Netdev Sashiko <netdev-bot+sashiko@kernel.org>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

The calculation of uA in pse_pi_get/set_current_limit() can overflow an
int if the power is at its maximum of 99900 mW and the voltage is below
46.5 mV. As the PoE standard specifies the operating voltage to be
between 44 V and 57 V, this overflow is highly theoretical. Let's still
fix it in the code to avoid such an issue.

Reported-by: Netdev Sashiko <netdev-bot+sashiko@kernel.org>
Link: https://lore.kernel.org/all/179686506770.3148.2838849342671972061@kernel.org/
Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---

Changes in v3:
- New patch
---
 drivers/net/pse-pd/pse_core.c | 14 ++++++++++++++
 include/linux/pse-pd/pse.h    |  2 ++
 2 files changed, 16 insertions(+)

diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
index ae31175921a07..515a0e0026cb9 100644
--- a/drivers/net/pse-pd/pse_core.c
+++ b/drivers/net/pse-pd/pse_core.c
@@ -785,6 +785,11 @@ static int pse_pi_get_current_limit(struct regulator_dev *rdev)
 	}
 	if (ret < 0)
 		goto out;
+	if (ret < MIN_PI_UV) {
+		dev_err(pcdev->dev, "Voltage too low\n");
+		ret = -ERANGE;
+		goto out;
+	}
 	uV = ret;
 
 	tmp_64 = mW;
@@ -822,6 +827,11 @@ static int pse_pi_set_current_limit(struct regulator_dev *rdev, int min_uA,
 	}
 	if (ret < 0)
 		goto out;
+	if (ret < MIN_PI_UV) {
+		dev_err(pcdev->dev, "Voltage too low\n");
+		ret = -ERANGE;
+		goto out;
+	}
 
 	tmp_64 = ret;
 	tmp_64 *= max_uA;
@@ -1976,6 +1986,10 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
 			       "Error reading PSE voltage");
 		return ret;
 	}
+	if (ret < MIN_PI_UV) {
+		NL_SET_ERR_MSG(extack, "Voltage too low");
+		return -ERANGE;
+	}
 	uV = ret;
 
 	tmp_64 = pw_limit;
diff --git a/include/linux/pse-pd/pse.h b/include/linux/pse-pd/pse.h
index 17738ffcd224f..c0c83b5b0873f 100644
--- a/include/linux/pse-pd/pse.h
+++ b/include/linux/pse-pd/pse.h
@@ -16,6 +16,8 @@
 #define MAX_PI_CURRENT 1920000
 /* Maximum power in mW according to IEEE 802.3-2022 Table 145-16 */
 #define MAX_PI_PW 99900
+/* Minimum voltage in uV according to IEEE 802.3-2022 Table 33-11 */
+#define MIN_PI_UV 44000000
 
 struct net_device;
 struct phy_device;

-- 
2.43.0

