Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648998;
	b=nfymTGRgKh6hSxGNm8yF0t5wfaUCX9qKb8OZQTovdNMvntpjZ1s/Y+g7IL2kAKbbM4e0
	 j1ndPJLsD+pQayHjaM8WdB8eFpPtbWBBxXYVP1h8F/T3nvXyLzco5EEzsGMr45Pt2+zF9
	 Zt0caCpu4abAcxsR83gxULqFqaf2CcfXVr1Y9dIlpnlf41Yj87AUv0pNCZlPBvryJYoGo
	 inwIRnmexDnvqPFGYUq3fuHmKjeKWsQ0K7tzLnnUoEydHNzQRFMjYZjob5HrrvwCV+p/1
	 rMGss8EbOo2is/2AHuqzG1KwC5wcCidIulVWbY33XKrcUFCo+PExFhRvUBwSAgCgCAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648998;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=I/m6SniqvhVLcJSXYfnTcbenyLdRcwh8TKipSGMnDGk=;
	b=3ptEKkwToK9hZ8Ydhh9K3YvSNZk3bJBEdKak8dzGI4VbpMnPyK/Gi+acRt/OCrSC/W94
	 WhN2QADokoelG40/xgUzYBKWa7pw4CCw8+pwFIDseBGQqKn7SjZ/m5IMp10S0qrnWEWHc
	 etc1Gkcs1662wLzhrN0a/Bbng1VM3v5cYqkHTXa+u4GYxdnI+kRt1cGWxoSJmW0EO6r6l
	 sIkQ0ThFropuiDJszmJyoNRvKfKib5I1uH194m4IpTW2G81CIO0lO2qql3EcYOXGgfAiA
	 p33qDQ7L6hchtco7ZFLd3KtZsoouCDJvLhwrLYkhaEK65WX7obJt26ZCmxtxK4mJSpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uvvZdHce;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5E9606A680
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E5E9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uvvZdHce
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C63851A19BB;
	Mon,  7 Dec 2026 13:09:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9AC66602E2;
	Mon,  7 Dec 2026 13:09:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E555C11EA14BC;
	Mon, 07 Dec 2026 14:09:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796648994; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=I/m6SniqvhVLcJSXYfnTcbenyLdRcwh8TKipSGMnDGk=;
	b=uvvZdHcejsMXaSTHLxqovYoSlXAZ77Ic28VOmW35FTLhG29PezyZ6hoBvs+R2YCJAW0+3S
	j9uQBxrmECYGG2/F+XBwWSlRQ5tZjS8AR/5oFUCMLDhr73RbPGouV6cYSG9zU2Ma39Nr8z
	9R+r/gVn56Qar5O6IkUcCYOMZqOuLYYng9zbm3qCacJ3CPAry23sVwx/r9BDXj/AxE569q
	Vf0ldSwnqCyGAOi7Rx7N+4sr8QNK2oTJeUo0hzSBVZ3R7whVY8OgYjBzSyHMLQeNnVag9Y
	IrPwkP118MZDHV8zE2wOQ65ZUF38aOjmmvOHK5l+mVbyaoWSaGz51Io5b0HC/w==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Mon, 07 Dec 2026 14:08:47 +0100
Subject: [PATCH net-next v2 5/8] net: pse-pd: tps23881: Clean up register
 defines and comments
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
Message-Id: <20261207-feat_tps23861-v2-5-56cd36af4767@bootlin.com>
References: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
In-Reply-To: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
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
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

TPS23881_REG_DIS_EN and TPS23881_REG_DISC_EN are two names for the same
register value. Keep only TPS23881_REG_DISC_EN and fix its use.

Remove the unused TPS23881_REG_CHAN1_V and TPS23881_REG_TPON defines.

Fix the tps23881_get_of_channels() comment which talked about managers
instead of channels.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/tps23881.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 93962e0fe3390..80391df443511 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -32,9 +32,8 @@
 #define TPS23881_REG_DISC	0xc
 #define TPS23881_REG_PW_STATUS	0x10
 #define TPS23881_REG_OP_MODE	0x12
-#define TPS23881_REG_DISC_EN	0x13
 #define TPS23881_OP_MODE_SEMIAUTO	0xaaaa
-#define TPS23881_REG_DIS_EN	0x13
+#define TPS23881_REG_DISC_EN	0x13
 #define TPS23881_REG_DET_CLA_EN	0x14
 #define TPS23881_REG_GEN_MASK	0x17
 #define TPS23881_REG_CLCHE	BIT(2)
@@ -50,9 +49,7 @@
 #define TPS23881_REG_4PAIR_POL1	0x2a
 #define TPS23881_REG_INPUT_V	0x2e
 #define TPS23881_REG_CHAN1_A	0x30
-#define TPS23881_REG_CHAN1_V	0x32
 #define TPS23881_REG_FOLDBACK	0x40
-#define TPS23881_REG_TPON	BIT(0)
 #define TPS23881_REG_FWREV	0x41
 #define TPS23881_REG_DEVID	0x43
 #define TPS23881_REG_CHAN1_CLASS	0x4c
@@ -551,7 +548,7 @@ tps23881_pi_get_pw_limit_ranges(struct pse_controller_dev *pcdev, int id,
 	return 1;
 }
 
-/* Parse managers subnode into a array of device node */
+/* Parse channels subnode into an array of device node */
 static int
 tps23881_get_of_channels(struct tps23881_priv *priv,
 			 struct device_node *chan_node[TPS23881_MAX_CHANS])
@@ -888,7 +885,7 @@ tps23881_set_ports_conf(struct tps23881_priv *priv,
 		return ret;
 
 	/* Disable DC disconnect */
-	ret = i2c_smbus_write_word_data(client, TPS23881_REG_DIS_EN, 0x0);
+	ret = i2c_smbus_write_word_data(client, TPS23881_REG_DISC_EN, 0x0);
 	if (ret)
 		return ret;
 

-- 
2.43.0

