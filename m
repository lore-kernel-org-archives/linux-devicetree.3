Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223878;
	b=LzSB+O3o9AiJYrKwJvHQZdubklpA9qL9xrNE1RrfAOTqjcMPMfytMiF7im6FAiWgorQa
	 jQ5iAXxRtCHAdc4sXk223yCtRoOlmVDC5RX5FhEaTdhsJ2766m8wSy44y04DJsd7YjtlO
	 uIhtZO33lmaPTXNePNWwhA4JX+mAV7r00/vql9dMDvfSc4dFrvD2CGnGcJjgKs63wTICG
	 xvTnOhG0FnHkOpA5Hy9ocK4vKejOJ6bAM+yl6nhXzSGhX9LvU+d6Jv08Wnh+S/tJMeZn6
	 DHQHZ/W9F/3cKU23GdOJMjC0WM7ZmcMDUT9+wT1FtJy6s2wPKM6eDigqaGDUFcuxj4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GwNdv9cJBEkLrDRK4CbIapnfE31QypRITKO92oVmgJM=;
	b=KBhFo4aXxNzK7NmvXXDCKo0qNnhryfrmOf8LeeeWWktM4dW4Uc6Vq7jVYAYvxMw9W2Ht
	 mKiyfNpfVWl3eDHMkZM+nKOsOrHaOE3O67gqyyfsvgmUgfLQmD2aHDE93QQic2ahECciy
	 WE6gt1bhTT9Kq4fb6w3VOtwG4RwzBE2DMQeV5dJZnGEAocIpU1HR+Qk+u/i5yIIhiVIOD
	 uYcnbT9x1a98t87Ze59mKMN0AtydxxJ9DBIPbcoazWMwh5xhb/rmNebeYCPd4SA1EReIn
	 +ozzINHmt47ISDbG2S1f8OUNlIWJhgN8gfqe3oA/L2NcDiqKJsZgLvIAVMG9qHuhJzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=nZJgkLu9;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6431F606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6431F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=nZJgkLu9
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0213202fdso67792995ad.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223878; x=1796828678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwNdv9cJBEkLrDRK4CbIapnfE31QypRITKO92oVmgJM=;
        b=nZJgkLu9oQ2sS9bBn11np28OlemaRq8PLi9e+zn/SugTxaqvgESa35giCFVIuKxO3q
         uNNHaDrT4EE9YsAOkT71V0nS5DCU3RzAWZJTEkUxbhaY0nAGj1iOIC6Tcutys0NtyDx6
         e+hCtCY/wwFjfeOEhSuIaA6BohLJtV0DPBPDXO+pKMF8ccQyxmhuIzk4Gnyiinbdyaay
         DGmgJEKpZUNri3Z22JwR9ZXI0QoUmaagCSe/dvkx3bEIhDifbajFofi+wX9GeAuRCG4i
         fMMEwSaLlVPXGT3EoZ4Wg8UtOv0d2Reu3Ex4/oaWYZAZjc+dQcOE2TE3hnOEbRF+ziFE
         3mxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223878; x=1796828678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GwNdv9cJBEkLrDRK4CbIapnfE31QypRITKO92oVmgJM=;
        b=IHvjjtxjwNrbA4e00tCie+hHmSFT2b7N6NMBIuJ+UGT30K23ozRA3XIHWFgc5rpmKg
         CyqikLAEnmBXO9XGjzvQyI4LDHu1su1ntQ1EYobxhGIGp6nTxq/x75CePfjf7ECJbwB5
         JKVWtn/4sE+vz8F0pe/ACyLfMwTDVilIQHvry/cgeGqu3I3L7sfHqMWJkuZOEmKY0kif
         +EPpociGVXF4q0ufWERacLa6vdu0TsFxeklM5yGDW7Bj8GQ9PXrN0+YIB4BguI28L8UU
         JmcmcG8xTpXA87GQD7GiTsPO9KRT0yAxeZhEkWVXFZyMcrrkW9L7ykqP0Zy4pR97xlOs
         xTnw==
X-Forwarded-Encrypted: i=1; AL+hErE+SaXD6jyj3mkrTyeNjAqRS9khRE+YpAro9Tw0VONY7i0SU+4YDh8Xw/lTn5IBQ/miugjlLXRJlnfa@vger.kernel.org
X-Gm-Message-State: APuU4Z8spoXOueGYeuOY+vVIn3H4Vj+Xx+5q43sAl335Zpu29NhE22ee
	rdOxkW8JOh/ygscBC6AULEbNQPv/YPqtILxWAe1v8qtT1AFzMT8BZo4Ncf3Uf88YsvTZ
X-Gm-Gg: AZFdTZemqljQ1o4hgXe5wmwZf7rWV9ayMUUAwAEkRHOuNjxmmo1xFulAoZlYkSLwlmP
	9NnfxHqyupKKcL9MMUZ3pSvZldggpfqhbOuKypANZ1A47WcMxuqFWAMzX6OXF8PmYKXkLQ+O2SX
	7N9XYNNgFxsylWQblBwhOrH+9NUtDivudby+rxyNWDlCkXTm7I/RSNEOIvoQ2KG4REk/eiNVNR6
	IgzHTjzywEtSENji7wA4ZNvs1dTr+86vLoS/FWma+Ip6gnz9zY/3bk8I/tnN0SsKx2MmfnLVEaL
	TsOfDfeP4yiPP+5WOCNWdkNpdVsftc4O4jtBsbSNBR9ZVvpVe1t9wyr3ZWo40+VUyntv34PE86Y
	hICsX9KF+7LnaV05HU5GlHxGdFc9y/RJRQZ717xzZAXJCZfDgLrbnThfUWmkek957EcXz9T4VbT
	XwyfYnUMpUyEiYC8H0CBEdIkkoWEijNcCt3Ev3qzvvjTlUD3pCIwCcsKy3Mm1XujIk4WeSslTdv
	eFaThAH003SchW1KfR9DFs30q1b6oqPGpNPTKu9GE0E3b8tqq6hBcy/DFMhDGBTFI1sloQmltk8
	CqPnkdY9BbFW38H4g/DFupI4+NcUgHfV9P0MykU=
X-Received: by 2002:a17:902:d54f:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f03f1a458emr426056795ad.26.1796223874606;
        Wed, 02 Dec 2026 07:04:34 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm209171745ad.1.2026.12.02.07.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:34 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: leds: sun50i-a100: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:26 +0700
Message-Id: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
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

The A733 LED controller shares the A523 register interface and can use
the existing A100 driver. Add its compatible with the A100 fallback.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml b/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml
index 0b73fe5b6..626bf9b2f 100644
--- a/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml
+++ b/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml
@@ -22,6 +22,7 @@ properties:
               - allwinner,sun20i-d1-ledc
               - allwinner,sun50i-r329-ledc
               - allwinner,sun55i-a523-ledc
+              - allwinner,sun60i-a733-ledc
           - const: allwinner,sun50i-a100-ledc
 
   reg:

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

