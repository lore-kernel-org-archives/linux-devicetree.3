Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348183;
	b=Ms/b16mvkDk3U+chr4HFIsumAHB4EKZEItsfSloorZ4j8NxdF2H8JdgSvKFiLAKD5AhB
	 rp22KaEZQewVaWSRnobCiNxkr1JHqluo5X9rDhcEK6XZmTh1DAYmbNt9JIt8oW5Ei4syn
	 ZxzNl9ykrYg5Y9lfxJQ7GHFY09wMT3mp1Kji1Au8sOqHyUSwJfiDS1ZYPgQpDIrhUA15F
	 W4yxqMJcCXZGF7yDL+L+gpzY0s1PwXm54iNxtIYBWkXbmamG7Voj4TWPEtCZPvqWOOkeg
	 uPJhHdjFWgn57z/+lu0Khopwsm0t02gKpxKt+MxMGrcN3LwQr344K4gbmosaXhJaBbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jwt4D42bMVH4GKKuCXqeEkyUD9IggTFUAepHbkorocQ=;
	b=BR0tXlQDmt7uOFuwvHDwcZ2AdDEWOlGqrqlb51WLIQJAZzIjxyhNTIw0gYqu/ttP57mE
	 8LBDjOWlo5PVipT729JC/m2AwTlNpjQuVJsPjMVqYCGS2Xug3MiZSeNUd7MKkFrOHEeJ1
	 K0EWEyXBVNF/QqevBgQy38FXnMmsWuNtA5oXMBTwOqaXdkAZtlBSbCET2fKhKOkrfsMJn
	 x4BV2US8LdHqMLi3iGpvjV8ou+XOmUMnxbXFvD3W8iQ6QaDyMi/Ne5IrPjNwi4b07NgfU
	 BkvGo5SI1/oOLroI4P8Umr9IQLx3fPikU8MUn9b520z0jbSx+WR2ebwlcilnTuhgb4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lU+wJdEF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD63606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lU+wJdEF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35501F01564;
	Tue, 15 Dec 2026 15:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348183;
	bh=Jwt4D42bMVH4GKKuCXqeEkyUD9IggTFUAepHbkorocQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lU+wJdEF4rJ2vtVl0u0oN5o0gENc18qBDXmgsIzi2LvqlnLHoXpwkSBoZlR9huM9S
	 mUQvfqsC2VrGjZAzIIii0PNSEwJalA7bx0sAZGQhKNi7rC5ws2Yvfs533WCq2Ynraz
	 l3lyMgwHSxfePd8rR4ZfNCYiPv7a6PYXBxpIUqOWJ0+lsQ/HKEU6tZcWrUX6l5JB1O
	 FbK0jzQEfRReFM/DZpfVAspX3c/HL1yFf6s89n/IQj/O6G/E8brjoFfcODT+YX+oeR
	 PyXEv4w0jFZsLwfmAtqRDtt/WcjysA1TofqebgX/pl2PeFF49Q0uwGcL6OSu5VRcky
	 SGxreACte6gyw==
Message-ID: <sashiko-outbox-270939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: glymur: Add SPEL node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manaf Meethalavalappu Pallikunhi" <manaf.pallikunhi@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-qcom_spel_driver_upstream-v6-3-ba9d6842bd2c@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-3-ba9d6842bd2c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 15:23:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: Mahua and Kalambo inherit 3-cluster Glymur
  SPEL node
--

commit c5f8291433c285eaa143ab10e506e6659d47b613
Author: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

arm64: dts: qcom: glymur: Add SPEL node

This commit adds the power-limits@ef3b000 SPEL device node with the
qcom,glymur-spel compatible to glymur.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/q=
com/glymur.dtsi
> index 9cb7506656fba..a4dfa01e55f0f 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
>  			};
>  		};
> =20
> +		power-limits@ef3b000 {
> +			compatible =3D "qcom,glymur-spel";
> +			reg =3D <0x0 0x0ef3b000 0x0 0x1000>,
> +			      <0x0 0x0ef3d000 0x0 0x1000>,
> +			      <0x0 0x0ef3e000 0x0 0x1000>;
> +			reg-names =3D "config",
> +				    "constraints",
> +				    "nodes";
> +		};

[Severity: Medium]
Should mahua.dtsi and kalambo.dtsi inherit this enabled qcom,glymur-spel no=
de?

mahua.dtsi includes glymur.dtsi via glymur-cob.dtsi and deletes CPU cluster=
 2;
kalambo.dtsi includes mahua.dtsi, deletes CPU cluster 0, and remaps cpu6-cp=
u11
to cluster0 in cpu-map.  In drivers/powercap/qcom/spel.c, spel_probe() binds
qcom,glymur-spel to glymur_spel_hierarchy_nodes[] with all three clusters.

As a result, Mahua and Kalambo DTBs expose nonexistent CPU cluster powercap
zones in sysfs (cl2 on Mahua; cl0 and cl2 on Kalambo), and on Kalambo the
surviving cluster0 maps to SPEL's cl1 zone while cl0 reads the removed
cluster 0.

Adding a phandle label to power-limits@ef3b000 would allow mahua.dtsi (and
kalambo.dtsi) to disable or delete it, or override it with compatibles that
match their CPU cluster topologies.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-qcom_spel_=
driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com?part=3D3
