Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585736;
	b=DdPDhaBKw2BTnsOgxRkI/j1nXwpR5/5qe/uwPc6C+TNgZZJ0AAaTKgF3zqSf3nSryGGh
	 xOy+sQWfV8sKtSqdWrnijhU9NWd9r3OnVtrN9lRb9OYVU1CBdAMYZt1dOXeGGAtJjmH6u
	 vZWQKoDMR6cQyIxT+L8NZiJ6eOrW3STI0F4UYLCnuzR0Yf7IMi19/33zKqIYOueqceUDW
	 68/MHkOg/mldbCeOoI+2f3QbyuNbT9N3kACH33lYhML92Fs1gwzKUsSQRnx2KYo13PGUl
	 ctaZQSJFrUyBTyaELXt5VFHLcUPHcF0KDQu1+7UuOIzTQCOzthvhR9N6mZc8BvguKhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/qi5oJXoaK3qGqiZmqktoKff7or5vshMLpDNcgDqj1M=;
	b=ko04PYi/yD9/LFhLG830exeHjJ0UbYAM4qWzN0HfF6JBy3LIUv5dlO/Lr54WeegfyX0z
	 9bFcoq4bynr3EPCCLpmMVocm2lFB0aONpIjld8SaAGR0Y4sIg8XjVfVUKIT5187EufwD4
	 DhM4cqwBPf4iPfYxwT0SYJGwUaqMT5Fcu6UnELG5HdSbvZoJ972a6iXV8cnl9D/jqjSBA
	 AcL4J6sDjhVTlR0b7DNHRbkxeyRMSzsHi0WY+RWPRVf2K+Q9ukjgNHsS/RdZBwX4/oz2O
	 i2eVWMnbSWFGEac5XIT/uEmuaRBdBXYYGzdGH2Vi7fqNpsgRiVdjWD/R6f7qPsBODbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPQ+Qkna;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D2F606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 19:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPQ+Qkna
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso23414975e9.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 11:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585734; x=1797190534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qi5oJXoaK3qGqiZmqktoKff7or5vshMLpDNcgDqj1M=;
        b=dPQ+QknaC563vIy+z3duAI5AEeE/CKDYUyaneCaYAJwfPqG9ItlUdKunFcUwkkcZBv
         1/GBjSqnE21ddfbpqPM5dROywgJW9gvxleJqjF2kRFVbK3aPlrk1Zf2B+TDCvSrQLR+t
         qclrP7fJzKtPhCRjFYGxYYAwb37cO3GNXgUGIKQcGc4fVYAh2w01BoCY+LnUW4dWC7Rk
         nR14Tr/BSb8KRv48bJsgY0qvMnAnrCI5H2Rje6/frnpRQ1xq5qXLGz9scC/cneLcTSh+
         U7QZCPJmquhqQVM5rbp8UPDjHUABZXJUcnM1BpwUh6mGnzwznSkgMOFe5A/K1BHgDl5F
         uO4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585734; x=1797190534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qi5oJXoaK3qGqiZmqktoKff7or5vshMLpDNcgDqj1M=;
        b=f2tnLQIMx4D+Vpjb6cXU+VkiAKWpkaApwWCS2MaHc5wn1/4LnROh0f41PkgH/5WYDA
         N4xVy+q8XwKG4JHS0KqIobeKYfcPzREKybzaf0gv+hN3j0zZFoVjjt4LMbAXGrMtyr7l
         bzkCFaZkIZo9kVDf5tIVGsgnIGXh0w2F3/SXiiraXw2hqYzj3Fzb+vF6MCUKr+ry9gFw
         dcKHLaAQ/EoL4h4pyiw33EEyz7Zc4G9DwdQrEQrMBwbM5o7XKDvtY0hsC5zM7/xVGOQl
         1PrfDpeDWpTjlM6gP7dS5dKuqd71xgTLwb2rhgBz2cEZvcti0zufL8W5A6T+Q2jJ1it4
         500A==
X-Forwarded-Encrypted: i=1; AL+hErFpQ6gi6R+csEMFgZT3GG/Efe52TuhUhbfL/msGCDFBYYWe1Y/vxoxklJcUx2Dn6NGMCVz5iIt8SFz8@vger.kernel.org
X-Gm-Message-State: APuU4Z8Sqiy2XxMI6bUHE62i2fuF/FOb9EYSbanIvCSpcYOWPSW+drqu
	vcj9L/urBoyo+HMVe/rDSCcrgxGWqaX4vWdzj6MwQE+MorLxwD7Dc7AX
X-Gm-Gg: AZFdTZfcqOVg1ICk6PPjrG16hSw/wNUEgCH/0JfZ/RUZQORYooJj99jay8PPoz5AOdu
	dT4Jg0CgpPFotSuzNytYRzk8MmTfx7sYLHVF1k9d7b8ebNFa7+NDCwSYue841lAKxBzcpwNdTTc
	Dk7CKZTGIiAvzjvy6/UaIUr7pxtxAt4L1HXGtd3aOhuYYK3QCfdQM+SI89mZeGWckeDWTejTSNq
	XcJSh78DZe+HsZIdEnXpmajltYrlvnsQd7ZVOqohLCyXLpqkwlHiF8MB0/k85G+HxiCax7fGLEJ
	G/PQ+MBAp/k+JwoBU9jqalHAsd2+fLxgs+qbpApS9Drh6nw04+fVttO/oDZQpogwuzxmceMeg4v
	xUbi+fdPrHNeyUfom3cz9qG0O732/J+OeSgdAIxN+Ohij/fiJRuZt9sbMkyS1Zu9HTFAmwP0CDd
	mRe/5SCAryPy5O+V5BQIO8jviUX8Mimi8pCMKwVIjKRI+hxSfyL/5gWRGMaxsctxhhvpgRLRsft
	AMaYwd72Q6cNPJQd57uS0Mg+72D5Dce7TTNsOMgLyI1IX6nF5tODOQ5AiJDQbJ9guXWf6OMkcv5
	Pr/wNhAET7Ur2LzKNU8aMNgQLQ==
X-Received: by 2002:a05:600c:4f47:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bbeb89d91amr172983005e9.18.1796585734369;
        Sun, 06 Dec 2026 11:35:34 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm18612109f8f.34.2026.12.06.11.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:34 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Sun,  6 Dec 2026 20:35:25 +0100
Message-ID: <20261206193528.136838-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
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

BCM47622 has the same timer/watchdog block as BCM4908 but a larger
register window (0x100 instead of 0x4c), so it cannot fall back to
brcm,bcm4908-twd.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
index e5136a37b0a3..793b1949d41f 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
@@ -19,6 +19,7 @@ properties:
   compatible:
     items:
       - enum:
+          - brcm,bcm47622-twd
           - brcm,bcm4908-twd
           - brcm,bcm7038-twd
       - const: simple-mfd
@@ -35,6 +36,9 @@ properties:
   "#size-cells":
     const: 1
 
+  reboot:
+    $ref: /schemas/power/reset/syscon-reboot.yaml
+
 patternProperties:
   '^timer@[a-f0-9]+$':
     $ref: /schemas/timer/brcm,bcmbca-timer.yaml
-- 
2.56.1

