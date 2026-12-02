Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225875;
	b=nAK3KDicFMf2Eqj9gtoSGEYd15Msqyz9IYoDN/v0MkQx3WxW8B+PrZ/7qAUTNlQQ1lGv
	 2XKkNBl8qldJ8hWmA4eUkD5IpG8zGRe1Z3Rhg7mYz7KPT891IwY26qhJDxHSxBQeUEWyF
	 Spc2Oig/q2jdvRBjaKhCEnn3zI7Vh9Rd+RQajctoUkR73CjX7p/5CkTk72EHSx4+un4jW
	 Ccqr/il5X/DUavsa4aPJyYkjzoxDFXsnny3KlxK7GWzM0Wf/8fcu3o1SMzMeYCc3CxJUN
	 h8RtXCJStWdo8CvajwXB/iOSLxrJLr296pVVhsyuFFn35zqluQV/9tdnK4qRtrmr4QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aCWyK9XLgt2ZOxz6YK8gzBeC6QVl1viB0TnrBqVNGjU=;
	b=UBNzrqbTVSFK3oJxcmaM9fClSANdEr1xVsbm0qgvHBVGsOYk25SnyBWYMprPdBocCOcq
	 DOT6mMBcgX+t4vkfykDxO97Z3PKyXurBh+tkQa0SV1muXuB6Q/S729yb1ripsO1F6YNWv
	 amVKpHAqb357vKQSZhvpRbdnaQddCWyq2z4tFQPP+8/WyM1OC2M0cz3kRK3NY5bNwh4c6
	 Mpr8Lu96vGwUTbrv/tHvGyPfBGoCW6sH6jCQnQ/zxHgnOVwUi16o+nrEzeK8L3er/FgP9
	 MKx4FzYT5s2EvkKQZ/qP1bLUFelI2Q7eB6hwJEPro/J3Gr6yfIiIIH3xDIrwB46jEFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edN85CCv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0853606A329
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edN85CCv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36B31F0089F;
	Wed,  2 Dec 2026 15:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225875;
	bh=aCWyK9XLgt2ZOxz6YK8gzBeC6QVl1viB0TnrBqVNGjU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=edN85CCvFunN5ojB43DiNStyS5fSzTpdKUSpzFZDyBvweloUHxUv6RLchPd3M5V7L
	 E0ixPTtgOzjvw8BmLYABmG7uuzwDNOlD0XUaQzwsQk2V04fsJcLuX2xyG4p0hRlYSq
	 Qo9ZlysfeKOAgYBtk/CFgYlKcj6+8AIEGi3mgZEs68l+7kc9dRmfGie+OU+BXAoYHQ
	 7w3z+7z6omXyByqJS853TMvJ/iV/CbZIYX1UJvdqO9K1FszmSL8EUF+mDbQghcxsJB
	 /CtrNQbRQP2xMrthiavZhzcX4VBDVsK7GELhnesvj9A2vAzBD0/tklzCp3dgcOjrjx
	 oAv5sHKAtOkFg==
Message-ID: <sashiko-outbox-246116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: arm: qcom-soc: add Seca to Qualcomm
 SoC names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202-seca-base-dts-v2-1-43d1951f68e7@oss.qualcomm.com>
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
 <20261202-seca-base-dts-v2-1-43d1951f68e7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 15:37:54 +0000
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
- [Low] dt-bindings: arm: qcom-soc: missing secaau prefix in compatible
  pattern
--

commit dfc1c931837c30ecf3ebba6fa3299d983565dea9
Author: Yadu M G <yadu.mg@oss.qualcomm.com>

dt-bindings: arm: qcom-soc: add Seca to Qualcomm SoC names

This commit adds the Seca codename to the Qualcomm SoC compatible patterns
in qcom-soc.yaml.

> diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Docume=
ntation/devicetree/bindings/arm/qcom-soc.yaml
> index 179aadc86a9f0..d6032309e1854 100644
> --- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
> +++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
> @@ -30,7 +30,7 @@ select:
>        contains:
>          oneOf:
>            - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|=
sd[amx]|sm|x1[ep])[0-9]+.*$"
> -          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|ma=
ili|milos|nord|shikra).*$"
> +          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|ma=
ili|milos|nord|seca|shikra).*$"
>    required:
>      - compatible
> =20
> @@ -42,7 +42,7 @@ properties:
>          - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|=
sm|x1[ep])[0-9]+(pro)?-.*$"
>          - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
>          - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
> -        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|=
milos|nord|shikra)-.+$"
> +        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|=
milos|nord|seca|shikra)-.+$"

[Severity: Low]
Should this pattern also allow the qcom,secaau-* prefix (for example via
seca(au)?)?

The select pattern above has a trailing .* after seca and matches both
qcom,seca-* and the qcom,secaau-* compatibles used for SCMI-managed IP
blocks on SecaAU, whereas properties.compatible requires a hyphen right
after seca.  Any node with a qcom,secaau-* compatible that lacks an sa8*
fallback (or only carries a generic fallback like syscon) will be selected
by this schema and fail dtbs_check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-seca-base-=
dts-v2-0-43d1951f68e7@oss.qualcomm.com?part=3D1
