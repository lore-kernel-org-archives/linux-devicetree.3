Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429510;
	b=hryy84Fv/oySMHvG4kLiHhyyvpS9Ni/n1tVm7tyq//b4dP9ryMCkhHYHsG0iIz9iSJcN
	 3tRtGdL/ABflqS5V857Sl8TF5ObVJYMTyGGRZHsodENcm0Ltrq9eC4UlIFFddvlfTKfr5
	 iv9LhB2jH6OBn5Y6i5CctN+nqUbcnOhjPeo0PR7PyitNWXsaPzaygm+po8M0HvMvCSADg
	 /j1GiHryZ0RktBvFMxPDWke7KQFndB4pi4RI76m9x9u8Hi1y047ECf/LN1s2BEo7Nil9p
	 hM83KyZJnaXtCpVMdaHkEnS+vx2CBoOUb7ohG8+Yf0SLmJ+nlrEiSWMccgLmiWxgTlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
	b=tUHnsG8KznxTC/dh5nRLAw4oG+XdttetuaQlsw9c2NFon46sBkLfVIEyZpWhErECOqaa
	 bbdIAolj4kCgrNWRTO15DJGHUcQE6AEcGktl6c6jl2WYbFrIXSdNa8VSDkItTX2rutqp0
	 MyHVjS8gRr5RmnLV3qYqac7Ck/KrPIxn2Fo4TFloBHRn4uUv3S5wW+MdG042qKJGq3eRx
	 0Ogqh8/sj2AwTEKTrkyYJBXH/7qMi4Af44H6dOK2WXd0Gdv+vN1k8ff6xWRR2id4Vg1hA
	 zY/SGSEXW30quJYW5McneT4/3T7hsZaq1UMH+z6h86Xj6Spm16sLH5N9BFU7Z/l7VIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5cxhJVq;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A7C606A6B5
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A7C606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5cxhJVq
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so4983149eec.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429509; x=1798034309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
        b=r5cxhJVqS2nn9dElMyGkF+NdAjd60i72LpDObZP+jx+hqOjbCBLZHuX/WwQC+b+LSi
         j4YZsGcCT8po+5ucXHZieZEwTUUydV2mibSASsDXhLJZzCaLSGy3/TLHGpELlerabn/e
         mbkji/stUXuYM5h6jLW6v0mHvT7k137QiWCF6k4g936xyrj62eEnkLtaMuFMl6KjKL/0
         nYcY+cag6ZqAAeVyBUmd4PSlAeAicjLbSuHNe/CBYJzSu7Fu7qR5EsrzilI2KjpJZRRl
         AG6r5O0azlQ567vlpTMJSK7nz5p0hUVRYC51yWHtyB8NB7uWYQ9cUP0Skga7lZ53g26u
         J+PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429509; x=1798034309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
        b=QffjIHm+feDUhW9FCPrxT17g2rD9rn4yusuSbtjYQonaPFfkBqxZ4nUcXE2h4aSURu
         ZuOOxv0zCpvkk0iyd4Bu9geAgMuqKQCN23CGEHTCVDYuhP/MDzluDZM4AgaP8rCkv9yh
         nsXpQvGfgRt0Za3j4m/2llVbro8ly7dM+E9sIWy/eTTsCyboD61HbqfZRsBJN0wjZuAf
         kmT53FZu/vv6gOsdijJM5bgo4/jHl87uWqocFtdCiqWjPUvh/kkOffWf38O1rZ6Fc94A
         IpY8Jy3Cacuqvc4rRd40X7g8HUD6pliHJe4ouEepuarRUuL6xnBJO46hZ7lm8PGzGkqY
         eDJg==
X-Forwarded-Encrypted: i=1; AL+hErH6pTH2llsW5PGXS+X1Fnr2dwSUEqsEZzvWQaXWlR5Eb97v7OqK7jWsqriZca6AThpfkMlzJKT+6HNj@vger.kernel.org
X-Gm-Message-State: AB4q+uGPW6SE0a1VUmwvrUU0rl3bzF3pVjZ3KwwjcNGLJgyFOD/jLTPp
	XpIW4nJ2RQyGavcNO+U2SenM9CkH10/8lfYKSMG30N1Y5gOnkjj/TIqTYzcjJfez
X-Gm-Gg: AZFdTZc4RWwPSdtjWwrBsc5BcLavCaw3rPZ6bBfO6tZIT+6PHHAFkfw6LS/k18+wSFF
	8dJZpypgYem+qLSr2SfAsRLhA3csghSWFU40dNicrJXG9QutU7wwYS2IfvhcgqX20hF/qrg5L3d
	0rOwP1Wmk+wk5hIA4lAplhVS7lEhykRcBfThCPV5F2rvI4tVBMMpfF+AlsysfDv5QqUrbGup/r8
	ApwGgNgzM1vQeJzWTEDvEzq+s+CRA2tGHfJ7fmZqa0DwQQsRmUTJeyvq3nwo/XbqlWolRlrkKdU
	mi2u10F+OLEi73Qaek605lSnNe3XDkv+6rAjQgUraXYh0fJVUW9XF6/376xeEPFr7JLdCazhILy
	RQWcgFBJO3bStpwBPnYRaf4DvpIajYVe7DdYBSCy4gbYS9K63l5nCvS7d25h+U6G3lwozCzjeIk
	BuV9sexG1C2bqAXcUdv2MUhDNv695uAdhIj6EPxiAcY/A2PfQjkdEgKC7eLGiln+cNOJXCtHtbY
	YoCBgCNcj5GXofrarSu2qcoFNWCeNLlCfEqWWZ4ipjmz9JPhceiehtmK9+0qcVwUJ3NaIgkMyAc
	pfkWoJV1AkztPJ6VcpFOrxYoRSpoz4bDjVJIqRUlhDrdDEIfsbAWfOBNOfhMqUStDmbo5XTN2Av
	GoXmGREbe2JLmN3kS/pv7
X-Received: by 2002:a05:7300:72cc:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-38a577d22c0mr2823034eec.24.1797429508963;
        Wed, 16 Dec 2026 05:58:28 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:27 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 3/4] Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
Date: Wed, 16 Dec 2026 13:57:56 +0000
Message-ID: <20261216135757.2179563-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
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

Document the Bluetooth part of the BCM43752, as found in the AP6275S
module. It needs no driver data of its own, so allow it with
brcm,bcm4329-bt as the fallback, like infineon,cyw43439-bt.

This takes over an earlier posting that added the compatible to the
driver and the binding: the review asked for a binding that permits a
fallback instead, which makes the driver change unnecessary.

Link: https://lore.kernel.org/all/20260628095500.29810-2-hugo@whynothugo.nl/
Link: https://lore.kernel.org/all/20260629-cope-hazing-0523f9387b0b@spud/
Cc: Hugo Osvaldo Barrera <hugo@whynothugo.nl>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 .../devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
index 612d21123a..a0bcbad345 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
@@ -17,6 +17,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - brcm,bcm43752-bt
               - infineon,cyw43439-bt
           - const: brcm,bcm4329-bt
       - enum:
-- 
2.47.3

