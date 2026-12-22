Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958944;
	b=G9h6sB6uHZyHRce5UhbN1spVQZq0iWFZZQxXQUSP4ErqOHikTg1icb3EiTNXA/Iy3nDv
	 ukjQqnsVoEhX7DhgdYjstXlnR1WLTA7IwCac35zvSCk1oP1/puoFa8i/wK77mXF/hX8yp
	 s6bRpUwhtIXbrAZsV5aV5DWx3LEC56wzUvx39eoHWpeCMspPkL1T8dSR/kT2I01B/dqRP
	 2c9kRMGvVnac3xMxFjvjmAjjz3ykFcjAXgzx1Qk7OcrrzBmq0JlyAukz2JkKWzcgcTa9b
	 FeHGmXX08ScFXaywS2MKZa8coVAuM/UtgO+8+X2nviB7hP7yovUqK2XtHoMY8nC31Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o9mpsNKmdHFw1h4VzaYPwDs5Aqc/u0cX1CQBwZoLC0k=;
	b=Pl8MSuYhmoeXYA6GDhTYztpDkk1tHoqyBcjx7NK5Kar69b+2rlsBAxhsR+wOAsEyEJxT
	 R3+XN+RhGdwMEJ+mnYXr1RZvBVIdu+LkNzStFjmJv9kUYvwyo5eo9LAjodfYgnsbPZKf7
	 plo2MQotL1qqioliY7G3NHhkaZdFxJudNAethdm8GcJlrDO4xnWTjZ1B+K6gVCgm7WBEy
	 +LSG2iioocaO0dH+qjZWuOiDiL6QcsUZ862iaZC5RovQBbxTPs/26LrFqJfUWFYtxSQqH
	 cgCN4p5Ccd8IMHdqsOxhIBDCEIhAWSOs3r2EBRBzjGEgendRCdFdj0gChaC/YEpkGVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meN15u9m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E9A606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meN15u9m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4751C1F000D9;
	Tue, 22 Dec 2026 17:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958943;
	bh=o9mpsNKmdHFw1h4VzaYPwDs5Aqc/u0cX1CQBwZoLC0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=meN15u9mt/twKQGkAA1+9nN3ezw+V6/ehouulWbWtbrO6wRV0ARl5tt4kMKXuZ9bI
	 Xtj7J+f30/RPL0sf57ixnA4V//85I/BsVub29zbZksbqPAME3Y5iq7LAU/mayZpVm7
	 R/xrINKfnX2oa949Ju8cZ4L2240s8AE46zNF7r4z5WFekZhc+88yU5s3vhca33JNbv
	 p1muFxVzdTbZuC+CE+HMDF98wNWq2WT34D23d4ChFBWbVe8F/TJrR621r/VgE6G9CD
	 jMkAEJF8VfiYqm0+nRgjajUk8Yfj9KrR5vTdjeg//islvjpBOANZXEOG4iMjDaV90C
	 6L5UCsswug7yg==
Message-ID: <sashiko-outbox-284661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/22] dt-bindings: phy: cadence-torrent: make
 cdns,num-lanes optional again
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-3-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-3-5319a401a2e0@bootlin.com>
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
Date: Tue, 22 Dec 2026 17:02:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: default 4 lanes conflicts with
  wiz_get_lane_phy_types()
--

commit 0cf8f0d049e47c32502ea57ae1035fbb3dfe00b7
Author: Benjamin Robin <benjamin.robin@bootlin.com>

dt-bindings: phy: cadence-torrent: make cdns,num-lanes optional again

This commit removes cdns,num-lanes from the required properties of PHY child
nodes in the Cadence Torrent binding while keeping its default of 4 lanes.

> diff --git a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.ya=
ml b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> index 9af39b33646ac..827f76e5edbaa 100644
> --- a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> +++ b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> @@ -129,7 +129,6 @@ patternProperties:
>        - resets
>        - "#phy-cells"
>        - cdns,phy-type
> -      - cdns,num-lanes
> =20
>      additionalProperties: false

[Severity: Medium]
Does allowing cdns,num-lanes to be omitted with a default of 4 conflict with
wiz_get_lane_phy_types() in drivers/phy/ti/phy-j721e-wiz.c?

This schema also covers ti,j721e-serdes-10g and ti,j7200-serdes-10g, whose
child nodes are parsed by the TI WIZ wrapper driver before the Torrent PHY
driver probes:

drivers/phy/ti/phy-j721e-wiz.c:wiz_get_lane_phy_types() {
	for_each_child_of_node_scoped(serdes, subnode) {
		u32 reg, num_lanes =3D 1, phy_type =3D PHY_NONE;
		...
		of_property_read_u32(subnode, "cdns,num-lanes", &num_lanes);
		...
		for (i =3D reg; i < reg + num_lanes; i++) {
			wiz->master_lane_num[i] =3D reg;
			wiz->lane_phy_type[i] =3D phy_type;
		}
	}
}

When a subnode omits cdns,num-lanes, WIZ defaults num_lanes to 1 instead of
4 and leaves wiz->lane_phy_type[1..3] as PHY_NONE.  wiz_mode_select() and
wiz_phy_reset_deassert() then skip per-lane wrapper setup for lanes 1
through 3, breaking multi-lane links on TI K3 platforms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D3
