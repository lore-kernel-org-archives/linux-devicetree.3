Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466373;
	b=YNkjnzS9G1YVPUm6gosrtE4ll8lcUWBdMhdkuq3ipk6dVu3difl0zsdUIdbSV6/0KzpH
	 O2LvpsHHgUJCrLJwg9WjukOHBFuFNl/XHoEh7pafVUT6b1yQn3/Twh/ZQR/dvifRCSEey
	 bbOHd7Tfsb9/bZ/JtIOb/MSIH4m9dgvCM5d4pfGd5+kjzQRu4t7snVG2YloIDoS6350TB
	 NMH33G51LkGECGdpetKexWixpoaX3iX82lAXKtu9vqJCMjuU/aKWkYJuKV4ywXPnu1VaO
	 GKrAR0VitzmjlU/7fZF2pPUfV4U6e5JiBSF9pWhrqbMN1ROWd3C7Aq8qrdtsAgv91Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ncTq2MK0nqsWCny8VQSQ9X9VceMxJked5XlJj9FBONc=;
	b=5fcq1+R1QxE6pdBiDnZwTd8zPKCtxt+F+HOC4/h6pTReo1DuyfSq6/5l97lb9PUFmVQK
	 TussdktWiRVj323RCon9BpHoqMY/6j/Wf8OMr35X/L2r/afZSVLeYZ3ltEhorkI8eMUNb
	 nQKpzfoejPAbZ9LNULY2Px2z/0TLixhteI3pRNO6ZP26P/88m8JF1vFiCP2EMDwnkLoYv
	 e8TL+bpTR1MUto9y4jvkn31xkcg0AEFDlA8BPrGBI8e3cKeSlGj0o+gsCCn4hnQ6WwIBv
	 jl9gVYwFZRNmw8iTuQy1/5km5OqgRPwmCwqz+b6ItjgXVDvaRh8oqhzcHIGJQn4DfWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lQzE9iyT;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C1B606A322
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C1B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lQzE9iyT
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-50bc4276797so80265fac.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797466371; x=1798071171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncTq2MK0nqsWCny8VQSQ9X9VceMxJked5XlJj9FBONc=;
        b=lQzE9iyTLtBG22UK7ztjzwxEO6nWfm38lCbIFAkbfib1+0NR++r6qCGD3FfFijg5hW
         ta1plVo8Gymh0rBmbktSRo9OM5KN9q21NWEnedQFXYXeL/ist3NI39gpc/N0vGXNPYep
         IP8t9+ri0WdrjTwsRnD2mULzCefT1AcdNDjCQUobNjO7BFkD8mvy2FoearaodhYDzk3t
         uioDmxTHCaYXY+gKsg0APnVwyZ0eypExDkMMiHSxYmfaKvdAk74N36aqn6ID18cswhM/
         L4igQ09bysB42efvEBXTyAGvO2y5ork00RT6HUwlUPWEwopA1k/eyH1dIjGnHLyxCr42
         Wy9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466371; x=1798071171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncTq2MK0nqsWCny8VQSQ9X9VceMxJked5XlJj9FBONc=;
        b=OkFco5G/wfOmBFgQD6fYM2x9HeuCWT6n/o18HRcefhIveLHGdGeUWDhQNnOLFiUg4O
         AaHdbwbD2E0SLkbtNKLTpIqoQF46lrpahs0g8VWjXVg08ff4VVMsKmzntRjkcHMvnfXN
         xGhltJLLcIvfLy9gFI/5hfqAuyYBRzbsFzk7xyi+fQa/yiRRt+I7XQXWFyYPDBmSN3A6
         8YvT1Nf+Qui3pwHsRCBUe/IJ3rU23Nzx9dPvkvWQ5tjQonNcqOu0Yu7k9+Kz9GTd2BhH
         oXCN+V2bSdGRmj/uz1ceux/lhyzVaBGOflku0hTKJ1olg/6DLibbOOKOC9zscWLCQP24
         XOBA==
X-Forwarded-Encrypted: i=1; AL+hErGbbO2mqc4CMWAm2JhJ8Rrmhl59p5fZ4kB72Ykx5+VHQ6QTgIQVX919OeoFi4szeQE1IPFM/hHwrmf9@vger.kernel.org
X-Gm-Message-State: AB4q+uEvxHgZmltYltS8l9oCm5Fr8HH7hPhV/xNFnRbXtABh8Fb/UHgj
	+ORLvYFhuwY+qtvq6WjEf5A3IETRfI7QHFGq7AAissfCxVzI0rjQ6RTwYCYjZQ0bK14=
X-Gm-Gg: AZFdTZciVsKEvF5TqTj+UXj5jw9+Fda2thW/GpF5fGlWKRNdZV4MsyGQOCoSL8VtDdz
	46oxVIQgigQqUd9GBIghUvucMvSqICVVQw9QtfaH2mfAN9E6TK6K9XJZf0x/mjYlCawJ8rbFvGJ
	9QpOLqISJGL3uqly8XjzHPHcis835qFlmGyn9reAw1ESLN/2N2x3H+7ypuelbnfijwVCABv3DiQ
	E6Yxdr0wH/1cPGmOnuThitHZI52l6H/cphgyZzvIOkl6I62LQlNHvXzr9tVaPgYRsBw3fQHOJZx
	QoFBmFp5YgnuK2DTe43QIWyjMt74UgB6q9ltkWeT2m7seYt8ErBm1FnXQZPXvqaGUTwr9FvP3aJ
	3BrZbzSIpmofVkKeyPnCoV/FNtOyTUHxAsG+lKiDCUXLVECsplDkaqYbL7AfP+9kSumEDR/kW6C
	YHXWrCzRUKYMnsw1CRx17yScrAv6OjDp1UdcBrez5BGD7Iiz3bk0EZWulvzVWMOIyG/Ao9wE6Mn
	v1clOCOb9BgvLAQw6IOvss0HK1gJX3um2IPunjZ30HSIWMhm8aaQsPTAs6XtfipCCbd+OD3sx/Y
	8Sni5Lq49dfns3D1/kZwbuaEKrhix7DgsqJkCGdXsTynKPh6YDzFxqROCL6vq2NUGlDBRgKISsv
	d1FQ=
X-Received: by 2002:a05:6870:e249:b0:50b:3765:cf5 with SMTP id 586e51a60fabf-50c8bcb71d5mr45545fac.26.1797466371672;
        Wed, 16 Dec 2026 16:12:51 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm6077088fac.2.2026.12.16.16.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:12:51 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk
Cc: ansuelsmth@gmail.com,
	donggeunyoo.kernel@gmail.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	daniel@riscstar.com,
	devicetree@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 0/2] net: phy: qcom: add qca808x support
Date: Wed, 16 Dec 2026 18:12:45 -0600
Message-ID: <20261217001248.2558159-1-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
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

The Qualcomm QCA8081 PHY (and compatible devices) has four power inputs
available.  Not all designs need to control them, and some might connect
multiple power inputs to the same rail.  This series makes it possible
to optionally specify these regulators.

The four optional regulators are looked up by name, and each one
that is defined is enabled.  When this process completes, if any
regulators were successfully enabled, a delay is imposed.  The
delay period is defined by the PHY's "reset-assert-delay" property.

The datasheet indicates that 23 msec exceeds the worst case power-up
time, so that is what will be used for the TC9564 board we have that
uses this PHY.

					-Alex

Between version 2 and version 3:
- Added Krzysztof's Acked-by tag to patch 1
- Added Maxime's Reviewed-by tag to patch 2

Version 2 is available here:
  https://lore.kernel.org/lkml/20261015143849.483339-1-elder@riscstar.com/

Between version 1 and version 2:
- Add a devicetree binding update that was not provided in v1
- Remove #ifdef CONFIG_OF from the body of qca808x_power_on()

Version 1 is available here:
  https://lore.kernel.org/lkml/20261014172300.292324-1-elder@riscstar.com/

					-Alex

Daniel Thompson (2):
  dt-bindings: net: qca,qca808x: Add regulator properties
  net: phy: qcom: qca808x: Add regulator management

 .../devicetree/bindings/net/qca,qca808x.yaml  | 16 ++++++++++
 drivers/net/phy/qcom/qca808x.c                | 29 +++++++++++++++++++
 2 files changed, 45 insertions(+)


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

