Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533928;
	b=uDbI975luZFRqfese6ELZOPHRQvPArFLXCWnd/gTFr6yxyabpJ3gUnYs7qalyRAr0ycT
	 seJ8l6ydIKVfy/cHZ24WSJWt6oCWXCEzP60kZAIBhwpBNMYOkbqou0ugGOUn196cWLxhR
	 bXc2WDdEdqncMxxpmLGm9RWjpUSs4T8Oh6kR0MYgEes2Gsa14/EEEoCTd63OaIFq+QLFY
	 7yPLJn6ur2vaeu/7MpkrelhwRZj2plKBV4Qfiuw51jIxhHu+r7JyP9vqO6njNe736KcpY
	 V68gTl8D29r7KB7KvZEudz7p/mwEy7KWs1A8nEwJVyip+Hz2aaDCK2P5N8YojBR4Zrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
	b=rC8u3RIas19Oa5LQGaGS4UPRGMMseHskYkjJnXT//oFGZoTLdKRZqbZbrmEaOoEYkCKk
	 hX9eQV8rIa58RLdxtAvbxgyOFmfxC3ZP7h9vqQchZJPeDq9oIdlxVEgBIgcQ+urCyXuIg
	 /KfpMvRhdjb6r965pIrgtjiAKQa4Ia9ZJ+rfJnCSZF6NhR2EBE8JpRkSyknPFwhSABX6f
	 v0L8l6hdKvh0CjpNDKwcKy9OfE/MBOXFwtz99XSNq9maTE4vJq5k1QmB8jXG+V4UtEv9y
	 SCDdu/15g5RyC7rl6U68qkajoN7UrSbnOEt8edjt6ornvZegsmRc3yMM9V3FAmxXf/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhOXQ6+S;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D417160A2609
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D417160A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhOXQ6+S
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-720bbdbdbd2so535309eaf.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533927; x=1798138727; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=IhOXQ6+SlzJgY8xX/jL+j0fRAbtpCS/YSDMeMuT4n0LR9pZX4D2zhjSaNdfqlcVeEq
         27lyGDB2Cd7U6tb6LNYFqsE/5Hidu3YPLIQBGmfpzq9he6Nhzroxb/htMkNBYC/irCks
         7I8lmp1K2RuXOKclpyRoBe0m9J74L92uB8qPAcqhmcETZ+XPv7gREd9MQNTwIi3LiGtk
         W0am60RiRlr2AzvKWK7gI/Q3iQhbdoCS2qDzLxEffdAi+ipcL9flZ+UZz9TGpUsNjjGs
         xHjxL0de/FWEL4b3QtQ9jkOHtWNL6lgeretaEstU7NB6jLgiRVQUIunx7KwR8vz8J22k
         PF5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533927; x=1798138727;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=SoTSUSGC0u/cLOgGPsrH7X/HSoGRrwoxj1D73327XDnI/EB75b6hEmKbjI9GqxkprW
         kkb+GbBFD9k053lGJHPWn+2TYusPSmv3I5kBnLqX99Xmg9Jhr4sgT9+4iyFBmqw94q7K
         3N8nk8G7d7xJbpxaYH/QNIaxm+jJkMJtJOIRIsuVVfgPI8cum1MkWVde+MnGvPO69Hfw
         ckg6ZrlpVZVa97SY2bAY0SDrt2YOAS43YEAM0IN3c4K7nX62xPLOrlCBi1pHu/VMQbdM
         LRGBRzDnJF8/2KQGoOZ3aA988+g+V0lxbo5N45rm1l+qV37YOeYKACoQr9AD+u7E6bwi
         ifaA==
X-Forwarded-Encrypted: i=1; AL+hErHxlv3UFGMCk4mLDnrsjQZ2e1ZjRjlUni1YbaIijdAGODUJoiNMkBhjd7k1SpCuoLMtilIEMXw1KXSw@vger.kernel.org
X-Gm-Message-State: AB4q+uFrO8yF/KDoJfta1bQavB7lqmXLlXNaUTm0IycbTAfUTTE3Lcr1
	CsH9zWdPjWmIWkcqcp1QjhRuIKhkOUuY7UxH96qzoz8SWFw1YS9B4BI9
X-Gm-Gg: AZFdTZc7PpV2UqOevNRh5rq4e7gxWPoP9fj+q9eYdZk3ZgkT/57kVdSOWiaVuQ/omaK
	LtNbLKbyzqR1Q0ZoQkKdwJ03DPlg4M0KPYZMwUeKf3/nDeNfiFHlhA62NZKTOQwtPftPH31UJfG
	7Mn2HCKYQtiBLbQbrqXmGaqyUe50S+xpPZ9f/BW/CTIS3eyxywLT6COO3Ze/bxhhTgigYJ4Bu+t
	DvDyc+LIDXJENYKZsnV6MAxz3QUo4EzbPdqt/8GOUWOEZ0I2UqRcq/CYdIYHI2B74NOcDL3ZKKW
	a7cJTHwGRjr5i65MZmaXTRSGM6tf8IaoyZXdsTwoLSEr0sVea7Ez61rCBECIxwX9mhilSKguo0+
	AG9BVMAqCZnwgl1s49wb7qMiLpYqOIz5IUYnGC8PiO/3E4oaeR7eUEZGQpUIjlP2qhsXqdTGBac
	DYdrW6LzTCAuD6TqC+4sPwR++zbwiwmyIhch6N5f5uPCqRkGMeiQBG2IF6IUKcyUYLlimtiXQGQ
	jrv1PIkdeRExDaq/LtY6PzJcgX2k7uVhzTerx25YBWroxY/SWiZ2OzURqAFdktmMZUGiXgIHXL5
	QA/SLWqms/CJqMz1+DA0w1Emf+/z5CFgfygw8d6n4QFZCUK2eh7pq8teSBtO1e5oGZ9y5HEcCXz
	qCwRhuaLQuTxV4Tq1Q/2Xd0X9LBRNdTfd7Dx57EZjHuPW8YCtbzKPUqeB+PiBquA5rdYTYO0MdE
	AcNDb+ECSbrj7JyNYNP907Pc7VUlUnsPp5GjY8xxTKbwbbQeezRmh8vwH7AGHheSAaC7Dys7le2
	eA=
X-Received: by 2002:a05:6820:1523:b0:6dc:a915:335f with SMTP id 006d021491bc7-725dd2acfb5mr1983439eaf.88.1797533926860;
        Thu, 17 Dec 2026 10:58:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:37 -0700
Subject: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index f380cb0237a9..35555f3bd309 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0

