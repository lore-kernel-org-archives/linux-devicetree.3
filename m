Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577818;
	b=llSLQijtyg4J47kdA2WSordPE4ACWTQaJ2RWF0XxmbCR/PdFodmZdfI54HCCScafr6VG
	 NQD2ursCpuxX75L8DkDwm3WvzC0dS5H3nfJUrShZtZGfSDZFW5IzRQHK9i4f78wN5suGN
	 22B6UjWifrpIFUyqXjVWT+7Q7+kyMHduM6QoZTwP4oWsHDnuOi5Ak4RZ/YM3mM9jLOYF2
	 Q8meMnAUSIRAaRgs4F3dr+cHTQgrHgC+6rSjj4wV1++nV0Xif3cza6QnvqoCqSYOtZ1js
	 dXFeiF6XN3snFFuJJ68ZBIuvpHwO+5Faq7mlhMQC8k/wVGdG1+oejEN9ZWn/8ovzX+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577818;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MH9x3fwkcDOCuORI1WIBZeRZWjaVSixLMat/53M0tf8=;
	b=SaqoOBV01YMoNgBKTiRJFJffBol3PacnrOhkcDDOOX44UKUuLjHdatk+7u3D1alqOB5w
	 xBIbNDOKp3AORrpqJey4YYONhZK1qSvkgpWLjZYtxqUVkuC11b6TGERP4AW1zEQxwNAqg
	 XHzrnkiKV8kX83CtW8WeJPk96ayEGwUQoL+5WK4crJKnmvl/3uX8IDZW58oSprxck5biz
	 ciI4Z+2nin2iGB42ivpt4TKMrzbTm5Y+xSbiLghU+sWjjmPWKiPznD70HE6t8oJNfIC7b
	 Hm7HRoVKKGZSuITfi6pP/VKAPAZy7d5Mfkq2e8MZKz5yGkn54EtdDoLzuTD2BpkGIyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtU0s4mr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65428606A326
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 17:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtU0s4mr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1091F0092B;
	Sun,  6 Dec 2026 17:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796577818;
	bh=MH9x3fwkcDOCuORI1WIBZeRZWjaVSixLMat/53M0tf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LtU0s4mr8FSo5qyBJqw0EDfoUQP/Yy3wqdDS5k9Y62hitksJgu/g+BuDnJQoPuor2
	 iJpG3ZcFNtmaIdXlYQihXUU/8cZum8mbzbZvTDgjQ/bAYR7pntZXjmaJpZBhmptDwo
	 hIFNoKWela6uzB0BD8wuYlzruDIW21YCg72EpIUi9V3indGiaPlH9pMADrWBoFL6sH
	 URXqX9vLbA7WlL0sA2eQba02ro60OHG++OUJvqoJbXFsMikfHBemD0dA5tHE1t9k9h
	 8azaxiwEoX8yy0sTFFA+FGTPBKkRCc0W2RML//YvWYMpCd6BMNVjpdZ8fWTiittJDc
	 Jz5rrguSf62gg==
Message-ID: <sashiko-outbox-252641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 10/13] dt-bindings: net: mediatek,net: add
 ralink,rt2880-eth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205172152.3142989-11-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
 <20261205172152.3142989-11-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:23:37 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: net: mediatek,net: omit wed-pcie/sram/infracfg bans
  on rt2880
--

commit e023b0927272cfeb67ff72fb1ca87c8bc9f3b836
Author: Ho Jie Feng <hjf3108@gmail.com>

dt-bindings: net: mediatek,net: add ralink,rt2880-eth

This commit adds the ralink,rt2880-eth compatible to the MediaTek
Ethernet binding, reusing the RT3883 limits and the Ralink ethsys and
WED exclusions.

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Do=
cumentation/devicetree/bindings/net/mediatek,net.yaml
> index 5c3ec3b3a4833..97eb4229dec8a 100644
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml

[ ... ]

> @@ -475,6 +478,7 @@ allOf:
>          compatible:
>            contains:
>              enum:
> +              - ralink,rt2880-eth
>                - ralink,rt3883-eth
>                - ralink,rt5350-eth
>      then:

[Severity: Low]
Should this Ralink block also disallow mediatek,wed-pcie, sram, and
mediatek,infracfg?

Its then: block only sets mediatek,ethsys: false and mediatek,wed: false,
so dtbs_check will not reject mediatek,wed-pcie, sram, or
mediatek,infracfg on ralink,rt2880-eth (or the other Ralink compatibles)
even though RT2880 has no WED, SRAM, or infracfg support.

The other non-WED SoC blocks in this schema (such as mediatek,mt2701-eth
and mediatek,mt7621-eth) explicitly set all three properties to false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205172152.3142=
989-1-hjf3108@gmail.com?part=3D10
