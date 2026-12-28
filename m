Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454397;
	b=00/kqXhnOC1twqQPaHxSUNr/KT9xXfisJocOzT/cegg3Ncuov5eySPjkxtNpuH/rODdn
	 ApT6DMXNMOot47X/FnyUSGutwszAbphrZzzR7LE6mZSAPGh/QLr2oA9XdcHud1QHKFEAu
	 rPrBfqMhNr+U48AJtD8P9Xr6rvk0eI60iqSF3q2nY9uC66tdbxe/TSvxjT/VreX/i2EHg
	 kuvpsZrzCYGbSe/Rxma5aW08iFxRh4C7VvCRuRC4hhnVEeWWxLdlono24mbY+eE3chImT
	 uq30CXhavlntypgEEwWcf5ms3QMy1mbEKDTDn7QuJM547czbmmot/l1EsAHvMLP8vSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VrX/BLjYU7xWEHk5PtbbdbKVLQDOPu2PZrCMeBcxTDE=;
	b=4h4bC3vgvB+F3sZdts6gk9Zyk1eSl105kmmbhiOChoJFjCtxZnnD98sixBDEH+maDZrR
	 KXYCwXYb266CvCx2MEkMiMbn8jW0SwiJ1eIipWOSyQ2Q/QDyM29pqTLqjkeNzsrjkOBdV
	 wD7BMT5tfWwmUgzrr8KIAvmA+bOnrykD5jPCIL1rqlAhM5i225zqy7+4upzMNcnPGVOfo
	 1bgJ/6yioajRDA21PLW2ACVATCXSNdTyieD35ao2aHktDdp/8NYubMhA/8xtHncGgp7mc
	 N9sPJTDGQi8sw6rxbUlRSgP2DSpl91ccum+NHAcftR8/6p4qZQXABuHBaKQMQE8BJZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNDpm4Rq;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11608606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11608606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNDpm4Rq
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so34329815e9.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454395; x=1799059195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VrX/BLjYU7xWEHk5PtbbdbKVLQDOPu2PZrCMeBcxTDE=;
        b=HNDpm4Rqj8QtkFsC/UjRzjGy499i3eipGPUlNKBsKJrJw3CbLMDO4KlJOQex0KsQzK
         ZuPLIEiUfkM5cjAGSix6BslBeyWh6HXHABao4cWoOs68p7va2QmyVIOYiEiRK10tU4lG
         LTMeMkJxrkRKL3rvuewlMc/bFmyO8Hr0M6rbj7cV2oHQM8yKp+g7nJMGseQ8JqWvec+x
         RadAURFDE/DZzVw2zBe+IMJz1dhtIKAPAvzkKwii5b4GDS3snRzdNr5XAN/NrX8mrQ7+
         Wim3CrxWBjVN1Gyr2tbp6818DaerJXvvHOVw9g4/tOvWpqyKQDeJAVZeANon+mdXAloq
         YoXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454395; x=1799059195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrX/BLjYU7xWEHk5PtbbdbKVLQDOPu2PZrCMeBcxTDE=;
        b=c3vrjSaM6sxIE1EFej+Ou4N6V3syR9z1SIlTW7GWZh5zk2QvT96lxoKZGBtdXQgfnS
         rBYsOyUVg0HKvAtr4W0Q8zKNF5mJlH5ynUlz9j9EtLso88lyTeu3FDzt/vL4vXFQhQJE
         5Og5yQqoe77yLvoa6+6tiEberoGovMjQMzO+oY73n/73Uxh/Zl+Qr0cKY3ZO9pQatDBL
         ZjdCiS9EFtl9TfxJuzQAXJB/qdSghQc3mLqB6leinw7aXB8aZrHdV08DIvc+vheC5fo2
         /u8L6HxabJovtI0xCkj9GSr85e7YYYq8n/9fXzg7sXq2ZRPYzBmAetu7LZckTY1FBLeM
         oyWA==
X-Forwarded-Encrypted: i=1; AL+hErHkws8dJC6249s6ZcEAHMwIlLjj8bBGToIMHQ64Z3lKgNjMNlQhQjLXYBifxw5GUQJWocmrqZGW+fon@vger.kernel.org
X-Gm-Message-State: AB4q+uHtogeaRTUSHL7nlOLuTeqTWZ4w0bViJRj1FOK7bEf4hUUrYHe9
	lJ2QcD23grMTf1BcE36UB6IbC2fLa+TG9qi19T5h8d3bT/xeXXA1N5EM
X-Gm-Gg: AZFdTZcuO7Nr8m0sTnKHbT+7wk8MYI4kjzYSB5gIL0Y4wqIwXA5sPKhjBlKKgeEi/u9
	gL5RrjEIuDKJs7San63ed8oYbwFs4Zfp6l3PCL5XhvKnpOT5eXplO0mbzbhfCrI4JXpXiig6H17
	Ud7ih9UZAaWdrYhcQowyBTnRiuvkPVFgPb+K8a5qPc1PCvJzBk87Oycu/FFB4oKDKHqQBM+h3fm
	Gjgw8QyoHJ5JLMeOHwjJltDJYUpL4yhGpJPg+OqiXA7L0PemB2p8sq93+3T8Nynh1mgH8kTvNVa
	oqel/peOSlHf4abtOlxphvs7fRXAeTM1xeeUSySkC1PbzrQIycRS4jFiNNb3pQlHEcuAly+6gGY
	VejQLVtpj0im2HDz+4wS3vZlNvWM5GuRXXmALvK2IlXwN+w4X/L/Byh8o32dhCURAtaj76+11aY
	t7OzaZtswTMqvCKBcSrahvdXbFHtXvHAXCgQeB3NrsPclpakdfFRXKDRv0VH6ZvbMLgx8tdvHjq
	hCGVKXvvbwuXTLI1oCy9QP36oRHWkohRFKdgTE+/u8STEwzcX97UzDLkn/7dYq7gecenM6yPVfx
	dS9+fislDDlC1ALMsQGVgMxn0o4rubLE4i9n0zMDAEIggmE8ONNithSnYCorksrEWF2wHS0I71q
	pLFIE9lvvBCAgLhuNjiUEjY6dMgjRPnbsrkzXO7UFNQCT2ACV7urjQN1lNJHpnniG2KFsQrsG0D
	t5nDk=
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr269655335e9.3.1798454395510;
        Mon, 28 Dec 2026 02:39:55 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm27675149f8f.3.2026.12.28.02.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:39:55 -0800 (PST)
From: Igor Klochko <igor.klochko@gmail.com>
To: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	noodles@earth.li,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Igor Klochko <igor.klochko@gmail.com>
Subject: [PATCH] ARM: dts: sun5i: chip: Add the Bluetooth reset GPIO
Date: Mon, 28 Dec 2026 11:39:52 +0100
Message-ID: <20261228103952.951895-1-igor.klochko@gmail.com>
X-Mailer: git-send-email 2.98.0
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

On the C.H.I.P., Bluetooth is missing after a warm reboot and only comes
back after a power cycle. hci_h5 registers, but the RTL8723BS never answers
and no hci device shows up. Nothing is logged.

The driver has no way to reset the chip. It opens the port at 115200 baud,
but the previous boot has switched the controller to another rate, which it
most likely keeps over the reboot.

According to the C.H.I.P. v1.0 schematic, the Bluetooth reset pin is wired
to PB4 (net BT-RST-N). Describe it as enable-gpios, which hci_h5 already
pulses before it talks to the controller.

Tested on a PocketCHIP (C.H.I.P. with a carrier board) running v7.4.
Without this change the controller did not answer after either of 2 warm
reboots. With it, it answered after all 16.

The cause was found, and this change and its description were written, with
the help of an AI coding assistant, using
the schematic, the driver source and boot logs from the device.

Fixes: efb09e4ea81a ("ARM: dts: sun5i: chip: Enable bluetooth")
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>
---
In 1 of the 16 warm reboots with this change, the controller answered, but
the firmware upload then failed:

  Bluetooth: hci0: Invalid header checksum
  Bluetooth: hci0: command 0xfc20 tx timeout
  Bluetooth: hci0: RTL: download fw command failed (-110)

That looks like a separate problem and is not addressed here.

 arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts b/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts
index 8c784a2c0..a03dea273 100644
--- a/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts
+++ b/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts
@@ -258,6 +258,7 @@ &uart3 {
 
 	bluetooth {
 		compatible = "realtek,rtl8723bs-bt";
+		enable-gpios = <&pio 1 4 GPIO_ACTIVE_HIGH>; /* PB4 */
 		device-wake-gpios = <&axp_gpio 3 GPIO_ACTIVE_HIGH>;
 		host-wake-gpios = <&pio 1 3 GPIO_ACTIVE_HIGH>; /* PB3 */
 	};

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

