Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538173;
	b=cQTDg5AzRlPE/UZzfMHEmYAE5MtEfnNGKtJoweVeODfd1sTyLQlVNreu9fJG9Cz16gQQ
	 L1Zhgz66zJDOdY+NZaUL3X+qk4yN+RhI1ED2tjPIC+zaCiFQF6llfE/DYnaS9y+Ceh/X1
	 XkjAidoRtUepL2lpUNbayeiz9q5g79tkqgEoYArm5gnes5YcfNXrsepa8oLCIoQjfan12
	 gDZu4RW0Dk5W/7JHw/a5ZO83C7O4Wt+znvOy4p8m1YcyIbumx4woWtLGiS6f+wfLbe2xw
	 rPtmr9bIBcyId48n12S/HtM/LMyWjsxCg9JclL0VczQSmOwTzHCB13bbmZR9+/T+4Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538173;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=zqV9Ww5VaUcTog1+cxULjKedNu6pION1pa9Owz0lED0=;
	b=h3Xdmu7Xf0US/I4dV5O5YT+RNaCVVbrpN95NknnWjAn+WwgRH/VW4Je/Wtf30MQIUbSp
	 p75hXkx+J18BM2B1s+G3UxKI5TpkJx+uc+gGga3cponCcR4iiNogXWFkFviqZYmvFnnTY
	 e5OKLE5bPnNA2vbtxgcvSn7KNfXFgMmzhLV3r4dk0i7Usk9L/rRLKtpSDG8iL28woQsV1
	 CuDrFbzqm7BYwYOsXbZSM1L3DgNoo7aRfo1L7HIKmixvPYghJpSwvOLO93+yTgehBs1mD
	 UtZqxUbn/JHixQN/EN/cM1JIKLzWc722QpuSWYiuQDnmY92M/0+rupWkWKuRewQS+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FCfHPaHW;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522FF606A333
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 522FF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FCfHPaHW
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id eGRWx3yUYVK9UeHnBxIZ9a; Thu, 17 Dec 2026 20:09:33 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eHnAxe88vI1BWeHnAxwFPX; Thu, 17 Dec 2026 20:09:32 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b24417c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=BxgfbMJPAAAA:8 a=_jlGtV7tAAAA:8
 a=fNqhW39PZF66EsHcTugA:9 a=-j4ASRGczZqhCHD74e4j:22 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=zqV9Ww5VaUcTog1+cxULjKedNu6pION1pa9Owz0lED0=; b=FCfHPaHW1LwQ
	krHY/o7mk2pGNtWSjA7B1lzokMXTvlf3tysrghPe+Ys8M7UIroLQwDgu23B94asMC+kRs6IkgMxn8
	D7MRx5YzUDz7o68Ej/z6Ai/Fnzfy8b4R/kAReHPsUjcn+wE+/IQnL8LOUfqga/CEck8Uj5dlNR2LR
	Ug0djyQI1dkWBmVYvd+4iDdxgs0dfQLtxQIV+lAjVrZOr44+gPC/gwPcKkN0l/KGX2+X5zwzTWnnt
	RfiamfGcpMl/V4P2URk2g8HjbxYE8IS7Sq519fWFarKjP2jjc7at2TbqKVcq/Gp4IpCCfFZzgnLFT
	gzu6gqkwTPedRAEagr9ChQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57108 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeHnA-00000004A87-0ylt;
	Fri, 18 Dec 2026 01:39:32 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	devicetree@vger.kernel.org,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 3/6] hwmon: (emc1403) Ensure sensor is not in standby mode
Date: Thu, 17 Dec 2026 12:09:21 -0800
Message-ID: <20261217200924.989903-4-linux@roeck-us.net>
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
X-Exim-ID: 1xeHnA-00000004A87-0ylt
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57108
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 23
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfILqlBHSJBNuS8o+vIes6sZL78n1i+YJN3wTz/qrkAy3fawq0zZznq0T1H+XdCS5ObzJ/DyvuS/nNsEsRzFqk+Fff4UvXsNbRd70DhqPLFYxhUZ8Xcbq
 GkkgV22pOQPtTinZyabQwVQ18L2Sc2us+V1pm9hPDCfnbeqpuxLPGpfUcLoSkf50UkSHZvSPg/brDM10L+9HILDldOKYipglv82UoG9tUbmTssQ5SMayj7zE

Clear the standby bit (bit 6 of configuration register 0x03) during probe
after initializing regmap and before registering the hwmon device so that
the sensor is actively performing conversions even if it was left in
standby mode before the driver loaded.

Cc: Sheng-Yuan Huang <syhuang3@nuvoton.com>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/emc1403.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/hwmon/emc1403.c b/drivers/hwmon/emc1403.c
index 36be28fce92a..3f647b9293c8 100644
--- a/drivers/hwmon/emc1403.c
+++ b/drivers/hwmon/emc1403.c
@@ -679,6 +679,11 @@ static int emc1403_probe(struct i2c_client *client)
 	if (IS_ERR(data->regmap))
 		return PTR_ERR(data->regmap);
 
+	/* Ensure sensor is not in standby mode */
+	ret = regmap_clear_bits(data->regmap, 0x03, BIT(6));
+	if (ret < 0)
+		return ret;
+
 	hwmon_dev = devm_hwmon_device_register_with_info(&client->dev,
 							 client->name, data,
 							 &emc1403_chip_info,
-- 
2.45.2

