Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217759;
	b=WPox5RhRHPIoUd2+yp63ndcu3GiBX5LRSw0IDJYLQFSu4yeAYXB+zfhN7RD20+KcU7Cu
	 BntYFPqELn12VGp6tvQFjWpaaZQKVIU1VsVl6vOgCxWI+0/2N9IrpBbEckb7BS96rLzl7
	 3E09Iv4Kg2iXCElRJVfLdBbPgolrWg1QDkUtJy9XZg5P86zTCyxhY3D6TYNFUmTobHGy9
	 u/DcLlSqpL7RFgsh/KGogN8TWi2EadAviazs209KkZ2d7FUmvSyDiWqiPcLzfkj+0CfvF
	 iOdX/D1/4XanQWm33PLxHW66WgC3ZmUE/b3mfJbPfty6Atr5838XJafPQrS0+YV3I/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217759;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=MjQBddN26r8xeOSHgaH82gVs1O78YK4uDnbR9n5gewk=;
	b=Sk852VkUN0MK4toTdbPXzzx6MK7szV4RzeTnKe0bhHnQ7bT2JU6R05mzkCKY2RRXQr1r
	 licDvyhl0Ur1yKS2QBB5y1PNe0vE+gMEq9lUdkno9IzG0Ma3Ct3pVcjwxrzOn9/77TxEC
	 /gplk3K7gnwznDjSKn33VBm8Qt+Vo/BsM6iKjoXL8E8x3ZWQzsKzqCQ6DwSRgGvaPFZ/i
	 weO+3jAPq2Fm5T66evVP+EDH+RSeo+Kq4fXbpeApdePqCPN2Qojb3EGTKA2ncHd7msn2l
	 KzcKhoosuWYNdBJMGwlc8kCI3xZIHxL7q24VWxALkClURLmpEuPfl+4K9D7tVV5W3fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=A0q3vbBL;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3681F606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3681F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=A0q3vbBL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C800FC01334;
	Wed,  2 Dec 2026 13:22:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CE58E6075F;
	Wed,  2 Dec 2026 13:22:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EF88711EA1908;
	Wed, 02 Dec 2026 14:22:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796217756; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=MjQBddN26r8xeOSHgaH82gVs1O78YK4uDnbR9n5gewk=;
	b=A0q3vbBLY+rNUHuE28cbwCCW/f/5giVZ2GzUk1jd5fdRf0CKay8J13dyiBKJidKirb384A
	hQewrV848YbV+W8mC6y6ij+fideM8MNQeh+IAqY5x9nNkx3KvqSFtNuCD6RINnD7RKs3y+
	/rdYl42bkQvDKMyBh6bVkQtHx5JARLomswVAys/1YYtRs4/j4DpeH9FNc/a3uDoITD2ew0
	663zZSvrhv90gWIuSKMzSOJv0j8rnZ2tUTc7hmABqOTGDfzM36/HEDVPA+qX9ANWcBpwI/
	3iFlDxv8qdRBfxXn39PoStGzTmlXecHwwzMEVuLnCpc8hRd+OqWSEkT7ZDLaGg==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	Tanmay Jagdale <tanmay@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v5 4/4] spi: dt-bindings: cadence: Make XSPI's IRQ line optional
Date: Wed,  2 Dec 2026 14:21:35 +0100
Message-ID: <20261202132135.470814-5-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202132135.470814-1-paul.cercueil@bootlin.com>
References: <20261202132135.470814-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

From: Tanmay Jagdale <tanmay@marvell.com>

The spi-cadence-xspi driver will happily work without an IRQ line
registered, which means that this IRQ line is optional.

Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v3-v5: No change

v2: New patch
---
 Documentation/devicetree/bindings/spi/cdns,xspi.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/spi/cdns,xspi.yaml b/Documentation/devicetree/bindings/spi/cdns,xspi.yaml
index b19c2e051e18..b9b8e0cfaa92 100644
--- a/Documentation/devicetree/bindings/spi/cdns,xspi.yaml
+++ b/Documentation/devicetree/bindings/spi/cdns,xspi.yaml
@@ -56,7 +56,6 @@ dependencies:
 required:
   - compatible
   - reg
-  - interrupts
 
 allOf:
   - $ref: spi-controller.yaml#
-- 
2.47.3

