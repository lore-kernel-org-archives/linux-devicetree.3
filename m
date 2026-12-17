Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501697;
	b=xlVh9NyWJysgNeiExw2a4BHt8F79OysyeMkTG4OSCGDJQwx0kqMJBXuJWsVYdSpLb719
	 VHGzaYyaTq8906KpDktzeLh93EldQMt2IK5xH5zncAmXOQgZqrC+HPK9SHcY6OAkp+lA5
	 W2GgJVqcxHl1x8RsXjoydoJD4LiXOM32veaQ6ak/QgVeEClsOAGrn0u0DsxNXFXXGTS4B
	 iWU425EzrvrcCpvUPMIo5XmajgjKcPUlr1UvSbBmjwjR/YzscmbldjEUmxfJyIubfXx4d
	 FjtFwp1eVuYjN+iRKsoDo/yuu5SCcOMXfkRw3wdm/16jHI0r5W/DYqmY/VOx0AaDkIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
	b=IrKZvNqchZIVzWne2uydUh5OauGGETYnz376qi1jYuAFEuqB6BmtD3hLgbyxdSpzIU85
	 WRNig+sZu4USuaTuS6BLnAIRP4md1YIOA9et+i0Ml3lYjTIkZRkIL5GI9O9KObDBrjzfs
	 fxsQEBnUmd68CZHEfdZN3Wd8GeDy+2Tm3LUI+gGYeLn9sR1y3/lSbb0Je2Rr2KpcTUpcw
	 0jsWOf1dRk8ZIK8ZV+WZSvgsJsD2LJKKM5uUpWQ+97oHCvGoOHydNWNZ32C56dDUzD1p3
	 pNFcQV5eCxBknEFAS9o07SWkOfkl9r5gSHt3FrE4nP5qFAk++BHDqsaKbdeircaisrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IHH+K/bl";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EAC606A334
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56EAC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHH+K/bl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so5654545e9.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501696; x=1798106496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
        b=IHH+K/bllqX+1ClSSCe846gEHApbKtXKNQ/7vGJifqwPmJIkXzKhfvNPsB+cwDhzL8
         usBWuCnuFbkLB1FOt7nMsExg2BdXWndtvOJOivzKbQE6ppXYy4w5/9AzOOD0ryA28VAs
         ppdOxcmqnhBVw1hf0Shu2o/xdx2tf12oSHgwCoOZuKQ4eWieaacBEs82xXlXFFK0XHbi
         ftWxkul8gwhix1c1FIUUGrEXZIFcLqKznxnEZcKStGQVX01ITaLR26pTvUVZwukofwkM
         eHnjgpXz3aqNgxE2sJbSNHRDUa2ts6UwERFBS5GlhmshEAHL3OfPPDLQ41988FfV54V+
         2wSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501696; x=1798106496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
        b=ylKlXMhxUpc6mFE/Vzz/1S4nmxKXG4KMkumaFXIlbYTyeYFMPOqeC2NqmeEwqkV8pq
         nJahPoRNRlY/RH69eKivHY+ZtJiwIQwVK0G/un7f7byLB9ykUUJFa8puFnB1PxyFc1Kg
         Vn0d3c8hda/RMY2J1SN7daxWEmlsLGfd3G8P/PbjBRniK4BRkh5XlTj8vv8OXINo2hKC
         CFzWNHq0fKoWq/jss6z3jZEmMr+l/YzJPVrQcC2bTjgJL3D1gSsRPKQUFBKd12nFoHNK
         N5aSJwwKSNTDuO8a+FxFMdCb1x3HbFA/SkBHzrhqh4Q9L0v19Yi5Okmmv6FvKVrAa1ST
         0VOg==
X-Forwarded-Encrypted: i=1; AL+hErGvHFAJrjjoUdraV//QF7v6aOvch9AMu4Ud+v0bGQmiN1xlUnBKZxxPW+8ii4kqQb/oahBeRao90KcU@vger.kernel.org
X-Gm-Message-State: AB4q+uFwZ1cV439G7g98UIMsisG+/p5VuLNHIh0pubNRnsis9/5TlBZt
	tDtoyuCb5BAaVqraz1CvepQKDxytBOj4eDwwDRupxE4W9c61CUQjAAiS
X-Gm-Gg: AZFdTZesH7aZEp7rs7prOuMYBVyhwYdC1LvNS23qMIP00WxegUnARja0jsgmPTwcnxV
	GnnNhL5MtnxuLZqOiqN6a5+KSVYqZt86ZPCJcsrzD7bafBRw3QUukeXJ5eoROHTMl/GhE1UVSqF
	26lPqZ0G4jV6pXzsgehDK7GR2+Im6QTDpbCZfNCNjIgk4PDpEwmTNTzr/uUsop5wav6u4s+oJff
	DRDnDlCqOKw4bXj2B9BDUDRf9g1S4Y8KtCQE0XOIlu2hOYU7DqPL3n/R7+GpikcudZiQVbuamy2
	NiQAlMMbz10fGk/nC9+W55bjWpr9+rasiDbQ6E7kI3N9hEOKQrhd055AidNW8gWax1D2Vp3DZK8
	QaqXPbENRfPJ85F1jznUQzRTNJ5mM0Bvue2sJ7azyu7L+rO810JgUkFfg1+ulv/f7Tp/er3mFKL
	brWsbego/JtzOdKR5qDW3wd08MIX1HK+u/BR8qeMeidprICyiWkn5jWsSety5ANPAMajYHrsGMj
	uJrBqubSgmfkrTLwjEcnnWJubXe2SGwG0AmUceN0j+kmAF3DPyy26cX+1wKmVd0VMhmiDcU/Bq/
	mWlOhZOY9MUSMdgCkkMTVETV+nGwh+bz32Q5z6jUd1yCeHK+Lv5SU4AyairNUKsEVvb+Bknc7A=
	=
X-Received: by 2002:a05:600c:3515:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd9e0bb2f6mr24164195e9.18.1797501695627;
        Thu, 17 Dec 2026 02:01:35 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:35 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
Date: Thu, 17 Dec 2026 11:01:28 +0100
Message-ID: <20261217100130.2445917-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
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

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register. Their FIFO depth differs
between controllers: 64 bytes on UART0, 256 bytes on the others. Each
controller reports its depth in the FIFO Clock Control register, like
on the A523.

Add a compatible for them, with snps,dw-apb-uart as the fallback.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 7ba89b02fcf51..1e41fb8d359ef 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - allwinner,sun50i-h616-uart
               - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
-- 
2.53.0

