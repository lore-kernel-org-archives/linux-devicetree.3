Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941594;
	b=MbZC83HpLqi6xe669K8V2pxn96Thadt+ym2KbQGqZEyMIAdo5lP2pOZxQCqzdD474+8T
	 1pBwcCEPpp8uHhtVxZP2XnuAiytyq0JfbI3mZttBJXS8/P7DMiiz+J9WDDFvDHVBSjFXF
	 zf44OpYzm9kWO50dEEE2goeaSeeZNKqH++qu3E3bSE27D4vlwZi/5Z3PYqmE1VZbJpTlx
	 zYiaFZ8n/x2zhc0+oeg0QDGbO5oLk1c7h7aBfUaqt2XdFJc4U+F6l6OcbbguCpYya6k2V
	 C0UtoBcVTk28pr5ft71uuC92x/MaZ4TDt3TM9+3UBLaaj7wt7pbECzht0jqTTNRaJ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pf/CYnVKqxLtjuioKWjfZ55/Iq12JCnPRjLwmTFhfhI=;
	b=FbB1Y4PKUN4k0Offxtc2550p4ErKyf9a3Cbn7ytJ/MBd8OXb4hl9GA3bZwzCtf4sKRNj
	 KxB0fNZyjUo4kvq7pkWPaCU3qz0eJFkUWzsKPxDu+R1ONT6mLVekTr0+D1nI5crrmwCJi
	 txjRoDDBK4kU8DsPWHTWuGYXdpzv1hh1jUfLcaGYxyGYEAEAADFNJPspnKnbK9OL1N1/s
	 TznGOY7ZBefFbz8/CbM6cLA0Ere6qWJc2cGV9b6ekDuGKAwJfqQDFwgPu0XsGla6fRQqD
	 9lS2lLHZf7ivAdHyqZJlsxCrBB9Kjzr6z8jTsHE0nfhXqtGZ3q2CdQhZ+KyoRtqxctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8pjaOQy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB01606A31A;
	Tue, 22 Dec 2026 12:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8pjaOQy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 861EA1F000D9;
	Tue, 22 Dec 2026 12:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797941593;
	bh=Pf/CYnVKqxLtjuioKWjfZ55/Iq12JCnPRjLwmTFhfhI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f8pjaOQyMML07JH+9nfJLvHpf4a0nZ91lSxNFPLR9iz8oby9zfa57SP04EIyE7kn/
	 PQfBj2x2e1BUiEAdfmX5gfde3TnEoYKVOhIqPPskJYeqZk1pH6h91d/4MEUXtxVyaL
	 Vb80AGXtf+G++BbUB2gIlGgCI3erftX1K2NOT39OVBBGYbVhbrKdHEiRNFNSWggPDE
	 5rUwFvv3hmcDSroyCTSXTzbh4et8kUD158k6XflLh/caeBS0ZqHxgwZxFRDzThNO+B
	 O6Y8VGhgl/LUWMo7LnEk/y3MuMy656E3DLD0s0tKfJL4Uj3GaHd1IiG8nOu/NknOf3
	 Y86ut/69T2RsQ==
Message-ID: <sashiko-outbox-284245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: kalambo: Drop absent thermal
 zones
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anuj Tripathi" <anuj.tripathi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-mahua_kalambo_dt_changes-v1-2-021a4fa31b3b@oss.qualcomm.com>
References: <20261222-mahua_kalambo_dt_changes-v1-0-021a4fa31b3b@oss.qualcomm.com>
 <20261222-mahua_kalambo_dt_changes-v1-2-021a4fa31b3b@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 12:13:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: missing Fixes trailer for Kalambo thermal fix
--

commit d2cf74b9b46a57398ec8f1bc160bb37813e1687c
Author: Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>

> arm64: dts: qcom: kalambo: Drop absent thermal zones
>
> Kalambo does not have tsens2 and tsens3, so those nodes are deleted
> along with the thermal zone nodes that reference them. The GPU zones
> gpu-2-x and gpuss-2/3/4 added by Mahua are not present either.
>
> Also limit tsens5 to the sensors present on Kalambo and move the
> gpuss-0/1 thermal zones to their Kalambo sensor channels.
>
> Signed-off-by: Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>

[Severity: Low]
This fixes absent thermal zones, non-existent tsens2/tsens3 nodes, and
wrong tsens5 sensor channels inherited since Kalambo SoC support was
added.  Should this include:

  Fixes: 5200756cf5af ("arm64: dts: qcom: Add Kalambo SoC")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mahua_kala=
mbo_dt_changes-v1-0-021a4fa31b3b@oss.qualcomm.com?part=3D2
