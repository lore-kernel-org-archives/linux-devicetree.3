Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179993;
	b=JEh60IefQTmQ6uA7qZW4/CUTZ194WakWIj0cOqI6YcWTblW8b8XfSVBpKcP4BKfpENYF
	 DhKmw8gCwEwXLm4+k5X8pppmxszkST/9BPUF2rzO3HepcRk1rhY9NO3oCechgknuaRcUn
	 PcQVhJ7fFpS9Vn/3bnZdbk9AD2qgseJzHzxtLwC7YvtMTMCziC6Ay5LcIbSumVL09b7Y9
	 +LwXEkmyqv+NW0SHs6dsncshCX3GjbU/nam68PPw/bpcsk254jnWhJN/pGZN5VC27ErJr
	 wLuf7SbhKQ0da++8i1QZ8AG4fXm2m9PZ7+Mc1r/WiOwPs08E4OmKdXXtgKyulG5HhRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179993;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=txjk+j79AoC0R1ABlaD8PI7VX+/sp7LObjeL75UQi0E=;
	b=0cu3g0keaGX1io7j8p5RDiynAxmsTOyiupHS/OBAFJMFGQXQM4kHQ8posfkqjU06/O6t
	 3MRrkwfELqz89EaEIYoHgHAEIg3to9TYKrdHN5VLtEx3lmisdau1ybe1r2EDdcZ7hru6e
	 cpGOiHIObabvpfu2PazfFHWbopCvXDOmb2daY4263QPGQ/ec3y0WZfnbwMQQNf5BRonu7
	 rbIZxVKHdRcZHq/rEAOTe7o/xwngSR6t8mzCgsaBYTEyfvzUtZCvHHwAxpRh8WidGb8Yb
	 Vu+RoMCGbJgiNiJwAIUpv6q/fr8cE/euNpkWGF3rI52zgrH/eh0p7UzTFzRUcgY1kaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dawidwrobel.com;
	spf=pass smtp.mailfrom=dawidwrobel.com;
	dkim=pass header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=BIvTDfi+;
	arc=none smtp.remote-ip=79.135.106.24
Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE55E606A31D;
	Sun, 13 Dec 2026 16:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE55E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=BIvTDfi+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dawidwrobel.com;
	s=protonmail2; t=1797179989; x=1797439189;
	bh=txjk+j79AoC0R1ABlaD8PI7VX+/sp7LObjeL75UQi0E=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=BIvTDfi+97WyCmLi/oz0DckyUYmrLVKaOrtICRCz7ZDXrSBG+C4Q3N0gxrxRqA+43
	 pCeV3rYfauh0eMBQQhsUaF/9yVjH9juefpyx+9++tQJqhCNBo1V1eEkO1sgkVd3Epl
	 wMBojXVSDkNENOCdq+7FByPOCwE3e60ZGeWhQIM3rveOLL0OX3aU+nNMWiDyiVtClx
	 N4JwX3VpsWfsGEIiDhpP7/yrn4XWV6Oqjf0c+sGBP6driO99hCT+hietFw1Gn/odjU
	 TuEaPAKR2OU+w1dHVvYefmrzJxIZB2Nn8KHREmn46E83+IqyJQfL8QbE0tqiZb5GA4
	 MXlb/zdY7qYDA==
Date: Sun, 13 Dec 2026 16:39:41 +0000
To: Bjorn Andersson <andersson@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>
From: Dawid Wrobel <me@dawidwrobel.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jianhua Lu <lujianhua000@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 1/3] dt-bindings: display: panel: novatek,nt36523: add the Mi Pad 5 Pro 5G panel
Message-ID: <d27d430a-5de7-4250-a93b-a37d79d9c2db@dawidwrobel.com>
In-Reply-To: <20261207-sm8250-xiaomi-enuma-v5-1-6cac04b7cb58@dawidwrobel.com>
References: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com> <20261207-sm8250-xiaomi-enuma-v5-1-6cac04b7cb58@dawidwrobel.com>
Feedback-ID: 173987960:user:proton
X-Pm-Message-ID: bd84875db6317a1a16950af0e5fa12f989ec4e73
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 7.12.2026 15:16, Dawid Wr=C3=B3bel via B4 Relay wrote:
> From: Dawid Wr=C3=B3bel <me@dawidwrobel.com>
>=20
> The Xiaomi Mi Pad 5 Pro 5G (enuma) ships the same CSOT panel as the Mi
> Pad 5 Pro (elish), so it falls back to the elish compatible. Give it a
> device-specific one in front, so a later difference does not need a
> device tree change.
>=20
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Dawid Wr=C3=B3bel <me@dawidwrobel.com>


Hi Neil

This binding change has been on the list unchanged since v1 on July 30
and has had Krzysztof's Acked-by since August 4, but it hasn't been
picked up. It is the only remaining dependency of the DTS in patch 3/3,
which Konrad and Dmitry had already reviewed as well.

Is anything blocking it on your side? If you'd rather it went together
with the DTS, an Acked-by would let Bjorn take it through the qcom tree.

I will much appreciate your help here.

--=20
With Kind Regards,
Dawid Wrobel

