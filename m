Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649573;
	b=uTKlzke9mA0ctBruiYst/XhTzqTwuqXg5dMSrFm5+40ss9UWgj/jd5jHrz0fA9Pc1lDH
	 HfRqhJdl6sGIV08QICht1bqIHp4KMm0hWhQNPD/GQ/D43T9MzFB4faRCwXMESQ6rYnkqG
	 yxcMXNM5m7JFLp/BFQNX1bil1V48k5DRa7PI2kZm59GJ6c0bJGelb894jx7QTL0fziAsG
	 IDPQyojvRQ2yBbYCYfdoUWfjxKjsiRIi+lPGydQWqPXT5uKkWzQ+5rApjflZE/VRzsjz5
	 P/pKfrZ5Kr/7PgMcVA5TT7tm4+reO35ai9zeEixYYPoReJB8h9C7nBkEZpCEcFbIWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=spvJejrIO5aLc1vOalOXwh3V0/dZTWMZIGrPDxxcwyg=;
	b=ArCIlAU/c7wLBaFmiWWYIL2vYGrnjfPZL5OS1TKu/5CP/O1SvmQk1yxxAMzyp0CXoIJd
	 1s2Bwz5rtZ1C6NX1G5EzjCXmvVQeAU65OAz00hdE+z+GQxM1LPKB+Jn4lvlEhuX75quwk
	 OfS8YDPChAHKJ8XFzrguKcPUl7M5zEUVoIoiEN4aiQXNgJ4Wpwwk3zQ6JnhXEMK2tpjjb
	 nJSBXRf1GHLUFoo8LniHQarvMc/GE5kyrjsZptJoYOmq4kd7Qyjvm4+A/Q+mRw3Y+CQFc
	 9HgalIAlobXG8QhBGqNCV89pa+wHr+MZ3pt4YHwSJzgv2ScFSuFkjwJsbxx7i/CfXpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tsai5Cj7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE7A606A68D
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE7A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tsai5Cj7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so59170785e9.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649572; x=1799254372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spvJejrIO5aLc1vOalOXwh3V0/dZTWMZIGrPDxxcwyg=;
        b=Tsai5Cj7JtDugwyUy4GF4vKmKg5kml3rpJIkPznqtmSODKWWd8mZaTjmUsDPoTqmFJ
         CBFbH1LdW82gdjVlY+E+ONnnPJdLowkFV8OL8sQzkMhNYbCF/9GNEm1fEJt64dDNYIap
         NY2irsD6NUB8X1j1i8mMUpusWqyeQkF6kr3rk7b8eVfNRmceBDLu2xck+d4xdjYOhow1
         PCQ1nqP6PMyH9OzH43z92xcXjhfaSNMeAW5OrErMp401Xb7BA1LOqxaL8aPq9kcWg77U
         rSAXmFqiQBzst24IvtNw/OOp2hhGKv1EtdhWwxY86/w+oAI9mEDODilfOkhjjhEz0Hbr
         G8Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649572; x=1799254372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=spvJejrIO5aLc1vOalOXwh3V0/dZTWMZIGrPDxxcwyg=;
        b=QsmqUYwY9OnVvH03tPbvmOKv+fTIXfKN2as4YktI8c2AtnOnzu3u/+t2bidxKy+j7a
         ba4MdUWrC2WjeRwXlDJte5FAtI6sTi451tNoTSlJw9ZpJh66hNYknhzQPbZrPn0QsJpL
         qWL326dYAa4dxhSHRnMtOFl5bpM0ws63MN9ZYYmqMJJbbivorm5XR5JFY2gFwLQS8yue
         Th2PfynOaw3oVK1D6Gc/RyfuBTItz7E4QqE96ole0eJ/kdmKX5Difo8EQPklksD9YIV4
         In6uLvmURWquBc8xJVXNhT/8+kXvsOUywMurby6VMXBwZwQkQPMUaquxXmlrh058fnXS
         TdaQ==
X-Forwarded-Encrypted: i=1; AL+hErFFHdUT2yZ+CFOOOuopRZpTZ966HMN6QwbEwy1nS8VcvUim65V2xijuC1rhfmiDFERw+sddSx4I4bKh@vger.kernel.org
X-Gm-Message-State: AB4q+uGUIv4Pu5QvJgQbpGbaIZ7StOngMTwmPbPyJHIVbSkzd+izZg+U
	joXAJ5YRZgHnDwCph5l/74k3LhlbDTcpKJ0fv6MhgdgE/ijE8iHrmJFR
X-Gm-Gg: AZFdTZcWuVTFRhu+psZXTUqNoXccxdICNiKbCI77ug3q4pW/FNAWrjKR8HZalmI6Na3
	pxWkxrL9G6XMVpvKhCw46pTZn6AB9JprXniRwkX2Oxe85vjYjptNaGFx0fdZJAp/Tm2D5hqHeFV
	ct/bZXp4TwCx3XHhC+Q0yjcERv5E/Q5nGuEJ5cyBytWj4Cyhzju2Zj56Jk16kQ6ARo2V6ePnEsi
	oRsjbVIgme2GpZ6wMPQCEEkRObotJm6QL9vdCmzjoUikMgZJQybSOT3oaGCPB8ZRWi+CrUtm5xL
	OmxckIk31bZHNvObZTDoa8F/ff1ESrr7Eo3ZYb/mIV7ej4pc/NIpXMcEpN1aETKfEho70B5b+d7
	RujIsJhlTQp91fIydSaXjsuXW3nHVqRgFjYUlSNldQv8mi/ErwyQes4/YvnV0gXefhmfSoNAjc2
	2YrwueDG4rzw4wYcVruGScbQhjzLFeo/yksGeDC19RN1oP1LxYz9FGzUrIKDr36xdmVeekdp1Zw
	zExyjwl42crXpNMvRxCcfX2tSJ+7tFzsuHIunEgDEVZBstCaSFeoDxB5rfHWi8kJfk7e7B7p0G0
	+1NscqYJx5sI+9OLRGpdOO4e83tJtE7wD8xXe4YfcPXDrtlPNdT3ICOuYKi22Q6qecOGQ2mKQYZ
	w2b9Tfvlu2prF3oQ4XZZAGI6HwPfSIGB0xshTdORVsQyMzKsPUZwCLSItQmzxB5/Mrt8ler36F8
	C7YKIAEYXzeylg
X-Received: by 2002:a05:600c:3110:b0:4bf:3cb3:c8e9 with SMTP id 5b1f17b1804b1-4bf3cc1a675mr111357545e9.11.1798649571501;
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
Received: from bojack.localdomain ([185.2.144.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm496283455e9.0.2026.12.30.08.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Maud Spierings <maudspierings@gocontroll.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Shawn Guo <shawnguo@kernel.org>
Subject: [PATCH v1 1/3] dt-bindings: arm: fsl: add Variscite DART-MX952 Boards
Date: Wed, 30 Dec 2026 17:51:47 +0100
Message-ID: <1318483a3819683b111d61c80915edcaaf81cd1d.1798555375.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798555375.git.stefano.r@variscite.com>
References: <cover.1798555375.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

Add DT compatible strings for the Variscite DART-MX952 SoM and the
Sonata carrier board.

Link: https://variscite.com/system-on-module-som/i-mx-9/i-mx-952/dart-mx952
Link: https://variscite.com/carrier-boards/sonata-board/
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index ec0ef6d1f772..179a25a8028e 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1686,6 +1686,12 @@ properties:
           - const: variscite,var-dart-mx95 # Variscite DART-MX95 SOM
           - const: fsl,imx95
 
+      - description: Variscite DART-MX952 based Boards
+        items:
+          - const: variscite,var-dart-mx952-sonata # Variscite DART-MX952 SOM on Sonata Development Board
+          - const: variscite,var-dart-mx952 # Variscite DART-MX952 SOM
+          - const: fsl,imx952
+
       - description: i.MXRT1050 based Boards
         items:
           - enum:
-- 
2.47.3

