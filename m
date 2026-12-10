Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894639;
	b=Iw+Ju+5r3zUMHqpNyc7+aYHVQoQUwRlpKpLnucYfeOPmqH6xeNFl4wynTR4LFD4ne31C
	 cXvmKfq2ely1P4Tgz13wKA/Q9X6xjYQpkb/Tx5AXRTxjyx/oGAMdinI5c0aFd7Vu2rsxu
	 xLZwr3G6dZwwum1sxA5NsT8k9L5wi4n+mEX92Va+aEF5ha8ckhi53lq7sM73DxUVogZNI
	 y1MjbYr/AQu5Q1h6wZ2kx546jFBu5UIpsvbsXP/DgEeJzAy7rVfyJAHtMbw3qx+ZJs00T
	 J+EjACkR71o9pDP/XRrwZgNeCe8FWe8FhsSxIB0cUkdiBssCt1RmqXJ4MgPQZp6uZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=HA1Xr71R+PfUx9Eij/mQ6Vl/Mg2RqKMUDqWa6gr4iO/iNjyYDrupydEDFk81sf76ZHfu
	 omHszf6aAz3R61FHa5t6n6gDi4DTaiCZXvZ2XTZdMk50wQpmIjD2b9TXMju+z7Ta6oBoD
	 Fkl1zORHYt0rO9s8FEO0d43cy+Wdvurf6h2uQiU8rNks+xi9w1KzAW1Vh7ArPlogXr9ha
	 VCtWV97phJa0rcXqGqQIL/r7unIRcHWqYZBm9jwyCKe6US9qaoegeBm0g6bcMD9fotSSD
	 aWMn7M5Ig8t40iQpd3rvD///Tg/S55eq6uXgth8uh8tH/p4Rm2ElkZ9Rjnvz2Wi01fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JOYbRrk/";
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3136B606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3136B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOYbRrk/
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8451a619da7so290051a34.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 01:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894638; x=1797499438; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=JOYbRrk/wsutECfnge/vvmBn+T1pFXEo9aY3Ew4zSryIBgW7L1nAdsnwwZ+5lD70Sb
         ZtD6DwSV66v9lSKgnSwb/Xl1PYOJMMsSdT4ZUCmFcjgXrTSAfM+hvWAzu0jtilgkFfjb
         IEOFOLUJ9JqEdLnJOQ6VUBBdKcZjq+1z8YZgmnrHnE3MjlhvRb+qo037ymFKFNoFx/mh
         NIQKx6TEyySxgLq6CHJ+KVUaSxRiFwqvZbV7AWEu2JINHfYWw+8uzZEkkxbDzjLb0T5l
         H7uLQNK8ui7T3UB3Oj4DRmnses8ZkbgKK/EH8JSHekPY8MfhuyljtT7bekvOI5bZJ4TL
         j/3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894638; x=1797499438;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=w6KHvOZwVXL0JHlzC0Rv6RlNW3D/GzdnqMsJdlEzJl6sALnrwYH9tbIUvPQFOlS617
         tTQXHCi6v0duGi8XSUhr48l7jsnigm+UcV0TqvSp2le84axNNN3D49C373eb6IyBwH0n
         BOVohSUBqe2umaDTtnjNomK6XRDA6TG8qI455sQfUJoz2PYf1iyilRUYtm/r0+Opg6PQ
         4hr/Ld3QxS4LOHczfZlDltBig/fkllgF0Y+mEjYWT4vxBRsw8vTo6hrU2iMmSv1tASWi
         J69qajRqPOKibFGlZQmhMUkCnc9Hy5A0excm9Be77k2+9mbDHpbaAanDbW56C53TSUbb
         f+AA==
X-Forwarded-Encrypted: i=1; AL+hErGqwA4Q3+gWyUAQ/1GoZYDQcmx7vLUTiyhNcENHT5vIiJMZHag03PVP3YitM8agDHDc85v93fmIb1tm@vger.kernel.org
X-Gm-Message-State: APuU4Z+lygYfos60dI9tarOn06kIIXPyls5NT+2h2chbw7Ias16b/0Zj
	7vVgU5hW8iXN0LCiYUCM0qp7pEbEbvD/rVnad36sNzh6vwfxP/JUZWq0
X-Gm-Gg: AZFdTZeOdmpWMPuPZOinYUiMvPSM06QT91lP8ppdpy51wcUNC4vtf4hBJdsZD7oxmoQ
	y2EBe0s1pRSFD+6LhHnSywThRYfliqxAf0dQPFYJ8Nche6eVcwF/WlsH6mhJU7f6DODRRcCcxzW
	rmaBHtmLrhB0nOOez1LaR1HoYpOQ+DVLQGlWAVFScZat9EZla0ztlVdFdJ0YSdShiAtv2Ctwvbz
	jbn40E0WFhsvX4JuRqgCMGCbjkH35LKXNYUcWs5h6bschK8FeFZA6SOdfFrfKXR+4qxLFTQ0188
	ypJZcDj8AD1updK5QgXcyFXt37Z9hB+c+pfTxJ7rrizcu2/nYRqCZ3TyM1meGQ0Cwt0mPpwr4JT
	U+bl+wJ+yjsv4pBQ358J6PALFyXjQdWES5RiEHFKMy0IbZYhAIGLbbyURD2EuixIgoUIrRwQwR1
	XyBIF6VGZsmmVDIzvjvfj4hAn+xY8vVTPgJMMCr5D8Le27rLBohTOegF64uFakQAcyyR0SkLO54
	ub3IqiIhPhI/UBlgwnSFYRW4ABW/1cnN7IgR8KJQPlsiMwpUxemeGryeZlU87qKbz6xTIjXkcVR
	UcWCH/dbl/nLzyODxs38iU8qBKC2pdd8BuZSdOl2hMxIHKbI9sHVFjvGv6cArp/VMygY+BIgL2b
	rBZTwpPAbeZUJwt4J59mR6gjkMTlk5snD8KgEE1xcFyau0q6tK+A3+saeuG5zCGmxjqrjbZgZ4T
	jGilK4dDGq6iiSNfxifooKO4quVspqg7rPCXgCtSwfKbW2QQpe/9ii7q+6qDdVdPowWJuwI00/i
	ew=
X-Received: by 2002:a05:6830:a1d1:10b0:864:4153:c67a with SMTP id 46e09a7af769-8644153c8c3mr2526638a34.26.1796894638366;
        Thu, 10 Dec 2026 01:23:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:06 -0700
Subject: [PATCH v11 07/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-7-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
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
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

