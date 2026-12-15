Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328241;
	b=1skC0R5Z9LfA2B04OSmiY0GG5a286UOn/2M2pp7VuxnXHImzfhVqddWG82l3SkPYQCGc
	 E/Bq01eXDGQs64fTukEuKnCMatDgWH8hZFzqrcBF6nljB2od395IObUO0cAePsep722Qv
	 /Nyn8CxBYfotocyVb1z1cq94qpf8ewCcffWAWPxb4Q4DO1RykSwkIN+/TlFW2u/ypfMBX
	 aL1RfA1v/rTocUtpOF11n0zxZxmzbu2/1N/x9kEDygG1GxFEZBu/kZbExA96jfw0n2Pvm
	 puCExx7WH+K1aHXl3TBxGxCjgofY7Eq77PK3haU3OnQj6BENT0TRYXjMTOjUCRdb36A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328241;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=XgJ14QYmEjlwe7cRqr9aIquCB4Q5W0QhHu2a4wnibxo=;
	b=t36yU2xfCBTSIsB9Ds3bzDIUt/aQFephPmqgVHHTGABJ2h3JVQPD6c1TPrry9qItKgWt
	 RWpT69fZlEZ10S5K8XSBdotRYWQIWCOC2itebHk7fGkprRli2lel7WLmxkY6h9tRjkdMt
	 Hyyl57CBeVgPuafTEgfFRZDgFZuwNB1isFW3V/C2vr0aQ4N7z5I+wEp16uBUgWpIArfD3
	 BtzwopE/zv07kM5fq9cnYle77pm1zTDRMbpprt3ACvvZ8uNL0tTujKsAAkt1nbxdhjMrY
	 14lu3wOcNF1JBcbL2KtvJlXnvBJueslLASLSpzDtH9Jhk/V4b2qbcS13ki4qyoSQPeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JRvq9qZa;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E43606A683
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E43606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JRvq9qZa
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0461B4E419C6;
	Tue, 15 Dec 2026 09:50:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C596160080;
	Tue, 15 Dec 2026 09:50:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 668E0103C1CB5;
	Tue, 15 Dec 2026 10:50:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328238; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=XgJ14QYmEjlwe7cRqr9aIquCB4Q5W0QhHu2a4wnibxo=;
	b=JRvq9qZaETgmTucv0LCLurukT5KD6gRo1LfgAbV6KuB0wsULZJc/LOU7WPWWmcuJCaHwPc
	bEK26EHYqbK9zg8xRUaIwb+lA14V+XkBFMJvHA54ppFUoMNgXpNRmWk4RxoLxATmAoCJjh
	uS4URPdmJuNeATBQuDiGBHf6vPkt+0uZB/7v4TP4c1+v4GLBp5Jc7uHdALZxkNW0wPgVdP
	VaZq9lM7dr7q4zTuZYJPTXZUtr+hapyKrJ39LQVTC7eef6W0aiN+r3AdsSKRO3NhHi8PTq
	/tbpL9BpEufVPt1Q0fEgbUFne2qmoxjiRFBULPiQyNXviO70xiiuF8wc0GU77g==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:50:03 +0100
Subject: [PATCH net-next v3 08/10] net: pse-pd: tps23881: Use fsleep
 instead of mdelay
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
Message-Id: <20261215-feat_tps23861-v3-8-a6c9edeaf9e8@bootlin.com>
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
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

The code does not run in atomic context, so busy-waiting with mdelay()
is unnecessary. Use fsleep() instead, which sleeps for the requested
time instead of wasting CPU cycles.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/tps23881.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 9b9441736a317..4fb8f72ba49c5 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -260,7 +260,7 @@ static int tps23881_pi_disable(struct pse_controller_dev *pcdev, int id)
 	 * configured again. According to the datasheet "It may take upwards
 	 * of 5ms after PWOFFn command for all register values to be updated"
 	 */
-	mdelay(5);
+	fsleep(5000);
 
 	/* Disable DC disconnect*/
 	chan = priv->port[id].chan[0];
@@ -1002,7 +1002,7 @@ static int tps23881_pi_get_pw_req(struct pse_controller_dev *pcdev, int id)
 
 	/* For a 4-pair the classification need 5ms to be completed */
 	if (priv->port[id].is_4p)
-		mdelay(5);
+		fsleep(5000);
 
 	chan = priv->port[id].chan[0];
 	reg = TPS23881_REG_DISC + (chan % 4);
@@ -1141,7 +1141,7 @@ static int tps23881_flash_sram_fw(struct i2c_client *client,
 	if (ret)
 		return ret;
 
-	mdelay(12);
+	fsleep(12000);
 
 	return 0;
 }

-- 
2.43.0

