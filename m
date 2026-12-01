Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155824;
	b=QnjPbioe2QCQxUw51uC7fBchOClF6cCpCve2hXDP+N14kEBGNkAZc2pHWJUcFL5CSFLD
	 2P8n7VmD8PlCt6CBrjkIfuSiSwyhd8/0mwpSODA8Tik/yatz1IhxktJVu9sfd/LD6s5yi
	 6ed6XyHmydM83JU2qBtDbiZPwLnyQurKKw6SDagPzf7SSSObjYSiJRgIb1wmcrBcxxgX3
	 fMkYuI0HhBzficNpJaP6g4RMcbWj6AOe1xY9V+noEX9UvZ8Y4ltrvRM5fvIRbdvxb/GCZ
	 8ryAfWL7u0yuMbq65xTbGARRLlutLHJPK9U+FaKd+wTkp9p/xcOM9n/GHRMPBoHp94A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
	b=kevG84RTTPiNiVIC7FBlN0C7dasfe+OgdxbfumLDXEG37QFcSOhpCOfJh4hrq9cqr6zH
	 QqC/ycaFLkx8CcgHvQoEYV1KYKiomwe64YrNMNrFNvgElP5wW+Gh/ddkYEd2d+5NWmCTf
	 6SlpqAyX5zqJ2N1cywkNIYZp6EcA7b6rX8RCMxnLrgUMmHv/6rK/c3ENJzr0H1N4EXF5l
	 qnbQYKnJDB447IV8bQXGVb7jWvhRh3VKGMjum7BYNjjgabsKdrp4eJonm6McIckw8foKa
	 4aXYi2c6PapHvJE71DBYiTKazIUEYvLyJEgQOlNSvOBC1QLRAqNatfKWblbH/VpfuqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJkUG0ke;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71B6606A335
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 20:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71B6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJkUG0ke
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a574bffso986592366b.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155821; x=1796760621; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
        b=fJkUG0keON3y6pVcj+MCKNmMy9tkosGtXqZ+vaScx1ax4oCFt4kbqrAlQgjhY6W7qp
         il3kKRwBQwtxRV/QHSynIArAr2x0Rx9clcwCJX8uCpRE4PHFx4h7VKdD9X2uTuNa/i+/
         wJPG+rxEZMkptvExM33Bv2pG+kJTYukobg+CJo8AabgJWunraLgalnTkE0XgAEISXQlc
         zbI/QSAKD0yy1L2eVxGZQDesE8sPiG4hJWg9/1ktTz3lpB0IrIAZzkk/4vZLaaIuoIu2
         8s/wBFddz/It4ntEUVfKyY7kmK2bVeVo/0kRi7UGCqtcZG8taWOO54VvpgCyqd0rpzTf
         bTKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155821; x=1796760621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
        b=ayaiJBvzM4h620m4GNlxGtX62RU7VgFwHfzCTf4ctRYGqgRFii/ucningdmOZF98NP
         3ixtbEJt3dCtNLsQr2UvdB1YY2KT8Gzf2f4kG4Ie85HhMS+Q0hjI291OVaEV7aldvrvJ
         l2maTaaVoauNUwpn3Yh7+RnmhHFqyZcQ4vzLWBt1nU8xlPnjKMIUHTZUOfzIbpxZglNL
         IAYkkrBB4LS0ITdAhXhN6JAEKou+Eoxefwg+scERfOTf6PuV4iKDgZVoFvuMW5J+3z3w
         NNQk1pbo8m0f53lcVvKRt/75cVMe3DLbym0IjjBnElxVgk04ksJbPiLXYwzi3luvQbml
         jPhQ==
X-Gm-Message-State: APuU4Z/hFpKI0v9ZCKpZ99Uhkz7qXyNO34/sZ8WeFFre2w06ZRJUdxvz
	kpyxCUvHQrwvEtq7GWjtET8LVYkfew6pRBoNzBXdDiHdfY78UZGHvj2W
X-Gm-Gg: AZFdTZc8Yxit6Ox9XUEyun2uYMHtfPyXukRBHJ7rbBi71TCgzr4p0QCP5KqoyThSnUv
	wUodWFIwTEx4sJuQAU1ReU/nftpDryiCH+4nXmLikzARtK7l8bIRkP4+mz1A2B+wEelYy6X5xWM
	jn5FnKgFohgGeJNTDyr3RDLrlqg5nJMDJ6u93oS44q4J11Y2CFV3WAv+ux1RFG7L6vWTNrTJG8n
	IG21cc0ZACO1CwV8RCn39pyqa9qPQiVvN8HB6AE6G4XbTMJRJNSTB8/8+h6YdlNUIv2T86WK6CV
	a5Z9tRJIFCh6OdCDyNVJMJeKDwKV7jXeRTkM2UH3MVupPtpaSxuv2xjbh3rcmm51Cz9Ku2AAb3T
	wlOLvLA8eESoKHJgxwq82WScj48MoBhIhLh+8c8TS2CLN9qKNS25MBF5OrzFClIx5NLk+yU3RW7
	p/vOlc1qOQzG0ud7FltDtqB7Ras+xnzKJmfMNeiUCvbKdO5C1euG7CuED9V406lXze7P/3ihF8U
	y2sDDy5ugLXLBQGscabWXTM+c+YaH7VIAqCgu6FNtdPm2N7LtF+6C02PL0LU/zTwMM3tTJriqms
	krHTuBk38Zw4C96Wih4Ye0h3AL1M0doHWHk5Uu9Jm7UtyH3C2JpyD7TAxB7Zsp+E
X-Received: by 2002:a17:906:c10f:b0:c51:b21d:72f4 with SMTP id a640c23a62f3a-c51b21d76b4mr1872097266b.36.1796155821335;
        Tue, 01 Dec 2026 12:10:21 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:21 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:05 +0300
Subject: [PATCH v4 2/6] dt-bindings: serial: mediatek,uart: Add compatible
 for MT6895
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
Message-Id: <20261201-initial-mt6895-v4-2-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

Add a compatible string for the UART of the MediaTek MT6895 (Dimensity
8000/8100) SoC. It works with the existing driver through the
mediatek,mt6577-uart fallback.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 5bd8a8853ae0..a3969cfdea7e 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -35,6 +35,7 @@ properties:
               - mediatek,mt6795-uart
               - mediatek,mt6797-uart
               - mediatek,mt6893-uart
+              - mediatek,mt6895-uart
               - mediatek,mt7622-uart
               - mediatek,mt7623-uart
               - mediatek,mt7629-uart

-- 
2.56.0

