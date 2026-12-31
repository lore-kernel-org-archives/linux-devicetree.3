Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739174;
	b=SA8fwewBeJ3Kl+o93Q/yLkS880DS7dB1tIyiD7tR2LdCJzbLxvlBRmKXs/vG+ThsKzJa
	 XP6UtRrASmNhpoxzACmgKfAXIa2a4uw+XBeBDeXxUEHLWBbxWfKwYHrKbw44nNtU1clsE
	 3h/8kRdxPN+pENufw3cOUHwiHjgD6EadOeC9M4M+g//0T/hGkknGzaUtOckmorJhyTBhb
	 gSbM/+b+f2a22qh3BSyGnPB8CvFGIn1lQSdM5di+3c0VR+R2we3i3iabIaDkga/gVKMlM
	 GP6fVocnkJwOlVZFH961krHUH4b+U9oPhytgJ2n/e99kykZdz1qcWIMbHvoDzm9+7+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Skw9PYgooJuKPP0t/y+4EjJyT00/V5+a3r8lWzuNrbI=;
	b=oXzJyG8rIY0C3wNqULxAAghOi/T3GTyl6VUtP3rS5IilazfOCsnPk0EITpPz+oK+GiGK
	 an9UBKbtpX3YWpiZz6TgTTlRG5uCOUfolx/7HdHeoyABjcUd7NG1D/rBuPSdgTSorIaJ1
	 wVUj82h4UXAjPQJDAIeMZ0os7IrHMsrrVHyCk6PXD1pnFHhGn21cvdTrJPwdmoUNvyNPH
	 gnv2ek4osk9XEGaIjOn8oe+bbVQifSpubHd34nZCMQO7Abv0whZPF94Zao3wGxeQ7gev/
	 IiXvuWQpYK7K6JeMAQRYoleGvGPRgLpoINnnoL/0Trd9Sba9NcZipqfz20Qsjdi6ceg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b="wKuHfe/1";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB318606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 17:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB318606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=wKuHfe/1
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so48548935e9.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739172; x=1799343972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Skw9PYgooJuKPP0t/y+4EjJyT00/V5+a3r8lWzuNrbI=;
        b=wKuHfe/1h1LbMqTFfIZbOlWPWivv7J4zv6dhBjVmipUJFNmeBvihHcMH+3n6HLD311
         UjJ3uNgyZI7anc2OwsbE9kYy8IhWyNP9xXmRPADZ4oqNQtRKqikb8RIwy/lJnfZ+pWfG
         qqiS1WA06ZoEARgnSyZJ0JIYOMcvjWh33uZizTNKE1hkml5IShkao3/SL4C+47c2UID4
         sI0YrP/VndbqeH06paSNyG9HHsd1MZn1SqD5AQL9wlOqNGmLoWw1tXEP52GQUnLdV2bm
         CD65Rc38yiLQKdqeB8jEskk/nFVxV+xGN4IPm7sSaRjPS9+bJ646O+iMHi82cGFeBmg4
         sSpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739172; x=1799343972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Skw9PYgooJuKPP0t/y+4EjJyT00/V5+a3r8lWzuNrbI=;
        b=z/6j6HWAMkst9a419FmNrAOqSbpcZyz2jx/oTPlqyyZsqyhhH8aMa6x2C3R7XBMJBX
         e7ShrfJWoFau+gAo7rIhE3PtxE2JqJlqSOLCf88mQ1G4aAjRAvKsHIOl92mY44vbXAmW
         LBOGIkrEaYihDiGltocCMJ10BpsI/0EnS6Xej8XXS/Nv6f+guTINYucxkqWJ1rzv5GY2
         JFE5d1LqG2uU06Bvf8Lyl+xSSqBosFPtJZcZrAXQ0v2pM0rwz9lCyIys+WoB0XBu8qSQ
         xIBX+QxvjhQ5BkStjwxjx+IAeM1Wgw6ypamhqgA+nUfmvsqj9Uunl9in0+z1rXAUnoSH
         bQRw==
X-Forwarded-Encrypted: i=1; AL+hErEkCMnnGAw7Aced3xGFvIEuo4yB67onNxY7PtZQPYEA71n3hes87MKyZ4n7YKrPpyvPoAB6Hz8yXeAl@vger.kernel.org
X-Gm-Message-State: AB4q+uExL/hhNUgGA/ks+7/mPrFEZ2i1Yv50cLdKlOOa6kI8ET4V6tDA
	IT5nCr6CxmIkvf3OziCNWpCRAVxJfbzBb8VVKcs1WZo5DWCYBIG4BEqt+krokqAY7uk=
X-Gm-Gg: AZFdTZf0SAGIBU4qMgMh7OdT5kwTd8uvpezdXowzpqjgyAwLcYNUgBSc1VBLsRq+hSB
	Dw4xC08s8u9E4tDHrnTFZWz3nogD7lfmS7qUwy1IM2AwPtyKK9hBxtQGjf+TIsQjfV2LN2EVXQC
	+46oP5j4zHi1DnPVazFRRYJrQ3oCnDXwZzViRzbKoMvRXs9Y5smgd8G7m7/52HYLPlm1gG5KH2k
	N2g7MR9UaNNdv9qjTRnk9ZirTVTlrf8lfnSiHuOXv4WtEOe03h38VmSGk1neNy4rhLzkp9Uy3IZ
	uV781mgEnBLzfxPh9Z/4K7E2Ts/EGLw3efGzOpbQXByk5YwM5mNItGHGu61XEFIl0keK6zJHmWF
	KwlaqEkXIKGkaHc4BvOGyhiPB/DGRGecnh5Qi/qBqFayySBu1of/CMlbz/OGkiZAOQcu6rPWoYq
	YoBI+ZrCWMtb2/3OZJZA1SER2XZfJLYtY9PhxYUJdtDHNz82iyshCHUP1xOPfbXMFPKo2eYWCtZ
	GnqQWShdOFk2oLP/hKW4NNz3bfgE/IDhHIXJrwDRbpfkZslfxb93zbUOfylZWMJQqZwHb5ANHKy
	DXWBicroP23boBZtD06XVUE/8/TgmcyZJz1phiUr7oP3T46NzZpYnSxSP50AHacxjvczOE6UTeo
	f3npOPwU4VBmvreMvJv8fNavIr9WKq7SmGc+pqZ03oT/nctheZfK7eZqmnOUeN2lV7k8eG6LRLL
	002XQ1rRI9ylOC8xP5aHKs+Zbw9CcBB0lOM3JRYfk1CVOl
X-Received: by 2002:a05:600c:a08b:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdcf8d692bmr441573805e9.19.1798739172230;
        Thu, 31 Dec 2026 09:46:12 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:11 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 3/5] mmc: sdhci-of-at91: add LAN969x support
Date: Thu, 31 Dec 2026 18:45:08 +0100
Message-ID: <20261231174601.1011498-4-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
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

LAN969x uses the same internally generated base clock layout as SAM9X60,
but its SDMMC controller stops responding when runtime PM gates its clocks.
Software resets then fail to complete and the internal SDHCI clock never
stabilises, causing subsequent I/O requests to time out.

This behaviour is similar to the "GCLK cannot be stopped" erratum
documented for SAMA7G5 in Microchip DS80001016.

Add LAN969x-specific SoC data using the SAM9X60 clock layout and keep
its clocks enabled across runtime suspend.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
Changes in v3:
* Set pm_runtime_disable_clks to false instead of setting keep_clks_on
  to true.
* Explain why LAN969x must keep its clocks running during runtime suspend
  and reference the similar SAMA7G5 erratum (DS80001016).

Changes in v2:
* Add LAN969x match data to keep the SDMMC clocks enabled during runtime
  suspend.

 drivers/mmc/host/sdhci-of-at91.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/mmc/host/sdhci-of-at91.c b/drivers/mmc/host/sdhci-of-at91.c
index c0e73deed3d96..f7cb10edc616e 100644
--- a/drivers/mmc/host/sdhci-of-at91.c
+++ b/drivers/mmc/host/sdhci-of-at91.c
@@ -160,9 +160,22 @@ static const struct sdhci_at91_soc_data soc_data_sam9x60 = {
 	.pm_runtime_disable_clks = true,
 };
 
+static const struct sdhci_at91_soc_data soc_data_lan969x = {
+	.pdata = &sdhci_sama5d2_pdata,
+	.baseclk_is_generated_internally = true,
+	/*
+	 * Gating the clocks can prevent subsequent software resets,
+	 * similar to the SAMA7G5 "GCLK cannot be stopped" erratum
+	 * (DS80001016).
+	 */
+	.pm_runtime_disable_clks = false,
+	.divider_for_baseclk = 2,
+};
+
 static const struct of_device_id sdhci_at91_dt_match[] = {
 	{ .compatible = "atmel,sama5d2-sdhci", .data = &soc_data_sama5d2 },
 	{ .compatible = "microchip,sam9x60-sdhci", .data = &soc_data_sam9x60 },
+	{ .compatible = "microchip,lan9691-sdhci", .data = &soc_data_lan969x },
 	{}
 };
 MODULE_DEVICE_TABLE(of, sdhci_at91_dt_match);
-- 
2.98.0

