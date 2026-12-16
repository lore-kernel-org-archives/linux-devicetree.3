Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391758;
	b=YDuL+cHRavnGUAPTP+Gn/Zk6Jn06Ijiob8dnMIDnIy6VX2CJmBPFQSFZLjv6l+QXpucu
	 A8yg2zL/xRaPUWuTe+nlpWyZW91s5bGWiHorpu/2uuDNg7tpkRdnUAI/OZfRR+xGEth1p
	 88+tomwsXQvqJCE8nYQD96fD+9XFUndwFe561NcqUClCLjpu4XfQU+PlwLlPk8Lujd6VZ
	 3njXriAvhNnmrL7HY2UlP7TYhFyfRStp1fDtu3GGFnnJpophmJ5Yzg+ZmOnM4jBdd/oAq
	 5o6XB1hVrYt8NhxHL3229t1jHxUSoNJb8DlynZhJvIZsQ/P7IeRi01vBE6FLA0fyo5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
	b=WGT3wAuPOj986TZQKWSNkg73gGuXwA3uiYPYJdR+QGJlE7avJgOBmBnaUXaLOtYmBaDT
	 ytB5eTyv4a2W4aGlqACjaZiqDzZlqtyC/WvHb7LVjW3TVgY/HappLv4CNuQsXcC997Tr2
	 V8kkpworhuXfZQ/WAqsxDYZt/KefNiG9EkHRqlB6lWzXKytxTMAGmnE2oCakma6YSlB0V
	 FKgeHPUDFyccaSXGf84AcHe0XOuyr8C7PgUxtQvvz+6Z1ZmS3G950ziyFGbcbjI4Ph8Pf
	 joZQHAsKiueAzA//4Y8qz2ajkdXgmdK43D9S54qBRiI/Cd4InSfswf0DNm+x0QnrJ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVh2xXED;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604B960A2609
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 604B960A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVh2xXED
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-70bf1671c21so949563eaf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391757; x=1797996557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=RVh2xXEDZs7Z/cYiDUsCudSoRWRvN6IwL8ToPhZtnG+hYezgamUJFcFRVo9zgJlE4z
         G3b1rrGzs+RgdDpScaYc4S1CR+9tvW9oXYQdiUDO5caWCElsW5rL6iCHIV+3EDme5SsE
         Jyl7IcrKcgi424xHoXPSR8dxwIm282jv6bU6izgpYUEaKoK26NEjjBhnKDo5MFxO/Hor
         t0dUW5HTLg/HoSEnex+YB03XSJ8sTo88Jcg/xj6t8i2Q0kybx6IrdVrMHeRiKhgqlmxj
         /3HqfoVDmmMhAz2zMDxxkEQrmXoL8DulD5IGS7FTHUgYYEiu8QsUbpwhOErSk7UqBvXF
         7Y/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391757; x=1797996557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=pGQGD+Gg6rT2jH2t+wuiTm9XeiTMHYVEma1SHLYcr38NPAgJT20GmaXTMTiQ6yAH3N
         2Hm0zdOl95ohrYKF5OpuF7kV21b76+YK9UheOzZxAkKE7RasPIB5o269rAkXKr0U5kRu
         biEIc9k7qgN8oPs6ow3Ixc9+i37iV6ZrA2ykB3kRvumTUaVa0vr9+UNsVlCFcWegF13p
         08YvmaOmzn8c5v7vHvXDKoEbo78ObYR0mV6sbUs7nToHZ+v+dct88awEZTPFftR6vat9
         n0W/5vMvC8elyO2l3DeBFw4MFht5fJuDTrcQAgnPv/mHUOW0Uw/Cz4Q76wCRQKBCkEcp
         BaDQ==
X-Forwarded-Encrypted: i=1; AL+hErFxifCiArZexHG2omUNpAFR0DxhJB52HWDeJXWQ+YwlgquPYSJhCtRbko2dZZ3e5BfcXNuRtXyIzVvK@vger.kernel.org
X-Gm-Message-State: AB4q+uFYeO6GLgi8TiO1rEn33mTav+Lu+54WYsv03OqjpgC+S+l5yS9I
	Utw8TQK73Z21vXwWFQxs3v/kNAp1p5Wi3zMDAL6ZZ8wx4DTh965k6j80ARY8rrR37xo=
X-Gm-Gg: AZFdTZc6k2N2+3NcqQ/mFsYR56UAKGoMfvLDrxtMe5uiBQxd6Y2UXUYB//UAF8Cd7x/
	NmbwNqF2yWv7vhJp/ko6SERaudKiuqtR9GqxQRGK7w4kSlIIkxDj9jq48RGpkGa82vw+ge+KoYZ
	u9UbdXRc9iV2eP76hQqVDu+DkhQrMGEEtSz2wH0ZAxQM5prQSPyJkvLYycctDrdzdGEVqi1j1Vv
	ZsvLA8EI1VCDa2vBRs+S37mbf7DvtqYMpIAvPwbcwy2zebnNXKVx3ZBkuAcbwyyLSCnjJL0CzcX
	nK6FXt4tc8ehMefx0L0rDiZwuudbRrC+ueugGETts4xrCsmwth2N1taXWhM0qUTs9TolMkdqAjj
	KilRAdNQXlQsgcCfopa4H9+SkWKRDWo+oo+1WVBIb5GyvhPi0u43fu8PlmESOAz04MnGq7hvW74
	QFy/r0RaDt5XfoyF4Ps72Cp0bifSidc5oP/fk9i8q5srfH33KO6gQ+rRbjsdAuaQ7XNNhN1WmeF
	mE2RQwDiZjhwv3/oLkpsH5dq+2ZltQKd3Pm6sCRM6ULJjmdallrk3rwkVU6TNWSQizuJh9CMywU
	A0lTbgrznMHX8Lr07Z2ygK6UiaOb0ScbaTGrz3+4r34rviFmkOGJsrTC+pOYbLDQQvt05aL1zHb
	BgL36IzH9fBVHRg6jKmYw+UGsB0Pi+Lf31bMnmRVl53zB33TapiArFcw4+vEDscN89iXf+tmGSO
	Lze3xfd2T+mzzXWWlLgiGRlYNNFozySbWjitaGx4VQ1O5gTjl/cL7FRHh2VDNsFhvwVki/jKiBR
	bQ=
X-Received: by 2002:a05:6820:810c:b0:71c:3bb2:2690 with SMTP id 006d021491bc7-71f6ebc2ad0mr1034801eaf.90.1797391757346;
        Tue, 15 Dec 2026 19:29:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:06 -0700
Subject: [PATCH v14 09/13] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-9-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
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

