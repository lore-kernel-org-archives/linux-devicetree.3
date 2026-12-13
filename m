Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189474;
	b=jYvXciovdfev4PwGy6t10mnu0Hl3E9/EpoEUX2ofqOAiiSMJX1JdLM0loFMYgdcF7Vxo
	 gl71Atr7AIZhVDJqvV5Yeo2rPM2U7js1+BEBvHNlzS/Qzs5dZmG77+HlVBu+ZFDYKZMjP
	 q5/miMEbV76saViivWql5M0I34BP5o7RBWe0g4ka3EUpEJy7TDPCp1MUDQje7BuiYNj2y
	 sxX8vnCF7arFZ6IICz6M3C2ekHuHJxFn2nhUbLvKwLsuy/5Z/UcG9hESoeSFEieP5Gqi3
	 b7+Od/9lNG1Qk8+RPRubEao4GFjObeN85qaFwGwP9K6L9icDh5RhtiTa1oyi7gGL2sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=7SX2aTY8JYrG8xLBotg9MbuRVdWgI5/gmOg+v2eXOcI=;
	b=dcMvqLHrgOT9VWsHUHJhgXNNjyCOe5mzFdCyrIGxC06ESUHKRyrkEt7IakqnIOZ7BNqz
	 IvuPSbSCeadBKVaay1CQ6GdzrmGP+lSGYxP0fwCRQEA92n4KiCU+e0jiWBdQWSTgvZGQG
	 FNvoF4bPv5Umps83/A9tCU6gjCILy0+mVXydqUoHoYor1+nb7rS839gG60fhj31G6Wvju
	 ZbnS2xIa6mrhVoI+8HB0+b4reNQBUhEuKFU5tV9c/y6H5mas9i+dWsrSnrQKqGk4csnTQ
	 z0LNZJgmHlX/HgkevEmIFgfQcF5vaWEfwob2uDwUQKZ7O7l1TTXeMLQESuAuYtvO2AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3K7mOBD;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2438606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 19:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2438606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3K7mOBD
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386d822a548so208987eec.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189473; x=1797794273; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7SX2aTY8JYrG8xLBotg9MbuRVdWgI5/gmOg+v2eXOcI=;
        b=d3K7mOBDRi8RcqwOP9prR5S9mYpBR09SnZ77NCIDUaXdKrfS6uLAP3b4bAFSaO50FO
         Cxx+C5WWJeazlnEoRMrZ+x0BXf+OaCyIxnWgkAkTfPh04bEk1soBPGOuFFPYlUdLLoVc
         HjvExVqezbdf3+Ce5b3uzNXUpiqAyvqcM2cljWh8UVrDNQaGCHvbhl1jWQ8vIbf02otZ
         JCozvNtcOXCbcCQ3OqPY5N6bzjS82FctvfpWaRv9uznKrslUTUolgU1eC1jFgED6yNUa
         egYc+MdEu0SFOc28QWo2wuSx7dRgrCROUE5LraLsW61tyqcQdm+tAi8Dr+AAkosiWbvw
         wBgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189473; x=1797794273;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7SX2aTY8JYrG8xLBotg9MbuRVdWgI5/gmOg+v2eXOcI=;
        b=xA5EJdIMI0AwbnlMqJ3g9YVXC5xjH78fJ8jlyhZJMRVu+eHdxqqAw7EpE5jfY/K/4U
         GfweTBIc/06B69AE9fX7NjeHBe62jCUzO40t7aD8qYv+RphqXoNQkNXOlftsTA8a/ShN
         B9kYm6KHftp+5MQwUGnTRjzcwNh07vlEAfMbt+K3x/M8ObmhGtHi6klrvU1J2wIGArhE
         auNfKddOFAn6z3/K3liw+4V79rG9G1+PcnVT39U9zXbi3Wc3ibp0DamJeYSskRDMwOhr
         68nqwQa4pq52skezNsMNdz61HPk63drtCHSixoGFhAZHaUaZskLZN2WWKqhsgV/4EtvL
         w0Og==
X-Gm-Message-State: AB4q+uHUcJRiEpeNNItiqLYBfvVUAjOFLKznd0HXowi+PoJCsoHI86JZ
	/5fnj3Q0ZIiC7eP8gajxBjOfIVTgd3Jbz07zg8n9r6/9fbB3WQm03O0k
X-Gm-Gg: AZFdTZdioQHDNHnLY3p28kY1GdMx4r66+FaoFSIi3wvn0F17NBMONF6Ps+S6qmqBOBo
	lWX8bbedf/fwewITMIqlW6nGODZjNG+0q6W+fWvi2Jaen9rtQ6II8bi/3gO9+Pi3gOVOEGrEdNr
	0drZEIk+dVlZtIVr49Es8R8fF41tc0OKY717lu7rUezuKZCn/8uykYTtJZWPSGUzx8vqiKvPsVg
	Y6auSbgB9ONJ067X+CbbZbg8mMCIBMHq8gpeAHGQ8SXHJ7JgtngvKWH1iByIpJuPMa280G15N0E
	VabFs3KRFE3qNjZ/KaxQt+npsMnxblzxnBcQZOKTmEPIZHk3VjewJV0rytO1sqHwMaAYKYW8LuH
	a0KNTO5HozYW7mrBhvRe6iAn8nYuVBu5d01mBIy+lh4InQdLBDCMYSxtD7Bnv5hIW/xGauXbAa7
	JMo0w1szN/ZSZoGXABKRm64q+MZTdgdrvBTs+2zPh/iZYjWqqkJCCsL6Oq5uyPes42esyxdpY4n
	278P7zMDFMgW/as2tmJPaP+ivCWZ5neeX9ist0KHS4VRGEftuPSCTFYtZFY+L4oHEaASWJIk0sO
	rQ+yLm054i599K+DiLWY1XCMwaydryDWhep9CoF3Kw==
X-Received: by 2002:a05:693c:8210:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-389f483b28fmr8444949eec.2.1797189473004;
        Sun, 13 Dec 2026 11:17:53 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:52 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:48 +0530
Subject: [PATCH v3 7/9] ARM: dts: ti: omap: am335x: add board compatibles
 for nano and pdu001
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
Message-Id: <20261214-ti-omap-dts-fix-v3-7-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=1387;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=jW7sr5jj3bhRcZ4V1MpuvV9adrhmBatk5n3S4PSQJ8A=;
 b=JI3gABtxgPcTrzyYhMsaxkcgkWe26+e2jRrUysFvtIGPkIoJLqel1jZuM8ulthLTd0g3AL07S
 SOqEOPeO9cOACuGTHOAot5WPiVMGIq2LcoHG7VTkAZiYIASxn/Qxa3J
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

am335x-nano.dts (Newflow NanoBone) and am335x-pdu001.dts (EETS PDU001)
only list the SoC compatible "ti,am33xx", so the root compatible does
not identify the board. Add board specific "newflow,am335x-nanobone" for
the Newflow NanoBone and "eets,pdu001" for the EETS PDU001 keeping
"ti,am33xx" fallback.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/am335x-nano.dts   | 2 +-
 arch/arm/boot/dts/ti/omap/am335x-pdu001.dts | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/ti/omap/am335x-nano.dts b/arch/arm/boot/dts/ti/omap/am335x-nano.dts
index d51cdd6e1ab40..40e60e0abaa87 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-nano.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-nano.dts
@@ -8,7 +8,7 @@
 
 / {
 	model = "Newflow AM335x NanoBone";
-	compatible = "ti,am33xx";
+	compatible = "newflow,am335x-nanobone", "ti,am33xx";
 
 	cpus {
 		cpu@0 {
diff --git a/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts b/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
index 9f611debc2090..c36e1b7922c9c 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
@@ -18,7 +18,7 @@
 
 / {
 	model = "EETS,PDU001";
-	compatible = "ti,am33xx";
+	compatible = "eets,pdu001", "ti,am33xx";
 
 	chosen {
 		stdout-path = "serial3:115200n8";

-- 
2.56.1

