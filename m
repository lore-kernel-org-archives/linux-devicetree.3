Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161673;
	b=CslcHegl9p3URH7wxH9Oeh8HnrqTWHZyMyCrKqtO7b6H5vrWsGmJtFXla+U0Q0pO8cIx
	 mreoIGXSZZq/2uf+5xJGYOkWEjjUHgtu9xtKMW9r/8mjQzPZ/KaWGtqhktVWzyBaVmZt3
	 0R4qJDrVLK5AtT8tuRePQY7IarZW9KO9PGj8ECQ3PfZQnl7P3Otd1UvdMzzfR1fKEPpDB
	 qNtbkS6lC4OeHbo+NMvLSfqL4fyiYAC7gmTV8WVJGESJrimYZ0YcKOyutIsUofsk0/qkr
	 u8Wiy+v2bdiSop0YxkzjcAXN8uxome2HxWZY1DMQ2ujWa+j0TUDSSH0AuAyAItc12Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
	b=ED19ia2pcSIo+TtH2JxkZLj4RVhkZQWbVLaNimnjYz14M+fxXlpVkXF1JU6hehOJMC/E
	 aX1qqL5oiWgo9hHJV10FFuhj0RirR7oFzat8vd9iupo7aWxwW1Q4g0H2XWYWUX56/mKxj
	 1RWbwPveQ2WhfpTAak/KwaqXThZX2ZNsKqzPGL5yeijFwNbxEEQooQzTw3HXVfEcdUZle
	 DW4OxUv+/xW8P+U+MllPFdKjtjbgISSdawfofn1XmfgLCjTZmY6PdWOwKqmkTMG2q9GF5
	 bpm6+3LHI+gRyTw7e3SZUAbUc/Vv2Ed35dPLUefUhLZWZAomzAuoajzK5SHS5tsqNSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4k362P3;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C89E606A689
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C89E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4k362P3
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe71bso1625822a12.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161672; x=1797766472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
        b=g4k362P3ATh4/rwIAERAVjpyOFWwUP9mUBYQ1hrJ4UsEomoTvHSmqwTr85QN0h2+I4
         g4pKm3mgTjMEIEiy3jop1G1Fdt6SaBvyi/E1RXIY6oh37KmHgg8FCDBeIMUK0KDseva9
         pgSeeg3YE406WkZaVk92NQTPVCzRa8WAjk/W37wgzPXxBIBXerG62grfFZmjvnoy/KMj
         j26jGevak0sjVGJpF5M4uF4nZJiHFdh6+nwya7IjsXlf3hxde314HpTBIj1sHVLwSN89
         /JAUjz90OjHblRRiW43JJi+q0f75s5/AKF5dfcnyI+KfOeKax3xAaw3SVNxI+MxFbDKe
         9xow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161672; x=1797766472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
        b=AoaAt0TwkEaUaibNL6yIbcAECzhU+UZ4iTF289UlZD8FYesiemHMELK0BI+67UGbTa
         OS5j30Dnwfv8bxU3hB3mg3X77NWiTx5c7BenqDaUXR9wTQuSVsADJHGWPUA9CAMkWrSO
         +sLjIDBYQIKxME9nw1fn+N/Om8ED3KhcqF9YjRY7HmUF0axWjDLQ5NZ43K9bZSxd3YKF
         MZmHF88y6HZJz7b+2AgaDNsncbdXYWhPD0HBx3NeWkherBI+PrJd7Sj/j1BoRy4Ck4Q6
         VrXLiUPbTKhymgkOAHUNMu93YuqxR/0ixzRKbELD21PQFkCrZqm1akhEQjlM1zyFFjLP
         acJQ==
X-Forwarded-Encrypted: i=1; AL+hErF80AljFdxpzcsodcngv44Fb3Cimz+c//0g0Qo7CsGOW+TRusPXFnPfhSn6dbguRxjDAnPtlPl8nS/v@vger.kernel.org
X-Gm-Message-State: AB4q+uFEBw1nBA5GF1f4PF7Ef9eV9/PvyXW+QYCQTYHSfGsyck9MBqVu
	OIlf1hxqhgSApWL45hi33K476i5dVbhkEZNw6urrOiXx2w5mUR4IZpfY
X-Gm-Gg: AZFdTZed+pkqEyg4BMQgJEAX6PTgNxvmA/FktrrIjv2j4K5Oz2/wenqNM89dYuX3yTe
	GV+eE74BOvp4rMJKtTtbFI/iZcL4KH1DbcBkTs0tY+x1kG6W3KX07UTzUZeM+VuirWlLdtMH4f1
	87/PnFIbfchJEnkC8189BUwHlpxLjKycQ6I6GxVMcGDcrOlBtbU2u2NzCRMbJEydI0fO0Txktks
	wdTerayvzECXvu2hPg1hYDNsKh/bieu7NDogSf3ntnciQFAeHfsZoyr1icxgnATU+M6tr0xT4Yl
	W5atnp17GFnJbvbFouC2jy+Guz/aWH/jPpTdPaZXPFBJZJuKgGoxpd+Z8NNucek4FdMfbNT31gd
	jEoUTsTwtLNFvO45m1us3bOCTUEMj5ivFTnie5jriWZUIrXmPUD/PYspsVhLXsuUJHkTswEhiVs
	9ClTjOE7kQ+CBVXji5NWNXDRE66AqJCiaVt5QDW9+fj2IOtCqI4sA7EIcq5Zoic92NiYrK6vVwf
	+Fso7qMTTjFJ3ZtO+RuezQ1sa7rrqqsu4bVchXOghg+pHKfGgurlwDd3uloREknfRyPFWn5ALSd
	oomQ5jkpebnArsFRfp9+Noybk68=
X-Received: by 2002:a05:6402:3711:b0:6bb:d63d:e312 with SMTP id 4fb4d7f45d1cf-6c3c58f11aemr1532113a12.10.1797161671509;
        Sun, 13 Dec 2026 03:34:31 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1036398a12.19.2026.12.13.03.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:30 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 08/25] bcma: scan: Fix core revisions of 128 and above
Date: Sun, 13 Dec 2026 12:33:43 +0100
Message-ID: <20261213113411.2139181-9-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

The EROM parser used the signed return value of bcma_erom_get_ci()
to detect errors. A CIB with a core revision of 0x80 or more has bit 31
set and looks like an error. The BCM47622 WLAN cores have revision 0x80
or higher, so the scan failed with -EILSEQ on the first core. Compare
with -ENOENT instead, which is the only error value.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index a351c808f4d0..f764e7d1c573 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -318,14 +318,14 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 
 	/* get CIs */
 	cia = bcma_erom_get_ci(bus, eromptr);
-	if (cia < 0) {
+	if (cia == -ENOENT) {
 		bcma_erom_push_ent(eromptr);
 		if (bcma_erom_is_end(bus, eromptr))
 			return -ESPIPE;
 		return -EILSEQ;
 	}
 	cib = bcma_erom_get_ci(bus, eromptr);
-	if (cib < 0)
+	if (cib == -ENOENT)
 		return -EILSEQ;
 
 	/* parse CIs */
-- 
2.56.1

