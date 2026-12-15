Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374359;
	b=o8Hym8WNyeg8uLfGKUk3jcWh6RDm4eIwOlVn3UjSXPte5Bzwrr0yy2eD6sfM+ae1dyOH
	 KRZ3+lftgmhsMewXmAMeKfYTXe9fZ/PhyeVrSRI/9rNpMmTcK2BjN1zqbTVxhQlceSLf6
	 Z08FveEOKgC7JAyt+m50njNCjgYXqOxQYUGagO6nn8MRcsavN4XnDrZU5eXTXiMbqG/Jn
	 r5CD3K3fHJjHQvkl3ZD06ary5MVOi25ywEvJWBewdXufhtjnIjwVahsiNLemHbQ7Qp8HF
	 lNE5G2M1ITorY04c9h9WX48QZ8UqH+6FxxvIZdvuPomPPOGDUA5zc86m66tFSbH69+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TRzLJoMkaMUGm740uCdhEgX7Zocxib5HWKLYIgOnnhk=;
	b=SfmCQby1Vb9usuN3gUlsJiQTec5skeyxpNepBcJnQGxHmUefwV4okyL2mn40jrpfJMXE
	 Ye3dl54cszUV9D6cOt+aMELpPpwoIrQjCvU1yTSLEi2VUd0vt4qhtERUzR3dWc4XROPXo
	 Hb0Fzc+Eno7g0U/tSAcjuvHS/+gH1W6BV2Q7IliKhlUpcpk1S7WG8+0A62NGRu3YITmey
	 H/oW6R5UAXMtTKFUiukNDJDQvzCVQg0mYazsoLai1ew7rv+gvMEhCwxshLI9fGL+AQLB/
	 ATOpGOYKxu8jJ9nXYRn7zoObN19KiCDID4kc8fz7RMF8hm5ZrRlb5z286Z2dJIWkqvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iAic6oPN;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB28606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB28606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iAic6oPN
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso952085f8f.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374357; x=1797979157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TRzLJoMkaMUGm740uCdhEgX7Zocxib5HWKLYIgOnnhk=;
        b=iAic6oPNgRBUvgNtpM0NJ2sZU8CsgXcIne95hXYa0z7zWpOG5zuYeLIEDHCjGDPrBN
         BkYWL/iN7zhxY1xi+32NIec7r0+CmJJ+CM9ubdzvJ7YWtXM3nbIadrzosqVP/PiBqN3n
         ZS6/7c3hGwDfN6TNG5zW3ewp1ThBBSTed144zZTFtuCPTg2I4M8ErQWU7TmdA8UH1fPs
         +Xz1dD4wP3Nk9EDYYttaMFAGd4taOhd7mQvHs+dByeGwQjZajPEavlguaRw+B3/RKNyk
         pUmzSHWZfHJyn7VOXozSiBHQsmsjSuopOiWgW5fFx3Bo2r6IORcTHzQAxSYq6v9uFISf
         flog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374357; x=1797979157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRzLJoMkaMUGm740uCdhEgX7Zocxib5HWKLYIgOnnhk=;
        b=er0JXouDRUT1IDRchg7ZRiYT7q48RGIpQD8RuxQs+khLIADGBfrpRw0eb5a13tXGdX
         cBm49zmZShSDgNiqZLAEC2mL5WSUmhxlpLtaX8TQ0DqNhEcK4cxlV/lbk8HeCRZUVHPQ
         cl2WfIcSHnGsFVT92NqA2cRNmQd/l8hSPLsEkOkR/Z1CvOFPRHKSc/e1oK8sVbt1LlJ9
         YDh3r61Qh2YMHYdrEupVkL1xGQhB8uZLDT/YNk3nqEVWbuJWsum8yYD33Wkk51gm0DIP
         7cLvfqqGkU7Qb+CXGUIvq6Xfged5qEETLwWhOnu33ucK5QRpxqnmmdY+35A0I/HK3d/t
         Yy6A==
X-Forwarded-Encrypted: i=1; AL+hErG5po7N9nMBbsbsMuJUlxqxLP2TBTroowOCCGpvcIC+eDjLaPUCgX2YzewJpWhYu4AQZXDiB5t/wPYN@vger.kernel.org
X-Gm-Message-State: AB4q+uFk2AAvElLvAmax/2hCR3ReuYCvGK/X8qFZ4/aNc2poF8svTvVc
	ytqwzD8Dl8kjxVcR/ZCk2o0oic6d34BXh9BlsqLJvt6XOCX+K3FrrHyF
X-Gm-Gg: AZFdTZe0tgGY0FVcCjwZeuucIpNy2RMRI3Dj74KvKMHrklo59EQBs3L/HgbCXoBIHKK
	mpCSpatkxTZwWKEoKwVasTELhcRsPL6hIF18r5je8H7/Oq1w6JH9YENKC/VJPdNO26I/l9xnrKK
	v6URsty8i29TDC0rpPuVyZAOl42Koh3KDJHDKCVJHUorRqtKJBKuVJwqAB9i95fAX/A9FEARlJf
	XpgJXrIRu/5hYfQ0ed6kiZYB+MDLREtfZq2waOTeb/rRs7VzjNxPw/kGUuV99DJU9WDxCm6KSF7
	MNzC4Bn987+7rmw1C6+t0UuNRA/Jz1mrtw38OJGVIn4nL31q0aDeHEhOlkLHvpEzC/xUMd93VFe
	feJwOIp49zOzoWnBct3jh6co3ISBaVAhO1s+mbWAmH/nSl88MTb6u7OuHy0Sw0IK8Xpk0x7Ebas
	prtB6j+fBIhGHhxEJvtcWl5c48S1Rrtw0ThuF1/kVB8eF1YS7Rvc88G7gIoBOBrjxsnFtp7YAvk
	W+WXmuiK6V3GhB4JeqKkL8cN5J7dcFl1JLUF/++L6sDLEW+Jn7ZPeLpXpV+u7f7oSacSmHeWXFe
	ipOFtuntv+9ky0Q7xcD7PXsFmvHVtZ4JrR+lcpKapzo1eS/7
X-Received: by 2002:a05:6000:e51:b0:4cb:7c18:892f with SMTP id ffacd0b85a97d-4ea7c851508mr426176f8f.15.1797374357253;
        Tue, 15 Dec 2026 14:39:17 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm1327116f8f.33.2026.12.15.14.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:16 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 05/10] bcma: scan: Fix core revisions of 128 and above
Date: Tue, 15 Dec 2026 23:39:02 +0100
Message-ID: <20261215223908.177979-6-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

Fixes: 8369ae33b705 ("bcma: add Broadcom specific AMBA bus driver")
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 5bbc70dbdc47..8b00b0d142cf 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -316,14 +316,14 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 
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

