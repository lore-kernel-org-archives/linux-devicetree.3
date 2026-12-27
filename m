Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395016;
	b=wsbc9m3YHWprQwdE38jLZxxsDU/V0IrOyVPEYZihonueY0czVlJtBtIZx4eCxSgHrTEz
	 8SHGL0bm5y7DDk/pInP1sVCJL+woN9Djj273q/C0eBWVM2b3o/koCIiLsKP+hLtbIuNCg
	 BHA1OB5EvrhgWj2Efhco6re0/wAhgYoULgrHgcVxtTsr/0zPgaoPrscoQBGk6lfOtlyJP
	 K9qSbGfiZir1nDP2mhwh2nj8/hXQRwAu6JXGV947DXFMA592iE2OkuzbaScB2yTntTWXF
	 72Ypq8VrCC3H+3KopPC/Ain3XYYxa2SrvOllwSwkpoPB4dTalX7lO89wsQ6wDJEmyjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395016;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-CMAE-Envelope;
	bh=Z+9A1Deh0CC3aWuCbESivT3P+9YR2HqeJ5KcsO7tMMc=;
	b=MznL7XVldyKGAuIClFm7j+0i09db8nluQuWiYul94LlngB7wDsYB7Q7nRo6sKqXui64D
	 hO7jJp7ctJ4L6r0RaDHEtBfwhEZONrOZNo9LRSSTut1myoQ2bHGN29VAilMXtqbiKCYLg
	 9XFhIDIUqe9Ma/QwQPHrPJAzWvezRRcXrXOPvtlD2O5WXwO8AAGc2bQ/iJQLqVNjMPqDp
	 QuAFJkjLclVTzKEEKKFsKkemKAn9b2avsQ71ugLttpb4bFSd8XUOH/X73Bq6CcSrA4ZNK
	 k1+yFQbQmzoXugPerjrfLxyOU/GDIodcJDAQk/8efo1H/fnW2PvTS/Qqr3DVRAFf4Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mythread.it;
	spf=pass smtp.mailfrom=mythread.it;
	dkim=pass header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=nPkn7hXR;
	arc=none smtp.remote-ip=62.149.156.131
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3E0606A322
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D3E0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mythread.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mythread.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=nPkn7hXR
Received: from [192.168.1.237] ([94.34.125.0])
	by Aruba SMTP with ESMTPSA
	id hsh3xtdhbV5J9hsh4x0D42; Sun, 27 Dec 2026 19:10:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mythread.it; s=a1;
	t=1798395006; bh=mWCNympkXHn7hdZadYFHJdatFhR0xJMyjOebJKaXZo4=;
	h=From:Date:Subject:MIME-Version:Content-Type:To;
	b=nPkn7hXRknzLFOB73b7LdFWjjVMjRqQeOFl/MvdG9aExcT8jzqFvK4dnvFjvfVsW8
	 +aAfE0uJwGXP9e94wliXlyJVvY2P3vth2Rad32SnggdUmHEfO8RJ02o52jxTmBwCOc
	 JrxhhT4jbvMz1mi1IJQrNQCuzcq8GuAUo0QVg3KFFFQfIFT1CWiWcpsH33/A98zN/C
	 V4U9w9+0KiB0kb84a07erBaE02PLmzcmJqipDWfE69bg8sLRO7b5YU5clTGQERWAwn
	 TMyjONy+F50p0QVEp8GD6czzaHn6d2+WalioVdP5vr7zXbP1nrZdFyjqk3kbjq1AIg
	 nhmye/ElRoIag==
From: Alessio Ferri <alessio.ferri@mythread.it>
Date: Sun, 27 Dec 2026 19:10:06 +0100
Subject: [PATCH v5 2/5] bcma: scan: support big-endian backplanes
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
Message-Id: <20261227-bcm6362-wlan-v5-2-4c40ce5a2666@mythread.it>
References: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
In-Reply-To: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <zajec5@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Jonas Gorski <jonas.gorski@gmail.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 Alessio Ferri <alessio.ferri@mythread.it>
X-Mailer: b4 0.14.3
X-CMAE-Envelope: MS4xfDXwNvwYM1+YMjRXdNbL+Q4NolcaliyG2GWkNV40DsgFBvN5HCPqSCp+29XF5IRmBg6i13VKjMR/Hyb9oS5PoacnHWE0D9mFj9fQT81pf0KFWZLO21h6
 xt3/WH5UpbLcGANzMiXKneMZzjk4Eqhrh8HAHpBaqu1OS2O7kGRK5KY1aOeoxadKnOm+ZXjmAs4bHA1FpsETJncKMWUwPK58hgntjZXkMcDKIxnoET5EiXtx
 MG77Gm4Eyb1ssZjdGqdJ7DjpAFBUwC/3FUWU6JJMvXJVzzVFQpUSABXb2P1hQP4RWKteXRbNvAXZCs01DKe9v3jAqq5pisWxFLHBFdnvK/c1lCbF6T9HGCac
 WJCBWXEMg4frfHiydNKgbuyqvyHEIKMJRzRG3MmAg9GO3w0gb1ddX61jal0IL8gRJUrMYrC4l6sP47nC0FfqtIKHFgpovZtw17bO3O9yYyhnzVyef0u0MAXI
 ulBhYNPMnEZBQlxxQw8JDpU7TzbFV11k0KC2+LVOaxj6jk/KFZbjRy8ffMjcsdVPKGvCcUi/2cdmlU/Hpd+tiljNdjgQnDrl7RiXMEbAb5Pi95aSgWQkBchF
 gWvzCJ9J6JIM8V8fa3Ei4DPuoKtJE1gLqoCLGxd4Y+fOHLu43r7Txe96TVKNwgA/687usXQJn8VrpXKvnx6Q7jPZGWSeGGNT/Jnfv9YMUUdKeQ==

On some SoCs the bcma backplane is a big-endian peripheral, so the
ChipCommon ID/EROM pointer registers and the EROM itself read wrong
 with readl().

Add a big_endian flag to struct bcma_bus, set by the host driver
before bcma_init_bus(), and use ioread32be() for scan-time accesses
when it is set. Core register accesses after the scan already go
through the host ops, which the host driver provides with the right
endianness.

Nothing changes for other devices.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Alessio Ferri <alessio.ferri@mythread.it>
---
 drivers/bcma/scan.c       | 4 +++-
 include/linux/bcma/bcma.h | 3 +++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 84742408a59c..983a62ddeebb 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -143,6 +143,8 @@ static const char *bcma_device_name(const struct bcma_device_id *id)
 
 static u32 bcma_scan_read32(struct bcma_bus *bus, u16 offset)
 {
+	if (bus->big_endian)
+		return ioread32be(bus->mmio + offset);
 	return readl(bus->mmio + offset);
 }
 
@@ -155,7 +157,7 @@ static void bcma_scan_switch_core(struct bcma_bus *bus, u32 addr)
 
 static u32 bcma_erom_get_ent(struct bcma_bus *bus, u32 __iomem **eromptr)
 {
-	u32 ent = readl(*eromptr);
+	u32 ent = bus->big_endian ? ioread32be(*eromptr) : readl(*eromptr);
 	(*eromptr)++;
 	return ent;
 }
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index 17fc50190014..7ab2b21e7238 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -362,6 +362,9 @@ struct bcma_bus {
 	/* We decided to share SPROM struct with SSB as long as we do not need
 	 * any hacks for BCMA. This simplifies drivers code. */
 	struct ssb_sprom sprom;
+
+	/* Backplane registers, EROM included, are big-endian */
+	bool big_endian;
 };
 
 static inline u32 bcma_read8(struct bcma_device *core, u16 offset)

-- 
2.56.1

