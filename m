Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775718;
	b=2acJpr3vu9OiVleJvwwarrA7PMgJudF2UYQ14SdqJ8hs1KVBmWoCj7Ya9hxpXMcPSWY/
	 x4I+qDrNjPuGYm9SCdhg/rzg2nMM8DQr/Hk8fyRbHTmFul4SlN2DEFPgyVygFzrYqemY8
	 sFcjGZNEQ+uz3hN9gV/Op5IZRINW1YkqB5TxjUXfKWcu/ou7yM/HQXhWCN8MBSAo4IzbY
	 QdNPokLb36DEYPyh+032BT2u61xGemQIdKOEh+yaTlPQM34jJM2GVMUhGrTqooMMIXJCG
	 9VDlmfO8l+2k4FuJewITCG+RPgCmPooSs1E4tN/bdXpfxQoYiRFVktyJtowYCpcXqFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775718;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:Received-SPF:Received:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-CMAE-Envelope;
	bh=C591jx3KhrfyM8xGSEBSH3oIQNIooUIsi6U0qsK1ZnM=;
	b=PulkC0M1ToQwWyHiafyMx81II2px9E8IXPxU5o8Bj0/Z5vWA87TYfYv3YVeP4IGGIHbg
	 oEKbDK95nxlrpVG4sBFFCpF/h5freXV4AGR+wSt8JZLI3GdlaGN3g6l5fZITNX1hhg5HX
	 4hV7hXe4Z0V5PQLYKmyZ0lfAE1tagzzl4Aq150M8+Q3dwymmRujyguF3zhJ1UlgYy8QJb
	 Vc93vmBUoXtmnkHN4QPu+1VCQeWZLiAwycyfxQV1vJayzD5FzQe7frFTmBBNnHvmxf65z
	 XzX0S3ej8QO9m+ScvkOaHRISQ7iI2H/QCk9qVXIGC7pzuub5U9FL/RyHj7n2F6Dn9Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ronetix.at;
	spf=pass smtp.mailfrom=ronetix.at;
	arc=none smtp.remote-ip=92.204.71.159
Received: from sxb1nlsmtp02-01.prod.sxb1.secureserver.net (sxb1nlsmtp02-01.prod.sxb1.secureserver.net [92.204.71.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0AB606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 14:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ronetix.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ronetix.at
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id fHZQxxsJztq6lfHZQxYGpa; Sun, 20 Dec 2026 14:07:28 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=Rp9QvymK c=1 sm=1 tr=0 ts=6b27e120
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=fkjSb1Irf7jxrpFrZMAA:9
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id 1C519CD42A;
	Sun, 20 Dec 2026 15:07:28 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 97A2812528;
	Sun, 20 Dec 2026 15:07:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797775646; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=C591jx3KhrfyM8xGSEBSH3oIQNIooUIsi6U0qsK1ZnM=;
	b=ErwCayUJjTVmvM/KP6WnukXyb5LgOmjJubrsG5ANsZOF1lwRvcruuiOBImhSipBgifLExU
	GHj+mFCkxerCmNOdxrvRiD+nYrMcXDqAvyzynOk5EdUc+kT60XL0dchjrxnOIBY4ZYOhg8
	WVyzIgIZaelPMgI7kDQvXIIcgs9Iw3NAW64Ac9Ns7tVT+WmeXHaxJG2v+cF+HTWbWIzjRc
	3N6sWO1gaVuqXiCpFqDC56DhNqh4JvRMHQUckUXCSDM0xFB1a//vOgU4wy1TV+4w3nEbIe
	i7G+m74tF/swpyWeTYdvh39aL9Vl+zmtGxLFWnGeWKLYwSAui0LXNfXEsj2vhg==
From: Ilko Iliev <iliev@ronetix.at>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Ilko Iliev <iliev@ronetix.at>,
	kernel@pengutronix.de,
	festevam@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC
Date: Sun, 20 Dec 2026 15:07:19 +0100
Message-ID: <20261220140720.2558190-1-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218090155.931001-3-iliev@ronetix.at>
References: <20261218090155.931001-1-iliev@ronetix.at> <20261218090155.931001-3-iliev@ronetix.at>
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
X-Last-TLS-Session-Version: TLSv1.3
X-CMAE-Envelope: MS4xfFH2OgxtTU9pNq/OpW98Jh/iuDE7fbXvX6aLEdq0sb+hBmYxEU0r7o9HdA1mgTslfktIRDdBIWd+oIXkmSs3zmsl3XynnFKTId7yP+9fqijsJ0GoA75q
 2crHDHqB+9ggqvaktb4fyfrFV19QxRWWvHLO8SBgvMQrWm7Qe70XzVFUoB2DlpJNO0Q5k7/0UuELdzRF+kEpIEKCKBeBU/smDJO57GL+PrF55NFFIQFuJ91X
 45YQwTBA4qnvYLuftfPW1YK3uP5G7iqU6o9DZzvjlDvpAGDhBV4gm2gqTJVMBCL37z0kSy8qlbreKjAF8P4CsHSx43AakHo2vVMsRUAXADt+AxTrnMLVI4Ud
 nJvArGaSMlvWJVsrCvaYPJk30iDp6GK0GiwmNOrq+iUJNpniyZNTtd+nM/Jx0QWmUdkE0MXlAbMl8edcs9aPo9+3IlbLhXLn1+K0KY2QeG+157uBcvoPcVQf
 pSIsSmzgT8FK9TZJaU8S7O7HQPV/h5D6nitCDxliB9VC7VIKDuqpJXMt6J4KMU6+tBb80iaavw1av1K2CcJiNxI+ZX7ErkUJgylE+A==

On Fri, Dec 18, 2026 at 10:01:55AM +0100, Ilko Iliev wrote:
> +	pcal6416: gpio@20 {
> +		compatible = "nxp,pcal6416";

[...]

> +	pmic@25 {
> +		compatible = "nxp,pca9451a";
> +		reg = <0x25>;
> +		interrupt-parent = <&pcal6416>;
> +		interrupts = <0 IRQ_TYPE_LEVEL_LOW>;

A second SoM variant showed that the PCAL6416 GPIO expander is not
fitted on all RNX-iMX93-SMARC variants: the variant without WiFi has
neither the expander nor the WiFi module. On that variant the PMIC
never probes, because it waits for its interrupt parent, and
imx93-lpm, which needs the BUCK1 regulator, stays unavailable as well.

The pca9450 driver works without an interrupt, so v3 will drop the
PMIC interrupt, and with it the PCAL6416 node and its pinctrl group,
which have no other user in this device tree. The SoM .dtsi then
describes only what all variants have. The expander can come back
together with the WiFi support.

Frank, this removes the interrupt line you reviewed in v1, hence the
heads-up. I will wait for further review of v2 before sending v3.

Thanks,
Ilko
