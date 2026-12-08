Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749197;
	b=uAP4JUpcIUHChAuKqWzCbHt9olNRu532icqRiGNAq1WDk8QPHxg9VyD+drF6oPeX7qKt
	 7lIxD+FdrzEgEwOG2Y29lKURjkxJ/bNPx7ZivC+/Jkz9BhCfqh+R/WkXbNGa42ayYPNRQ
	 L/Q5VgAdrph9XVi8L0cIfBQ7e0j9KAsvKT+Gafb0yYgCvFoHw409TNWSQCLihzS/EJMbh
	 Aj+HXT8SoAXB+YtgluZLv9CPn1Rl82xSzszWTEVUiTNkvgaQWR2OfyPal92iPSl9sBKKb
	 oc+JQ3wQBkQ972yqoHJoadp5dBAMc+Fuz9+AR1Sz9SnZm25KjAZvlz3pPZ9LqhX7zkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
	b=GPyswIm9FG74i5+1rTQwawyQhF/tlEKvdCb8uLJkJzgUCCVopOKPS8nqe0smeIIGJ1jU
	 jtjvYecAK+VgLOO5BPPo33to/d4uJ7TkvaxtXcDWpx4QugJ/KwMD/wNj2Yq3aM4wMsKVA
	 z0UUtvBSm+1STV066esDzBrOWsLTJ5E0kjZ7QnWLhSyavcRJugC2ObFGnWycejfn39fml
	 Ly75lr1N2f9vNXR86H6SsslQ6BiagMp9X3mrSl794D2zhh7oUVvzz8zeA2hqUWUK7D99g
	 tSJLKKVstKC8LWGKOgCPa0BZXmvdSV1NxU+39eBCqMRD6e8WyRv/5QWW0LSCg+stEBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g32N9WE+;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BED606A686
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 16:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0BED606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g32N9WE+
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38190551625so6601729eec.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 08:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749196; x=1797353996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=g32N9WE+7qvmQD+Qa7f48zqHo7pTBjmtN+f6FG03e1Y1+yp4VjoIoLVId71LkVKDXf
         N9U0AMFUSeL+4Hj8Mx8GIMWJHPMarcTdJBRNiUwDhNNtSKYGKpPolqhrcm4r9f8OGCAo
         FLJJMq385vXjzn3GluCavpd79K/ozpBj8tNAmS2W/yUZpuFdbRCosSq+js23WvvN1vdx
         a2U0rzkW2OxCVCot86hWtfVAAqLZ6yHYNYTBLnHdvCwC9NVJS5mneWI/TXSKVfspEVmX
         9EgftX+7KiyuQIpuP49TmKGAxcm6/nWJfkqtvP3oT1+1vyhR3FzujwutP1xlXzYi/RmV
         ggBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749196; x=1797353996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=D3XT5uH2alVYaM8BFqCIwUCu+5DwL+hMjR8wIRePtrzQxBC9ac3pPaNBqz+FH6as/y
         pLBb0VNZYpfrefP2D9hbuJp5xApihW3PsN3PJjC7PDl3NjycmfKNWmchs62S2WcSCEX+
         u8JNDwn7coG6MebbSXXiZv762r38XDrgA2N8nQcfiGbJqNeqgI5iv4+s12muaQtLg57D
         GlGWx8O6fregcRVC1CxVfy6r7lLLt0+nIPZQO4iV7iMaxyGkGdRrJqcMS984/KLPfsOB
         2ucYZCK5ojBjjdq6apFLi8KkinYZbOLAVy7to3aWuSQZREuvuri+GT4Hze+sTvGR0vLP
         pycA==
X-Forwarded-Encrypted: i=1; AL+hErEVCOggsP8MiWGbi7Jpb7u5JnrXyFJOo2qG3ZTe5DuJXJKWsdVDuJJ4L2eX5GLOZ/25k7q0fCxHDXIN@vger.kernel.org
X-Gm-Message-State: AB4q+uFfjd6I3SPaZ3RJBHCkI9kcEVvxT+xjOBoCwzUi75KTYmWHkzXp
	L56NrRJYsdsqxnQHLX42kgZJt8scnQvLZQQRumeUANKg8fVrIS5ml2mG
X-Gm-Gg: AZFdTZfTyp/vcbX0RiTAEi1MJOHFhZSGbjPPMcVNRia+CwHpZ7t/3+/Lal6oGIoXZX8
	7/UkH8Z6U+G4ZHwBViaGqtRCqMUTnTEkYJVoAtYI+6ElTAfvfHbeSt5uIvjedW6ePG6VXeaZCC3
	P0LrkJ0rpzYvygEZ6j5q8wtSsT/C+Ub8y3Mel7cSWhTx5pKFvRM4Of+c2PWy6UfLY052dzdTsrC
	Ymu9hCf43Gk08x656QuNaqF7uIqA/yz8xbdgIY4eRUKmOG8tPOhFVKPOLVjDG3n0Bw1G8D3+dWX
	HkKwruJoGd7T3T9VH9ibwP65gkucLEpb13pfxJ5ijY7BXNh+sDZCBWCikTUBHsvc2FBO7CV0BwB
	zan7RdMkrTMYcx7DL99eHP9feLfjqAMZjZXbCVFLPKjGIYBG1sRAaijDxb+CEEiI1OWLmmRpGIe
	X98z0lK0aL2UqdDVb3JCmEiRauo7yA7bpbsAfiBDGZaSSK4SJ2Wlq7qseyF1N39rdx7Ztn9cGKZ
	pao7PVpE0xJjdSoYAm4BpX4sBrI2+4fRT3TIFh5Alu/JOIEtzryZuYJvr7ul7uuzsAU5/qxXD/c
	xOexgNeaoAxqjYBHFnaPlAv7ve4VA/GUMU/QRzliSbHv4MndUW+y75P7S6PHI5CNLFe2SG5P/bk
	=
X-Received: by 2002:a05:7300:e9d9:10b0:386:b54a:7f6e with SMTP id 5a478bee46e88-389bc5627dcmr83096eec.6.1796749195872;
        Tue, 08 Dec 2026 08:59:55 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:55 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 3/4] dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
Date: Tue,  8 Dec 2026 16:59:47 +0000
Message-ID: <20261208165948.1280063-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208165948.1280063-1-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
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

From: Simon Glass <sjg@chromium.org>

Add the compatible for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2 and a 128MB SPI NAND.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
(no changes since v3)

Changes in v3:
- Place the entry with the other Luckfox boards, in alphabetical order

 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b16..2f7217051 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -852,6 +852,11 @@ properties:
           - const: luckfox,core3576
           - const: rockchip,rk3576
 
+      - description: Luckfox Pico Mini B
+        items:
+          - const: luckfox,pico-mini-b
+          - const: rockchip,rv1103
+
       - description: Lunzn FastRhino R66S / R68S
         items:
           - enum:
-- 
2.56.1

