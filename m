Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831175;
	b=R8h2vOvgZHeteqFtUqnmiTjKFJAL44vJk9XN0whmEoUO78+W4MSeCar8M44XLbTYaUUR
	 R/tUCvzE39aMZF5Z7YLZKTcpOXR3siuDITNDZiK/+nm8G+ZK4qVNbg42ibuw14V0CwSRn
	 6HIhWM2KR2ek2uqX8T50Ns21FfslgBGjnK5TXleJmQfspXoPyjtaLwhM2Le1hhmBs/eJC
	 8vr0mBrhSJiIOSCPQ5M9tD6QyT9BEplZBuCL0EP0MUdPz2ZiQZfkJn3yEUmIxQ4Mm6TLH
	 I9QaEc1auZ39nLUFPGTQ3+TSD6U5N0W0auEZjQnZUNe8DT4kiLSosNjk+Hhas8F1pzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N++rMtwa2pTect+4MHXfwBzEKfmxDsBbG10vooU3YLI=;
	b=BsaEbiDi6U1m+HfK1KnyzhCiiVqiAJqT/vXE80D5NBaKguRn/vaK4UAnhVZ1wsDY8aox
	 sb3aZJtcFgcYC5W6CkYOtxLtkcZBD9U0sW+8sUya/zksj3lr40O24LFLrMWEE59Ejp8QC
	 YhsfmJnisei252vJCLcPiBp1u4IeUw2m+Yj95jB30kxGXVQlJSfP4xIk0CjXjIjm1sEdc
	 NEpAkx23vbXqS0Sl8+foI2j1Q2wNris8Qc21IBg1bZpeQIN0pVn4NHunS1ZB28t7LJA2a
	 lKTn8pPvoU3sDwr7shMUNgT3m+0FKQtebfduSVyIajYgO2cHjY8AlFCjaqKAf12VXEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htwyHCe+;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A561606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A561606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htwyHCe+
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5276c2a802so118632566b.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796831173; x=1797435973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N++rMtwa2pTect+4MHXfwBzEKfmxDsBbG10vooU3YLI=;
        b=htwyHCe+2p0kYAbcRaGN8K+5rYo/LKIkzJXakcLWhpYYT3QwuRuZrYbbv1F+v+q6gh
         mwuRNiP3sjuyiJ68QSVUQVLyMkq43Od+sneMxYk4kXtUQrOa97zY0FSXIRhdiILwaAoB
         jCjERI4phU9bqw5apHVzJfccgGLnIXtvf7gIUtDSfRfo0SG1hDY/WttDDw+Ox+4oqnYA
         dPe0VqQYRBzGbPjhFywkxpWQRz9mv9BaEVeKfkd8lFJL+eH5bn96IXUMyDmf3hnBlyZP
         4e/YYRlfFmVa0vcEeSEQf3dPu19if608LfgTE9Cd2SEL4LGcC66NNYLWUUwGWHxYHUTD
         4nEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831173; x=1797435973;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N++rMtwa2pTect+4MHXfwBzEKfmxDsBbG10vooU3YLI=;
        b=Mtiabv7GvwNlLSx6PW5KlEW0P2mUhZuWFc3SBavxo66E54RuiUXKns99+oZcCHjXOS
         W9nHpcVYFxYORLf8omxZ30B02uQSRIhyt5MW4xM6gs89P3k3b2UotKTYu8TCSa4YQr7u
         eW1pVyEh44e6PqHn+mFwsZS7gJ7lN4lZOlh5EF4D3AqNnHN+Fb/XTAY4nK87f6f4zPCu
         5FKv/IP2CNFcPqvzHGyuZtP8yB8EPt6oIfo9qP/sVFFFyAS2edBCYo6FSbB1uU/3dOdW
         HqZh+2V2XBGNOzS+st8+Ripz2QLt2PWJH+Yk9/icqY0QsqDQxA58qvQAmrSHFfTm8iOu
         wAuA==
X-Gm-Message-State: AB4q+uElIiCmOIg+wHCud53FpqUfgecKiS0qHCBN8X9xt/W5r0evjHVG
	CqNxHCExk2oLQ040muYsldLJwiXSRTlGFe81v3zJSpO5T71ck/h0psQPnTAyBsRR
X-Gm-Gg: AZFdTZcUP7MlFNd+0utE3hiTxoylM7p3/ahsPFNr3LFNdRr/rvEwG9/VNiosojAgcR8
	lSQWBRehINqNW6yH/QyTvyhef4JLTT41nzo4bsRvBlyAtH0KtiLs8LMS/XcrO4qIqnTcUj2+9/X
	gW/uOA1Wc5nvocGcyi/BY4AJQ9DTLp+oB6GVBiXz1zk0SUkFSvpUSYV9yXbEHMEW0hTLaQIjz7N
	qmNKjaHJRd1PMpvsZ/XxnKqZkJ2aLdHM3qBb1RWEv4wJ9drX8bIwnhkr5IF1EiG7oB6NOC0Uz44
	AGRrSq9XYmHyZd82dktNlr026pY9L5CnQY1JToxXXwhfwRIgErR2clJ7Z7YxfwVHxrlwaCSw4Lz
	Gqh+fpxql9thrcYWC/ExiifwvRTPf4cLue2/H/vg3XAqZ+iyjtR8MeRXRtPfd2YvCVsTJ/ingSo
	JSJDg/yTt/uLNfW44MOeQnmibTzbT9EZ+3qv1BPlFSwrI8N2xqoURV0nHw3mmUGoXCMWIRuXYXL
	1AS8TB04iS757fx3e96wVZY2hf0f4AxvH3jckVXR0bqgKYCPHj0BbEXqJL5nuqREwSOwS6EpaG+
	U9QazuZZrT5BLCUzxloz3aBUbXx1xDuMFU4PVNGFB7i9+eZDgZyTaHuEqz2CdfncIrDeB21wn3a
	bQnoaS2QPEXk=
X-Received: by 2002:a17:907:9582:b0:c41:e0c0:e6b7 with SMTP id a640c23a62f3a-c55960995famr237618066b.12.1796831173297;
        Wed, 09 Dec 2026 07:46:13 -0800 (PST)
Received: from fedora.tux.internal (85.191.71.118.dynamic.dhcp.aura-net.dk. [85.191.71.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c98646sm88442466b.79.2026.12.09.07.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:46:12 -0800 (PST)
From: Bruno Thomsen <bruno.thomsen@gmail.com>
To: devicetree@vger.kernel.org,
	linux-omap@vger.kernel.org
Cc: Lars Alex Pedersen <lapeddk@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Roger Quadros <rogerq@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Bruno Thomsen <bruno.thomsen@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v3 1/3] dt-bindings: omap: add kamstrup am335x emperor platforms
Date: Wed,  9 Dec 2026 16:45:56 +0100
Message-ID: <20261209154559.19743-1-bruno.thomsen@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Document the kam,am335x-emperor and kam,am335x-emperor-mini compatible
strings.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>
---
Changes in v3:
- None.

Changes in v2:
- Reorder the series so the binding comes before its user. (Conor)
- Add the kam,am335x-emperor-mini compatible and name the product
  behind each compatible in a trailing comment. Conor's Acked-by was
  given for kam,am335x-emperor alone, kept here since the change is
  additive.
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index f694dcbf2348..041776496a67 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -105,6 +105,8 @@ properties:
         items:
           - enum:
               - compulab,cm-t335
+              - kam,am335x-emperor      # Kamstrup READy Concentrator 1M/2M/2C
+              - kam,am335x-emperor-mini # Kamstrup connectIQ IoT Gateway 500
               - moxa,uc-8100-me-t
               - novatech,am335x-lxm
               - seeed,am335x-bone-green-eco

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

