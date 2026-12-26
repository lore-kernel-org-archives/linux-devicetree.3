Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243987;
	b=wdAnvULyw+QJrLnNS3+mGglsfP9Pu45fhxsLn2syKDfeEGYNZcZAK435lyE3US5vMVeP
	 jz9aIoztsUNzQ+XO/puQnke0fPByFKNTVS+3dPWweEyxkPQq0QTPlWeulXALnkoixGviE
	 ZFIBViNnVGu5dxweu5Bb6F7kqEk9iBzxhAkpvbp8byKis0zrZUm3bCYKgP853v6z7uoeg
	 hZRMXtIVPjyMvBuFFAA8R6OIIxzokrxF6eBdY8Rw6rqMQc/L3fauJFUAZxHdd8EG8baWX
	 PnV7GL4AWDCpaPZAp5ns1eScVUOi2OyBMNBN2BX+e9ZOzueRImhRXB9y0GzEaBiT5yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243987;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=ugJ/bCAiRjWKlhZNvZGY33M2hq8zWgifutjIS1uIPCo=;
	b=aqDvuJQM9/RpYvaW5BCq5w8eOoWVt75eJ3jZMZ/0C8xabB14MFfts3qo3wO3Lb8N7N2U
	 q+wNJvjdo+Th6Vs1idSdrOTpdF36SA+xU9pORIrk+jhSnRH27PhXCcLbl3SAZwSOq7JKI
	 hKpmfrI4RPrtDbfMizy3QQ5x/fYSva9zsbMV+9j2czizQ3gUfhlmj9gnJ4+lxg92zo6jQ
	 Pq5czpz9uuM2iUEmrT88cu3+Sim853xOATQR2nD54lfhD6eMqxI+yYTz88rZ01ukfDclS
	 cHESfaiMkHns2JcoP1DuOiWS8LfwsuPMHF5aN3r3x0Z5OowU7RtDTTghHaUosVkG/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=EURlYVb7;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13950606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13950606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=EURlYVb7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ugJ/bCAiRjWKlhZNvZGY33M2hq8zWgifutjIS1uIPCo=; b=EURlYVb7LhePsycPrO0nkRRxzy
	OlJtFYB2376xzfR3H2u4A7Zf1VI4P9Q3yX/pZxtBKCrTvgG6skeF+jcbiNnj1MzZiPykpQ/sRwct3
	RToH9tOwGCFdyETvtsD6PiaRWRqmOsn4sQh4JwfRC4epEBy1uNdIUkQ7GtNiEg1cyKS2ChUGqvOG4
	QM19G2E4TLsF7G9dpH2EWLst9cTDFLyrJKdmSv/034ieNLPs+L6WEgUVRkTKm1pkeOjFwCTJ1u2Rn
	qQ/1trdAa1GEzGPDl5HjS0qB3qVwLhK+kO82KH/RDk6UN0Uhz+7i0eCDHT5ackrKJkET0KLYrYTo+
	WCi7SrqQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Krzysztof Kozlowski <krzk@kernel.org>, Ruiqi Liu <Pnut@vip.qq.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject:
 Re: [PATCH v2 2/3] dt-bindings: soc: rockchip: grf: Add USB mass storage
 reboot mode
Date: Sat, 26 Dec 2026 01:12:59 +0100
Message-ID: <d-V1uWSyRfGFNDGX-RCaHg@sntech.de>
In-Reply-To: <tencent_8947A8C2DDB05D9D71F3492E205903624808@qq.com>
References:
 <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
 <179818817042.33409.33747274689612406.b4-reply@b4>
 <tencent_8947A8C2DDB05D9D71F3492E205903624808@qq.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Freitag, 25. Dezember 2026, 09:58:39 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Ruiqi Liu:
> On Fri, Dec 25, 2026 at 09:42:50AM +0100, Krzysztof Kozlowski wrote:
> > No, ABI is not fixed. Whatever bindings U-Boot contributors wanted, they
> > HAD TO consult it with Linux first if they want that to be ABI for
> > Linux.
> >
> > rock-chips adding some random ABI bypassing Linux is therefore not an
> > ABI for us. Even if it was added in 2016.
> >
> > You never responded to comments, so I need to keep repeating myself.
> >
> > I will not repeat more, just NAK.
>=20
> Hi Krzysztof,
>=20
> Apologies for sending v2 without first replying on the v1 thread to
> discuss your comment.
>=20
> Understood regarding the DT bindings ABI policy; I will drop patch 2/3
> (BOOT_UMS / mode-ums) from this series. Before sending v3, do patch 1/3
> (rockchip,rk3588-pmu0-grf) and patch 3/3 (rk3588-base.dtsi pmu0_grf with
> only the existing standard reboot-mode properties) look okay to you and
> Heiko?

you'll have to drop the UMS part from patch 3 when you drop this patch,
but otherwise patches 1+3 look fine.


Heiko


