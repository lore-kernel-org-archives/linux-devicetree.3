Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772202;
	b=1MN7KhOnBrv5CH4e2VGGs9kW0zduBPeAr6l6ylKTPPEBtOcsRHBHZnB8fQl7Ytt92HDe
	 n5qwGvFm3ZZGnX51TAHr2pXHKqo07wx6aUq51LHYyF53BafFBmm4LY5V4CgxH3YiHC8d5
	 h+kmHVwO2JqKVHPf2NMgKE9IPX98IM42XjZQ4n1ln2ijj3WQdNgnspk419WIq0zGSAHaU
	 qlMta4KPVUJd9YyZvmnB9D2YSATxvF+nV/VzvoLrRvE25wsJViVMoHnmtjxqe0eO0gmP/
	 GmxguruBsq04dMDyF/q0p6ghMxtUjYmxcX/7XkyETtoumYL1+ZkZ2rt8EHimaUG1j5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
	b=hg1CtJhLTSFut5PdzM/BERji70d1CZ9Nxwf5bscgWP6A9eZM1lMxjQvxIdkZaLIM06/L
	 XiWuZdlGAFnRm1wSAWjZ2WwDWceveQlBrvkZYt4wzigq7TFMOp+dnJIqiUNOVnRcFSTLB
	 aLDr0dvXS4rCH7MBfWqdi8fQdMYnED5iALkbshMVdlNvcra2KsXNn9GOdUlyvhFBsVPHt
	 XPi4DPm3skArhBW8UHLmLG7vVm3FncHefFd1XhIUv3z/zKQ4utZ4U4nMPyAXKZ1sKlJQ1
	 0t2HsuMrxzMQ0lVEeVun6dOGUXMktwNRmOaVYyzouzqNsPfj1G3bEBWXTg1cxztx8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wb+7FNOt;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F69C606A69F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F69C606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wb+7FNOt
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2382bf051so156005b3a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 15:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772202; x=1797377002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=wb+7FNOt6uewMAPCeuTIFQVoVuVZor4MzzA3gzyXRNwokcx06pRAF8c2FJmtUVDmq3
         KqgDGJpr8ejkZvMbUvY/W+XobJB8w1r77VpwnV3Q4lJp2thy+VmfsJRsBBZx7CpcFLWP
         e0Gjw8ZmExm9gQwEIiJqTPUyBOFz7Z20BvknLvXYctjzhgiKiS3SQFQSXaC3HqJg1LoO
         js3jnCdH8In0Kr3iDpktrhWXBQAz2xGdFPrnedLQFZErkPm12zdk+tEX2Aw1h61sjysK
         RqsClZvUaLigvLkGxH6RrYZ71e+jcirayYbNptkPbr1aGNlfToO0gVf+HfWvlXCbsl07
         9IXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772202; x=1797377002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=yVBxDL93zbCVgHfdSrUC1mYHWZYlb0UaL/CtGvp5HsQ6V2rAwUOFe9jVmyrZp4AlFY
         XOCupnekUjOWDo9a4hT6j/esbYP0PGwx+zg3onsyjf1UjxwODX26vnL36KsGeW4b/OWt
         5tBglhFiWXJ1CezwjgFcfWTINGMN+IxLUynyY3B2OKYmMn1fMjc+zcwpFdTD7eZXQ18b
         cO4XEDBCdapzQXVexLbAHgYPTMgVK+lgIGWdMxYhqG7IgZxmZVW1vksqvtGFFQDmm37w
         5ht/XUkjP2wsd6qKIOUXskAFU2v+i1Dhyt74uB2JSjyBlITRSYm845O1dsQ1WGn3ds3y
         4ghg==
X-Forwarded-Encrypted: i=1; AL+hErEnmM+KNgeevzVdXFRcDtVrGXF9hJx9ZK0OVhFh4T4mmaR6RK9bpjEVzzxR7zZfyLd8++CaEmGZt14h@vger.kernel.org
X-Gm-Message-State: AB4q+uFjr4mhiqRKxTqAGfuUTo0b8aryoynZDW1GJUeugqzXTuw8lTz7
	oKIU5IvMxIaHb8NZZWI9fGcfwOHvKd3UxGMHK1KQb7wInjV0f/HEktRF
X-Gm-Gg: AZFdTZcCkGyC3ch+BpWP2hq13AlbulXZBmBmkFc9Wyqk/4MvaYj0OJd3nKLqY5ZqlaY
	pum1IDV4cQZo6Ful+r973yqSkTZ0eiww02cTlhMQOyozxjDa+FBACXgtF4VTuD3TnGAqyn8UZhz
	U2ft03hiJK7dSgIeEjX8b84gHuoUegSyH4mKrWnRuDe2qs0L97ALMV0hq/HqsAS07own8JypuM2
	gBvVkI6m9xZz0Rocbr3uyXdp46dJJDtJUiJZQiSs1kSiG4d7R+fDxehKssXTd93afGTYuEdCvvm
	svfIHNYUoLKpHSPhECPU+7+mLvvsePB28A3Z1UJWVPhXQUpQtXMu2Uw1aJQ3Lw0sVRYL/iTqqT1
	xN2SyAuUnlddpWBygVozwAfGlbFFGKR+NqyIGt2G1eA1Tw1subTSRjkJwAhghCQjmtEuFDlZjfn
	yAGuyYRo7P60O5+SKEtgogTb1zKYsL38Bdf5mBoymkIMfzo+f6HkuvXJfb/PYZhI50ABwSIThx0
	XEAwKHY+RkisQSOSwkP4hBTchFfV5Wwf+NkKPoysOuiJTjLd+0EON1fz9em/NoWNFJ2bB7Fok7W
	bmpTDUR68tBMGQ9ILbTVrCknjTdaGvxn//dTq4jyZU6Cl1uHusg2aNvVuTZI02VFs7nir2QMohr
	Y4J8vnfTWokPxsld6dMLK2195L9AS/8wkZNRJOmAEIOaXHeStuTSVsB2TdzrM9osRatB5JY6GMY
	337Q==
X-Received: by 2002:a17:90b:5868:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b86f8612b7mr1098872a91.64.1796772201988;
        Tue, 08 Dec 2026 15:23:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:21 -0800 (PST)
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
Subject: [PATCH v6 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
Date: Tue,  8 Dec 2026 15:23:07 -0800
Message-ID: <20261208232309.156415-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208232309.156415-1-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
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

