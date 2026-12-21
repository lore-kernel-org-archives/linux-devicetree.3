Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839978;
	b=2gOFg0DxqCI7la0SjMIxUALLNYw3cgehuGhG0zSGW/X2ZEMc/4UqSEK7n8pqbmIr/Kyz
	 ylpFaxI5404UzatD16Ce+bEzS0+Z1tbTxZu70UeRsK6sK8cFXmqFMNCqDlSXtb5PaI+HH
	 RKjbidlBZZE1Re1R4la/xoVR3crnRpxCgsq87dnuHADfzkVqD6nmglmKFzTYGf+hzMRgo
	 6yVbMhklxGGn+/BN8dvfPzx48FlCujLctXQTTWiD+xkFFXnHnndqdW26NEaaiLpAqJtk9
	 FKuhTTcOECAP7mNWdKXwzxxzesqMf7flZHVIJIpuCxtfFGJAfICvcdZxsB24YZi7uRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5EAv9swRVbvUbNVJ0hS2bq0gxwLRrkueI0lUmvoFzPM=;
	b=pq/B5m04zhohMJn6ZnCOKT9H7HvxsJEQDf824beCxk4yr7amzMc9q29+6bwCAbAice4W
	 z8J7hBzQcEdSDEdT2nGSYWAOT5Gvj5bBvLJWHDr6dD2vIVzIoEMDF3unSukPVFIJQAQVm
	 6TkkTJmMDJxgPAgsn/Rnb/yVTVDa87VsZ3JvToCS9oQcIne2St38Kxl8ZEem0FFAc6omS
	 +7Cjca46JWm08gjTyEhlmZGLRM+bXFXPgzVyXdSavP5dL4ae+TuU9M9Nh4/451+KzGgUH
	 VYyfz9htv6oeLlg0DakQBZr8ooKoCorfawNIGURQam+ixdmsTGrU14tP02uJqZwM86w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBmfdSeQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D280F606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBmfdSeQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10E201F000D9;
	Mon, 21 Dec 2026 07:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839978;
	bh=5EAv9swRVbvUbNVJ0hS2bq0gxwLRrkueI0lUmvoFzPM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EBmfdSeQYU/GfEz/nzq1DlPM8CiW31Wlx2FDLs6V3miACvAZKWFrDsRLcd/uPXRKT
	 emzDfBt5x7ZXDUZKQsiaqrhHqq40ucSvs8Tbq+EBi1g5USx4KiWduILGq0Nk7uheBG
	 fPD0iPwIRv5oVjfu3FR5QQ5JhuyS03kQVrm63QzvQau85QEy+B4pvC0k6YuhfjKqat
	 Eh5LKit0okpT8XYkML1N3+sqpB0foa4m0rWlK+fSzEKIaUIJirFIyWLbZxeaOzjw5B
	 +IlPq4wqybIMQ9v5MLez98FkZM5/KJBY7qWPe3QPfd2zxK6ZDlqF2CmAO6Nui2D3dy
	 cQ48OO4N+PMqA==
Message-ID: <sashiko-outbox-281162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: sdm845-oneplus-fajita: Add the
 battery's design energy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-fajita-battery-energy-v2-1-1bc32074e754@enser.io>
References: <20261221-b4-fajita-battery-energy-v2-1-1bc32074e754@enser.io>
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
Date: Mon, 21 Dec 2026 07:59:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: missing Fixes trailer for
  sdm845-oneplus-fajita battery
--

commit c907726f9dc54b281af86c5173673a9f1803fb22
Author: Erik Peterson <emcp@enser.io>

> arm64: dts: qcom: sdm845-oneplus-fajita: Add the battery's design energy
>
> The fajita battery node has charge-full-design-microamp-hours but no
> energy-full-design-microwatt-hours. bq27xxx programs the design
> capacity and design energy into the bq27411 data memory only when both
> are given, so it programs neither and warns at every probe:
>
>   bq27xxx-battery 10-0055: missing battery:energy-full-design-microwatt-h=
ours
>
> Add the design energy: the node's 3700 mAh at the BLP685 pack's rated
> 3.85 V is 14245 mWh (the pack label gives 14.24 Wh typical).
>
> Tested on a OnePlus 6T with a bq27411 gauge (DeviceType 0x0421): the
> first boot with this change, on a 6.18-based kernel, logs "update
> design-energy to 14245" and no warning; later boots, including
> v7.4-rc3, log "design-energy has 14245", and energy_full_design reads
> 14245000.
>
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
>
> Signed-off-by: Erik Peterson <emcp@enser.io>

[Severity: Low]
This fixes the incomplete battery node introduced when the fuel gauge was
added to sdm845-oneplus-fajita.  Should this include:

  Fixes: 12dfb002ca01 ("arm64: dts: qcom: sdm845-oneplus-*: add fuel gauge")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-fajita-=
battery-energy-v2-1-1bc32074e754@enser.io?part=3D1
