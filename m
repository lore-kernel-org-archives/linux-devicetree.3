Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187380;
	b=kgxnwb453HOKkYBvRA6ybdZVluDdnh2rlWC4DPO9vCUQ45mojRsrgmDIc4PNoZmQ8Q3K
	 QpZr4Ibt3QRNozs93KwHeWmXwB77cDvYC7oppG3eSIjaPmF/EINGpE7L5YY/oABqHs3ah
	 I4i0BqTO343/Nn/pQK9RjkIwX/Y/5XcOqOWDkDSm/crM2WXTGRbfWjOGrzofQJ+5GUnXG
	 /w6+BKymTqMRX1aTJf36loIHmf01hSci2CGSl22EJmDJUTtQcKiKS6QOnSD+hTYNqsRGA
	 0cH5xfrf85/i6MROKNM1yTSGL3H28pfolgQKz5Op8DP6X33dlsznvJ1vfNZizIAbc6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187380;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fBRQVLIw3SCtTsRS1fqiZ+pny1Q0vx4UipYA32gSxBw=;
	b=T8hyZwJBSoiPLX5mE4zTgrLF9/uHcOIqEKd9CHSTbu4dm/cY2yJb5sxNnWR0A9GAXfnG
	 3k9p/hOHkaZ2QY2L0A1NO3tuHLcsD3asPTDLEcGJ4X55OZPWtisjNjtMO5IQUdxbTcx9F
	 /OA7GhkZmLY9xH2vG79XId34sxcnVjM3yq7fCvxLdNnE2eWMcfI1t1Uxp+3rek/AswX3Y
	 smeoCPsYoQSo6jyRwvSynJGxet7ee2SFORxFAFLUFlV7e6/oyRBP4aR0G1KPXEUYOCX57
	 mVO3WnHE4NbUKFoZjxopasXHbNFzbAUbc9zQkjgxR6swi+yPC4c3MnbXoM6/9DhQ29w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=7x5c6ms6anby5l43iso75i5hca.protonmail2 header.b=Oc0tBHTv;
	arc=none smtp.remote-ip=109.224.244.26
Received: from mail-24426.protonmail.ch (mail-24426.protonmail.ch [109.224.244.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E611606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 18:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E611606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=7x5c6ms6anby5l43iso75i5hca.protonmail2 header.b=Oc0tBHTv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=7x5c6ms6anby5l43iso75i5hca.protonmail2; t=1797187376;
	x=1797446576; bh=fBRQVLIw3SCtTsRS1fqiZ+pny1Q0vx4UipYA32gSxBw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Oc0tBHTvNIMc3bp2cRI2ykoZ7t/nB3/rY5yoXOYizIVp+TCn3lalGV8HRbLW9Xkx6
	 SIWWWEbKw6v1E20sxzGvJA5XiVbt2pJW8LnrpZTzfYDh2tiaVNQGgaYY3085ALAsHr
	 INxLq21TWlKE7imWnY7izXc/sIHsKroz1kkic1OjUfNDGZUUJrJoxWjo97TKA84OuC
	 ap9pY+3ZHFf6/Z2HR4w89dvn0gNV4ItiYXNDTpVqLXbFxyoEJR52Mgqcbh46qMBrG6
	 SDNBiL+6JIOH4mwhjFGD4fj3ZHOJ+L3SVNPUlrWNTMBbrfPYO+3AHoIZ+gxA5T5uDG
	 Ks27hhmKzKljg==
Date: Sun, 13 Dec 2026 18:42:52 +0000
To: =?utf-8?Q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
From: Devon Openheim <devopenm@proton.me>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add Motorola Moto G5S (montana)
Message-ID: <V8Q7Hev-AXhjLsLnYFuvcPyXiKTdT2ktDgFEFZ8-rXSVGdfsSq-xEKWbATk2vcK6_yI_HSU94kyCYal0tmxrUAtJjfJZMBcsKUOgtvZV7uU=@proton.me>
In-Reply-To: <f05fb2b4cfa79492b21f20646d368e4a@mainlining.org>
References: <20261212-b4-montana-dts-v2-0-df7648bf1c51@proton.me> <20261212-b4-montana-dts-v2-2-df7648bf1c51@proton.me> <f05fb2b4cfa79492b21f20646d368e4a@mainlining.org>
Feedback-ID: 195534043:user:proton
X-Pm-Message-ID: 7f702147ce73b1bdbd80eece7e2e164355f3087b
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

> +/ {
> +=09model =3D "Motorola Moto G5S (montana)";
> Is this booting without lk2nd, should not be at least qcom,msm-id=20
> necessary?

This boots via lk2nd, which matches the DTB using the standard
compatible string rather than qcom,msm-id / qcom,board-id (same as
other upstream MSM8937/MSM8917 boards like msm8937-xiaomi-land.dts).

> +&usb {
> +=09dr_mode =3D "peripheral";
> +=09usb-role-switch;
> nitpick: one empty line here
> +=09status =3D "okay";

Will add the blank line in v3.

Thanks.
