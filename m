Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019552;
	b=xre6BJJQhtvg47h0CH0MtvmHclyn2vSfJ7IpSdaL2KI7tpX8N/4tIHeRKwpTDYzCn3Hv
	 Oe6r9bYdI5Yx6qOkWo07EJu3V66RKHxNyU4xifqb40HwGcZDnhOOVo7gtnIXqQcvhoMuV
	 +nmDmfPzrT53syoUoejZ1Ih5T3x6ZSR1LbAWaLHwx+oOlMpn+z3+ssJmS0oDtgEPgbYJv
	 /j8VX/Bj3S9hhUgOgZncn43bxvxhO2PIBheWMszcryxwB0ts/2jPNpHMBU3k/LZx9adu5
	 a8ic5zw8EfZN2bokDqUyDiXMgNLVNUVxNeyxHcPoGVGPZZ5V+Vpd0yd5TD5FwQPXoLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L58DRToP1KR5YOZq6KCs/JPIDfkwMp9rr+0aYMp3MlY=;
	b=qky7RvuF0vn74mPc0V8IdoAoFCz2Nq/t2JVLy5fT5S4E45IRV+OK3isHCqB+gJDfmN6R
	 7IKZWgDjwc/+qdRdJg+PmavsETimirBPh3/AU6r3w+kS1ET+w8db5Kbj39qjprWxyXXz2
	 JW8MM5ke2pZcYhi59mTND5ogEqGB+jFLvgr827kCnBTvIXuyPOL+MvokW3okpAGb6ymjY
	 VdS1rRJUpWWhyWp+cmOEKfJ3OxiKqnqj1vbzHQdPMi7j46JyQs4WV+Nkh1O71p0GQU0iQ
	 qmZChYA9lMbr0sFyq2WszRBRHNLVVm7iNR4mlWMOwZX0Um26RKHkKysR6F42tFNF3oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3Ri2+rJ;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22817606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22817606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3Ri2+rJ
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b3b4944a0eso7200099c88.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 22:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019551; x=1796624351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L58DRToP1KR5YOZq6KCs/JPIDfkwMp9rr+0aYMp3MlY=;
        b=t3Ri2+rJ1ROmPk/42+aJaCHvPP0iY9k+QN74afeLBBYVeSQ0HiYcWRZm3ooZS0J+D+
         MLE96y+e6+QqdUBgErqp3SqtC88VUu7cMogJ8OTYYbudAt/AHcBAHGvBrHkbAyZCNeMV
         PJbnJeXEi4N5S7op8v4uJbpqM20//4t37dGxqGirQ0Pgysa+2SzvIgBmOeYDx0rH4MYo
         +O3W08DMawHO6fUdE0POa+/wBgPQKfawg/0JG/wgNRNa4a/h/64kAp7AamT3NSTTQh5+
         e33VWlUsu6ykK9FtiKKANFjKBKzxFBLZqSpkUHwifL4T9VlU2Coam04c1hVMFw+na+5e
         pA7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019551; x=1796624351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L58DRToP1KR5YOZq6KCs/JPIDfkwMp9rr+0aYMp3MlY=;
        b=dSrW37W1m4rBFjhsV62ZBDiaXaLWSVILzwrzSQ0ax2ec+rNVpoHRYMSLetYbDP+Ys3
         s1h23PeszN71HZ+R6DvBwY7RNilDvvulnbO0kEcueFOqjqai3K07px79KH3gHGxJusbI
         +nQ3pXTWm2HdFGjzjJUsq8Vlp0JAOO2iCPOZzWx0wDFJ7CpEK6jk85nzuzuW2lGU/KG5
         ztShkV5cjvOGM7CHFTwZdi6XlLKO0nTUj++LvgoXlPNYfpcWhA0zAWFrwX0nufrQidyF
         uw0xebn6l9dVwV1gCVJNYXhNtg4kDw5hXTVPKlHMg1rve9NSiDFBiWbu5JErlIa/fssa
         wMoA==
X-Forwarded-Encrypted: i=1; AL+hErHAV+Qz+IiLkwzgWpQwb23Yt10qc2IuLTq9AbDc6daC9WTxsz4awRfwKDm617voFJnHZSVoN2Va+5ov@vger.kernel.org
X-Gm-Message-State: APuU4Z/XI/ORApUva5EyqFqG+6hCr2x3w8tDkfXApcn1afIKYpN8ShaO
	M4eH2pyD0dPhJSXDusgT6ig2g0BSOyCvTwUxc6J5bmNGt+SOD95harIw
X-Gm-Gg: AZFdTZcHHmW1wngrwW4QNegWAcrq6wJZ56wPQrt77M8ADNQk4/TpvFERYEZQuxOZ4Up
	cdaCtG0J70w+77nbKD7xp1t2dDwQYd3AYT3EusfguWblF5jkwR42tfew+EjIjOto5UD7iSknJAB
	zZY3mIEZK1VgmUNh6qV1opVVvD7ZELZnSZoLghQUQCWV/g6kQ42didrUgvTFtKQmfD7v8d1MB3D
	Y1IHVYWg3RagujLvlGsmLJ2oLzaZhADHpgXTqPlrDYKVO/yigmyilmf02j/6OtZoUTpVnFUeCRs
	x7p4Dt6VwRU+SejCXwU78JkNZBHbmra+0sewNPzYWJq0VpVq3aY1pH2/QG1IrCLgursKYcAT8pe
	zAzZ6N/xSnvuJdaBquxP9oShJWuD7yInrPK1daTJEdMbcN9Hco7xg5xS6mdAdWkfqSAWMURdOe8
	8V8n0W7j3sfjYCZADRd8vwVYBOm+7+PNCfusCv6z4uN2e1sWreCXIdmQ576fmXreu+V1tmGh0ci
	EXGWpfuxNnqbHI0AmdYHOT6houNWW2orbXI0Rk0VfFvAXl0C4x3L2wQnh7M40esH6uFBt7rWehu
	HdKWkqEaG8dQcStp6aPo4/5GcSrEuP31dIBEY1fOlp6K
X-Received: by 2002:a05:7022:45a7:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5568c7032mr45651161c88.20.1796019551049;
        Sun, 29 Nov 2026 22:19:11 -0800 (PST)
Received: from localhost.localdomain ([183.82.31.95])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm122120784c88.9.2026.11.29.22.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:19:10 -0800 (PST)
From: dineshkumarv85@gmail.com
To: Frank.Li@nxp.com,
	robh@kernel.org,
	krzk@kernel.org,
	conor.dooley@microchip.com,
	s.hauer@pengutronix.de
Cc: daniel.baluta@nxp.com,
	imx@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Dinesh kumar v <dineshkumarv85@gmail.com>
Subject: [PATCH v6 2/3] dt-bindings: arm: fsl: Add ADLINK LEC-iMX95
Date: Mon, 30 Nov 2026 11:48:19 +0530
Message-Id: <20261130061820.66437-3-dineshkumarv85@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130061820.66437-1-dineshkumarv85@gmail.com>
References: <20261130061820.66437-1-dineshkumarv85@gmail.com>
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

From: Dinesh kumar v <dineshkumarv85@gmail.com>

Document the ADLINK LEC-iMX95 SMARC 2.1 computer-on-module
based on the NXP i.MX95 application processor.

The LEC-iMX95 module is mounted on the ADLINK I-Pi SMARC Plus
carrier board. The compatible string "adlink,lec-imx95-ipi-smarc"
identifies this module and carrier board combination, while
"adlink,lec-imx95" identifies the module itself.

Signed-off-by: Dinesh kumar v <dineshkumarv85@gmail.com>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index cb99fb74805b..9d3464da4dd3 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1577,6 +1577,12 @@ properties:
               - fsl,imx952-frdm           # i.MX952 FRDM Board
           - const: fsl,imx952
 
+      - description: ADLINK LEC-iMX95 SMARC module on I-Pi SMARC Plus carrier board
+        items:
+          - const: adlink,lec-imx95-ipi-smarc # LEC-iMX95 module on I-Pi SMARC Plus
+          - const: adlink,lec-imx95           # LEC-iMX95 SMARC module
+          - const: fsl,imx95
+
       - description: PHYTEC i.MX 95 FPSC based Boards
         items:
           - enum:
-- 
2.25.1

