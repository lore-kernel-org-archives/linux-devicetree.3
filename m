Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703061;
	b=KU69L17pT0GivUbl/cErbO9IUenGhJc/9P3YY6fI4N8qoGw1W7l0c3mE3aGhVvDACXWz
	 cdfJDdQBEZkN1DYgiHdkTAGorhyMxitZQHiLR4mM12j9o6ba4tNmd2Lvywbk54ZvPnnN5
	 eBTzFcVhALOL/YSx8fjRqb74YrMO6jvO9vJ8tJzxF1nqbIYEIAX6T/3LPWL+r5vGQku5l
	 gkizGmbnP5NNDJ5zs76U5JgOZX4BxT1HKZJGASmL0Y4rRU8vRFWBPHVe+x1uv9Fsbj/Y3
	 OuvMtURTxdje07qM9bgzmiWvDaYD6GND1+vvsP5RPX/L8cuN6lC0nutGAkwRPHOMHzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703061;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=Dh5lMFffhC4/Jjk9Wusavd79t6r/PXNWh2Y0tzS+YvQ=;
	b=gM9Z0ofqJdWNJL+U6WpO+dBsDbPn91YWcefz01dP55+Ds+q+TlNvMeu7oBSdsfiV4gf5
	 GgANEUuT7Diw0DbADrOArfv7n4rtYRSsar6Gsz/6azFWIsRC1nIygQ3bp2by5/NtIE/WD
	 aN49JORzy5M81tZ7Y/O+SH9wEEQXCdaLuHQrGi0tADvmKh+5l5Ux/r5Q1w6iZ8763/g6N
	 sUj42naxIQa6MpT26SQGOG8EO++OOkCk28YzsdPjTGkSlpB4Cnk/wDhKEQEBq0RGYVIQP
	 eYbo6LP/hYmC0t49MnK5oP/rmHzv5mVTF3GZr34YSZIK4r5x9Kradc36gPfvZgYK25w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b="RHyNia/V";
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=SxTjApUa;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A61B606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 04:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A61B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=RHyNia/V;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=SxTjApUa
DKIM-Signature: a=rsa-sha256; b=RHyNia/VXdR6tfv3umXk+/nYHPBlflSlIrbPFgam9UudLR+4xoOqhuKM/Pt7e6gyj4q+tieXkzvVdEAnlRWAW4onDkboI3qLEdPDSo/gKgewGHA4q81N2d6Mf8MIs07qmlXPKBbHimHtmGL5MTE4KStV4tGFQjk6IjBhHWm8Lxbk8n5TJHeCtAXYaCduNVJAI9bj+H91y3Smgc6269H4snprXQc5pJHV22TxDF7XzigNpE/BuhT+Ih/K8H0Et/u1bVMSMMNleAsIIvqyZb4XQKE3K+iUVNT1SMNZn0/AfTWoVUA2T9YjzGsOWc4YVlX6Nrg1R+smQGJI/pTac0eIiA==; s=purelymail1; d=jakkapong.dev; v=1; bh=b3PHet8y7AZ1UiyQJF9tdwLHuC/Dg+YehbW6GXJy6lU=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=SxTjApUazYjThKGAbB6QK2RwONLJ015jpfeEH5cOudZVaPaPdcWaTZlOVoMCn8MBi8BJ4AG/RJ8L815BgIB68HvLkumofhdGdm6PtUnYPHv8V8rcr2Kjq855Gi+zTNF+M+qvHZH8BRg7lGRH84Gl0gewTq4ZMXvu+3+v5Xe+Zr9Hq8a3vsbwZpTkMcUHR46rsPJLFLHZLA0SMi/8Kgy28wZfonyhzATB4fqGd3n4CiUnVWVkY7eDouT93u1zeyVnSQMgBeNwH0rzkdBmEaNdHnUfIP4g452WGy5VZTi6J+DGcg+zn3wlq5dI8EzlZ5I2II4BMvMzu3r4uaWN2WO64Q==; s=purelymail1; d=purelymail.com; v=1; bh=b3PHet8y7AZ1UiyQJF9tdwLHuC/Dg+YehbW6GXJy6lU=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: devicetree@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1996624943;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 04:10:47 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org,
	andy@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH v2 0/3] iio: adc: mcp320x: Add support for MCP3302 and
Date: Tue,  8 Dec 2026 11:08:59 +0700
Message-ID: <20261208040902.66513-1-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

Add the MCP3302 and MCP3304, 13-bit differential ADCs, to the mcp320x
driver. Build-tested only; not tested on hardware.

Changes in v2:
- add this cover letter (Andy)
- convert the Kconfig part list to one per line (Andy)
- use get_unaligned_be16() (Jonathan)
- explain why no fallback compatible is used (Conor)
- describe the parts as differential, not pseudo-differential

v1: https://lore.kernel.org/all/20261204110214.40106-1-me@jakkapong.dev

Jakkapong Saksrisuwan (3):
  dt-bindings: iio: adc: microchip,mcp3201: add MCP3302 and MCP3304
  iio: adc: mcp320x: List supported parts one per line in Kconfig
  iio: adc: mcp320x: Add support for MCP3302 and MCP3304

 .../bindings/iio/adc/microchip,mcp3201.yaml   |  2 ++
 drivers/iio/adc/Kconfig                       | 20 ++++++++++---
 drivers/iio/adc/mcp320x.c                     | 28 +++++++++++++++++++
 3 files changed, 46 insertions(+), 4 deletions(-)


base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
--=20
2.47.3

