Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355899;
	b=4DrBqlxKDO2kCZWDZ2fjHganGqzRUJ8rq1ddJhJw00JG6qtiJphCIvycnl34tvexItTS
	 jDX/JB1jTTv+kYVNxWs26CDt96HL1PkKTjj+etSC8dBSIKAKli1LjV+ukroYUXwVnLWSE
	 +whgFrYWJyk5sOGWiEUYshbaGApOpEoktnzcsjMZ107lp/uiZXymHXuqiTUxjiz7dzOpr
	 ooI2PDXz1nQOx9aG3bUilD+JtL6EOOPe0P+j+agRdETTVEVR/bElhJBNgqZS7t8OjlW+E
	 u+JrF8kyQkQ+dDQ7246HenRcQ7SSY2mm2exjSiM9YncHpmNkatVI4QLJW0PDDWcRVYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355899;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yHgQUWQlbqOx/9JuaPE2hWjKGyrX34F4AShtLxeXjxU=;
	b=VYKDwIuDrnWxOZq13i/a1keofip8y/oEFtjuY+jC9DTu+ywT1xvwZgrCjTu2u9Vi1fnY
	 zBF87+304TKWwANU17FjhgjeQf2MWXjd6gu/5fCvULUvsd7VfPYcwM9UgqfL/3dHTWuMz
	 nEGLrf+oMOf0uTWs7GHP+UU93Nv6bptLXios8WyUJasfE7Uwjo4RN4PT+j1FTQdFwdvsV
	 migXd11f1SFG4VzDjVlEHUP8o9Sv/Ur7om35KIcy7BZMm8D6g2vokHmRTiumvE938hdcE
	 ZyCG8A84/w0FzQ/nh2+GFmOJTHMRG4brUa4XnulYC+weRT5D9p880vV385Ozg0+jCVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuxZjShl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF26606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuxZjShl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BFFE1F01564;
	Tue, 15 Dec 2026 17:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355899;
	bh=yHgQUWQlbqOx/9JuaPE2hWjKGyrX34F4AShtLxeXjxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OuxZjShlSQnt93XVRj5iUc75b3WwMBs+nTZNr/ZS4kfYTLRnRmHeB73PnqO49DMCd
	 87HHzkN+ZK4DEg+kjQUxhPLdqyoxFzdVqUjxxvt8Wg/q7uZ9v97xB8WyaDAlKzuoXV
	 TI6namtVR8l+/eeRDto3Tnh8j5vExzWCeiupHSMkFQic1HXbYPetyIx/D+R75LiZh1
	 z4G6O85rr1/q7gxcyXd7IV516O3nnIz+NJIgO7GIOsNUV22HsOxoUEj5ZXiLleBXZo
	 bDmzrbLoUIkDKdolfxQAg3aK1eLhW5j2jk4daCLWj3Fw0e65UG21qbI9RlSlD4A93O
	 M6ibewc3nkqFg==
Message-ID: <sashiko-outbox-271165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/14] dt-bindings: phy: qcom,ipq806x-usb-phy-hs:
 document the MSM8974 HS PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb3-v2-1-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-1-355309fd8af2@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 17:31:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: qcom,msm8974-usb-phy-hs omits regulator
  supply properties
--

commit 71a4de473038da14c66a781725b96f798b060603
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: phy: qcom,ipq806x-usb-phy-hs: document the MSM8974 HS PHY

This commit adds the qcom,msm8974-usb-phy-hs compatible to the
qcom,ipq806x-usb-phy-hs Devicetree binding schema and updates the title.

> diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-h=
s.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
> index 35296c588e783..de6f94997d5e2 100644
> --- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
> +++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml

[ ... ]

> @@ -16,7 +16,9 @@ description:
> =20
>  properties:
>    compatible:
> -    const: qcom,ipq806x-usb-phy-hs
> +    enum:
> +      - qcom,ipq806x-usb-phy-hs
> +      - qcom,msm8974-usb-phy-hs
> =20
>    "#phy-cells":
>      const: 0

[Severity: Medium]
Should qcom,msm8974-usb-phy-hs also allow regulator supply properties for
the MSM8974 analog USB PHY rails?

This schema has additionalProperties: false and no *-supply properties,
since IPQ806x uses fixed USB PHY rails.  On MSM8974, the analog rails
(1.8V l6 and 3.075V l24) are software-managed PMIC regulators, and boards
like qcom-msm8974-samsung-hlte.dts do not mark them always-on or boot-on.

Without supply properties in the binding, MSM8974 device trees cannot
describe these rails without failing dtbs_check, so the DWC3 HS PHY can be
left unpowered or turned off by regulator_init_complete() unless another
consumer holds them on.

Allowing the analog supply properties for qcom,msm8974-usb-phy-hs, similar
to qcom,usb-hs-28nm.yaml, would let MSM8974 boards describe these rails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-us=
b3-v2-0-355309fd8af2@oss.qualcomm.com?part=3D1
