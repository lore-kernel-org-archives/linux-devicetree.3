Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809343;
	b=LZJwk3ulRIu++CL4fWZPx8PdoNJfVoLGE5GSEWV+jZ/zvivFBkkKN6ptZhcJPgA3Er1u
	 qBx8rlRJrGUhRcry27SD6ce8EiWFC/ZizAI+ztm5LyebmR4pBCfjrWF7JTVb8OW1Hj30I
	 NGX4FbRPw+87kGW3QEphITsCIaThrlrYJcOsuW5jxqMkJHSFFcPk8yfbEqpPjvmrI+95G
	 +xVW5HuPK3qKMR6c+35A39NMel7w283ObBOD88+BK40VZRSyHoRIu3BZKd5jJKyYAZf84
	 TWhVSZUQXaG6OCOTau9llMHyMM8G9Dpk/r+C0pyu/hCjVcI95WOYkHlH7CuyrzfvACA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qvif8KTRli6OCHM9Bkk81yz1aNTAiEo0ZTMWMwAqhY4=;
	b=FMkMVRK2sMDBwhbxaEmck6LxNoZjDvq0nnJLISOZ9W3rTsnqhVA+qr5RtG0CkBX0/5MA
	 tLVcsqPn70wGT8DCQ+4NoZQWbTyZRMuYezC4UFb+tBnY4KRrvkSrLDQX43/Ik88FR592h
	 bQwhAyODxiChgYmcloesjBguZ66q5g5tHjzjsvHtVD4hu3cOj4mixm4HTTVGbPCBAp2Co
	 0ac41J+4+nLvKDEFAxMtSPqcKcd1LuA29MYoMKMAw9uoA4Uba+z1+Aat5OBsfaEIG6fbA
	 6/+NaaaTm8YsgV1mSyeT8nJ8UINysbL8U6sP9XY1QCPJ8DqZxIARNxCFQSiK7f2jU4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRxQtia8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C77606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRxQtia8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34FE71F0092B;
	Wed,  9 Dec 2026 09:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809343;
	bh=qvif8KTRli6OCHM9Bkk81yz1aNTAiEo0ZTMWMwAqhY4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BRxQtia8U8OuRX1oTFRult24ND6MBB6g8vIPbPOIM1ALMjYaWxjg2iX+4OufsF/U7
	 QWm7LMKAPisRRvl0BJi8RjsMNlBkm4h3uf8lYYwpCRroSGO8ALI+KDT9S2jQfNdmxE
	 Hnvh2M85tAwTVshkZn/G2YrcvXZkoYxo7A3V6wxbQAD/Hq+SCpcd758HnZz4CCMeUJ
	 d9g9HRIVu04BLmdDoqL3B/dqEWSryPMaNKW7NnZ7AgRRkO5DRFSdDTOzNfxxvcrX8f
	 9/TskULYT0yHUV0L32+mnlzVwIKSVqs7BasQnTZRuB6sE/hOdLuD+F/gtIlduoCOA6
	 MV6+4N6fkeCSQ==
Message-ID: <sashiko-outbox-258424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/6] dt-bindings: thermal: thermal-zones: add
 hardware-binning trip properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaurav Kohli" <gaurav.kohli@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-thermal_bin-v4-1-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
 <20261209-thermal_bin-v4-1-5edbbcddbca1@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 09:42:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: thermal: oneOf on temperature breaks DT ABI
  compatibility
--

commit fe6fb4237ecd855cb30d3219e3115e0045ecc413
Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

dt-bindings: thermal: thermal-zones: add hardware-binning trip properties

This commit adds the temperature-bin-millicelsius and thermal-hw-bin
properties to thermal trip nodes to support per-SKU trip temperatures
selected by hardware revision bitmasks.

> diff --git a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml=
 b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
> index 72e419124f982..f98e40a19c564 100644
> --- a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
> +++ b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml

[ ... ]

> @@ -179,8 +233,14 @@ patternProperties:
>                  The active trip type can be used to control other HW to
>                  help in cooling e.g. fans can be sped up or slowed down
> =20
> +          oneOf:
> +            - required:
> +                - temperature
> +            - required:
> +                - temperature-bin-millicelsius
> +          dependentRequired:
> +            temperature-bin-millicelsius: [thermal-hw-bin]
>            required:
> -            - temperature
>              - hysteresis
>              - type

[Severity: Medium]
Does making temperature and temperature-bin-millicelsius mutually exclusive
via oneOf break DT ABI backwards compatibility?

Any DTB using temperature-bin-millicelsius must omit the previously required
temperature property to pass validation.  On older kernels,
thermal_of_populate_trip() fails when temperature is absent, causing
thermal_of_zone_register() to abort registration of the entire thermal zone.

Forbidding temperature alongside temperature-bin-millicelsius also leaves no
fallback when no thermal-hw-bin sub-group matches.  Allowing temperature as
a fallback (via anyOf or keeping it required, like opp-microvolt in
opp-v2-base.yaml) would preserve compatibility with existing consumers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-thermal_bi=
n-v4-0-5edbbcddbca1@oss.qualcomm.com?part=3D1
