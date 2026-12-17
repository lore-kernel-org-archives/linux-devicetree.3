Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533930;
	b=vJe2Ci6W7IHP29btO3KDooXMthzB21djfs6CO77o38cpCkIFhTGOS66Dpifl+JNjdhHz
	 BaPhjswwROljyWY95rzQ1SZzlwoRP2B6sQh9XnKxZNaa76x4FdxMwncT2fKHZgVg+GWhl
	 +6af1a6TkbJszRyDQ2hDW53pUYzHMudEKQAaF2FNd3SdpwYtl9CL4fnD62uOsBGhNkfDd
	 +PUxn/atnH8wOrcTCB05ifGWZUk7Vq5jWySjORTc4otRHlqtXvpebd3RJ9HszR5TlHhGR
	 P2u0ykV1fBdFwG9rYAUWunX+mPNBAvtnBUrcvewbK7h87JOLd/yYLUddJtJYFnCZvCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
	b=UPcvruyYQEiZ4tBh4oqH5bFSqxUSYsCZfFyu5fU4yBfrz9M/8YdOvPtcnm8KKJTp3iB/
	 2dkPr0KXgJUDCI57Cr1/zVw8w1scjA73S++JrFoN1ty1+tiGXLIdnn/diWVoCkgZBTizX
	 lUpnhmjutGLOok8wgQ7qSnJVmA5rBkrRDSwh69FUpWa/yJdex7qy7/whjgU7uhUfAP6Tn
	 9T/oNewiV5Cm3siyoclY9U5PZl3o97RZHURFXyIElkpP3n8pFQhIhjqvRN1hjG4SPNW3J
	 fwMdmVKuAp0fOG5MvI3VIxGRT6pPy71of7KO95ewhEd+KhgaDJzSy/pMybjJrEZ5p6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umE+PdG7;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89AB60A2626
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89AB60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umE+PdG7
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8654b652497so667239a34.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533929; x=1798138729; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=umE+PdG70mBnu3vea6twSIvhLIkNM8xjscI7qCa+V/dKAaXBOLI6QUV33oD8jSsCOX
         D3oACvjSG6T/Zdt++2xZ1Db+z6nv92bB3mF/e0gY4F1qYAn3OO1PaKJete5LwhLfJ7Nl
         4TXNol16WRhROfq42OLCT892TT/uXGbQ4WcQuUBYAF853jdOMJ5WcvOZTNNQ2ZCMrfBd
         TbGhhwoTP3nh3lo6/O0XphCRJkFbabtnGwwmVI8N1l7i5bUa5EtmXHXY1ApfD8Wlsoz/
         cBsHK4WC+N4x9Tb9pclCS7hH0pMwjoz1mc/D5mK5/dffecLpX8dqGWf+aN5P3kzCMlYD
         et4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533929; x=1798138729;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=xgStUX6dBFFEexYIXtAB3N+Vf+ElKArdopABBJTcxqiAe1tXDsoQByucBCDozAPg0Z
         TZSdxouGyU6LSzN55tUV17a2XfNZTvFAPRvuXulLPDtN+MDOsoy00PHl3T/G4B89DVPR
         elgzdfyIYDR3O+ijQVVrJJ3BMbic78tT6YFiqi3ekVTV05bE93GgNMNwG3TUieltEc8Y
         SLdfX4Zi9RXgfJTeuX3raXKMw0iuPWyQSgZfYMt7oZj4K3sCs5IzzGLelZBYuq9vPV8w
         9bmll9RB7iCaXc1w80PsZb/g5e5IzRSjfJRaswhtX30QeTKyreQRwTCGICP6C0aDT+3p
         syKg==
X-Forwarded-Encrypted: i=1; AL+hErELwsBaSgkM3YnOi/kgyUszEpvJlZz4RnO4nma3jamPXtuOmtrawxuxUiY25hgPVdDEqruJIdWB9RCa@vger.kernel.org
X-Gm-Message-State: AB4q+uGWqGyC27VRbBLqG7RuH6Vz1vd46yB8KXRFTh39ldTmg2L0QtP1
	1kWtK812JRs34h24wh1jR9hX0shL4dVQugsuuyW5zi0wY1j79AwgZtfO
X-Gm-Gg: AZFdTZd40FHV0geuYVXxyrNN0TE3kxsfD8FlAlH8HWt2KWhbewFsHWmhvsAXX4xHAKj
	1AhA9IHqDfk0Ytp4jwIhM7HgrTW3yz0Afflm1UJ79re1fWDUc2C2pQWfgdsIPGHrHAHcKi/W6cm
	P+9Cz6oKh9V+vc1T/35jU7xcmiqfqGpzvqSxycUxs4p+k4OBcA7clIZPFRSfmUPPCmwg9W6LZhQ
	OITxqAweIhN/a5ksgXn0tbvvxUvY50NM5rF0k6tmjf4lDBxvGz+jhkqT0qP7NP34G6hrVaoe+kP
	MGIqEWEYxk2EECXWhSdyZsW+E/l30Dj/G5ozfGl0KY+algX+5fribYoG6M0EhHKcAiry4KpWk9Z
	vBVrZSCmlPGIJ5wEiTgf4gANLUCjfNs2zyKcvUy2YSArLj9UMUMKA66x2mii23shfdohtw9HHf/
	EgO4R23+qtfyqQmkw5o/biAd531+glukLjbB1eq0h34RR4t/kCBhSapmTOBFZ+s13UbuP6NeQVI
	J8cx9BqFp755C6t2p6ekKcWTqCI/LVu6vqQc3iM+reJjvefsTgyQbMYwHMxw19LPvAfRQKb5mel
	LcrPojjn3boUNz75/Wc36ulO/FmhAc58asWg1WaOk73fYsoB7jm6cRw4tgg45S6h+8YSDDQaSe7
	nfrUyWezVXhY+zx13yx2WXfTvVbEi5g6YSUnlqY1GibaT3SX8TO9ky+UhbI0BTol6EC34VCjtvC
	vE5WindaPeVga7CBmn+Go8CIdJKQuh/fcGWX/hxYU2XMmOf5HHQNBEvjMQ/3JM/o3zc8VCLhZ5I
	RU=
X-Received: by 2002:a05:6830:b14:b0:864:4a00:97ba with SMTP id 46e09a7af769-866303d5d5bmr2193017a34.2.1797533929004;
        Thu, 17 Dec 2026 10:58:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:39 -0700
Subject: [PATCH v15 08/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-8-61903c94db4a@gmail.com>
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

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 35555f3bd309..7ba89b02fcf5 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0

