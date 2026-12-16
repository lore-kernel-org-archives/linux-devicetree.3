Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403050;
	b=S8cBs4k4XF5QwmBBD9Kd+jgQGJzirsByJnJm+gUtix1C4Nd5JxYhFzDR4wUhSoR34Sxx
	 DHWQjPJSuvcH/Xm+ZqVFPl0Nm7sqMI+A6alO5Z1OawWQmyBGFPxEVOL39/ZyndbMYbWjU
	 x7a3AQKtzMXL1QBh0/AI7mR87pLgofKcgOi7GdSDUpdNLAO8axaZE7/xg5np/5YGsrO4X
	 xeLAZhVgrjj27zjjN/3DeEmv5H3DaXOKmgyhr8hvVxiIqjFXjfic5CU9n7M7oVcxSowDq
	 Jou4OnbzTUBjE9sbimAWmmIw2McDUD0c+HmzPKflJUugkw5rmLP4Vqg7mt3Kir67zaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
	b=ZCBCwuTGEtyiGM+P6AOcmwESQJcppJZcAbyXgond1B/5QPwMMHfNNZRe04pZ0BX6H8rS
	 op7woMV0xlttPkLnNU5bxPoqMB86vjOu5kz0uJnD7hBn9D+b0LM4vFqFiW5lU6jJi3vE8
	 tbc658dR3ht03i8KDk2Jy85wsz8YIFjynFX4XGk5VRcWG52H1FBB65nSus2AXIkF97Toy
	 6Cb0hIshdSPBrm2pXJLKzS+ajIKuXuWlB29mGaiJ1/lyzW3N6PXZzejzhVOn5LVpeLOoX
	 oGkD2+eMfnjSdkJLRaKFKHzDOteN5xoHyaVeYv62PaOXkBOKx9Zp9qJznkxIKROa1zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2rJ+FL4;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77DF606A329
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E77DF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2rJ+FL4
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so956545f8f.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403048; x=1798007848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
        b=d2rJ+FL4dFGm9aVSamCdCtGvfPrBz9fbvJ5QRouDRKtpN8AQDkXqrVQasJWMZfLf5H
         aRL+KnYHaO8fte3YNimfUiPLx2LoltpcbG66XqAG5K2uA+LNoMyU4aUposihINkZggmc
         nOqpzUcRux7M7oiVXOIJDmtKnvZ2+zkdBl0NVxIYstSakARQpaGlZXvL7d6xYkcTarlZ
         29GIfvUeJXBJiMT8fr28TBRP4sYAYoqJduAAU0vtancO0uutssGy7im/ZFZsIFw/sSiB
         DordAOafLMBXGECIWL6nxcScX1duyLXEKeBBOFeo6S1R215qyjjZSDmaJVNARO68AJgp
         tWGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403048; x=1798007848;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
        b=pFK4qLG22QVdgAiQwrKKyGtqXAfJM3IiBI9aHMxsVRBDFK9ZNzOuCOIb9xHbwAi2iZ
         q1cAyxHtdkv34wiOpEtHZRgc1Ua2zpxZhi3ja2A8M0PEFUSFLVtYhDJgwkwqkOyDL2qZ
         Ng5S34dPjbkn6LoAZgREHYROBsAAgTaoOmMzQ1QLGg2G/Q+seniPq8Saj+0cfA3S18ON
         8Ixz0hi3Pdrj9SzGUw9GzHZTADe55PJEXqz84Zlfds0gNEZJilFrNTLcYV0kG+HqzBV0
         g0iNoMN+Uhac49UdIxeERsZqNxIkPl1IPgjcRRLtzljVB1pcbBrP6LAX4J+edQcu44T1
         1ceQ==
X-Forwarded-Encrypted: i=1; AL+hErE64OWcfu+XrE3p1oOuoRHuyanqyigx0SnyG6CznqMNqvOBGwBnvtM/E/+tKtRvDwc/GOz3YsvpTdKn@vger.kernel.org
X-Gm-Message-State: AB4q+uGWjALL3ANwTIued0tJcrX5Mb8coNx7G4NgA5nsqaqn6KYhI1ay
	koM8EoMoqfIg8gAP7f2fyNlKcCJa+SBVLdfCoBC6Qgos1kyyj/d25c9I
X-Gm-Gg: AZFdTZdBvoR+N9Lh+JttOdfV5VVIiJS3yqCqLOurrLvR/78608kK7KG1UKrfmgbAXoM
	N6O9bj+UtxUdCyaj1I6XU1RVqbDtIJXjjKDaGeDoGfHKtHeGbUyJE55MplCDSwGE1NojcHsBSTT
	67mTkwWJDRTeT5r8buVLks+mR2GUShUQZkOQpaKAqALPqzn6M9L16MGu3qgY/8ToaZKFShqyKEc
	ArrhiGjDDN4SPj7IkAeQDjkbcnuNWqaO7WKhin7fVFC0aORV3/bO6BvB9a6c8QvIpP7MidsmMX3
	TB2SB44RsqQnb2W2fb8K/LI7sOnnvm5VNhXlkq61Mr8DbKJI4ObWbqUsrekVReOEW4VmrL0yq1L
	WXyANnDTSyECAbCRVhcl7zvewHqmmCZRiSKhlTN5rNag9cSvLCgORcawO9BAuJ/l6/hvGcsQq9w
	cZSGiih7M6ofO482YEwK8SnirREuC/i3++Uoov9wed60gDteffKQ5WgPxsV2THRGXIW6gABVrJ3
	EzRNJeITqaGfYgE/0mZs+ps5K8IBm5XTJ8uHo63ZDfGwgulGmChDTd90mMpN5FSc7JFNMu1DIEe
	UvP3k+Ypg7y7gYF7QZ9Jqm8dQK4wLCeAeDBEvgSw6Yg0PfiXDttajTjk83V8zfDXaRCZF9SMzCp
	Pk4lgSsee2fLMQ/cFV51BdBG0J6L5PK7vYDPHXyIMSIr/q55v8zTS4CA=
X-Received: by 2002:a05:600c:a47:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd936cc78bmr22603215e9.23.1797403048164;
        Tue, 15 Dec 2026 22:37:28 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:26 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 0/2] net: airoha: npu: add OPP table
Date: Wed, 16 Dec 2026 07:37:10 +0100
Message-ID: <20261216063717.1771359-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Changes v2:
- Out of RFC
- Add documentation patch
- Make clk optional
- Drop redundant dev_set_priv

Christian Marangi (2):
  dt-bindings: net: airoha: npu: add clock and OPP property
  net: airoha: npu: attach passive devfreq scaling

 .../bindings/net/airoha,en7581-npu.yaml       |  5 ++
 drivers/net/ethernet/airoha/airoha_npu.c      | 60 ++++++++++++++++++-
 include/linux/soc/airoha/airoha_offload.h     |  3 +
 3 files changed, 67 insertions(+), 1 deletion(-)

-- 
2.55.0

