Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161684;
	b=Hc6DWaq9FLTmEeNikEyW67JcbKu3eQvdTu5menPVlJ+IxNWkf/jO3x5RPdnGbbbzJEUR
	 wy/oEuxiSLOU2M9QbdFuO1XqJAOeIXfF80a5lQqbbNc88HZHdFSmmIrPpYBQaajL+zBky
	 q/4eqfzql82Q2T63Hwt8D8/z7yAW3k9WfGWpRJgNwY4itXos2pTJ9SiKFzkPi7tNnp/As
	 rk4296T0g0xKgOq0iydIDX+ynA2ECwYA1sV4u+Cq7C0Go9zrMb0aTTUBWrj8rsb9UHqpo
	 NqegWUbXYEDcUiH6PZTzGLYDOdym5/BfrzPZmN5NpZBEFyP4rG8OjJvfuwrzAwtrlxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
	b=gbX2IwUEyZKga1foVaaAsHL8xOWN+h6cIsvtAy+mezfqFQanWlFuZto5mPpSsy16doX0
	 lKzUIXagcSzMo01xzdyTEQ0xLGBm88DRpAvxU3jMQkn+TSwK8dk/ruyo/ehexBM9sLxqo
	 +w2DVSib+4UuDRwAO9+3yFb8eE1btChQcvLw9L5cQNTYHdSlpcA3PM33TgaHGieNY/qMg
	 c1i8DtzDpVbnACtBR9YARJSwB9TlrR42qzXv2fXfyzgblXxc7CRBFJuBmJ8n61tQL6zAE
	 S1cOLLwsWAgdqelKGpZsurY1NV5bqJ/nYsV4q7uhNVp9KZcAMu/vcZsO5cICQ20g1rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV2s3YS4;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24AB960A2625
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24AB960A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV2s3YS4
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2650610a12.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161683; x=1797766483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
        b=UV2s3YS4LhU1pFv2O/t+9Yze3kE+VcuiO/ypcWsZgTs9sj3rcQNp05nNSXVllgJ5OE
         AhZGzyGr8f+klqmnwkJx7nNWHh+XdiDzEvHXMvC6+M4Fxo6GiRIDRvcCqzBbku+4n93Z
         y0QjLQWZhtG8KgQP5UK4h8paPD3K555+PYqN8PmAFc27PEw5/rxtObnYrb35s1FmAH4B
         xdR5dgZ1QgXdnIL1QJCD8N6mPESqJ+dR3ft3ghW2KSCthniW7scwuxcWof4bQGBX/lSw
         gBnusD3akLOuZzogCFZvTpwrBNn6LmJ0mchR9pCRnG9oSOyQylM3SFAkVZoBJxUV9rf4
         Q9Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161683; x=1797766483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
        b=cCEeLb5GIxdjzrCLg5sveaBHJ6bEa/vIJn1RABh3NdcivN8RSYfvoDe4oH6gfKUsXZ
         VIVwRlep4nTDQlLEJeWdEObBdaofqM8MUdNLz7Gkn9HXYV0VZvP2pE1TbkJgwgulc/Np
         cW6CrkmGKa1pDxu9hsiKUkVaK7oW2Tui8D4i5R6qqscAADN3lOUpenV+c7SDJ4kGpUFp
         4QS2rS7expdav4kZfykdhPbflbWLBlZkyQ4cYPfhYCVj2nX3oB8B3M7VNllLNB6A38wC
         GevKabNM7uCc/s611OHGrtEUVBwvp4TIzCNrJEwly2wzhcUGhSEEHqB2fhVLJrQC+qhp
         56vw==
X-Forwarded-Encrypted: i=1; AL+hErFLPFFtpMgK86N2LZL6yvzli544+gtDxoN30piURScwH3CL/pyAxdoaaMahlLITi3/wuxMitm2lwVYy@vger.kernel.org
X-Gm-Message-State: AB4q+uHEa3R9R8KEG1Dp7/+J80V8u+QFf06sBxvxB1rxMD+i+xZODU3E
	kmNIcrKIXFYeF3srmcrFVDt5pTeeCxL2Renyl1N1TsedTqJZngBcrXUE
X-Gm-Gg: AZFdTZdvwMhMAFa96j0dlr2jqRXBB6bRZsEUJ/0Njq4I75RjkA9XAvVg0KcI0QqucTv
	3s6fXzmCtjNsJ3mmU55Eu8lsfd9AvxoI94dOELihkMKhou/jjNHyC1/DQ6PcOFgx5k23Rz5+BTM
	5oFwbMDipiAlrPvqfFr4hhgSZ1Cc+1IzHfLGhxSpTpr4u9DObzDNWebGGjFFd1b+uB5K9t5OoDE
	oEfFssX1ncAGeGEC8zn6Mj5aYWvFfQCpSsz3UDKj4zMH9uzON6WLJBsGyffDEcg19LPaczdbpcY
	e16veWg5g5xRawcvUT2O+nWoqS8tKKq2Bh0cCYB9kIx18oG8Q47qg6S99k/hs5eg9KJSIKF3Afz
	XUgUun4unXzZzzlRs3qAH3oBlP9cDL/G19y7r8+Gphk5zDFZYM2IlEN0wNyTCI4bqMNYo0lVUcD
	WXTMVDvXCwi6umvkaQnSChK6MMg9e0WGofqMVUlHq6h4p4ot289LXI3UtqZrVfCENH3fTc7LNoq
	kpGM9w+1crjPEMJNyjECx+aX25kyFYLuhSKN65vNHjXtfLrL1r2FXIac++upMv0mm7F9ynBKQUj
	aJ7yNkJeNVI43Pp+v83zQ7eDW00x0VI4qa6qXeoCghquyCM=
X-Received: by 2002:a05:6402:4596:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6c36887845amr1723780a12.2.1797161682496;
        Sun, 13 Dec 2026 03:34:42 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1036535a12.19.2026.12.13.03.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:41 -0800 (PST)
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
Subject: [RFC PATCH 14/25] ARM: dts: broadcom: bcm47622: Add #address-cells to the GIC
Date: Sun, 13 Dec 2026 12:33:49 +0100
Message-ID: <20261213113411.2139181-15-wafgo01@gmail.com>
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

An interrupt-map that points to the GIC needs #address-cells in the
GIC node. Set it to 0, as the other GIC nodes do. A following patch
adds the first interrupt-map on this SoC.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index acaa19bc858d..4e9fc2a85b26 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -119,6 +119,7 @@ axi@81000000 {
 		gic: interrupt-controller@1000 {
 			compatible = "arm,cortex-a7-gic";
 			#interrupt-cells = <3>;
+			#address-cells = <0>;
 			interrupt-controller;
 			interrupts = <GIC_PPI 9 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
 			reg = <0x1000 0x1000>,
-- 
2.56.1

