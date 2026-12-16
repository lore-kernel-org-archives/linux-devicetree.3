Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391761;
	b=bf5q04F2lRPnYZ2UIjzYlHzD2DnrdASfOL5qCcoCYNPuSg0QKISqjxmAvFafol9oQz88
	 aIC72a0mt8mqA/S42BDyeqlwiKXV5AMDj8BVoJGTR+pWoGCmXAR032KE2+H9sYp7HRLaq
	 GZ8LfZ+hzv/eVIGRFo2KR6lnp1L+G9pPDFTorYXsKy3ZGkJx7RBJ10Y9UcSLZ/dd6RYxU
	 GsbrpTJM5A4Ro3QL3SVYMwJsZ+vh3A3c8dvZfcPlor9gXOrotfgNRx7sCtrD3xn+opWu4
	 pmqfpmps5JUJip1ikDR6+aJNWgLbiqcHhct7V/1MtclZJHUZilD9FdfBisofbtvhrjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
	b=Bkqo9uuzotV++jJ51j91y4h7StHXbyCsmcjNc5Y2ggcBn2ZjO50hNPrWqd/OuJ/OhuqF
	 bXefIObdEAhnxFAzEADMXWpJx/yAcd2XqK029gIvDUVmr4VRgm3wHezwWK0ZfZnBQ2sGp
	 B6cWqQ3/fuAA0vn+ZDLbkLTx/nD8ergK56t/hkxtzgX9UgmaeC2YA1zQOb9qDhXYtKNmU
	 jaejx+I0oSoDyMQ45AEOojt19PZ3FmtG2wk0QO08+0QqCuL6ks7Gz0g2qRAjwutVuntXy
	 t00QVIzM9CY9gXTQs98iAk/hQBVKBnq5YXcRwdG4YdXB5wf81xEEAYXO5M2+2769GDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKMbIuD4;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B815F60A262B
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B815F60A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKMbIuD4
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86621a2b50bso17108a34.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391760; x=1797996560; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=cKMbIuD4wlz4oHmhiEwBuwmZ9le3wFC48kgq5E5kRrg1kkyKSWt2PlrByD69XkHuOV
         f42pP9+cZme8VJP3rqbWB5yv/a3aiKiiDCueGx9IY/SQ5wIka+DSeHJZtuxO/1H0k3hJ
         RzYgNPw9vklgPQwpxm8Z3PTpQxYR87P2N14QMrzOZuQ/il86w2IK2gVKimTWpdLwWhlp
         /nnYcMROJYqRWyvQTC1bnWr5liBzcvNOwf1FxbMGxHMQlklKJCP/hLyGkIf8sST+FOEy
         Ji27m3rOCZVQSRI3ipo/rEYAP1vk8Kv0So2WNJ/l5YZ8Fey0qQQSxh9/9aTNgg0s9uPS
         NAHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391760; x=1797996560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=YGYOV9h8Scfde7zZM+kesw5PKfXbwrmsmJ3qcLInmXl0/7zNXF+xlWXl5d154ghfRM
         nD9jg/nAK2oR5yedEIOPEsZRJtDEmOik4dHDLNOeImnGG7TSF4/o7WoxgyXIKDNu6ywe
         UpbhcoHFpSzxwEWcvANTLyGBhi4D9VwnERZZmRHqN5Rxfg4ri7wlFlHywzk18+TWqE5Z
         UbHw22P5jhuwzWap6WBzwd+6TFri5pFRTHkC747otwlL3qcV125TOoAw9JJ7Bkz44GcD
         GypVBEXgtyMo/UzYxORcjDjesJ1G0Gf1dfGGV32PQqRa2XK7dXrdj6oPO2B0/hgmQzfY
         T5BA==
X-Forwarded-Encrypted: i=1; AL+hErH72OmiIJ0f83WWZ0EOB6vKmL/4rFLVzbVoKOUvx59/LSCnZwLtiiNgrPnPpwkrQfLAWOjhcJoTSn8J@vger.kernel.org
X-Gm-Message-State: AB4q+uEtM4lnaSclbWtV1QCXGi5FAa/ed989IxhMWLwFXgRZAxPcaFBi
	YDd+YS75vrBGZjE9RXHGg7C1MKl5eIzbJvd30MiVT9XynXn+CNTa8Urwq2uzUlqTJcE=
X-Gm-Gg: AZFdTZc1NbqiQltbPDgCOht1vxZG5aGxYP8YMLBqlSS6G7HeqTLIJRY3gL0sFZ3RBb4
	C9odaYkL2Xf3NG9GWCxYeq0BfAILW0j4Bn6RxYPkq8WIrdvooaGVClodfImEy5EIRRf/flxN2Hw
	g3mPpfL7sv5mPTS05uHw8VXRl43lVzSsoD2XrWUtuJaHHnSviBlbjqn14flf/niaPP5lO8si5cA
	V1f2Tzh/PPPogpC6CwKpid44GNN7S+QTgzXzh71Ana8ueYnVdCYVxzvjROM/KQhwBZ4ygLn7RtN
	VexzCXEpDIdgE7fyNDjI2GZ7YQJPR9QFvhdjPjI2LUksiMxQbDu3JWCONTbjjJztOLModWrlVyo
	iHcC6PyP78BMbx2B3U4savYJECaMwpcapZesniEOtUcjKb46B05vAdaA7YUGdoQ5erGnw9UHhrN
	67XlnvbOmXS/46FFbhioHv9qMy26LFE0ru7oeYdbMe+s5rf/XURs+qSPjgs7gds+6A3pQ48KpXl
	7LahysAuL7+mIB54UZn0YAqhmDtwhWwSTKCnRuZFj0D3Orgl7stZZZaCsuaQ98KZs1E5ISXbPYN
	rX0kpv8gpzaNLu/zxejz7VdSCMGjzwpFlZAV7vEZ5Z+9ndu3zQvBA2YDAoqO6tU3KXohw2Zn2xs
	OCRPScRyqHtG5CaHn1Cqq+oCmM35h4hDxjDxyFAvpxhlOnjYJQtVLVhQfC+oz/PukPklcc/S8Ma
	6m8x86CQ99hFoy6KaPXa+68elpeT8sbxk/VpE91SEjPFgNNGLFH8EgG15tbPKkdpCasp0jeM9Do
	EM=
X-Received: by 2002:a05:6830:264b:b0:85d:4ed7:1caa with SMTP id 46e09a7af769-8661cf7dc34mr692145a34.29.1797391759656;
        Tue, 15 Dec 2026 19:29:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:08 -0700
Subject: [PATCH v14 11/13] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-11-5236b215cfdb@gmail.com>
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

