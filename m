Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927920;
	b=wgfI6mTKRw20lE+Ete8PvgWoe8xh89vReTKsehEut2lAJT8t+RO+8Bte5tsPHtk+mh6/
	 /7p7RDtNht3sBOzBAx/0e1ehA9IMHoUqgYEnGeLIFXB8rg3Gwbr0wxBlktWyuqX7/vBDj
	 XpwuPxdAIzvY+w2HYcTl2wt+lbVX9GrtrfM0RptApVprYOFxl80xZgddYruPOC+nZJvvc
	 5qhqhm7+zgGcV+6PC3/03JtoNwnLQY3Ai9PM295L8sDEtkz9jUp5Y/LX4A4u2q4twy5JE
	 wnIqy7FjihgkiD7VI0L7oGV3ZDLd4MIxnQm6Ipu6WBAY4MVZOasWeILXw2qWkp82tnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e3fBxePEfry/ai7PRDejb1HrzQwsqFEvdVYgN+JOEw8=;
	b=jIedhXW5qGYKn0eWNFZEU840gfAb9k/hi+UkCEjDPVz05CWN2cDf7fWjjL1GpV6PE2B+
	 yi+tMElNA9pwDBw6d4QwWMgztawkhfLCP5S6LPUPEB9SyUmOU2Aa+bS1g/HRd8DFoIC21
	 xYuJ3CV+ZWY0MRRg4KZSyYXaANMuD9MYMhS68SAhOegn0oO5WabDPemOtESwL8BkN9Q2m
	 06xNcYXJOiJCRSr6hJVIt41G+MglGhwshdsLNRL/cEmUqk3P1KNxbg2gXipNY4WayZ4OD
	 hMCgClGANEhc3PVR1/2Kee8CU2cZcvhETqT5q9xZQsMtWt4wE0R2a9ghu2pZqNU41eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqxGAufS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6AC606A333;
	Tue, 22 Dec 2026 08:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqxGAufS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4A2C1F000D9;
	Tue, 22 Dec 2026 08:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927920;
	bh=e3fBxePEfry/ai7PRDejb1HrzQwsqFEvdVYgN+JOEw8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iqxGAufSsEkaLHMV7WvqxYIhajG8G0+3NtXtnq3V2OVML+wasG7yB1yFSIaQF2Gi8
	 bn/Aq8MTZn17JjsJj3dchKqFQ5+LyPfxTrvcduMqoJl+bZZO0Kedv37N3gS8til74J
	 g2Lr67K6fXs6rEcQNiJdU1e2vEUZPEKblN05uMsq+T+x64sbZ//BWeaYy7xD3qkPQg
	 OlrHe39wCvAK63xOnzGgJqsbEj+yus4ufL33ZbSTcxfJknYl/TUsKNjsGIMOqoxu0g
	 IC1TTqlN4SbzN3T9mbxeHuoSVTfuXL5xvR9oPevZdxpfuti4zCmgKwtl9sIoeSnQ9l
	 CwOSqUV/rsWkA==
Message-ID: <sashiko-outbox-283983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/9] media: qcom: camss: Fix data-lane check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muzaffer Kadir" <muzafferkadir@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-msm8952-camss-support-v1-4-a709c141d393@mainlining.org>
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-4-a709c141d393@mainlining.org>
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
Date: Tue, 22 Dec 2026 08:25:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: qcom: camss: camss_parse_endpoint_node() allows
  invalid lane 4/5
- [Medium] media: qcom: camss: camss_parse_endpoint_node() lacks
  num_data upper bound
--

commit 66302e124e68ec2a49d24dd6fc91171bb086aabf
Author: Muzaffer Kadir <muzafferkadir@mainlining.org>

media: qcom: camss: Fix data-lane check

This commit relaxes the upper-bound check on each data lane in
camss_parse_endpoint_node() from >=3D to > MSM_CSIPHY_MAX_DATA_LANE so
that lane 4 is accepted.

> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 189f4bada15a0..17185a0e8467e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -5290,7 +5290,7 @@ static int camss_parse_endpoint_node(struct device =
*dev,
>  	for (i =3D 0; i < lncfg->num_data; i++) {
>  		u8 lane =3D mipi_csi2->data_lanes[i];
> =20
> -		if (lane < lane_base || lane - lane_base >=3D MSM_CSIPHY_MAX_DATA_LANE=
) {
> +		if (lane < lane_base || lane - lane_base > MSM_CSIPHY_MAX_DATA_LANE) {
>  			dev_err(dev, "invalid data-lane %u\n", lane);
>  			return -EINVAL;
>  		}

[Severity: Medium]
Does relaxing this upper bound globally allow an invalid lane position
(pos =3D=3D 4) on 3-phase and non-legacy CSIPHY hardware?

Only legacy 2-phase CSIPHY reserves lane 1 as the clock lane and uses
data lanes 0, 2, 3, and 4.  For non-legacy CSIPHY (lane_base =3D=3D 1),
lanes 1..4 already passed the old check, and this now accepts lane 5
(pos =3D=3D 4) even though phy_qcom_mipi_csi2_parse_routing() rejects it.

On legacy 3-phase gen1 CSIPHY (lane_base =3D=3D 0), a DT with lane 4 sets
pos to 4.  In csiphy_gen1_config_lanes(), l =3D c->data[i].pos * 2
becomes 8 and writes offsets 0x800..0x83c, overwriting
COMMON_CTRL0..15; in csiphy_lanes_enable(), BIT(8) overflows u8 val.

Restricting pos =3D=3D 4 to legacy 2-phase CSIPHY would avoid accepting
invalid lanes on other PHY modes.

[Severity: Medium]
Can a 5-lane endpoint now bypass validation and overflow CSID register
bitfields?

camss_parse_endpoint_node() never checks lncfg->num_data against
MSM_CSIPHY_MAX_DATA_LANE.  Previously, only 4 distinct lane numbers
passed the per-lane check, implicitly capping num_data at 4; accepting
5 distinct values lets a 5-lane DT endpoint succeed.

csid_get_lane_assign() places the 5th lane in bits 19:16 of
phy->lane_assign.  In __csid_configure_rx() (e.g. camss-csid-gen2.c),
(lane_cnt - 1) overflows CSI2_RX_CFG0_NUM_ACTIVE_LANES and
phy->lane_assign << 4 overflows into CSI2_RX_CFG0_PHY_NUM_SEL.

Checking lncfg->num_data against MSM_CSIPHY_MAX_DATA_LANE before
allocating lncfg->data would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-msm8952-ca=
mss-support-v1-0-a709c141d393@mainlining.org?part=3D4
