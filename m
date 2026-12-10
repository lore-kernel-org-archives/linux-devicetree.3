Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926324;
	b=4K7ghMYkiGRZUFOfcr4okZNuG5nPS1jPrOUYcT/vhm9eVx3ljAdgxdm+sh54/RBpM5Bv
	 Ff/GSI3ZQTzFeeOBlyXSEGx5KXBXeEZAj4oQLSrhKqIIiAmPMuKCRTodi11GiEmQj1SYb
	 OIc4Sk6frDN/OdWGQDZW+GuO6Yw9hsasuFlgDJMcFVFJUnyZbxENAuq5KZFCFCueRa78L
	 Ub6hvUoryp6Y/2Wwk82Q36D+MfV2HmSWWDCbSkSSQ8Rqdk1uqUxtx+nGgLVwAvEY8P374
	 chLvaPy+6rRB1oAhez2LNSY5dK3FsTwaD9NtS2/xORDEwbWXROMGfaT4ZNERyMjG/QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nk70YGXPMnXwPhWW1tuBAAAHtcBOu+G69LpLHmP4nC4=;
	b=1arhkk7yCHFuzLbBazu2J0805F/WxdmuIIO46TBeAsBMv03PPI1YfKJUxiYOCbrh3mCN
	 ac6jSTIdv9DJoOd41OEAxTubkn00ubxpvAlH2R2SF1+g2qhY1DI15Vu6lcBTMuiT7NZwX
	 ZJQzw9Ox7bn01Gix8XC1xqAvecmlz4JZD0SPL2WjBhiXaFPd3lm51+/hCizFYIBhpMdzl
	 AAZKA/V6z9crlXBn9gJGjyMUk7CbSQ9dN2URQR4rHKUFD42kpxdZi06eeCo2dBdXxAP8X
	 igkN4grW8SnuOZpksrCnGzKwZ/FeEWwGds6MNPbT48YiO6dEI4rqYqZqlFH1y97g7GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2AG8W0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2D5606A334
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2AG8W0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6A71F00A10;
	Thu, 10 Dec 2026 18:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926324;
	bh=nk70YGXPMnXwPhWW1tuBAAAHtcBOu+G69LpLHmP4nC4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C2AG8W0MaDSbVYO5ZDolfLCxQMAbwtCkuNWBgPH4pj9Wn4X3lFdhmi/xuAOthwViA
	 J2PLjUkjYYm956M+tx6Cdlr6S25FBxHi/wlwIbSzRoBcpWcCduvP2oyxwPV1JhiTla
	 X1q6jpFUSKk84zi+VjpOJJa72QPIEbzudq853LFSisJC9mhcjeo+/3Wld9Ax3OIap4
	 GfJCs1+7mT4vt7dz/A4RhQXQwqnV51XH+0AWYWYMziIz+GTyxUBnPuROPNxNu3R712
	 Z5hjbhgsy3GSTRCvPcMczA9dZnyiVC7T1SnxK+BUQ6bRpgqDlPcRJeGfoqAz5N2/ss
	 Qd8I+CrvUPwEw==
Message-ID: <sashiko-outbox-261810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC ath-next 1/3] dt-bindings: net: wireless: ath12k:
 allow ieee80211-freq-limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Griffin" <christophergriffin05@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-b4-ath12k-of-freq-limit-v1-1-c20839fbc8f5@gmail.com>
References: <20261210-b4-ath12k-of-freq-limit-v1-0-c20839fbc8f5@gmail.com>
 <20261210-b4-ath12k-of-freq-limit-v1-1-c20839fbc8f5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:12:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: ath12k: qcom,qcn6432.yaml missing
  ieee80211-freq-limit
- [Low] dt-bindings: ath12k: ieee80211-freq-limit breaks canonical
  property order
--

commit b0924b34b5724e46955d31cf60b1289f9c49102a
Author: Christopher Griffin <christophergriffin05@gmail.com>

dt-bindings: net: wireless: ath12k: allow ieee80211-freq-limit

This commit references ieee80211.yaml and allows the ieee80211-freq-limit
property in three ath12k device tree binding schemas.

> Reference ieee80211.yaml and allow the property in the three ath12k
> bindings. The next patch makes the driver read it.

[Severity: Low]
Should Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml
also reference ieee80211.yaml and allow ieee80211-freq-limit?

ath12k_wifi7_ahb_of_match in drivers/net/wireless/ath/ath12k/wifi7/ahb.c
matches qcom,qcn6432, making four ath12k bindings in total.  Since
qcom,qcn6432.yaml sets additionalProperties: false without listing this
property, any QCN6432 DTS node using it will fail dtbs_check.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-=
wifi.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wif=
i.yaml
> index 18cd91e2728cf..3596c69e4172f 100644
> --- a/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.ya=
ml
> +++ b/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.ya=
ml
> @@ -22,6 +22,8 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  ieee80211-freq-limit: true
> +
>    clocks:
>      items:
>        - description: XO clock used for copy engine

[Severity: Low]
Does placing ieee80211-freq-limit between reg and clocks break the
canonical DT property order?

DT schemas list compatible, reg, clocks, clock-names, interrupts, and
interrupt-names before other standard properties, so ieee80211-freq-limit
belongs after the core resources.  In qcom,ath12k.yaml it is also placed
before firmware-name rather than after it in alphabetical order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-ath12k-=
of-freq-limit-v1-0-c20839fbc8f5@gmail.com?part=3D1
