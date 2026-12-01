Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115314;
	b=M6nqY05tbnL36XqD47ZGNbm4wWH8XNCg28HsQ7RPKn6ELahecQkcvKfpxeJwkmWUf5jl
	 KatGjS1GlYqZoPG/Q+oZ0DsAThScK2mMIkLelQaKtwYgYIni6WJG3adpRsgqDGYLEG4t5
	 p8I24wFUf04915ra8Wls2ltj6b5TzI48rxuDoFzZp8isYs3dpEgAY0sNSB+UZhX28Bj8V
	 eZYGrx3dCYwZpyFarf2dBW+Wpn+a5Y75eJVotz61DpUskLuEebQ/gWPFeM0DcggvTaiai
	 ZcTsgfsk9D2swjyfULAH1fq8Q/Mrj54ERnebL/OS7ScNA4zR7AsA/NQoKN3SC4kzISw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115314;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=SZuNP7o3L1ix7ZZ9oGCkhcuuZ2lp1ZlBJ+RZOLE0hiw=;
	b=NxsO2L4ElwOud0pEEFuVog87OlnOkTQpQkUHqykHDcA66xce04PAdcwTl6pfURAqskTn
	 +hZJ8fzicMgSwmLjTM/KFRiHWpOHsMSd3rpWG70qFvehiX8P7r6fWajlMstmViN6OS35k
	 moXss4EqNzjuS8RRmFdcDyB5PtcgS00CXECEi4b3oDRNWMfRkqLfnXhTtTCcTGWORdK1B
	 HgLM6bjOPm4qLJxdeTpmYPAkZZRM3L4yIwrw9Um8KUZV3Dh/omom+dmCwWUULre2VYHiF
	 eMokfEK5IOn4ySSqLp5B355RUC1JGFeoVkX+46NHSaXLUlw3POmMInAJMBqaSgULjpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=fqTamfbN;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDD4606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EDD4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=fqTamfbN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796115311; x=1796374511;
	bh=SZuNP7o3L1ix7ZZ9oGCkhcuuZ2lp1ZlBJ+RZOLE0hiw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fqTamfbNrrcPxauXfoJMgHzo/4fn1iJqMMG3vB6/lC2umQMCFW8vgT6Et8OoksBKY
	 fQ2OSCltp+a+wZaGeEaMhyvujYU2JSQxzngt23GNtl6NgGSrKWgqpoEr5ZxTm30taB
	 YLaJXFzXYwTgiiz9S3+hgLcfyk8ZA2vzsa7TeECIGT01MxPRcG15W8YsHNbb4im0Bq
	 kJ8C4VAkasmT8yFA0v3D7l+N1y+IO0srdo+hj7xxlIEP/oA6XRogrXs72Z4ARxIuJH
	 BUZ853yswqkU/JFirwB1OpTRoe+yzxSP2u/Scu1kTX7Q2QQREuR8lDPIk7aMVkuzAp
	 FIJjojZdCo0Sg==
Date: Tue, 01 Dec 2026 08:55:04 +0000
To: iasnezhkov@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, leilk.liu@mediatek.com, me@adomerle.pw, devicetree@vger.kernel.org, linux-spi@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible for MT6789
Message-ID: <7OBf8-EX63pSAPtqHY5XnBUbcG6tlajPzw45yI-jcCFLyElAXEW_Q_htwmvm3IEcsqPdThsKP3EabLGgsLIO88SSCwdDVxzrNPLLgB3F-Cc=@protonmail.com>
In-Reply-To: <20261127030542.11696-1-iasnezhkov@gmail.com>
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a5123a458b613cb7fa0b570eb948c1842b30529b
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

On Friday, November 27th, 2026 at 5:05 AM, Ilia Snezhkov via B4 Relay <devn=
ull+iasnezhkov.gmail.com@kernel.org> wrote:

> From: Arseniy Velikanov <me@adomerle.pw>
>=20
> Add the SPI controller compatible for the MediaTek MT6789 SoC using
> mediatek,mt6893-spi as its fallback compatible, as MT6789 SPI is
> programming-model compatible with MT6893 and needs no driver change.
>=20
> Signed-off-by: Arseniy Velikanov <me@adomerle.pw>
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman
