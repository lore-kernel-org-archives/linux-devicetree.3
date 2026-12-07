Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676145;
	b=H0QnV7GLd2YSHAn7oM+uTSdpfXPX3Iko+xh2AZE90JT4qDAilxIXOyJVfr4w0LmEXkrO
	 fM7O0DkM5sgqSIbWNgt2pTXwNitHkUNJZcCTYUgL3RljNS3H0uTYwtJxUbcrpyTT82L0Y
	 sK2F2C/RCHHtUENn6e4UH1OfCz7+P03n9NVM6Uxs3JakIaSPwBK6WJNpZSkoxxSjg87SI
	 ZUdNFQ0+U/RPxfN1xJFTqHj7WOBx4BCQHJurryZ1PwHpwxieJ37TizZmB2clypNnAdx22
	 bi6kHcdxY1puCn7Qe0R4HXPsc6Xyukt6IKwjCNPlQLANpCm/T6LDdUUXT/Pa1vDeUUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
	b=KTvei1joJtto/RnC+rOkd4QEwdsLlfwQqCPmIf0Tg1OLH2n8H4Epxqfnh7CFX1sGHiiP
	 H+YzkOcW37QeAbGf02yiNYIWrddk4IXczci2I/zwRojHEpUvOFExRCy4Pq2xkC7dGk25y
	 LLwbTehK+bXbxiXbrmfGQYMZg9/kmfHrRSawZ0SBi547YPDBC6udwJC/Z4LNm1bPkrG5F
	 ISzXUA77RxmqODJirJW8wu8Xj0VQtpVwBCy3Br7LGv5dK8+yKG2mmEnGN2FJNdMCjWHnb
	 6MdHO5Ih8cRl0hIwkEx8GWw/eOoX3iCVc4KWJtZas3+CIZY0sTozNZYcAVYzNXQMfcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6sMNors;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A9A606A6AB
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A9A606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6sMNors
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f11330e550so730315ad.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676139; x=1797280939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=K6sMNors8eW74wU4mJY0RCzaJnDtes0PoxbR41gBlmDvFpK/yGzjUbNYqoKugjFfkV
         1kjmZaRsVF25r7gxCR6utLDhm7ba2U52zrb0rvX8OzdBzbXbXQhePJ2kqd8bKYxumITI
         9AZYW+JOwpjhudYz4DKi7T4V0tUETiCbI+Anf/dss3R60pzoA0sjqHs+dyw8Ou4EOdSw
         NJfUUn+/jDCxi105Gfw9UhrS5z+GliuQ6bnJDn6mr+k8AbgNnU9wwL0VsIA9k5PoDQwz
         jRi5OlaWxcCwdkmp5k4T2ZGOIPlzTsThawGy7OZLdRS/OMRdqADZbDDKLhbN1KqJYQpT
         Luqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676139; x=1797280939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=DLZBrBOSmEM2IwD046hvxSBPsZcRbIQc44fsqV1pQhCxmFTcu78DbUW1FM8ny93paT
         4j250fRWnAOI8jZUyEUPxmq2rtNn8lW9FYo634kNn+KRLFn9g7XiuM7vXR2iiFb/NukN
         xu0pyknxqK8GWReaE1wkV7mJbwpvTt0iz4dScjfG2o7mnhayfnhWTexIhbWqBsnedSLa
         xHLgK6fLDI6Cx9/DNYyxdl4vDH2Go5NiO66ylRKBaXBxCn42Io6KFFLYlEG1desxDBrK
         3w6nimtcsd88S+5hlGz3CCjZ9d2+SPtBCRJEgtUWWbiXTvjQn3Y90uUVoRzo4efdBCaQ
         0Yxg==
X-Forwarded-Encrypted: i=1; AL+hErGvCBHgZJsEWwcBkQ7Ock56gvUsS3BM7GzLGsyfzChdD5WsRcO0PgTfoIhiG2G0DTzC316fp8UCmt33@vger.kernel.org
X-Gm-Message-State: AB4q+uF2L1d5bSqfi3P3nH0VC7hxdzpJTXqWv+1I170szW1KIDF0MDa9
	SdGE3EmJm4Z/peiP9FZD5S5TmAbELg08n5QOvjK9kqYQ5TWMCCGo0S4d
X-Gm-Gg: AZFdTZdtb3sPMH3aklZYjV4jbs05HSpKqhdiYLgRXc9zZDmDCkV+rHCpvCpTZv34UrT
	1jnnk/+VUve4x+IMg1BvqrkfOB5vdNxNfdqV0a2vah1zklYTf4mNcXcmLX2Eu+OCbfCq74LTUHN
	4J1XJbMI0DbNIHYkzk0g/JCyT4jDCzkbb0Lxb/TH34PqwtjFEhPzz4cVQdCvalbbikCz9oLn6r3
	+cizLyj7SCtkEULhdgGG37Vr4CarI5XfHztHIvO996zPwZu7Oar6j1dDxTDU5x9f3V0hov9UhWE
	+IDzNwarRRZ+ED+LEQH/btyhU1q7GImz57nG8H5b5PwVC75NgyuGNsjitNB0oZVvR/ROYxMaiWV
	Z6W7EbWP9FRjFeQBe4c/2q8Y82j+3FgxUShtUdKOvt4bIFmbill6uhA4UWIjClcHxfbOTrT1A2c
	fWaZY+FGpxE6pM6DGYfC+V3VI1eWyHQjqHlbQMe7PfNM+9jn1kA747di1a3aDVz8rln1rlh1h/v
	1yYKtY0HuSHW/5pWtR+nc9GXcDkp+mxsMDQmB9aFaS5h+EcVYgILeLyxXOWns0ifyIqLorMoNBC
	Bu2KuLAbD08KAQ2V0pKNzRYe2238NDArCa0aeeZOs1DjoCl1Mtza7zeL/jikWF64UjZnvqpRhPe
	+/IWjZOE5bTx6g5mNRZntVire2qcZfiswR9H1hj9YsBUFInMB/9BwCaOGnDeBJ1aaYiQu34211P
	AH6w==
X-Received: by 2002:a17:903:2cd:b0:2f0:429a:e3a8 with SMTP id d9443c01a7336-2f1ba20a1cfmr106324055ad.47.1796676139246;
        Mon, 07 Dec 2026 12:42:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v5 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
Date: Mon,  7 Dec 2026 12:42:05 -0800
Message-ID: <20261207204207.55818-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

Add IDs for two more clocks:

The second, high speed UART of AR934x, which is compatible with the
qca,ar9330-uart one, can run from a 100 MHz clock instead of the
reference clock.

AR724x, AR934x, QCA953x, QCA955x and QCA956x have a PCIe PLL, which the
PCIe host controller nodes need to reference.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index 27e31452544d..57d966ae9722 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -11,5 +11,7 @@
 #define ATH79_CLK_AHB		2
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
+#define ATH79_CLK_UART1		5
+#define ATH79_CLK_PCIE		6
 
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

