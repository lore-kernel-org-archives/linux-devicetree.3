Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508600;
	b=c9yEub46x/6z8BwbktPXqKBl663p4LmrAU0fiXC0gqOgKR+aiUx4Usd+tcAPe6mmSEX5
	 BcqKfLtLEqM8qU3w0cINcTUFUyFaNk2G3DOR9clLaTp3/ugAtfZOqnamOG8g5IFUHq2Uq
	 n1mwWZncqOk2GsVpP2M3MXystkKTX/HKTN1Lh5PzOOYjy56fsCMMffCA4B+sdlXN7VXyY
	 H+W4BRdNjG+6v/Ps61a5/TYRkSVsEF30ipjVuoBDQdo/7sp/qUGDIA9YuOGHVLjb5P05P
	 BYeJbMm0Yyta484cJJsvujJr++u80ieB3pM1olrQrofnkrdt8wudVfUyW2sA6gLpsHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508600;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sCouXozGUxu6MGhHV2ZiZYyCl1GGVe3KiYLFRlZLXDo=;
	b=TwFZTig4j318ohcdUmPSYCn5qCd8c37HmSzW1iWqAueLaRZJedLNwytfCMeqS2DROGeq
	 6kAftt/kQ/FBeiJa9+Mn+Xf6qKZLWkSqkSrBPHojuieIscanUNtHzfF+S0Rk2bh2yXG4Y
	 jgJv/6nHa59uVhIV357adMYJj25fOrYoRzf7cA347EBSakK3JYzmBjqexzTTgx9m5AzSO
	 ExkbxkcsrICdAT9NaghnzbRxUb6pWxVYx+va23Mz8d8toVXVbVrw/8bS6G77b4BFl6nFE
	 wawotPK+iK0j+IPK1L13mPFEVm76GAM/wqyrGhvmsC/WcslSB3QIZie3kEqVl8/QM9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPKxeFph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348EE606A31F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 22:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPKxeFph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A395A1F00936;
	Sat,  5 Dec 2026 22:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508599;
	bh=sCouXozGUxu6MGhHV2ZiZYyCl1GGVe3KiYLFRlZLXDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oPKxeFpha1j5AOA2LkQghXFEtnk3WGMXumQdHwhz4TWpGesMREYmfb0ZfEpbkyg2u
	 cqJyp9WmLWScHlKT+e4W9bPNtQVOP3LmgWX6iGBm/KybkG/6vehXwTvXuGoPZfETbY
	 x9N9FDJ7OmpcUPK1HuV0pMuRJJrV7LeYz9aMak1Jdb0vCqpWrdeCP/jKSryxv1lpXh
	 5QxE6XKwWc1wl0vOot2dMN+TI6wiTFim9YHBB2cRb4hz2/deoAwQDMIsVerm1D+Dt8
	 mfQcxIuJNFduldiW3o2lVaxdAzO2Kj8yBFmoxH8VdGcXbhB+vlPX1HFB+YT59h3Qeq
	 eCT2gQhXrosdg==
Message-ID: <sashiko-outbox-251956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung: enable remoteprocs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erikas Bitovtas" <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-sm7125-samsung-remoteprocs-v1-1-0388e5483ecd@gmail.com>
References: <20261206-sm7125-samsung-remoteprocs-v1-1-0388e5483ecd@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 22:09:59 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: commit message omits venus firmware-name
  overrides
- [Low] arm64: dts: qcom: sm7125-samsung: omit qcom,gsi-loader on
  enabled IPA node
--

commit 930ddcea4e803ccea6e1ecd4385e25ded0c11545
Author: Erikas Bitovtas <erikas99876@gmail.com>

> arm64: dts: qcom: sm7125-samsung: enable remoteprocs
>
> Enable ADSP, IPA, MPSS remoteproc nodes for Samsung Galaxy A52 and
> A72, and list firmwares needed for them.
>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>

[Severity: Low]
Should the commit message also mention the firmware-name overrides added
for &venus in sm7125-samsung-a52q.dts and sm7125-samsung-a72q.dts, as
well as the memory-region wiring in sm7125-samsung-common.dtsi?

Venus is mentioned only below the --- separator, which git am strips
when applying the patch.  Also, venus has no status =3D "disabled" in
sc7180.dtsi, so this patch overrides its firmware-name rather than
enabling it.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/a=
rm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> index 59ef4921f31e9..d432a49d44ea6 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> @@ -379,6 +379,10 @@ &dispcc {
>  	status =3D "disabled";
>  };
> =20
> +&ipa {
> +	memory-region =3D <&ipa_fw_mem>;
> +};
> +

[Severity: Low]
Should &ipa also set qcom,gsi-loader =3D "self" here?

sc7180.dtsi does not define qcom,gsi-loader on the base IPA node.
Documentation/devicetree/bindings/net/qcom,ipa.yaml documents omitting
qcom,gsi-loader as deprecated legacy behavior, even though
ipa_firmware_loader() still falls back to IPA_LOADER_SELF.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-sm7125-sam=
sung-remoteprocs-v1-1-0388e5483ecd@gmail.com?part=3D1
